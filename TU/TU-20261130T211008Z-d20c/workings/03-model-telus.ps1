$ErrorActionPreference = 'Stop'
$fx = [decimal]1 / [decimal]1.4275
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$baseRate = $treasury + $premium
$terminalReturn = [decimal]0.1038
$shares = [decimal]1615
$taxRate = [decimal]0.267
$firstPeriod = [datetime]'2027-11-30'

# All money inputs in the filing and assumption blocks are CAD millions.
function USD([decimal]$cad) { $cad * $fx }
function Sum($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}
function Factor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 1; $year -le $years; $year++) { $factor *= 1 + $rate }
    $factor
}
if ((Factor 0.10 2) -ne [decimal]1.21 -or ([decimal]121 / (Factor 0.10 2)) -ne 100) {
    throw 'Known-answer discount test failed.'
}

$spectrumFunding = USD 469
$spectrumAmortization = USD 53
$putClaim = USD 239
$sep = @{
    Cash = USD 1308
    Reserve = USD 750  # CAD 650 operating and 100 inaccessible
    WorkingAssets = USD (3569 + 280 + 458 + 441 + 330 + 512 + 267 + 571 + 401 + 55 + 13)
    WorkingLiabilities = USD (3903 + 117 + 951 + 455 + 920 - 187 + 22)
    Productive = (USD (15088 + 19799)) - $spectrumFunding
    Goodwill = USD 8097
    OtherAssets = USD (1486 + 82 + 152)
    OtherLiabilities = USD (538 - 52 + 1025 - 98 + 4416)
    Debt = (USD (1576 + 3854 + 25930 - 3238 - 920)) - $spectrumFunding
    NCI = USD 808
    Portfolio = USD (100 + 673 + 253 + 201)
    FinancingHedges = USD (153 - 13 + 31 - 98)
}
function Capital($balance) {
    $balance.Reserve + $balance.WorkingAssets - $balance.WorkingLiabilities +
        $balance.Productive + $balance.Goodwill + $balance.OtherAssets - $balance.OtherLiabilities
}
$leverageShare = $sep.Debt / (Capital $sep)

# External revenue order: mobile service, mobile equipment and other, fixed data,
# fixed voice, fixed equipment and other, Agriculture, Health, Digital.
$nineMonth = @(5273,1423,3536,473,382,272,1586,1984) | ForEach-Object { USD $_ }
$q4 = @(1790,590,1195,155,118,105,550,650) | ForEach-Object { USD $_ }
$fy26 = for ($stream = 0; $stream -lt $q4.Count; $stream++) { $nineMonth[$stream] + $q4[$stream] }
$q4AdjustedEbitda = USD 1745
$q4ContractEquipment = USD 620
$q4Restructuring = USD 185
$q4NonCustomerIncome = USD 15
$q4Rent = USD 184
$q4Sbc = USD 42
$q4Da = USD 900
$q4Capex = USD 600
$q4Working = USD 75
$q4CashTax = USD 40
$q4Nci = USD 6
$q4Interest = $sep.Debt * [decimal]0.051 / 4
$q4OperatingFunding = $spectrumAmortization / 4
$q4Ebit = $q4AdjustedEbitda - $q4Restructuring - $q4NonCustomerIncome - $q4Rent - $q4Da
$q4Ni = $q4Ebit - $q4CashTax - $q4Interest - $q4Nci
$q4Owner = $q4Ni + $q4Da - $q4Capex - $q4Working - $q4OperatingFunding
$octNov = [decimal]2 / 3
$dividendPaid = USD 270
$opening = $sep.Clone()
$opening.Cash += $octNov * $q4Owner - $dividendPaid
$opening.WorkingAssets += $octNov * $q4Working
$opening.Productive += $octNov * ($q4Capex - $q4Da + $q4OperatingFunding)
$opening.Common = (Capital $opening) - $opening.Debt - $opening.NCI
$excessAssets = $opening.Cash - $opening.Reserve + $opening.Portfolio + $opening.FinancingHedges
$excess = $excessAssets - $putClaim
$workingAssetRatio = $sep.WorkingAssets / (Sum $fy26)
$workingLiabilityRatio = $sep.WorkingLiabilities / (Sum $fy26)

# Historical carrying-capital proxy. Each row contains equity, gross debt,
# dividend payable, leased assets, receivables funding, asset financing,
# cash, strategic/portfolio balances, EBIT, impairment, other income, ROU D&A and rent.
$history = [ordered]@{
    FY2023 = @(17302,27453,550,2534,104,0,864,920,2362,0,111,432,671)
    FY2024 = @(16798,29776,605,2775,922,588,869,1058,2804,0,247,532,826)
    FY2025 = @(16579,31459,649,3089,920,537,2621,1164,2363,500,160,570,907)
}

