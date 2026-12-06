$ErrorActionPreference = 'Stop'

# USD billions, except filed foreign-currency principal amounts.
# December 4, 2026 ECB foreign-exchange reference rates (currency per EUR).
$eurUsd = [decimal] 1.0801
$eurCad = [decimal] 1.5412
$novemberEurNotes = [decimal] 6
$novemberCadNotes = [decimal] 6
$septemberDebtFace = [decimal] 127.485
$waymoSecuredDebt = [decimal] 5.0
$septemberFaceCurrent = [decimal] 1.016
$financeLease = [decimal] 3.705

if (([decimal] 2.50 / [decimal] 1.25) -ne 2) { throw 'Known FX calculation failed.' }
$usdNewEuro = $novemberEurNotes * $eurUsd
$usdNewCad = $novemberCadNotes * $eurUsd / $eurCad
"November note proceeds proxy based on face, before costs: {0:F3} EUR issue / {1:F3} CAD issue" -f $usdNewEuro, $usdNewCad
"Indicative post-issuance face debt, including Waymo and before any other movements: {0:F3}" -f (
    $septemberDebtFace + $usdNewEuro + $usdNewCad + $waymoSecuredDebt
)
"September face debt plus separately disclosed finance lease obligations: {0:F3}" -f ($septemberDebtFace + $financeLease)
"September current portion of debt, book value: {0:F3}" -f $septemberFaceCurrent
