param([switch]$Initial, [switch]$Objects)
$ErrorActionPreference = 'Stop'

# Endpoints are distinct operating or contractual observations to test. Multipliers
# translate those absolute anchors into the shared unit/price vectors in the DCF.
$tests = @(
    @{ Key='cmUnits'; Low=0.58; High=1.45; Cases='A,D'; Anchor='P10 A CM 2,900 to 7,250 paid infusions'; Raise='Documented new-to-treatment flow and rapid specialist conversion after approval'; Lower='Restrictive paid eligibility, constrained sites, smaller new patient flow, or high incumbency' },
    @{ Key='cmPrice'; Low=0.6666666666666666666666666667; High=1.4444444444444444444444444444; Cases='A,D'; Anchor='P10 A/D CM net $300,000 to $650,000 per infusion'; Raise='Several displaced years of reimbursed branded treatment or a similar outcomes-based net price'; Lower='Generic comparator, material payer discounts, or high mandatory reliance on concurrent drugs' },
    @{ Key='haeUnits'; Low=0.6285714285714285714285714286; High=1.4285714285714285714285714286; Cases='A,B,C,F'; Anchor='P10 A-C HAE 440 to 1,000 paid infusions'; Raise='Paid uptake at multi-site gene therapy launches and new patient inflow in HAE'; Lower='Market converts slowly or quickly exhausts the backlog with weak replenishment' },
    @{ Key='haePrice'; Low=0.6666666666666666666666666667; High=1.4666666666666666666666666667; Cases='A,B,C,F'; Anchor='P10 A-C HAE net $500,000 to $1,100,000 per infusion'; Raise='Credible long-duration cost offsets and one-time pricing under actual contracts'; Lower='Lower disclosed chronic prices, rapid substitution, or heavy outcomes rebates' },
    @{ Key='cogsShift'; Low=-0.07; High=0.13; Cases='A-F'; Anchor='Mature HAE direct COGS 17% to 37% and ATTR 16% to 36%'; Raise='Contracted high unit costs, quality write-offs or persistent third-party royalties'; Lower='Filed comparable commercial gross profits after scale without material manufacturing costs omitted' },
    @{ Key='rdScale'; Low=0.78; High=1.30; Cases='A-F'; Anchor='A mature platform and trial budget from a maintenance footprint to one supporting another meaningful Phase 3 program'; Raise='Ongoing required post-approval trial commitments and continued broad development programs'; Lower='Committed program closures or clear post-launch expense savings' },
    @{ Key='salesScale'; Low=0.72; High=1.30; Cases='A-F'; Anchor='Specialist field operation at regional/shared coverage versus separate full teams and high service intensity'; Raise='Commercial comparator requires broad new field infrastructure or partner selling costs'; Lower='Existing specialist footprint handles volume or partners absorb expensive functions' },
    @{ Key='growth'; Low=0.015; High=0.035; Cases='A-F'; Anchor='Mature nominal growth 1.5% to 3.5%'; Raise='Repeatable incident flow and prices keeping pace with inflation'; Lower='Cohort saturation or long-run price compression exceeds diagnosis growth' },
    @{ Key='pnUnits'; Low=0.50; High=1.4444444444444444444444444444; Cases='A,B,D,E'; Anchor='P10 A/B PN 450 to 1,300 paid infusions'; Raise='Direct diagnosis rates and specialty channel capacity for hereditary PN'; Lower='Smaller pool or more patients excluded for safety and prior therapy' },
    @{ Key='pnPrice'; Low=0.70; High=1.50; Cases='A,B,D,E'; Anchor='PN P10 net $280,000 to $600,000'; Raise='Displaces high-cost chronic silencing for several covered years'; Lower='Equally effective low-net-cost alternatives or payer caps' },
    @{ Key='attrTiming'; Low=-0.75; High=0.75; Cases='A,B,D,E'; Anchor='Three quarters earlier or later in the early uptake schedule'; Raise='Event accrual, enrollment, regulatory or center-readiness progress'; Lower='Delayed event accrual, extra FDA review or implementation lag' },
    @{ Key='arDays'; Low=35; High=90; Cases='A-F'; Anchor='35 to 90 days on receivables'; Raise='Medical-benefit, exception or installment reimbursement cycles'; Lower='Prompt recurring distributor settlements' },
    @{ Key='capexMix'; Low=0.012; High=0.05; Cases='A-F'; Anchor='Owned-asset capex 1.2% to 5% of direct sales plus fixed spend'; Raise='Building internal commissioned capacity or backup sites'; Lower='Third-party supply and expenses absorbed in COGS' },
    @{ Key='equipmentLife'; Low=3; High=6; Cases='A-F'; Anchor='Three to six years effective depreciation'; Raise='Asset mix shifts to long-lived commercial equipment or facility work'; Lower='Short-lived validation lab and computing equipment' },
    @{ Key='launchUnits'; Low=0.4210526315789473684210526316; High=1.6842105263157894736842105263; Cases='A,B,C'; Anchor='40 to 160 P1 HAE paid infusions'; Raise='Early blanket payer authorization and centers already billing'; Lower='Slow initial contracts and high case-by-case denial' },
    @{ Key='operatingTax'; Low=0.03; High=0.08; Cases='A-F'; Anchor='Apportioned state tax 3% to 8%, before federal deduction'; Raise='Greater high-tax state apportionment or less international offset'; Lower='Lower-tax sales mix and sustained eligible deductions' },
    @{ Key='federalNolShare'; Low=0.60; High=1.00; Cases='A-F'; Anchor='60% to all reported federal attributes available in taxable years'; Raise='Updated tax footnote confirms no material restrictions and sufficient income'; Lower='A Section 382 limit or known near-term forgiveness or expirations' },
    @{ Key='stateAttributeShare'; Low=0.35; High=0.90; Cases='A-F'; Anchor='35% to 90% of state attributes economically available'; Raise='Verified income apportionment matches location of carried losses'; Lower='Expiration or taxable income shifted away from accumulated attributes' },
    @{ Key='minCash'; Low=50; High=100; Cases='A-F'; Anchor='Contractual $50m or up to $100m for commercial supply and liquidity cushion'; Raise='Required restricted balance rises or reimbursement delays raise operating buffer'; Lower='Contract is replaced and predictable manufacturing and collections cover liquidity' },
    @{ Key='privateRecovery'; Low=0; High=1; Cases='A-G'; Anchor='Private equity recovery zero to filed carrying value'; Raise='Observable sale or liquid market with actual buyers'; Lower='New impairment or low probability of a sale' },
    @{ Key='cashBridgeExtra'; Low=0; High=25; Cases='A-G'; Anchor='Quarterly launch spending increment $0m to $25m over Q3 cash use'; Raise='Reported commitments or headcount materially beyond Q3'; Lower='Latest evidence of deferred or previously funded launch outlays' },
    @{ Key='refinanceCoupon'; Low=0.075; High=0.14; Cases='A-F'; Anchor='7.5% to 14% refinance rate for mature secured biotech borrowers'; Raise='Payment stress and competing lien rights'; Lower='Demonstrated positive coverage and broad secured borrowing availability' },
    @{ Key='growTrialSpend'; Low=0.015; High=0.07; Cases='A-F'; Anchor='1.5% to 7% of mature sales for additional lifecycle spending'; Raise='Label expansion or postmarket commitments similar to full development trials'; Lower='Studies concluded and upkeep confined to routine safety' },
    @{ Key='initialWindBurn'; Low=185; High=350; Cases='G'; Anchor='Cash spent before stop $185m to $350m'; Raise='Late adverse readout or rigid operating spend'; Lower='Early unequivocal regulatory failure and rapid workforce and trial closure' },
    @{ Key='windLease'; Low=45; High=156.413; Cases='G'; Anchor='Negotiated net real-estate cost $45m to $156.413m recorded liability'; Raise='Limited sublease demand and creditor enforcement'; Lower='Repeat of negotiated lease termination or solvent assignee' },
    @{ Key='windRights'; Low=0; High=75; Cases='G'; Anchor='$0m to $75m residual non-core rights'; Raise='Signed rights purchases by a solvent bidder'; Lower='Shared safety or freedom-to-operate problem makes commercial rights unusable' },
    @{ Key='windClosure'; Low=45; High=110; Cases='G'; Anchor='$45m to $110m operational exit costs excluding leases'; Raise='Larger trial monitoring, severance and transaction reserve'; Lower='Partner assumes obligations and commitments unwind without penalties' },
    @{ Key='windCollection'; Low=4; High=25; Cases='G'; Anchor='$4m to $25m in receivables, equipment and net collateral after trade claims'; Raise='Firm value of marketable equipment and collectible receivables'; Lower='Insufficient recovery after unsecured operating claims' },
    @{ Key='rightsRoyalty'; Low=0.12; High=0.27; Cases='F'; Anchor='12% to 27% receivable royalty'; Raise='Multiple interested licensees or contracted terms demonstrating price protection'; Lower='Partner must buy broader rights or fund all commercialization' },
    @{ Key='rightsSettlement'; Low=15; High=100; Cases='F'; Anchor='$15m to $100m net cash settlement expense'; Raise='Large binding third-party damages, upfront fee or cross-licensing costs'; Lower='Usual nonexclusive maintenance and recurring fees replacing upfront expense' }
    @{ Key='renewRightsScale'; Low=0.55; High=1.35; Cases='A-F'; Anchor='A P10 external rights budget $74m to $182m, scaled by case'; Raise='Replacement through rights to larger marketed assets'; Lower='Smaller validated assets and more internal discovery productivity' }
    @{ Key='pnTransitionSupport'; Low=0; High=65; Cases='E'; Anchor='$0m to $65m PN transition support in P3'; Raise='Executed expansion options or paid research milestones'; Lower='Partner exercises no new option or makes development sharing conditional' }
)
$script = Join-Path $PSScriptRoot '02-model-valuation.ps1'
$baseline = & $script -Mode objects -Initial:$Initial -SkipSensitivities
$output = foreach ($row in $tests) {
    $atLow = @{}
    $atLow[$row.Key] = $row.Low
    $atHigh = @{}
    $atHigh[$row.Key] = $row.High
    $low = (& $script -Mode objects -Override $atLow -Initial:$Initial -SkipSensitivities).Weighted
    $high = (& $script -Mode objects -Override $atHigh -Initial:$Initial -SkipSensitivities).Weighted
    [pscustomobject]@{
        Key=$row.Key; Cases=$row.Cases; Base=$baseline.Inputs[$row.Key]; Low=$row.Low; High=$row.High
        LowValue=$low; HighValue=$high; Span=[Math]::Abs($high - $low); Anchor=$row.Anchor; Raise=$row.Raise; Lower=$row.Lower
    }
}
$rank = @($output | Sort-Object Span -Descending)
if ($Objects) { return $rank }
'Weighted base: {0:N6}' -f $baseline.Weighted
'| Assumption | Cases | Tested evidence range | Value at low | Value at high | Span | Evidence that raises | Evidence that lowers |'
'|---|---|---|---:|---:|---:|---|---|'
foreach ($row in $rank) {
    '| {0} | {1} | {2} | {3:N4} | {4:N4} | {5:N4} | {6} | {7} |' -f $row.Key,$row.Cases,$row.Anchor,$row.LowValue,$row.HighValue,$row.Span,$row.Raise,$row.Lower
}
