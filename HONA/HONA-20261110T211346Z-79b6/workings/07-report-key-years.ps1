# Report-stage presentation calculations from the reconciled model schedules.
# USD millions except per-share values and percentages.

[decimal]$knownFactor = 1
1..2 | ForEach-Object { $knownFactor *= 1.10 }
if ($knownFactor -ne 1.21) { throw "Decimal arithmetic known-answer test failed." }

$rows = @(
    [pscustomobject]@{ Outcome='Installed-base unlock'; Period='P1'; Revenue=[decimal]19400; OwnerCash=[decimal]2794; PV=[decimal]2555 },
    [pscustomobject]@{ Outcome='Installed-base unlock'; Period='P5'; Revenue=[decimal]26328; OwnerCash=[decimal]4789; PV=[decimal]3057 },
    [pscustomobject]@{ Outcome='Installed-base unlock'; Period='P10'; Revenue=[decimal]33018; OwnerCash=[decimal]6047; PV=[decimal]2465 },
    [pscustomobject]@{ Outcome='Installed-base unlock'; Period='Terminal'; Revenue=[decimal]33926; OwnerCash=[decimal]6205; PV=[decimal]38091 },
    [pscustomobject]@{ Outcome='Costly capacity'; Period='P1'; Revenue=[decimal]18931; OwnerCash=[decimal]2630; PV=[decimal]2404 },
    [pscustomobject]@{ Outcome='Costly capacity'; Period='P5'; Revenue=[decimal]22977; OwnerCash=[decimal]3459; PV=[decimal]2208 },
    [pscustomobject]@{ Outcome='Costly capacity'; Period='P10'; Revenue=[decimal]27124; OwnerCash=[decimal]4058; PV=[decimal]1654 },
    [pscustomobject]@{ Outcome='Costly capacity'; Period='Terminal'; Revenue=[decimal]27734; OwnerCash=[decimal]4140; PV=[decimal]23635 },
    [pscustomobject]@{ Outcome='Franchise erosion'; Period='P1'; Revenue=[decimal]18459; OwnerCash=[decimal]2161; PV=[decimal]1975 },
    [pscustomobject]@{ Outcome='Franchise erosion'; Period='P5'; Revenue=[decimal]16753; OwnerCash=[decimal]566; PV=[decimal]361 },
    [pscustomobject]@{ Outcome='Franchise erosion'; Period='P10'; Revenue=[decimal]17140; OwnerCash=[decimal]1133; PV=[decimal]462 },
    [pscustomobject]@{ Outcome='Franchise erosion'; Period='Terminal'; Revenue=[decimal]17311; OwnerCash=[decimal]1125; PV=[decimal]5467 }
)

foreach ($row in $rows) {
    [decimal]$margin = $row.OwnerCash / $row.Revenue
    Write-Output ("KEY_YEAR|{0}|{1}|Revenue={2:N0}|OwnerCash={3:N0}|Margin={4:P3}|PV={5:N0}" -f $row.Outcome,$row.Period,$row.Revenue,$row.OwnerCash,$margin,$row.PV)
}

[decimal]$p1=0.30; [decimal]$p2=0.53; [decimal]$p3=0.15; [decimal]$p4=0.02
[decimal]$probabilityTotal=$p1+$p2+$p3+$p4
[decimal]$v1=210.525566; [decimal]$v2=143.146512; [decimal]$v3=42.784644; [decimal]$v4=0.396770273246
[decimal]$weighted=$p1*$v1+$p2*$v2+$p3*$v3+$p4*$v4
Write-Output ("CHECK|Probability={0:N12}|Weighted={1:N12}" -f $probabilityTotal,$weighted)
