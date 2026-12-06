$ErrorActionPreference = 'Stop'

# META Stage 03 (Model). Monetary amounts are USD millions unless stated.
# Valuation date: 2026-11-14. Period t ends t years after that date.

function Dec([string]$x) {
    try { [decimal]::Parse($x, [Globalization.NumberStyles]::Number, [Globalization.CultureInfo]::InvariantCulture) }
    catch { throw "Decimal parse failed for '$x'." }
}
function Pct([decimal]$x) { '{0:N2}%' -f ($x * 100) }
function Num([decimal]$x) { '{0:N0}' -f $x }

# Known-answer test required by policy.
$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw 'Known-answer decimal test failed.' }

# Common constants.
$treasury10Y = Dec '0.0515'       # Treasury, 2026-11-13
$impliedERP = Dec '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10Y + $impliedERP
if ($r -ne (Dec '0.0956')) { throw 'Hurdle-rate checksum failed.' }

$shares = Dec '2642'              # diluted and committed, millions
$excessAssets = Dec '42449'
$forwardReceipt = Dec '28700'     # expected forward settlement proceeds; booked at P2 end

# September 30, 2026 operating balance sheet.
$totalAssets = Dec '478836'
$totalLiabilities = Dec '206450'
$balanceSheetDebt = Dec '83669'
$investedCapital0 = $totalAssets - $excessAssets - ($totalLiabilities - $balanceSheetDebt)
$L = $balanceSheetDebt / $investedCapital0

$operatingCash0 = Dec '40000'
$netPPE0 = Dec '253222'
$nwc0 = Dec '-20291'              # AR + prepaid - AP - accrued liabilities excluding current debt
$otherInvestedCapital0 = $investedCapital0 - $operatingCash0 - $netPPE0 - $nwc0

# Valuation-date opening debt for interest: Sep carrying debt plus $15bn USD notes
# and EUR notes translated at the filing's €1=$1.12 capitalization-table rate.
$openingDebt = $balanceSheetDebt + (Dec '15000') + (Dec '10080')

$interestRates = @('0.0505','0.0515','0.0525','0.0535','0.0545','0.0555','0.0565','0.0575','0.0585','0.0595') | ForEach-Object { Dec $_ }
$terminalInterestRate = Dec '0.0615'
$preferredDividends = @(
    (Dec '934.375'), (Dec '934.375'), (Dec '700.78125'), (Dec '0'), (Dec '0'),
    (Dec '0'), (Dec '0'), (Dec '0'), (Dec '0'), (Dec '0')
)

# Period-1 revenue construction. Period 1 starts 2026-11-15: 47/92 of Q4 2026,
# all of 2027 Q1-Q3, and 45/92 of Q4 2027. Q4 2026 uses guidance midpoint.
$q4_2026_mid = Dec '74500'
$restQ4_2026 = $q4_2026_mid * (Dec '47') / (Dec '92')
$period1Components = @(
    [pscustomobject]@{Id='O1'; Q1=Dec '77000'; Q2=Dec '80000'; Q3=Dec '82500'; Q4=((Dec '318000')-$restQ4_2026-(Dec '77000')-(Dec '80000')-(Dec '82500'))*(Dec '92')/(Dec '45')},
    [pscustomobject]@{Id='O2'; Q1=Dec '75500'; Q2=Dec '77500'; Q3=Dec '79000'; Q4=((Dec '310000')-$restQ4_2026-(Dec '75500')-(Dec '77500')-(Dec '79000'))*(Dec '92')/(Dec '45')},
    [pscustomobject]@{Id='O3'; Q1=Dec '74000'; Q2=Dec '75000'; Q3=Dec '76000'; Q4=((Dec '300000')-$restQ4_2026-(Dec '74000')-(Dec '75000')-(Dec '76000'))*(Dec '92')/(Dec '45')},
    [pscustomobject]@{Id='O4'; Q1=Dec '70000'; Q2=Dec '65000'; Q3=Dec '61000'; Q4=((Dec '265000')-$restQ4_2026-(Dec '70000')-(Dec '65000')-(Dec '61000'))*(Dec '92')/(Dec '45')},
    [pscustomobject]@{Id='O5'; Q1=Dec '72000'; Q2=Dec '69000'; Q3=Dec '66000'; Q4=((Dec '275000')-$restQ4_2026-(Dec '72000')-(Dec '69000')-(Dec '66000'))*(Dec '92')/(Dec '45')}
)

