$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Broadcom model-stage DCF. All dollar amounts are USD millions; shares are millions.
# Sourced constants
$ValuationDate = [datetime]'2026-11-12'
$Treasury10Y = [decimal]'0.0510'
$ImpliedERP = [decimal]'0.0441'
$R = $Treasury10Y + $ImpliedERP
$Shares = [decimal]'4894.629865'
$ExcessAssets = [decimal]'13975'
$LatestCarryingDebt = [decimal]'59419'
$LatestEquity = [decimal]'99690'
$OpeningInvestedCapital = $LatestCarryingDebt + $LatestEquity - $ExcessAssets
$L = $LatestCarryingDebt / $OpeningInvestedCapital
$OpeningDebtAtValuation = [decimal]'59419' # Latest reported carrying debt; the unreported Aug. 3-Nov. 12 stub is not treated as a future cash flow
$OpeningNWC = [decimal]'12205' # AR + inventory + other current assets - AP - employee comp - contract liabilities - other operating current liabilities
$HistoricalNormalizedTax = [decimal]'0.17'
$TTMOperatingIncome = [decimal]'42814'
$HistoricalROIC = ($TTMOperatingIncome * ([decimal]1 - $HistoricalNormalizedTax)) / $OpeningInvestedCapital

# Period-1 comparison inputs, annualized from Broadcom's Q3 FY2026 filing/call.
$Q3AnnualRevenue = [decimal]29591 * [decimal]4
$Q3AnnualGAAPMargin = [decimal]15955 / [decimal]29591
$Q3NormalizedOpMargin = ([decimal]15955 + [decimal]12 + [decimal]103) / [decimal]29591
$Q3AnnualCapex = [decimal]532 * [decimal]4
$Q3AnnualDA = ([decimal]2042 + [decimal]171) * [decimal]4
$Q3EffectiveTax = [decimal]2187 / [decimal]15275
$Q4AnnualRevenueGuidance = [decimal]34800 * [decimal]4
$Q4NonGAAPMarginGuidance = [decimal]'0.66'
$Q4AnnualCapexGuidance = [decimal]1400 * [decimal]4
$Q4NonGAAPTaxGuidance = [decimal]'0.16'
$FY27DerivedTotalTarget = [decimal]115000 + [decimal]17200 + [decimal]34800

# Calculation control. A small known test is printed before the schedules.
$KnownTest = [decimal]10 / [decimal]4

