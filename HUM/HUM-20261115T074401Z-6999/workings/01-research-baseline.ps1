# Humana (HUM) research-stage baseline calculations.
# Monetary inputs are USD millions unless stated otherwise.
# Sources: Humana 2025 Form 10-K; 2026 Q3 Form 10-Q; 2023 Form 10-K.
# All calculations use [decimal] arithmetic.

$ErrorActionPreference = 'Stop'

function D([object]$Value) { return [decimal]$Value }
function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round([decimal]100 * $Numerator / $Denominator, 3)
}
function Show-Line([string]$Name, [decimal]$FY, [decimal]$CYTD, [decimal]$PYTD) {
    $TTM = $FY + $CYTD - $PYTD
    '{0,-28} FY25={1,10:N0}  9M26={2,10:N0}  9M25={3,10:N0}  TTM={4,10:N0}' -f $Name,$FY,$CYTD,$PYTD,$TTM
}

# TTM bridge: FY2025 + 9M2026 - 9M2025.
$TTM = [ordered]@{
    Revenue = @((D 129664),(D 121670),(D 97149))
    NetIncomeAttributable = @((D 1188),(D 2042),(D 1984))
    DepreciationAndAmortization = @((D 824),(D 569),(D 630))
    CapexReported = @((D 546),(D 390),(D 344))
}

# Working-capital cash-flow components. Positive values are cash sources.
$WC_FY25 = @((D -570),(D -2173),(D -472),(D 1322),(D 96),(D 0))
$WC_9M26 = @((D 439),(D -1274),(D 3160),(D 221),(D -86),(D 17))
$WC_9M25 = @((D 16),(D -1374),(D -351),(D 1317),(D 5),(D 27))
$WCSource_FY25 = ($WC_FY25 | Measure-Object -Sum).Sum
$WCSource_9M26 = ($WC_9M26 | Measure-Object -Sum).Sum
$WCSource_9M25 = ($WC_9M25 | Measure-Object -Sum).Sum
$WCInvestment_FY25 = -$WCSource_FY25
$WCInvestment_9M26 = -$WCSource_9M26
$WCInvestment_9M25 = -$WCSource_9M25
$WCInvestment_TTM = $WCInvestment_FY25 + $WCInvestment_9M26 - $WCInvestment_9M25

# Net borrowing is debt proceeds less principal repayments only, per the owner-cash
# policy. Debt-issuance costs are financing fees, not principal repayments. 9M26
# also includes the $100m FHLB advance carried in accrued liabilities.
$NetBorrow_FY25 = (D 1481) - (D 948)
$NetBorrow_9M26 = (D 990) - (D 281) + (D 100)
$NetBorrow_9M25 = (D 1481) - (D 771)
$NetBorrow_TTM = $NetBorrow_FY25 + $NetBorrow_9M26 - $NetBorrow_9M25

# Reported capex bridge mixes annual gross purchases with interim net purchases.
# The alternative below puts FY25 on a net basis by deducting $23m sale proceeds.
$CapexTTM_Reported = (D 546) + (D 390) - (D 344)
$CapexTTM_LikeForLikeNet = ((D 546) - (D 23)) + (D 390) - (D 344)

# Five-year operating history.
$History = @(
    [pscustomobject]@{Year=2021;Revenue=D 83064;NetIncome=D 2933;OperatingIncome=D 3148;DA=D 713;Capex=D 1342;WCInvestment=D 516;SBC=D 180;BenefitExpense=D 69199;Premiums=D 79822;Equity=D 13728},
    [pscustomobject]@{Year=2022;Revenue=D 92870;NetIncome=D 2806;OperatingIncome=D 3800;DA=D 845;Capex=D 1137;WCInvestment=D -604;SBC=D 216;BenefitExpense=D 75690;Premiums=D 87712;Equity=D 15311},
    [pscustomobject]@{Year=2023;Revenue=D 106374;NetIncome=D 2489;OperatingIncome=D 4013;DA=D 917;Capex=D 1004;WCInvestment=D -194;SBC=D 175;BenefitExpense=D 88394;Premiums=D 101294;Equity=D 16318},
    [pscustomobject]@{Year=2024;Revenue=D 117761;NetIncome=D 1207;OperatingIncome=D 2562;DA=D 968;Capex=D 575;WCInvestment=D -262;SBC=D 207;BenefitExpense=D 100664;Premiums=D 112042;Equity=D 16375},
    [pscustomobject]@{Year=2025;Revenue=D 129664;NetIncome=D 1188;OperatingIncome=D 2704;DA=D 824;Capex=D 546;WCInvestment=D 1797;SBC=D 241;BenefitExpense=D 111043;Premiums=D 123052;Equity=D 17657}
)

# TTM non-recurring items: FY25 + 9M26 - 9M25; positive means expense, negative gain.
$OneOffs = [ordered]@{
    PutCallValuation = @((D 513),(D -181),(D 460))
    ValueCreation = @((D 449),(D 179),(D 320))
    Impairment = @((D 253),(D 24),(D 32))
    LossOnSale = @((D 67),(D 0),(D 63))
    LitigationSettlement = @((D 15),(D 0),(D 15))
}

