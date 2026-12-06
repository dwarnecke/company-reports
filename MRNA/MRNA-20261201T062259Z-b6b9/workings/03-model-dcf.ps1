$ErrorActionPreference = 'Stop'

# All money is nominal USD millions except per-share figures and the unit prices below.
$valuationDate = [datetime]'2026-12-01'
$treasury = [decimal]0.0493       # U.S. Treasury nominal 10-year par, 2026-11-30
$premium = [decimal]0.0462        # Damodaran adjusted-payout trailing ERP, 2026-12-01
$r = $treasury + $premium
$shares = [decimal]428.620975     # Research proxy, millions
$reserve = [decimal]750
$sepCash = [decimal]7976
$sepBookEquity = [decimal]6837
$sepDebtCarrying = [decimal]591 + [decimal]2958 + [decimal]27
$secTermOpening = [decimal]600
$notesOpening = [decimal]3000
$sepFinanceLease = [decimal]27
$sepWorkingCapital = [decimal]1367 + 313 + 493 - 259 - 1395 - 268 - 139 - (106 - 27 - 23)
$leaseAsset = [decimal]687
$leaseLiability = [decimal]653
$sepFixedAssets = [decimal]2036 + [decimal]102 # PP&E plus finite-lived intangibles
$otherOperatingAssets = [decimal]596 - [decimal]102
$otherOperatingLiabilities = [decimal]285
$sepInvested = $sepBookEquity + $sepDebtCarrying - ($sepCash - $reserve)
$L = $sepDebtCarrying / $sepInvested

# October-November judgments. A net collection release lowers opening operating working capital.
$octNovWorkingCapitalRelease = [decimal]780
$octNovOperatingCashUseExRelease = [decimal]548
$octNovCapex = [decimal]30
$octNovDA = [decimal]36
$octNovFinanceLeasePay = [decimal]2
$openingCash = $sepCash + $octNovWorkingCapitalRelease - $octNovOperatingCashUseExRelease - $octNovCapex - $octNovFinanceLeasePay
$openingWC = $sepWorkingCapital - $octNovWorkingCapitalRelease
$openingFixed = $sepFixedAssets + $octNovCapex - $octNovDA
$openingLease = $sepFinanceLease - $octNovFinanceLeasePay
$excess = $openingCash - $reserve
$legalCash = [decimal]650         # One-off expected settlement allowance paid at P1 for A-D
$termRate = [decimal]0.0848       # Sep observed 9.23% less contract margin reduction of 75 bp
$leaseRate = [decimal]0.060
$drawLimit = [decimal]400         # First delayed-draw tranche through Nov. 24, 2029
$conditionalDrawLimit = [decimal]500
$commitmentFee = [decimal[]](0.005,0.010,0.015) # Amended agreement, §2.10(a)
$termCashRefiFractionP6 = [decimal]0.75 # Portion of P6 after note maturity

# December 2026 stub and January-November 2027 bridge. Dose units are millions.
$octNovRevenue = [decimal]360
$decCovid = [decimal]104
$decOtherVaccines = [decimal]6
$decReadiness = [decimal]12
$decOther = [decimal]8
$decCost = [decimal]100
$decRD = [decimal]275
$decSGA = [decimal]110
$decCapex = [decimal]17
$decDA = [decimal]22

# Tax assumptions. USD millions of carryforwards and period-end erosion of credits.
$federalRate = [decimal]0.21
$stateRate = [decimal]0.04
$foreignRate = [decimal]0.22
$domesticMix = [decimal]0.80
$nolLimit = [decimal]0.80
$stateNolLimit = [decimal]0.60
$federalNolStart = [decimal]5000
$stateNolStart = [decimal]1600
$creditStart = [decimal]111
$annualCreditExpiry = [decimal]22
$annualCreditLimit = [decimal]25
$newFederalLossShare = [decimal]0.65
$newStateLossShare = [decimal]0.50
$taxRunoffYears = 30
$normalTax = $domesticMix * ($federalRate + $stateRate) + (1 - $domesticMix) * $foreignRate

