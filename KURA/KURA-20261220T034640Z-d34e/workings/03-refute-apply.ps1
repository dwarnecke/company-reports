$ErrorActionPreference = 'Stop'

# USD millions. U.S. agreement's ordinary expiration in A and D uses the
# outcomes' modeled 2044 sunset. Apply in the first full annual period.
$expiry = [datetime]'2044-07-16'
$expiryCases = @('A', 'D')
$original = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$revised = Join-Path $PSScriptRoot '03-refute-corrected-dcf.ps1'
$model = Get-Content -LiteralPath $original -Raw
$oldInput = '$reversionRoyalty = 0.05'
$quotedCases = ($expiryCases | ForEach-Object { "'$_'" }) -join ', '
$newInput = $oldInput + "`n" + '$usShareExpiry = [datetime]' + "'$($expiry.ToString('yyyy-MM-dd'))'" + "`n" + '$usShareExpiryCases = @(' + $quotedCases + ')'
$oldSpot = '    [pscustomobject]@{ US=$us; Solid=$solid; Royalty=$royalty;'
$newSpot = @'
    if ($id -in $usShareExpiryCases -and $valuationDate.AddYears($period - 1) -ge $usShareExpiry) {
        # Kura bears the modeled cost of replacing partner field capacity.
        $field += $partnerCost
        $shareExpense = 0.0
    }
    [pscustomobject]@{ US=$us; Solid=$solid; Royalty=$royalty;
'@
if (-not $model.Contains($oldInput) -or -not $model.Contains($oldSpot)) { throw 'Source calculation does not match expected anchors.' }
$model.Replace($oldInput, $newInput).Replace($oldSpot, $newSpot.TrimEnd()).Replace('02-model-', '03-refute-corrected-') |
    Set-Content -LiteralPath $revised -Encoding UTF8
& $revised
