[CmdletBinding()]
param(
    [ValidateSet('All','Base','Screen')][string]$Mode = 'All',
    [switch]$WriteTables
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Check the decimal discount and payout mechanics before applying them.
[decimal]$checkFactor = 1
for ($j=0; $j -lt 2; $j++) { $checkFactor /= 1 + [decimal]'0.10' }
if ([decimal]::Round(121*$checkFactor, 12) -ne 100) { throw 'Discount check failed.' }
if (([decimal]100 + 20 - 30 - 4 - 2 + 8) -ne 92) { throw 'Owner cash check failed.' }
$BaseRate = $Rates.Treasury + $Rates.ERP
if ($Cases.Count -ne 6) { throw 'Case count' }
[decimal]$probTotal = 0
foreach ($def in $Cases.Values) { $probTotal += $def.Probability }
if ($probTotal -ne 1) { throw 'Probabilities must add to one.' }

function Get-Blend([decimal]$Prior, [decimal]$Current, [decimal]$Weight) {
    $Prior*$Weight + $Current*(1-$Weight)
}

function Get-Balance($Assumption) {
    $grossLiquid = [decimal]$Latest.Cash + $Latest.ShortDeposits + $Latest.LongDeposits
    $openingDebt = [decimal]$Latest.Debt + $Latest.FinanceLeases
    $cash = [decimal]$Assumption.MinOperatingCash
    $ic = [decimal]$Latest.BookEquity + $openingDebt + $Latest.CurrentDividendPayable -
        ($grossLiquid - $cash - $Latest.RestrictedDeposit + $Latest.Investments)
    $leaseAndFinancialAccruals = $Latest.CurrentRent + $Latest.CurrentFinanceLease +
        $Latest.CapexAccrual + $Latest.CurrentDividendPayable
    $sepWC = [decimal]$Latest.Receivables + $Latest.Inventory + $Latest.Prepaid - $Latest.InterestReceivable -
        ($Latest.PayablesAndAccruals - $leaseAndFinancialAccruals)
    $sepFixed = [decimal]$Latest.PpAndE
    $sepOther = $ic - $cash - $sepWC - $sepFixed
    $daysQ4 = (([datetime]'2026-12-31') - ([datetime]'2026-09-30')).Days
    $elapsed = [decimal](($StartDate-[datetime]'2026-09-30').Days)/$daysQ4
    $q4Ebit = [decimal]$Q4.KProfit + $Q4.PProfit + $Q4.OProfit + $Q4.CorpProfit
    $q4OwnerIncome = ($q4Ebit*(1-$Assumption.Nci) - $Q4.CashInterest)*(1-$Assumption.Tax)
    $q4NetInvestment = [decimal]$Q4.Capex - $Q4.DA + $Q4.WC + $Q4.Other
    $elapsedCash = ($q4OwnerIncome - $q4NetInvestment*(1-$Assumption.Nci))*$elapsed
    $rollFix = $sepFixed + ([decimal]$Q4.Capex - $Q4.DA)*$elapsed
    $rollWC = $sepWC + $Q4.WC*$elapsed
    $rollOther = $sepOther + $Q4.Other*$elapsed
    $availableLiquid = $grossLiquid - $Latest.RestrictedDeposit - $cash + $elapsedCash -
        $Assumption.BridgeBuybacks - $CashBridge.SeptemberDividendPaid - $CashBridge.DecemberDividend
    $excess = $availableLiquid*(1-$CashBridge.RemittanceRate) + $Assumption.InvestmentRecovery
    $opCapital = $cash + $rollFix + $rollWC + $rollOther
    $nciBook = [decimal]$Latest.MinorityBook + $q4NetInvestment*$elapsed*$Assumption.Nci
    @{
        SepCapital=$ic; L=$openingDebt/$ic; Debt=$openingDebt; Excess=$excess; AvailableLiquid=$availableLiquid
        Fixed=$rollFix; WC=$rollWC; Other=$rollOther; Cash=$cash; Capital=$opCapital
        Minority=$nciBook; Common=$opCapital-$openingDebt-$nciBook
        ElapsedCash=$elapsedCash; Elapsed=$elapsed; Remaining=1-$elapsed; Q4Ebit=$q4Ebit
    }
}

function Get-Settings($Override) {
    $a = $Economics.Clone()
    $a.Growth = $Rates.Growth
    $a.MinOperatingCash = [decimal]$CashBridge.MinOperatingCash
    $a.InvestmentRecovery = [decimal]$CashBridge.InvestmentRecovery
    $a.BridgeBuybacks = [decimal]$CashBridge.PostSeptemberBuybacks
    $a.G4Proceeds = [decimal]$Cases.G4.Proceeds
    $a.G5Charge = [decimal]$Cases.G5.TaxCharge
    if ($null -ne $Override) {
        foreach ($name in $Override.Keys) { $a[$name] = [decimal]$Override[$name] }
    }
    $a
}

function Get-FiscalForecast([string]$Id, $a) {
    $cfg = $Cases[$Id]
    if ($Id -eq 'G5') { $cfg=$Cases.G1 }
    $prior = $Year26Stores.Clone()
    $vol = @{ K=[decimal]$a.K.T; P=[decimal]$a.P.T; A=[decimal]$a.A.T }
    $ticket = @{ K=[decimal]$a.K.Ticket; P=[decimal]$a.P.Ticket; A=[decimal]$a.A.Ticket }
    $fixed = [decimal]$Latest.PpAndE + $Q4.Capex - $Q4.DA
    $q4Revenue = [decimal]$Q4.K + $Q4.P + $Q4.O + $Q4.Corp
    $baseRevenue = [decimal]$NineMonths.K + $NineMonths.P + $NineMonths.O + $NineMonths.Corp + $q4Revenue
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $fade = [decimal]$year/10
        $otherEnd = [decimal]$cfg.O[$i]
        $otherAverage = ($otherEnd+[decimal]$prior.O)/2
        $otherRevenue = $otherAverage*($a.OtherOwnedFraction*$a.OtherCompanyAuv + $a.OtherFranchiseAndRetailPerUnit)*
            (1+[decimal]'.012'*$i)
        $otherOperating = $otherRevenue*$a.OtherMargin
        $system = $otherRevenue
        $franchiseSales = [decimal]0
        $companySales = $otherAverage*$a.OtherOwnedFraction*$a.OtherCompanyAuv
        $builds = [decimal]0
        $newOwned = [decimal]0
        $brandSales = @{}
        $brandProfit = @{}
        $brandCount = @{}
        $laborTotal = [decimal]0
        $foodTotal = [decimal]0
        $occupancyTotal = [decimal]0
        $royaltyTotal = [decimal]0
        $rampCapital = [decimal]0
        foreach ($brand in @('K','P','A')) {
            $b = $a[$brand]
            if ($brand -eq 'A') {
                $aim = [decimal]0
                if ($Id -eq 'G4') { $aim=[decimal]$cfg.A[$i] }
                $fraction = [decimal]'.20'+[decimal]'.01'*$year
                $vol[$brand] *= 1+[decimal]'.006'
                $ticket[$brand] *= 1+[decimal]'.010'
                $costShift = [decimal]'.018' - [decimal]'.013'*$fade
                $close = [decimal]'.025'
                $royalty = [decimal]0
            } else {
                $aim = [decimal]$cfg[$brand][$i]
                $fraction = [decimal]$cfg["F$brand"][$i] + $a.FranchiseMixDelta*$fade
                $vol[$brand] *= 1+[decimal]$cfg["${brand}Traffic"][$i]
                $ticket[$brand] *= 1+[decimal]$cfg["${brand}Ticket"][$i]+$a.AuvDelta*(1-$a.InitialYearWeight)
                $costShift=[decimal]$cfg["Cost$brand"][$i]
                $close=$a["${brand}Closure"]
                $royalty = [decimal]0
                if ($brand -eq 'K') { $royalty=$a.RoyaltyK }
            }
            $startRef = [decimal]$Year26Stores[$brand]
            $end = $startRef+($aim-$startRef)*$a.NewVenueFactor
            if ($aim -eq 0) { $end = 0 }
            $average = ([decimal]$prior[$brand]+$end)/2
            $owned = $average*(1-$fraction)
            $franchised = $average*$fraction
            $auv = $vol[$brand]*$ticket[$brand]/1000
            $ownedSales = $owned*$auv
            $franchSales = $franchised*$auv*$a.FranchiseVolume
            $storeSales = $ownedSales+$franchSales
            $fee = $franchSales*$b.FranchiseFee
            $directSupply = $franchSales*$b.DirectSupply
            $brandSales[$brand] = $ownedSales+$fee+$directSupply
            $food = $ownedSales*($b.Food+$costShift*[decimal]'.32'+$a.FoodFade*$fade)
            $labor = $ownedSales*($b.Labor+$costShift*[decimal]'.44'+$a.PayrollFade*$fade)
            $fixedRentShare = [decimal]0
            if ($a.ContainsKey("RentFixed$brand")) { $fixedRentShare=$a["RentFixed$brand"] }
            # Rent costs partly follow the location and floor space, not the order.
            $rentInflation = 1+[decimal]'.007'*$i
            $formatSavings = 1-[decimal]'.010'*$i
            if ($Id -eq 'G3') { $formatSavings=1-[decimal]'.014'*$i }
            $fixedRent = $owned*($b.T*$b.Ticket/1000)*$fixedRentShare*$rentInflation*$formatSavings
            $occ = $fixedRent + $ownedSales*($b.Occ-$fixedRentShare+$costShift*[decimal]'.24'+$a.OccupancyFade*$fade)
            $royaltyExpense = $storeSales*$royalty
            $franchiseSupport = $franchSales*[decimal]'.006'
            $storeClosureExpense = $ownedSales*[decimal]'.0025'
            $brandProfit[$brand] = $ownedSales + $fee + $directSupply*$a.DirectSupplyMargin -
                $food - $labor - $occ - $royaltyExpense - $brandSales[$brand]*$b.GA -
                $franchiseSupport - $storeClosureExpense
            # Sustaining refits sit in maintenance; new-build spending reflects gross openings.
            $net = $end-[decimal]$prior[$brand]
            $gross = [math]::Max([decimal]0,$net+$average*$close)
            $companyNew = 1-$fraction
            if ($brand -ne 'A') {
                # Higher franchised share of new builds than installed stores.
                $companyNew = [math]::Max([decimal]'.46', $companyNew-[decimal]'.16')
            }
            $builds += $gross*$companyNew*$b.Build*$a.BuildCostFactor*(1+[decimal]'.0125'*$i)
            $newOwned += $gross*$companyNew - $average*$close*(1-$fraction)
            $system += $storeSales
            $franchiseSales += $franchSales
            $companySales += $ownedSales
            $laborTotal += $labor
            $foodTotal += $food
            $occupancyTotal += $occ
            $royaltyTotal += $royaltyExpense
            $brandCount[$brand]=$average
            $prior[$brand]=$end
        }
        $franchiseDeliveryRevenue = $franchiseSales*$a.OtherFranchiseServices
        $otherRevenue += $franchiseDeliveryRevenue
        $otherOperating += $franchiseDeliveryRevenue*$a.DirectSupplyMargin
        $corpRevenue=$franchiseSales*$a.CorpSupply
        $corpGandA=$a.CorpNetGandA*(1+$a.CorpGrowthElasticity*(($brandSales.K+$brandSales.P+$brandSales.A+$otherRevenue+$corpRevenue)/$baseRevenue-1))
        $corpProfit=$corpRevenue*$a.CorpSupplyMargin-$corpGandA
        $specialCost=[decimal]0
        if ($Id -eq 'G4') { $specialCost=[decimal]$cfg.Relaunch[$i] }
        $revenue=$brandSales.K+$brandSales.P+$brandSales.A+$otherRevenue+$corpRevenue
        $ebit=$brandProfit.K+$brandProfit.P+$brandProfit.A+$otherOperating+$corpProfit-$specialCost
        $capex=$builds+$companySales*$a.MaintainCapex+$system*$a.CorpCapexSystemRatio+$otherAverage*[decimal]'.006'
        if ($Id -eq 'G2' -and $year -le 5) { $capex+=[decimal]'.0025'*$companySales }
        if ($Id -eq 'G4' -and $year -ge 2 -and $year -le 4) { $capex+=[decimal]'.3'*$specialCost }
        $da=[math]::Min($fixed+$capex,$fixed*$a.DABeginningCapital+$capex*$a.DACurrentCapex)
        $fixed+=$capex-$da
        if ($Id -eq 'G4' -and $year -eq $cfg.DisposalPeriod) { $fixed-=$cfg.FixedAssetsSold }
        $prior.O=$otherEnd
        [pscustomobject]@{
            Revenue=$revenue; K=$brandSales.K; P=$brandSales.P; O=$otherRevenue+$brandSales.A; Corp=$corpRevenue
            KProfit=$brandProfit.K; PProfit=$brandProfit.P; OProfit=$otherOperating+$brandProfit.A; CorpProfit=$corpProfit-$specialCost
            EBIT=$ebit; Food=$foodTotal; Labor=$laborTotal; Occupancy=$occupancyTotal; Royalty=$royaltyTotal
            Capex=$capex; DA=$da; OtherInvestment=$a.LeaseDepositsPerOwnedSite*$newOwned
            KUnits=$brandCount.K; PUnits=$brandCount.P; OUnits=$otherAverage+$brandCount.A; SystemSales=$system
        }
    }
}

