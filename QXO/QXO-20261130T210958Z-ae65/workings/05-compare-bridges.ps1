$ErrorActionPreference = 'Stop'

# Outside conventions used only in diagnostic bridges.
$pageWacc = [decimal]0.0888
$pageYears = 5
$pageTerminalG = @{W1=[decimal]0.035; W2=[decimal]0.03; W3=[decimal]0.025}
$pageExitMultiple = @{W1=[decimal]13.5; W2=[decimal]12; W3=[decimal]10}
$pageNearMultiple = @{W1=[decimal]14.5; W2=[decimal]13; W3=[decimal]10.5}
$pageShares = [decimal]1500.1
$pageWarrantProceeds = [decimal]875
$simplyDiscount = [decimal]0.1009
$simplyG = [decimal]0.0391
$segerWacc = [decimal]0.1695
$segerTax = [decimal]0.21
$segerGrowth = [decimal]0.04
$segerMultiple = ([decimal]2.26 + [decimal]1.73) / 2
$segerShares = [decimal]409.4
$segerFiscal2025Sales = [decimal]6842.2
$aiMultiple = @{W1=[decimal]14; W2=[decimal]12; W3=[decimal]10}
$communityYears = 5
$communityPE = [decimal]11
$communityRate = [decimal]0.106
$communityShares = [decimal]1020
$utahReportedGrossVerdict = [decimal]81
$refuteRevision = 7

$compareWorkingFolder = $PSScriptRoot
$engine = Get-Content -LiteralPath (Join-Path $compareWorkingFolder '04-refute-recompute.ps1') -Raw
$definitions = [regex]::Match($engine, '(?ms)^\$ErrorActionPreference\s*=.*?(?=^\$caseSnapshots\s*=)')
if (!$definitions.Success) { throw 'Refute calculation functions unavailable.' }
. ([scriptblock]::Create($definitions.Value.Replace('$PSScriptRoot', '$compareWorkingFolder')))
if ([decimal]121 / (Compound ([decimal]0.10) 2) -ne 100) { throw 'Known calculation failed.' }

$opening = Get-Opening $refuteRevision
$base = @{}
foreach ($id in $caseOrder[0..2]) { $base[$id] = Reconstruct $id $rate $refuteRevision }
$base.W4 = Recovery $rate $refuteRevision
$baseWeighted = [decimal]0
foreach ($id in $caseOrder) { $baseWeighted += $weights[$id] * $base[$id].Value }
$decemberFraction = [decimal]1 / 12
$grossWarrantUnits = Add-Values $warrantShares
$allConvertedShares = $shares + $aShares + $cPreference / $cPrice + $grossWarrantUnits
$allWarrantProceeds = [decimal]0
for ($j=0; $j -lt $warrantShares.Count; $j++) { $allWarrantProceeds += $warrantShares[$j] * $warrantStrike[$j] }

function Half-Year-Factor([decimal]$Discount) {
    $low = [decimal]1
    $high = 1 + $Discount
    for ($k=0; $k -lt 70; $k++) {
        $mid = ($low + $high) / 2
        if ($mid * $mid -le 1 + $Discount) { $low = $mid } else { $high = $mid }
    }
    ($low + $high) / 2
}

function Blend-December([decimal]$Current, [decimal]$Next, [bool]$Calendar) {
    if ($Calendar) { return $Current * (1 - $decemberFraction) + $Next * $decemberFraction }
    $Current
}

