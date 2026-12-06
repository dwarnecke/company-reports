$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions and Class B-equivalent shares in billions.
# Treasury daily nominal par curve and Damodaran adjusted-payout ERP.
[decimal]$riskFree = 0.0493
[decimal]$erp = 0.0441
[datetime]$asOf = '2026-11-30'
[decimal]$shareCount = (480476 * [decimal]1500 + [decimal]1403805594) / 1000000000
[decimal]$taxRate = 0.235
[decimal]$baseCoupon = 0.041
[decimal]$terminalCoupon = 0.048
[decimal]$sbcRate = 0.0005
[decimal]$openingDebt = [decimal]45.767 + [decimal]85.016
[decimal]$reportedAssets = 1303.907
[decimal]$reportedLiabilities = 540.279
[decimal]$operatingCashFloor = 30
[decimal]$insuranceCash = [decimal]230.941 - [decimal]15.400 - [decimal]0.330
[decimal]$insuranceBonds = 16.933
[decimal]$insuranceStocks = [decimal]333.359 + [decimal]0.330
[decimal]$excludedBook = [decimal]136.739 - $operatingCashFloor + [decimal]2.305 + [decimal]8.831
[decimal]$excludedNet = [decimal]136.739 - $operatingCashFloor + [decimal]2.305 + [decimal]7.398 - [decimal]0.700
[decimal]$buybackCash = 2
[decimal]$buybackSettled = [decimal]14.409 - [decimal]13.757
[decimal]$q4Capex = [decimal]4.70 + [decimal]2.20
[decimal]$q4DA = 3.75
[decimal]$q4WC = 0.70
[decimal]$q4Other = 0.15
[decimal]$q4PortfolioIncome = 3.50
[decimal]$equityEarnings = 0.95
[decimal]$affiliateGrowth = 0.03
# 2026 Q3 Form 10-Q Note 5, nine months 2026 and 2025, OXY common + Berkadia.
[decimal]$affiliateDistributions = (([decimal]0.201 + [decimal]0.050 + [decimal]0.183 + [decimal]0.072) / 2) * 4 / 3
[decimal]$corporateExpense = 1.55
[decimal]$eliminations = 1.35
[decimal]$minorityIncome = 0.35
[decimal]$basePension = 0.095
[decimal]$saleCash = 1.700
[decimal]$saleAssets = 1.894
[decimal]$saleLiabilities = 0.247
[decimal]$saleP1Revenue = 0.25
[decimal]$saleP2Revenue = 0.30
[decimal]$saleP2Margin = 0.20
[decimal]$floatPerPremium = 1.75
[decimal]$capitalPerPremium = 0.30
[decimal]$initialCashYield = 0.043
[decimal]$lastCashYield = 0.035
[decimal]$bondYield = 0.034
[decimal]$dividendBase = 4.40
[decimal]$dividendGrowth = 0.035
[decimal]$dividendTaxRelief = 0.42
# Berkshire Nov. 19 Form 8-K Item 8.01 and Nov. 17 prospectus supplement.
# Amounts in JPY billions. BOJ Nov. 30 closing USD/JPY bid/ask midpoint.
[decimal]$yenPerDollar = ([decimal]159.62 + [decimal]159.63)/2
[decimal]$issueProceeds = 182.005
[decimal]$issueExpensesUSD = 0.002750
[decimal]$novemberMaturity = 73.400
[decimal]$januaryMaturity = 23.000
[decimal]$januaryCoupon = 0.00203
$yenTranches = @(
    @{ Par=[decimal]92; Coupon=[decimal]0.02624; Due=[datetime]'2029-11-29' }
    @{ Par=[decimal]57.3; Coupon=[decimal]0.03007; Due=[datetime]'2031-12-08' }
    @{ Par=[decimal]16.1; Coupon=[decimal]0.03313; Due=[datetime]'2033-11-29' }
    @{ Par=[decimal]2.7; Coupon=[decimal]0.03661; Due=[datetime]'2036-12-08' }
    @{ Par=[decimal]14.2; Coupon=[decimal]0.04571; Due=[datetime]'2056-11-29' }
)
[decimal]$newYenPar = 0
[decimal]$newYenCoupon = 0
foreach ($tranche in $yenTranches) {
    $newYenPar += $tranche.Par
    $newYenCoupon += $tranche.Par*$tranche.Coupon
}
[decimal]$januaryReserve = $januaryMaturity/$yenPerDollar
[decimal]$novDebtDelta = ($newYenPar-$novemberMaturity)/$yenPerDollar
[decimal]$netFreeProceeds = ($issueProceeds-$novemberMaturity-$januaryMaturity)/$yenPerDollar-$issueExpensesUSD
[decimal]$stubNewCoupon = ($newYenCoupon/$yenPerDollar)*11/360
[decimal]$pastQuarter = [decimal]2 / 3
[decimal]$december = [decimal]1 / 3
[decimal]$elevenMonths = [decimal]11 / 12
# 2025 Form 10-K consolidated statements and 2026 Q3 Form 10-Q pp. 4, 7, 33.
# Revenue, costs, interest, pretax, net, parent net, gains, after-tax gains,
# equity impairments, D&A, PP&E purchases, receivables, other assets, other
# liabilities, loss reserves, retroactive reinsurance, unearned, acquisitions, CFO.
$historyReported = [ordered]@{
    FY25 = [decimal[]]@(371444,318473,5069,82459,67260,66968,39078,30737,8255,13476,20927,-2426,-861,429,3088,693,432,1074,45969)
    Sep25 = [decimal[]]@(277212,236788,3771,58003,47993,47769,21868,17243,3760,9927,14725,-5930,-1689,1229,2589,499,2583,918,34777)
    Sep26 = [decimal[]]@(301130,257423,3995,71528,58137,57885,26418,20851,0,10693,16137,-6988,-4448,3826,582,911,2513,16205,33914)
}
# Item 1 Note 22 and Item 2 segment tables, September 2026 Form 10-Q.
$segmentActual = [ordered]@{
    GEICO=@(33882,11405); Primary=@(13886,4622); Reinsurance=@(19147,6408)
    BNSF=@(19512,6917); BHE=@(21166,7770); Manufacturing=@(67241,24001)
    ServiceRetail=@(34852,11979); McLane=@(36381,12327); Pilot=@(42322,16145)
}
# Stage 03 judgment arrays only. The previous model's functions, formulas
# and outputs are not loaded. All comparisons follow the new calculations.
$literalNames = @('segmentInputs','cases','aboveBase','energyCredits','legacyTaxUse','restrictedLegacyTaxUse')
$source = Join-Path $PSScriptRoot '03-model-valuation.ps1'
$tokens = $null
$errors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($source,[ref]$tokens,[ref]$errors)
if ($errors.Count) { throw 'Previous input file does not parse.' }
foreach ($inputName in $literalNames) {
    $matches = @($ast.FindAll({
        param($node)
        $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $node.Left.VariablePath.UserPath -ceq $inputName
    },$false))
    if ($matches.Count -ne 1 -or $matches[0].Right.Find({
        param($node)
        $node -is [System.Management.Automation.Language.CommandAst]
    },$true)) { throw "Invalid literal input $inputName." }
    . ([scriptblock]::Create($matches[0].Extent.Text))
}
$segmentNames = $segmentActual.Keys
$deltaFields = @{
    GEICO=@('GeicoVolume','GeicoPrice','GeicoMargin')
    Primary=@('PrimaryVolume','','')
    Reinsurance=@('ReVolume','','ReMargin')
    BNSF=@('RailVolume','RailPrice','RailMargin')
    BHE=@('BheVolume','','BheMargin')
    Manufacturing=@('MfgVolume','','MfgMargin')
}
$rate = $riskFree + $erp
$loanShare = $openingDebt / ($reportedAssets - $excludedBook - $reportedLiabilities + $openingDebt)
$keys = @('BookRevenue','Costs','Interest','Pretax','Net','ParentNet','Gains','AfterTaxGains','Impairments',
    'DA','Capex','Receivables','OtherAssets','OtherLiabilities','LossReserves','Retro','Unearned','Acquisitions','CFO')