# Each scenario supplies reportable-segment revenue drivers, segment margins,
# reinvestment ratios, taxes and SBC (memorandum only; SBC remains an expense).
$scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='AI Platform'; Probability=Dec '0.18'; P1FoA=Dec '315000'; P1RL=Dec '3000'; G=Dec '0.03';
        DAP=@('0','0.03','0.03','0.025','0.025','0.02','0.02','0.015','0.015','0.015')|%{Dec $_};
        ARPP=@('0','0.11','0.09','0.075','0.055','0.05','0.04','0.04','0.035','0.03')|%{Dec $_};
        RLGrowth=@('0','0.50','0.45','0.40','0.35','0.30','0.25','0.20','0.15','0.10')|%{Dec $_};
        FoAMargin=@('0.41','0.42','0.43','0.44','0.44','0.44','0.43','0.42','0.41','0.40')|%{Dec $_};
        RLMargin=@('-5.00','-2.67','-1.23','-0.44','0','0.06','0.10','0.125','0.145','0.15')|%{Dec $_};
        Capex=@('0.48','0.42','0.34','0.28','0.24','0.21','0.19','0.18','0.175','0.17')|%{Dec $_};
        DA=@('0.12','0.15','0.17','0.18','0.18','0.17','0.16','0.15','0.14','0.13')|%{Dec $_};
        WC=@('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')|%{Dec $_};
        Other=@('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')|%{Dec $_};
        Tax=@('0.16','0.17','0.18','0.19','0.19','0.19','0.19','0.19','0.19','0.19')|%{Dec $_};
        SBC=@('0.11','0.105','0.10','0.095','0.09','0.085','0.08','0.08','0.08','0.08')|%{Dec $_};
        TermFoAMargin=Dec '0.40'; TermRLMargin=Dec '0.15'; TermCapex=Dec '0.165'; TermDA=Dec '0.13'; TermWC=Dec '0.01'; TermOther=Dec '0.02'; TermTax=Dec '0.19'; TermSBC=Dec '0.08'; EventYear=10
    },
    [pscustomobject]@{
        Id='O2'; Name='Ad Flywheel'; Probability=Dec '0.42'; P1FoA=Dec '308000'; P1RL=Dec '2000'; G=Dec '0.03';
        DAP=@('0','0.025','0.02','0.02','0.015','0.015','0.01','0.01','0.01','0.01')|%{Dec $_};
        ARPP=@('0','0.095','0.08','0.06','0.05','0.045','0.04','0.035','0.035','0.03')|%{Dec $_};
        RLGrowth=@('0','0.10','0.08','0.05','0.03','0.02','0.02','0.02','0.02','0.02')|%{Dec $_};
        FoAMargin=@('0.42','0.43','0.43','0.42','0.41','0.40','0.39','0.38','0.37','0.36')|%{Dec $_};
        RLMargin=@('-7.50','-5.91','-4.63','-3.61','-2.72','-1.91','-1.50','-1.10','-0.72','-0.35')|%{Dec $_};
        Capex=@('0.48','0.42','0.36','0.32','0.29','0.27','0.25','0.24','0.23','0.225')|%{Dec $_};
        DA=@('0.12','0.15','0.17','0.18','0.18','0.17','0.16','0.145','0.13','0.12')|%{Dec $_};
        WC=@('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')|%{Dec $_};
        Other=@('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')|%{Dec $_};
        Tax=@('0.16','0.17','0.18','0.19','0.19','0.19','0.19','0.19','0.19','0.19')|%{Dec $_};
        SBC=@('0.11','0.105','0.10','0.095','0.09','0.085','0.08','0.08','0.08','0.08')|%{Dec $_};
        TermFoAMargin=Dec '0.36'; TermRLMargin=Dec '0'; TermCapex=Dec '0.22'; TermDA=Dec '0.12'; TermWC=Dec '0.01'; TermOther=Dec '0.01'; TermTax=Dec '0.19'; TermSBC=Dec '0.08'; EventYear=10
    },
    [pscustomobject]@{
        Id='O3'; Name='Compute Treadmill'; Probability=Dec '0.27'; P1FoA=Dec '298000'; P1RL=Dec '2000'; G=Dec '0.025';
        DAP=@('0','0.02','0.015','0.01','0.01','0.005','0.005','0.005','0','0')|%{Dec $_};
        ARPP=@('0','0.06','0.05','0.04','0.035','0.035','0.033','0.03','0.03','0.028')|%{Dec $_};
        RLGrowth=@('0','0.05','0.04','0.03','0.02','0.02','0.01','0.01','0.01','0.01')|%{Dec $_};
        FoAMargin=@('0.41','0.40','0.39','0.37','0.35','0.33','0.32','0.31','0.30','0.29')|%{Dec $_};
        RLMargin=@('-7.50','-6.67','-5.95','-5.33','-4.80','-4.27','-3.81','-3.35','-2.90','-2.46')|%{Dec $_};
        Capex=@('0.50','0.48','0.45','0.42','0.39','0.36','0.34','0.32','0.30','0.29')|%{Dec $_};
        DA=@('0.12','0.15','0.18','0.20','0.21','0.21','0.20','0.18','0.16','0.14')|%{Dec $_};
        WC=@('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')|%{Dec $_};
        Other=@('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')|%{Dec $_};
        Tax=@('0.16','0.17','0.18','0.19','0.19','0.20','0.20','0.20','0.20','0.20')|%{Dec $_};
        SBC=@('0.11','0.11','0.105','0.10','0.10','0.095','0.09','0.09','0.09','0.09')|%{Dec $_};
        TermFoAMargin=Dec '0.29'; TermRLMargin=Dec '-2.46'; TermCapex=Dec '0.285'; TermDA=Dec '0.14'; TermWC=Dec '0.01'; TermOther=Dec '0.01'; TermTax=Dec '0.20'; TermSBC=Dec '0.09'; EventYear=10
    },
    [pscustomobject]@{
        Id='O4'; Name='Platform Contraction'; Probability=Dec '0.11'; P1FoA=Dec '263500'; P1RL=Dec '1500'; G=Dec '0.01';
        DAP=@('0','-0.02','-0.02','-0.015','-0.01','-0.005','0','0.005','0.005','0.005')|%{Dec $_};
        ARPP=@('0','-0.03','-0.02','-0.015','-0.01','0','0','0.005','0.01','0.015')|%{Dec $_};
        RLGrowth=@('0','-0.10','-0.10','-0.08','-0.05','0','0.01','0.01','0.01','0.01')|%{Dec $_};
        FoAMargin=@('0.35','0.30','0.25','0.22','0.20','0.18','0.17','0.16','0.15','0.14')|%{Dec $_};
        RLMargin=@('-10.00','-10.37','-9.88','-8.94','-7.53','-5.65','-4.66','-3.69','-2.74','-1.81')|%{Dec $_};
        Capex=@('0.48','0.45','0.40','0.35','0.30','0.28','0.26','0.25','0.25','0.25')|%{Dec $_};
        DA=@('0.12','0.16','0.19','0.20','0.20','0.18','0.17','0.16','0.15','0.14')|%{Dec $_};
        WC=@('0','0','0','0','0','0','0','0','0','0')|%{Dec $_};
        Other=@('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')|%{Dec $_};
        Tax=@('0.16','0.17','0.18','0.19','0.19','0.20','0.20','0.20','0.21','0.21')|%{Dec $_};
        SBC=@('0.11','0.11','0.11','0.105','0.105','0.10','0.10','0.10','0.10','0.10')|%{Dec $_};
        TermFoAMargin=Dec '0.14'; TermRLMargin=Dec '-1.81'; TermCapex=Dec '0.25'; TermDA=Dec '0.14'; TermWC=Dec '0'; TermOther=Dec '0.01'; TermTax=Dec '0.21'; TermSBC=Dec '0.10'; EventYear=10
    },
    [pscustomobject]@{
        Id='O5'; Name='Funding Rupture'; Probability=Dec '0.02'; P1FoA=Dec '273500'; P1RL=Dec '1500'; G=Dec '0';
        DAP=@('0','-0.10')|%{Dec $_}; ARPP=@('0','-0.11')|%{Dec $_}; RLGrowth=@('0','-0.20')|%{Dec $_};
        FoAMargin=@('0.30','0.10')|%{Dec $_}; RLMargin=@('-10.00','-10.00')|%{Dec $_};
        Capex=@('0.48','0.30')|%{Dec $_}; DA=@('0.12','0.16')|%{Dec $_}; WC=@('0','0')|%{Dec $_}; Other=@('0','0')|%{Dec $_};
        Tax=@('0.16','0.16')|%{Dec $_}; SBC=@('0.11','0.11')|%{Dec $_};
        TermFoAMargin=Dec '0'; TermRLMargin=Dec '0'; TermCapex=Dec '0'; TermDA=Dec '0'; TermWC=Dec '0'; TermOther=Dec '0'; TermTax=Dec '0'; TermSBC=Dec '0'; EventYear=2
    }
)