# Per-scenario inputs ordered from periods 1 to 10. First year volume excludes Dec. 2026.
# Oncology patients are thousands and OncologyPrice is USD thousands booked by Moderna per start.
# Cost ratios include booked stock-based compensation and D&A where applicable.
$cases = [ordered]@{
    A = @{
        Probability = [decimal]0.25; Growth = [decimal]0.025; Return = [decimal]0.13; FadeYear = 7
        CovidDoses = [decimal[]](41,42,41,39,37,35,34,33,32,32)
        CovidPrice = [decimal[]](48,48,48,47,47,46,46,46,45,45)
        OtherDoses = [decimal[]](5.5,8,10,13,16,19,21,23,24,25)
        OtherPrice = [decimal[]](35,35,36,37,37,37,37,37,37,37)
        Ready = [decimal[]](112,135,140,145,145,145,145,140,135,135)
        OtherRevenue = [decimal[]](55,70,80,90,110,125,145,150,155,160)
        OncologyStarts = [decimal[]](1,8,16,23.5,35,50,65,76,82.5,85.5)
        OncologyPrice = [decimal[]](70,72,73,73,73,72,72,71,70,70)
        VaxCost = [decimal[]](0.37,0.37,0.365,0.36,0.36,0.36,0.36,0.365,0.37,0.37)
        OncCost = [decimal[]](0.52,0.48,0.42,0.38,0.355,0.32,0.30,0.30,0.31,0.32)
        RD = [decimal[]](2550,2740,2640,2575,2490,2420,2350,2330,2320,2320)
        SGA = [decimal[]](920,1100,1190,1280,1380,1450,1490,1520,1550,1580)
        SBC = [decimal[]](475,485,490,505,520,535,555,570,580,590)
        Capex = [decimal[]](200,320,410,475,520,580,630,635,610,590)
        DA = [decimal[]](235,285,330,365,375,385,395,395,390,385)
        WC = [decimal[]](-0.25,-0.19,-0.12,-0.06,0.005,0.03,0.045,0.05,0.055,0.06)
        OtherInvestment = [decimal[]](10,20,25,35,40,50,55,60,60,60)
        TermRefi = [decimal]0.065; NoteRefi = [decimal]0.075; Draw = $true
        Weigh5 = [decimal]5000; Weigh10 = [decimal]9000
    }
    B = @{
        Probability = [decimal]0.45; Growth = [decimal]0.020; Return = $r; FadeYear = 7
        CovidDoses = [decimal[]](41,42,41,39,37,34,31,29,27,27)
        CovidPrice = [decimal[]](48,48,48,47,47,46,46,46,45,45)
        OtherDoses = [decimal[]](5.5,8,10,12,14,15,16,16,17,18)
        OtherPrice = [decimal[]](35,35,36,37,37,37,37,37,37,37)
        Ready = [decimal[]](112,135,140,145,140,125,110,100,90,90)
        OtherRevenue = [decimal[]](55,65,70,80,85,85,90,95,95,100)
        OncologyStarts = [decimal[]](1,7.5,14.5,18.5,22.4,25,26.6,27.6,28.7,29.2)
        OncologyPrice = [decimal[]](70,72,73,73,72,72,71,70,69,69)
        VaxCost = [decimal[]](0.37,0.37,0.37,0.37,0.375,0.38,0.38,0.39,0.39,0.40)
        OncCost = [decimal[]](0.52,0.49,0.44,0.405,0.38,0.36,0.35,0.35,0.36,0.365)
        RD = [decimal[]](2490,2500,2080,1700,1430,1260,1150,1130,1130,1140)
        SGA = [decimal[]](900,1060,1000,940,880,830,790,780,780,790)
        SBC = [decimal[]](465,455,425,380,345,320,305,300,295,295)
        Capex = [decimal[]](195,265,295,310,310,310,315,305,295,285)
        DA = [decimal[]](235,265,270,260,250,240,225,220,215,210)
        WC = [decimal[]](-0.25,-0.20,-0.14,-0.08,-0.03,0,0.015,0.02,0.025,0.025)
        OtherInvestment = [decimal[]](10,15,18,20,20,20,20,20,20,20)
        TermRefi = [decimal]0.075; NoteRefi = [decimal]0.085; Draw = $true
        Weigh5 = [decimal]3800; Weigh10 = [decimal]3800
    }
    C = @{
        Probability = [decimal]0.20; Growth = [decimal]0.020; Return = [decimal]0.11; FadeYear = 7
        CovidDoses = [decimal[]](41,42,40,38,36,35,35,35,35,35.5)
        CovidPrice = [decimal[]](48,48,48,47,47,47,47,47,47,47)
        OtherDoses = [decimal[]](5.5,9,12,16,21,24,26,28,29,30.5)
        OtherPrice = [decimal[]](35,35,36,36,36,36,36,36,36,36)
        Ready = [decimal[]](112,150,170,185,185,170,175,180,185,188)
        OtherRevenue = [decimal[]](55,55,55,60,65,65,65,65,65,66)
        OncologyStarts = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        OncologyPrice = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        VaxCost = [decimal[]](0.37,0.38,0.375,0.365,0.36,0.355,0.35,0.36,0.365,0.37)
        OncCost = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        RD = [decimal[]](2090,1550,1150,900,760,680,625,610,610,620)
        SGA = [decimal[]](845,890,830,790,760,740,720,720,730,740)
        SBC = [decimal[]](410,330,275,235,210,195,185,185,185,190)
        Capex = [decimal[]](180,195,205,215,220,219,211,205,199,200)
        DA = [decimal[]](220,217,200,184,168,155,143,133,126,129)
        WC = [decimal[]](-0.26,-0.24,-0.21,-0.18,-0.16,-0.15,-0.14,-0.13,-0.13,-0.13)
        OtherInvestment = [decimal[]](5,10,10,12,12,12,12,12,12,12)
        TermRefi = [decimal]0.080; NoteRefi = [decimal]0.095; Draw = $true
        Weigh5 = [decimal]2900; Weigh10 = [decimal]3000
    }
    D = @{
        Probability = [decimal]0.07; Growth = [decimal]0.015; Return = $r; FadeYear = 8
        CovidDoses = [decimal[]](39,36,31,26,22,18,15,14,13,13)
        CovidPrice = [decimal[]](48,44,40,36,34,31,31,31,31,31.30)
        OtherDoses = [decimal[]](5.2,7,8,8,9,9,9,9,10,10.1)
        OtherPrice = [decimal[]](34,32,31,30,29,28,27,27,28,28)
        Ready = [decimal[]](108,115,105,85,65,55,30,20,18,18)
        OtherRevenue = [decimal[]](53,60,65,65,75,80,85,90,90,92)
        OncologyStarts = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        OncologyPrice = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        VaxCost = [decimal[]](0.39,0.445,0.46,0.45,0.44,0.42,0.40,0.38,0.39,0.40)
        OncCost = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        RD = [decimal[]](1975,1130,670,430,335,270,235,210,200,203)
        SGA = [decimal[]](825,755,560,440,345,285,240,210,188,191)
        SBC = [decimal[]](395,280,190,125,85,65,55,45,40,40)
        Capex = [decimal[]](160,120,85,62,49,42,39,38,38,39)
        DA = [decimal[]](213,205,175,135,100,75,56,38,26,23)
        WC = [decimal[]](-0.24,-0.22,-0.16,-0.10,-0.04,0.015,0.03,0.04,0.04,0.04)
        OtherInvestment = [decimal[]](0,-95,-100,-85,-40,0,0,0,0,0)
        NoncashExit = [decimal[]](0,105,150,115,190,0,0,0,0,0)
        TermRefi = [decimal]0.095; NoteRefi = [decimal]0.095; Draw = $false
        Weigh5 = [decimal]1100; Weigh10 = [decimal]800
    }
}

