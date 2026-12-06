
# Independent refutation of the Veeva DCF. USD millions, USD/share and decimal rates.
# Only the stated scenario inputs are copied below. The forecast is rebuilt from
# source financial statements without executing or importing the Model script.
# Core growth paths (total rates, percent). P1 figures are FY28 versus reconstructed FY27.
# Net commercial growth can reflect retained seat/volume, price, product attach and churn.
# Changes in services reflect project activity, consulting, support and automation substitution.
$growthA = @{
    CS = @(11, 10, 9, 8, 7, 6, 5.25, 4.75, 4.25, 3.75)
    DS = @(17, 16, 14, 12.5, 11, 9, 7.5, 6, 5, 4.25)
    CV = @(8, 6, 3, 1, 0, 2, 3, 3.5, 3.5, 3.5)
    DV = @(13, 11, 9, 8, 7, 6, 5, 4.5, 4, 3.5)
}
$growthB = @{
    CS = @(11, 10, 9, 8, 7, 6, 5.25, 4.75, 4.25, 3.75)
    DS = @(17, 16, 14, 12.5, 11, 9, 7.5, 6, 5, 4.25)
    CV = @(7, 4, 1, -1, -1, 1, 2.5, 3, 3.25, 3.5)
    DV = @(12, 9, 7, 5, 4, 4, 4, 4, 3.75, 3.5)
}
$growthC = @{
    CS = @(8, 4, 0, -4, -2, 2, 3, 3.5, 3.5, 3.5)
    DS = $growthA.DS
    CV = @(7, 3, -2, -5, -3, 1, 2, 3, 3, 3)
    DV = $growthA.DV
}
$growthD = @{
    CS = @(8, 4, 1, -4, -5, -3, 0, 1, 2, 2)
    DS = @(15, 11, 6, 0, -5, -4, -1, 1, 2, 2.5)
    CV = @(7, 2, -1, -5, -6, -3, -1, 1, 1.5, 2)
    DV = @(11, 7, 2, -3, -6, -4, -1, 1, 2, 2)
}

