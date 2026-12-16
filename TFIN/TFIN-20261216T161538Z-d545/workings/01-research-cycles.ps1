$ErrorActionPreference = 'Stop'

# ATA truck freight revenues and tons; Census QSS via FRED; Cass December 2025 annual changes.
$ataRevenue2019 = [decimal]791.7
$ataRevenue2020 = [decimal]732.3
$ataRevenue2023 = [decimal]1004
$ataRevenue2024 = [decimal]906
$ataRevenue2025 = [decimal]936.4
$ataTons2019 = [decimal]11.84
$ataTons2020 = [decimal]10.23
$ataTons2022 = [decimal]11.46
$ataTons2024 = [decimal]11.27
$saChanges2020 = [decimal]-15.2
$saChangesRecent = -2.4,-4.3,-2.3,-4.3,-0.6,1.0,-1.6
$saChanges2015 = -5.7,0.6,3.2,-1.3,-1.2,-0.5
$cassSpendChanges = -19,-11,-0.5
$cassLinehaulChanges = -10,-3.4
$cassRecovery2026 = [decimal]14
$pretax = 66.500,75.446,84.710,137.004,52.815,20.468,32.991
$netRevenue = 250.020,287.472,345.113,484.560,418.252,415.870,439.000
# Early bank-era figures in USD thousands, FY14–FY17. Triumph FY16 and FY17 Forms 10-K.
$earlyPretax = 30167,37554,33509,61098
$earlyNii = 80460,90651,112358,155684
$earlyFees = 24767,33297,20956,40656
$earlyGrossInterest = 87230,98760,124492,177224
$earlyDa = 4869,6122,6599,9202
$earlyCapex = 2745,2437,4325,7953
$earlyOtherAssets = -1525,1075,1197,1515
$earlyOtherLiabilities = -5201,186,-3097,4860
$earlyNetIncome = 19789,29133,20700,36220
$earlyLoans = 156946,252390,295315,586120
$earlySbc = 2690,3077,2367,1801
$earlyAcquisitions = 49482,127591,14479,-45315

function Get-Change($start, $end) { 100 * ([decimal]$end / [decimal]$start - 1) }
function Get-CompoundedChange($changes) {
    [decimal]$factor = 1
    foreach ($change in $changes) { $factor *= 1 + [decimal]$change / 100 }
    100 * ($factor - 1)
}
$margins = for ($i = 0; $i -lt $pretax.Count; $i++) { 100 * [decimal]$pretax[$i] / [decimal]$netRevenue[$i] }
'ATA nominal revenue changes: 2019–20 {0:N1}%, 2023–24 {1:N1}%, 2025 vs 2023 {2:N1}%' -f (Get-Change $ataRevenue2019 $ataRevenue2020),(Get-Change $ataRevenue2023 $ataRevenue2024),(Get-Change $ataRevenue2023 $ataRevenue2025)
'ATA tonnage: 2019–20 {0:N1}%, 2022–24 {1:N1}%' -f (Get-Change $ataTons2019 $ataTons2020),(Get-Change $ataTons2022 $ataTons2024)
'Census QSS seasonally adjusted: 2020 Q2 {0:N1}%, 2022 Q2–2024 Q1 {1:N1}%' -f $saChanges2020,(Get-CompoundedChange $saChangesRecent)
'Cass: spend drawdown {0:N1}%, linehaul drawdown {1:N1}%, 2026 spend if projection holds vs 2022 {2:N1}%' -f (Get-CompoundedChange $cassSpendChanges),(Get-CompoundedChange $cassLinehaulChanges),(Get-CompoundedChange ($cassSpendChanges + $cassRecovery2026))
'FY18, FY19, FY20, FY22, FY23, FY24, FY25 pretax margins (%) | ' + (($margins | ForEach-Object { '{0:N2}' -f $_ }) -join ' | ')
'Average 2018–20 {0:N2}%, average 2022–25 {1:N2}%, normalized FY20 example {2:N2}%, normalized FY25 example {3:N2}%' -f (($margins[0]+$margins[1]+$margins[2])/3),(($margins[3]+$margins[4]+$margins[5]+$margins[6])/4),(100 * [decimal]58.752 / [decimal]319.155),(100 * [decimal]15.501 / [decimal]423.010)
'2014 Q4 through 2016 Q2 Census SA revenue change: {0:N2}%' -f (Get-CompoundedChange $saChanges2015)
$earlyMargins = for ($i = 0; $i -lt $earlyPretax.Count; $i++) {
    [decimal]$net = $earlyNii[$i] + $earlyFees[$i]
    [decimal]$gross = $earlyGrossInterest[$i] + $earlyFees[$i]
    [decimal]$wc = -($earlyOtherAssets[$i] + $earlyOtherLiabilities[$i])
    100 * $earlyPretax[$i] / $net
    Write-Host ('{0}: gross {1:N3}, net {2:N3}, pretax {3:N3}, net income {4:N3}, D&A {5:N3}, capex {6:N3}, working capital {7:N3}, loans {8:N3}, SBC {9:N3}, acquisitions {10:N3}' -f (2014+$i),($gross/1000),($net/1000),([decimal]$earlyPretax[$i]/1000),([decimal]$earlyNetIncome[$i]/1000),([decimal]$earlyDa[$i]/1000),([decimal]$earlyCapex[$i]/1000),($wc/1000),([decimal]$earlyLoans[$i]/1000),([decimal]$earlySbc[$i]/1000),([decimal]$earlyAcquisitions[$i]/1000))
}
'Early cycle pretax margins FY14 {0:N2}%, FY15 {1:N2}%, FY16 {2:N2}%, average {3:N2}%' -f $earlyMargins[0],$earlyMargins[1],$earlyMargins[2],(($earlyMargins[0]+$earlyMargins[1]+$earlyMargins[2])/3)
