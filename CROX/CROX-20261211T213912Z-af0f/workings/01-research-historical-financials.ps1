# Source inputs extend the historical financial series, in USD millions.
# Crocs 2009, 2010, 2021 and 2023 Forms 10-K, consolidated operations and cash flows.
$history = [ordered]@{
    '2007' = @{ Financials = @('847.350','237.767','168.228','20.949','57.379','21.683','28.916'); WorkingCapital = @('-83.948','-154.378','-10.912','27.149','79.174') }
    '2008' = @{ Financials = @('721.589','-188.282','-185.076','37.450','55.559','18.976','18.636'); WorkingCapital = @('111.318','16.395','-4.342','-60.168','11.553') }
    '2009' = @{ Financials = @('645.767','-51.184','-42.078','36.671','20.054','31.434','6.973'); WorkingCapital = @('-13.251','44.828','-13.914','-17.387','-19.304') }
    '2010' = @{ Financials = @('789.695','81.035','67.726','37.059','31.257','7.109','13.848'); WorkingCapital = @('-13.165','-27.908','2.230','12.689','20.344') }
    '2019' = @{ Financials = @('1230.593','128.649','119.497','24.213','36.576','14.412','0'); WorkingCapital = @('-15.015','-48.156','-4.012','6.032','13.265') }
    '2020' = @{ Financials = @('1385.951','214.124','312.861','27.619','42.033','16.361','0'); WorkingCapital = @('-47.045','-13.462','5.007','23.229','22.358') }
    '2021' = @{ Financials = @('2313.416','683.064','725.694','31.976','55.916','38.122','0'); WorkingCapital = @('-35.063','-43.063','-6.212','34.868','38.448') }
    '2022' = @{ Financials = @('3554.985','850.756','540.159','39.229','104.190','31.303','2046.881'); WorkingCapital = @('-56.766','-91.614','-14.435','41.701','38.629') }
}
$usFootwearSpend2007 = [decimal]61.232
$usFootwearSpend2009 = [decimal]58.921
$usFootwearPrice2007 = [decimal]89.423
$usFootwearPrice2009 = [decimal]92.733

'Year | Sales | EBIT | Net income | D&A | Capex | SBC | Separately reported acquisition or intangible spending | Working-capital investment'
foreach ($year in $history.Keys) {
    $investment = [decimal]0
    foreach ($inputLine in $history[$year].WorkingCapital) { $investment -= [decimal]$inputLine }
    '{0} | {1} | {2:N3}' -f $year,($history[$year].Financials -join ' | '),$investment
}
'Global financial crisis U.S. nominal {0:P1}, price {1:P1}, volume proxy {2:P1}' -f ($usFootwearSpend2009 / $usFootwearSpend2007 - 1),($usFootwearPrice2009 / $usFootwearPrice2007 - 1),(($usFootwearSpend2009 / $usFootwearSpend2007) / ($usFootwearPrice2009 / $usFootwearPrice2007) - 1)