function DecArray([string[]]$items) {
    $result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

function Fmt([decimal]$value, [int]$digits = 1) {
    return $value.ToString("N$digits", [System.Globalization.CultureInfo]::InvariantCulture)
}

function Pct([decimal]$value, [int]$digits = 1) {
    return ($value * [decimal]100).ToString("N$digits", [System.Globalization.CultureInfo]::InvariantCulture) + '%'
}

$Outcomes = [ordered]@{}
$Outcomes['O1'] = [ordered]@{
    Name='Platform renewal'; Probability=[decimal]'0.30'; G=[decimal]'0.040'
    AI=DecArray @('115000','230000','280000','320000','350000','370000','385000','400000','415000','430000')
    NonAI=DecArray @('17500','18000','18500','19000','19500','20000','20500','21000','21500','22000')
    Software=DecArray @('35000','37000','39000','41000','43000','45000','47000','49000','51000','53000')
    OpMargin=DecArray @('0.50','0.48','0.47','0.47','0.47','0.47','0.465','0.46','0.46','0.46')
    Tax=DecArray @('0.17','0.18','0.19','0.20','0.20','0.20','0.20','0.20','0.20','0.20')
    DAPct=DecArray @('0.055','0.045','0.040','0.037','0.035','0.033','0.032','0.032','0.032','0.032')
    CapexPct=DecArray @('0.040','0.040','0.038','0.036','0.035','0.034','0.033','0.032','0.032','0.032')
    NWCPct=DecArray @('0.150','0.160','0.150','0.140','0.135','0.130','0.125','0.120','0.120','0.120')
    OtherPct=DecArray @('0.120','0.100','0.080','0.070','0.065','0.060','0.060','0.060','0.060','0.060')
    SBCPct=DecArray @('0.080','0.070','0.065','0.060','0.055','0.052','0.050','0.050','0.050','0.050')
    InterestRate=DecArray @('0.052','0.053','0.054','0.055','0.055','0.055','0.055','0.055','0.055','0.055')
}
$Outcomes['O2'] = [ordered]@{
    Name='Contract harvest'; Probability=[decimal]'0.36'; G=[decimal]'0.025'
    AI=DecArray @('105000','205000','220000','210000','195000','180000','170000','168000','169000','173000')
    NonAI=DecArray @('17500','18000','18500','19000','19500','20000','20500','21000','21500','22000')
    Software=DecArray @('35000','36000','36500','37000','37500','38000','38500','39000','39500','40000')
    OpMargin=DecArray @('0.50','0.48','0.47','0.46','0.44','0.42','0.40','0.40','0.40','0.40')
    Tax=DecArray @('0.17','0.18','0.19','0.20','0.20','0.20','0.20','0.20','0.20','0.20')
    DAPct=DecArray @('0.058','0.047','0.040','0.037','0.034','0.032','0.030','0.030','0.030','0.030')
    CapexPct=DecArray @('0.038','0.035','0.032','0.030','0.028','0.028','0.029','0.030','0.030','0.030')
    NWCPct=DecArray @('0.150','0.155','0.140','0.120','0.110','0.105','0.105','0.110','0.115','0.120')
    OtherPct=DecArray @('0.100','0.080','0.050','0.020','0.000','-0.010','-0.010','0.000','0.020','0.040')
    SBCPct=DecArray @('0.080','0.070','0.065','0.060','0.058','0.057','0.056','0.055','0.055','0.055')
    InterestRate=DecArray @('0.052','0.053','0.054','0.055','0.055','0.055','0.055','0.055','0.055','0.055')
}
$Outcomes['O3'] = [ordered]@{
    Name='Deployment deferral'; Probability=[decimal]'0.21'; G=[decimal]'0.025'
    AI=DecArray @('82500','140000','195000','225000','220000','210000','202000','200000','204000','210000')
    NonAI=DecArray @('17000','17500','18000','18500','19000','19500','20000','20500','21000','21500')
    Software=DecArray @('33000','34000','35000','36000','37000','38000','39000','40000','41000','42000')
    OpMargin=DecArray @('0.35','0.40','0.47','0.48','0.47','0.45','0.43','0.42','0.41','0.41')
    Tax=DecArray @('0.17','0.18','0.19','0.20','0.20','0.20','0.20','0.20','0.20','0.20')
    DAPct=DecArray @('0.067','0.055','0.045','0.040','0.037','0.035','0.033','0.032','0.032','0.032')
    CapexPct=DecArray @('0.035','0.040','0.040','0.038','0.035','0.033','0.032','0.032','0.032','0.032')
    NWCPct=DecArray @('0.220','0.230','0.200','0.170','0.150','0.140','0.130','0.125','0.120','0.120')
    OtherPct=DecArray @('0.150','0.120','0.080','0.060','0.040','0.030','0.020','0.020','0.030','0.040')
    SBCPct=DecArray @('0.090','0.080','0.070','0.065','0.060','0.058','0.056','0.055','0.055','0.055')
    InterestRate=DecArray @('0.052','0.053','0.054','0.055','0.055','0.055','0.055','0.055','0.055','0.055')
}
$Outcomes['O4'] = [ordered]@{
    Name='Contract impairment'; Probability=[decimal]'0.10'; G=[decimal]'0.020'
    AI=DecArray @('60000','70000','80000','85000','90000','95000','100000','105000','110000','114000')
    NonAI=DecArray @('16500','16000','16000','16500','17000','17500','18000','18500','19000','19500')
    Software=DecArray @('30000','28000','27000','27000','27500','28000','28500','29000','29500','30000')
    OpMargin=DecArray @('-0.05','0.10','0.25','0.30','0.32','0.33','0.34','0.35','0.35','0.35')
    Tax=DecArray @('0.00','0.10','0.18','0.20','0.20','0.20','0.20','0.20','0.20','0.20')
    DAPct=DecArray @('0.083','0.075','0.065','0.055','0.048','0.042','0.038','0.035','0.032','0.030')
    CapexPct=DecArray @('0.020','0.020','0.025','0.027','0.028','0.029','0.030','0.030','0.030','0.030')
    NWCPct=DecArray @('0.165','0.180','0.180','0.160','0.150','0.140','0.130','0.125','0.120','0.120')
    OtherPct=DecArray @('0.200','0.150','0.080','0.060','0.050','0.040','0.040','0.040','0.050','0.060')
    SBCPct=DecArray @('0.100','0.095','0.085','0.080','0.075','0.070','0.065','0.060','0.060','0.060')
    InterestRate=DecArray @('0.080','0.090','0.080','0.070','0.065','0.060','0.057','0.055','0.055','0.055')
}

function Run-Schedule($outcome, [decimal]$discountRate, [bool]$zeroBorrowing) {
    $rows = @()
    $debt = $OpeningDebtAtValuation
    $ic = $OpeningInvestedCapital
    $nwc = $OpeningNWC
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $total = $outcome.AI[$i] + $outcome.NonAI[$i] + $outcome.Software[$i]
        $ebit = $total * $outcome.OpMargin[$i]
        $interest = $debt * $outcome.InterestRate[$i]
        $ebt = $ebit - $interest
        if ($ebt -gt 0) { $tax = $ebt * $outcome.Tax[$i] } else { $tax = [decimal]0 }
        $netIncome = $ebt - $tax
        $da = $total * $outcome.DAPct[$i]
        $capex = $total * $outcome.CapexPct[$i]
        $nwcEnd = $total * $outcome.NWCPct[$i]
        $wcInvestment = $nwcEnd - $nwc
        $other = $total * $outcome.OtherPct[$i]
        $netInvestment = $capex - $da + $wcInvestment + $other
        if ($zeroBorrowing) { $netBorrowing = [decimal]0 } else { $netBorrowing = $L * $netInvestment }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $debtEnd = $debt + $netBorrowing
        $icEnd = $ic + $netInvestment
        $factor = $factor * ([decimal]1 + $discountRate)
        $pv = $ownerCash / $factor
        $pvExplicit += $pv
        $nopat = $ebit * ([decimal]1 - $outcome.Tax[$i])
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            AI=$outcome.AI[$i]; NonAI=$outcome.NonAI[$i]; Software=$outcome.Software[$i]; Total=$total
            OpMargin=$outcome.OpMargin[$i]; EBIT=$ebit; Interest=$interest; TaxRate=$outcome.Tax[$i]; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; NWCEnd=$nwcEnd; WCInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=($ownerCash/$total); SBC=($total*$outcome.SBCPct[$i])
            ICOpen=$ic; ICEnd=$icEnd; DebtOpen=$debt; DebtEnd=$debtEnd; OperatingEquity=($icEnd-$debtEnd); NOPAT=$nopat; DiscountFactor=$factor; PV=$pv
        }
        $debt = $debtEnd; $ic = $icEnd; $nwc = $nwcEnd
    }
    return [pscustomobject]@{ Rows=$rows; PVExplicit=$pvExplicit }
}