function Get-Enterprise([string]$Id, $Convention) {
    $case = $base[$Id]
    $rows = $case.Rows
    $discount = $Convention.Rate
    $tax = $Convention.Tax
    $years = $Convention.Years
    $g = $case.G
    if ($Convention.Growth) { $g = $Convention.Growth[$Id] }
    $afterTaxOperatingFlows = [decimal[]]::new(10)
    $remainingNol = $openingNOL
    for ($j=0; $j -lt $rows.Count; $j++) {
        $row = $rows[$j]
        $taxBase = [math]::Max([decimal]0, $row.EBITA + $row.SBC * $taxableSBCGap)
        $useNol = [math]::Min($remainingNol, [math]::Min($nolCap, $taxBase * $nolFraction))
        $remainingNol -= $useNol
        $operatingTax = [math]::Max([decimal]0, $taxBase * $tax - $useNol * $federalRate)
        $afterTaxOperatingFlows[$j] = $row.EBIT + $row.DA - $operatingTax - $row.Capex - $row.WCFlow - $row.Other
        if ($Convention.OmitDA) { $afterTaxOperatingFlows[$j] -= $row.DA }
    }
    $halfFactor = [decimal]1
    if ($Convention.MidYear) { $halfFactor = Half-Year-Factor $discount }
    $periodFactor = [decimal]1
    $explicit = [decimal]0
    for ($j=0; $j -lt $years; $j++) {
        $periodFactor *= 1 + $discount
        $next = [math]::Min($j+1, $rows.Count-1)
        $explicit += (Blend-December $afterTaxOperatingFlows[$j] $afterTaxOperatingFlows[$next] $Convention.Calendar) * $halfFactor / $periodFactor
    }
    $last = $years-1
    $next = [math]::Min($last+1, $rows.Count-1)
    $endEbita = Blend-December $rows[$last].EBITA $rows[$next].EBITA $Convention.Calendar
    $endSbc = Blend-December $rows[$last].SBC $rows[$next].SBC $Convention.Calendar
    $endNopat = $endEbita - ($endEbita + $endSbc * $taxableSBCGap) * $tax
    $termFlow = (1+$g) * $endNopat * (1-$g/$case.R)
    if ($Convention.GrowCashDirectly) {
        $termFlow = (1+$g) * (Blend-December $afterTaxOperatingFlows[$last] $afterTaxOperatingFlows[$next] $Convention.Calendar)
    }
    $enterprise = $explicit + $termFlow / ($discount - $g) / $periodFactor
    if ($Convention.BlendExit) {
        $lastEBITDA = $rows[$last].EBITDA + $rows[$last].SBC + $rows[$last].Integration
        $nextEBITDA = $rows[$next].EBITDA + $rows[$next].SBC + $rows[$next].Integration
        $exitEnterprise = $explicit + (Blend-December $lastEBITDA $nextEBITDA $Convention.Calendar) * $pageExitMultiple[$Id] / $periodFactor
        $enterprise = ($enterprise + $exitEnterprise) / 2
    }
    $nearMultiple = $null
    if ($Convention.BlendNear) { $nearMultiple = $pageNearMultiple[$Id] }
    if ($Convention.AiNear) { $nearMultiple = $aiMultiple[$Id] }
    if ($null -ne $nearMultiple) {
        $firstEBITDA = $rows[0].EBITDA + $rows[0].SBC + $rows[0].Integration
        $secondEBITDA = $rows[1].EBITDA + $rows[1].SBC + $rows[1].Integration
        $near = (Blend-December $firstEBITDA $secondEBITDA $Convention.Calendar) * $nearMultiple
        if ($Convention.AiNear) { $enterprise = $near }
        else { $enterprise = ($enterprise + $near) / 2 }
    }

    $debtDeduction = $opening.Debt
    $cashAddition = $opening.Cash - $cashMin
    if ($Convention.September) { $debtDeduction = $filedDebt; $cashAddition = $filedCash - $cashMin }
    if ($Convention.FullCash) { $cashAddition += $cashMin }
    if ($Convention.AiDebt) { $debtDeduction = $filedDebtCarrying }
    if ($Convention.PageCapital) {
        return [math]::Max([decimal]0, ($enterprise - $debtDeduction + $cashAddition - $cPreference + $pageWarrantProceeds) / $pageShares)
    }
    if ($Convention.AiCapital) {
        return [math]::Max([decimal]0, ($enterprise - $debtDeduction + $cashAddition + $allWarrantProceeds) / $allConvertedShares)
    }
    # Keep the refute equity claim convention as each enterprise convention changes.
    $bSecondYearStart = $valuationDate.AddYears(1)
    $bSecondYearFraction = [decimal]($bConversion-$bSecondYearStart).Days / [decimal]($valuationDate.AddYears(2)-$bSecondYearStart).Days
    $bP1 = $bDividend / (1+$rate)
    $bP2 = $bDividend * $bSecondYearFraction / (Compound $rate 2)
    $pool = $enterprise - $debtDeduction + $cashAddition - ($aDividend+$cDividend)/$rate - $bP1 - $bP2
    [math]::Max([decimal]0, (Allocate-Common $pool $rate))
}

function Get-WeightedEnterprise($Convention) {
    $weighted = $weights.W4 * $base.W4.Value
    foreach ($id in $caseOrder[0..2]) { $weighted += $weights[$id] * (Get-Enterprise $id $Convention) }
    $weighted
}

