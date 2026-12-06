$ErrorActionPreference = 'Stop'

# FICO Forms 10-K FY2025 and FY2026, balance sheets/notes and cash flow statements.
$years = 2024, 2025, 2026
$debt = [decimal[]](2209.021,3055.691,5259.104)
$bookEquity = [decimal[]](-962.679,-1745.784,-3873.211)
$cash = [decimal[]](150.667,134.136,217.599)
$pretax = [decimal[]](642.025,802.595,1100.050)
$taxProvision = [decimal[]](129.214,150.649,265.083)
$cashTax = [decimal[]](133.716,162.089,226.367)
$ebit = [decimal[]](733.629,924.850,1265.694)
$litigation = [decimal]65
$operatingCash = [decimal]100
$normalizedTax = [decimal]0.26
$research = [decimal[]](209.307,188.347,171.940,159.950,146.758)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }
$capital = for ($i=0; $i -lt $years.Count; $i++) { $debt[$i] + $bookEquity[$i] - $cash[$i] + $operatingCash }
for ($i=0; $i -lt $years.Count; $i++) {
    'FY{0}, comparable book operating capital proxy {1:N3}; effective tax {2:P2}; paid tax / pretax {3:P2}' -f $years[$i],$capital[$i],($taxProvision[$i]/$pretax[$i]),($cashTax[$i]/$pretax[$i])
}
$fy25Average = ($capital[0]+$capital[1])/2
$fy26Average = ($capital[1]+$capital[2])/2
$nopat25 = $ebit[1]*(1-$normalizedTax)
$nopat26 = ($ebit[2]+$litigation)*(1-$normalizedTax)
$asset26 = $research[0] + $research[1]*[decimal]0.75 + $research[2]*[decimal]0.50 + $research[3]*[decimal]0.25
$asset25 = $research[1] + $research[2]*[decimal]0.75 + $research[3]*[decimal]0.50 + $research[4]*[decimal]0.25
$amort26 = ($research[1]+$research[2]+$research[3]+$research[4])/4
$adjustedReturn = ($nopat26 + ($research[0]-$amort26)*(1-$normalizedTax)) / ($fy26Average + ($asset26+$asset25)/2)
'FY25 comparable book ROIC {0:P2}; FY26 ex settlement {1:P2}; FY26 with 4-year illustrative R&D capitalization {2:P2}.' -f ($nopat25/$fy25Average),($nopat26/$fy26Average),$adjustedReturn