function Get-Terminal($outcome, $schedule, [decimal]$discountRate, [bool]$zeroBorrowing, [bool]$preFade) {
    $last = $schedule.Rows[9]
    if ($preFade) { $j = 2 } else { $j = 9 }
    $revenue11 = $last.Total * ([decimal]1 + $outcome.G)
    $ebit11 = $revenue11 * $outcome.OpMargin[$j]
    $interest11 = $(if ($zeroBorrowing) { $OpeningDebtAtValuation } else { $last.DebtEnd }) * $outcome.InterestRate[$j]
    $ebt11 = $ebit11 - $interest11
    if ($ebt11 -gt 0) { $tax11 = $ebt11 * $outcome.Tax[$j] } else { $tax11 = [decimal]0 }
    $netIncome11 = $ebt11 - $tax11
    $da11 = $revenue11 * $outcome.DAPct[$j]
    $capex11 = $revenue11 * $outcome.CapexPct[$j]
    # Holding a WC ratio means the terminal investment is the ratio times incremental revenue.
    $wcInvestment11 = ($revenue11 - $last.Total) * $outcome.NWCPct[$j]
    $other11 = $revenue11 * $outcome.OtherPct[$j]
    $netInvestment11 = $capex11 - $da11 + $wcInvestment11 + $other11
    if ($zeroBorrowing) { $netBorrowing11 = [decimal]0 } else { $netBorrowing11 = $L * $netInvestment11 }
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $wcInvestment11 - $other11 + $netBorrowing11
    $tv = $ownerCash11 / ($discountRate - $outcome.G)
    $pvTV = $tv / $last.DiscountFactor
    $nopat11 = $ebit11 * ([decimal]1 - $outcome.Tax[$j])
    if ($nopat11 -ne 0) { $reinvestmentRate = $netInvestment11 / $nopat11 } else { $reinvestmentRate = [decimal]0 }
    if ($reinvestmentRate -ne 0) { $impliedRONIC = $outcome.G / $reinvestmentRate } else { $impliedRONIC = [decimal]0 }
    if ($netInvestment11 -ne 0) { $incrementalRONIC = ($nopat11 - $last.NOPAT) / $netInvestment11 } else { $incrementalRONIC = [decimal]0 }
    $ic11 = $last.ICEnd + $netInvestment11
    $terminalROIC = $nopat11 / $ic11
    return [pscustomobject]@{
        Revenue=$revenue11; OpMargin=$outcome.OpMargin[$j]; EBIT=$ebit11; TaxRate=$outcome.Tax[$j]; NOPAT=$nopat11
        NetIncome=$netIncome11; DA=$da11; Capex=$capex11; WCInvestment=$wcInvestment11; Other=$other11
        NetInvestment=$netInvestment11; NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11; TV=$tv; PVTV=$pvTV
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC; IncrementalRONIC=$incrementalRONIC; TerminalROIC=$terminalROIC; IC=$ic11
    }
}

