# Evidence bounds for opening assets and path probabilities. Run after base/common range screen.
# Alternate probability is transferred entirely to or from A. All other probabilities stay put.
$limits = [ordered]@{
    B=@([decimal]0.15,[decimal]0.25)
    C=@([decimal]0.05,[decimal]0.10)
    E=@([decimal]0.05,[decimal]0.15)
    D=@([decimal]0.01,[decimal]0.04)
}
. (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Base
$probTests = foreach ($id in $limits.Keys) {
    $original=$Cases[$id].Probability
    $originalA=$Cases.A.Probability
    $endpoints = foreach ($newProbability in $limits[$id]) {
        $Cases[$id].Probability=$newProbability
        $Cases.A.Probability=$originalA+$original-$newProbability
        Get-Weighted
    }
    $Cases[$id].Probability=$original
    $Cases.A.Probability=$originalA
    [pscustomobject]@{ Assumption="Probability $id"; Low=$limits[$id][0]; High=$limits[$id][1]; WeightedLow=$endpoints[0]; WeightedHigh=$endpoints[1] }
}
$openingTests = @(
    ,@('OpeningGrossCash',3.0,4.5)
    ,@('OpeningDebt',26.9,28.5)
    ,@('Shares',0.660,0.670)
    ,@('OperatingCash',1.70,2.30)
)
$valuationTests = foreach ($spec in $openingTests) {
    $endpoints = foreach ($bound in @($spec[1],$spec[2])) {
        $parameter = @{ ($spec[0]) = [decimal]$bound }
        $line = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Base -Overrides $parameter | Where-Object { $_ -like 'WEIGHTED VALUE *' }
        [decimal]($line -replace 'WEIGHTED VALUE ','')
    }
    [pscustomobject]@{ Assumption=$spec[0]; Low=$spec[1]; High=$spec[2]; WeightedLow=$endpoints[0]; WeightedHigh=$endpoints[1] }
}
$probTests+$valuationTests | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '02-model-additional-screen.csv')
$probTests+$valuationTests | Format-Table -AutoSize
