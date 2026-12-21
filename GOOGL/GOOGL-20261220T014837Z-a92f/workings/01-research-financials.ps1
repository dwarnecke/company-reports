$ErrorActionPreference = 'Stop'

# Alphabet 2025 Form 10-K Item 8 and September 2026 Form 10-Q Part I Item 1.
# Values in USD millions, except the separate share and foreign-currency inputs.
$financials = @(
    [pscustomobject]@{ Period='FY2023'; Revenue=307394; OperatingIncome=84293; NetIncome=73795; Depreciation=11946; Capex=32251; SBC=22460; Acquisitions=495; OCF=101746; Repurchases=61504; AR=-7833; Inventory=0; OtherAssets=-2143; AP=664; Accrued=3937; RevenueShare=482; DeferredRevenue=525; SecurityGains=-823; InterestExpense=308; InterestCapitalized=181 },
    [pscustomobject]@{ Period='FY2024'; Revenue=350018; OperatingIncome=112390; NetIncome=100118; Depreciation=15311; Capex=52535; SBC=22785; Acquisitions=2931; OCF=125299; Repurchases=62222; AR=-5891; Inventory=0; OtherAssets=-1397; AP=359; Accrued=-1161; RevenueShare=1059; DeferredRevenue=1043; SecurityGains=2671; InterestExpense=268; InterestCapitalized=194 },
    [pscustomobject]@{ Period='FY2025'; Revenue=402836; OperatingIncome=129039; NetIncome=132170; Depreciation=21136; Capex=91447; SBC=24953; Acquisitions=1592; OCF=164713; Repurchases=45709; AR=-8779; Inventory=0; OtherAssets=-4542; AP=907; Accrued=12939; RevenueShare=899; DeferredRevenue=2420; SecurityGains=24620; InterestExpense=736; InterestCapitalized=447 },
    [pscustomobject]@{ Period='9M2025'; Revenue=289007; OperatingIncome=93105; NetIncome=97715; Depreciation=15096; Capex=63596; SBC=17882; Acquisitions=1425; OCF=112311; Repurchases=39810; AR=-3582; Inventory=-1154; OtherAssets=-2906; AP=-771; Accrued=6299; RevenueShare=0; DeferredRevenue=1317; SecurityGains=22266; InterestExpense=438; InterestCapitalized=301 },
    [pscustomobject]@{ Period='9M2026'; Revenue=357269; OperatingIncome=121042; NetIncome=201239; Depreciation=21955; Capex=131953; SBC=23338; Acquisitions=34103; OCF=127149; Repurchases=0; AR=-10821; Inventory=-10959; OtherAssets=-17757; AP=1925; Accrued=-860; RevenueShare=0; DeferredRevenue=3340; SecurityGains=126755; InterestExpense=2778; InterestCapitalized=1000 }
)
$cashFlowWorkingCapitalFields = 'AR','Inventory','OtherAssets','AP','Accrued','RevenueShare','DeferredRevenue'
$basicSharesMillions = @(5888, 827, 5579)
$incrementalAwardSharesMillions = 112
$depositarySharesMillions = 385
$depositaryPerPreferred = 20
$conversionMin = @(2.252, 2.274)
$conversionMax = @(2.816, 2.842)
$cashAndMarketableMillions = 265098
$marketableEquityMillions = 90400
$faceDebtMillions = 127485
$fxPerEuro = @{ USD=1.0704; CAD=1.5453; HKD=8.3868; SGD=1.3933; GBP=0.83648; CHF=0.9293; JPY=172.87; AUD=1.6548 }
$euroIssueMillions = 6000
$canadianIssueMillions = 6000
$hongKongIssueMillions = 16000
$singaporeIssueMillions = 2280
$waymoDebtMillions = 5000
$unusedRevolverMillions = 10000
$euDmaFineEURMillions = 890
$euAdTechFineEURMillions = 2950
$operatingAssetInputs = @(
    [pscustomobject]@{ Period='FY2022'; TotalAssets=365264; CashAndMarketables=113762; NonmarketableSecurities=30492; EBIT=74842; EffectiveTax=0.16 },
    [pscustomobject]@{ Period='FY2023'; TotalAssets=402392; CashAndMarketables=110916; NonmarketableSecurities=31008; EBIT=84293; EffectiveTax=0.139 },
    [pscustomobject]@{ Period='FY2024'; TotalAssets=450256; CashAndMarketables=95657; NonmarketableSecurities=37982; EBIT=112390; EffectiveTax=0.164 },
    [pscustomobject]@{ Period='FY2025'; TotalAssets=595281; CashAndMarketables=126843; NonmarketableSecurities=68687; EBIT=129039; EffectiveTax=0.168 }
)
$priorSeptemberNonfinancialAssets = 536469-98496-63800
$currentSeptemberNonfinancialAssets = 1003312-265098-135230
$ttmTaxExpense = 26656-21994+47281
$ttmPretaxIncome = 158826-119709+248520
$grossJulyToSeptemberInterestMillions = 967+405
$amortizationNineMonths2026 = 920
$rndExpense = @{ FY2023=45427; FY2024=49326; FY2025=61087; NineMonths2025=42515; NineMonths2026=55891 }
$fy2025MaturitiesMillions = @{ '2027'=1000; '2028'=2676; '2029'=1764; '2030'=5500 }
$nearTermAdditions = @(
    [pscustomobject]@{ Year='2028'; Currency='USD'; Principal=2000 },
    [pscustomobject]@{ Year='2028'; Currency='EUR'; Principal=1500 },
    [pscustomobject]@{ Year='2028'; Currency='HKD'; Principal=7500 },
    [pscustomobject]@{ Year='2028'; Currency='SGD'; Principal=370 },
    [pscustomobject]@{ Year='2029'; Currency='USD'; Principal=5000 },
    [pscustomobject]@{ Year='2029'; Currency='CAD'; Principal=2000 },
    [pscustomobject]@{ Year='2029'; Currency='GBP'; Principal=750 },
    [pscustomobject]@{ Year='2029'; Currency='CHF'; Principal=905 },
    [pscustomobject]@{ Year='2029'; Currency='JPY'; Principal=135500 },
    [pscustomobject]@{ Year='2029'; Currency='AUD'; Principal=1250 },
    [pscustomobject]@{ Year='2030'; Currency='EUR'; Principal=1250+1500 }
)