function Run-Scenario($s, [decimal]$discountRate, [bool]$zeroBorrowing=$false, [bool]$preFade=$false) {
    $foa = [decimal]0; $rl = [decimal]0
    $netPPE = $netPPE0; $nwc = $nwc0; $otherIC = $otherInvestedCapital0
    $debt = $openingDebt; $df = [decimal]1; $pvFlows = [decimal]0
    $rows = @()
    $periods = [int]$s.EventYear

    for ($i=0; $i -lt $periods; $i++) {
        $year = $i + 1
        $idx = $i
        if ($year -eq 1) {
            $foa = $s.P1FoA; $rl = $s.P1RL
        } else {
            $driverIdx = $idx
            if ($preFade -and $year -ge 7) { $driverIdx = 5 }
            $foa = $foa * (1 + $s.DAP[$driverIdx]) * (1 + $s.ARPP[$driverIdx])
            $rl = $rl * (1 + $s.RLGrowth[$driverIdx])
        }

        $ratioIdx = $idx
        if ($preFade -and $year -ge 7) { $ratioIdx = 5 }
        $revenue = $foa + $rl
        $foaEbit = $foa * $s.FoAMargin[$ratioIdx]
        $rlEbit = $rl * $s.RLMargin[$ratioIdx]
        $ebit = $foaEbit + $rlEbit
        $interest = $debt * $interestRates[$idx]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $s.Tax[$ratioIdx] } else { [decimal]0 }
        $preferred = $preferredDividends[$idx]
        $netIncomeCommon = $pretax - $tax - $preferred
        $da = $revenue * $s.DA[$ratioIdx]
        $capex = $revenue * $s.Capex[$ratioIdx]
        $wcInvestment = $revenue * $s.WC[$ratioIdx]
        $otherInvestment = $revenue * $s.Other[$ratioIdx]
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrowShare = if ($s.Id -eq 'O5' -or $zeroBorrowing) { [decimal]0 } else { $L }
        $netBorrowing = $borrowShare * $netInvestment
        $ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $sbc = $revenue * $s.SBC[$ratioIdx]

        $netPPE += ($capex - $da)
        $nwc += $wcInvestment
        $otherIC += $otherInvestment
        $investedCapital = $operatingCash0 + $netPPE + $nwc + $otherIC
        $openingDebtForRow = $debt
        $debt += $netBorrowing

        $df *= (1 + $discountRate)
        $pv = $ownerCash / $df
        $pvFlows += $pv
        $endDate = (Get-Date '2026-11-14').AddYears($year).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            Period=$year; EndDate=$endDate; FoA=$foa; RL=$rl; Revenue=$revenue; EBIT=$ebit; EBITMargin=$ebit/$revenue;
            Interest=$interest; Tax=$tax; NetIncome=$netIncomeCommon; SBC=$sbc; DA=$da; Capex=$capex; WC=$wcInvestment;
            Other=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
            NetPPE=$netPPE; NWC=$nwc; OtherIC=$otherIC; InvestedCapital=$investedCapital; Debt=$debt; PV=$pv
        }
    }

    $pvForward = if ($periods -ge 2) {
        $forwardDf = [decimal]1
        1..2 | ForEach-Object { $forwardDf *= (1 + $discountRate) }
        $forwardReceipt / $forwardDf
    } else { [decimal]0 }

    $pvTerminal = [decimal]0; $terminal = $null; $tv = [decimal]0
    if ($s.EventYear -eq 10) {
        $last = $rows[-1]
        $termFoAMargin = if ($preFade) { $s.FoAMargin[5] } else { $s.TermFoAMargin }
        $termRLMargin = if ($preFade) { $s.RLMargin[5] } else { $s.TermRLMargin }
        $termCapexRatio = if ($preFade) { $s.Capex[5] } else { $s.TermCapex }
        $termDARatio = if ($preFade) { $s.DA[5] } else { $s.TermDA }
        $termWCRatio = if ($preFade) { $s.WC[5] } else { $s.TermWC }
        $termOtherRatio = if ($preFade) { $s.Other[5] } else { $s.TermOther }
        $termTaxRate = if ($preFade) { $s.Tax[5] } else { $s.TermTax }
        $termSBC = if ($preFade) { $s.SBC[5] } else { $s.TermSBC }

        $termFoA = $last.FoA * (1 + $s.G)
        $termRL = $last.RL * (1 + $s.G)
        $termRevenue = $termFoA + $termRL
        $termEbit = $termFoA*$termFoAMargin + $termRL*$termRLMargin
        $termInterest = $last.Debt * $terminalInterestRate
        $termPretax = $termEbit - $termInterest
        $termTax = if ($termPretax -gt 0) { $termPretax*$termTaxRate } else { [decimal]0 }
        $termNI = $termPretax - $termTax
        $termDAAmount = $termRevenue*$termDARatio
        $termCapexAmount = $termRevenue*$termCapexRatio
        $termWCAmount = $termRevenue*$termWCRatio
        $termOtherAmount = $termRevenue*$termOtherRatio
        $termNetInvestment = $termCapexAmount-$termDAAmount+$termWCAmount+$termOtherAmount
        $termBorrowShare = if ($zeroBorrowing) { [decimal]0 } else { $L }
        $termNetBorrowing = $termBorrowShare*$termNetInvestment
        $termOwnerCash = $termNI+$termDAAmount-$termCapexAmount-$termWCAmount-$termOtherAmount+$termNetBorrowing
        $tv = $termOwnerCash / ($discountRate-$s.G)
        $pvTerminal = $tv / $df

        $ownerFundedNetInvestment = (1-$termBorrowShare)*$termNetInvestment
        $reinvestmentRate = if ($termNI -ne 0) { $ownerFundedNetInvestment/$termNI } else { [decimal]0 }
        $impliedReturn = if ($reinvestmentRate -ne 0) { $s.G/$reinvestmentRate } else { [decimal]0 }
        $balanceSheetReturn = if ($ownerFundedNetInvestment -ne 0) { ($termNI-$last.NetIncome)/$ownerFundedNetInvestment } else { [decimal]0 }
        $terminal = [pscustomobject]@{
            Revenue=$termRevenue; EBIT=$termEbit; EBITMargin=$termEbit/$termRevenue; Interest=$termInterest; Tax=$termTax;
            NetIncome=$termNI; SBC=$termRevenue*$termSBC; DA=$termDAAmount; Capex=$termCapexAmount; WC=$termWCAmount;
            Other=$termOtherAmount; NetInvestment=$termNetInvestment; NetBorrowing=$termNetBorrowing; OwnerCash=$termOwnerCash;
            ReinvestmentRate=$reinvestmentRate; ImpliedReturn=$impliedReturn; BalanceSheetReturn=$balanceSheetReturn; TV=$tv
        }
    }

    # O5 common recovery at the restructuring event is a stated zero judgment.
    $recovery = [decimal]0
    $unflooredEquity = $pvFlows + $pvTerminal + $excessAssets + $pvForward + $recovery
    $equityValue = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [pscustomobject]@{
        Scenario=$s; Rows=$rows; Terminal=$terminal; PVFlows=$pvFlows; PVTerminal=$pvTerminal; PVForward=$pvForward;
        UnflooredEquity=$unflooredEquity; EquityValue=$equityValue; PerShare=$equityValue/$shares; UnflooredPerShare=$unflooredEquity/$shares
    }
}