$distress = @{
    Probability = [decimal]0.03; Period = 4; AnnualCashBurn = [decimal]1150
    LegalPayment = [decimal]1300; AssetSaleProceeds = [decimal]1050
    OtherPriorityClaimsAndCosts = [decimal]550
}

# Decimal checks and historical comparability.
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) { throw 'Decimal check failed.' }
$sepAssetCapital = $reserve + $sepWorkingCapital + $sepFixedAssets + $leaseAsset - $leaseLiability + $otherOperatingAssets - $otherOperatingLiabilities
if ($sepAssetCapital -ne $sepInvested) { throw 'September operating capital does not reconcile.' }
$historical = @(
    [pscustomobject]@{ Period = 'FY2022'; Capital = [decimal]19123 + 161 + 912 - (18220 - $reserve); Ebit = [decimal]9420 }
    [pscustomobject]@{ Period = 'FY2023'; Capital = [decimal]13854 + 575 - (13281 - $reserve); Ebit = [decimal]-4239 }
    [pscustomobject]@{ Period = 'FY2024'; Capital = [decimal]10901 + 62 - (9519 - $reserve); Ebit = [decimal]-3945 }
    [pscustomobject]@{ Period = 'FY2025'; Capital = [decimal]8650 + 590 + 45 - (8135 - $reserve); Ebit = [decimal]-3074 }
    [pscustomobject]@{ Period = 'LTM'; Capital = $sepInvested; Ebit = [decimal]-2930 }
)