function Get-CaseValue([string]$Id, $a, $b, [decimal]$Rate, [string]$Sensitivity='Base') {
    $case=$Cases[$Id]
    if ($Id -eq 'D1') {
        $assets=[decimal]$Recovery.CashAndDeposits*$Recovery.CashRecovery +
            $Recovery.OtherInvestments*$Recovery.InvestmentRecovery + $Recovery.OperatingCurrent*$Recovery.CurrentRecovery +
            $Recovery.Fixed*$Recovery.FixedRecovery + $Recovery.Trademarks*$Recovery.BrandRecovery + $Recovery.Other*$Recovery.OtherRecovery
        $claims=[decimal]$Recovery.Debt + $Recovery.TradeAndOtherClaims + $Recovery.LeaseAndExitClaims + $Recovery.ProcessCosts + $Recovery.TaxAndPriority
        $recovery=$assets-$claims
        $pv=$recovery/(1+$Rate)
        return [pscustomobject]@{
            Id=$Id; Raw=$pv/$Shares; Value=[math]::Max([decimal]0,$pv)/$Shares; PV=$pv; TerminalPV=0
            Excess=0; RecoveryAssets=$assets; RecoveryClaims=$claims; Rows=@(); Probability=$case.Probability
        }
    }

    $fiscals=@(Get-FiscalForecast $Id $a)
    $openingDateWC=[decimal]$b.WC
    $openingDebt=[decimal]$b.Debt
    $openingFixed=[decimal]$b.Fixed
    $openingOther=[decimal]$b.Other
    $openingMinority=[decimal]$b.Minority
    $openingCommon=[decimal]$b.Common
    $openingCash=[decimal]$b.Cash
    $p4Revenue = [decimal]$Q4.K + $Q4.P + $Q4.O + $Q4.Corp
    $startingRevenue = $p4Revenue + [decimal]$NineMonths.K + $NineMonths.P + $NineMonths.O + $NineMonths.Corp
    $priorAnnualRevenue = $startingRevenue
    $baseFields = @('K','P','O','Corp','KProfit','PProfit','OProfit','CorpProfit','Capex','DA','OtherInvestment')
    $discount = [decimal]1
    $discountStep = [decimal]1/(1+$Rate)
    $pv = [decimal]0
    $rows = @()
    $growth=$a.Growth
    if ($growth -ge $Rate) { throw 'Terminal growth must be below discount rate.' }
    $terminalR=$BaseRate+($case.ReturnR-$BaseRate)*$a.ReturnScale
    $renewalCapital=[decimal]0
    for ($n=1; $n -le 10; $n++) {
        $f=$fiscals[$n-1]
        $row=[ordered]@{ Period=$n }
        foreach ($field in $baseFields) {
            if ($n -eq 1) {
                $q4Name=$field
                if ($field -eq 'OtherInvestment') { $q4Name='Other' }
                $row[$field]=[decimal]$Q4[$q4Name]*$b.Remaining+[decimal]$f.$field*(1-$a.InitialYearWeight)
            } else {
                $row[$field]=Get-Blend $fiscals[$n-2].$field $f.$field $a.InitialYearWeight
            }
        }
        $row.Revenue=$row.K+$row.P+$row.O+$row.Corp
        $row.Growth=$row.Revenue/$priorAnnualRevenue-1
        $row.Ebit=$row.KProfit+$row.PProfit+$row.OProfit+$row.CorpProfit
        $row.KUnits=$f.KUnits
        $row.PUnits=$f.PUnits
        $row.OUnits=$f.OUnits
        $row.SystemSales=$f.SystemSales
        $row.Food=$f.Food
        $row.Labor=$f.Labor
        $row.Occupancy=$f.Occupancy
        $row.Royalty=$f.Royalty
        $row.DisposalFixed=[decimal]0
        $row.DisposalOther=[decimal]0
        $row.DisposalMinority=[decimal]0
        $row.EventCash=[decimal]0
        $mandatoryPaydown=[decimal]0
        $nciRate=$a.Nci
        if ($Id -eq 'G4' -and $n -ge $case.DisposalPeriod) { $nciRate=$a.Nci/[decimal]3 }
        if ($Id -eq 'G4' -and $n -eq $case.DisposalPeriod) {
            $row.DisposalFixed=[decimal]$case.FixedAssetsSold
            $row.DisposalOther=[decimal]$case.OtherAssetsSold
            $row.DisposalMinority=[decimal]$case.NciBookSold
            $row.EventCash=$a.G4Proceeds
            $mandatoryPaydown=[decimal]$case.NetFinancingRepayment
        }
        if ($Id -eq 'G5' -and $n -eq $case.PaymentYear) { $row.EventCash=-$a.G5Charge }
        $targetWC=$row.Revenue*$a.NetWC
        if ($n -le 3) {
            $openRatio=$b.WC/$startingRevenue
            $targetWC=$row.Revenue*(Get-Blend $openRatio $a.NetWC ([decimal](3-$n)/3))
        }
        $terminalCash=$b.Cash*(1+[decimal]'.012'*$n)
        if ($Sensitivity -eq 'PreFade' -and $n -gt 6) {
            $anchor=$rows[5]
            foreach ($key in @('KProfit','PProfit','OProfit','CorpProfit','Capex','DA')) {
                $row[$key]=$anchor.$key/$anchor.Revenue*$row.Revenue
            }
            $row.Ebit=$row.KProfit+$row.PProfit+$row.OProfit+$row.CorpProfit
            $targetWC=$anchor.WCBalance/$anchor.Revenue*$row.Revenue
        }
        if ($Sensitivity -ne 'PreFade' -and $n -gt 6) {
            # Phase in steady capital renewal as the installed estate ages.
            $priorRenewalDA=$renewalCapital*$a.DABeginningCapital
            $row.DA+=$priorRenewalDA
            $steadyNetInvestment=$growth/$terminalR*$row.Ebit*(1-$a.Tax)
            $steadyWC=($targetWC+$terminalCash)*$growth
            $requiredCapexNetDA=$steadyNetInvestment-$steadyWC-$row.OtherInvestment
            $ramp=[decimal]($n-6)/4
            $renewalSpend=[math]::Max([decimal]0,($requiredCapexNetDA-($row.Capex-$row.DA))/(1-$a.DACurrentCapex))*$ramp
            $renewalDA=$renewalSpend*$a.DACurrentCapex
            $row.Capex+=$renewalSpend
            $row.DA+=$renewalDA
            $renewalCapital+=$renewalSpend-$renewalDA-$priorRenewalDA
        }
        $row.Margin=$row.Ebit/$row.Revenue
        $row.WCInvestment=$targetWC-$openingDateWC + ($terminalCash-$openingCash)
        $row.WCBalance=$targetWC
        $row.CashBalance=$terminalCash
        $row.Interest=$openingDebt*$a.BorrowRate
        $row.Tax=[math]::Max([decimal]0,($row.Ebit-$row.Interest)*$a.Tax)
        $row.MinorityIncome=[math]::Max([decimal]0,$row.Ebit*(1-$a.Tax)*$nciRate)
        $row.CommonNI=$row.Ebit-$row.Interest-$row.Tax-$row.MinorityIncome
        $row.MinorityInvestment=($row.Capex-$row.DA+$row.WCInvestment+$row.OtherInvestment)*$nciRate
        $row.CommonCapex=$row.Capex*(1-$nciRate)
        $row.CommonDA=$row.DA*(1-$nciRate)
        $row.CommonWC=$row.WCInvestment*(1-$nciRate)
        $row.CommonOther=$row.OtherInvestment*(1-$nciRate)
        $row.CommonNetInvestment=$row.CommonCapex-$row.CommonDA+$row.CommonWC+$row.CommonOther
        $row.Borrowing=-$mandatoryPaydown
        if ($Sensitivity -ne 'NoNewBorrowing') {
            $row.Borrowing+=$b.L*$row.CommonNetInvestment
        } else {
            $row.Borrowing+=[math]::Min([decimal]0,$b.L*$row.CommonNetInvestment)
        }
        $row.FinancingDebt=$openingDebt+$row.Borrowing
        $row.OwnerCF=$row.CommonNI-$row.CommonNetInvestment+$row.Borrowing+$row.EventCash
        $row.FixedBalance=$openingFixed+$row.Capex-$row.DA-$row.DisposalFixed
        $row.OtherBalance=$openingOther+$row.OtherInvestment-$row.DisposalOther
        $row.MinorityBalance=$openingMinority+$row.MinorityInvestment-$row.DisposalMinority
        $eventEarnings=$row.EventCash-$row.DisposalFixed-$row.DisposalOther+$row.DisposalMinority
        $row.CommonBalance=$openingCommon+$row.CommonNI+$eventEarnings-$row.OwnerCF
        $row.InvestedCapital=$row.FixedBalance+$row.WCBalance+$row.CashBalance+$row.OtherBalance
        $row.BalanceCheck=$row.InvestedCapital-$row.FinancingDebt-$row.MinorityBalance-$row.CommonBalance
        if ([math]::Abs($row.BalanceCheck) -gt [decimal]'.00001') { throw "Balance sheet failed: $Id period $n" }
        $discount*=$discountStep
        $row.PV=$row.OwnerCF*$discount
        $pv+=$row.PV
        $priorAnnualRevenue=$row.Revenue
        $openingDateWC=$row.WCBalance
        $openingCash=$row.CashBalance
        $openingDebt=$row.FinancingDebt
        $openingFixed=$row.FixedBalance
        $openingOther=$row.OtherBalance
        $openingMinority=$row.MinorityBalance
        $openingCommon=$row.CommonBalance
        $rows+=([pscustomobject]$row)
    }
    $last=$rows[-1]
    $terminalRevenue=$last.Revenue*(1+$growth)
    $terminalEbit=$last.Margin*$terminalRevenue
    $terminalInterest=$openingDebt*$a.BorrowRate
    $terminalNci=$terminalEbit*(1-$a.Tax)*$nciRate
    $terminalNopat=$terminalEbit*(1-$a.Tax)-$terminalNci
    $terminalNI=$terminalNopat-$terminalInterest*(1-$a.Tax)
    $terminalInvestment=$growth/$terminalR*$terminalNopat
    $terminalDebt=$b.L*$terminalInvestment
    if ($Sensitivity -eq 'NoNewBorrowing') { $terminalDebt=0 }
    $terminalCF=$terminalNI-$terminalInvestment+$terminalDebt
    $terminalValue=$terminalCF/($Rate-$growth)
    $terminalPV=$terminalValue*$discount
    $gross=$pv+$terminalPV+$b.Excess
    $terminalWorkingCapital=($last.WCBalance+$last.CashBalance)*$growth*(1-$nciRate)
    $terminalOther=$last.CommonOther*(1+$growth)
    $terminalDA=$last.CommonDA*(1+$growth)
    $terminalCapex=$terminalDA+$terminalInvestment-$terminalWorkingCapital-$terminalOther
    [pscustomobject]@{
        Id=$Id; Probability=$case.Probability; Raw=$gross/$Shares; Value=[math]::Max([decimal]0,$gross)/$Shares
        PV=$pv; TerminalPV=$terminalPV; Excess=$b.Excess; Rows=$rows
        TerminalR=$terminalR; ReinvestShare=$growth/$terminalR; TerminalNI=$terminalNI
        TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalRevenue=$terminalRevenue
        TerminalEbit=$terminalEbit; TerminalNetInvestment=$terminalInvestment; TerminalCapex=$terminalCapex
        TerminalDA=$terminalDA; TerminalWC=$terminalWorkingCapital; TerminalOther=$terminalOther
        TerminalBorrowing=$terminalDebt; TerminalCF=$terminalCF; TerminalValue=$terminalValue
    }
}