function Get-WeightedEquity([decimal]$Discount, [Nullable[decimal]]$NewGrowth, [bool]$DirectTerminal, [bool]$IssuedOnly, [bool]$WithoutMoat) {
    $weighted = $weights.W4 * $base.W4.Value
    foreach ($id in $caseOrder[0..2]) {
        $originalGrowth = $cases[$id].G
        $originalReturn = $cases[$id].R
        if ($null -ne $NewGrowth) { $cases[$id].G = $NewGrowth }
        if ($originalReturn -eq 0 -or $WithoutMoat) { $cases[$id].R = $rate }
        try {
            $forecast = Reconstruct $id $Discount $refuteRevision
            $equityPool = $forecast.Pool
            if ($DirectTerminal) {
                $equityPool = $forecast.PVYears + ($opening.Cash-$cashMin) +
                    $forecast.Rows[9].Owner * (1+$forecast.G) / ($Discount-$forecast.G) / $forecast.P10DF
            }
            $fixedUnits = $shares
            if ($IssuedOnly) { $shares = $issued }
            try { $perShare = [math]::Max([decimal]0,(Allocate-Common $equityPool $Discount)) }
            finally { $shares = $fixedUnits }
            $weighted += $weights[$id] * $perShare
        } finally {
            $cases[$id].G = $originalGrowth
            $cases[$id].R = $originalReturn
        }
    }
    $weighted
}

function New-EnterpriseConvention {
    @{Rate=$rate; Tax=$taxRate; Years=10; Calendar=$false; MidYear=$false; Growth=$null;
        GrowCashDirectly=$false; BlendExit=$false; BlendNear=$false; September=$false;
        FullCash=$false; PageCapital=$false; AiNear=$false; AiDebt=$false; AiCapital=$false; OmitDA=$false}
}

function Get-CommunityExit([decimal]$Discount, [decimal]$ShareUnits) {
    $value = [decimal]0
    $j = $communityYears-1
    $firstLegacy = ($projectedLegacyAmort[$j-1] + 11*$projectedLegacyAmort[$j])/12
    $nextLegacy = ($projectedLegacyAmort[$j] + 11*$projectedLegacyAmort[$j+1])/12
    foreach ($id in $caseOrder[0..2]) {
        $firstBookNI = $base[$id].Rows[$j].NI+$firstLegacy*$dtlRunoffRate
        $nextBookNI = $base[$id].Rows[$j+1].NI+$nextLegacy*$dtlRunoffRate
        $fiscalIncome = Blend-December $firstBookNI $nextBookNI $true
        $value += $weights[$id] * [math]::Max([decimal]0,$fiscalIncome*$communityPE/$ShareUnits/(Compound $Discount $communityYears))
    }
    $value
}

function New-Step([string]$Method, [string]$Step, [decimal]$Before, [decimal]$After) {
    [pscustomobject]@{ Method=$Method; Step=$Step; Before=$Before.ToString('0.0000'); After=$After.ToString('0.0000');
        Delta=($After-$Before).ToString('+0.0000;-0.0000;0.0000') }
}

$sourceMethod = 'Cole Page'
$convention = New-EnterpriseConvention
$prior = $baseWeighted
$steps = @(
    @('Unlevered operating cash flow and enterprise debt bridge','Basis',$true),
    @('8.88% enterprise WACC','Rate',$pageWacc),
    @('Five explicit periods','Years',$pageYears),
    @('Dec 31 calendar boundary','Calendar',$true),
    @('Mid-year explicit discounting','MidYear',$true),
    @('Bull/base/bear terminal growth','Growth',$pageTerminalG),
    @('Grow last unlevered cash flow in perpetuity','GrowCashDirectly',$true),
    @('Average perpetuity and exit multiple DCFs','BlendExit',$true),
    @('50% weight on FY2027 EBITDA multiple','BlendNear',$true),
    @('September debt and cash cut','September',$true),
    @('Treat all filed cash as excess','FullCash',$true),
    @('Outside preferred and warrant settlement and denominator','PageCapital',$true))
$bridgeRows = foreach ($step in $steps) {
    if ($step[1] -ne 'Basis') { $convention[$step[1]] = $step[2] }
    $next = Get-WeightedEnterprise $convention
    New-Step $sourceMethod $step[0] $prior $next
    $prior = $next
}

$sourceMethod = 'Simply Wall St'
$prior = $baseWeighted
$next = Get-WeightedEquity $simplyDiscount $null $false $false $false
$bridgeRows += New-Step $sourceMethod '10.09% cost of equity' $prior $next
$prior = $next
$next = Get-WeightedEquity $simplyDiscount $simplyG $false $false $false
$bridgeRows += New-Step $sourceMethod '3.91% inferred terminal growth' $prior $next
$prior = $next
$next = Get-WeightedEquity $simplyDiscount $simplyG $true $false $false
$bridgeRows += New-Step $sourceMethod 'Grow period 10 owner cash directly' $prior $next
$prior = $next
$next = Get-WeightedEquity $simplyDiscount $simplyG $true $true $false
$bridgeRows += New-Step $sourceMethod 'Use disclosed issued shares as denominator proxy' $prior $next

$next = Get-WeightedEquity $rate $null $false $false $true
$bridgeRows += New-Step 'Morningstar Quant' 'Moat rating mapped to R equals r' $baseWeighted $next

