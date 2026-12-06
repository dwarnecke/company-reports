# Boeing research-stage historical and unit-economics calculations.
# Currency inputs are USD millions except per-unit amounts; ratios are percentages.

$test = [decimal]12 / [decimal]4
if ($test -ne [decimal]3) { throw "Decimal arithmetic sanity test failed" }

$years = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]62286; Operating=[decimal]-2870; CommonNI=[decimal]-4202; DA=[decimal]2144; Capex=[decimal]980; SBC=[decimal]833; WcParts=@(-713,-586,2505,-1127,345,-3783,-3687,733,-206,-972,210,304) },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]66608; Operating=[decimal]-3519; CommonNI=[decimal]-4935; DA=[decimal]1979; Capex=[decimal]1222; SBC=[decimal]725; WcParts=@(142,6,108,420,-591,838,2956,1347,-158,-1378,142,307) },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]77794; Operating=[decimal]-773; CommonNI=[decimal]-2222; DA=[decimal]1861; Capex=[decimal]1527; SBC=[decimal]690; WcParts=@(-128,321,3365,-1681,389,1672,779,44,-313,-1049,571,119) },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]66517; Operating=[decimal]-10707; CommonNI=[decimal]-11875; DA=[decimal]1836; Capex=[decimal]2230; SBC=[decimal]407; WcParts=@(-37,-60,4069,-12353,-16,-793,1563,-567,-329,-959,512,202) },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]89463; Operating=[decimal]4281; CommonNI=[decimal]1889; DA=[decimal]1953; Capex=[decimal]2942; SBC=[decimal]426; WcParts=@(-95,-677,-723,-1501,155,724,1341,115,-346,-593,274,324) }
)

"DECIMAL TEST: 12 / 4 = $test"
""
"FIVE-YEAR HISTORY"
foreach ($y in $years) {
    $wcCashEffect = [decimal]0
    $y.WcParts | ForEach-Object { $wcCashEffect += [decimal]$_ }
    $wcInvestment = -$wcCashEffect
    $operatingMargin = [decimal]100 * $y.Operating / $y.Revenue
    $daRatio = [decimal]100 * $y.DA / $y.Revenue
    $capexRatio = [decimal]100 * $y.Capex / $y.Revenue
    $wcRatio = [decimal]100 * $wcInvestment / $y.Revenue
    $sbcRatio = [decimal]100 * $y.SBC / $y.Revenue
    "{0}: op margin={1:N3}%; D&A/revenue={2:N3}%; capex/revenue={3:N3}%; WC investment={4} ({5:N3}% revenue); SBC/revenue={6:N3}%" -f $y.Year,$operatingMargin,$daRatio,$capexRatio,$wcInvestment,$wcRatio,$sbcRatio
}

$fiveYearCapex = [decimal]0
$fiveYearSbc = [decimal]0
$years | ForEach-Object { $fiveYearCapex += $_.Capex; $fiveYearSbc += $_.SBC }
"Five-year capex: $fiveYearCapex"
"Five-year SBC expense: $fiveYearSbc"

$segments = @(
    [pscustomobject]@{ Year=2021; BcaRevenue=[decimal]19714; BcaOperating=[decimal]-6377; BdsRevenue=[decimal]26540; BdsOperating=[decimal]1544; BgsRevenue=[decimal]16328; BgsOperating=[decimal]2017 },
    [pscustomobject]@{ Year=2022; BcaRevenue=[decimal]26026; BcaOperating=[decimal]-2341; BdsRevenue=[decimal]23162; BdsOperating=[decimal]-3544; BgsRevenue=[decimal]17611; BgsOperating=[decimal]2727 },
    [pscustomobject]@{ Year=2023; BcaRevenue=[decimal]33901; BcaOperating=[decimal]-1635; BdsRevenue=[decimal]24933; BdsOperating=[decimal]-1764; BgsRevenue=[decimal]19127; BgsOperating=[decimal]3329 },
    [pscustomobject]@{ Year=2024; BcaRevenue=[decimal]22861; BcaOperating=[decimal]-7969; BdsRevenue=[decimal]23918; BdsOperating=[decimal]-5413; BgsRevenue=[decimal]19954; BgsOperating=[decimal]3618 },
    [pscustomobject]@{ Year=2025; BcaRevenue=[decimal]41494; BcaOperating=[decimal]-7079; BdsRevenue=[decimal]27234; BdsOperating=[decimal]-128; BgsRevenue=[decimal]20923; BgsOperating=[decimal]13474 }
)
""
"SEGMENT HISTORY"
foreach ($s in $segments) {
    "{0}: BCA {1}/{2} ({3:N3}%); BDS {4}/{5} ({6:N3}%); BGS {7}/{8} ({9:N3}%)" -f $s.Year,$s.BcaRevenue,$s.BcaOperating,([decimal]100*$s.BcaOperating/$s.BcaRevenue),$s.BdsRevenue,$s.BdsOperating,([decimal]100*$s.BdsOperating/$s.BdsRevenue),$s.BgsRevenue,$s.BgsOperating,([decimal]100*$s.BgsOperating/$s.BgsRevenue)
}

