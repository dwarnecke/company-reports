$ErrorActionPreference='Stop'
# Cisco FY2026 10-K Item 8, USD billions, cash/investments removed.
$peer = @{
    Equity25=[decimal]46.843; Debt25=[decimal]28.093; CashInvest25=[decimal]16.110
    Equity26=[decimal]50.285; Debt26=[decimal]29.533; CashInvest26=[decimal]15.918
    EBIT26=[decimal]15.368; Provision=[decimal]2.742; Pretax=[decimal]16.009
}
# HIVE October 27 8-K Exhibit 99.1 and NVIDIA power management documentation.
$rack = @{Cost=[decimal]165; GPUs=[decimal]2303; GPUsPerRack=[decimal]72; MW=[decimal]0.120; Contract=[decimal]225; Years=[decimal]3}
$ic25=$peer.Equity25+$peer.Debt25-$peer.CashInvest25
$ic26=$peer.Equity26+$peer.Debt26-$peer.CashInvest26
$peerNopat=$peer.EBIT26*([decimal]1-$peer.Provision/$peer.Pretax)
$peerReturn=$peerNopat/(($ic25+$ic26)/[decimal]2)
$totalMW=$rack.GPUs/$rack.GPUsPerRack*$rack.MW
"Cisco operating capital proxy FY25 $ic25, FY26 $ic26, FY26 NOPAT $([decimal]::Round($peerNopat,3)), return $([decimal]::Round(100*$peerReturn,2))%"
"HIVE: $([decimal]::Round($totalMW,3)) rack nameplate MW, $([decimal]::Round($rack.Cost/$totalMW,2))M cluster price per rack MW, $([decimal]::Round($rack.Contract/$rack.Years/$totalMW,2))M per MW-year total cloud contract before costs."
