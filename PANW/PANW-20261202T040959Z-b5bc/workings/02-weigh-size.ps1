$ErrorActionPreference = 'Stop'

# Financial inputs and judgments are in nominal USD billions.
$valuationDate = [datetime]'2026-12-01'
$trailingRevenue = [decimal]'12.451'  # 01-research-baseline.ps1
$reportedMarket2026 = [decimal]'244'  # Gartner February 2026 forecast analysis
$marketAnnualGrowth = [decimal]'0.085'  # Weigh judgment for a common market perimeter
$marketYears = 10
$priorArrFy23 = [decimal]'2.95'
$priorArrTargetGrowth = [decimal]'0.30'

# Revenue anchors are conditional middle cases. Security revenue excludes
# standalone observability, other non-security sales and compute services.
$paths = @(
    [pscustomobject]@{ Id = 'A'; Probability = [decimal]'0.40'; Revenue5 = [decimal]25; Revenue10 = [decimal]39; Security10 = [decimal]36; Compute5 = [decimal]0; Compute10 = [decimal]0 }
    [pscustomobject]@{ Id = 'B'; Probability = [decimal]'0.35'; Revenue5 = [decimal]20; Revenue10 = [decimal]27; Security10 = [decimal]25; Compute5 = [decimal]0; Compute10 = [decimal]0 }
    [pscustomobject]@{ Id = 'C'; Probability = [decimal]'0.15'; Revenue5 = [decimal]15; Revenue10 = [decimal]17; Security10 = [decimal]16; Compute5 = [decimal]0; Compute10 = [decimal]0 }
    [pscustomobject]@{ Id = 'D'; Probability = [decimal]'0.09'; Revenue5 = [decimal]27; Revenue10 = [decimal]50; Security10 = [decimal]32; Compute5 = [decimal]4; Compute10 = [decimal]15 }
    [pscustomobject]@{ Id = 'E'; Probability = [decimal]'0.01'; Revenue5 = $null; Revenue10 = $null; Security10 = $null; Compute5 = $null; Compute10 = $null }
)

# Filed historical revenue comparables. AWS is a segment of Amazon.
$comparables = @(
    [pscustomobject]@{ Name = 'Fortinet CY2020 to CY2025'; Start = [decimal]'2.5944'; End = [decimal]'6.7996'; Years = 5 }
    [pscustomobject]@{ Name = 'Salesforce FY2017 to FY2022'; Start = [decimal]'8.392'; End = [decimal]'26.492'; Years = 5 }
    [pscustomobject]@{ Name = 'Salesforce FY2021 to FY2026'; Start = [decimal]'21.252'; End = [decimal]'41.525'; Years = 5 }
    [pscustomobject]@{ Name = 'Juniper CY2019 to CY2024'; Start = [decimal]'4.4454'; End = [decimal]'5.0736'; Years = 5 }
    [pscustomobject]@{ Name = 'AWS CY2016 to CY2021'; Start = [decimal]'12.219'; End = [decimal]'62.202'; Years = 5 }
    [pscustomobject]@{ Name = 'AWS CY2016 to CY2025'; Start = [decimal]'12.219'; End = [decimal]'128.725'; Years = 9 }
)

function Get-Compound([decimal]$Start, [decimal]$Rate, [int]$Years) {
    $amount = $Start
    $multiplier = [decimal]1 + $Rate
    for ($year = 0; $year -lt $Years; $year++) {
        $amount *= $multiplier
    }
    return $amount
}

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $lower = [decimal]'-0.999'
    $upper = [decimal]1
    while ((Get-Compound $Start $upper $Years) -lt $End) { $upper *= 2 }
    for ($step = 0; $step -lt 48; $step++) {
        $middle = ($lower + $upper) / [decimal]2
        if ((Get-Compound $Start $middle $Years) -lt $End) {
            $lower = $middle
        } else {
            $upper = $middle
        }
    }
    return ($lower + $upper) / [decimal]2
}

if ((Get-Compound 100 ([decimal]'0.10') 2) -ne [decimal]121 -or
    [decimal]::Round((Get-AnnualGrowth 100 121 2), 10) -ne [decimal]'0.10') {
    throw 'Known decimal check failed.'
}
Write-Output 'Decimal checks passed: 100 x 1.10 x 1.10 = 121 and implied annual growth = 10%.'

$probabilityTotal = [decimal]0
foreach ($path in $paths) { $probabilityTotal += $path.Probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to 1.00.' }

$market10 = Get-Compound $reportedMarket2026 $marketAnnualGrowth $marketYears
Write-Output ('Period 5 ends {0:yyyy-MM-dd}; period 10 ends {1:yyyy-MM-dd}.' -f $valuationDate.AddYears(5), $valuationDate.AddYears(10))
Write-Output ('Probability total: {0:N2}. Period-10 market: ${1:N2} billion.' -f $probabilityTotal, $market10)
foreach ($path in $paths) {
    if ($null -eq $path.Revenue5) {
        Write-Output ('{0}: probability {1:P0}, no going-concern revenue anchor.' -f $path.Id, $path.Probability)
        continue
    }
    $firstGrowth = Get-AnnualGrowth $trailingRevenue $path.Revenue5 5
    $secondGrowth = Get-AnnualGrowth $path.Revenue5 $path.Revenue10 5
    $share = $path.Security10 / $market10
    Write-Output ('{0}: probability {1:P0}; P5 ${2}bn; P10 ${3}bn; P5/P10 compute ${4}bn/${5}bn; P10 security ${6}bn; market share {7:P2}; growth to P5/P10 {8:P2}/{9:P2}.' -f `
        $path.Id, $path.Probability, $path.Revenue5, $path.Revenue10, $path.Compute5, $path.Compute10, $path.Security10, $share, $firstGrowth, $secondGrowth)
}

foreach ($company in $comparables) {
    $annualGrowth = Get-AnnualGrowth $company.Start $company.End $company.Years
    Write-Output ('{0}: ${1}bn to ${2}bn, CAGR {3:P2}.' -f $company.Name, $company.Start, $company.End, $annualGrowth)
}
Write-Output ('FY2023 reported NGS ARR compounded at the old FY2026 growth target: ${0:N2}bn.' -f (Get-Compound $priorArrFy23 $priorArrTargetGrowth 3))