# Driver assumptions by fiscal/calendar run rate. Entries are percentages at
# periods 1, 3, 5 and 10. Interpolation is linear within these intervals.
$paths = [ordered]@{
    W1 = @{ Name='Portfolio Refocus'; Probability=0.35d; G=0.019d
        Revenue=@(@(1.2,2.6,2.5,2.0),@(0.0,1.0,1.0,1.3),@(1.7,3.2,2.7,2.5),@(-6,-5,-4,-3),@(-2,0,1,1.5),@(4,5,4,3),@(4.5,4.5,4,2.7),@(-4,1,2,1.5))
        TechGross=@(69.0,69.8,70.0,69.6); HealthGross=@(53.7,54.5,55.0,54.5); DigitalGross=@(36,36.5,37.5,37)
        Overhead=@(33.5,31.8,31.6,32.0); Da=@(17.7,16.4,15.3,12.8); Capex=@(13.0,12.8,13.0,13.9); Other=@(0.65,0.85,0.95,1.1)
        Working=@(1,1,1,1); DebtRate=@(5.10,5.06,5.05,5.05) }
    W2 = @{ Name='Integrated Repair'; Probability=0.20d; G=0.020d
        Revenue=@(@(1.2,2.5,2.5,2.0),@(0,1,1,1.3),@(1.7,3.0,2.7,2.5),@(-6,-5,-4,-3),@(-2,0,1,1.5),@(4,6,5,3),@(5,6,5,3.1),@(-4,1.5,2.5,1.7))
        TechGross=@(69.0,69.6,70.0,69.6); HealthGross=@(53.7,55,56,55.5); DigitalGross=@(36,37,38,37.5)
        Overhead=@(33.5,32.0,31.5,31.7); Da=@(17.7,16.6,15.5,13.0); Capex=@(13.1,13.0,13.2,14.5); Other=@(0.65,0.9,1.0,1.1)
        Working=@(1,1,1,1); DebtRate=@(5.10,5.15,5.18,5.15) }
    W3 = @{ Name='Access Reset'; Probability=0.20d; G=0.013d
        Revenue=@(@(0.7,1.2,1.5,1.8),@(-0.5,0,0.5,1.0),@(0.5,-1.0,0.0,1.2),@(-6.5,-6,-5,-4),@(-2.5,-1,0,1),@(4,5,4,3),@(4.5,5,4,2.7),@(-4.5,0.5,1.5,1.2))
        TechGross=@(68.5,67.4,66.3,66.0); HealthGross=@(53.7,54.5,55,54.5); DigitalGross=@(35.5,36,36.5,36.5)
        Overhead=@(33.7,32.7,31.9,31.7); Da=@(18.0,17.0,16.0,13.5); Capex=@(13.1,13.0,13.2,13.8); Other=@(0.7,0.9,1.0,1.05)
        Working=@(1,1.03,1.06,1.06); DebtRate=@(5.20,5.40,5.55,5.55) }
    W4 = @{ Name='Quebecor Combination'; Probability=0.15d; G=0.020d
        Revenue=@(@(1.1,2.3,2.5,2.0),@(0,1,1,1.3),@(1.4,2.6,2.5,2.4),@(-6,-5,-4,-3),@(-2,0,1,1.5),@(4,5,4,3),@(4.5,5,4.5,3),@(-4,1,2,1.5))
        TechGross=@(69.0,69.1,69.7,69.4); HealthGross=@(53.7,54.5,55.5,55); DigitalGross=@(36,36.5,37.5,37)
        Overhead=@(33.6,32.3,31.9,32.0); Da=@(17.7,16.6,15.5,13.0); Capex=@(13.1,13.0,13.2,15.6); Other=@(0.65,0.9,1.0,1.1)
        Working=@(1,1,1,1); DebtRate=@(5.10,5.17,5.20,5.20) }
    W5 = @{ Name='Health Recontracting'; Probability=0.05d; G=0.017d
        Revenue=@(@(1.2,2.4,2.5,2.0),@(0,1,1,1.3),@(1.7,3.0,2.7,2.4),@(-6,-5,-4,-3),@(-2,0,1,1.5),@(4,5,4,3),@(3.5,-2.0,-0.5,1.6),@(-4,1,2,1.5))
        TechGross=@(69.0,69.6,70.0,69.6); HealthGross=@(53.0,49.5,47.0,47.5); DigitalGross=@(36,36.5,37.5,37)
        Overhead=@(33.7,32.4,31.9,32.0); Da=@(17.75,16.7,15.6,13.0); Capex=@(13.3,13.3,13.4,14.05); Other=@(0.7,0.9,1.0,1.05)
        Working=@(1,1.03,1.07,1.07); DebtRate=@(5.15,5.23,5.28,5.28) }
}
$unitDrivers = @{
    W1 = @{ 0=@(@(2.0,2.1,1.8,1.4),@(-0.8,0.5,0.7,0.6)); 2=@(@(2.0,2.7,2.2,1.8),@(-0.3,0.5,0.5,0.7)); 6=@(@(2.5,2.8,2.6,1.6),@(2.0,1.7,1.4,1.1)) }
    W2 = @{ 0=@(@(2.0,2.0,1.8,1.4),@(-0.8,0.5,0.7,0.6)); 2=@(@(2.0,2.5,2.2,1.8),@(-0.3,0.5,0.5,0.7)); 6=@(@(3.0,3.5,3.0,2.0),@(2.0,2.5,2.0,1.1)) }
    W3 = @{ 0=@(@(1.9,1.8,1.7,1.4),@(-1.2,-0.6,-0.2,0.4)); 2=@(@(1.6,1.4,1.3,1.4),@(-1.1,-2.4,-1.3,-0.2)); 6=@(@(2.5,3.0,2.5,1.6),@(2.0,2.0,1.5,1.1)) }
    W4 = @{ 0=@(@(1.9,2.0,1.9,1.4),@(-0.8,0.3,0.6,0.6)); 2=@(@(2.0,2.2,2.1,1.7),@(-0.6,0.4,0.4,0.7)); 6=@(@(2.5,3.0,2.8,1.9),@(2.0,2.0,1.7,1.1)) }
    W5 = @{ 0=@(@(2.0,2.0,1.8,1.4),@(-0.8,0.4,0.7,0.6)); 2=@(@(2.0,2.5,2.2,1.7),@(-0.3,0.5,0.5,0.7)); 6=@(@(2.0,-1.3,0.0,1.1),@(1.5,-0.7,-0.5,0.5)) }
}
$sbcRatio = [decimal]0.0085
$deferredTaxRecognition = @(0,90,50,20,0,0,0,0,0,0,0) | ForEach-Object { USD $_ }
$healthSaleFraction = [decimal]0.45
$healthGrossProceeds = USD 1200
$healthNetProceeds = $healthGrossProceeds * [decimal]0.90
$healthBookProductive = USD 700
$healthBookGoodwill = USD 470
$healthStrandedOverhead = @(0,0,55,35,20,10,0,0,0,0,0) | ForEach-Object { USD $_ }
$healthAnnualDaRemoved = USD 100
$healthAnnualCapexRemoved = USD 60
$nciAnnual = USD 24
$qbrClose = 2
$cashConsideration = USD 6.35
$stockConsideration = [decimal]0.17
$qbrShares = [decimal]229.4
$acquisitionDebt = $cashConsideration * $shares
$qbrCombinedShares = $qbrShares + $stockConsideration * $shares
$tuParticipation = $stockConsideration * $shares / $qbrCombinedShares
$qbr = @{
    OpeningRunRate = @(1930,1285,745,208,610,235,790,-115) | ForEach-Object { USD $_ }
    Growth = @(@(6.5,5.0,3.8,2.6),@(3.0,2.8,2.6,2.3),@(-1.4,-1.7,-1.8,-1.0),@(-9,-8,-6,-4),@(1.5,2.0,1.5,1.5),@(6,4,3,2.0),@(1.5,1.0,1.0,1.2),@(2,2,2,1.5))
    Reserve = USD 125
    WorkingAssets = USD (1088.1 + 92.5 + 380.6 + 195.3)
    WorkingLiabilities = USD (1150.1 + 376.5 + 63.2)
    Productive = USD (3219.2 + 3666)
    Goodwill = USD 2891.9
    OtherAssets = USD (51.1 + 778)
    OtherLiabilities = USD (911.5 + 384)
    Debt = USD (645.8 + 204.9 + 5703.3 - 300)
    NCI = USD 242.1
    Excess = USD (135.3 - 125)
}
$qbrRemedyAnnualRevenue = USD 100
$qbrRemedyBook = USD 80
$qbrRemedyProceeds = USD 80
$qbrCashCost = @(0,0,0,95,55,25,0,0,0,0,0) | ForEach-Object { USD $_ }
$qbrOperatingSynergy = @(0,0,0,30,60,80,80,80,80,80,80) | ForEach-Object { USD $_ }
$qbrCapexSynergy = @(0,0,0,35,75,117.5,117.5,117.5,117.5,117.5,117.5) | ForEach-Object { USD $_ }
$qbrRent = [decimal]0.025
$qbrGross = [decimal]0.60
$qbrCashOverhead = @(16.4,16.0,15.8,16.5)
$qbrDa = @(12.8,12.6,12.3,11.7)
$qbrCapex = @(12.5,12.4,12.6,12.65)
$qbrOther = [decimal]0.008
$qbrNci = USD 15
$qbrDebtRate = [decimal]0.045
$acquisitionDebtRate = [decimal]0.065
$reportedNetDebt = USD (25981 + 6781.4)
$reportedAdjustedEbitda = USD (7213 + 2521.1)
$telusCovenant = [decimal]4.25
$restructuringProbability = [decimal]0.05

