# CRH historical cycles and valuation-date financing bridge. All amounts in millions.
[decimal]$UsdPerEuro = 1.0733
$oldYears = @(
    [pscustomobject]@{ Year=2007; Revenue=20992; Ebit=2086; Net=1438; DAWithImpairments=774; Capex=1028; WorkingCapital=-261; SBC=23; Acquisitions=1858; DeferredAcquisition=107 }
    [pscustomobject]@{ Year=2008; Revenue=20887; Ebit=1841; Net=1262; DAWithImpairments=824; Capex=1039; WorkingCapital=57; SBC=24; Acquisitions=777; DeferredAcquisition=34 }
    [pscustomobject]@{ Year=2009; Revenue=17373; Ebit=955; Net=598; DAWithImpairments=848; Capex=532; WorkingCapital=-781; SBC=28; Acquisitions=174; DeferredAcquisition=37 }
    [pscustomobject]@{ Year=2010; Revenue=17173; Ebit=698; Net=439; DAWithImpairments=917; Capex=466; WorkingCapital=-156; SBC=19; Acquisitions=436; DeferredAcquisition=27 }
    [pscustomobject]@{ Year=2011; Revenue=18081; Ebit=871; Net=597; DAWithImpairments=785; Capex=576; WorkingCapital=168; SBC=21; Acquisitions=507; DeferredAcquisition=21 }
)
$nominalIndustryPeaks = @(60487.728,75902.897)
$nominalIndustryTroughs = @(34437.668,67796.180)
$realIndustryPeaks = @(139.659,103.719)
$realIndustryTroughs = @(79.595,88.044)
[decimal]$SeptemberDebt = 19624
[decimal]$SeptemberCash = 5108
[decimal]$BridgeDraw = 3250
[decimal]$CurrentDebtIncrease = 3883
[decimal]$NewTermLoan = 2500
[decimal]$AssumedArcosaDebt = 1000
[decimal]$TenderPrincipal = 960.551
[decimal]$NewNotesPrincipal = 4200
[decimal]$NewNotesNetProceeds = 4163.622
[decimal]$ApproximateDealEnterpriseValue = 8500
[decimal]$TenderPremiumApproximation = 48
if ([decimal]1000*$UsdPerEuro -ne [decimal]1073.3) { throw 'Currency check failed.' }
$oldYearMargins = foreach ($year in $oldYears) { [decimal]$year.Ebit/[decimal]$year.Revenue }
$sum = [decimal]0
foreach ($margin in $oldYearMargins) { $sum += $margin }
'Old cycle margins: 2007 {0:P2} | 2011 {1:P2} | cycle avg {2:P2} | worst 2010 {3:P2}' -f $oldYearMargins[0],$oldYearMargins[4],($sum/5),$oldYearMargins[3]
'Recent cycle margins: 2023 {0:P2} | 2024 {1:P2} | cycle avg {2:P2}' -f ([decimal]4186/34949),([decimal]4925/35572),(([decimal]4186/34949+[decimal]4925/35572)/2)
foreach ($year in $oldYears) {
    $usdAmounts = foreach ($prop in $year.PSObject.Properties) {
        if ($prop.Name -ne 'Year') { '{0:N0}' -f ([decimal]$prop.Value*$UsdPerEuro) }
    }
    '{0}: {1}' -f $year.Year,($usdAmounts -join ' | ')
}
for ($i=0; $i -lt $nominalIndustryPeaks.Length; $i++) {
    'Cycle {0}: nominal {1:P2}, real {2:P2}' -f ($i+1),([decimal]$nominalIndustryTroughs[$i]/[decimal]$nominalIndustryPeaks[$i]-1),([decimal]$realIndustryTroughs[$i]/[decimal]$realIndustryPeaks[$i]-1)
}
$netOtherShortDebt = $CurrentDebtIncrease-$BridgeDraw
$newDebt = $SeptemberDebt+$netOtherShortDebt+$NewTermLoan+$NewNotesPrincipal+$AssumedArcosaDebt-$TenderPrincipal
$illustrativeCash = $SeptemberCash-($ApproximateDealEnterpriseValue-$AssumedArcosaDebt-$BridgeDraw-$NewTermLoan)+$netOtherShortDebt+$NewNotesNetProceeds-$BridgeDraw-$TenderPrincipal-$TenderPremiumApproximation
'Illustrative closing/financing bridge: debt {0:N0}, cash {1:N0}, difference {2:N0} before finance leases and hedges' -f $newDebt,$illustrativeCash,($newDebt-$illustrativeCash)
'EBIT coverage 2025 / 2024 / 2023: {0:N2} / {1:N2} / {2:N2}' -f ([decimal]5440/810),([decimal]4925/612),([decimal]4186/376)
'Incremental adjusted NOPAT / incremental year-end invested capital: {0:P2}' -f (([decimal]4328-3496)/([decimal]39127-26407))
'Cash average price using rounded share disclosures, 2025 and 9M26 respectively: {0:C2} and {1:C2}' -f ([decimal]1181/11.7),([decimal]693/6.2)