function Compound([decimal]$annualRate,[int]$count) {
    [decimal]$factor = 1
    for ($t = 0; $t -lt $count; $t++) { $factor *= 1 + $annualRate }
    $factor
}
function Near([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([math]::Abs($actual - $expected) -gt [decimal]0.000001) {
        throw "$label differs. Recomputed $actual, compared $expected."
    }
}
function Step([decimal]$first,[decimal]$third,[decimal]$tenth,[int]$year) {
    if ($year -gt 3) { return ($third*(10-$year) + $tenth*($year-3))/7 }
    ($first*(3-$year) + $third*($year-1))/2
}
function Addition($scenario,[string]$field,[int]$index) {
    if ($field -and $scenario.ContainsKey($field)) { return $scenario[$field][$index] }
    [decimal]0
}
$known = [decimal]121 / (Compound ([decimal]0.10) 2)
if ($known -ne 100) { throw 'Known decimal check failed.' }
Write-Output "Known decimal check: $known."
$trailing = [ordered]@{}
for ($index = 0; $index -lt $keys.Count; $index++) {
    $trailing[$keys[$index]] = $historyReported.FY25[$index] - $historyReported.Sep25[$index] + $historyReported.Sep26[$index]
}
$trailing['OperatingIncome'] = $trailing.BookRevenue - $trailing.Costs + $trailing.Interest
$trailing['CashWorkingCapital'] = -($trailing.Receivables + $trailing.OtherAssets + $trailing.OtherLiabilities)
$trailing['InsuranceReserveCashLines'] = $trailing.LossReserves + $trailing.Retro + $trailing.Unearned
$trailing['ParentIncomeExGainsImpairments'] = $trailing.ParentNet - $trailing.AfterTaxGains + $trailing.Impairments
foreach ($metric in $trailing.Keys) { Write-Output ('TTM {0}: {1}' -f $metric,$trailing[$metric]) }

$fy26 = @{}
[decimal]$q4Earnings = $q4PortfolioIncome - $corporateExpense / 4
[decimal]$q4Sales = $q4PortfolioIncome - $eliminations / 4
foreach ($segment in $segmentNames) {
    $profile = $segmentInputs[$segment]
    Near ($profile[0]*1000) $segmentActual[$segment][0] "9M input $segment"
    Near ($profile[1]*1000) $segmentActual[$segment][1] "Q3 input $segment"
    $fy26[$segment] = $segmentActual[$segment][0] / [decimal]1000 + $profile[2]
    $q4Earnings += $profile[2] * $profile[3]
    $q4Sales += $profile[2]
}
$probability = [decimal]0
foreach ($id in $cases.Keys) { $probability += $cases[$id].Prob }
if ($probability -ne 1) { throw 'Prior probabilities do not total one.' }

function Rebuild([string]$id,[decimal]$discount,[int]$corrections,[string]$test) {
    $case = $cases[$id]
    if ($id -eq 'I') {
        [decimal]$recoveryAssets = [decimal]394.517*[decimal]0.98 + [decimal]356.165*[decimal]0.48 +
            [decimal]121.866*[decimal]0.50 + [decimal]246.343*[decimal]0.48 + [decimal]67.343*[decimal]0.45
        [decimal]$claims = $reportedLiabilities - [decimal]92.322 + 65 + 25 + 250
        if ($corrections -ge 4) {
            $recoveryAssets += $netFreeProceeds*[decimal]0.98
            $claims += $novDebtDelta-$januaryReserve
        }
        $raw = ($recoveryAssets - $claims) / (Compound $discount 3)
        return [pscustomobject]@{ Raw=$raw/$shareCount; Value=[math]::Max($raw,[decimal]0)/$shareCount
            RecoveredAssets=$recoveryAssets; Claims=$claims }
    }
    $scenario = @{}
    if ($aboveBase.ContainsKey($id)) { $scenario = $aboveBase[$id] }
    [decimal]$retention = 0
    if ($corrections -ge 3) { $retention = $equityEarnings - $affiliateDistributions }
    [decimal]$stubSbc = 0
    if ($corrections -ge 2) { $stubSbc = $sbcRate * $q4Sales }
    $q4Income = ($q4Earnings-$stubSbc-$openingDebt*$baseCoupon/4)*(1-$taxRate) +
        [decimal]0.55 + [decimal]0.12 + ($equityEarnings-$minorityIncome)/4
    $stubInvestment = ($q4Capex-$q4DA+$q4WC+$q4Other+$retention/4)*$pastQuarter
    $excess = $excludedNet + $q4Income*$pastQuarter - $stubInvestment - $buybackCash - $buybackSettled

    $capitalOld = $reportedAssets - $excludedBook + $stubInvestment
    $operatingLiab = $reportedLiabilities - $openingDebt - $buybackSettled
    $debt = $openingDebt
    $equity = $reportedAssets - $excludedBook - $reportedLiabilities + $stubInvestment + $buybackSettled
    if ($corrections -ge 4) {
        $excess += $netFreeProceeds-$stubNewCoupon*(1-$taxRate)
        $capitalOld += $januaryReserve
        $debt += $novDebtDelta
        $equity += $januaryReserve-$novDebtDelta
    }
    $cash = $insuranceCash
    $commonStocks = $insuranceStocks
    $balanceAssets = $capitalOld
    Near ($balanceAssets-$operatingLiab-$debt) $equity "$id opening balance"
    $prev = $fy26.Clone()
    $prevPremium = $prev.GEICO + $prev.Primary + $prev.Reinsurance
    [decimal]$dealRevenueRunRate = 0
    [decimal]$priorDealRevenue = 0
    [decimal]$pv = 0
    [decimal]$df = 1
    $debtFunding = $loanShare
    if ($test -eq 'NoDebt') { $debtFunding = [decimal]0 }
    $annual = [System.Collections.Generic.List[object]]::new()
    $pin = $null
    for ($year=1; $year -le 10; $year++) {
        $i = $year-1
        $gFactor = Compound $case.G $i
        $affiliateFactor = Compound $affiliateGrowth $i
        [decimal]$sales = 0
        [decimal]$segmentProfit = 0
        [decimal]$premium = 0
        [decimal]$railUtilityProfit = 0
        [decimal]$da = 0
        [decimal]$capex = 0
        [decimal]$wc = 0
        if ($year -eq 1 -and $corrections -ge 1) {
            $da = $q4DA*$december
            $capex = $q4Capex*$december
            $wc = $q4WC*$december
        }
        foreach ($seg in $segmentNames) {
            $a = $segmentInputs[$seg]
            $fields = @('','','')
            if ($deltaFields.ContainsKey($seg)) { $fields = $deltaFields[$seg] }
            $volume = (Step $a[4] $a[6] $a[8] $year) + (Addition $scenario $fields[0] $i)
            $price = (Step $a[5] $a[7] $a[9] $year) + (Addition $scenario $fields[1] $i)
            $margin = (Step $a[10] $a[11] $a[12] $year) + (Addition $scenario $fields[2] $i)
            $segmentSales = $prev[$seg]*(1+$volume)*(1+$price)
            $segmentEbit = $segmentSales*$margin
            $capitalRate = Step $a[15] $a[16] $a[17] $year
            $daRate = ($a[13]*(10-$year) + $a[14]*($year-1))/9
            if ($year -eq 1) {
                $fiscal27 = $segmentSales
                if ($seg -eq 'BHE') { $fiscal27 -= $saleP1Revenue/$elevenMonths }
                $periodSales = $a[2]*$december + $fiscal27*$elevenMonths
                $segmentEbit = $a[2]*$a[3]*$december + $fiscal27*$margin*$elevenMonths
                if ($corrections -ge 1) {
                    $da += $fiscal27*$elevenMonths*$daRate
                    $capex += $fiscal27*$elevenMonths*$capitalRate
                    $wc += ($fiscal27-$fy26[$seg])*$elevenMonths*$a[18]
                } else {
                    $segCapexQ4 = $a[2]*$capitalRate
                    if ($seg -eq 'BNSF') { $segCapexQ4 = [decimal]1.15 }
                    if ($seg -eq 'BHE') { $segCapexQ4 = [decimal]3.55 }
                    $da += $periodSales*$daRate
                    $capex += $fiscal27*$elevenMonths*$capitalRate+$segCapexQ4*$december
                    $wc += ($periodSales-$prev[$seg])*$a[18]
                }
                $segmentSales = $periodSales
            } else {
                if ($seg -eq 'BHE' -and $year -eq 2) {
                    $segmentSales -= $saleP2Revenue
                    $segmentEbit -= $saleP2Revenue*$saleP2Margin
                }
                $da += $segmentSales*$daRate
                $capex += $segmentSales*$capitalRate
                $wc += ($segmentSales-$prev[$seg])*$a[18]
            }
            $sales += $segmentSales
            $segmentProfit += $segmentEbit
            if ($seg -in @('GEICO','Primary','Reinsurance')) { $premium += $segmentSales }
            if ($seg -in @('BNSF','BHE')) { $railUtilityProfit += $segmentEbit }
            $prev[$seg] = $segmentSales
        }
        $projectSpend = (Addition $scenario 'Capex' $i) + (Addition $scenario 'SystemsCapex' $i)
        $capex += $projectSpend
        [decimal]$advance = 0
        if ($id -eq 'C') { $advance = $projectSpend*$scenario.Advances; $wc -= $advance }
        $acquired = Addition $scenario 'DealCash' $i
        if ($id -eq 'B') {
            $dealRevenueRunRate *= 1+$scenario.SalesOrganic
            $newSales = $acquired*$scenario.SalesPerDealDollar
            $dealSales = $dealRevenueRunRate + $newSales/2
            $sales += $dealSales
            $segmentProfit += $dealSales*$scenario.Margin
            $da += $dealSales*$scenario.Da
            $capex += $dealSales*$scenario.CapexRatio
            $wc += ($dealSales-$priorDealRevenue)*$scenario.Wc
            $dealRevenueRunRate += $newSales
            $priorDealRevenue = $dealSales
        }
        $floatFunding = ($premium-$prevPremium)*$floatPerPremium
        $prevPremium = $premium
        $extraCapital = [math]::Max([decimal]0,$floatFunding/$floatPerPremium)*$capitalPerPremium
        $creditsUsed = $legacyTaxUse[$i]
        if ($id -eq 'G') { $creditsUsed = $restrictedLegacyTaxUse[$i] }
        $pension = $basePension*$gFactor
        $assetRetention = $retention*$affiliateFactor
        $other = $acquired + $extraCapital + $pension - $creditsUsed + $assetRetention + (Addition $scenario 'Capital' $i)
        [decimal]$saleLiab = 0
        [decimal]$saleGain = 0
        if ($year -eq 1) {
            $other -= $saleCash
            $saleLiab = $saleLiabilities
            $saleGain = $saleCash-$saleAssets+$saleLiab
        }
        $mark = Addition $scenario 'EquityShock' $i
        $loss = Addition $scenario 'ExtraordinaryClaims' $i
        $cashYield = ($initialCashYield*(10-$year) + $lastCashYield*($year-1))/9
        $div = $dividendBase*(Compound $dividendGrowth $i)*(1-(Addition $scenario 'DividendLoss' $i))
        $portfolio = ($cash+$operatingCashFloor)*$cashYield+$insuranceBonds*$bondYield+$div
        $revenue = $sales+$portfolio-$eliminations*$gFactor
        $sbc = $revenue*$sbcRate
        $ebit = $segmentProfit+$portfolio-$corporateExpense*$gFactor-$loss-$sbc
        if ($year -eq 3) {
            $pin = @{ Margin=($ebit+$loss)/$revenue; Capex=$capex/$revenue; DA=$da/$revenue; WC=$wc/$revenue }
        }
        if ($test -eq 'Pinned' -and $year -gt 3) {
            $ebit = $pin.Margin*$revenue-$loss
            $capex = $pin.Capex*$revenue
            $da = $pin.DA*$revenue
            $wc = $pin.WC*$revenue
        }
        [decimal]$credit = $energyCredits[$i] + (Addition $scenario 'Credit' $i) -
            (Addition $scenario 'CreditReduction' $i)
        $preferredCoupon = $baseCoupon + ($terminalCoupon-$baseCoupon)*$i/10
        if ($id -eq 'G' -and $i -gt 0) { $preferredCoupon += $scenario.AdditionalSpread }
        $interest = $debt*$preferredCoupon
        [decimal]$reserveUsed = 0
        if ($corrections -ge 4) {
            $start = $asOf.AddYears($i)
            $end = $asOf.AddYears($year)
            foreach ($tranche in $yenTranches) {
                if ($tranche.Due -le $start) { continue }
                $through = $end
                if ($tranche.Due -lt $end) { $through = $tranche.Due }
                $proportion = [decimal]($through-$start).Days / ($end-$start).Days
                $interest += ($tranche.Par/$yenPerDollar)*($tranche.Coupon-$preferredCoupon)*$proportion
            }
            if ($year -eq 1) {
                $januaryFraction = [decimal](([datetime]'2027-01-25')-$asOf).Days / ($end-$start).Days
                $interest += $januaryReserve*($januaryCoupon*$januaryFraction-$preferredCoupon)
                $reserveUsed = $januaryReserve
            }
        }
        $relief = $dividendTaxRelief*$div/$dividendBase
        $affiliateNet = $equityEarnings*$affiliateFactor
        $nci = $minorityIncome*$gFactor
        $tax = ($ebit-$interest)*$taxRate-$credit-$relief
        $net = $ebit-$interest-$tax+$affiliateNet-$nci
        $nopat = $ebit*(1-$taxRate)+$credit+$relief+$affiliateNet
        [decimal]$topUp = 0
        if ($year -ge 7) {
            $targetInvestment = ($case.G/$case.Return)*$nopat
            $topUp = [math]::Max([decimal]0,$targetInvestment-($capex-$da+$wc+$other))*($year-6)/4
            if ($test -eq 'Pinned') {
                $other += $topUp
            } else {
                $other += $topUp/2
                $capex += $topUp/2
            }
        }
        $investment = $capex-$da+$wc+$other
        $borrowing = $investment*$debtFunding
        $fcfe = $net+$da-$capex-$wc-$other+$borrowing
        $cash += $floatFunding+$extraCapital
        $commonStocks -= $mark
        $opLiabMovement = $floatFunding+$advance-$pension-$saleLiab
        $balanceAssets += $investment+$opLiabMovement+$saleGain-$mark-$reserveUsed
        $operatingLiab += $opLiabMovement-$mark*[decimal]0.21
        $debt += $borrowing-$reserveUsed
        $equity += $net-$fcfe+$saleGain-$mark*[decimal]0.79
        $residual = $balanceAssets-$operatingLiab-$debt-$equity
        Near $residual 0 "$id period $year balance"
        $df *= 1+$discount
        $pv += $fcfe/$df
        $annual.Add([pscustomobject][ordered]@{
            ID=$id; Period=$year; Date=$asOf.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$revenue; EBIT=$ebit; SBC=$sbc; NetCommon=$net; Interest=$interest; Taxes=$tax
            NOPAT=$nopat; DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$investment
            NewDebt=$borrowing; JanuaryReserveUsed=$reserveUsed; OCF=$fcfe
            OperatingAssets=$balanceAssets; OperatingLiabilities=$operatingLiab
            Debt=$debt; Equity=$equity; Check=$residual; GrowthInvestmentAdjustment=$topUp
            RetainedAffiliateCash=$assetRetention; PeriodPV=$fcfe/$df; RailUtilityEBIT=$railUtilityProfit
        })
    }
    $finalYear = $annual[9]
    $termNopat = $finalYear.NOPAT*(1+$case.G)
    $termRate = $terminalCoupon
    if ($id -eq 'G') { $termRate += $scenario.AdditionalSpread }
    $termNet = $termNopat-$debt*$termRate*(1-$taxRate)-$nci*(1+$case.G)
    $termInvestment = ($case.G/$case.Return)*$termNopat
    Near ($termInvestment/(1+$case.G)) $finalYear.NetInvestment "$id terminal reinvestment join"
    $termCash = $termNet-$termInvestment+$termInvestment*$debtFunding
    $termPV = ($termCash/($discount-$case.G))/$df
    $raw = $pv+$termPV+$excess
    $finalGrowth = $finalYear.Revenue/$annual[8].Revenue-1
    if ([math]::Abs($finalGrowth-$case.G) -gt [decimal]0.02) { throw "$id terminal sales growth gap." }
    [pscustomobject]@{
        Annual=$annual; Raw=$raw/$shareCount; Value=[math]::Max($raw,[decimal]0)/$shareCount
        PV=$pv; TerminalPV=$termPV; TerminalNOPAT=$termNopat; TerminalInvestment=$termInvestment
        TerminalCash=$termCash; TerminalNet=$termNet; Excess=$excess; Pin=$pin; Factor=$df
        StubNet=$q4Income; StubInvestment=$stubInvestment; Growth10=$finalGrowth
        Margin10=$finalYear.EBIT/$finalYear.Revenue
    }
}

$original = @{}
$allAnnual = [System.Collections.Generic.List[object]]::new()
$changes = [System.Collections.Generic.List[object]]::new()
$outcomes = [System.Collections.Generic.List[object]]::new()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $first = Rebuild $id $rate 0 'Base'
    $original[$id] = $first
    $before = $first.Value
    for ($finding = 1; $finding -le 4; $finding++) {
        $corrected = Rebuild $id $rate $finding 'Base'
        if ($before -ne $corrected.Value) {
            $changes.Add([pscustomobject][ordered]@{
                Finding="R$finding"; ID=$id; Probability=$case.Prob; Before=$before
                After=$corrected.Value; WeightedEffect=($corrected.Value-$before)*$case.Prob
            })
        }
        $before = $corrected.Value
    }
    $minus = Rebuild $id ($rate-[decimal]0.01) 4 'Base'
    $plus = Rebuild $id ($rate+[decimal]0.01) 4 'Base'
    $noDebt = Rebuild $id $rate 4 'NoDebt'
    $pinned = Rebuild $id $rate 4 'Pinned'
    $row = [ordered]@{
        ID=$id; Name=$case.Name; Probability=$case.Prob; Recomputed=$first.Value; Raw=$corrected.Raw
        Value=$corrected.Value; Minus=$minus.Value; Plus=$plus.Value; NoDebt=$noDebt.Value; Pinned=$pinned.Value
    }
    if ($id -ne 'I') {
        foreach ($y in $corrected.Annual) { $allAnnual.Add($y) }
        foreach ($field in @('PV','TerminalPV','TerminalNOPAT','TerminalInvestment','TerminalCash','TerminalNet','Excess',
            'Factor','Growth10','Margin10')) { $row[$field] = $corrected.$field }
    }
    $outcomes.Add([pscustomobject]$row)
}