# P1, P3, P5, P7 and P10 cost and balance-sheet anchors. Linear interpolation.
# SG/VG/NG are gross margins on core subscriptions, core services and new line.
# RD/SM/GA are total-revenue ratios after SBC. SBC is embedded across the lines.
# CA and CL scale core working capital including new business, excluding minimum cash.
# CL is allocated between trade accruals and deferred revenue.
# CX/DA/OR are capex, D&A and other cash reinvestment as shares of total revenue.
$years = @(1, 3, 5, 7, 10)
$cases = [ordered]@{
    A = @{Name='Suite Expansion'; P=[decimal]0.45; G=[decimal]0.0325; Moat=$true; Growth=$growthA
        SG=@(86.3,87.3,88,87.6,87); VG=@(18.5,20,22,21,20); NG=@(0,0,0,0,0)
        RD=@(23.7,22.2,20.8,20.8,21); SM=@(13.1,12.3,11.4,11.7,12); GA=@(8,7.3,6.6,6.8,7)
        CA=@(24.5,24,23.5,23.5,23.5); CL=@(36,36,36,35.5,35)
        CX=@(0.85,0.9,0.95,1,1.05); DA=@(1.2,1.15,1.1,1.08,1.05); OR=@(0.7,0.65,0.6,0.6,0.6)
    }
    B = @{Name='Labor Automation'; P=[decimal]0.15; G=[decimal]0.0325; Moat=$true; Growth=$growthB
        SG=@(86.2,87,87.8,87.6,87); VG=@(18.3,19,20.5,20.5,20); NG=@(50,60,69,73,73)
        RD=@(24.4,24.2,22.9,22.4,22); SM=@(13.3,13.2,12.4,12.3,12.3); GA=@(8.1,7.5,6.9,6.8,7)
        CA=@(24.5,24.8,24.8,24,24); CL=@(35.8,35.5,35.5,35.5,35)
        CX=@(1,1.15,1.25,1.25,1.2); DA=@(1.22,1.25,1.3,1.3,1.2); OR=@(1.2,1.4,1.2,1,0.9)
        Units=@(20,65,150,290,450,600,740,850,930,990); UnitFee=[decimal]0.8
    }
    C = @{Name='Commercial Fragmentation'; P=[decimal]0.25; G=[decimal]0.03; Moat=$true; Growth=$growthC
        SG=@(85.8,85.7,85.2,85.8,86); VG=@(17.8,18,17,18.5,19.5); NG=@(0,0,0,0,0)
        RD=@(23.9,23.1,22.2,21.6,21.4); SM=@(13.6,13.9,14,13.2,12.8); GA=@(8,7.6,7.5,7.1,7)
        CA=@(24.7,25.2,25.5,25,24.8); CL=@(35.5,34.5,33.5,33.3,33)
        CX=@(0.9,1,1.05,1.05,1.05); DA=@(1.2,1.15,1.13,1.08,1.05); OR=@(0.7,0.7,0.65,0.6,0.5)
    }
    D = @{Name='Workflow Displacement'; P=[decimal]0.09; G=[decimal]0.02; Moat=$false; Growth=$growthD
        SG=@(85.8,83.8,80,78.5,78); VG=@(17.5,16,13,13,14.5); NG=@(0,0,0,0,0)
        RD=@(24.2,25,25,24.2,23); SM=@(13.6,14.5,15.2,14.2,13.5); GA=@(8.1,8,8.5,8,7.8)
        CA=@(24.8,25.5,26.5,27,27); CL=@(35.5,33,30,28.5,28)
        CX=@(0.95,1.15,1.2,1.05,0.9); DA=@(1.22,1.25,1.25,1.1,0.9); OR=@(0.45,0.4,0.35,0.35,0.35)
    }
    E = @{Name='Horizontal CRM'; P=[decimal]0.05; G=[decimal]0.0325; Moat=$true; Growth=$growthA
        SG=@(86.3,87.2,87.9,87.5,87); VG=@(18.3,19.5,21.5,21,20); NG=@(35,50,62,68,73)
        RD=@(24.2,24.4,23.2,22.2,21.8); SM=@(13.4,14.1,14.3,13.9,13.4); GA=@(8.1,7.7,7.1,7,7.1)
        CA=@(24.6,25,25.5,25.5,25.3); CL=@(35.8,35.6,35.5,35,34.5)
        CX=@(0.95,1.1,1.2,1.2,1.15); DA=@(1.2,1.22,1.25,1.2,1.15); OR=@(0.9,1,1.05,0.95,0.85)
        Units=@(0,12,45,110,215,360,520,685,830,950); UnitFee=[decimal]0.75
    }
}


$ErrorActionPreference = 'Stop'
# Source history: FY26 Form 10-K, FY27 Q2 and FY26 Q3 Forms 10-Q, USDm.
# Fiscal year, current half, comparable half for each series.
$history = [ordered]@{
    Revenue = @(3195.311,1810.911,1548.124)
    Subscriptions = @(2684.194,1496.939,1293.951)
    Services = @(511.117,313.972,254.173)
    EBIT = @(916.369,548.130,429.640)
    OtherIncome = @(278.139,148.930,134.545)
    Tax = @(285.602,162.695,135.686)
    NetIncome = @(908.906,534.365,428.499)
    DA = @(37.972,22.458,19.948)
    Capex = @(29.131,9.773,12.213)
    SBC = @(472.703,256.062,234.176)
    RD = @(767.386,431.241,376.710)
    CFO = @(1415.225,1365.825,1115.591)
    CashTax = @(229.965,151.543,126.683)
    Acquisitions = @(0,81.833,0)
    CommissionsPaid = @(20.001,7.679,7.721)
    CommissionsAmortized = @(16.423,9.805,8.205)
    Litigation = @(30.627,0,30.627)
}
$wcContributions = @(
    ,@( -244.704,-9.848,-33.825,6.080,2.982,213.056 )
    ,@( 768.314,-18.361,-21.394,-0.652,-1.578,-200.001 )
    ,@( 593.032,-9.587,-21.232,3.361,23.763,-180.888 )
)
$annualProduct = [decimal[]]@(1257.568,1426.626,189.307,321.810)
$halfProduct = [decimal[]]@(685.255,811.684,117.315,196.657)
$priorHalfProduct = [decimal[]]@(612.934,681.017,94.270,159.903)
$q2Product = [decimal[]]@(347.389,419.375,59.742,101.457)
$midGuide = ([decimal]3682 + [decimal]3687) / 2
$q3Total = [decimal]935
$q3Sub = [decimal]782
$q4Sub = [decimal]795
$operatingCreditUse = [decimal[]]@(12,10,8,6,4,0,0,0,0,0)
$normalizedTaxPct = [decimal[]]@(24,24,24.25,24.5,24.5,24.5,24.5,24.5,24.5,24.5)
$excessForeignHoldback = [decimal]102
$minMonths = [decimal]1
$securedBorrowings = [decimal]0
$shares = [decimal]161.908850 + [decimal]2.713
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$baseRate = $treasury + $erp
$moatReturn = [decimal]0.18
# August 26, 2026 Prepared Remarks, pp. 5-6, and Q2 Form 10-Q, Item 2.
$guidedAnnualCommercialSubscription = [decimal]1405
$guidedAnnualDevelopmentSubscription = [decimal]1675
$guidedAnnualNonGaapCfo = [decimal]1600
$reportedH1NonGaapCfo = [decimal]1366.649
# FY26 quarterly and annual non-GAAP cash flow, from the respective Item 7/2 reconciliations.
$priorQ3NonGaapCfo = [decimal]185.095
$priorQ4NonGaapCfo = [decimal]1389.952 - [decimal]1285.076