# September 30, 2026 carrying values by contractual due year.
$DebtByYear = [ordered]@{
    2027=D 949; 2028=D 989; 2029=D 864; 2030=D 498; 2031=D 1458;
    2032=D 485; 2033=D 707; 2034=D 774; 2035=D 693; 2038=D 240;
    2042=D 343; 2044=D 652; 2047=D 362; 2049=D 478; 2053=D 672;
    2054=D 911; 2055=D 443; 2056=D 986
}
$DebtTotal = ($DebtByYear.Values | Measure-Object -Sum).Sum
$FHLBAdvanceInAccruedLiabilities = D 100
$InterestBearingDebtLikeTotal = $DebtTotal + $FHLBAdvanceInAccruedLiabilities
# Updated contractual principal maturities: FY25 schedule, less disclosed 9M26
# repurchases by due year, plus the new $1bn 2056 subordinated notes.
$PrincipalMaturities = [ordered]@{
    2027=(D 1031)-(D 44)-(D 37)
    2028=D 993
    2029=(D 979)-(D 61)-(D 50)
    2030=D 500
    'Thereafter'=(D 8996)-(D 108)+(D 1000)
}
$PrincipalTotal = ($PrincipalMaturities.Values | Measure-Object -Sum).Sum
$ParentCashAndShortInvestments = D 528
$MinimumParentLiquidity = D 500
$ExcessCashJudgment = $ParentCashAndShortInvestments - $MinimumParentLiquidity
$NetDebtUsingExcessCashOnly = $InterestBearingDebtLikeTotal - $ExcessCashJudgment

# Latest annual segment inputs. Revenue is external revenue; operating income is the filing measure.
$Segments = @(
    [pscustomobject]@{Segment='Insurance';Rev25=D 123842;Rev24=D 113070;Op25=D 1664;Op24=D 1289;TotalRev25=D 124563;TotalRev24=D 113764},
    [pscustomobject]@{Segment='CenterWell';Rev25=D 4816;Rev24=D 3465;Op25=D 1339;Op24=D 1329;TotalRev25=D 22473;TotalRev24=D 19936},
    [pscustomobject]@{Segment='Eliminations/Corporate';Rev25=D 0;Rev24=D 0;Op25=D -299;Op24=D -56;TotalRev25=D -17372;TotalRev24=D -15939}
)

# Five-year cash allocation, FY2021-FY2025.
$Acquisitions5Y = (D 4187)+(D 337)+(D 233)+(D 89)+(D 81)
$Capex5Y = ($History.Capex | Measure-Object -Sum).Sum
$Buybacks5Y = (D 79)+(D 2096)+(D 1573)+(D 817)+(D 151)
$Dividends5Y = (D 354)+(D 392)+(D 431)+(D 431)+(D 430)

# Mechanical owner-cash bridge before any earnings normalization or other identified reinvestment.
$TTMRevenue = $TTM.Revenue[0] + $TTM.Revenue[1] - $TTM.Revenue[2]
$TTMNI = $TTM.NetIncomeAttributable[0] + $TTM.NetIncomeAttributable[1] - $TTM.NetIncomeAttributable[2]
$TTMDA = $TTM.DepreciationAndAmortization[0] + $TTM.DepreciationAndAmortization[1] - $TTM.DepreciationAndAmortization[2]
$MechanicalOwnerCash = $TTMNI + $TTMDA - $CapexTTM_Reported - $WCInvestment_TTM + $NetBorrow_TTM

'TTM BASELINE (USD millions)'
foreach ($Key in $TTM.Keys) { Show-Line $Key $TTM[$Key][0] $TTM[$Key][1] $TTM[$Key][2] }
Show-Line 'Working-capital investment' $WCInvestment_FY25 $WCInvestment_9M26 $WCInvestment_9M25
Show-Line 'Net borrowing' $NetBorrow_FY25 $NetBorrow_9M26 $NetBorrow_9M25
'Reported capex TTM={0:N0}; like-for-like net capex TTM={1:N0}' -f $CapexTTM_Reported,$CapexTTM_LikeForLikeNet
'Mechanical unnormalized owner cash={0:N0} (= NI {1:N0} + D&A {2:N0} - capex {3:N0} - WC investment {4:N0} + net borrowing {5:N0})' -f $MechanicalOwnerCash,$TTMNI,$TTMDA,$CapexTTM_Reported,$WCInvestment_TTM,$NetBorrow_TTM
''