$annual2025 = $financials[2]
$priorNineMonths = $financials[3]
$currentNineMonths = $financials[4]
$trailing = [ordered]@{ Period='TTM Sep 2026' }
foreach ($property in $annual2025.PSObject.Properties) {
    if ($property.Name -ne 'Period') {
        $name = $property.Name
        $trailing[$name] = $annual2025.$name - $priorNineMonths.$name + $currentNineMonths.$name
    }
}
$trailing = [pscustomobject]$trailing

$financials + $trailing | ForEach-Object {
    $row = $_
    $workingCapitalCash = ($cashFlowWorkingCapitalFields | ForEach-Object { $row.$_ } | Measure-Object -Sum).Sum
    [pscustomobject]@{
        Period=$row.Period; Revenue=$row.Revenue; OperatingIncome=$row.OperatingIncome; NetIncome=$row.NetIncome
        Depreciation=$row.Depreciation; Capex=$row.Capex; SBC=$row.SBC; WorkingCapitalInvestment=-$workingCapitalCash
        Acquisitions=$row.Acquisitions; SecurityGains=$row.SecurityGains; OCF=$row.OCF; CashFCF=$row.OCF-$row.Capex
        Repurchases=$row.Repurchases; OperatingMargin=[math]::Round(100*$row.OperatingIncome/$row.Revenue,2)
        InterestExpense=$row.InterestExpense; GrossInterest=$row.InterestExpense+$row.InterestCapitalized
    }
} | Format-List

