# Oracle Corporation research-stage baseline calculations.
# Monetary inputs are USD millions unless noted. All arithmetic is [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Ttm([decimal]$FiscalYear, [decimal]$OldQuarter, [decimal]$NewQuarter) {
    return $FiscalYear - $OldQuarter + $NewQuarter
}

# Small known check required by the common policy.
$known = Ttm (D '100') (D '25') (D '10')
if ($known -ne (D '85')) { throw "Decimal arithmetic check failed: expected 85, got $known" }

# Consolidated statement inputs.
$fy = @{
    '2026' = @{ Revenue=D '67357'; OperatingIncome=D '20606'; NetIncome=D '17087'; Depreciation=D '7623'; Amortization=D '1671'; SBC=D '4811'; Capex=D '55663'; RnD=D '10272'; OtherPurchases=D '2039' }
    '2025' = @{ Revenue=D '57399'; OperatingIncome=D '17678'; NetIncome=D '12443'; Depreciation=D '3867'; Amortization=D '2307'; SBC=D '4674'; Capex=D '21215'; RnD=D '9860';  OtherPurchases=D '1272' }
    '2024' = @{ Revenue=D '52961'; OperatingIncome=D '15353'; NetIncome=D '10467'; Depreciation=D '3129'; Amortization=D '3010'; SBC=D '3974'; Capex=D '6866';  RnD=D '8915';  OtherPurchases=D '1066' }
}
$q1fy26 = @{ Revenue=D '14926'; OperatingIncome=D '4277'; NetIncome=D '2927'; Depreciation=D '1351'; Amortization=D '420'; SBC=D '1124'; Capex=D '8502'; RnD=D '2491'; OtherPurchases=D '471' }
$q1fy27 = @{ Revenue=D '19345'; OperatingIncome=D '6728'; NetIncome=D '4760'; Depreciation=D '3156'; Amortization=D '202'; SBC=D '1127'; Capex=D '28499'; RnD=D '2401'; OtherPurchases=D '306' }

# Cash-flow working-capital components. Positive is a source of cash in the filing.
# Ordinary WC excludes income-tax payable and customer prepayments that carry a
# significant financing component. It includes other deferred revenue.
$wc = @{
    '2026' = @{ Receivables=D '-2190'; PrepaidsOther=D '2179'; PayablesOther=D '-240'; IncomeTaxPayable=D '-256'; FinancingPrepayments=D '4592'; OtherDeferredRevenue=D '50' }
    '2025' = @{ Receivables=D '-653';  PrepaidsOther=D '266';  PayablesOther=D '-608'; IncomeTaxPayable=D '-659'; FinancingPrepayments=D '0';    OtherDeferredRevenue=D '154' }
    '2024' = @{ Receivables=D '-965';  PrepaidsOther=D '542';  PayablesOther=D '-594'; IncomeTaxPayable=D '-127'; FinancingPrepayments=D '0';    OtherDeferredRevenue=D '656' }
    'Q1FY26'= @{ Receivables=D '-245'; PrepaidsOther=D '59';   PayablesOther=D '-334'; IncomeTaxPayable=D '-391'; FinancingPrepayments=D '0';    OtherDeferredRevenue=D '2550' }
    'Q1FY27'= @{ Receivables=D '-1009';PrepaidsOther=D '114';  PayablesOther=D '-1076';IncomeTaxPayable=D '546';  FinancingPrepayments=D '11363';OtherDeferredRevenue=D '3997' }
}
function Sum-OrdinaryWcSource($p) { return $p.Receivables + $p.PrepaidsOther + $p.PayablesOther + $p.OtherDeferredRevenue }
function Sum-AllWcSource($p) { return (Sum-OrdinaryWcSource $p) + $p.IncomeTaxPayable + $p.FinancingPrepayments }