# 2025 Digital Aviation Solutions disposition gain is removed to expose recurring operations.
$digitalGain2025 = [decimal]9566
$adjustedOperating2025 = [decimal]4281 - $digitalGain2025
$adjustedMargin2025 = [decimal]100 * $adjustedOperating2025 / [decimal]89463
"2025 operating income excluding Digital Aviation sale gain: 4281 - $digitalGain2025 = $adjustedOperating2025; margin={0:N3}%" -f $adjustedMargin2025

# Commercial-airplane delivery economics. These are revenue per delivery, not aircraft margins:
# BCA also contains services and timing effects, so the figure is only an operating indicator.
$bcaRevenue2025 = [decimal]41494
$deliveries2025 = [decimal]600
$bcaRevenue9m2026 = [decimal]31674
$deliveries9m2026 = [decimal]475
""
"DELIVERY INDICATORS"
"2025 BCA revenue per delivery: $bcaRevenue2025 / $deliveries2025 = {0:N3} million" -f ($bcaRevenue2025/$deliveries2025)
"9M 2026 BCA revenue per delivery: $bcaRevenue9m2026 / $deliveries9m2026 = {0:N3} million" -f ($bcaRevenue9m2026/$deliveries9m2026)

# Airbus/Boeing large-commercial delivery and backlog concentration for 2025.
$boeingDeliveries = [decimal]600
$airbusDeliveries = [decimal]793
$boeingBacklog = [decimal]6100
$airbusBacklog = [decimal]8754
""
"LARGE-COMMERCIAL MARKET INDICATORS"
"Boeing share of Boeing+Airbus 2025 deliveries: {0:N3}%" -f ([decimal]100*$boeingDeliveries/($boeingDeliveries+$airbusDeliveries))
"Boeing share of Boeing+Airbus disclosed year-end backlog units: {0:N3}%" -f ([decimal]100*$boeingBacklog/($boeingBacklog+$airbusBacklog))
$airbusCommercialRevenue = [decimal]52577
$airbusCommercialAdjustedEbit = [decimal]5470
"Airbus Commercial 2025 adjusted EBIT margin: {0:N3}%" -f ([decimal]100*$airbusCommercialAdjustedEbit/$airbusCommercialRevenue)
"Boeing BCA 9M 2026 operating margin: {0:N3}%" -f ([decimal]100*[decimal]-1582/[decimal]31674)

# Reported BGS profit included the same $9.566bn sale gain.
$bgsRevenue2025 = [decimal]20923
$bgsOperating2025 = [decimal]13474
$bgsAdjustedOperating2025 = $bgsOperating2025 - $digitalGain2025
"2025 BGS adjusted operating income: $bgsOperating2025 - $digitalGain2025 = $bgsAdjustedOperating2025; margin={0:N3}%" -f ([decimal]100*$bgsAdjustedOperating2025/$bgsRevenue2025)

# A limited capital-efficiency indicator using disclosed segment assets. It is unannualized,
# is not ROIC, and central assets are outside the segment denominators.
$segmentIndicators = @(
    [pscustomobject]@{ Segment='BCA'; NineMonthOperating=[decimal]-1582; EndingAssets=[decimal]99372; Adjustment=[decimal]0 },
    [pscustomobject]@{ Segment='BDS'; NineMonthOperating=[decimal]710; EndingAssets=[decimal]18016; Adjustment=[decimal]-252 },
    [pscustomobject]@{ Segment='BGS'; NineMonthOperating=[decimal]2958; EndingAssets=[decimal]17058; Adjustment=[decimal]0 }
)
""
"9M 2026 OPERATING EARNINGS / ENDING SEGMENT ASSETS (UNANNUALIZED; NOT ROIC)"
foreach ($s in $segmentIndicators) {
    $reported = [decimal]100*$s.NineMonthOperating/$s.EndingAssets
    $adjustedOperating = $s.NineMonthOperating + $s.Adjustment
    $adjusted = [decimal]100*$adjustedOperating/$s.EndingAssets
    "{0}: reported={1:N3}%; adjusted for identified disposition gain={2:N3}%" -f $s.Segment,$reported,$adjusted
}

$inventorySep2026 = [decimal]90948
$customerAdvancesSep2026 = [decimal]67502
"Inventory less customer advances/progress billings at Sep. 30, 2026: $inventorySep2026 - $customerAdvancesSep2026 = $($inventorySep2026-$customerAdvancesSep2026)"
