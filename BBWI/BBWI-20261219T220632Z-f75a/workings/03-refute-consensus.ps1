$ErrorActionPreference = 'Stop'
$shares = [decimal]198.824759
$carry = [decimal]0.40
$within = 1-$carry
$goingConcern = [decimal]0.95
$weights = @{A=[decimal]0.30; B=[decimal]0.45; C=[decimal]0.20}
# MarketScreener Finances, Projected Income Statement, USD millions, retrieved 2026-12-19.
# Its year labels use the January closing year. These keys use the issuer's fiscal year names.
$outside = @{
    2026 = @{ Q4Sales=[decimal]2655; Q4NI=[decimal]312; FirstSales=[decimal]4469; FirstNI=[decimal]339; YearSales=[decimal]7123; YearNI=[decimal]607.7 }
    2027 = @{ Q4Sales=[decimal]2701; Q4NI=[decimal]341.4; FirstSales=[decimal]1375+1521+1598; FirstNI=[decimal]64.40+[decimal]60.28+[decimal]46.63; YearSales=[decimal]7208; YearNI=[decimal]526.6 }
    2028 = @{ FirstSales=[decimal]1387+1553+1643; FirstNI=[decimal]84.25+[decimal]71.65+[decimal]57.40; YearSales=[decimal]7353; YearNI=[decimal]594.3 }
}
$publishedOtherLines = @{
    2026 = @{ Q4EBIT=[decimal]470.1; Q4Interest=[decimal]55.85; Q4EBT=[decimal]420.1 }
    2027 = @{ Q4EBIT=[decimal]507.1; Q4Interest=[decimal]52.38; Q4EBT=[decimal]461.1; FirstEBIT=[decimal]136.2+[decimal]134.2+[decimal]114.2; FirstInterest=[decimal]52.64+[decimal]53.5+[decimal]52.96; FirstEBT=[decimal]90.02+[decimal]83.75+[decimal]64.82 }
    2028 = @{ FirstEBIT=[decimal]156.5+[decimal]139.5+[decimal]120.4; FirstInterest=[decimal]47.5*3; FirstEBT=[decimal]113+[decimal]96+[decimal]76.85; YearEBIT=[decimal]936.5; YearInterest=[decimal]201.3; YearEBT=[decimal]825.7 }
}
$outside[2028].Q4Sales = $outside[2028].YearSales-$outside[2028].FirstSales
$outside[2028].Q4NI = $outside[2028].YearNI-$outside[2028].FirstNI
foreach($line in 'EBIT','Interest','EBT') {
    $publishedOtherLines[2028]["Q4$line"] = $publishedOtherLines[2028]["Year$line"]-$publishedOtherLines[2028]["First$line"]
}
$guideQ4 = [decimal]2724*(1-[decimal]0.0375)
$rows = @(Import-Csv "$PSScriptRoot/03-refute-rebuilt-final.csv")
function Fmt([decimal]$number,[string]$format='0.00') { $number.ToString($format,[cultureinfo]::InvariantCulture) }

$diagnostic = foreach($p in 1..2) {
    $current = $outside[(2026+$p)]
    $prior = $outside[(2025+$p)]
    $sales = $carry*$prior.Q4Sales+$current.FirstSales+$within*$current.Q4Sales
    $income = $carry*$prior.Q4NI+$current.FirstNI+$within*$current.Q4NI
    $main = $rows | Where-Object { $_.ID -eq 'B' -and [int]$_.P -eq $p }
    $weightedSales=[decimal]0
    $weightedIncome=[decimal]0
    foreach($row in ($rows | Where-Object { [int]$_.P -eq $p })) {
        $weightedSales += $weights[$row.ID]*[decimal]$row.Revenue
        $weightedIncome += $weights[$row.ID]*[decimal]$row.NI
    }
    $mainSales = [decimal]$main.Revenue
    $mainIncome = [decimal]$main.NI
    $gap = $income-$mainIncome
    $scale = ($sales-$mainSales)*$mainIncome/$mainSales
    $basisPlusMargin = $gap-$scale
    if ([math]::Abs($gap-$scale-$basisPlusMargin) -gt [decimal]0.000000001) { throw 'The difference does not reconcile.' }
    $lines = @{}
    $currentLines = $publishedOtherLines[(2026+$p)]
    $priorLines = $publishedOtherLines[(2025+$p)]
    foreach($line in 'EBIT','Interest','EBT') {
        $lines[$line] = $carry*$priorLines["Q4$line"]+$currentLines["First$line"]+$within*$currentLines["Q4$line"]
    }
    [pscustomobject]@{
        Period=$p; Sales=$sales; NI=$income; EPS=$income/$shares
        CaseBSales=$mainSales; CaseBNI=$mainIncome; CaseBEPS=$mainIncome/$shares
        ConditionalSales=$weightedSales/$goingConcern; ConditionalNI=$weightedIncome/$goingConcern; ConditionalEPS=$weightedIncome/$goingConcern/$shares
        NIgap=$gap; Scale=$scale; BasisPlusMargin=$basisPlusMargin
        OutsideMargin=$income/$sales; ModelBMargin=$mainIncome/$mainSales
        OutsideEBIT=$lines.EBIT; CaseBEBIT=[decimal]$main.EBIT; OutsideInterest=$lines.Interest; CaseBInterest=[decimal]$main.Interest
        OutsideOtherPretax=$lines.EBT-$lines.EBIT+$lines.Interest
    }
}
$diagnostic | Export-Csv -NoTypeInformation "$PSScriptRoot/03-refute-consensus.csv"
foreach($fiscal in 2026..2028) {
    $change=$outside[$fiscal]
    "FY$fiscal outside: Q4 sales $(Fmt $change.Q4Sales), Q4 income $(Fmt $change.Q4NI), sales quarterly sum minus annual $(Fmt ($change.Q4Sales+$change.FirstSales-$change.YearSales)), income quarterly sum minus annual $(Fmt ($change.Q4NI+$change.FirstNI-$change.YearNI))"
}
"FY26 implied midpoint sales $(Fmt (4469+$guideQ4)); Q4 range $(Fmt (2724*[decimal]0.945)) to $(Fmt (2724*[decimal]0.98))"
foreach($row in ($rows | Where-Object { $_.P -eq '1' -or $_.P -eq '10' })) {
    "Case $($row.ID) P$($row.P): sales $(Fmt $row.Revenue), growth $(Fmt $row.Growth '0.00%'), EBIT margin $(Fmt $row.Margin '0.00%'), adjusted NI $(Fmt $row.NI)"
}
$diagnostic | Format-List