function Add-Decimal([object[]] $Numbers) {
    $sum = [decimal]0
    foreach ($number in $Numbers) { $sum += [decimal]$number }
    return $sum
}

function Expand-Anchors([object[]] $Knots) {
    $all = [decimal[]]::new(10)
    for ($section = 0; $section -lt 4; $section++) {
        $from = $years[$section] - 1
        $end = $years[$section + 1] - 1
        $beginning = [decimal]$Knots[$section]
        $delta = ([decimal]$Knots[$section + 1] - $beginning) / [decimal]($end - $from)
        for ($point = $from; $point -le $end; $point++) {
            $all[$point] = ($beginning + $delta * ($point - $from)) / 100
        }
    }
    return ,$all
}

function Allocate-Quarter([decimal] $Total, [decimal] $Subscription) {
    $subShare = $q2Product[0] / ($q2Product[0] + $q2Product[1])
    $serviceShare = $q2Product[2] / ($q2Product[2] + $q2Product[3])
    $cs = $subShare * $Subscription
    $cv = $serviceShare * ($Total - $Subscription)
    return [decimal[]]@($cs,($Subscription - $cs),$cv,($Total - $Subscription - $cv))
}

function Get-PVFactor([decimal] $Rate, [int] $Period) {
    $divisor = [decimal]1
    for ($n = 0; $n -lt $Period; $n++) { $divisor += $divisor * $Rate }
    return [decimal]1 / $divisor
}

function Print-Row([object[]] $Fields) {
    Write-Output (($Fields | ForEach-Object {
        if ($_ -is [decimal]) { '{0:0.000000}' -f $_ } else { $_ }
    }) -join '|')
}