Write-Output ("Known-answer test: 100 / 4 = {0}" -f $known)
Write-Output ("r = {0} + {1} = {2}" -f (Pct $treasury10Y),(Pct $impliedERP),(Pct $r))
Write-Output ("Invested capital = {0}; L = {1} / {0} = {2}" -f (Num $investedCapital0),(Num $balanceSheetDebt),(Pct $L))
Write-Output ("Opening operating cash {0}; net PPE {1}; NWC {2}; other IC {3}; valuation-date debt for interest {4}" -f (Num $operatingCash0),(Num $netPPE0),(Num $nwc0),(Num $otherInvestedCapital0),(Num $openingDebt))
Write-Output 'Period-1 revenue construction: ID | rest of Q4 2026 | 2027 Q1 | Q2 | Q3 | first 45/92 of Q4 | P1 total | full Q4 2027 estimate'
foreach($c in $period1Components){
    $partialQ4=$c.Q4*(Dec '45')/(Dec '92')
    $p1Total=$restQ4_2026+$c.Q1+$c.Q2+$c.Q3+$partialQ4
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7}" -f $c.Id,(Num $restQ4_2026),(Num $c.Q1),(Num $c.Q2),(Num $c.Q3),(Num $partialQ4),(Num $p1Total),(Num $c.Q4))
}

