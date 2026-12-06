$ErrorActionPreference = 'Stop'
# Filed USD thousands. Columns: FY25, FY24, FY23, 9M26, 9M25.
# FY25 Form 10-K: statements of operations and cash flows. Q3 2026 Form 10-Q: same statements.
$filed = [ordered]@{
    Revenue                 = [decimal[]](45183036,39000966,33723297,37683871,33132274)
    OperatingIncome         = [decimal[]](13326603,10417614,6954003,12608207,10369940)
    NetIncome               = [decimal[]](10981201,8711631,5407990,12348132,8562680)
    InterestExpense         = [decimal[]](776510,718733,699826,622463,542115)
    ContentAdditions        = [decimal[]](17096617,16223617,12554703,14934230,12039405)
    ContentLiabilityOutflow = [decimal[]](610838,779135,585602,43070,601043)
    ContentAmortization     = [decimal[]](16422166,15301517,14197437,12764663,11657930)
    OtherDA                 = [decimal[]](333389,328914,356947,306205,247406)
    SBC                     = [decimal[]](368449,272588,339368,405440,233825)
    OtherCurrentCash        = [decimal[]](-790661,22180,-181003,-729342,-477647)
    AccountsPayableCash     = [decimal[]](-8039,121353,93502,-111032,-125929)
    AccruedCash             = [decimal[]](881218,191899,103565,131620,746329)
    DeferredRevenueCash     = [decimal[]](254917,77844,178708,3903,203862)
    OtherNoncurrentCash     = [decimal[]](-793655,-446351,-310920,-699372,-550473)
    PPandE                  = [decimal[]](688220,439538,348552,693540,448885)
    Acquisitions            = [decimal[]](17194,0,0,585744,0)
    OperatingCashFlow       = [decimal[]](10149273,7361364,7274301,10196296,8037631)
}
$warnerReceipt = [decimal]2800000
$brazilPayment = [decimal]729000
$brazilCharge = [decimal]619000
if (([decimal]'10.25' + [decimal]'3.75' - [decimal]'2.50') -ne [decimal]'11.50') { throw 'Decimal check failed' }

$derived = @{}
foreach ($key in 'ContentCash','TotalDA','WorkingCapitalInvestment','ReportedFCF') {
    $derived[$key] = [decimal[]]::new(5)
}
for ($i = 0; $i -lt 5; $i++) {
    $derived.ContentCash[$i] = $filed.ContentAdditions[$i] + $filed.ContentLiabilityOutflow[$i]
    $derived.TotalDA[$i] = $filed.ContentAmortization[$i] + $filed.OtherDA[$i]
    $derived.WorkingCapitalInvestment[$i] = -($filed.OtherCurrentCash[$i] + $filed.AccountsPayableCash[$i] + $filed.AccruedCash[$i] + $filed.DeferredRevenueCash[$i])
    $derived.ReportedFCF[$i] = $filed.OperatingCashFlow[$i] - $filed.PPandE[$i]
}
foreach ($key in 'ContentCash','TotalDA','WorkingCapitalInvestment','ReportedFCF') { $filed[$key] = $derived[$key] }
$ttm = @{}
foreach ($key in $filed.Keys) { $ttm[$key] = $filed[$key][0] + $filed[$key][3] - $filed[$key][4] }
Write-Output '| Line (USDm) | TTM | FY25 | FY24 | FY23 | 9M26 | 9M25 |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|'
foreach ($key in $filed.Keys) {
    $values = @($ttm[$key]) + $filed[$key]
    $formatted = $values | ForEach-Object { ($_ / [decimal]1000).ToString('N3', [cultureinfo]::InvariantCulture) }
    Write-Output ('| {0} | {1} |' -f $key, ($formatted -join ' | '))
}
Write-Output ('TTM operating margin: {0:P2}' -f ($ttm.OperatingIncome / $ttm.Revenue))
Write-Output ('TTM EBIT/gross interest: {0:N2}' -f ($ttm.OperatingIncome / $ttm.InterestExpense))
Write-Output ('TTM FCF ex Warner receipt plus prior-period Brazil payment, USDm, before tax normalization: {0:N3}' -f (($ttm.ReportedFCF - $warnerReceipt + $brazilPayment) / [decimal]1000))
Write-Output ('FY25 EBIT adding back Brazil assessment, USDm: {0:N3}' -f (($filed.OperatingIncome[0] + $brazilCharge) / [decimal]1000))