function Get-TaxAndCarryforwards {
    param([decimal]$Ebt, [decimal]$Revenue, [int]$Period, [decimal]$FederalNol, [decimal]$StateNol, [decimal]$Credit)
    $domesticEbt = $domesticMix * $Ebt
    $federalUse = [math]::Min($FederalNol, [math]::Max([decimal]0, $domesticEbt) * $nolLimit)
    $stateUse = [math]::Min($StateNol, [math]::Max([decimal]0, $domesticEbt) * $stateNolLimit)
    $FederalNol = $FederalNol - $federalUse + [math]::Max([decimal]0, -$domesticEbt) * $newFederalLossShare
    $StateNol = $StateNol - $stateUse + [math]::Max([decimal]0, -$domesticEbt) * $newStateLossShare
    $federalTax = [math]::Max([decimal]0, $domesticEbt - $federalUse) * $federalRate
    $creditUse = [math]::Min([math]::Min($Credit, $annualCreditLimit), $federalTax * [decimal]0.50)
    $Credit -= $creditUse
    if ($Period -ge 4) { $Credit = [math]::Max([decimal]0, $Credit - $annualCreditExpiry) }
    $stateTax = [math]::Max([decimal]0, $domesticEbt - $stateUse) * $stateRate
    $foreignTax = [math]::Max([math]::Min([decimal]25, $Revenue * [decimal]0.01), $Ebt * (1 - $domesticMix) * $foreignRate)
    $shield = $federalUse * $federalRate + $stateUse * $stateRate + $creditUse
    [pscustomobject]@{
        Tax = $federalTax - $creditUse + $stateTax + $foreignTax
        FederalNol = $FederalNol; StateNol = $StateNol; Credit = $Credit; Shield = $shield
    }
}