$results = @()
foreach ($s in $scenarios) {
    $base = Run-Scenario $s $r $false $false
    $zero = Run-Scenario $s $r $true $false
    $lowRate = Run-Scenario $s ($r - (Dec '0.01')) $false $false
    $highRate = Run-Scenario $s ($r + (Dec '0.01')) $false $false
    $preFade = if ($s.EventYear -eq 10) { Run-Scenario $s $r $false $true } else { $null }
    $results += [pscustomobject]@{S=$s; Base=$base; Zero=$zero; Low=$lowRate; High=$highRate; PreFade=$preFade}

    Write-Output ''
    Write-Output ("{0} {1} operating and owner-cash schedule" -f $s.Id,$s.Name)
    Write-Output 'End | FoA rev | RL rev | Revenue | EBIT | EBIT% | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrow | Owner cash | IC | Debt | PV owner cash'
    foreach ($row in $base.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17}" -f $row.EndDate,(Num $row.FoA),(Num $row.RL),(Num $row.Revenue),(Num $row.EBIT),(Pct $row.EBITMargin),(Num $row.Interest),(Num $row.Tax),(Num $row.NetIncome),(Num $row.DA),(Num $row.Capex),(Num $row.WC),(Num $row.Other),(Num $row.NetBorrowing),(Num $row.OwnerCash),(Num $row.InvestedCapital),(Num $row.Debt),(Num $row.PV))
    }
    Write-Output 'Operating balance sheet: End | operating cash | net PPE | operating NWC | other operating IC | total IC | debt'
    foreach ($row in $base.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $row.EndDate,(Num $operatingCash0),(Num $row.NetPPE),(Num $row.NWC),(Num $row.OtherIC),(Num $row.InvestedCapital),(Num $row.Debt))
    }
    if ($base.Terminal) {
        $t=$base.Terminal
        Write-Output ("Terminal P11 | revenue {0}; EBIT margin {1}; NI {2}; D&A {3}; capex {4}; WC {5}; other {6}; net investment {7}; net borrowing {8}; owner cash {9}; TV at P10 {10}" -f (Num $t.Revenue),(Pct $t.EBITMargin),(Num $t.NetIncome),(Num $t.DA),(Num $t.Capex),(Num $t.WC),(Num $t.Other),(Num $t.NetInvestment),(Num $t.NetBorrowing),(Num $t.OwnerCash),(Num $t.TV))
        Write-Output ("Terminal equity reinvestment rate {0}; implied g/reinvestment return {1}; balance-sheet incremental return {2}" -f (Pct $t.ReinvestmentRate),(Pct $t.ImpliedReturn),(Pct $t.BalanceSheetReturn))
    }
    $preFadeText = if ($preFade) { '{0:N2}' -f $preFade.PerShare } else { 'n/a' }
    Write-Output ("PV forecast {0}; PV terminal {1}; PV forward {2}; excess assets {3}; unfloored equity {4}; unfloored/share {5:N2}; value/share {6:N2}; zero-borrow unfloored/share {7:N2}; zero-borrow/share {8:N2}; r-100bp {9:N2}; r+100bp {10:N2}; pre-fade-ratios/share {11}" -f (Num $base.PVFlows),(Num $base.PVTerminal),(Num $base.PVForward),(Num $excessAssets),(Num $base.UnflooredEquity),$base.UnflooredPerShare,$base.PerShare,$zero.UnflooredPerShare,$zero.PerShare,$lowRate.PerShare,$highRate.PerShare,$preFadeText)
}

$probSum=[decimal]0; $weighted=[decimal]0; $weightedZero=[decimal]0; $weightedLow=[decimal]0; $weightedHigh=[decimal]0
foreach($x in $results){$probSum+=$x.S.Probability;$weighted+=$x.S.Probability*$x.Base.PerShare;$weightedZero+=$x.S.Probability*$x.Zero.PerShare;$weightedLow+=$x.S.Probability*$x.Low.PerShare;$weightedHigh+=$x.S.Probability*$x.High.PerShare}
if($probSum-ne[decimal]1){throw "Probabilities sum to $probSum"}
$reportedCommonReturn = (Dec '75249') / ($investedCapital0-$balanceSheetDebt)
Write-Output ''
Write-Output ("Probability checksum {0}; weighted scenario value/share {1:N2}; weighted zero-borrow/share {2:N2}; weighted r-100bp {3:N2}; weighted r+100bp {4:N2}; reported TTM NI / opening common operating capital {5}" -f (Pct $probSum),$weighted,$weightedZero,$weightedLow,$weightedHigh,(Pct $reportedCommonReturn))
