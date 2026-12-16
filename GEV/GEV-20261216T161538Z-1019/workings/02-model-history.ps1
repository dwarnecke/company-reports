$ErrorActionPreference='Stop'
# FY25 and FY24 Form 10-K and 3Q26 Form 10-Q. USD billions.
$history = @(
    @{ Label='FY24'; EBIT=[decimal]0.471; Equity=[decimal]10.593; Debt=[decimal]0.266; Pension=[decimal]1.697; Cash=[decimal]8.205 },
    @{ Label='FY25'; EBIT=[decimal]1.388; Equity=[decimal]12.296; Debt=[decimal]0.289; Pension=[decimal]1.300; Cash=[decimal]8.848 },
    @{ Label='TTM'; EBIT=[decimal]2.828; Equity=[decimal]12.538; Debt=[decimal]2.826; Pension=[decimal]1.050; Cash=[decimal]16.764 }
)
$minimumPlusRestricted=[decimal]6.9
$taxRate=[decimal]0.25
$priorCapital=$null
$priorFundedCapital=$null
foreach ($period in $history) {
    $fundedCapital=$period.Equity+$period.Debt+$period.Pension
    $capital=$fundedCapital-($period.Cash-$minimumPlusRestricted)
    $average=$capital
    $averageGross=$fundedCapital
    if ($null -ne $priorCapital) { $average=($priorCapital+$capital)/2; $averageGross=($priorFundedCapital+$fundedCapital)/2 }
    $nopat=$period.EBIT*(1-$taxRate)
    '{0}: NOPAT {1:N3}; invested capital {2:N3}; average proxy {3:N3}; ROIC {4:P2}; before excess cash {5:P2}' -f $period.Label,$nopat,$capital,$average,($nopat/$average),($nopat/$averageGross)
    $priorCapital=$capital
    $priorFundedCapital=$fundedCapital
}
$prolecPretaxGain=[decimal]3.992
$ge9mPretax=[decimal]7.810
$ge9mTax=[decimal]1.123
$siemensFY26Contract=[decimal]28.573
$siemensFY26Revenue=[decimal]44.243
$siemensFY25Contract=[decimal]22.321
$siemensFY25Revenue=[decimal]39.077
'9M26 GEV effective tax ex nontaxable Prolec remeasurement: {0:P1}' -f ($ge9mTax/($ge9mPretax-$prolecPretaxGain))
'Contract liabilities divided by annual revenue: Siemens FY25 {0:P1}, FY26 {1:P1}; GEV FY24 {2:P1}, FY25 {3:P1}, Sep26 TTM {4:P1}' -f ($siemensFY25Contract/$siemensFY25Revenue),($siemensFY26Contract/$siemensFY26Revenue),([decimal]17.744/34.935),([decimal]25.950/38.068),([decimal]45.747/44.04)
'GEV grid reported cost-of-revenue complement, 9M26 {0:P1}; GE Aerospace CES blended gross margin FY25 {1:P1}; GEV legacy tax timing reference FY25 {2:P1}' -f (1-[decimal]7.173/10.459),(1-[decimal]21.998/33.314),([decimal]3.254/25.950)