if ((Get-PVFactor ([decimal]0.10) 2) -ne ([decimal]100 / [decimal]121)) {
    throw 'Decimal known-input discount test failed.'
}
$trailing = @{}
foreach ($key in $history.Keys) {
    $parts = $history[$key]
    $trailing[$key] = [decimal]$parts[0] + ([decimal]$parts[1] - [decimal]$parts[2])
    Print-Row @('TTM',$key,$trailing[$key])
}
$ttmWc = -(Add-Decimal $wcContributions[0]) - (Add-Decimal $wcContributions[1]) + (Add-Decimal $wcContributions[2])
Print-Row @('TTM','WorkingCapitalInvestment',$ttmWc)
$ttmProduct = @(for ($i = 0; $i -lt 4; $i++) { $annualProduct[$i] + $halfProduct[$i] - $priorHalfProduct[$i] })
Print-Row (@('TTM','Product') + $ttmProduct)
if ((Add-Decimal $ttmProduct) -ne $trailing.Revenue -or
    ($trailing.EBIT + $trailing.OtherIncome - $trailing.Tax) -ne $trailing.NetIncome) {
    throw 'Source baseline failed reconciliation.'
}
$minCash = ($trailing.Revenue - $trailing.EBIT - $trailing.SBC - $trailing.DA) * $minMonths / 12
$julLiquidity = [decimal]1812.012 + [decimal]5430.935
$julBookIC = [decimal]7431.449 + $securedBorrowings - $julLiquidity + $minCash
$debtShare = $securedBorrowings / $julBookIC
$wcCashRatio = $minCash / $midGuide
$q4Total = $midGuide - (Add-Decimal $halfProduct) - $q3Total
$stubRevenuePrior = [decimal]811.236
$lastQ4Revenue = [decimal]3195.311 - [decimal]2359.360
$q3Index = $q3Total / $stubRevenuePrior
$novIndex = $q4Total / ($lastQ4Revenue * 3)
$bridgeCfo = $q3Index * [decimal]192.787 + $novIndex * ([decimal]1415.225 - [decimal]1308.378)
$bridgeCapex = $q3Index * ([decimal]22.102 - [decimal]12.213) + $novIndex * ([decimal]29.131 - [decimal]22.102)
$bridgeOtherCash = -(Add-Decimal @(472.673,66.304,-17.143)) * 4 / 6
$excess = $julLiquidity - $minCash - $excessForeignHoldback + $bridgeCfo - $bridgeCapex + $bridgeOtherCash
$guidedH2 = $guidedAnnualNonGaapCfo - $reportedH1NonGaapCfo
$weightedPriorQ3 = $q3Index * $priorQ3NonGaapCfo
$weightedPriorQ4 = 3 * $novIndex * $priorQ4NonGaapCfo
$throughNovemberShare = ($weightedPriorQ3 + $weightedPriorQ4 / 3) / ($weightedPriorQ3 + $weightedPriorQ4)
$guidedBridgeCfo = $guidedH2 * $throughNovemberShare
$cashAdjustment = $guidedBridgeCfo - $bridgeCfo
$guidedQ4Sub = $guidedAnnualCommercialSubscription + $guidedAnnualDevelopmentSubscription -
    ($halfProduct[0] + $halfProduct[1] + $q3Sub)
$alternatives = @(
    @{Id='Published'; Q4Sub=$q4Sub; AnnualCommercialSub=$null; Credits=$operatingCreditUse; CashAdjustment=[decimal]0}
    @{Id='R1'; Q4Sub=$guidedQ4Sub; AnnualCommercialSub=$guidedAnnualCommercialSubscription
        Credits=$operatingCreditUse; CashAdjustment=[decimal]0}
    @{Id='R1+R2'; Q4Sub=$guidedQ4Sub; AnnualCommercialSub=$guidedAnnualCommercialSubscription
        Credits=$operatingCreditUse; CashAdjustment=$cashAdjustment}
)
$oldOct = @(
    (Add-Decimal @(314.227,57.549,102.777))
    (Add-Decimal @(32.671,41.485,31.707))
    [decimal]822.466
)
$oldJan = @(
    (Add-Decimal @(1259.737,50.609,126.470))
    (Add-Decimal @(37.644,45.857,45.885))
    [decimal]1488.819
)
$opening = @(for ($i = 0; $i -lt 3; $i++) { (2*$oldOct[$i] + $oldJan[$i]) * $midGuide / (3*[decimal]3195.311) })
$openingWorking = $minCash + $opening[0] - $opening[1] - $opening[2]
$fixedAssets = (Add-Decimal @(79.483,492.991,55.647,60.470,27.835,-2.309)) + $bridgeCapex - $trailing.DA / 3
$fixedClaims = Add-Decimal @(151.695,3.018,2.056,33.708)
$leaseAsset = [decimal]129.320
$startingTaxAsset = [decimal]268.250
$openingEquity = $openingWorking + $leaseAsset + $startingTaxAsset + $fixedAssets - $fixedClaims - $securedBorrowings
Print-Row @('Bridge','Rate','MinimumCash','JulIC','OperatingCash','Capex','EquityFlows','Excess','OpeningBSAssets','OpeningBSClaims','OpeningEquity')
Print-Row @('Bridge',$baseRate,$minCash,$julBookIC,$bridgeCfo,$bridgeCapex,$bridgeOtherCash,$excess,
    ($minCash + $opening[0] + $leaseAsset + $startingTaxAsset + $fixedAssets),($fixedClaims + $opening[1] + $opening[2]),$openingEquity)