$ttm = @{}
foreach ($key in 'Revenue','OperatingIncome','NetIncome','Depreciation','Amortization','SBC','Capex','RnD','OtherPurchases') {
    $ttm[$key] = Ttm $fy['2026'][$key] $q1fy26[$key] $q1fy27[$key]
}
$ttm['DnA'] = $ttm.Depreciation + $ttm.Amortization
$ttm['OrdinaryWcInvestment'] = -(Ttm (Sum-OrdinaryWcSource $wc['2026']) (Sum-OrdinaryWcSource $wc['Q1FY26']) (Sum-OrdinaryWcSource $wc['Q1FY27']))
$ttm['AllWcInvestment'] = -(Ttm (Sum-AllWcSource $wc['2026']) (Sum-AllWcSource $wc['Q1FY26']) (Sum-AllWcSource $wc['Q1FY27']))
$ttm['FinancingPrepaymentSource'] = Ttm $wc['2026'].FinancingPrepayments $wc['Q1FY26'].FinancingPrepayments $wc['Q1FY27'].FinancingPrepayments
$ttm['CFO'] = Ttm (D '31977') (D '8140') (D '23103')
$ttm['FCF'] = $ttm.CFO - $ttm.Capex
$ttm['CfoExFinancingPrepayments'] = $ttm.CFO - $ttm.FinancingPrepaymentSource
$ttm['FcfExFinancingPrepayments'] = $ttm.CfoExFinancingPrepayments - $ttm.Capex

# Segment inputs and direct controllable segment margins.
$segments = @{
    CloudSoftware = @{ Revenue2026=D '58530'; Revenue2025=D '49230'; Margin2026=D '34468'; Q1FY27Revenue=D '17157'; Q1FY27Margin=D '9358' }
    Hardware      = @{ Revenue2026=D '3084';  Revenue2025=D '2936';  Margin2026=D '2017';  Q1FY27Revenue=D '774';   Q1FY27Margin=D '452' }
    Services      = @{ Revenue2026=D '5743';  Revenue2025=D '5233';  Margin2026=D '1533';  Q1FY27Revenue=D '1414';  Q1FY27Margin=D '445' }
}

# Share inputs in millions except the preferred conversion terms.
$filedCommonOutstanding = D '3023.736'
$novemberCommonIssuance = D '86.206897'
$commonOutstanding = $filedCommonOutstanding + $novemberCommonIssuance
$employeePlanDilution = D '34'
$antiDilutiveAndContingentFiled = D '64'
$preferredShares = D '50000'
$preferredMinimumConversionPerPreferred = D '499.8126'
$preferredMaximumConversionPerPreferred = D '624.7657'
$preferredMinimumCommonMillions = ($preferredShares * $preferredMinimumConversionPerPreferred) / (D '1000000')
$preferredMaximumCommonMillions = ($preferredShares * $preferredMaximumConversionPerPreferred) / (D '1000000')
$baseDilutedMinimum = $commonOutstanding + $employeePlanDilution + $preferredMinimumCommonMillions
$baseDilutedMaximum = $commonOutstanding + $employeePlanDilution + $preferredMaximumCommonMillions
$potentialWithFiledExcludedMinimum = $commonOutstanding + $employeePlanDilution + $antiDilutiveAndContingentFiled
$potentialWithFiledExcludedMaximum = $potentialWithFiledExcludedMinimum + ($preferredMaximumCommonMillions - $preferredMinimumCommonMillions)

# Latest balance-sheet inputs.
$bookDebt = (D '7625') + (D '117712')
$cashAndMarketableSecurities = (D '36369') + (D '708')
$netDebt = $bookDebt - $cashAndMarketableSecurities
$operatingLeaseLiability = D '34621'
$novemberDebtIssuance = D '10000'
$novemberGrossEquityProceeds = D '10000'
$proFormaBookDebt = $bookDebt + $novemberDebtIssuance
$proFormaCash = $cashAndMarketableSecurities + $novemberDebtIssuance + $novemberGrossEquityProceeds
$proFormaNetDebt = $proFormaBookDebt - $proFormaCash

