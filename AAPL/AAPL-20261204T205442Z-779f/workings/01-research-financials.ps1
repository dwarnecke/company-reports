$ErrorActionPreference = 'Stop'

# Filed inputs in USD millions, except common-share counts in millions.
$rows = @(
    @{Year=2017; Sales=229234; EBIT=61344; Net=48351; DA=10157; SBC=4840; Capex=12451; RnD=11581; AR=-2093; Vendor=-4254; Inventory=-2723; AP=8966; OtherAsset=-5318; OtherLiab=499; Acq=329; OtherInvest=124}
    @{Year=2018; Sales=265595; EBIT=70898; Net=59531; DA=10903; SBC=5340; Capex=13313; RnD=14236; AR=-5322; Vendor=-8010; Inventory=828; AP=9175; OtherAsset=-423; OtherLiab=38446; Acq=721; OtherInvest=745}
    @{Year=2019; Sales=260174; EBIT=63930; Net=55256; DA=12547; SBC=6068; Capex=10495; RnD=16217; AR=245; Vendor=2931; Inventory=-289; AP=-1923; OtherAsset=873; OtherLiab=-5325; Acq=624; OtherInvest=1078}
    @{Year=2020; Sales=274515; EBIT=66288; Net=57411; DA=11056; SBC=6829; Capex=7309; RnD=18752; AR=6917; Vendor=1553; Inventory=-127; AP=-4062; OtherAsset=-9588; OtherLiab=10997; Acq=1524; OtherInvest=791}
    @{Year=2021; Sales=365817; EBIT=108949; Net=94680; DA=11284; SBC=7906; Capex=11085; RnD=21914; AR=-10125; Vendor=-3903; Inventory=-2642; AP=12326; OtherAsset=-8042; OtherLiab=7475; Acq=$null; OtherInvest=385}
    @{Year=2022; Sales=394328; EBIT=119437; Net=99803; DA=11104; SBC=9038; Capex=10708; RnD=26251; AR=-1823; Vendor=-7520; Inventory=1484; AP=9448; OtherAsset=-6499; OtherLiab=6110; Acq=$null; OtherInvest=2086}
    @{Year=2023; Sales=383285; EBIT=114301; Net=96995; DA=11519; SBC=10833; Capex=10959; RnD=29915; AR=-1688; Vendor=1271; Inventory=-1618; AP=-1889; OtherAsset=-5684; OtherLiab=3031; Acq=$null; OtherInvest=1337}
    @{Year=2024; Sales=391035; EBIT=123216; Net=93736; DA=11445; SBC=11688; Capex=9447; RnD=31370; AR=-3788; Vendor=-1356; Inventory=-1046; AP=6020; OtherAsset=-11731; OtherLiab=15552; Acq=$null; OtherInvest=1308}
    @{Year=2025; Sales=416161; EBIT=133050; Net=112010; DA=11698; SBC=12863; Capex=12715; RnD=34550; AR=-6682; Vendor=-347; Inventory=1400; AP=902; OtherAsset=-9197; OtherLiab=-11076; Acq=$null; OtherInvest=1480}
    @{Year=2026; Sales=478834; EBIT=158063; Net=132175; DA=13423; SBC=13789; Capex=9041; RnD=45765; AR=-3994; Vendor=-6716; Inventory=-8905; AP=12171; OtherAsset=-21117; OtherLiab=13703; Acq=$null; OtherInvest=2389}
)
$stockBasicOct = [decimal]14532.182
$quarterBasic = [decimal]14570.195
$quarterDiluted = [decimal]14630.318
$annualDilutiveAwards = [decimal]58.371
$sharesStart = [decimal]15550.061
$sharesEnd = [decimal]14532.259
$repurchaseConsideration = [decimal[]]@(95.0, 89.3, 85.8)
$repurchaseShares = [decimal[]]@(499.372, 401.672, 296.699)
$cash = [decimal]36305
$shortSecurities = [decimal]20417
$longSecurities = [decimal]80213
$termCarrying = [decimal]78114
$commercialPaper = [decimal]1997
$termInterestNext12Months = [decimal]2400
$commercialPaperRate = [decimal]0.038
$stateAid2024 = [decimal]10246
$stateAid2025 = [decimal]486

function Get-CoreWorkingCapitalInvestment($row) {
    return -([decimal]$row.AR + [decimal]$row.Vendor + [decimal]$row.Inventory + [decimal]$row.AP)
}
$check = @{AR=-10;Vendor=-2;Inventory=-4;AP=12}
if ((Get-CoreWorkingCapitalInvestment $check) -ne 4) { throw 'Working capital check failed' }

$results = foreach ($row in $rows) {
    $core = Get-CoreWorkingCapitalInvestment $row
    [pscustomobject]@{
        FY=$row.Year
        Revenue=$row.Sales
        EBIT=$row.EBIT
        NetIncome=$row.Net
        DA=$row.DA
        Capex=$row.Capex
        CoreWC=$core
        BroadWC=$core-[decimal]$row.OtherAsset-[decimal]$row.OtherLiab
        SBC=$row.SBC
        RnD=$row.RnD
        Acquisitions=$row.Acq
        OtherInvesting=$row.OtherInvest
        OperatingMargin=[decimal]100*$row.EBIT/$row.Sales
    }
}
$results | Format-Table -AutoSize
foreach ($cycle in @(@(2017,2020),@(2021,2023))) {
    $period = $results | Where-Object { $_.FY -ge $cycle[0] -and $_.FY -le $cycle[1] }
    $marginSum = [decimal]0
    foreach ($year in $period) { $marginSum += $year.OperatingMargin }
    'Average FY{0}-FY{1} operating margin {2:N2}%' -f $cycle[0],$cycle[1],($marginSum/$period.Count)
}
$awards = $annualDilutiveAwards
if ($quarterDiluted -gt 0) { $awards = $quarterDiluted - $quarterBasic }
'Latest basic plus dilution proxy, millions: {0:N3}' -f ($stockBasicOct+$awards)
'Share count change FY23-FY26: {0:P2}' -f ($sharesEnd/$sharesStart-1)
for ($i=0; $i -lt $repurchaseShares.Count; $i++) {
    'FY{0} average purchase consideration per share: {1:C2}' -f (2024+$i),($repurchaseConsideration[$i]*1000/$repurchaseShares[$i])
}
'Gross liquidity, carrying debt and net cash incl. marketable securities in millions: {0:N0}, {1:N0}, {2:N0}' -f ($cash+$shortSecurities+$longSecurities),($termCarrying+$commercialPaper),($cash+$shortSecurities+$longSecurities-$termCarrying-$commercialPaper)
'FY26 EBIT / next 12 month modeled coupon: {0:N1}x' -f ([decimal]$rows[-1].EBIT/($termInterestNext12Months+$commercialPaper*$commercialPaperRate))
'FY24 and FY25 state-aid-adjusted net income in millions: {0:N0}, {1:N0}' -f ($rows[-3].Net+$stateAid2024),($rows[-2].Net-$stateAid2025)
'FY24-FY26 incremental operating margin: {0:P2}' -f ([decimal]($rows[-1].EBIT-$rows[-3].EBIT)/($rows[-1].Sales-$rows[-3].Sales))