function Invoke-Value($Override, [decimal]$Rate=$BaseRate, [string]$Sensitivity='Base') {
    $a=Get-Settings $Override
    $b=Get-Balance $a
    # The next fiscal year is missing its last 27 days. Forecast Q4 is 23.5%
    # of a normal fiscal year; apply that same daily seasonality in later years.
    $a.InitialYearWeight=$b.Remaining*[decimal]'.235'
    [decimal]$weighted=0
    $values=[ordered]@{}
    foreach ($id in $Cases.Keys) {
        $result=Get-CaseValue $id $a $b $Rate $Sensitivity
        $values[$id]=$result
        $weighted+=$result.Value*$result.Probability
    }
    @{ Values=$values; Weighted=$weighted; Balance=$b; Settings=$a }
}

function Get-HistoricalCapital($h) {
    [decimal]$h.Equity+$h.Debt+$h.DividendPayable-($h.CashAndDeposits-$h.OperatingAndRestricted+$h.Investments)
}

$base=Invoke-Value $null
$fy24=Get-HistoricalCapital $History.Fy24
$fy25=Get-HistoricalCapital $History.Fy25
'Rate {0:N4}, g {1:N4}, L {2:P4}, excess {3:N2}, shares {4:N6}' -f
    $BaseRate,$Rates.Growth,$base.Balance.L,$base.Balance.Excess,$Shares