function Path($knots, [int]$year) {
    $a = [decimal]$knots[0]
    $b = [decimal]$knots[1]
    $c = [decimal]$knots[2]
    $d = [decimal]$knots[3]
    if ($year -le 3) { return $a + ($b - $a) * ($year - 1) / 2 }
    if ($year -le 5) { return $b + ($c - $b) * ($year - 3) / 2 }
    $c + ($d - $c) * ($year - 5) / 5
}

function Run([string]$id, [decimal]$r, [switch]$NoBorrow, [switch]$Freeze) {
    $s = $paths[$id]
    $balance = $opening.Clone()
    $priorStreams = $fy26
    $priorQbr = $qbr.OpeningRunRate
    $qbrBase = Sum $priorQbr
    $priorTotal = Sum $fy26
    $results = [System.Collections.Generic.List[object]]::new()
    $pvTelus = [decimal]0
    $pvCombined = [decimal]0
    $openingQbrDebt = [decimal]0
    $transactionDebt = $acquisitionDebt
    if ($NoBorrow) { $transactionDebt = [decimal]0 }
    $remainingSpectrumFunding = $spectrumFunding - $octNov * $q4OperatingFunding
    $dealAssetScale = [decimal]1
    $closeCash = [decimal]0
    $closeShareValue = [decimal]0
    $closeIc = [decimal]0
    $closeDebt = [decimal]0
    $closeEquity = [decimal]0
    $combinedNci = $nciAnnual
    for ($year = 1; $year -le 10; $year++) {
        $qbrRun = for ($stream = 0; $stream -lt $priorQbr.Count; $stream++) {
            $priorQbr[$stream] * (1 + (Path $qbr.Growth[$stream] $year) / 100)
        }
        $current = for ($stream = 0; $stream -lt $priorStreams.Count; $stream++) {
            $driver = $unitDrivers[$id][$stream]
            if ($null -ne $driver) {
                $priorStreams[$stream] * (1 + (Path $driver[0] $year) / 100) * (1 + (Path $driver[1] $year) / 100)
            } else {
                $priorStreams[$stream] * (1 + (Path $s.Revenue[$stream] $year) / 100)
            }
        }
        $runRevenue = Sum $current
        $runHealth = $current[6]
        $runDigital = $current[7]
        $runTech = $runRevenue - $runHealth - $runDigital
        $runGross = ($runTech * (Path $s.TechGross $year) + $runHealth * (Path $s.HealthGross $year) +
            $runDigital * (Path $s.DigitalGross $year)) / 100
        $baseOverhead = $runRevenue * (Path $s.Overhead $year) / 100
        $runSbc = $runRevenue * $sbcRatio
        $runDa = $runRevenue * (Path $s.Da $year) / 100
        $runCapex = $runRevenue * (Path $s.Capex $year) / 100
        $other = $runRevenue * (Path $s.Other $year) / 100
        if ($id -eq 'W1' -and $year -gt 1) {
            $healthLost = $current[6] * $healthSaleFraction
            $runHealth -= $healthLost
            $runRevenue -= $healthLost
            $runGross -= $healthLost * (Path $s.HealthGross $year) / 100
            $baseOverhead -= $healthLost * [decimal]0.29
            $baseOverhead += $healthStrandedOverhead[$year]
            $runSbc -= $healthLost * $sbcRatio
            $runDa -= $healthAnnualDaRemoved * $healthLost / (USD 980)
            $runCapex -= $healthAnnualCapexRemoved * $healthLost / (USD 980)
            $other = $runRevenue * (Path $s.Other $year) / 100
        }

        $qbrRevenue = [decimal]0
        $workExtraAssets = [decimal]0
        $workExtraLiab = [decimal]0
        if ($id -eq 'W4' -and $year -gt $qbrClose) {
            $qbrRevenue = (Sum $qbrRun) - $qbrRemedyAnnualRevenue * (1 + $s.G * ($year - 3))
            $runGross += $qbrRevenue * $qbrGross
            $baseOverhead += $qbrRevenue * ((Path $qbrCashOverhead $year) / 100 + $qbrRent)
            $baseOverhead += $qbrCashCost[$year] - $qbrOperatingSynergy[$year]
            $runSbc += $qbrRevenue * [decimal]0.004
            $runDa += $qbrRevenue * (Path $qbrDa $year) / 100
            $runCapex += $qbrRevenue * (Path $qbrCapex $year) / 100 - $qbrCapexSynergy[$year]
            $other += $qbrRevenue * $qbrOther
            $workExtraAssets = $qbr.WorkingAssets * $qbrRevenue / $qbrBase
            $workExtraLiab = $qbr.WorkingLiabilities * $qbrRevenue / $qbrBase
        }
        $tech = $runTech
        $health = $runHealth
        $digital = $runDigital
        $gross = $runGross
        $overhead = $baseOverhead
        $sbc = $runSbc
        $da = $runDa
        $capex = $runCapex
        $taxBenefit = $deferredTaxRecognition[$year]
        if ($id -eq 'W5') { $taxBenefit *= [decimal]0.75 }
        if ($id -eq 'W1' -and $year -gt 1) { $taxBenefit *= [decimal]0.85 }
        if ($year -eq 1) {
            $eleven = [decimal]11 / 12
            $q4Revenue = Sum $q4
            $tech = ($q4Revenue - $q4[6] - $q4[7]) / 3 + $runTech * $eleven
            $health = $q4[6] / 3 + $runHealth * $eleven
            $digital = $q4[7] / 3 + $runDigital * $eleven
            $q4Gross = (($q4Revenue - $q4[6] - $q4[7]) * [decimal]0.687 +
                $q4[6] * [decimal]0.54 + $q4[7] * [decimal]0.36)
            $q4Overhead = $q4Gross - $q4Sbc - $q4Da - $q4Ebit
            $gross = $q4Gross / 3 + $runGross * $eleven
            $overhead = $q4Overhead / 3 + $baseOverhead * $eleven
            $sbc = $q4Sbc / 3 + $runSbc * $eleven
            $da = $q4Da / 3 + $runDa * $eleven
            $capex = $q4Capex / 3 + $runCapex * $eleven
            $other *= $eleven
        }
        $spectrumRepayment = [math]::Min($remainingSpectrumFunding, $spectrumAmortization)
        $other += $spectrumRepayment
        $remainingSpectrumFunding -= $spectrumRepayment

        $revenue = $tech + $health + $digital + $qbrRevenue
        # Working is a multiplier on net working capital. Apply its increment to assets.
        $workingIncrement = (Path $s.Working $year) - 1
        $assetRatio = $workingAssetRatio + $workingIncrement * ($workingAssetRatio - $workingLiabilityRatio)
        $targetAssets = $runRevenue * $assetRatio + $workExtraAssets
        $targetLiab = $runRevenue * $workingLiabilityRatio + $workExtraLiab
        $ebit = $gross - $overhead - $sbc - $da
        if ($Freeze -and $year -gt 5) {
            $preFade = $results[4]
            $da = $revenue * $preFade.Da / $preFade.Revenue
            $capex = $revenue * $preFade.Capex / $preFade.Revenue
            $targetAssets = $revenue * $preFade.Assets / $preFade.Revenue
            $targetLiab = $revenue * $preFade.OpLiab / $preFade.Revenue
            $ebit = $revenue * $preFade.Ebit / $preFade.Revenue
            $overhead = $gross - $sbc - $da - $ebit
        }
        $working = ($targetAssets - $balance.WorkingAssets) - ($targetLiab - $balance.WorkingLiabilities)
        $debtRate = (Path $s.DebtRate $year) / 100
        $interest = $balance.Debt * $debtRate
        if ($qbrRevenue -gt 0) {
            $interest += $openingQbrDebt * ($qbrDebtRate - $debtRate) + $transactionDebt * ($acquisitionDebtRate - $debtRate)
            $combinedNci = $nciAnnual + $qbrNci
        }
        $nciIncome = $combinedNci * (1 + $s.G * ($year - 1))
        $pretax = $ebit - $interest
        $ordinaryTax = $pretax * $taxRate
        if ($ordinaryTax -lt 0) { $ordinaryTax = [decimal]0 }
        $tax = $ordinaryTax - $taxBenefit
        if ($year -eq 1) {
            $decPretax = ($q4Ebit - $q4Interest) / 3
            $tax += $q4CashTax / 3 - $decPretax * $taxRate
        }
        if ($tax -lt 0) { $tax = [decimal]0 }
        $netIncome = $pretax - $tax - $nciIncome
        $investment = $capex - $da + $working + $other
        $borrowing = $investment * $leverageShare
        if ($NoBorrow -and $borrowing -gt 0) { $borrowing = [decimal]0 }
        $owner = $netIncome - $investment + $borrowing
        $balance.WorkingAssets = $targetAssets
        $balance.WorkingLiabilities = $targetLiab
        $balance.Productive += $capex - $da + $other
        $balance.Debt += $borrowing
        $balance.Common += $netIncome - $owner

        $eventDebt = [decimal]0
        if ($id -eq 'W1' -and $year -eq 1) {
            $balance.Productive -= $healthBookProductive
            $balance.Goodwill -= $healthBookGoodwill
            $balance.Debt -= $healthNetProceeds
            $balance.Common += $healthNetProceeds - $healthBookProductive - $healthBookGoodwill
            $eventDebt = -$healthNetProceeds
        }
        if ($id -eq 'W4' -and $year -eq $qbrClose) {
            $dealAssetScale = (Sum $qbrRun) / $qbrBase
            $buyer = $qbr.Clone()
            $buyer.WorkingAssets *= $dealAssetScale
            $buyer.WorkingLiabilities *= $dealAssetScale
            $buyer.Productive += (USD 30) - $qbrRemedyBook
            $buyer.Debt -= $qbrRemedyProceeds
            $openingQbrDebt = $buyer.Debt
            $buyerIc = Capital $buyer
            foreach ($key in @('Reserve','WorkingAssets','WorkingLiabilities','Productive','Goodwill','OtherAssets','OtherLiabilities','NCI')) {
                $balance[$key] += $buyer[$key]
            }
            $balance.Debt += $buyer.Debt + $transactionDebt
            $balance.Common += $buyerIc - $buyer.Debt - $buyer.NCI - $transactionDebt
            $eventDebt = $buyer.Debt + $transactionDebt
            $closeCash = $cashConsideration
            if ($NoBorrow) { $closeCash -= $tuParticipation * $cashConsideration }
            $closeIc = Capital $balance
            $closeDebt = $balance.Debt
            $closeEquity = $balance.Common + $balance.NCI
        }
        $ic = Capital $balance
        $check = $ic - $balance.Debt - $balance.Common - $balance.NCI
        if ($check -lt -0.00000001d -or $check -gt 0.00000001d) { throw "Unbalanced $id period $year of $check" }
        $pv = $owner / (Factor $r $year)
        if ($id -ne 'W4' -or $year -le $qbrClose) { $pvTelus += $pv }
        else { $pvCombined += $owner / (Factor $r ($year - $qbrClose)) }
        $results.Add([pscustomobject]@{
            Year=$firstPeriod.Year + $year - 1; Tech=$tech; Health=$health; Digital=$digital; Qbr=$qbrRevenue
            Revenue=$revenue; Growth=$revenue / $priorTotal - 1; Gross=$gross; Overhead=$overhead; SBC=$sbc; Ebit=$ebit
            Interest=$interest; Tax=$tax; OrdinaryTax=$ordinaryTax; NciIncome=$nciIncome; NI=$netIncome; Da=$da
            Capex=$capex; Working=$working; Other=$other; Investment=$investment; Borrow=$borrowing; Owner=$owner; PV=$pv
            Assets=$balance.WorkingAssets; OpLiab=$balance.WorkingLiabilities; Productive=$balance.Productive
            Goodwill=$balance.Goodwill; Reserve=$balance.Reserve; OtherNet=$balance.OtherAssets - $balance.OtherLiabilities
            IC=$ic; Debt=$balance.Debt; Equity=$balance.Common; NCI=$balance.NCI; Check=$check; EventDebt=$eventDebt
            Mobile=$current[0]; Device=$current[1]; FixedData=$current[2]; Voice=$current[3]; FixedOther=$current[4]; Ag=$current[5]; DebtRate=$debtRate
        })
        $priorStreams = $current
        $priorQbr = $qbrRun
        $priorTotal = $revenue
    }
    $last = $results[9]
    $g = $s.G
    $ebit11 = $last.Ebit * (1 + $g)
    $nopat = $ebit11 * (1 - $taxRate)
    $interest11 = $last.Debt * $last.DebtRate
    if ($id -eq 'W4') {
        $interest11 += $openingQbrDebt * ($qbrDebtRate - $last.DebtRate) + $transactionDebt * ($acquisitionDebtRate - $last.DebtRate)
    }
    $nci11 = $last.NciIncome * (1 + $g)
    $ni11 = ($ebit11 - $interest11) * (1 - $taxRate) - $nci11
    $investment11 = $g / $terminalReturn * $nopat
    $borrow11 = $leverageShare * $investment11
    if ($NoBorrow) { $borrow11 = [decimal]0 }
    $owner11 = $ni11 - $investment11 + $borrow11
    $terminal = $owner11 / ($r - $g)
    $pvTerminal = $terminal / (Factor $r 10)
    $shareParticip = [decimal]1
    if ($id -eq 'W4') {
        $shareParticip = $tuParticipation
        $closeShareValue = ($pvCombined + $terminal / (Factor $r (10 - $qbrClose)) + $qbr.Excess) / $qbrCombinedShares
        $unfloored = ($pvTelus + $excess) / $shares + ($closeCash + $stockConsideration * $closeShareValue) / (Factor $r $qbrClose)
    } else {
        $unfloored = ($pvTelus + $pvTerminal + $excess) / $shares
    }
    [pscustomobject]@{
        ID=$id; Rows=$results; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; PVTelus=$pvTelus
        PVCombinedAtClose=$pvCombined; TV=$terminal; PVTV=$pvTerminal; NOPAT11=$nopat; EBIT11=$ebit11
        Interest11=$interest11; NI11=$ni11; Investment11=$investment11; Borrow11=$borrow11; Owner11=$owner11
        G=$g; R=$terminalReturn; Reinvest=$g / $terminalReturn; CloseCash=$closeCash; CloseShare=$closeShareValue
        Participation=$shareParticip; CloseIC=$closeIc; CloseDebt=$closeDebt; CloseEquity=$closeEquity
    }
}