function Get-Forecast {
    param($Case, [decimal]$DiscountRate, [bool]$NewBorrowing, [bool]$KeepRatios)
    $fixed = $openingFixed
    $workingCapital = $openingWC
    $lease = $openingLease
    $term = $secTermOpening
    $notes = $notesOpening
    $openingCapital = $reserve + $workingCapital + $fixed + $leaseAsset - $leaseLiability + $otherOperatingAssets - $otherOperatingLiabilities
    $bookEquity = $openingCapital - $term - $notes - $lease
    $available = $drawLimit
    $federalNol = $federalNolStart
    $stateNol = $stateNolStart
    $credit = $creditStart
    $factor = [decimal]1
    $previousRevenue = [decimal]0
    $pv = [decimal]0
    $marginAtFade = [decimal]0
    $daAtFade = [decimal]0
    $capexAtFade = [decimal]0
    $wcAtFade = [decimal]0

    $rows = for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $first = [int]($p -eq 1)
        $priorVax = $decCovid + $decOtherVaccines + $decReadiness
        $covid = $Case.CovidDoses[$i] * $Case.CovidPrice[$i] + $first * $decCovid
        $otherVax = $Case.OtherDoses[$i] * $Case.OtherPrice[$i] + $first * $decOtherVaccines
        $readiness = $Case.Ready[$i] + $first * $decReadiness
        $vax = $covid + $otherVax + $readiness
        $onc = $Case.OncologyStarts[$i] * $Case.OncologyPrice[$i]
        $other = $Case.OtherRevenue[$i] + $first * $decOther
        $revenue = $vax + $onc + $other
        $growth = if ($p -gt 1) { ($revenue / $previousRevenue) - 1 } else { [decimal]0 }
        $cost = ($vax - $first * $priorVax) * $Case.VaxCost[$i] + $onc * $Case.OncCost[$i] + ($other - $first * $decOther) * [decimal]0.15 + $first * $decCost
        $rd = $Case.RD[$i] + $first * $decRD
        $sga = $Case.SGA[$i] + $first * $decSGA
        $ebit = $revenue - $cost - $rd - $sga
        $da = $Case.DA[$i] + $first * $decDA
        $capex = $Case.Capex[$i] + $first * $decCapex
        $wcRatio = $Case.WC[$i]
        if ($p -eq $Case.FadeYear) {
            $marginAtFade = $ebit / $revenue
            $daAtFade = $da / $revenue
            $capexAtFade = $capex / $revenue
            $wcAtFade = $wcRatio
        }
        if ($KeepRatios -and $p -gt $Case.FadeYear) {
            $ebit = $revenue * $marginAtFade
            $da = $revenue * $daAtFade
            $capex = $revenue * $capexAtFade
            $wcRatio = $wcAtFade
        }
        $closingWC = $revenue * $wcRatio
        $wcInvestment = $closingWC - $workingCapital
        $netInvestment = $capex - $da + $wcInvestment + $Case.OtherInvestment[$i]

        $interestRate = if ($p -le 5) { $termRate } else { $Case.TermRefi }
        $noteRate = if ($p -lt 6 -or -not $Case.Draw) { [decimal]0 } elseif ($p -eq 6) { $Case.NoteRefi * $termCashRefiFractionP6 } else { $Case.NoteRefi }
        $fee = if ($p -le 3) { ($available + $conditionalDrawLimit) * $commitmentFee[$i] } else { [decimal]0 }
        $interest = $term * $interestRate + $notes * $noteRate + $lease * $leaseRate + $fee
        $ebt = $ebit - $interest
        $taxState = Get-TaxAndCarryforwards $ebt $revenue $p $federalNol $stateNol $credit
        $federalNol = $taxState.FederalNol
        $stateNol = $taxState.StateNol
        $credit = $taxState.Credit
        $tax = $taxState.Tax
        $netIncome = $ebt - $tax

        $draw = [decimal]0
        if ($NewBorrowing -and $Case.Draw -and $p -le 3) {
            $desired = [math]::Min($available, [math]::Max([decimal]0, $L * $netInvestment))
            if ($available -eq $drawLimit -and $desired -ge 10) { $draw = [math]::Floor($desired) }
            if ($available -lt $drawLimit -and $desired -ge 5) { $draw = [math]::Floor($desired * 2) / [decimal]2 }
        }
        $available -= $draw
        $termRepayment = if (-not $Case.Draw -and $p -eq 5) { [decimal]200 } else { [decimal]0 }
        $noteRepayment = if (-not $Case.Draw -and $p -eq 6) { $notes } else { [decimal]0 }
        $leaseRepayment = if ($p -eq 1) { $lease } else { [decimal]0 }
        $netBorrow = $draw - $termRepayment - $noteRepayment - $leaseRepayment
        $owner = $netIncome - $netInvestment + $netBorrow
        $term += $draw - $termRepayment
        $notes -= $noteRepayment
        $lease -= $leaseRepayment
        $exit = if ($Case.NoncashExit) { $Case.NoncashExit[$i] } else { [decimal]0 }
        $fixed += $capex - $da + $Case.OtherInvestment[$i] - $exit
        $workingCapital = $closingWC
        $bookEquity += $netIncome - $owner - $exit
        $endingDebt = $term + $notes + $lease
        $capital = $reserve + $workingCapital + $fixed + $leaseAsset - $leaseLiability + $otherOperatingAssets - $otherOperatingLiabilities
        if ([math]::Abs($capital - $endingDebt - $bookEquity) -gt [decimal]0.00000001) {
            throw "Operating balance sheet failed in period $p."
        }

        $factor *= 1 + $DiscountRate
        $pv += $owner / $factor
        $previousRevenue = $revenue
        [pscustomobject][ordered]@{
            P = $p; Covid = $covid; OtherVax = $otherVax; Ready = $readiness; Oncology = $onc; Other = $other
            Revenue = $revenue; Growth = $growth; Cost = $cost; RD = $rd; SGA = $sga; EBIT = $ebit; Margin = $ebit / $revenue
            SBC = $Case.SBC[$i]; Interest = $interest; Tax = $tax; NI = $netIncome; DA = $da; Capex = $capex; WCI = $wcInvestment
            OtherI = $Case.OtherInvestment[$i]; NetBorrow = $netBorrow; OwnerCF = $owner; Debt = $endingDebt
            WC = $workingCapital; Fixed = $fixed; Capital = $capital; Equity = $bookEquity; FedNOL = $federalNol; Exit = $exit
        }
    }

    # Debt is refinanced at unchanged principal where assumed. No facility for marginal terminal investment survives P3.
    $last = $rows[-1]
    $incrementalReturn = if ($Case.Return -eq $r) { $DiscountRate } else { $Case.Return }
    $nextRevenue = $last.Revenue * (1 + $Case.Growth)
    $nextEbit = $nextRevenue * $last.Margin
    $nextInterest = $term * $Case.TermRefi + $notes * $Case.NoteRefi
    $nextNOPAT = $nextEbit * (1 - $normalTax)
    $nextNetIncome = ($nextEbit - $nextInterest) * (1 - $normalTax)
    $reinvestRate = $Case.Growth / $incrementalReturn
    $nextInvestment = $nextNOPAT * $reinvestRate
    $nextBorrow = [decimal]0
    $nextOCF = $nextNetIncome - $nextInvestment + $nextBorrow
    $tv = $nextOCF / ($DiscountRate - $Case.Growth)
    $taxFactor = $factor
    $runoffEbt = $nextEbit - $nextInterest
    $runoffRevenue = $nextRevenue
    $taxPV = [decimal]0
    for ($p = 11; $p -lt (11 + $taxRunoffYears) -and ($federalNol + $stateNol + $credit -gt 0); $p++) {
        $taxFactor *= 1 + $DiscountRate
        $runoff = Get-TaxAndCarryforwards $runoffEbt $runoffRevenue $p $federalNol $stateNol $credit
        $taxPV += $runoff.Shield / $taxFactor
        $federalNol = $runoff.FederalNol
        $stateNol = $runoff.StateNol
        $credit = $runoff.Credit
        $runoffEbt *= 1 + $Case.Growth
        $runoffRevenue *= 1 + $Case.Growth
    }
    $terminalPV = $tv / $factor + $taxPV
    $claimPV = $legalCash / (1 + $DiscountRate)
    $value = $pv + $terminalPV + $excess - $claimPV
    [pscustomobject]@{
        Rows = $rows; PV10 = $pv; Rev11 = $nextRevenue; EBIT11 = $nextEbit; NOPAT11 = $nextNOPAT
        Interest11 = $nextInterest; NI11 = $nextNetIncome; Investment11 = $nextInvestment; Cash11 = $nextOCF
        Terminal = $tv; PVTerminal = $terminalPV; TailTaxPV = $taxPV; ClaimPV = $claimPV; Value = $value; RawPerShare = $value / $shares
        PerShare = [math]::Max([decimal]0, $value / $shares); R = $incrementalReturn; ReinvestPct = $reinvestRate
    }
}