function Value-Outcome($outcome, [decimal]$discountRate, [bool]$zeroBorrowing, [bool]$preFade) {
    $schedule = Run-Schedule $outcome $discountRate $zeroBorrowing
    $terminal = Get-Terminal $outcome $schedule $discountRate $zeroBorrowing $preFade
    $equityPV = $schedule.PVExplicit + $terminal.PVTV + $ExcessAssets
    $perShare = $equityPV / $Shares
    return [pscustomobject]@{ Schedule=$schedule; Terminal=$terminal; EquityPV=$equityPV; PerShare=$perShare }
}

$Results = [ordered]@{}
foreach ($id in $Outcomes.Keys) {
    $o = $Outcomes[$id]
    $base = Value-Outcome $o $R $false $false
    $noBorrow = Value-Outcome $o $R $true $false
    $preFade = Value-Outcome $o $R $false $true
    $lowRate = Value-Outcome $o ($R-[decimal]'0.01') $false $false
    $highRate = Value-Outcome $o ($R+[decimal]'0.01') $false $false
    $Results[$id] = [pscustomobject]@{ Base=$base; NoBorrow=$noBorrow; PreFade=$preFade; LowRate=$lowRate; HighRate=$highRate }
}

# O5: restructuring mechanism rather than a going-concern schedule.
$O5Revenue = [decimal]'90000'
$O5EBIT = $O5Revenue * [decimal]'-0.20'
$O5Interest = $OpeningDebtAtValuation * [decimal]'0.09'
$O5NetIncome = $O5EBIT - $O5Interest # no tax benefit assumed
$O5DA = $O5Revenue * [decimal]'0.08'
$O5Capex = $O5Revenue * [decimal]'0.01'
$O5WC = $O5Revenue * [decimal]'0.05'
$O5Other = $O5Revenue * [decimal]'0.50'
$O5OwnerCash = $O5NetIncome + $O5DA - $O5Capex - $O5WC - $O5Other
$O5Recovery = [decimal]0
$O5UnflooredEquity = ($O5OwnerCash / ([decimal]1+$R)) + $ExcessAssets + $O5Recovery
$O5UnflooredPerShare = $O5UnflooredEquity / $Shares
$O5PerShare = [decimal]0

"KNOWN TEST: 10 / 4 = $KnownTest"
"RATE: $Treasury10Y + $ImpliedERP = $R"
"INVESTED CAPITAL: $LatestCarryingDebt + $LatestEquity - $ExcessAssets = $OpeningInvestedCapital"
"L: $LatestCarryingDebt / $OpeningInvestedCapital = $L"
"HISTORICAL NORMALIZED ROIC: $HistoricalROIC"
"P1 BENCHMARKS: Q3 annual revenue=$Q3AnnualRevenue; GAAP margin=$Q3AnnualGAAPMargin; normalized margin=$Q3NormalizedOpMargin; capex=$Q3AnnualCapex; DA=$Q3AnnualDA; tax=$Q3EffectiveTax"
"P1 GUIDANCE: Q4 annual revenue=$Q4AnnualRevenueGuidance; non-GAAP margin=$Q4NonGAAPMarginGuidance; capex=$Q4AnnualCapexGuidance; non-GAAP tax=$Q4NonGAAPTaxGuidance; derived FY27 total target=$FY27DerivedTotalTarget"