# Cross-checks only, run after independent calculations are complete.
$compareOutcome = Import-Csv (Join-Path $PSScriptRoot '03-model-values.csv')
$compareAnnual = Import-Csv (Join-Path $PSScriptRoot '03-model-annual.csv')
$checkFields = @('Revenue','EBIT','SBC','NetCommon','Interest','Taxes','NOPAT','DA','Capex','WC','Other','NetInvestment',
    'NewDebt','OCF','OperatingAssets','OperatingLiabilities','Debt','Equity','GrowthInvestmentAdjustment')
foreach ($row in $compareAnnual) {
    $replay = $original[$row.ID].Annual[[int]$row.Period-1]
    foreach ($field in $checkFields) { Near $replay.$field $row.$field "$($row.ID) $($row.Period) $field" }
}
foreach ($row in $compareOutcome) {
    $id = $row.ID
    Near $original[$id].Value $row.PerShare "$id reported value"
    Near $original[$id].Raw $row.Unfloored "$id unfloored value"
    Near (Rebuild $id ($rate-[decimal]0.01) 0 'Base').Value $row.Minus "$id rate down"
    Near (Rebuild $id ($rate+[decimal]0.01) 0 'Base').Value $row.Plus "$id rate up"
    Near (Rebuild $id $rate 0 'NoDebt').Value $row.NoDebt "$id zero borrowing"
    Near (Rebuild $id $rate 0 'Pinned').Value $row.Pinned "$id ratios pinned"
    if ($id -ne 'I') {
        foreach ($field in @('PV','TerminalPV','TerminalNOPAT','TerminalInvestment','TerminalCash','TerminalNet')) {
            Near $original[$id].$field $row.$field "$id $field"
        }
    }
}
Write-Output ('Passed {0} annual line reconciliations and nine original values and sensitivity sets.' -f ($compareAnnual.Count*$checkFields.Count))
$allAnnual | Export-Csv (Join-Path $PSScriptRoot '04-refute-annual.csv') -NoTypeInformation
$outcomes | Export-Csv (Join-Path $PSScriptRoot '04-refute-values.csv') -NoTypeInformation
$changes | Export-Csv (Join-Path $PSScriptRoot '04-refute-changes.csv') -NoTypeInformation
[decimal]$beforeTotal = 0
[decimal]$afterTotal = 0
foreach ($row in $outcomes) {
    $beforeTotal += $row.Probability*$row.Recomputed
    $afterTotal += $row.Probability*$row.Value
}
[decimal]$effectTotal = 0
foreach ($group in ($changes | Group-Object Finding)) {
    [decimal]$effect = 0
    foreach ($change in $group.Group) { $effect += $change.WeightedEffect }
    $effectTotal += $effect
    Write-Output ('{0} weighted effect {1:+0.0000;-0.0000;0.0000}' -f $group.Name,$effect)
}
Near ($afterTotal-$beforeTotal) $effectTotal 'weighted value bridge'
Write-Output ('Weighted before {0:F6}, corrected {1:F6}, probability {2}, rate {3}, L {4}, shares {5}.' -f
    $beforeTotal,$afterTotal,$probability,$rate,$loanShare,$shareCount)