function Write-Table {
    param($Records, [string[]]$Columns, [string[]]$Rates = @())
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($record in $Records) {
        $cells = foreach ($column in $Columns) {
            $value = $record.$column
            if ($Rates -contains $column) { '{0:0.0}%' -f ($value * 100) }
            elseif ($value -is [decimal]) { '{0:0.0}' -f $value }
            else { [string]$value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

Write-Output "r=$r; L=$L; SepIC=$sepInvested; openingCash=$openingCash; excess=$excess; WC0=$openingWC; Fixed0=$openingFixed; Debt0=$($secTermOpening + $notesOpening + $openingLease); Q4revenue=$($octNovRevenue + $decCovid + $decOtherVaccines + $decReadiness + $decOther)"
for ($i = 1; $i -lt $historical.Count; $i++) {
    $h = $historical[$i]
    $capitalAverage = ($h.Capital + $historical[$i-1].Capital) / 2
    Write-Output "Historical $($h.Period): capital avg=$capitalAverage; ROIC=$($h.Ebit / $capitalAverage)"
}

$summary = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Get-Forecast $case $r $true $false
    $lowDiscount = Get-Forecast $case ($r - [decimal]0.01) $true $false
    $highDiscount = Get-Forecast $case ($r + [decimal]0.01) $true $false
    $noBorrow = Get-Forecast $case $r $false $false
    $noFade = Get-Forecast $case $r $true $true
    Write-Host "`n$id operating"
    Write-Host ((Write-Table $base.Rows @('P','Covid','OtherVax','Ready','Oncology','Other','Revenue','Growth','Cost','RD','SGA','SBC','EBIT','Margin','Interest','Tax','NI') @('Growth','Margin')) -join "`n")
    Write-Host "`n$id cash flow and operating balance sheet"
    $cashColumns = @('P','DA','Capex','WCI','OtherI','NetBorrow','OwnerCF','WC','Fixed','Capital','Debt','Equity','FedNOL')
    if ($id -eq 'D') { $cashColumns += 'Exit' }
    Write-Host ((Write-Table $base.Rows $cashColumns) -join "`n")
    [pscustomobject][ordered]@{
        ID = $id; Probability = $case.Probability; R = $base.R; g = $case.Growth; Reinvest = $base.ReinvestPct
        Rev5 = $base.Rows[4].Revenue; Gap5 = $base.Rows[4].Revenue / $case.Weigh5 - 1
        Rev10 = $base.Rows[9].Revenue; Gap10 = $base.Rows[9].Revenue / $case.Weigh10 - 1
        Margin10 = $base.Rows[9].Margin; Growth10 = $base.Rows[9].Growth; Rev11 = $base.Rev11; NOPAT11 = $base.NOPAT11
        Interest11 = $base.Interest11; NI11 = $base.NI11; I11 = $base.Investment11; Cash11 = $base.Cash11
        TV = $base.Terminal; PV10 = $base.PV10; PVTV = $base.PVTerminal; TailTaxPV = $base.TailTaxPV; ClaimPV = $base.ClaimPV
        EquityValue = $base.Value; Raw = $base.RawPerShare; Value = $base.PerShare; Less100 = $lowDiscount.PerShare
        More100 = $highDiscount.PerShare; NoNewDebt = $noBorrow.PerShare; NoFade = $noFade.PerShare
    }
}

$distressCash = $openingCash - $distress.Period * $distress.AnnualCashBurn - $distress.LegalPayment
$distressResidual = $distressCash + $distress.AssetSaleProceeds - $secTermOpening - $notesOpening - $distress.OtherPriorityClaimsAndCosts
$distressFactor = [decimal]1
for ($i = 0; $i -lt $distress.Period; $i++) { $distressFactor *= 1 + $r }
$distressRaw = $distressResidual / $distressFactor / $shares
$distressValue = [math]::Max([decimal]0, $distressRaw)
$weighted = $distress.Probability * $distressValue
$totalProbability = $distress.Probability
foreach ($item in $summary) {
    $weighted += $item.Probability * $item.Value
    $totalProbability += $item.Probability
}
if ($totalProbability -ne 1) { throw "Probabilities sum to $totalProbability." }
$summary | ConvertTo-Csv -NoTypeInformation
Write-Output "E: cash=$distressCash; residual=$distressResidual; raw/share=$distressRaw; floor/share=$distressValue; probability=$($distress.Probability)"
foreach ($distressRate in @($r - [decimal]0.01; $r + [decimal]0.01)) {
    $distressFactor = [decimal]1
    for ($i = 0; $i -lt $distress.Period; $i++) { $distressFactor *= 1 + $distressRate }
    $distressSensitivity = $distressResidual / $distressFactor / $shares
    $distressSensitivityFloor = [math]::Max([decimal]0, $distressSensitivity)
    Write-Output "E sensitivity: r=$distressRate; raw/share=$distressSensitivity; floor/share=$distressSensitivityFloor"
}
Write-Output "Probability-weighted per-share value: $weighted"