$sourceMethod = 'Seger DCF'
$convention = New-EnterpriseConvention
$prior = $baseWeighted
foreach ($step in @(@('Unlevered operating cash flow','Basis',$true), @('16.95% WACC','Rate',$segerWacc),
        @('Five explicit periods on current scope','Years',5), @('21% operating tax','Tax',$segerTax), @('Omit D&A add-back from explicit cash flow','OmitDA',$true),
        @('4% long-term growth','Growth',@{W1=$segerGrowth; W2=$segerGrowth; W3=$segerGrowth}))) {
    if ($step[1] -ne 'Basis') { $convention[$step[1]] = $step[2] }
    $next = Get-WeightedEnterprise $convention
    $bridgeRows += New-Step $sourceMethod $step[0] $prior $next
    $prior = $next
}
$sourceMethod = 'Seger P/S'
$covered = [decimal]1 - $weights.W4
$psRunRevenue = [decimal]0
foreach ($id in $caseOrder[0..2]) { $psRunRevenue += $weights[$id] * $base[$id].Rows[0].Sales }
$next = $psRunRevenue * $segerMultiple / $shares
$bridgeRows += New-Step $sourceMethod 'Mean peer equity-to-sales ratio on P1 sales' $baseWeighted $next
$prior = $next
$next = $covered * $segerFiscal2025Sales * $segerMultiple / $shares
$bridgeRows += New-Step $sourceMethod 'Use historical FY2025 reported sales' $prior $next
$prior = $next
$next = $covered * $segerFiscal2025Sales * $segerMultiple / $segerShares
$bridgeRows += New-Step $sourceMethod 'Use pitch share count' $prior $next

$next = Get-CommunityExit $rate $shares
$bridgeRows += New-Step 'OOO97 displayed' 'Discount only 11x FY2031 book common net income' $baseWeighted $next
$prior = $next
$next = Get-CommunityExit $communityRate $shares
$bridgeRows += New-Step 'OOO97 displayed' '10.60% discount rate in displayed arithmetic' $prior $next
$prior = $next
$next = Get-CommunityExit $communityRate $communityShares
$bridgeRows += New-Step 'OOO97 displayed' '1,020 million future shares shown' $prior $next

$sourceMethod = 'Utilarium AI'
$convention = New-EnterpriseConvention
$prior = $baseWeighted
foreach ($step in @(@('Unlevered operating cash flow','Basis',$true), @('Dec 31 calendar boundary for FY2027','Calendar',$true),
        @('Use the FY2027 EBITDA multiple alone','AiNear',$true), @('September debt and cash cut','September',$true),
        @('Treat all filed cash as excess','FullCash',$true), @('Carrying debt excluding finance leases','AiDebt',$true),
        @('As-convert all instruments and add all cash exercise proceeds','AiCapital',$true))) {
    if ($step[1] -ne 'Basis') { $convention[$step[1]] = $step[2] }
    $next = Get-WeightedEnterprise $convention
    $bridgeRows += New-Step $sourceMethod $step[0] $prior $next
    $prior = $next
}

$grossVerdictStress = [decimal]0
foreach ($id in $caseOrder[0..2]) {
    $grossVerdictStress += $weights[$id] * [math]::Max([decimal]0,(Allocate-Common ($base[$id].Pool-$utahReportedGrossVerdict) $rate))
}
[pscustomobject]@{ RefutedValue=$baseWeighted; Shares=$shares; AllConvertedShares=$allConvertedShares;
    AllWarrantCashProceeds=$allWarrantProceeds; SimplyTerminalG=$simplyG; PageSeptemberNetDebt=$filedDebt-$filedCash;
    FY2025PitchPSTarget=$segerFiscal2025Sales*$segerMultiple/$segerShares;
    GrossVerdictStress=$grossVerdictStress; GrossVerdictStressDifference=$grossVerdictStress-$baseWeighted } | Format-List
$bridgeRows | Format-Table -AutoSize | Out-String -Width 160
foreach ($id in $caseOrder[0..2]) {
    $rows = $base[$id].Rows
    $priorYearEBITDA = $rows[0].EBITDA+$rows[0].SBC+$rows[0].Integration
    $nextYearEBITDA = $rows[1].EBITDA+$rows[1].SBC+$rows[1].Integration
    [pscustomobject]@{ ID=$id; CalendarFY2027ApproxSales=(Blend-December $rows[0].Sales $rows[1].Sales $true);
        CalendarFY2027ApproxAdjustedEBITDA=(Blend-December $priorYearEBITDA $nextYearEBITDA $true);
        CalendarFY2027ApproxFCFE=(Blend-December $rows[0].Owner $rows[1].Owner $true) }
}