Print-Row @('R1 Q4 subscription/services',$guidedQ4Sub,($q4Total-$guidedQ4Sub))
Print-Row @('R2 CFO guidance bridge',$guidedH2,$weightedPriorQ3,$weightedPriorQ4,$throughNovemberShare,
    $guidedBridgeCfo,$cashAdjustment,($excess+$cashAdjustment))
$yearEndLiquidity = [decimal[]]@(5150.227,6560.814)
$yearEndE = [decimal[]]@(5832.373,7214.752)
$yearEndCashOpCost = @(
    (Add-Decimal @(2746.619,-691.435,-437.350,-39.383))
    (Add-Decimal @(3195.311,-916.369,-472.703,-37.972))
)
$janIC = @(for ($i = 0; $i -lt 2; $i++) { $yearEndE[$i] - $yearEndLiquidity[$i] + $yearEndCashOpCost[$i] / 12 })
$trueTaxRate = [decimal]285.602 / ([decimal]916.369 + [decimal]278.139)
$roic = ([decimal]916.369 + [decimal]30.627) * (1 - $trueTaxRate) * 2 / ($janIC[0]+$janIC[1])
Print-Row @('ROIC',$janIC[0],$janIC[1],$trueTaxRate,$roic)

function Audit-Outcome([hashtable] $Scenario, [hashtable] $Inputs, [decimal] $Rate, [decimal] $AnnualDebtShare,
                       [object[]] $Reference) {
    $rates = @{}
    foreach ($entry in @('SG','VG','NG','RD','SM','GA','CA','CL','CX','DA','OR')) {
        $rates[$entry] = Expand-Anchors $Scenario[$entry]
    }
    $coreKeys = @('CS','DS','CV','DV')
    $q3 = Allocate-Quarter $q3Total $q3Sub
    $q4 = Allocate-Quarter $q4Total $Inputs.Q4Sub
    if ($null -ne $Inputs.AnnualCommercialSub) {
        $q4[0] = $Inputs.AnnualCommercialSub - $halfProduct[0] - $q3[0]
        $q4[1] = $Inputs.Q4Sub - $q4[0]
    }
    $fy27 = @(for ($j = 0; $j -lt 4; $j++) { $halfProduct[$j] + $q3[$j] + $q4[$j] })
    if ([math]::Abs([decimal]((Add-Decimal $fy27) - $midGuide)) -gt [decimal]0.000001) { throw 'Fiscal bridge.' }
    $product = [decimal[]]($fy27.Clone())
    $long = $fixedAssets
    $taxAsset = $startingTaxAsset
    $common = $openingEquity
    $previousWC = $openingWorking
    $previousRevenue = $midGuide
    $previousEBIT = [decimal]0
    $borrowed = $securedBorrowings
    $rows = [System.Collections.Generic.List[object]]::new()
    $maximumBalanceError = [decimal]0
    $pv = [decimal]0
    $caseTerminalReturn = if ($Scenario.Moat) { $moatReturn } else { $Rate }
    $bookNetReturn = if ($Scenario.Moat) { $moatReturn } else { $baseRate }

    for ($i = 0; $i -lt 10; $i++) {
        for ($j = 0; $j -lt 4; $j++) {
            $product[$j] += $product[$j] * [decimal]$Scenario.Growth[$coreKeys[$j]][$i] / 100
            if ($i -eq 0) { $product[$j] = (4*$q4[$j] + 5*$product[$j])/6 }
        }
        $sub = $product[0] + $product[1]
        $services = $product[2] + $product[3]
        $newSales = if ($Scenario.ContainsKey('Units')) { [decimal]$Scenario.Units[$i] * $Scenario.UnitFee } else { [decimal]0 }
        $revenue = $sub + $services + $newSales
        $gross = $sub*$rates.SG[$i] + $services*$rates.VG[$i] + $newSales*$rates.NG[$i]
        $opCost = $revenue*($rates.RD[$i] + $rates.SM[$i] + $rates.GA[$i])
        $ebit = $gross - $opCost
        $ratioIndex = $i
        if ($null -ne $Reference -and $i -ge 5) {
            $ratioIndex = 4
            $ebit = $revenue * $Reference[4].Margin
        }
        $m = $ebit / $revenue
        $taxRate = $normalizedTaxPct[$i] / 100
        $bookTax = $ebit * $taxRate
        $creditUsed = [decimal]$Inputs.Credits[$i]
        $taxAsset -= $creditUsed
        $bookNI = $ebit - $bookTax
        $cashNI = $bookNI + $creditUsed
        $wcAssets = $revenue*($wcCashRatio + $rates.CA[$ratioIndex])
        $wcLiabilities = $revenue*$rates.CL[$ratioIndex]
        $closingWC = $wcAssets - $wcLiabilities
        $wcUse = $closingWC - $previousWC
        $capex = $revenue*$rates.CX[$ratioIndex]
        $da = $revenue*$rates.DA[$ratioIndex]
        $regularOther = $revenue*$rates.OR[$i]
        $longGrowth = [decimal]0
        if ($null -ne $Reference -and $i -ge 5) {
            $longGrowth = $Reference[$i].Incremental
        } elseif ($i -ge 5) {
            $terminalRetentionOnThisYear = $bookNI * $Scenario.G / $bookNetReturn
            $terminalWCUse = ($wcCashRatio + $rates.CA[$i] - $rates.CL[$i]) * $revenue * $Scenario.G / (1 + $Scenario.G)
            if ($i -eq 9) { $terminalWCUse = $wcUse }
            $gap = $terminalRetentionOnThisYear - $regularOther - ($capex - $da) - $terminalWCUse
            if ($gap -gt 0) { $longGrowth = $gap * ($i - 4) / 5 }
        }
        $other = $regularOther + $longGrowth
        $totalInvestment = $capex + $other + $wcUse - $da
        $debtAdvance = $totalInvestment * $AnnualDebtShare
        $long += $capex + $other - $da
        $assets = $wcAssets + $long + $leaseAsset + $taxAsset
        $liabilities = $wcLiabilities + $fixedClaims
        $owners = $cashNI + $debtAdvance - $totalInvestment
        $common += $bookNI - $owners
        $borrowed += $debtAdvance
        $balanceError = [math]::Abs([decimal]($assets - $liabilities - $borrowed - $common))
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }
        if ($balanceError -gt [decimal]0.000001) { throw 'Independently rolled balance sheet failed.' }
        $periodPv = $owners * (Get-PVFactor $Rate ($i+1))
        $pv += $periodPv
        $rows.Add([pscustomobject]@{
            P=$i+1; Sales=$revenue; OperatingMargin=$m; Margin=$m; EBIT=$ebit; NetIncome=$cashNI
            DevelopmentQualityRevenue=$product[1]+$product[3]
            WC=$wcUse; Other=$other; Incremental=$longGrowth; NetInvestment=$totalInvestment; Owner=$owners; PV=$periodPv
            Asset=$assets; Liabilities=$liabilities; Equity=$common; Debt=$borrowed
            Growth=($revenue / $previousRevenue - 1)
            IncrementalEBIT=$(if ($i -gt 0) { ($ebit - $previousEBIT) / ($revenue - $previousRevenue) })
        })
        $previousWC = $closingWC
        $previousRevenue = $revenue
        $previousEBIT = $ebit
    }
    $last = $rows[9]
    $terminalNopat = (1 + $Scenario.G)*$last.EBIT*(1 - $normalizedTaxPct[-1]/100)
    $requiredTerminalCapital = $Scenario.G * $terminalNopat / $caseTerminalReturn
    $terminalCash = $terminalNopat - (1 - $AnnualDebtShare)*$requiredTerminalCapital
    $terminalValue = $terminalCash / ($Rate - $Scenario.G)
    $terminalPv = $terminalValue * (Get-PVFactor $Rate 10)
    $raw = ($pv+$terminalPv+$excess+$Inputs.CashAdjustment) / $shares
    return [pscustomobject]@{
        Raw=$raw; Price=[math]::Max([decimal]0,[decimal]$raw); PVExplicit=$pv; PVTerminal=$terminalPv
        TerminalValue=$terminalValue; Nopat=$terminalNopat; Invest=$requiredTerminalCapital; TerminalCF=$terminalCash
        BalanceError=$maximumBalanceError; Rows=$rows
    }
}