'Capital FY24 {0:N2}, FY25 {1:N2}, September 2026 {2:N2}; FY25 ROIC {3:P2}; TTM ROIC proxy {4:P2}' -f
    $fy24,$fy25,$base.Balance.SepCapital,
    ($History.Fy25.Ebit*(1-$Economics.Tax)/(($fy24+$fy25)/2)),
    ($History.TtmEbit*(1-$Economics.Tax)/(($fy25+$base.Balance.SepCapital)/2))
'Elapsed Q4 owner cash {0:N2}, available liquid {1:N2}, opening IC {2:N2}, opening NWC {3:N2}' -f
    $base.Balance.ElapsedCash,$base.Balance.AvailableLiquid,$base.Balance.Capital,$base.Balance.WC

foreach ($r in $base.Values.Values) {
    if ($r.Id -eq 'D1') {
        '{0}: recoverable assets {1:N2}, prior claims {2:N2}, PV unfloored {3:N2}, per share raw {4:N2}' -f
            $r.Id,$r.RecoveryAssets,$r.RecoveryClaims,$r.PV,$r.Raw
        continue
    }
    '{0}: value {1:N2}; P5 {2:N0}, P10 {3:N0}; P10 margin {4:P2}, growth {5:P2}; PV10 {6:N0}, PV terminal {7:N0}; terminal R {8:P2}, investment/NOPAT {9:P2}' -f
        $r.Id,$r.Value,$r.Rows[4].Revenue,$r.Rows[9].Revenue,$r.Rows[9].Margin,$r.Rows[9].Growth,$r.PV,$r.TerminalPV,$r.TerminalR,$r.ReinvestShare
}
'Weighted value {0:N4}' -f $base.Weighted

