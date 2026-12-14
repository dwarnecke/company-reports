# Source inputs in USD billions or pairs billions except Crocs revenue and EBIT in USD millions.
# India Exim Global Footwear Scenario Figure 2.2; BEA footwear PCE and price index;
# APICCAPS World Footwear Yearbooks; Crocs SEC annual reports.
$exportValues = @(@('2020','139.4','119.9','144.1'),@('2023','168.9','158.3','167.5'),@('2023 non-leather','105.9','96.0','101.7'))
$us2020Pce = @([decimal]91.872,[decimal]81.417)
$us2020Prices = @([decimal]100.032,[decimal]97.574)
$crocsAnnual = [ordered]@{
    '2007' = @('847.350','237.767')
    '2008' = @('721.589','-188.282')
    '2009' = @('645.767','-51.184')
    '2010' = @('789.695','81.035')
    '2019' = @('1230.593','128.649')
    '2020' = @('1385.951','214.124')
    '2021' = @('2313.416','683.064')
    '2022' = @('3554.985','850.756')
    '2023' = @('3962.347','1036.783')
    '2024' = @('4102.108','1021.911')
}
$cycles = @(@('2007','2008','2009'),@('2019','2020','2021'),@('2022','2023','2024'))
$cycleCashInputs = [ordered]@{
    '2019' = @('-15.015','-48.156','-4.012','6.032','13.265')
    '2020' = @('-47.045','-13.462','5.007','23.229','22.358')
    '2021' = @('-35.063','-43.063','-6.212','34.868','38.448')
    '2022' = @('-56.766','-91.614','-14.435','41.701','38.629')
}
$usShoeRetailSales = @([decimal]36.900920,[decimal]36.821440)
$usShoeRetailGrossProfit = @([decimal]18.046881,[decimal]15.440060)

foreach ($s in $exportValues) {
    '{0} exports peak to trough {1:P1}, recovery period relative to peak {2:P1}' -f $s[0],([decimal]$s[2] / [decimal]$s[1] - 1),([decimal]$s[3] / [decimal]$s[1] - 1)
}
'2020 US retail PCE nominal {0:P1}, price {1:P1}, real-volume proxy {2:P1}' -f ($us2020Pce[1] / $us2020Pce[0] - 1),($us2020Prices[1] / $us2020Prices[0] - 1),(($us2020Pce[1] / $us2020Pce[0]) / ($us2020Prices[1] / $us2020Prices[0]) - 1)
foreach ($year in $crocsAnnual.Keys) {
    '{0} Crocs operating margin {1:P2}' -f $year,([decimal]$crocsAnnual[$year][1] / [decimal]$crocsAnnual[$year][0])
}
foreach ($years in $cycles) {
    $sumOfMargins = [decimal]0
    foreach ($year in $years) { $sumOfMargins += [decimal]$crocsAnnual[$year][1] / [decimal]$crocsAnnual[$year][0] }
    '{0} through {1}, average annual Crocs operating margin {2:P2}' -f $years[0],$years[-1],($sumOfMargins / $years.Count)
}
foreach ($year in $cycleCashInputs.Keys) {
    $investment = [decimal]0
    foreach ($item in $cycleCashInputs[$year]) { $investment -= [decimal]$item }
    '{0} working-capital investment {1:N3}' -f $year,$investment
}
'US shoe store gross margin 2022 {0:P1}, 2023 {1:P1}; sales change {2:P2}' -f ($usShoeRetailGrossProfit[0]/$usShoeRetailSales[0]),($usShoeRetailGrossProfit[1]/$usShoeRetailSales[1]),($usShoeRetailSales[1]/$usShoeRetailSales[0]-1)