Write-Output ('Q4 revenue {0}; normalized net old {1}; SBC-adjusted net {2}; affiliate distributions {3}; original excess {4}; corrected excess {5}; distress recoveries {6}, claims {7}.' -f
    $q4Sales,$original.A.StubNet,(Rebuild A $rate 2 'Base').StubNet,$affiliateDistributions,$original.A.Excess,
    $outcomes[0].Excess,$original.I.RecoveredAssets,$original.I.Claims)
Write-Output ('JPY {0} per USD; new issue par {1}; annual coupon {2}; November net debt increase {3}; January reserve {4}; free proceeds {5}; stub interest {6}; revised I unfloored {7}.' -f
    $yenPerDollar,$newYenPar,($newYenCoupon/$newYenPar),$novDebtDelta,$januaryReserve,$netFreeProceeds,$stubNewCoupon,$outcomes[8].Raw)
$outcomes | Format-Table ID,Probability,@{l='Recomputed';e={'{0:F2}' -f $_.Recomputed}},@{l='Value';e={'{0:F2}' -f $_.Value}},
    @{l='Minus';e={'{0:F2}' -f $_.Minus}},@{l='Plus';e={'{0:F2}' -f $_.Plus}},@{l='NoDebt';e={'{0:F2}' -f $_.NoDebt}},
    @{l='Pinned';e={'{0:F2}' -f $_.Pinned}}