# Creditors get access to the operating business and realizable excess assets.
$recoveryYear = 3
$recoveryEbit = USD 2500
$recoveryDa = USD 3000
$recoveryCapex = USD 2850
$recoveryOther = USD 250
$recoveryEstateCash = USD 1350
$recoveryPriority = USD 450
function Recovery([decimal]$r) {
    $ucf = $recoveryEbit * (1 - $taxRate) + $recoveryDa - $recoveryCapex - $recoveryOther
    $estate = $ucf / $r + $recoveryEstateCash
    $common = $estate - $opening.Debt - $opening.NCI - $recoveryPriority - $putClaim - $spectrumFunding
    $unfloored = $common / (Factor $r $recoveryYear) / $shares
    [pscustomobject]@{ Cash=$ucf; Estate=$estate; Residual=$common; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored) }
}

function Rounded($number) { ([decimal]$number).ToString('0', [cultureinfo]::InvariantCulture) }
function Price($number) { ([decimal]$number).ToString('0.00', [cultureinfo]::InvariantCulture) }
function Percent($number) { Price ($number * 100) }
function Row($values) { '| ' + ($values -join ' | ') + ' |' }

'Known-answer check: 121 / 1.10 / 1.10 = 100.00'
foreach ($period in $history.Keys) {
    $equity,$grossDebt,$dividend,$rou,$receivableDebt,$assetDebt,$cash,$portfolio,$ebit,$impairment,$otherIncome,$rouDa,$rent = $history[$period]
    $historicalIc = USD ($equity + $grossDebt + $dividend - $rou - $receivableDebt - $assetDebt - ($cash - 750) - $portfolio)
    $historicalEbit = USD ($ebit + $impairment - $otherIncome + $rouDa - $rent)
    "ROIC $period IC=$(Price $historicalIc) adj operating EBIT=$(Price $historicalEbit) ROIC=$(Percent ($historicalEbit * (1 - $taxRate) / $historicalIc))"
}
'Opening: ' + (($opening.Keys | Sort-Object | ForEach-Object { "$_=$(Price $opening[$_])" }) -join ' ')
"r=$baseRate FX=$fx Sep IC=$(Price (Capital $sep)) debt=$(Price $sep.Debt) L=$leverageShare gross excess=$(Price $excessAssets) put claim=$(Price $putClaim) net excess=$(Price $excess) Nov IC=$(Price (Capital $opening))"
"Q4: Revenue=$(Price (Sum $q4)) Service FY26=$(Price ((USD 13407) + (Sum $q4) - $q4ContractEquipment)) EBIT=$(Price $q4Ebit) EBITDA=$(Price $q4AdjustedEbitda) NI=$(Price $q4Ni) Cash=$(Price $q4Owner) prevaluation cash change=$(Price ($opening.Cash-$sep.Cash))"
"W4 cash financing $(Price $acquisitionDebt) USDm | qbr closing shares $qbrCombinedShares million"
"W4 September leverage proxy $(Price (($reportedNetDebt + $acquisitionDebt) / $reportedAdjustedEbitda))x | cash debt headroom $(Price ($telusCovenant * $reportedAdjustedEbitda - $reportedNetDebt)) USDm | headroom shortfall $(Price ($acquisitionDebt + $reportedNetDebt - $telusCovenant * $reportedAdjustedEbitda)) USDm"
foreach ($id in $paths.Keys) {
    $base = Run $id $baseRate
    $lower = Run $id ($baseRate - [decimal]0.01)
    $higher = Run $id ($baseRate + [decimal]0.01)
    $unlevered = Run $id $baseRate -NoBorrow
    $freeze = Run $id $baseRate -Freeze
    $tail = $base.Rows[9]
    "## $id $($paths[$id].Name)"
    'P&L and owner cash'
    '| End Nov | TTech | Health | Digital | QBR | Revenue | Gross | Cash overhead | SBC | D&A | EBIT | Margin % | Interest | Tax | NCI income | NI common | Capex | Working | Other | Borrow | FCFE |'
    '|---|' + ('---:|' * 20)
    foreach ($y in $base.Rows) {
        Row (@($y.Year) + (@($y.Tech,$y.Health,$y.Digital,$y.Qbr,$y.Revenue,$y.Gross,$y.Overhead,$y.SBC,$y.Da,$y.Ebit) | ForEach-Object { Rounded $_ }) + @(Percent ($y.Ebit / $y.Revenue)) + (@($y.Interest,$y.Tax,$y.NciIncome,$y.NI,$y.Capex,$y.Working,$y.Other,$y.Borrow,$y.Owner) | ForEach-Object { Rounded $_ }))
    }
    'Operating balance sheet'
    '| End Nov | Working assets | Operating liabilities | Productive | Goodwill | Cash reserve | Other net | IC | Debt | NCI | Common book |'
    '|---|' + ('---:|' * 10)
    foreach ($y in $base.Rows) {
        Row (@($y.Year) + (@($y.Assets,$y.OpLiab,$y.Productive,$y.Goodwill,$y.Reserve,$y.OtherNet,$y.IC,$y.Debt,$y.NCI,$y.Equity) | ForEach-Object { Rounded $_ }))
    }
    "DCF: Value=$(Price $base.Value) unfl=$(Price $base.Unfloored) PVoper=$(Price $base.PVTelus) PVTV=$(Price $base.PVTV) TV=$(Price $base.TV) P11 EBIT=$(Price $base.EBIT11) NOPAT=$(Price $base.NOPAT11) interest=$(Price $base.Interest11) NI=$(Price $base.NI11) invest=$(Price $base.Investment11) borrow=$(Price $base.Borrow11) FCFE=$(Price $base.Owner11) g=$(Percent $base.G) growth10=$(Percent $tail.Growth) reinvest=$(Percent $base.Reinvest) Margin10=$(Percent ($tail.Ebit/$tail.Revenue)) netinv10=$(Price $tail.Investment)"
    "SENSITIVITY: r-100=$(Price $lower.Value) r+100=$(Price $higher.Value) no positive debt=$(Price $unlevered.Value) freeze=$(Price $freeze.Value)"
    if ($id -eq 'W4') {
        "CLOSE: Buyer combined FCFE ex tv at close=$(Price $base.PVCombinedAtClose) QBR share at close=$(Price $base.CloseShare) cash per TU=$(Price $base.CloseCash) Participation=$(Percent $base.Participation) IC=$(Price $base.CloseIC) D=$(Price $base.CloseDebt) Equity=$(Price $base.CloseEquity)"
    }
}
$distressed = Recovery $baseRate
"W6: sustainable cash=$(Price $distressed.Cash) estate=$(Price $distressed.Estate) residual=$(Price $distressed.Residual) unfloored=$(Price $distressed.Unfloored) value=$(Price $distressed.Value) less=$(Price (Recovery ($baseRate - 0.01d)).Value) more=$(Price (Recovery ($baseRate + 0.01d)).Value)"
$weighted = [decimal]0
$probability = $restructuringProbability
foreach ($id in $paths.Keys) {
    $probability += $paths[$id].Probability
    $weighted += $paths[$id].Probability * (Run $id $baseRate).Value
}
if ($probability -ne 1) { throw "Unexpected probability sum: $probability" }
$weighted += $restructuringProbability * $distressed.Value
"Probability: $probability | Weighted model output: $(Price $weighted)"