$basic = ($basicSharesMillions | Measure-Object -Sum).Sum
$preferredPerSeries = $depositarySharesMillions / $depositaryPerPreferred / 2
$preferredMin = $preferredPerSeries * ($conversionMin | Measure-Object -Sum).Sum
$preferredMax = $preferredPerSeries * ($conversionMax | Measure-Object -Sum).Sum
$preferredMid = ($preferredMin + $preferredMax) / 2
$postQuarterParentDebt = $fxPerEuro.USD*($euroIssueMillions + $canadianIssueMillions/$fxPerEuro.CAD + $hongKongIssueMillions/$fxPerEuro.HKD + $singaporeIssueMillions/$fxPerEuro.SGD)

[pscustomobject]@{
    BasicSharesMillions=$basic
    AwardDilutionMillions=$incrementalAwardSharesMillions
    PreferredMinMillions=$preferredMin
    PreferredMaxMillions=$preferredMax
    PointInTimeDilutedProxyMillions=$basic+$incrementalAwardSharesMillions+$preferredMid
    CashAndDebtSecuritiesMillions=$cashAndMarketableMillions-$marketableEquityMillions
    SeptemberDebtFaceMillions=$faceDebtMillions
    NovemberParentIssuesMillions=$postQuarterParentDebt
    ConsolidatedFaceDebtKnownIssuesMillions=$faceDebtMillions+$postQuarterParentDebt+$waymoDebtMillions
    UndrawnRevolverMillions=$unusedRevolverMillions
    TTMEBITNetInterestCoverage=[math]::Round($trailing.OperatingIncome/$trailing.InterestExpense,1)
    TTMEBITGrossInterestCoverage=[math]::Round($trailing.OperatingIncome/($trailing.InterestExpense+$trailing.InterestCapitalized),1)
    Q3GrossInterestRunRateCoverage=[math]::Round($trailing.OperatingIncome/(4*$grossJulyToSeptemberInterestMillions),1)
    TTMKnownPPEAndIntangibleAmortizationMillions=$trailing.Depreciation+$amortizationNineMonths2026
    DmaFineUSDMillions=$euDmaFineEURMillions*$fxPerEuro.USD
    AdTechFineUSDMillions=$euAdTechFineEURMillions*$fxPerEuro.USD
    TTMResearchAndDevelopmentMillions=$rndExpense.FY2025-$rndExpense.NineMonths2025+$rndExpense.NineMonths2026
    TTMAfterTaxOperatingReturnOnNonfinancialAssetsPct=[math]::Round(100*$trailing.OperatingIncome*(1-$ttmTaxExpense/$ttmPretaxIncome)/(($priorSeptemberNonfinancialAssets+$currentSeptemberNonfinancialAssets)/2),1)
} | Format-List

$operatingAssets = @($operatingAssetInputs | Select-Object *, @{Name='NonfinancialAssetMillions';Expression={$_.TotalAssets-$_.CashAndMarketables-$_.NonmarketableSecurities}})
$returnsOnAssets = for ($i=1; $i -lt $operatingAssets.Count; $i++) {
    $end = $operatingAssets[$i]
    $begin = $operatingAssets[$i-1]
    $mean = ($end.NonfinancialAssetMillions+$begin.NonfinancialAssetMillions)/2
    $afterTaxReturn = if ($end.EBIT) { [math]::Round(100*$end.EBIT*(1-$end.EffectiveTax)/$mean,1) }
    [pscustomobject]@{ Period=$end.Period; NonfinancialAssetMillions=$end.NonfinancialAssetMillions; MeanNonfinancialAssetMillions=$mean; AfterTaxOperatingReturnPct=$afterTaxReturn }
}
$returnsOnAssets | Format-Table

$maturityFloors = foreach ($year in ($fy2025MaturitiesMillions.Keys | Sort-Object)) {
    $floor = $fy2025MaturitiesMillions[$year]
    foreach ($addition in ($nearTermAdditions | Where-Object Year -eq $year)) {
        $unitsPerEuro = if ($addition.Currency -eq 'EUR') { 1 } else { $fxPerEuro[$addition.Currency] }
        $floor += $addition.Principal*$fxPerEuro.USD/$unitsPerEuro
    }
    [pscustomobject]@{ Year=$year; KnownPrincipalFloorMillions=[math]::Round($floor,1) }
}
$maturityFloors | Format-Table