$changes | Sort-Object Finding,ID | Format-Table Finding,ID,Probability,
    @{l='Before';e={'{0:F2}' -f $_.Before}},@{l='After';e={'{0:F2}' -f $_.After}}
$baseYears = @($allAnnual | Where-Object ID -eq A)
Write-Output ('Base P1 revenue {0:F3}, EBIT {1:F3}, D&A {2:F3}, capex {3:F3}, WC {4:F3}; factor 10 {5:F9}.' -f
    $baseYears[0].Revenue,$baseYears[0].EBIT,$baseYears[0].DA,$baseYears[0].Capex,$baseYears[0].WC,$outcomes[0].Factor)
foreach ($caseGroup in ($allAnnual | Group-Object ID)) {
    $years = @($caseGroup.Group)
    $yearTen = $years[9]
    $marginThreeToTen = ($yearTen.EBIT-$years[2].EBIT)/($yearTen.Revenue-$years[2].Revenue)
    $minimumCash = $years[0].OCF
    foreach ($periodRow in $years) { $minimumCash = [math]::Min($minimumCash,$periodRow.OCF) }
    Write-Output ('{0} minimum owner cash {1:F3}; period 3 to 10 incremental margin {2:P2}; period 10 rail and utility EBIT weight {3:P2}.' -f
        $caseGroup.Name,$minimumCash,$marginThreeToTen,($yearTen.RailUtilityEBIT/$yearTen.EBIT))
}
