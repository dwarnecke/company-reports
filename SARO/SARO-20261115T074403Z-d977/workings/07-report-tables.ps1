# Report-stage presentation calculations from recorded figures only.
# USD millions except ratios and per-share amounts.
$ErrorActionPreference='Stop'
$engine2025=[decimal]'5353.953';$engine2024=[decimal]'4644.739'
$crs2025=[decimal]'708.560';$crs2024=[decimal]'592.422'
$total2025=[decimal]'6062.513'
$rows=@(
 [pscustomobject]@{Segment='Engine Services';Share=$engine2025/$total2025;Growth=$engine2025/$engine2024-1},
 [pscustomobject]@{Segment='Component Repair Services';Share=$crs2025/$total2025;Growth=$crs2025/$crs2024-1}
)
$weightedDisplayed=([decimal]'.28'*[decimal]'19.63')+([decimal]'.40'*[decimal]'17.27')+([decimal]'.21'*[decimal]'15.35')+([decimal]'.09'*[decimal]'6.33')
$probability=[decimal]'.28'+[decimal]'.40'+[decimal]'.21'+[decimal]'.09'+[decimal]'.02'
$rows | Format-Table -AutoSize
"Weighted displayed=$weightedDisplayed; probability=$probability"
