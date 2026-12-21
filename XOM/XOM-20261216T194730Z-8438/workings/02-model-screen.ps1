$ErrorActionPreference = 'Stop'
$ranges = [ordered]@{
    BrentShift=@(-7,7); EndBoeShift=@(-0.45,0.40); RefinerCrack=@(15,23);
    UpLift=@(9.6,13.6); UpDevelopment=@(10.9,15.4); TaxShift=@(-0.03,0.04);
    LongGrowth=@(0.01,0.0275); FranchiseR=@(0.107,0.13); Gas=@(3.7,5.4);
    ChemSpread=@(-65,55); WcShare=@(0.018,0.037); GuyanaLoss=@(1,4);
    SpecialtyMix=@(0,0.018); CashUsd=@(4.5,8)
}
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$middle = (& $model -Mode Base | ConvertFrom-Json).Weight
$rows = foreach ($key in $ranges.Keys) {
    $low = (& $model -Key $key -KeyValue ([decimal]$ranges[$key][0]) -Mode Base | ConvertFrom-Json).Weight
    $high = (& $model -Key $key -KeyValue ([decimal]$ranges[$key][1]) -Mode Base | ConvertFrom-Json).Weight
    [pscustomobject]@{
        Input=$key; Low=$ranges[$key][0]; High=$ranges[$key][1]; LowValue=$low; HighValue=$high;
        Movement=[math]::Abs([decimal]$high-[decimal]$low); Base=$middle
    }
}
$rows | Sort-Object Movement -Descending | ConvertTo-Csv -NoTypeInformation