foreach ($id in $Outcomes.Keys) {
    $o = $Outcomes[$id]; $res = $Results[$id]
    "`n## $id $($o.Name)"
    "Period|End|AI|Non-AI semi|Software|Revenue|Op margin|EBIT|Interest|Tax|Net income|D&A|Capex|WC inv.|Other reinv.|Net borrowing|Owner cash|OCF margin|IC end|Debt end|SBC memo|PV"
    "---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:"
    foreach ($row in $res.Base.Schedule.Rows) {
        "$($row.Period)|$($row.EndDate)|$(Fmt $row.AI)|$(Fmt $row.NonAI)|$(Fmt $row.Software)|$(Fmt $row.Total)|$(Pct $row.OpMargin)|$(Fmt $row.EBIT)|$(Fmt $row.Interest)|$(Fmt $row.Tax)|$(Fmt $row.NetIncome)|$(Fmt $row.DA)|$(Fmt $row.Capex)|$(Fmt $row.WCInvestment)|$(Fmt $row.Other)|$(Fmt $row.NetBorrowing)|$(Fmt $row.OwnerCash)|$(Pct $row.OwnerCashMargin)|$(Fmt $row.ICEnd)|$(Fmt $row.DebtEnd)|$(Fmt $row.SBC)|$(Fmt $row.PV)"
    }
    $t=$res.Base.Terminal
    "TERMINAL|P11|Revenue=$(Fmt $t.Revenue)|Margin=$(Pct $t.OpMargin)|NI=$(Fmt $t.NetIncome)|DA=$(Fmt $t.DA)|Capex=$(Fmt $t.Capex)|WC=$(Fmt $t.WCInvestment)|Other=$(Fmt $t.Other)|NetInv=$(Fmt $t.NetInvestment)|Borrow=$(Fmt $t.NetBorrowing)|OCF=$(Fmt $t.OwnerCash)|ReinvRate=$(Pct $t.ReinvestmentRate)|RONIC=$(Pct $t.ImpliedRONIC)|IncrementalRONIC=$(Pct $t.IncrementalRONIC)|ROIC=$(Pct $t.TerminalROIC)|IC=$(Fmt $t.IC)|PVTV=$(Fmt $t.PVTV)"
    "VALUE|PV explicit=$(Fmt $res.Base.Schedule.PVExplicit)|PV terminal=$(Fmt $t.PVTV)|Excess=$(Fmt $ExcessAssets)|Equity=$(Fmt $res.Base.EquityPV)|PerShare=$(Fmt $res.Base.PerShare 2)|NoBorrow=$(Fmt $res.NoBorrow.PerShare 2)|PreFade=$(Fmt $res.PreFade.PerShare 2)|r-100bp=$(Fmt $res.LowRate.PerShare 2)|r+100bp=$(Fmt $res.HighRate.PerShare 2)"
}

"`n## O5 Capital workout"
"Revenue=$(Fmt $O5Revenue); EBIT=$(Fmt $O5EBIT); Interest=$(Fmt $O5Interest); NI=$(Fmt $O5NetIncome); DA=$(Fmt $O5DA); Capex=$(Fmt $O5Capex); WC=$(Fmt $O5WC); Other=$(Fmt $O5Other); NetBorrowing=0; OwnerCash=$(Fmt $O5OwnerCash); CommonRecovery=$(Fmt $O5Recovery); UnflooredEquity=$(Fmt $O5UnflooredEquity); UnflooredPerShare=$(Fmt $O5UnflooredPerShare 2); ReportedPerShare=$(Fmt $O5PerShare 2)"

$weighted = [decimal]0
$probabilitySum = [decimal]'0.03'
foreach ($id in $Outcomes.Keys) { $weighted += $Outcomes[$id].Probability * $Results[$id].Base.PerShare }
foreach ($id in $Outcomes.Keys) { $probabilitySum += $Outcomes[$id].Probability }
$weighted += [decimal]'0.03' * $O5PerShare
"PROBABILITY SUM=$probabilitySum"
"`nWEIGHTED VALUE PER SHARE=$(Fmt $weighted 2)"