if ($Mode -eq 'All') {
    $down=Invoke-Value $null ($BaseRate-[decimal]'.01')
    $up=Invoke-Value $null ($BaseRate+[decimal]'.01')
    $noBorrow=Invoke-Value $null $BaseRate 'NoNewBorrowing'
    $preFade=Invoke-Value $null $BaseRate 'PreFade'
    foreach ($id in $Cases.Keys) {
        '{0} sensitivities: {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $id,
            $down.Values[$id].Value,$up.Values[$id].Value,$noBorrow.Values[$id].Value,$preFade.Values[$id].Value
    }
    'Weighted sensitivities: {0:N2} | {1:N2} | {2:N2} | {3:N2}' -f $down.Weighted,$up.Weighted,$noBorrow.Weighted,$preFade.Weighted
}
if ($Mode -ne 'Base') {
    $ranking=foreach ($key in $Ranges.Keys) {
        $lo=Invoke-Value @{$key=$Ranges[$key][0]}
        $hi=Invoke-Value @{$key=$Ranges[$key][1]}
        [pscustomobject]@{ Field=$key; Low=$Ranges[$key][0]; High=$Ranges[$key][1]; LowValue=$lo.Weighted; HighValue=$hi.Weighted; Move=[math]::Abs($hi.Weighted-$lo.Weighted) }
    }
    foreach ($item in ($ranking | Sort-Object Move -Descending)) {
        'Screen {0}: {1} to {2}; weighted {3:N4} | {4:N4}; spread {5:N4}' -f $item.Field,$item.Low,$item.High,$item.LowValue,$item.HighValue,$item.Move
    }
}
if ($WriteTables) {
    foreach ($id in $Cases.Keys) {
        $r=$base.Values[$id]
        if ($r.Rows.Count -eq 0) { continue }
        $r.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id.csv") -Encoding UTF8 -NoTypeInformation
    }
    $base.Values.Values | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -Encoding UTF8 -NoTypeInformation
    if ($null -ne $ranking) {
        $ranking | Sort-Object Move -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-screen.csv') -Encoding UTF8 -NoTypeInformation
    }
}