# One-off normalization markers; this is an illustrative bridge, not a forecast.
$ttmPretaxIncome = Ttm (D '19554') (D '3427') (D '5607')
$ttmRestructuringAndOther = Ttm (D '1838') (D '415') (D '94')
$ampereGain = D '2700'
$normalizedTaxRate = D '0.199'
$illustrativeNormalizedPretax = $ttmPretaxIncome + $ttmRestructuringAndOther - $ampereGain
$illustrativeNormalizedNetIncome = $illustrativeNormalizedPretax * ((D '1') - $normalizedTaxRate)

Write-Output "Known decimal check: 100 - 25 + 10 = $known"
Write-Output ""
Write-Output "TTM through 2026-08-31 (USD millions)"
foreach ($key in 'Revenue','OperatingIncome','NetIncome','Depreciation','Amortization','DnA','SBC','Capex','RnD','OtherPurchases','OrdinaryWcInvestment','AllWcInvestment','FinancingPrepaymentSource','CFO','FCF','CfoExFinancingPrepayments','FcfExFinancingPrepayments') {
    Write-Output ("{0}={1}" -f $key, $ttm[$key])
}
Write-Output ""
Write-Output "Ordinary working-capital investment by fiscal year (positive = cash use)"
foreach ($year in '2026','2025','2024') {
    Write-Output ("FY{0}={1}" -f $year, -(Sum-OrdinaryWcSource $wc[$year]))
}
Write-Output ""
Write-Output "FY2026 segment direct margins"
foreach ($name in 'CloudSoftware','Hardware','Services') {
    $s = $segments[$name]
    $marginPct = ($s.Margin2026 / $s.Revenue2026) * (D '100')
    Write-Output ("{0}: revenue={1}; margin={2}; margin_pct={3:N2}%" -f $name,$s.Revenue2026,$s.Margin2026,$marginPct)
}
$q1CloudSoftwareMarginPct = ($segments.CloudSoftware.Q1FY27Margin / $segments.CloudSoftware.Q1FY27Revenue) * (D '100')
Write-Output ("Q1FY27 CloudSoftware direct margin pct={0:N2}%" -f $q1CloudSoftwareMarginPct)
Write-Output ""
Write-Output "Latest capital structure (USD millions except share counts)"
Write-Output "BookDebt=$bookDebt"
Write-Output "CashAndMarketableSecurities=$cashAndMarketableSecurities"
Write-Output "NetDebt=$netDebt"
Write-Output "NetDebtPlusOperatingLeases=$($netDebt + $operatingLeaseLiability)"
Write-Output "ProFormaBookDebtAfterNovemberOffering=$proFormaBookDebt"
Write-Output "ProFormaCashAfterNovemberGrossProceedsBeforeFeesAndUses=$proFormaCash"
Write-Output "ProFormaNetDebtAfterNovemberGrossProceedsBeforeFeesAndUses=$proFormaNetDebt"
Write-Output "FiledCommonOutstandingMillions=$filedCommonOutstanding"
Write-Output "NovemberCommonIssuanceMillions=$novemberCommonIssuance"
Write-Output "CommonOutstandingMillions=$commonOutstanding"
Write-Output "PreferredMinimumCommonMillions=$preferredMinimumCommonMillions"
Write-Output "PreferredMaximumCommonMillions=$preferredMaximumCommonMillions"
Write-Output "BaseDilutedMillions=$baseDilutedMinimum to $baseDilutedMaximum"
Write-Output "PotentialIncludingFiledExcludedMillions=$potentialWithFiledExcludedMinimum to $potentialWithFiledExcludedMaximum"
Write-Output ""
Write-Output "Illustrative TTM normalization (USD millions; judgment)"
Write-Output "ReportedPretax=$ttmPretaxIncome"
Write-Output "AddRestructuringAndOther=$ttmRestructuringAndOther"
Write-Output "SubtractAmpereGain=$ampereGain"
Write-Output "NormalizedPretax=$illustrativeNormalizedPretax"
Write-Output "NormalizedNetAt19.9pct=$illustrativeNormalizedNetIncome"
