[CmdletBinding()]
param(
    [switch]$WriteTables
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, decimals unless the scenario input is explicitly in percentage points.
[decimal]$treasury = 0.0484
[decimal]$premium = 0.0462
[decimal]$initialRate = $treasury + $premium
[decimal]$shares = 109.758673 + [decimal]0.5
[decimal]$septDebt = 3280
[decimal]$openingDebt = $septDebt + ([decimal]500 - [decimal]492.4) * [decimal]1.0733
[decimal]$openingCapital = 3280 + 3554 - 186 - 33 - 435 + 277 + 36 + 145 + 85 + 21
[decimal]$leverage = $septDebt / $openingCapital
[decimal]$cashFloor = 400
[decimal]$investments = 186
[decimal]$otherClaims = 277 + 36 + 145 + 85 + 21 + 2
[decimal]$equityBridge = $investments - $otherClaims
[decimal]$stub = [decimal]76 / [decimal]92
$valuationDate = Get-Date -Date '2026-12-15'
[decimal]$openingAR = 1891 - 21
[decimal]$openingWC = $cashFloor + $openingAR + 1316 + 242 - 1013 - (493 - 26) - 626 - 403 - (522 - 87 - 21 - 33 - 85)
[decimal]$openingOtherWC = $openingWC - ($cashFloor + $openingAR + 1316 - 1013 - 626)
$settings = @{
    g = [decimal]0.035
    R = [decimal]0.15
    Margin = [decimal]-0.008
    CoreUnits = [decimal]-0.0075
    PaidSites = [decimal]0
    Capex = [decimal]0
    WC = [decimal]1
    Tax = [decimal]0
    Interest = [decimal]0
    Cycle = [decimal]0
    DealMultiple = [decimal]3.25
    DealVolume = [decimal]1
    Agilox = [decimal]220
    AgiloxSales = [decimal]45
    Investments = [decimal]186
    PaidMix = [decimal]0.26
    ServiceMix = [decimal]0.41
    GuideSales = [decimal]1
    ExcessCash = [decimal]0
}
$ranges = [ordered]@{
    g = @(0.025, 0.042)
    R = @(0.12, 0.19)
    Margin = @(-0.020, 0.016)
    CoreUnits = @(-0.020, 0.015)
    PaidSites = @(-0.030, 0.030)
    Capex = @(-0.005, 0.007)
    WC = @(0.75, 1.30)
    Tax = @(-0.012, 0.025)
    Interest = @(-0.007, 0.012)
    Cycle = @(-0.15, 0.035)
    DealMultiple = @(2.2, 4.5)
    DealVolume = @(0.5, 1.5)
    Agilox = @(140, 350)
    AgiloxSales = @(30, 70)
    Investments = @(103, 186)
    PaidMix = @(0.22, 0.30)
    ServiceMix = @(0.34, 0.48)
    GuideSales = @(0.988, 1.012)
    ExcessCash = @(0, 33)
}
$scenarios = [ordered]@{
    A = @{
        Name = 'Installed Base Renewal'; Prob = [decimal]0.60
        Target = @(11300,14600); Fiscal27 = @(4400,3065,2020)
        Devices = @(5,-13,9,9,5,4.2,3.7,3.4,3.0)
        Control = @(7,-13,11,10,6,5.3,4.6,4,3.4)
        Sites = @(8,2,7,8,8,7.5,7,6.5,5.3)
        Projects = @(4,-11.5,6,8,4.3,3.7,3.2,2.9,2.6)
        Service = @(6,2,6,7,6,5,4.5,4,3.5)
        Price = @(1.6,0.2,1.5,1.6,1.5,1.5,1.4,1.3,1.25)
        Fee = 1.8; Deal = 0.004
        COGS = @(0.538,0.290,0.654); SGA = @(0.185,0.220,0.160)
        Eng = @(0.066,0.141,0.022); Corporate = 0.0149
        Capex = @(4.03,3.45,2.65,3.05,3.00,2.95,2.90,2.82,2.79,2.75)
        MatureInterest = 0.051; MatureTax = 0.212
        AR = 0.204; Inventory = 0.277; AP = 0.219; Deposits = 0.074
    }
    B = @{
        Name = 'Multi-site Standardization'; Prob = [decimal]0.25
        Target = @(13000,18700); Fiscal27 = @(4420,3100,2030)
        Devices = @(8,-13,13,14,9,9,7.5,5.0,3.1)
        Control = @(10,-13,15,15,10,9,8.5,6.0,3.1)
        Sites = @(14,4,16,17,17,15,12,9,6.2)
        Projects = @(6,-11,10,11,8,7.5,6,4.5,3.0)
        Service = @(10,3,12,13,11,10,8,7,4.6)
        Price = @(1.8,0.4,1.7,1.8,1.75,1.65,1.55,1.45,1.25)
        Fee = 2.0; Deal = 0.0055
        COGS = @(0.526,0.263,0.629); SGA = @(0.179,0.213,0.156)
        Eng = @(0.067,0.140,0.023); Corporate = 0.0145
        Capex = @(4.15,3.80,3.22,3.65,3.60,3.50,3.35,3.20,3.12,3.03)
        MatureInterest = 0.050; MatureTax = 0.210
        AR = 0.200; Inventory = 0.271; AP = 0.216; Deposits = 0.087
    }
    C = @{
        Name = 'Controls Become Interchangeable'; Prob = [decimal]0.14
        Target = @(9300,10400); Fiscal27 = @(4360,3035,2000)
        Devices = @(1,-13,5,5,1.5,1.5,2,2,2.5)
        Control = @(1,-14,5,5,0.2,0.8,1.3,1.9,2.4)
        Sites = @(3,-1,4,4,3.5,3.7,3.9,4.0,4.0)
        Projects = @(0,-10,3,3,1.5,1.8,2,2,2.2)
        Service = @(3,1,4,4,4,4,4,4,4)
        Price = @(0.2,-1.0,0.0,0.3,0.45,0.5,0.5,0.55,0.6)
        Fee = 0.65; Deal = 0.00075
        COGS = @(0.558,0.325,0.676); SGA = @(0.192,0.228,0.168)
        Eng = @(0.067,0.142,0.024); Corporate = 0.0160
        Capex = @(3.85,2.90,2.42,2.65,2.65,2.64,2.65,2.67,2.69,2.70)
        MatureInterest = 0.059; MatureTax = 0.221
        AR = 0.220; Inventory = 0.304; AP = 0.223; Deposits = 0.060
    }
}
$distress = @{
    Name = 'Debt Restructuring'; Prob = [decimal]0.01; Year = 5
    EBITDA = 650; Multiple = 6; Cash = 200; Costs = 300; Debt = 6650
    OtherPriority = 350
}
$startCogs = @(([decimal]2276/4185),([decimal]847/2818),([decimal]1369/2071))
$startSga = @(([decimal]801/4185),([decimal]637/2818),([decimal]344/2071))
$startEng = @(([decimal]275/4185),([decimal]393/2818),([decimal]46/2071))
$segmentOther = @(0.0015,0.0035,0)
$q1Share = @(([decimal]953/4185),([decimal]629/2818),([decimal]523/2071))
# Note 3's FY27–31 total intangibles amortization, less 11 of internal software.
$oldAmort = @(112,99,62,60,47,39,31,24,18,13)
[decimal]$internalSoftwareDA = 11
$earningsCredit = @(3,3,3,3,0,0,0,0,0,0)
$absorption = @(0,-0.003,0.022,0.012,0,-0.001,0,0,0,0)
$underuse = @(0,-0.002,0.013,0.006,0,0,0,0,0,0)

function Get-PaymentFactor([decimal]$rate, [int]$periods) {
    [decimal]$factor = 1
    for ($n = 1; $n -le $periods; $n++) { $factor *= (1 + $rate) }
    return $factor
}
function Get-GrowthRate([decimal]$start, [decimal]$end, [int]$periods) {
    [decimal]$lower = -0.5
    [decimal]$upper = 1
    for ($step=0; $step -lt 60; $step++) {
        [decimal]$midpoint = ($lower + $upper) / 2
        if ($start * (Get-PaymentFactor $midpoint $periods) -gt $end) { $upper = $midpoint }
        else { $lower = $midpoint }
    }
    ($lower + $upper) / 2
}
if ([math]::Abs(([decimal]100 / (Get-PaymentFactor 0.1 2)) - [decimal]82.6446281) -gt 0.000001) {
    throw 'Discount check failed.'
}

function Get-SegmentCost {
    param([decimal[]]$Sales, $Scenario, [int]$Time, $Assumptions)
    [decimal]$blend = ($Time - 1) / [decimal]9
    [decimal]$efficiency = $blend * $Assumptions.Margin
    for ($i = 0; $i -lt 3; $i++) {
        [decimal]$costRate = $startCogs[$i] + ([decimal]$Scenario.COGS[$i] - $startCogs[$i]) * $blend
        [decimal]$sgaRate = $startSga[$i] + ([decimal]$Scenario.SGA[$i] - $startSga[$i]) * $blend
        [decimal]$engRate = $startEng[$i] + ([decimal]$Scenario.Eng[$i] - $startEng[$i]) * $blend
        $costRate += [decimal]$absorption[$Time-1]
        $sgaRate += [decimal]$underuse[$Time-1] - $efficiency
        if ($Time -eq 3) { $costRate -= $Assumptions.Cycle * [decimal]0.18 }
        [pscustomobject]@{
            COGS = $Sales[$i] * $costRate
            SGA = $Sales[$i] * $sgaRate
            Eng = $Sales[$i] * $engRate
            OI = $Sales[$i] * (1 - $costRate - $sgaRate - $engRate + [decimal]$segmentOther[$i])
        }
    }
}

function Get-Outcome {
    param(
        [string]$ID, $Assumptions, [decimal]$Rate,
        [decimal]$DebtShare, [switch]$FreezeRatios
    )
    if ($ID -eq 'D') {
        [decimal]$unfloored = [decimal]$distress.EBITDA * [decimal]$distress.Multiple +
            [decimal]$distress.Cash - [decimal]$distress.Costs -
            [decimal]$distress.Debt - [decimal]$distress.OtherPriority
        return [pscustomobject]@{
            ID = 'D'; Name = $distress.Name; Prob = $distress.Prob
            Equity = $unfloored / (Get-PaymentFactor $Rate $distress.Year)
            Value = 0; UnflooredPerShare = $unfloored / (Get-PaymentFactor $Rate $distress.Year) / $shares
            Recovery = $unfloored
        }
    }
    $s = $scenarios[$ID]
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$debt = $openingDebt
    [decimal]$capital = $openingCapital
    [decimal]$working = $openingWC
    [decimal]$ppe = 871
    [decimal]$intangible = 4493
    [decimal]$longOther = $openingCapital - $working - $ppe - $intangible
    [decimal]$priorSales = 9074
    [decimal]$priorEq = $capital - $debt
    [decimal]$pvExplicit = 0
    [decimal]$amortCohort = 0
    [decimal]$deal = $Assumptions.Agilox
    $preFade = $null
    $seg = [decimal[]]($s.Fiscal27)
    for ($segment=0; $segment -lt 3; $segment++) { $seg[$segment] *= $Assumptions.GuideSales }
    # Opening groups within two segments are estimates, scaled to the reported segment totals.
    [decimal]$hardwareMix = 1 - $Assumptions.PaidMix
    [decimal]$projectMix = 1 - $Assumptions.ServiceMix
    [decimal]$hardware = 0
    [decimal]$software = 0
    [decimal]$projects = 0
    [decimal]$service = 0
    for ($t = 1; $t -le 10; $t++) {
        if ($t -eq 1) {
            # 76 days of FY27 Q1 elapsed. Substitute 76 days of FY28 Q1 growth for each group.
            $seg[0] += $seg[0] * [decimal]$q1Share[0] * $stub * (([decimal]$s.Devices[0] + [decimal]$s.Price[0]) / 100)
            $seg[1] += $seg[1] * [decimal]$q1Share[1] * $stub *
                (($hardwareMix * [decimal]$s.Control[0] + $Assumptions.PaidMix * [decimal]$s.Sites[0] + [decimal]$s.Price[0]) / 100)
            $seg[2] += $seg[2] * [decimal]$q1Share[2] * $stub *
                (($projectMix * [decimal]$s.Projects[0] + $Assumptions.ServiceMix * [decimal]$s.Service[0] + [decimal]$s.Price[0]) / 100)
            $seg[0] += $Assumptions.AgiloxSales + ($stub * [decimal]0.25 * [decimal]20)
            $hardware = $seg[1] * $hardwareMix
            $software = $seg[1] - $hardware
            $projects = $seg[2] * $projectMix
            $service = $seg[2] - $projects
        }
        else {
            $index = $t - 2
            [decimal]$price = [decimal]$s.Price[$index] / 100
            [decimal]$extraCore = 0
            [decimal]$extraSites = 0
            if ($t -ge 5) {
                $extraCore = $Assumptions.CoreUnits
                $extraSites = $Assumptions.PaidSites
            }
            if ($t -eq 3) { $extraCore = $Assumptions.Cycle }
            [decimal]$content = 0.0025
            if ($ID -eq 'B') { $content = 0.004 }
            if ($ID -eq 'C') { $content = 0 }
            [decimal]$annualBuySales = $priorSales * [decimal]$s.Deal * $Assumptions.DealVolume
            if ($t -eq 3) { $annualBuySales *= [decimal]0.5 }
            $deal = $annualBuySales * $Assumptions.DealMultiple
            $seg[0] *= (1 + [decimal]$s.Devices[$index] / 100 + $extraCore) * (1 + $price + $content)
            $seg[0] += $annualBuySales * [decimal]0.45
            if ($t -eq 2) { $seg[0] += 16 }
            $hardware *= (1 + [decimal]$s.Control[$index] / 100 + $extraCore) * (1 + $price)
            $software *= (1 + [decimal]$s.Sites[$index] / 100 + $extraSites) * (1 + [decimal]$s.Fee / 100)
            $software += $annualBuySales * [decimal]0.55
            $projects *= (1 + [decimal]$s.Projects[$index] / 100 + $extraCore) * (1 + $price)
            $service *= (1 + [decimal]$s.Service[$index] / 100 + $extraSites * [decimal]0.5) * (1 + [decimal]$s.Fee / 100)
            $seg[1] = $hardware + $software
            $seg[2] = $projects + $service
        }

        [decimal]$sales = $seg[0] + $seg[1] + $seg[2]
        $cost = @(Get-SegmentCost -Sales $seg -Scenario $s -Time $t -Assumptions $Assumptions)
        [decimal]$cogs = $cost[0].COGS + $cost[1].COGS + $cost[2].COGS
        [decimal]$corp = $sales * [decimal]$s.Corporate
        [decimal]$amort = [decimal]$oldAmort[$t-1] + $amortCohort
        $amortCohort += $deal * [decimal]0.025
        [decimal]$ebit = $cost[0].OI + $cost[1].OI + $cost[2].OI - $corp - $amort
        [decimal]$margin = $ebit / $sales
        [decimal]$capex = $sales * ([decimal]$s.Capex[$t-1] / 100 + $Assumptions.Capex)
        [decimal]$depreciation = $sales * ([decimal]0.0205 + [decimal]0.00036 * ($t - 1))
        if ($ID -eq 'B') { $depreciation += $sales * [decimal]0.0005 * ($t - 1) }
        if ($ID -eq 'C') { $depreciation -= $sales * [decimal]0.0001 * ($t - 1) }
        [decimal]$internalSoftwareCapex = $internalSoftwareDA * ($sales / 9074)
        [decimal]$da = $depreciation + $amort + $internalSoftwareDA
        [decimal]$wcProgress = ($t - 1) / [decimal]9
        [decimal]$arRate = ($openingAR / 9074) * (1 - $wcProgress) + [decimal]$s.AR * $wcProgress
        [decimal]$invRate = ([decimal]1316 / 4492) * (1 - $wcProgress) + [decimal]$s.Inventory * $wcProgress
        [decimal]$apRate = ([decimal]1013 / 4492) * (1 - $wcProgress) + [decimal]$s.AP * $wcProgress
        [decimal]$depositRate = ([decimal]626 / 9074) * (1 - $wcProgress) + [decimal]$s.Deposits * $wcProgress
        if ($t -eq 3) { $arRate += 0.008; $invRate += 0.017; $depositRate -= 0.007 }
        if ($t -eq 4) { $arRate += 0.003; $invRate += 0.007; $depositRate -= 0.002 }
        [decimal]$ar = $sales * $arRate
        [decimal]$inv = $cogs * $invRate
        [decimal]$ap = $cogs * $apRate
        [decimal]$deposits = $sales * $depositRate
        [decimal]$opCash = $cashFloor + ($sales - 9074) * [decimal]0.02
        [decimal]$otherWC = $sales * ($openingOtherWC / 9074)
        [decimal]$normalWC = $ar + $inv - $ap - $deposits + $opCash + $otherWC
        [decimal]$newWC = $openingWC + ($normalWC - $openingWC) * $Assumptions.WC
        $otherWC += $newWC - $normalWC

        if ($t -eq 7) {
            $preFade = @{
                Margin = $margin; Capex = $capex / $sales; DA = $da / $sales
                WC = $newWC / $sales
            }
        }
        if ($FreezeRatios -and $t -gt 7) {
            $margin = $preFade.Margin
            $ebit = $sales * $margin
            $capex = $sales * $preFade.Capex
            $da = $sales * $preFade.DA
            $depreciation = $da - $amort - $internalSoftwareDA
            $otherWC += $sales * $preFade.WC - $newWC
            $newWC = $sales * $preFade.WC
        }

        [decimal]$interestRate = [decimal]0.042 + ([decimal]$s.MatureInterest - [decimal]0.042) *
            [decimal]([math]::Min(($t - 1), 6)) / 6 + $Assumptions.Interest
        [decimal]$intExpense = $debt * $interestRate
        [decimal]$taxRate = [decimal]0.20 + ([decimal]$s.MatureTax - [decimal]0.20) *
            [decimal]([math]::Min(($t - 1), 4)) / 4 + $Assumptions.Tax
        [decimal]$nci = 0
        [decimal]$pretax = $ebit - $intExpense
        [decimal]$taxes = $pretax * $taxRate - [decimal]$earningsCredit[$t-1]
        [decimal]$income = $pretax - $taxes - $nci
        [decimal]$wcInvest = $newWC - $working
        [decimal]$netInvest = $capex - $da + $wcInvest + $deal
        [decimal]$newDebt = $DebtShare * $netInvest
        [decimal]$ownerCF = $income - $netInvest + $newDebt
        [decimal]$pv = $ownerCF / (Get-PaymentFactor $Rate $t)
        $pvExplicit += $pv
        $debt += $newDebt
        $capital += $netInvest
        $ppe += $capex - $depreciation - $internalSoftwareCapex
        $intangible += $deal - $amort + $internalSoftwareCapex - $internalSoftwareDA
        [decimal]$eq = $priorEq + $income - $ownerCF
        if ([math]::Abs($capital - $newWC - $ppe - $intangible - $longOther) -gt 0.000001 -or
            [math]::Abs($capital - $debt - $eq) -gt 0.000001) { throw "Unbalanced $ID P$t" }
        if ([math]::Abs($ar + $inv - $ap - $deposits + $opCash + $otherWC - $newWC) -gt 0.000001) {
            throw "Unbalanced working capital $ID P$t"
        }
        $rows.Add([pscustomobject]@{
            Year=$t; Date=$valuationDate.AddYears($t).ToString('yyyy-MM-dd')
            Devices=$seg[0]; Control=$hardware; Software=$software; Projects=$projects; Service=$service
            Sales=$sales; Growth=$sales/$priorSales-1; COGS=$cogs
            SGA=$cost[0].SGA+$cost[1].SGA+$cost[2].SGA; Eng=$cost[0].Eng+$cost[1].Eng+$cost[2].Eng
            DevicesOI=$cost[0].OI; SoftwareOI=$cost[1].OI; ServicesOI=$cost[2].OI
            Corporate=$corp; Amort=$amort; SBC=$sales*[decimal]0.0103
            EBIT=$ebit; Margin=$margin; Interest=$intExpense; Tax=$taxes; NCI=$nci; Income=$income
            DA=$da; Capex=$capex; WCInvest=$wcInvest; OtherInvest=$deal; NetInvestment=$netInvest
            NetBorrow=$newDebt; OwnerCF=$ownerCF; PV=$pv
            AR=$ar; Inventory=$inv; AP=$ap; Deposits=$deposits; OpCash=$opCash; OtherWC=$otherWC
            Working=$newWC; PPE=$ppe; Intangibles=$intangible; OtherCapital=$longOther
            Capital=$capital; Debt=$debt; Equity=$eq; InterestRate=$interestRate; TaxRate=$taxRate
        })
        $working = $newWC
        $priorSales = $sales
        $priorEq = $eq
    }

    $last = $rows[9]
    [decimal]$return = $Assumptions.R
    if ($ID -eq 'C') { $return = $Rate }
    [decimal]$terminalSales = $last.Sales * (1 + $Assumptions.g)
    [decimal]$terminalEbit = $terminalSales * $last.Margin
    [decimal]$terminalInterest = $last.Debt * $last.InterestRate
    [decimal]$terminalTaxes = ($terminalEbit - $terminalInterest) * $last.TaxRate
    [decimal]$terminalIncome = $terminalEbit - $terminalInterest - $terminalTaxes - $last.NCI * (1 + $Assumptions.g)
    [decimal]$terminalNOPAT = $terminalEbit * (1 - $last.TaxRate)
    [decimal]$terminalInvest = $terminalNOPAT * $Assumptions.g / $return
    [decimal]$terminalCapex = $last.Capex * (1 + $Assumptions.g)
    [decimal]$terminalDA = $last.DA * (1 + $Assumptions.g)
    [decimal]$terminalWC = $last.Working * $Assumptions.g
    [decimal]$terminalOther = $terminalInvest - ($terminalCapex - $terminalDA + $terminalWC)
    [decimal]$terminalBorrow = $DebtShare * $terminalInvest
    [decimal]$terminalCF = $terminalIncome - $terminalInvest + $terminalBorrow
    [decimal]$terminalValue = $terminalCF / ($Rate - $Assumptions.g)
    [decimal]$pvTerminal = $terminalValue / (Get-PaymentFactor $Rate 10)
    [decimal]$bridge = $Assumptions.Investments + $Assumptions.ExcessCash - $otherClaims
    [decimal]$equity = $pvExplicit + $pvTerminal + $bridge
    [pscustomobject]@{
        ID=$ID; Name=$s.Name; Prob=$s.Prob; Rows=$rows; R=$return; ReinvestRate=$Assumptions.g/$return
        TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest
        TerminalTaxes=$terminalTaxes; TerminalNI=$terminalIncome; TerminalNOPAT=$terminalNOPAT
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
        TerminalOther=$terminalOther; TerminalOtherBeyondBoltOns=$terminalOther-$last.OtherInvest*(1+$Assumptions.g)
        TerminalInvest=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF
        TerminalValue=$terminalValue; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Bridge=$bridge
        Equity=$equity; UnflooredPerShare=$equity/$shares; Value=[math]::Max([decimal]0,$equity/$shares)
        FiveYearCAGR=Get-GrowthRate 8989 $rows[4].Sales 5; TenYearCAGR=Get-GrowthRate 8989 $last.Sales 10
        P5Gap=$rows[4].Sales/[decimal]$s.Target[0]-1; P10Gap=$last.Sales/[decimal]$s.Target[1]-1
    }
}

function Get-AllValues($Assumptions, [decimal]$Rate, [decimal]$DebtShare, [switch]$FreezeRatios) {
    foreach ($id in @('A','B','C','D')) {
        Get-Outcome -ID $id -Assumptions $Assumptions -Rate $Rate -DebtShare $DebtShare -FreezeRatios:$FreezeRatios
    }
}
function Get-Weighted($Outcomes) {
    [decimal]$sum = 0
    foreach ($item in $Outcomes) { $sum += $item.Prob * $item.Value }
    $sum
}
function Format-Row($Values) {
    $cells = foreach ($value in $Values) {
        if ($value -is [decimal] -or $value -is [double]) { '{0:N1}' -f $value }
        else { $value }
    }
    '| ' + ($cells -join ' | ') + ' |'
}

$base = @(Get-AllValues $settings $initialRate $leverage)
[decimal]$totalProbability = 0
foreach ($item in $base) { $totalProbability += $item.Prob }
if ($totalProbability -ne 1) { throw 'Probabilities do not sum to 1.' }
$baseWeight = Get-Weighted $base
$minus = @(Get-AllValues $settings ($initialRate - [decimal]0.01) $leverage)
$plus = @(Get-AllValues $settings ($initialRate + [decimal]0.01) $leverage)
$noNew = @(Get-AllValues $settings $initialRate 0)
$frozen = @(Get-AllValues $settings $initialRate $leverage -FreezeRatios)
$deepCase = $settings.Clone()
$deepCase.Cycle = [decimal]$ranges.Cycle[0]
$deepCycle = @(Get-AllValues $deepCase $initialRate $leverage)
for ($i=0; $i -lt 3; $i++) {
    $case = $base[$i]
    if ($case.Rows.Count -ne 10 -or [math]::Abs($case.P5Gap) -gt [decimal]0.25 -or
        [math]::Abs($case.P10Gap) -gt [decimal]0.25 -or
        [math]::Abs($case.Rows[9].Growth-$settings.g) -gt [decimal]0.02) {
        throw "Forecast horizon, sizing or fade mismatch for $($case.ID)."
    }
    if ($noNew[$i].Rows[9].Debt -ne $openingDebt -or $noNew[$i].TerminalBorrow -ne 0 -or
        $frozen[$i].Rows[9].Margin -ne $frozen[$i].Rows[6].Margin) {
        throw "Sensitivity malfunction for $($case.ID)."
    }
}
if ($base[3].Value -ne 0 -or $base[3].UnflooredPerShare -ge 0) { throw 'Distress floor mismatch.' }
$rank = foreach ($key in $ranges.Keys) {
    $low = $settings.Clone()
    $high = $settings.Clone()
    $low[$key] = [decimal]$ranges[$key][0]
    $high[$key] = [decimal]$ranges[$key][1]
    $lowWeight = Get-Weighted @(Get-AllValues $low $initialRate $leverage)
    $highWeight = Get-Weighted @(Get-AllValues $high $initialRate $leverage)
    [pscustomobject]@{
        Input=$key; Low=$low[$key]; High=$high[$key]; LowValue=$lowWeight; HighValue=$highWeight
        Spread=[math]::Abs($highWeight-$lowWeight)
    }
}
$rank = @($rank | Sort-Object Spread -Descending)
$beforeEvidence = $settings.Clone()
$beforeEvidence.Margin = [decimal]0
$beforeEvidence.CoreUnits = [decimal]0
$marginMoved = $beforeEvidence.Clone()
$marginMoved.Margin = $settings.Margin
$valuesBefore = @(Get-AllValues $beforeEvidence $initialRate $leverage)
$valuesMargin = @(Get-AllValues $marginMoved $initialRate $leverage)
"r=$initialRate, L=$leverage, shares=$shares, opening capital=$openingCapital, opening debt=$openingDebt, equity bridge=$equityBridge"
"Weighted value: {0:N4}" -f $baseWeight
$base | Format-Table ID,Prob,Value,UnflooredPerShare,PVExplicit,PVTerminal -AutoSize | Out-String
$rank | Format-Table -AutoSize | Out-String
foreach ($test in @($valuesBefore,$valuesMargin,$base)) {
    ('Evidence revisions: ' + (($test | ForEach-Object { '{0:N2}' -f $_.Value }) -join ' / ') +
        ('; weighted {0:N2}' -f (Get-Weighted $test)))
}
for ($i=0; $i -lt 3; $i++) {
    $o = $base[$i]
    '{0} cycle {1:P2}, credit stress {2:P2}, trough EBIT/gross interest {3:N2}x, last-year EBIT share of revenue {4:P2}, P10 Software and Control sales share {5:P2}' -f
        $o.ID,$o.Rows[2].Growth,$deepCycle[$i].Rows[2].Growth,($o.Rows[2].EBIT/$o.Rows[2].Interest),$o.Rows[9].Margin,
        (($o.Rows[9].Software+$o.Rows[9].Control)/$o.Rows[9].Sales)
}
'December stub cash proxy {0:N2}, declared dividend cash proxy {1:N2}, implied gross cash {2:N2}' -f
    (170*$stub),([decimal]109.758673*[decimal]1.45),(433+170*$stub-[decimal]109.758673*[decimal]1.45)
('BEA industrial equipment 2016-25 CAGR {0:P2}, 2019-20 change {1:P2}, 2008-09 change {2:P2}' -f
    (Get-GrowthRate 224.929 268.783 9),([decimal]231.744/[decimal]253.167-1),([decimal]164.391/[decimal]210.504-1))
'Distress break-even multiple {0:N2}x' -f (([decimal]$distress.Debt+$distress.OtherPriority+$distress.Costs-$distress.Cash)/$distress.EBITDA)
$sensitiveRows = for ($i=0; $i -lt $base.Count; $i++) {
    [pscustomobject]@{
        ID=$base[$i].ID; Minus=$minus[$i].Value; Plus=$plus[$i].Value
        NoNewBorrowing=$noNew[$i].Value; Freeze=$frozen[$i].Value
    }
}
$sensitiveRows | Format-Table -AutoSize | Out-String

if ($WriteTables) {
    $schedule = @('# Forecasts and valuation', '', 'USD millions except growth and margins. Positive investment consumes cash.')
    for ($i = 0; $i -lt 3; $i++) {
        $o = $base[$i]
        $schedule += '', ('## '+$o.ID+' '+$o.Name), ''
        $schedule += '| P | Devices | Control hardware | Paid software | Projects | Service | Revenue | YoY | Cost of sales | SG&A | Engineering | Segment OI D/S/L | Corporate | Amort | EBIT | EBIT % | Interest | Tax | NCI | Parent NI |'
        $schedule += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($j in $o.Rows) {
            $schedule += Format-Row @($j.Year,$j.Devices,$j.Control,$j.Software,$j.Projects,$j.Service,$j.Sales,
                ('{0:P1}' -f $j.Growth),$j.COGS,$j.SGA,$j.Eng,('{0:N0}/{1:N0}/{2:N0}' -f $j.DevicesOI,$j.SoftwareOI,$j.ServicesOI),
                $j.Corporate,$j.Amort,$j.EBIT,('{0:P1}' -f $j.Margin),$j.Interest,$j.Tax,$j.NCI,$j.Income)
        }
        $schedule += '', '| P | D&A | Capex | WC investment | Acquisitions | Net investment | Net debt raised | Owner CF | PV | NWC | PP&E | Intangibles | Other capital | Capital | Debt | Operating equity |'
        $schedule += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($j in $o.Rows) {
            $schedule += Format-Row @($j.Year,$j.DA,$j.Capex,$j.WCInvest,$j.OtherInvest,$j.NetInvestment,$j.NetBorrow,
                $j.OwnerCF,$j.PV,$j.Working,$j.PPE,$j.Intangibles,$j.OtherCapital,$j.Capital,$j.Debt,$j.Equity)
        }
        $schedule += '', '| Metric | Value |', '|---|---:|'
        foreach ($field in @('TerminalSales','TerminalEBIT','TerminalInterest','TerminalTaxes','TerminalNI','TerminalNOPAT','TerminalDA','TerminalCapex','TerminalWC','TerminalOther','TerminalOtherBeyondBoltOns','TerminalInvest','TerminalBorrow','TerminalCF','TerminalValue','PVExplicit','PVTerminal','Bridge','Equity','UnflooredPerShare','Value')) {
            $schedule += Format-Row @($field,$o.$field)
        }
        $schedule += ('P5/P10 CAGR {0:P2}/{1:P2}, deviation from research sizing {2:P2}/{3:P2}.' -f
            $o.FiveYearCAGR,$o.TenYearCAGR,$o.P5Gap,$o.P10Gap)
        $o.Rows | Export-Csv -Path (Join-Path $PSScriptRoot "02-model-schedule-$($o.ID).csv") -Encoding UTF8 -NoTypeInformation
    }
    $schedule += '', '## D Debt Restructuring', '',
        ('EBITDA {0}, multiple {1}, unrestricted cash {2}, restructuring costs {3}, debt {4}, other priority {5}. Pre-floor event residual {6:N1}, unfloored date PV/share {7:N2}, floored equity zero.' -f
        $distress.EBITDA,$distress.Multiple,$distress.Cash,$distress.Costs,$distress.Debt,$distress.OtherPriority,$base[3].Recovery,$base[3].UnflooredPerShare)
    $schedule | Set-Content -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-schedules.md')
    $compact = @()
    foreach ($o in $base[0..2]) {
        $compact += '', ('### ' + $o.ID + ' ' + $o.Name), ''
        $compact += '| P | Devices | HW / paid SW | Projects / service | Revenue | Growth | COGS / SG&A / Eng. | EBIT | Margin | Interest / tax | Parent NI |'
        $compact += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($j in $o.Rows) {
            $compact += ('| {0} | {1:N0} | {2:N0} / {3:N0} | {4:N0} / {5:N0} | {6:N0} | {7:P1} | {8:N0} / {9:N0} / {10:N0} | {11:N0} | {12:P1} | {13:N0} / {14:N0} | {15:N0} |' -f
                $j.Year,$j.Devices,$j.Control,$j.Software,$j.Projects,$j.Service,$j.Sales,$j.Growth,$j.COGS,$j.SGA,$j.Eng,$j.EBIT,$j.Margin,$j.Interest,$j.Tax,$j.Income)
        }
        $compact += '', '| P | D&A / capex | Change in NWC / deals | Net borrowing | Owner CF | PV | NWC / PP&E / intangibles | Operating capital | Debt / equity |'
        $compact += '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($j in $o.Rows) {
            $compact += ('| {0} | {1:N0} / {2:N0} | {3:N0} / {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} / {9:N0} / {10:N0} | {11:N0} | {12:N0} / {13:N0} |' -f
                $j.Year,$j.DA,$j.Capex,$j.WCInvest,$j.OtherInvest,$j.NetBorrow,$j.OwnerCF,$j.PV,$j.Working,$j.PPE,$j.Intangibles,$j.Capital,$j.Debt,$j.Equity)
        }
    }
    $compact | Set-Content -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-schedules-compact.md')
    $rank | Export-Csv -Path (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -Encoding UTF8 -NoTypeInformation
    $sensitiveRows | Export-Csv -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -Encoding UTF8 -NoTypeInformation
    $output = @('# Valuation and sensitivity', '', '| ID | Name | Probability | Per-share value | Minus 100 bp | Plus 100 bp | No new borrowing | P7 ratios held |',
        '|---|---|---:|---:|---:|---:|---:|---:|')
    for ($i=0; $i -lt $base.Count; $i++) {
        $o=$base[$i]; $x=$sensitiveRows[$i]
        $output += ('| {0} | {1} | {2:F2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} |' -f
            $o.ID,$o.Name,$o.Prob,$o.Value,$x.Minus,$x.Plus,$x.NoNewBorrowing,$x.Freeze)
    }
    $output += '', ('Weighted per share **{0:N2}**.' -f $baseWeight)
    $output | Set-Content -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-values.md')
}

