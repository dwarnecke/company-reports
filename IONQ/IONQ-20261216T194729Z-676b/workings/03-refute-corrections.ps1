$issued = [decimal]462.881896
$oldBridge = [decimal]464.695925
$cfoUnits = [decimal]0.798258
$convertedOptions = [decimal]1.142199
$retentionUnits = [decimal]4.265934*[decimal]100/150
$interimShares = [math]::Round([decimal]523+$issued-$oldBridge+$cfoUnits,0)
$finalShares = [math]::Round([decimal]523+$issued-$oldBridge+$cfoUnits+$convertedOptions+$retentionUnits,0)
$attrition = [decimal]2.422254 / ([decimal]14.456951 + [decimal]1.143460 + [decimal]12.336279) * 4/3
$floor = (([decimal]603/[decimal]2.9)+([decimal]38.1/[decimal]2.1))*(1-$attrition)+[decimal]7/3+[decimal]15/2+[decimal]100/4
'Share counts before and after the Elisity adjustment {0}/{1}; retention units {2:F6}; annual attrition {3:P3}; minimum modeled P1 SBC {4:F6}' -f $interimShares,$finalShares,$retentionUnits,$attrition,$floor
if ($finalShares -ne 526) { throw 'Share bridge does not reconcile' }
& .\03-refute-recompute.ps1 -Shares $interimShares -Export | Out-String | Write-Output
Get-ChildItem -Filter '03-refute-recomputed-*.csv' | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $PWD $_.Name.Replace('recomputed','issued-bridge')) }
& .\03-refute-recompute.ps1 -Shares $finalShares -Export | Out-String | Write-Output
Get-ChildItem -Filter '03-refute-recomputed-*.csv' | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $PWD $_.Name.Replace('recomputed','fully-diluted')) }
& .\03-refute-recompute.ps1 -Shares $finalShares -P1SbcFloor $floor -Export
& .\03-refute-verify.ps1


