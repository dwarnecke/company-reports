param(
    [ValidateRange(0,6)][int]$Stage=6,
    [decimal]$DiscountShift=0,
    [switch]$NoBorrow,
    [switch]$Freeze,
    [switch]$AsObject
)

$ErrorActionPreference = 'Stop'
# Read just the previously stated input block, never its forecast or output routines.
$prior = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($prior,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Cannot read the archived model inputs.' }
foreach ($entry in $ast.EndBlock.Statements) {
    if ($entry -isnot [System.Management.Automation.Language.AssignmentStatementAst]) { break }
    . ([scriptblock]::Create($entry.Extent.Text))
}

# Independent policy overlays, using the original model at stage 0.
$stageNames = @('Archived','F1 Amortize all vintages','F2 Allocate acquisitions','F3 Fund loan volume','F4 Release eligible foreign cash','F5 Net non-recourse claims','F6 Align seasonal segment mix')
$smallDealIntangibleShare = [decimal]'.30' # 40/136 in Sequence PPA, rounded for typical small deals.
$vintageRate = [decimal]'.15'            # Annual charge on each unamortized acquisition vintage.
$foreignTaxHaircut = [decimal]'.10'      # Judgment for local withholding and realization.
$excessTaxHaircut = [decimal]0
if ($Stage -ge 6) {
    # Intuit Q1 earnings script pp. 23–25: GBS low to mid-teens, Consumer down mid-single digits,
    # with a $30m TurboTax refund transfer shifted from Q2 to Q3. Company-wide midpoint is unchanged.
    # FY26 Q2 fact sheet: GBS $2.844bn, TurboTax $.581bn, ProTax $.290bn.
    $q2Fy27 = [decimal[]]('3.214','.551','.5715','.296','.310')
}
if ($Stage -ge 4) {
    $excessTaxHaircut = $foreignLiquidityReserve * $foreignTaxHaircut
    $foreignLiquidityReserve = [decimal]0
}
if (([decimal]'1.1' * [decimal]'1.1') -ne [decimal]'1.21') { throw 'Decimal check failed.' }

$debtAtStart = $filed.GrossDebt - $filed.Warehouse
$cashAtStart = $operatingCashMinimum + $foreignLiquidityReserve
$wcAtStart = $filed.Receivables+$filed.Prepaid-$filed.AP-$filed.Accrued-$filed.Deferred
$excludedAtBalanceDate = $filed.Cash+$filed.CurrentInvest+$filed.LongInvest-$cashAtStart
$ownerExcess = $excludedAtBalanceDate - ($noteShareFrom-$noteShareTo)*$shareBridgePrice + $novOperatingCash - $excessTaxHaircut
$investedAtStart = $filed.Equity + $debtAtStart - $excludedAtBalanceDate
$leverage = $debtAtStart/$investedAtStart
$loanAtStart = $filed.Loans-$filed.Warehouse
$leaseAtStart = $filed.RightOfUse-$filed.Lease
$otherOpening = $investedAtStart - ($wcAtStart+$loanAtStart+$cashAtStart+$leaseAtStart+$filed.PPE+$filed.Goodwill+$filed.Intangibles)
$debtShare = $leverage
if ($NoBorrow) { $debtShare = [decimal]0 }

function RefiCost([decimal]$openingBook, [int]$year) {
    $couponExpense = ($openingBook + [decimal]'.048') * $costOfRefinance
    for ($note=0; $note -lt 7; $note++) {
        if ($year -le $noteMaturityPeriod[$note]) {
            $couponExpense += $notesOpeningPrincipal[$note]*($noteCoupons[$note]-$costOfRefinance)
        }
    }
    return $couponExpense
}

$discount = [decimal[]]::new(11)
$discount[0] = [decimal]1
for ($y=1; $y -le 10; $y++) { $discount[$y] = $discount[$y-1] / (1+$r) }
$fiscalBridge = for ($i=0; $i -lt 5; $i++) { $fy27[$i]+($q1Fy27[$i]+$q2Fy27[$i]*[decimal]34/92)*$stubGrowth[$i] }
$outcomes = foreach ($id in $weights.Keys) {
    if ($id -eq 'G') {
        $estate = [decimal]'6.35'
        $claims = [decimal]'8.30'
        if ($Stage -ge 5) { $claims -= [decimal]1 }
        [pscustomobject]@{ID=$id; Probability=$weights[$id]; Value=[decimal]0; Raw=($estate-$claims)*$discount[5]/$shares; Rows=@(); DebtShare=$leverage}
        continue
    }
    $retainMail = $id -eq 'F'
    $profileID = $id
    if ($retainMail) { $profileID='A' }
    $profile = $profiles[$profileID]
    $franchise = $profileID -in @('A','B','D','H')
    $tailReturn = $r
    if ($franchise) { $tailReturn = $moatReturn }
    $stream = [decimal[]]@(
        (0..6 | ForEach-Object { $gbsWeights[$_]*$fiscalBridge[0] })
        ($fiscalBridge[1]*(1-$taxAssistedFractionP1))
        ($fiscalBridge[1]*$taxAssistedFractionP1)
        $fiscalBridge[2]
        $fiscalBridge[3]
        $(if ($retainMail) { $fiscalBridge[4] } else { $mailRevenueUntilClosing })
    )
    $initialLoanSales = $stream[5]
    $loanQuantity = [decimal]1
    $oldWC = $wcAtStart
    $oldNetLoan = $loanAtStart
    $oldCash = $cashAtStart
    $oldLease = $leaseAtStart
    $oldDebt = $debtAtStart
    $equity = $investedAtStart-$debtAtStart
    $plant = $filed.PPE
    $goodwill = $filed.Goodwill
    $legacyIntangible = $filed.Intangibles
    $historicPool = $filed.Intangibles
    $priorRevenues = $initialCompanyRevenue
    $pv10 = [decimal]0
    $newVintages = [Collections.Generic.List[object]]::new()
    $rows = [Collections.Generic.List[object]]::new()
    for ($y=1; $y -le 10; $y++) {
        if ($y -gt 1) {
            for ($i=0; $i -lt 12; $i++) {
                $q = $profile.Volume[$i]
                $p = $profile.Yield[$i]
                if ($franchise -and $i -eq 0) { $q += $onlineRetention }
                if ($franchise -and $i -in @(3,4,6)) { $q += $workforceAttach }
                if ($i -in @(7,8) -and $profileID -in @('A','B','C','H')) { $p += $turboYield }
                if ($i -in @(4,5,9)) {
                    if ($y -eq 3) { $q -= [decimal]'.075' }
                    if ($y -eq 4) { $q += [decimal]'.055' }
                }
                if ($y -gt 4) {
                    $matureQ = $marketGrowth-[decimal]'.013'
                    if ($franchise -and $i -eq 1) { $matureQ += [decimal]'.017' }
                    if ($i -in @(2,11)) { $matureQ -= [decimal]'.024' }
                    if ($i -eq 7 -and $profileID -in @('D','E')) { $matureQ -= [decimal]'.028' }
                    $weight = [decimal]($y-4)/6
                    $q = $q*(1-$weight)+$matureQ*$weight
                    $p = $p*(1-$weight)+[decimal]'.018'*$weight
                }
                $stream[$i] = $stream[$i]*(1+$q)*(1+$p)
                if ($i -eq 5) { $loanQuantity *= 1+$q }
            }
        }
        $mail = $stream[11]
        if (!$retainMail -and $y -gt 1) { $mail = [decimal]0 }
        $business = [decimal]0
        $consumer = [decimal]0
        $costAtUnitRates = $mail*$directCost[11]
        for ($i=0; $i -lt 11; $i++) {
            if ($i -lt 7) { $business += $stream[$i] } else { $consumer += $stream[$i] }
            $costAtUnitRates += $stream[$i]*$directCost[$i]
        }
        $sales = $business+$consumer+$mail
        if ($y -le 6) {
            $transition = [decimal]($y-1)/5
            $from = $openingCostRatios; $to = $profile.P6
        } else {
            $transition = [decimal]($y-6)/4
            $from = $profile.P6; $to = $profile.P10
        }
        $assumed = for ($i=0; $i -lt 6; $i++) { $from[$i]*(1-$transition)+$to[$i]*$transition }
        $progress = [decimal]($y-1)/9
        $variable = $costAtUnitRates*($assumed[3]+$directCostDelta*$progress)
        if ($y -eq 3) { $variable += [decimal]'.012'*$stream[5] }
        $sbcTopUp = ($sbcRateP10-[decimal]'.072')*$progress*$sales
        $sell = ($assumed[0]+$distributionSpend*$progress)*$sales+$sbcTopUp*$sbcCostAllocation[1]
        $rd = ($assumed[1]+$engineeringSpend*$progress)*$sales+$sbcTopUp*$sbcCostAllocation[2]
        $general = $assumed[2]*$sales+$sbcTopUp*$sbcCostAllocation[3]
        $variable += $sbcTopUp*$sbcCostAllocation[0]
        $disposition = [decimal]0
        $disposeIA = [decimal]0
        $disposeGW = [decimal]0
        if (!$retainMail -and $y -eq 1) {
            $disposition=$mailNetProceeds; $disposeIA=$mailIntangibles; $disposeGW=$mailGoodwill
        }

        $ordinaryAmort = $legacyIntangibleDA[$y-1]
        if (!$retainMail) {
            if ($y -eq 1) { $ordinaryAmort -= [decimal]'.12' } else { $ordinaryAmort *= [decimal]'.75' }
        }
        $cashAcquisition = $smallAcq*$sales
        $intangiblesAcquired = $cashAcquisition
        if ($Stage -ge 2) { $intangiblesAcquired *= $smallDealIntangibleShare }
        if ($Stage -eq 0) {
            $amort = [math]::Min($ordinaryAmort,$historicPool-$disposeIA)+$vintageRate*$cashAcquisition
        } else {
            $ordinaryAmort = [math]::Min($ordinaryAmort,$legacyIntangible-$disposeIA)
            $amort = $ordinaryAmort
            $newVintages.Add([pscustomobject]@{Remaining=$intangiblesAcquired; AnnualCharge=$intangiblesAcquired*$vintageRate})
            foreach ($lot in $newVintages) {
                $charge = [math]::Min($lot.Remaining,$lot.AnnualCharge)
                $amort += $charge
                $lot.Remaining -= $charge
            }
        }
        $profit = $sales-$variable-$sell-$rd-$general-$amort
        $cashCapex = ($assumed[4]+$capexDelta*$progress)*$sales
        $cashDep = [decimal]'.0088'*$sales
        $da = $cashDep+$amort
        $ar = $openingWCRatios[0]*$sales
        $prep = $openingWCRatios[1]*$sales
        $ap = $openingWCRatios[2]*$sales
        $accr = $openingWCRatios[3]*$sales
        $standardDeferred = $openingWCRatios[4]*$sales
        $standardWC = $ar+$prep-$ap-$accr-$standardDeferred
        $wcAnchorWeight = [math]::Min([decimal]1,[decimal]($y-1)/5)
        $wc = $standardWC*(1-$wcAnchorWeight) + ($assumed[5]+$nwcDelta*$progress)*$sales*$wcAnchorWeight
        if ($Freeze -and $y -gt 6) {
            $anchor = $rows[5]
            $scale = $sales/$anchor.Sales
            $profit = $anchor.EBIT*$scale
            $cashCapex = $anchor.Capex*$scale
            $da = $anchor.DA*$scale
            $amort = [math]::Min($anchor.Amort*$scale,$historicPool+$intangiblesAcquired-$disposeIA)
            $cashDep=$da-$amort
            $wc = $anchor.WC*$scale
        }
        $deferred = $ar+$prep-$ap-$accr-$wc
        # Retention and asset turnover stay fixed here. A higher yield cannot by itself create principal.
        $loanScale = $stream[5]/$initialLoanSales
        if ($Stage -ge 3) { $loanScale=$loanQuantity }
        $grossLoans = $filed.Loans*[decimal]'.988'*$loanScale
        $warehouse = $filed.Warehouse*[decimal]'.988'*$loanScale
        $netLoans = $grossLoans-$warehouse
        $cash = $cashAtStart*([decimal]'.35'+[decimal]'.65'*$sales/$initialCompanyRevenue)
        $rouAsset = $filed.RightOfUse*$sales/$initialCompanyRevenue
        $leaseLiab = $filed.Lease*$sales/$initialCompanyRevenue
        $netLease = $rouAsset-$leaseLiab
        $wcFlow = $wc-$oldWC
        $other = $cashAcquisition+($netLoans-$oldNetLoan)+($cash-$oldCash)+($netLease-$oldLease)
        $requiredInvestment = $cashCapex-$da+$wcFlow+$other
        $financing = $requiredInvestment*$debtShare
        $interest = RefiCost $oldDebt $y
        $cashTax = ($profit-$interest)*$tax
        if ($y -eq 1) { $cashTax -= [decimal]'.070' }
        if ($y -eq 2) { $cashTax -= [decimal]'.035' }
        $ni = $profit-$interest-$cashTax
        $ownerFlow = $ni+$da-$cashCapex-$wcFlow-$other+$financing
        $pv10 += ($ownerFlow+$disposition)*$discount[$y]

        $plant += $cashCapex-$cashDep
        $goodwill += $cashAcquisition-$intangiblesAcquired-$disposeGW
        $historicPool += $intangiblesAcquired-$amort-$disposeIA
        $legacyIntangible -= $ordinaryAmort+$disposeIA
        $equity += $ni-$ownerFlow-$disposeIA-$disposeGW
        $endingDebt = $oldDebt+$financing
        $assets = $filed.CustomerFunds+$cash+$ar+$prep+$grossLoans+$plant+$rouAsset+$goodwill+$historicPool
        $liabilities = $filed.CustomerFunds+$ap+$accr+$deferred+$warehouse+$leaseLiab-$otherOpening
        $residual = $assets-$liabilities-$endingDebt-$equity
        if ([math]::Abs([decimal]$residual) -gt [decimal]'.000000001') {
            throw "Balance sheet residual $residual in $id P$y at stage $Stage."
        }
        $rows.Add([pscustomobject]@{
            P=$y; Sales=$sales; GBS=$business; Consumer=$consumer; Mail=$mail; Growth=$sales/$priorRevenues-1
            EBIT=$profit; Margin=$profit/$sales; DA=$da; Amort=$amort; Interest=$interest; Tax=$cashTax; NI=$ni
            Capex=$cashCapex; WC=$wc; WCFlow=$wcFlow; Other=$other; Borrow=$financing; OCF=$ownerFlow
            Assets=$assets; Liabilities=$liabilities; Debt=$endingDebt; Equity=$equity; Sale=$disposition
            NetLoans=$netLoans; Goodwill=$goodwill; Intangibles=$historicPool
            BalanceResidual=$residual; PV=($ownerFlow+$disposition)*$discount[$y]
        })
        $oldWC=$wc; $oldNetLoan=$netLoans; $oldCash=$cash; $oldLease=$netLease; $oldDebt=$endingDebt; $priorRevenues=$sales
    }
    $terminalProfit = $rows[9].EBIT*(1+$marketGrowth)
    $terminalNOPAT = $terminalProfit*(1-$tax)
    $terminalInvestment = $terminalNOPAT*$marketGrowth/$tailReturn
    $terminalNI = ($terminalProfit-(RefiCost $oldDebt 11))*(1-$tax)
    $terminalOCF = $terminalNI-(1-$debtShare)*$terminalInvestment
    $terminalPV = $terminalOCF/($r-$marketGrowth)*$discount[10]
    $raw = ($pv10+$terminalPV+$ownerExcess)/$shares
    [pscustomobject]@{
        ID=$id; Probability=$weights[$id]; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows.ToArray()
        DebtShare=$leverage; Excess=$ownerExcess; PV10=$pv10; TerminalPV=$terminalPV; Return=$tailReturn
        TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalOCF=$terminalOCF
    }
}
$weightedExact = [decimal]0
$weightedPrinted = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedExact += $outcome.Probability*$outcome.Value
    $weightedPrinted += $outcome.Probability*[decimal]::Round($outcome.Value,2)
    $probability += $outcome.Probability
}
if ([math]::Abs([decimal]($probability-1)) -gt [decimal]'.000000001') { throw 'Probability check failed.' }
$result = [pscustomobject]@{
    Stage=$stageNames[$Stage]; Outcomes=@($outcomes); R=$r; G=$marketGrowth; L=$leverage
    Shares=$shares; Excess=$ownerExcess; Probability=$probability; Exact=$weightedExact; Printed=$weightedPrinted
}
if ($AsObject) { return $result }
$result | Select-Object Stage,R,G,L,Shares,Excess,Probability,Exact,Printed
$outcomes | Select-Object ID,Probability,Value,Raw,PV10,TerminalPV,TerminalInvestment,TerminalOCF