Print-Row @('Q2 actual EBIT margin',([decimal]275.018/[decimal]927.963))
Print-Row @('FY27 implied EBIT margin',(([decimal]1640-[decimal]256.062-2*[decimal]136.803-[decimal]7.067-2*[decimal]4.062)/$midGuide))
$creditValue = [decimal]0
for ($i = 0; $i -lt $operatingCreditUse.Count; $i++) {
    $creditValue += $operatingCreditUse[$i] * (Get-PVFactor $baseRate ($i+1))
}
Print-Row @('Cash sensitivity per share','Tax credits',($creditValue/$shares),'Foreign holdback',
    ($excessForeignHoldback/$shares),'Pre-date equity cash flows',(-$bridgeOtherCash/$shares))
Write-Output 'Version|ID|p|PV P1-10|P11 NOPAT|P11 Investment|P11 CF|TV|PV TV|Price|Down100|Up100|NoBorrow|Freeze|BalanceError'
Write-Output 'Each base detail: version,id,period,revenue,margin,EBIT,net income,WC,other investment,net investment,owner CF,PV,assets,liabilities,equity,incremental EBIT margin'
$priorWeightValue = $null
$priorValues = @{}
foreach ($alternative in $alternatives) {
    $weighted = [decimal]0
    $weight = [decimal]0.01
    foreach ($id in $cases.Keys) {
        $item = $cases[$id]
        $base = Audit-Outcome $item $alternative $baseRate $debtShare $null
        $down = Audit-Outcome $item $alternative ($baseRate - [decimal]0.01) $debtShare $null
        $up = Audit-Outcome $item $alternative ($baseRate + [decimal]0.01) $debtShare $null
        $without = Audit-Outcome $item $alternative $baseRate ([decimal]0) $null
        $freeze = Audit-Outcome $item $alternative $baseRate $debtShare $base.Rows.ToArray()
        Print-Row @($alternative.Id,$id,$item.P,$base.PVExplicit,$base.Nopat,$base.Invest,$base.TerminalCF,
            $base.TerminalValue,$base.PVTerminal,$base.Price,$down.Price,$up.Price,$without.Price,$freeze.Price,$base.BalanceError)
        foreach ($row in $base.Rows) {
            Print-Row @('Period',$alternative.Id,$id,$row.P,$row.Sales,$row.Margin,$row.EBIT,$row.NetIncome,
                $row.WC,$row.Other,$row.NetInvestment,$row.Owner,$row.PV,$row.Asset,$row.Liabilities,$row.Equity,$row.IncrementalEBIT)
        }
        if ($alternative.Id -eq 'R1+R2') {
            $last = $base.Rows[9]
            $protectedShare = $last.DevelopmentQualityRevenue / $last.Sales
            $protectedReturn = if ($item.Moat) { ($moatReturn - $baseRate * (1 - $protectedShare)) / $protectedShare }
            Print-Row @('Diagnostics',$id,$protectedShare,$protectedReturn,$last.Growth,
                ($last.NetInvestment / $last.Sales),($last.Other / $last.Sales))
            Print-Row (@('Incremental Margin',$id) + @($base.Rows | Select-Object -Skip 1 -ExpandProperty IncrementalEBIT))
        }
        if ($priorValues.ContainsKey($id)) {
            Print-Row @('Change',$alternative.Id,$id,$priorValues[$id],$base.Price,($base.Price-$priorValues[$id]))
        }
        $priorValues[$id] = $base.Price
        $weighted += $base.Price * $item.P
        $weight += $item.P
    }
    if ($weight -ne [decimal]1) { throw 'Probability check failed.' }
    Print-Row @($alternative.Id,'F',[decimal]0.01,[decimal]0)
    Print-Row @($alternative.Id,'Weighted',$weighted,'ProbabilityTotal',$weight)
    if ($null -ne $priorWeightValue) { Print-Row @('Weighted change',$alternative.Id,($weighted-$priorWeightValue)) }
    $priorWeightValue = $weighted
}
