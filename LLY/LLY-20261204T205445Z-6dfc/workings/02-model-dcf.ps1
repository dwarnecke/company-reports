param(
    [hashtable]$Inputs = @{},
    [switch]$Rank,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'

# USD billions except prices ($ thousands), patient equivalents (millions)
# and diluted shares (billions). Date and balance sheet inputs are common.
$valuationDate = [datetime]'2026-12-04'
$balanceDate = [datetime]'2026-09-30'
$fiscalYearEnd = [datetime]'2026-12-31'
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$shares = [decimal]0.892245031
$debt = [decimal]49.503
$bookEquity = [decimal]40.271
$cash = [decimal]4.885
$minimumCash = [decimal]3
$liquidSecurities = [decimal]1.273
$unquotedInvestments = [decimal]2.814
$unquotedRecovery = [decimal]0.50
$longTermLegacyTax = [decimal]6.070
$bookMilestones = [decimal]2.888
$currentBookMilestones = [decimal]0.818
$meridaCash = [decimal]1.0
$meridaMilestoneReserve = [decimal]0.40
$exDividend = [decimal]1.540
$quarterBuybacks = [decimal]0.374
$q4CashFromOperations = [decimal]10.300
$q4AllInCapex = [decimal]3.400
$q4DA = [decimal]0.590
$q4WorkingInvestment = [decimal]0.700
$q4NewRights = [decimal]1.100
$bookPPE = [decimal]32.188
$bookIntangibles = [decimal]18.084
$bookWorkingCapital = [decimal]22.089 + 3.142 + 18.194 + 16.862 + (0.091 - 0.074) -
    5.793 - 2.292 - 24.170 - (12.224 - $currentBookMilestones)
$incomeTax = [decimal]0.200
$carryforwardUse = [decimal[]](0.120, 0.080)
$interestRate = [decimal]0.0435
$safetyCosts = [decimal[]](0,0,0.8,2.0,2.2,1.8,1.5,1.25,1.15,1.10)
$q4COGS = [decimal]3.950
$q4Research = [decimal]4.700
$q4Selling = [decimal]3.200
$preFadePeriod = 7

# Published sales bridge for the opening stub, with Foundayo folded into newer incretins.
$fy26 = [decimal[]](60.350, 13.000, 10.130, 5.550, 1.720, 0.750)
$nineMonths26 = [decimal[]](44.000, 9.877, 7.437, 4.055, 1.254, 0.547)
$q4CoreAnnualPrice = [decimal]3.55
$fy27Patients = [decimal]21.2
$fy27NetPrice = [decimal]3.45

# P1 specialty columns are FY2027 estimates before the fiscal stub is blended in.
# Quantity and price are effective treatment units and realized net prices.
$specialty = @'
Period,LegacyUnits,LegacyPrice,OncologyUnits,OncologyPrice,ImmuneUnits,ImmunePrice,NeuroUnits,NeuroPrice,Other
1,11.20,1.10,0.235,48,0.300,20.5,0.250,8.0,0.75
2,11.90,0.97,0.253,48,0.330,20.0,0.252,8.2,0.75
3,11.60,0.86,0.271,48,0.349,19.5,0.253,8.4,0.76
4,11.10,0.80,0.290,46,0.372,19.0,0.255,8.6,0.77
5,10.00,0.78,0.295,41,0.381,17.5,0.260,8.8,0.78
6,10.00,0.76,0.320,39,0.390,17.3,0.263,8.8,0.79
7,10.10,0.76,0.341,38.5,0.402,17.2,0.268,8.9,0.80
8,10.36,0.76,0.350,38.5,0.414,17.2,0.269,8.9,0.80
9,10.60,0.77,0.361,38.5,0.429,17.2,0.273,8.9,0.81
10,10.80,0.77,0.372,38.5,0.440,17.2,0.278,9.0,0.82
'@ | ConvertFrom-Csv

# Periods 2 to 10. Cost is blended incretin manufacturing/royalty cost per patient-year.
# Spare is incremental unused or transition plant expense. ResearchFloor and SellingFloor
# are billions before variable shares of sales. DA and capex are all-in shares of revenue.
# External is annual acquisition/license/replacement cash for new opportunities.
$paths = @'
ID,Period,Users,Price,Cost,Spare,ResearchFloor,SellingFloor,Capex,DA,NWC,External,Specialty
A,2,24.0,3.38,.392,.08,11.3,8.6,.119,.029,.177,4.3,1
A,3,26.6,3.32,.385,.05,11.6,8.8,.108,.033,.178,4.6,1
A,4,28.6,3.25,.376,.02,11.8,9.0,.098,.038,.179,5.0,1
A,5,30.0,3.20,.367,.02,12.0,9.1,.086,.044,.180,5.2,1
A,6,31.0,3.10,.360,.10,12.2,9.3,.078,.046,.180,5.4,1
A,7,31.2,3.01,.357,.24,12.4,9.4,.075,.047,.180,5.7,1
A,8,30.6,2.93,.355,.43,12.6,9.5,.071,.048,.178,6.0,1
A,9,29.2,2.92,.353,.48,12.8,9.6,.070,.048,.177,6.2,1
A,10,30.0,2.90,.354,.63,13.0,9.7,.070,.049,.177,6.4,1
B,2,25.2,3.34,.391,.06,11.5,8.7,.126,.029,.181,4.6,1
B,3,30.4,3.27,.375,.00,12.1,8.9,.121,.033,.184,5.0,1
B,4,35.2,3.12,.361,.00,12.7,9.2,.109,.038,.186,5.5,1.01
B,5,40.0,3.00,.345,.00,13.1,9.4,.099,.042,.186,6.1,1.02
B,6,43.0,2.92,.333,.00,13.4,9.6,.092,.044,.187,6.5,1.03
B,7,45.7,2.86,.325,.00,13.8,9.8,.086,.046,.187,6.8,1.04
B,8,47.5,2.83,.322,.00,14.2,10.0,.081,.047,.186,7.1,1.04
B,9,48.9,2.80,.320,.05,14.6,10.2,.079,.048,.185,7.4,1.04
B,10,50.0,2.80,.320,.10,15.0,10.4,.078,.048,.185,7.7,1.03
C,2,23.0,3.30,.390,.20,11.3,8.6,.113,.030,.177,4.0,1
C,3,25.0,3.08,.381,.50,11.5,8.7,.104,.036,.176,4.3,1
C,4,26.3,2.92,.373,.80,11.6,8.7,.090,.043,.175,4.5,.99
C,5,26.0,2.75,.358,1.05,11.6,8.6,.075,.048,.173,4.5,.98
C,6,25.3,2.55,.346,1.15,11.3,8.3,.070,.051,.169,4.3,.97
C,7,25.0,2.20,.336,1.20,10.9,8.0,.065,.054,.166,4.1,.97
C,8,23.6,1.96,.330,1.20,10.6,7.6,.062,.055,.162,4.0,.96
C,9,22.6,1.91,.327,1.10,10.5,7.4,.062,.054,.159,4.0,.96
C,10,23.0,1.90,.326,1.00,10.6,7.4,.062,.053,.159,4.1,.96
D,2,23.6,3.35,.394,.20,11.4,8.6,.115,.030,.177,4.2,1
D,3,25.8,3.27,.390,.35,11.7,8.8,.104,.036,.176,4.4,1
D,4,24.1,3.03,.388,.80,11.7,8.7,.086,.044,.170,4.5,1
D,5,23.0,2.65,.382,1.50,11.6,8.3,.070,.051,.162,4.6,1
D,6,20.0,2.25,.377,1.70,11.3,7.9,.065,.055,.153,4.4,1
D,7,17.1,1.95,.364,1.65,10.8,7.5,.061,.058,.147,4.2,1
D,8,14.3,1.83,.350,1.55,10.2,7.1,.060,.055,.144,4.0,.99
D,9,14.6,1.80,.346,1.38,10.0,6.9,.061,.054,.143,4.0,.99
D,10,15.0,1.80,.345,1.25,10.0,6.9,.061,.053,.143,4.1,1
E,2,23.5,3.36,.398,.18,11.3,8.6,.115,.030,.175,4.1,1
E,3,22.3,3.22,.405,.80,11.4,8.5,.095,.039,.170,4.1,1
E,4,18.4,2.92,.416,1.70,11.0,8.2,.079,.048,.162,4.0,.99
E,5,15.0,2.70,.423,2.0,10.5,7.7,.067,.055,.151,3.8,1
E,6,12.2,2.62,.429,2.2,10.0,7.2,.062,.059,.143,3.6,.99
E,7,10.0,2.56,.432,2.0,9.3,6.7,.058,.061,.138,3.3,.94
E,8,8.6,2.43,.431,1.8,8.8,6.3,.056,.058,.135,3.2,.87
E,9,8.8,2.42,.425,1.55,8.5,6.0,.057,.056,.135,3.2,.875
E,10,9.0,2.40,.421,1.45,8.5,6.0,.057,.055,.135,3.3,.88
'@ | ConvertFrom-Csv

$cases = @'
ID,Name,Probability,Target5,Target10
A,Differentiated Care,.45,125,120
B,Prevention Standard,.20,150,174
C,Formulary Substitution,.25,100,76
D,Early Generics,.07,90,60
E,Safety Restriction,.03,70,51
'@ | ConvertFrom-Csv

# Low and high are economic inputs, not percentage shocks to value.
# PriceA and UsersA express the common change in mature demand in A units.
$parameters = [ordered]@{
    PriceA = [decimal[]](2.90, 2.20, 3.45)
    UsersA = [decimal[]](30, 21, 39)
    ResearchVariable = [decimal[]](0.062, 0.043, 0.105)
    Growth = [decimal[]](0.032, 0.024, 0.039)
    UnitCostShift = [decimal[]](0, -0.11, 0.16)
    CapexShift = [decimal[]](0, -0.018, 0.021)
    ExternalShift = [decimal[]](0, -2.0, 3.0)
    CashTax = [decimal[]]($incomeTax, 0.175, 0.235)
    WorkingCapitalShift = [decimal[]](0, -0.040, 0.037)
    DurableReturn = [decimal[]](0.140, 0.115, 0.160)
    SellingVariable = [decimal[]](0.047, 0.036, 0.064)
    FY27Users = [decimal[]]($fy27Patients, 18.8, 24.2)
    SpecialtyScale = [decimal[]](1, 0.89, 1.12)
    RefinanceRate = [decimal[]]($interestRate, 0.039, 0.057)
    OpeningAdjustment = [decimal[]](0, -2.0, 2.5)
}

$r = $treasury + $premium
$quarterDays = [decimal]($fiscalYearEnd - $balanceDate).Days
$daysBefore = [decimal]($valuationDate - $balanceDate).Days
$daysAfter = [decimal]($fiscalYearEnd - $valuationDate).Days
$quarterBefore = $daysBefore / $quarterDays
$quarterAfter = $daysAfter / $quarterDays
$fy27Weight = ([decimal]365 - $daysAfter) / [decimal]365
$restrictedClaims = $longTermLegacyTax + $bookMilestones
$investedCapital = $debt + $bookEquity + $restrictedClaims -
    (($cash - $minimumCash) + $liquidSecurities + $unquotedInvestments)
$leverage = $debt / $investedCapital
$cashSinceFiled = $quarterBefore * ($q4CashFromOperations - $q4AllInCapex - $q4NewRights - $quarterBuybacks) - $meridaCash
$excessAssets = $cash - $minimumCash + $liquidSecurities +
    $unquotedInvestments * $unquotedRecovery + $cashSinceFiled - $exDividend
$equityAdjustment = $excessAssets - $restrictedClaims - $meridaMilestoneReserve
$openingPPE = $bookPPE + $quarterBefore * ($q4AllInCapex - [decimal]0.75 * $q4DA)
$openingIP = $bookIntangibles + $meridaCash + $quarterBefore * ($q4NewRights - [decimal]0.25 * $q4DA)
$openingNWC = $bookWorkingCapital + $quarterBefore * $q4WorkingInvestment
$otherOperatingNet = $investedCapital - $bookPPE - $bookIntangibles - $bookWorkingCapital

$q4Revenue = [decimal[]]@(for ($i = 0; $i -lt $fy26.Count; $i++) { $fy26[$i] - $nineMonths26[$i] })
if (([decimal]121 / ((1 + [decimal]0.10) * (1 + [decimal]0.10))) -ne 100) {
    throw 'Discount-factor check failed.'
}
if ($quarterDays -ne 92 -or $daysAfter -ne 27 -or $daysBefore -ne 65) {
    throw 'Fiscal stub dates do not reconcile.'
}

function Get-Settings($Overrides) {
    $settings = @{}
    foreach ($name in $parameters.Keys) {
        $settings[$name] = $parameters[$name][0]
        if ($Overrides.ContainsKey($name)) { $settings[$name] = [decimal]$Overrides[$name] }
    }
    return $settings
}

function Get-Revenue($Mix, [decimal]$Scale, [decimal]$Users, [decimal]$NetPrice) {
    return [decimal[]]@(
        ($Users * $NetPrice)
        ([decimal]$Mix.LegacyUnits * [decimal]$Mix.LegacyPrice * $Scale)
        ([decimal]$Mix.OncologyUnits * [decimal]$Mix.OncologyPrice * $Scale)
        ([decimal]$Mix.ImmuneUnits * [decimal]$Mix.ImmunePrice * $Scale)
        ([decimal]$Mix.NeuroUnits * [decimal]$Mix.NeuroPrice * $Scale)
        ([decimal]$Mix.Other * $Scale)
    )
}

function Get-TotalRevenue([decimal[]]$Revenue) {
    [decimal]$total = 0
    foreach ($line in $Revenue) { $total += $line }
    return $total
}

function Get-Outcome($Case, $Settings, [decimal]$Rate, [decimal]$Funding, [bool]$Freeze) {
    $debtOpen = $debt
    $ppe = $openingPPE
    $ip = $openingIP
    $nwc = $openingNWC
    $equity = $ppe + $ip + $nwc + $otherOperatingNet - $debtOpen
    $factor = [decimal]1
    $pv = [decimal]0
    $periodRows = New-Object 'System.Collections.Generic.List[object]'
    $casePath = @($paths | Where-Object ID -eq $Case.ID)
    $previousRevenue = [decimal]91.5
    for ($period = 1; $period -le 10; $period++) {
        $mix = $specialty[$period - 1]
        if ($period -eq 1) {
            $revenueParts = Get-Revenue $mix 1 $Settings.FY27Users $fy27NetPrice
            $fy27Revenue = Get-TotalRevenue $revenueParts
            $fy27CoreCosts = $Settings.FY27Users * [decimal]0.40
            $fy27OtherCosts = ($fy27Revenue - $revenueParts[0]) * [decimal]0.22 + [decimal]1.35
            $cogs = ($fy27CoreCosts + $fy27OtherCosts) * $fy27Weight + $q4COGS * $quarterAfter
            $rd = ([decimal]11 + [decimal]0.062 * $fy27Revenue) * $fy27Weight + $q4Research * $quarterAfter
            $selling = ([decimal]8.3 + [decimal]0.047 * $fy27Revenue) * $fy27Weight + $q4Selling * $quarterAfter
            $capex = [decimal]13.10 * $fy27Weight + $q4AllInCapex * $quarterAfter
            $da = [decimal]2.85 * $fy27Weight + $q4DA * $quarterAfter
            $external = [decimal]4.2 * $fy27Weight + $q4NewRights * $quarterAfter
            $endingNWC = [decimal]18.5
            for ($i = 0; $i -lt $revenueParts.Count; $i++) {
                $revenueParts[$i] = $revenueParts[$i] * $fy27Weight + $q4Revenue[$i] * $quarterAfter
            }
            $users = $Settings.FY27Users * $fy27Weight + $q4Revenue[0] / $q4CoreAnnualPrice * $quarterAfter
            $netPrice = $revenueParts[0] / $users
            $riskCost = [decimal]0.10
        } else {
            $inputsForYear = $casePath[$period - 2]
            $phaseIn = [decimal]($period - 1) / [decimal]9
            $nearTermDemand = ($Settings.FY27Users - $fy27Patients) * [decimal]0.5 / ($period - 1)
            $users = [decimal]$inputsForYear.Users * (1 + ($Settings.UsersA / [decimal]30 - 1) * $phaseIn) +
                $nearTermDemand
            $netPrice = [decimal]$inputsForYear.Price + ($Settings.PriceA - [decimal]2.9) * $phaseIn
            $specialtyScale = [decimal]$inputsForYear.Specialty * (1 + ($Settings.SpecialtyScale - 1) * $phaseIn)
            $revenueParts = Get-Revenue $mix $specialtyScale $users $netPrice
            $revenue = Get-TotalRevenue $revenueParts
            $cogs = $users * ([decimal]$inputsForYear.Cost + $Settings.UnitCostShift * $phaseIn) +
                ($revenue - $revenueParts[0]) * [decimal]0.22 + [decimal]1.35 + [decimal]$inputsForYear.Spare
            $rd = [decimal]$inputsForYear.ResearchFloor +
                ([decimal]0.062 + ($Settings.ResearchVariable - [decimal]0.062) * $phaseIn) * $revenue
            $selling = [decimal]$inputsForYear.SellingFloor +
                ([decimal]0.047 + ($Settings.SellingVariable - [decimal]0.047) * $phaseIn) * $revenue
            $capex = ([decimal]$inputsForYear.Capex + $Settings.CapexShift * $phaseIn) * $revenue
            $da = [decimal]$inputsForYear.DA * $revenue
            $external = [decimal]$inputsForYear.External + $Settings.ExternalShift * $phaseIn
            $endingNWC = ([decimal]$inputsForYear.NWC + $Settings.WorkingCapitalShift * $phaseIn) * $revenue
            $riskCost = [decimal]0.10
            if ($Case.ID -eq 'D' -and $period -ge 4) { $riskCost = [decimal]0.50 }
            if ($Case.ID -eq 'E' -and $period -ge 3) {
                $riskCost = $safetyCosts[$period - 1]
            }
        }
        $revenue = Get-TotalRevenue $revenueParts
        $ebit = $revenue - $cogs - $rd - $selling - $riskCost
        if ($Freeze -and $period -gt $preFadePeriod) {
            $prior = $periodRows[$preFadePeriod - 1]
            $ebit = $prior.Margin * $revenue
            $capex = $prior.Capex / $prior.Revenue * $revenue
            $da = $prior.DA / $prior.Revenue * $revenue
            $endingNWC = $prior.WorkingCapital / $prior.Revenue * $revenue
        }
        $deltaNWC = $endingNWC - $nwc
        $investment = $capex - $da + $deltaNWC + $external
        $netDebtIssued = $Funding * $investment
        $interest = $debtOpen * $Settings.RefinanceRate
        $pretax = $ebit - $interest
        $tax = $pretax * $Settings.CashTax
        if ($period -le $carryforwardUse.Count) { $tax -= $carryforwardUse[$period - 1] }
        $netIncome = $pretax - $tax
        $ownerCash = $netIncome - $investment + $netDebtIssued
        $factor *= (1 + $Rate)
        $present = $ownerCash / $factor
        $pv += $present
        $ppe += $capex - $da * [decimal]0.75
        $ip += $external - $da * [decimal]0.25
        $nwc = $endingNWC
        $debtClose = $debtOpen + $netDebtIssued
        $equity += $netIncome - $ownerCash
        $capital = $ppe + $ip + $nwc + $otherOperatingNet
        $balanceError = $capital - $debtClose - $equity
        if ([math]::Abs([decimal]$balanceError) -gt [decimal]0.0000001) { throw "Operating balance fails for $($Case.ID) P$period." }
        $periodRows.Add([pscustomobject][ordered]@{
            Period=$period; YearEnd=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Users=$users; NetPrice=$netPrice; Incretin=$revenueParts[0]; Legacy=$revenueParts[1]
            Oncology=$revenueParts[2]; Immunology=$revenueParts[3]; Neuroscience=$revenueParts[4]; Other=$revenueParts[5]
            Revenue=$revenue; Growth=$revenue/$previousRevenue-1
            COGS=$cogs; InternalRD=$rd; Selling=$selling; RiskCost=$riskCost; EBIT=$ebit; Margin=$ebit/$revenue
            SBCIncluded=$revenue * [decimal]0.008
            DebtOpen=$debtOpen; Interest=$interest; Taxes=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; DeltaWC=$deltaNWC; External=$external; Investment=$investment
            NetBorrowing=$netDebtIssued; OwnerCF=$ownerCash; PV=$present
            PlantSoftware=$ppe; IntangibleIP=$ip; WorkingCapital=$nwc; OtherOperatingNet=$otherOperatingNet
            Capital=$capital; DebtClose=$debtClose; OperatingEquity=$equity; BalanceError=$balanceError
        })
        $debtOpen = $debtClose
        $previousRevenue = $revenue
    }
    $last = $periodRows[9]
    $g = $Settings.Growth
    $return = $Rate
    if ($Case.ID -eq 'B') { $return = $Settings.DurableReturn }
    if ($g -ge $Rate -or $g -ge $return) { throw 'Invalid terminal spread.' }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalInterest = $debtOpen * $Settings.RefinanceRate
    $terminalTax = ($terminalEBIT - $terminalInterest) * $Settings.CashTax
    $terminalNI = $terminalEBIT - $terminalInterest - $terminalTax
    $terminalNOPAT = $terminalEBIT * (1 - $Settings.CashTax)
    $reinvestmentShare = $g / $return
    $terminalInvestment = $terminalNOPAT * $reinvestmentShare
    $terminalDebtIssued = $Funding * $terminalInvestment
    $terminalOwnerCash = $terminalNI - $terminalInvestment + $terminalDebtIssued
    $terminal = $terminalOwnerCash / ($Rate - $g)
    $pvTerminal = $terminal / $factor
    $caseAdjustment = $equityAdjustment + $Settings.OpeningAdjustment
    $unfloored = ($pv + $pvTerminal + $caseAdjustment) / $shares
    return [pscustomobject][ordered]@{
        ID=$Case.ID; Name=$Case.Name; Probability=[decimal]$Case.Probability;
        Path=$periodRows; Revenue5=$periodRows[4].Revenue; Revenue10=$last.Revenue
        Comparison5=$periodRows[4].Revenue/[decimal]$Case.Target5-1
        Comparison10=$last.Revenue/[decimal]$Case.Target10-1
        TerminalRevenue=$terminalRevenue; TerminalMargin=$last.Margin; TerminalEBIT=$terminalEBIT
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNI
        TerminalNOPAT=$terminalNOPAT; R=$return; ReinvestShare=$reinvestmentShare
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalDebtIssued
        TerminalCF=$terminalOwnerCash; TerminalValue=$terminal; PVTerminal=$pvTerminal
        PVExplicit=$pv; EquityAdjustment=$caseAdjustment; Unfloored=$unfloored
        Value=[math]::Max([decimal]0, [decimal]$unfloored)
    }
}

function Get-Portfolio($Settings, [decimal]$Rate, [decimal]$Funding, [bool]$Freeze = $false) {
    $rows = @(foreach ($case in $cases) { Get-Outcome $case $Settings $Rate $Funding $Freeze })
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($row in $rows) {
        $weighted += $row.Probability * $row.Value
        $probability += $row.Probability
    }
    if ($probability -ne 1) { throw 'Probabilities do not sum to one.' }
    return [pscustomobject]@{ Cases=$rows; Weighted=$weighted }
}

function Round-Values($Row) {
    $result = [ordered]@{}
    foreach ($prop in $Row.PSObject.Properties) {
        if ($prop.Name -eq 'Path') { continue }
        $result[$prop.Name] = $prop.Value
        if ($prop.Value -is [decimal]) { $result[$prop.Name] = [decimal]::Round($prop.Value, 6) }
    }
    return [pscustomobject]$result
}

Write-Output 'Check: 121 discounted twice at 10% equals 100.'
Write-Output "Treasury=$treasury ERP=$premium r=$r Shares=$shares BookCapital=$investedCapital L=$leverage"
Write-Output "CashSinceFiled=$cashSinceFiled GrossExcess=$excessAssets EquityAdjustment=$equityAdjustment OpeningWC=$openingNWC OtherOperatingNet=$otherOperatingNet"
$settings = Get-Settings $Inputs
$base = Get-Portfolio $settings $r $leverage
$lowerRate = Get-Portfolio $settings ($r - [decimal]0.01) $leverage
$higherRate = Get-Portfolio $settings ($r + [decimal]0.01) $leverage
$noBorrowing = Get-Portfolio $settings $r 0
$frozenRatios = Get-Portfolio $settings $r $leverage $true
$sensitivity = for ($i = 0; $i -lt $cases.Count; $i++) {
    $item = $base.Cases[$i]
    [pscustomobject][ordered]@{
        ID=$item.ID; Probability=$item.Probability; Unfloored=$item.Unfloored; Base=$item.Value
        Minus100bp=$lowerRate.Cases[$i].Value; Plus100bp=$higherRate.Cases[$i].Value
        NoNewBorrowing=$noBorrowing.Cases[$i].Value; Freeze=$frozenRatios.Cases[$i].Value
    }
}
$sensitivity | ForEach-Object { Round-Values $_ } | Format-Table -AutoSize
Write-Output "Probability-weighted equity value per share = $([decimal]::Round($base.Weighted, 4))"

if ($Rank) {
    $ranked = foreach ($name in $parameters.Keys) {
        $low = $parameters[$name][1]
        $high = $parameters[$name][2]
        $lowSettings = Get-Settings $Inputs
        $highSettings = Get-Settings $Inputs
        $lowSettings[$name] = $low
        $highSettings[$name] = $high
        $lowValue = (Get-Portfolio $lowSettings $r $leverage).Weighted
        $highValue = (Get-Portfolio $highSettings $r $leverage).Weighted
        [pscustomobject][ordered]@{
            Input=$name; Used=$settings[$name]; Low=$low; High=$high
            LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs([decimal]($highValue - $lowValue))
        }
    }
    $ranked = @($ranked | Sort-Object Span -Descending | ForEach-Object { Round-Values $_ })
    $ranked | Format-Table -AutoSize
    if ($WriteSchedules) { $ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -NoTypeInformation }
}

if ($WriteSchedules) {
    foreach ($item in $base.Cases) {
        $item.Path | ForEach-Object { Round-Values $_ } |
            Export-Csv (Join-Path $PSScriptRoot "02-model-outcome-$($item.ID).csv") -NoTypeInformation
    }
    $base.Cases | ForEach-Object { Round-Values $_ } |
        Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $sensitivity | ForEach-Object { Round-Values $_ } |
        Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
}