'FIVE-YEAR HISTORY AND RATIOS'
'Year  Revenue  NI margin  Op margin  Capex/rev  D&A/rev  WC inv/rev  SBC/rev  Benefit/premium  ROE'
for ($i=0; $i -lt $History.Count; $i++) {
    $H=$History[$i]
    $ROE = if ($i -eq 0) { $null } else { Pct $H.NetIncome (($History[$i-1].Equity+$H.Equity)/(D 2)) }
    $ROEText = if ($null -eq $ROE) { 'n/a' } else { '{0:N3}%' -f $ROE }
    '{0} {1,8:N0} {2,9:N3}% {3,9:N3}% {4,10:N3}% {5,8:N3}% {6,10:N3}% {7,8:N3}% {8,15:N3}% {9,9}' -f $H.Year,$H.Revenue,(Pct $H.NetIncome $H.Revenue),(Pct $H.OperatingIncome $H.Revenue),(Pct $H.Capex $H.Revenue),(Pct $H.DA $H.Revenue),(Pct $H.WCInvestment $H.Revenue),(Pct $H.SBC $H.Revenue),(Pct $H.BenefitExpense $H.Premiums),$ROEText
}
''

'TTM ONE-OFFS (positive=expense, negative=gain)'
$OneOffTotal = D 0
foreach ($Key in $OneOffs.Keys) {
    $V=$OneOffs[$Key]; $Result=$V[0]+$V[1]-$V[2]; $OneOffTotal += $Result
    '{0,-25} FY25={1,5:N0} 9M26={2,5:N0} 9M25={3,5:N0} TTM={4,5:N0}' -f $Key,$V[0],$V[1],$V[2],$Result
}
'Total TTM pre-tax charge={0:N0}' -f $OneOffTotal
''

'DEBT AND EXCESS-ASSET JUDGMENT'
'Carrying value by due year:'
foreach ($Entry in $DebtByYear.GetEnumerator()) { '{0}: {1:N0}' -f $Entry.Key,$Entry.Value }
'Updated contractual principal maturities:'
foreach ($Entry in $PrincipalMaturities.GetEnumerator()) { '{0}: {1:N0}' -f $Entry.Key,$Entry.Value }
'Contractual principal total={0:N0}' -f $PrincipalTotal
'Debt carrying value={0:N0}; FHLB advance in accrued liabilities={1:N0}; interest-bearing debt-like total={2:N0}; parent cash/ST investments={3:N0}; minimum parent liquidity judgment={4:N0}; excess cash={5:N0}; net debt-like={6:N0}' -f $DebtTotal,$FHLBAdvanceInAccruedLiabilities,$InterestBearingDebtLikeTotal,$ParentCashAndShortInvestments,$MinimumParentLiquidity,$ExcessCashJudgment,$NetDebtUsingExcessCashOnly
''

'SEGMENTS'
foreach ($S in $Segments) {
    '{0,-24} Ext rev 2025={1,8:N0} 2024={2,8:N0}; op income 2025={3,6:N0} 2024={4,6:N0}; total rev 2025={5,8:N0} 2024={6,8:N0}' -f $S.Segment,$S.Rev25,$S.Rev24,$S.Op25,$S.Op24,$S.TotalRev25,$S.TotalRev24
}
'Insurance 2025 operating margin on external revenue={0:N3}%' -f (Pct (D 1664) (D 123842))
'CenterWell 2025 operating margin on total segment revenue={0:N3}%' -f (Pct (D 1339) (D 22473))
'CenterWell 2025 intersegment share of total revenue={0:N3}%' -f (Pct ((D 22473)-(D 4816)) (D 22473))
''

'CAPITAL ALLOCATION FY2021-FY2025'
'Acquisitions={0:N0}; capex={1:N0}; buybacks={2:N0}; dividends={3:N0}' -f $Acquisitions5Y,$Capex5Y,$Buybacks5Y,$Dividends5Y
''

'SHARE COUNT CROSS-CHECK'
$YTDImpliedBasic = (D 2042)/(D 16.99)
$YTDImpliedDiluted = (D 2042)/(D 16.84)
'Cover shares 2026-09-30=120.103250m; reported 9M26 weighted basic=120.164m and diluted=121.205m; management FY26 diluted-count guidance=121.0m.'
'EPS-implied cross-check basic={0:N3}m diluted={1:N3}m (approximate because EPS is rounded).' -f $YTDImpliedBasic,$YTDImpliedDiluted
''

'UNIT AND MARKET CROSS-CHECKS'
$ClinicPatients2025 = (D 111400)+(D 304900)
$ClinicPatientsSep26 = (D 142100)+(D 379400)
'Clinic-attached patients/center (excluding IPA patients): 2025={0:N1}; Sep-2026={1:N1}' -f ($ClinicPatients2025/(D 350)),($ClinicPatientsSep26/(D 399))
'2025 MA enrollment shares using CMS 34.9m average enrollment denominator: United={0:N2}%; Humana={1:N2}%; CVS/Aetna={2:N2}%; Centene={3:N2}%.' -f (Pct (D 8.4) (D 34.9)),(Pct (D 5.8177) (D 34.9)),(Pct (D 4.267) (D 34.9)),(Pct (D 1.0) (D 34.9))
