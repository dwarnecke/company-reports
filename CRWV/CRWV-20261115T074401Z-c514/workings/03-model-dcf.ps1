$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# CoreWeave Stage 03 model. Monetary amounts are USD billions except per-share data.
# All inputs are stated here; all schedule arithmetic uses System.Decimal.

function D([string]$x) {
    return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture)
}

function DA([string]$csv) {
    return @($csv.Split(',') | ForEach-Object { D $_.Trim() })
}

function Pow-Decimal([decimal]$base, [int]$n) {
    [decimal]$result = 1
    if ($n -eq 0) { return $result }
    1..$n | ForEach-Object { $result = $result * $base }
    return $result
}

function Min-Decimal([decimal]$a, [decimal]$b) {
    if ($a -lt $b) { return $a }
    return $b
}

function Max-Zero([decimal]$a) {
    if ($a -lt 0) { return [decimal]0 }
    return $a
}

function F([decimal]$x, [int]$digits = 2) {
    return $x.ToString("N$digits", [Globalization.CultureInfo]::InvariantCulture)
}

# Constants
[decimal]$Treasury10Y = D '0.0515'       # 2026-11-13 Treasury nominal 10-year par yield
[decimal]$ImpliedERP = D '0.0441'        # 2026-11-01 Damodaran T12M adjusted-payout ERP
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$G = D '0.0350'                 # 1.5% real + 2.0% inflation, below CBO 2031-36 real potential GDP
[decimal]$Shares = D '0.614125724'        # billion diluted shares
[decimal]$ExcessAssets = D '2.540'        # excess cash/securities plus Level 3 strategic investments
[decimal]$OpeningDebt = D '46.873'        # debt carrying amount, 2026-09-30
[decimal]$OpeningEquity = D '4.025'        # book common equity, 2026-09-30
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningNWC = D '-15.369'         # AR + prepaids - AP - accrued - deferred revenue - other current liabilities
[decimal]$OpeningFederalNOL = D '4.300'   # filed 2025 federal NOL; no unsourced 2026 tax-loss increment
[decimal]$TaxRate = D '0.2500'            # 21% federal + 4% state/foreign allowance
[decimal]$NOLIncomeLimit = D '0.8000'

# Period-1 stub constants: 2026-11-16 through 2027-11-15.
[decimal]$Q4RevenueMid = D '4.836'         # FY midpoint 13.15 less 9M revenue 8.314
[decimal]$Q4CapexMid = D '14.442'          # FY midpoint 38.0 less 9M cash capex 23.558
[decimal]$Q3QuarterDA = D '1.900'
[decimal]$StubQ4Share = D '0.5'            # 46 of the 92 Q4 days remain after valuation date
[decimal]$FY2027Share = (D '319') / (D '365')

$Periods = 1..10 | ForEach-Object {
    (Get-Date '2026-11-15').AddYears($_).ToString('yyyy-MM-dd')
}

# Input convention: active GW is average revenue-producing power and RevPerGW is annual USD bn/GW.
# Element 1 is the FY2027 driver used in the period-1 stub; elements 2-10 are period forecasts.
$Scenarios = @(
    @{
        ID='O1'; Name='Scarcity Flywheel'; Probability=(D '0.27')
        ActiveGW=(DA '2.60,3.70,4.70,5.40,6.10,6.70,7.25,7.65,7.95,8.15')
        RevPerGW=(DA '11.92,12.70,12.75,12.95,13.10,13.25,13.38,13.60,13.85,14.10')
        EBITDA=(DA '0.60,0.62,0.62,0.61,0.60,0.59,0.58,0.57,0.56,0.55')
        DARatio=(DA '0.38,0.32,0.29,0.26,0.24,0.23,0.22,0.21,0.21,0.22')
        SBC=(DA '0.045,0.040,0.035,0.030,0.028,0.026,0.025,0.025,0.025,0.025')
        Interest=(DA '0.079,0.075,0.070,0.068,0.067,0.066,0.065,0.065,0.065,0.065')
        FY27Capex=(D '42.0'); CapexP2P7=(DA '50,48,42,36,30,27')
        WCP1P7=(DA '-6.0,-2.0,1.0,1.0,0.5,0.3,0.2'); TerminalNWCRatio=(D '-0.10')
        Other=(DA '0.040,0.020,0.020,0.018,0.016,0.014,0.012,0.011,0.010,0.010')
    },
    @{
        ID='O2'; Name='Contracted Buildout'; Probability=(D '0.38')
        ActiveGW=(DA '2.50,3.40,4.10,4.65,5.10,5.45,5.75,6.00,6.20,6.35')
        RevPerGW=(DA '11.20,11.47,11.70,11.83,11.96,12.11,12.18,12.33,12.47,12.68')
        EBITDA=(DA '0.58,0.59,0.59,0.58,0.57,0.56,0.55,0.54,0.53,0.52')
        DARatio=(DA '0.40,0.36,0.33,0.31,0.30,0.29,0.28,0.28,0.28,0.28')
        SBC=(DA '0.050,0.045,0.040,0.036,0.033,0.031,0.030,0.030,0.030,0.030')
        Interest=(DA '0.079,0.077,0.075,0.073,0.072,0.071,0.070,0.070,0.070,0.070')
        FY27Capex=(D '38.0'); CapexP2P7=(DA '43,40,35,31,27,24')
        WCP1P7=(DA '-6.0,-1.0,2.0,1.5,1.0,0.5,0.2'); TerminalNWCRatio=(D '-0.075')
        Other=(DA '0.040,0.020,0.020,0.018,0.016,0.014,0.012,0.011,0.010,0.010')
    },
    @{
        ID='O3'; Name='Delivery Impairment'; Probability=(D '0.12')
        ActiveGW=(DA '2.10,2.40,2.75,3.15,3.55,3.85,4.10,4.30,4.45,4.60')
        RevPerGW=(DA '10.00,10.00,10.55,10.80,10.99,11.17,11.22,11.40,11.46,11.52')
        EBITDA=(DA '0.42,0.45,0.48,0.50,0.51,0.51,0.50,0.49,0.48,0.48')
        DARatio=(DA '0.55,0.52,0.48,0.44,0.41,0.38,0.36,0.35,0.35,0.35')
        SBC=(DA '0.060,0.060,0.055,0.050,0.047,0.045,0.042,0.040,0.040,0.040')
        Interest=(DA '0.085,0.090,0.095,0.100,0.100,0.100,0.095,0.090,0.085,0.080')
        FY27Capex=(D '24.0'); CapexP2P7=(DA '28,30,28,25,22,20')
        WCP1P7=(DA '-2.0,1.5,2.0,1.5,1.0,0.5,0.2'); TerminalNWCRatio=(D '0.00')
        Other=(DA '0.040,0.020,0.018,0.016,0.014,0.012,0.010,0.009,0.008,0.008')
    },
    @{
        ID='O4'; Name='Demand Reset'; Probability=(D '0.14')
        ActiveGW=(DA '2.40,2.80,2.95,3.05,3.15,3.25,3.35,3.45,3.55,3.65')
        RevPerGW=(DA '10.40,9.29,8.47,8.20,8.25,8.31,8.36,8.41,8.45,8.55')
        EBITDA=(DA '0.50,0.45,0.40,0.36,0.35,0.36,0.37,0.38,0.38,0.38')
        DARatio=(DA '0.45,0.43,0.42,0.39,0.36,0.33,0.31,0.29,0.28,0.28')
        SBC=(DA '0.050,0.050,0.045,0.042,0.040,0.037,0.035,0.033,0.032,0.032')
        Interest=(DA '0.085,0.090,0.095,0.095,0.090,0.085,0.080,0.075,0.070,0.070')
        FY27Capex=(D '20.0'); CapexP2P7=(DA '22,16,11,9,8,7')
        WCP1P7=(DA '-5.0,3.0,3.0,2.0,1.0,0.5,0.2'); TerminalNWCRatio=(D '-0.05')
        Other=(DA '0.040,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005,0.005')
    }
)

function Build-Schedule([hashtable]$s, [switch]$HoldPreFade) {
    [decimal[]]$revenue = @(0) * 10
    [decimal[]]$ebitdaRatio = @($s.EBITDA)
    [decimal[]]$daRatio = @($s.DARatio)
    [decimal[]]$sbcRatio = @($s.SBC)
    [decimal[]]$interestRate = @($s.Interest)
    [decimal[]]$otherRatio = @($s.Other)
    [decimal[]]$capex = @(0) * 10
    [decimal[]]$wc = @(0) * 10

    [decimal]$fy27Revenue = $s.ActiveGW[0] * $s.RevPerGW[0]
    $revenue[0] = $Q4RevenueMid * $StubQ4Share + $fy27Revenue * $FY2027Share
    1..9 | ForEach-Object { $revenue[$_] = $s.ActiveGW[$_] * $s.RevPerGW[$_] }

    [decimal]$period1DA = $Q3QuarterDA * $StubQ4Share + ($fy27Revenue * $daRatio[0]) * $FY2027Share
    $daRatio[0] = $period1DA / $revenue[0]

    $capex[0] = $Q4CapexMid * $StubQ4Share + $s.FY27Capex * $FY2027Share
    1..6 | ForEach-Object { $capex[$_] = $s.CapexP2P7[$_ - 1] }
    0..6 | ForEach-Object { $wc[$_] = $s.WCP1P7[$_] }

    if ($HoldPreFade) {
        [decimal]$capexRatio7 = $capex[6] / $revenue[6]
        [decimal]$wcRatio7 = $wc[6] / $revenue[6]
        7..9 | ForEach-Object {
            $ebitdaRatio[$_] = $ebitdaRatio[6]
            $daRatio[$_] = $daRatio[6]
            $otherRatio[$_] = $otherRatio[6]
            $capex[$_] = $revenue[$_] * $capexRatio7
            $wc[$_] = $revenue[$_] * $wcRatio7
        }
    } else {
        7..9 | ForEach-Object {
            $wc[$_] = $s.TerminalNWCRatio * ($revenue[$_] - $revenue[$_ - 1])
        }
        [decimal]$terminalEBIT = $revenue[9] * ($ebitdaRatio[9] - $daRatio[9])
        [decimal]$terminalNOPAT = (Max-Zero $terminalEBIT) * ((D '1') - $TaxRate)
        [decimal]$terminalReinvestment = $terminalNOPAT * $G / $R
        [decimal]$terminalDA = $revenue[9] * $daRatio[9]
        [decimal]$terminalOther = $revenue[9] * $otherRatio[9]
        [decimal]$targetCapex = $terminalDA + $terminalReinvestment - $wc[9] - $terminalOther
        [decimal]$ratio7 = $capex[6] / $revenue[6]
        [decimal]$ratio10 = $targetCapex / $revenue[9]
        7..9 | ForEach-Object {
            [decimal]$step = (D (($_ - 6).ToString())) / (D '3')
            [decimal]$ratio = $ratio7 + ($ratio10 - $ratio7) * $step
            $capex[$_] = $revenue[$_] * $ratio
        }
    }

    [decimal]$debt = $OpeningDebt
    [decimal]$ic = $OpeningInvestedCapital
    [decimal]$nwcBalance = $OpeningNWC
    [decimal]$nol = $OpeningFederalNOL
    $rows = @()

    0..9 | ForEach-Object {
        [int]$i = $_
        [decimal]$rev = $revenue[$i]
        [decimal]$ebitda = $rev * $ebitdaRatio[$i]
        [decimal]$da = $rev * $daRatio[$i]
        [decimal]$ebit = $ebitda - $da
        [decimal]$interest = $debt * $interestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$offset = Min-Decimal $nol ($pretax * $NOLIncomeLimit)
            [decimal]$taxable = $pretax - $offset
            $tax = $taxable * $TaxRate
            $nol = $nol - $offset
        }
        [decimal]$ni = $pretax - $tax
        [decimal]$other = $rev * $otherRatio[$i]
        [decimal]$netInvestment = $capex[$i] - $da + $wc[$i] + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $ni + $da - $capex[$i] - $wc[$i] - $other + $netBorrowing
        [decimal]$ownerCashNoBorrow = $ni + $da - $capex[$i] - $wc[$i] - $other
        [decimal]$openDebt = $debt
        [decimal]$openIC = $ic
        $debt = $debt + $netBorrowing
        $ic = $ic + $netInvestment
        $nwcBalance = $nwcBalance + $wc[$i]

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$Periods[$i]; ActiveGW=$s.ActiveGW[$i]; RevPerGW=$s.RevPerGW[$i]
            Revenue=$rev; Growth=($(if ($i -eq 0) { [decimal]0 } else { $rev / $revenue[$i-1] - (D '1') }))
            EBITDA=$ebitda; EBITDAMargin=$ebitdaRatio[$i]; SBC=($rev*$sbcRatio[$i]); DA=$da; EBIT=$ebit
            OpeningDebt=$openDebt; InterestRate=$interestRate[$i]; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$ni; NOL=$nol
            Capex=$capex[$i]; WCInvestment=$wc[$i]; OtherReinvestment=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashNoBorrow=$ownerCashNoBorrow
            OpeningIC=$openIC; EndingIC=$ic; EndingDebt=$debt; EndingEquityCapital=($ic-$debt); NWC=$nwcBalance
        }
    }

    $last = $rows[9]
    [decimal]$rev11 = $last.Revenue * ((D '1') + $G)
    [decimal]$ebitda11 = $rev11 * $ebitdaRatio[9]
    [decimal]$da11 = $rev11 * $daRatio[9]
    [decimal]$ebit11 = $ebitda11 - $da11
    [decimal]$interest11 = $last.EndingDebt * $interestRate[9]
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = 0
    if ($pretax11 -gt 0) {
        [decimal]$offset11 = Min-Decimal $nol ($pretax11 * $NOLIncomeLimit)
        $tax11 = ($pretax11 - $offset11) * $TaxRate
    }
    [decimal]$ni11 = $pretax11 - $tax11

    if ($HoldPreFade) {
        [decimal]$capex11 = $rev11 * ($capex[6] / $revenue[6])
        [decimal]$wc11 = $rev11 * ($wc[6] / $revenue[6])
        [decimal]$other11 = $rev11 * $otherRatio[6]
        [decimal]$netInv11 = $capex11 - $da11 + $wc11 + $other11
    } else {
        [decimal]$nopat11 = (Max-Zero $ebit11) * ((D '1') - $TaxRate)
        [decimal]$netInv11 = $nopat11 * $G / $R
        [decimal]$wc11 = $s.TerminalNWCRatio * ($rev11 - $last.Revenue)
        [decimal]$other11 = $rev11 * $otherRatio[9]
        [decimal]$capex11 = $da11 + $netInv11 - $wc11 - $other11
    }
    [decimal]$netBorrow11 = $L * $netInv11
    [decimal]$ownerCash11 = $ni11 - $netInv11 + $netBorrow11
    [decimal]$ownerCashNoBorrow11 = $ni11 - $netInv11

    [decimal]$pv = 0
    [decimal]$pvNoBorrow = 0
    0..9 | ForEach-Object {
        [decimal]$df = Pow-Decimal ((D '1') + $R) ($_ + 1)
        $pv = $pv + $rows[$_].OwnerCash / $df
        $pvNoBorrow = $pvNoBorrow + $rows[$_].OwnerCashNoBorrow / $df
    }
    [decimal]$df10 = Pow-Decimal ((D '1') + $R) 10
    [decimal]$tv = $ownerCash11 / ($R - $G)
    [decimal]$tvNoBorrow = $ownerCashNoBorrow11 / ($R - $G)
    [decimal]$equity = $pv + $tv / $df10 + $ExcessAssets
    [decimal]$equityNoBorrow = $pvNoBorrow + $tvNoBorrow / $df10 + $ExcessAssets

    [decimal]$terminalEBIT10 = $last.EBIT
    [decimal]$terminalNOPAT10 = (Max-Zero $terminalEBIT10) * ((D '1') - $TaxRate)
    [decimal]$terminalNOPAT11 = (Max-Zero $ebit11) * ((D '1') - $TaxRate)
    [decimal]$reinvestmentRate = 0
    [decimal]$impliedRONIC = 0
    if ($terminalNOPAT10 -ne 0) { $reinvestmentRate = $last.NetInvestment / $terminalNOPAT10 }
    if ($reinvestmentRate -ne 0) { $impliedRONIC = $G / $reinvestmentRate }
    [decimal]$bsRONIC = 0
    if ($netInv11 -ne 0) { $bsRONIC = ($terminalNOPAT11-$terminalNOPAT10) / $netInv11 }

    return [pscustomobject]@{
        ID=$s.ID; Name=$s.Name; Probability=$s.Probability; Rows=$rows
        TerminalRevenue=$rev11; TerminalDA=$da11; TerminalCapex=$capex11; TerminalWC=$wc11; TerminalOther=$other11
        TerminalNetInvestment=$netInv11; TerminalNetIncome=$ni11; TerminalOwnerCash=$ownerCash11
        TerminalValue=$tv; EquityValue=$equity; PerShare=(Max-Zero ($equity/$Shares)); UnflooredPerShare=($equity/$Shares)
        EquityNoBorrow=$equityNoBorrow; PerShareNoBorrow=(Max-Zero ($equityNoBorrow/$Shares)); UnflooredNoBorrow=($equityNoBorrow/$Shares)
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$bsRONIC
    }
}

function Value-At-Rate($model, [decimal]$rate) {
    [decimal]$pv = 0
    0..9 | ForEach-Object {
        $pv = $pv + $model.Rows[$_].OwnerCash / (Pow-Decimal ((D '1') + $rate) ($_+1))
    }
    [decimal]$tv = $model.TerminalOwnerCash / ($rate - $G)
    [decimal]$eq = $pv + $tv / (Pow-Decimal ((D '1') + $rate) 10) + $ExcessAssets
    return Max-Zero ($eq / $Shares)
}

$Models = @()
$HoldModels = @()
foreach ($s in $Scenarios) {
    $Models += Build-Schedule $s
    $HoldModels += Build-Schedule $s -HoldPreFade
}

# O5 restructuring mechanism, not a continuing operating statement forecast.
[decimal]$O5P1OwnerFunding = D '-4.0'
[decimal]$O5P2OwnerFunding = D '-2.0'
[decimal]$O5CommonRecovery = D '0.0'
[decimal]$O5Equity = $ExcessAssets + $O5P1OwnerFunding/(Pow-Decimal ((D '1')+$R) 1) + ($O5P2OwnerFunding+$O5CommonRecovery)/(Pow-Decimal ((D '1')+$R) 2)
[decimal]$O5Unfloored = $O5Equity / $Shares
[decimal]$O5PerShare = Max-Zero $O5Unfloored

[decimal]$ProbabilitySum = ($Scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + (D '0.09')
[decimal]$Weighted = 0
foreach ($m in $Models) { $Weighted = $Weighted + $m.Probability*$m.PerShare }
$Weighted = $Weighted + (D '0.09')*$O5PerShare

# Known-value test required by policy: 100 / 1.10 = 90.9090909...
[decimal]$KnownTest = (D '100') / (D '1.10')
Write-Output "KNOWN TEST: 100 / 1.10 = $(F $KnownTest 10)"
Write-Output "CONSTANTS: r=$(F $R 6); g=$(F $G 6); L=$(F $L 8); invested capital=$(F $OpeningInvestedCapital 3); probability sum=$(F $ProbabilitySum 12)"
Write-Output ""

foreach ($m in $Models) {
    Write-Output "## $($m.ID) $($m.Name)"
    Write-Output "Income schedule (USD bn except ratios and GW)"
    Write-Output '| P | End | Avg GW | $bn/GW | Revenue | Growth | EBITDA | EBITDA % | SBC | D&A | EBIT | Opening debt | Interest % | Interest | Pretax | Tax | Net income |'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $m.Rows) {
        Write-Output "| $($x.Period) | $($x.EndDate) | $(F $x.ActiveGW 2) | $(F $x.RevPerGW 2) | $(F $x.Revenue 2) | $(F ($x.Growth*100) 1)% | $(F $x.EBITDA 2) | $(F ($x.EBITDAMargin*100) 1)% | $(F $x.SBC 2) | $(F $x.DA 2) | $(F $x.EBIT 2) | $(F $x.OpeningDebt 2) | $(F ($x.InterestRate*100) 1)% | $(F $x.Interest 2) | $(F $x.Pretax 2) | $(F $x.Tax 2) | $(F $x.NetIncome 2) |"
    }
    Write-Output "Cash/operating-balance-sheet schedule (USD bn)"
    Write-Output '| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Owner cash, no borrowing | Ending IC | Ending debt | Ending equity capital | Ending NWC |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $m.Rows) {
        Write-Output "| $($x.Period) | $(F $x.DA 2) | $(F $x.Capex 2) | $(F $x.WCInvestment 2) | $(F $x.OtherReinvestment 2) | $(F $x.NetInvestment 2) | $(F $x.NetBorrowing 2) | $(F $x.OwnerCash 2) | $(F $x.OwnerCashNoBorrow 2) | $(F $x.EndingIC 2) | $(F $x.EndingDebt 2) | $(F $x.EndingEquityCapital 2) | $(F $x.NWC 2) |"
    }
    [int]$index = [array]::IndexOf($Models, $m)
    $h = $HoldModels[$index]
    [decimal]$lo = Value-At-Rate $m ($R-(D '0.01'))
    [decimal]$hi = Value-At-Rate $m ($R+(D '0.01'))
    Write-Output "VALUE: PV equity=$(F $m.EquityValue 2); per share=$(F $m.PerShare 2); unfloored=$(F $m.UnflooredPerShare 2); no-net-borrowing per share=$(F $m.PerShareNoBorrow 2) (unfloored $(F $m.UnflooredNoBorrow 2)); rate -100bp=$(F $lo 2); rate +100bp=$(F $hi 2); pre-fade ratios held=$(F $h.PerShare 2) (unfloored $(F $h.UnflooredPerShare 2))."
    Write-Output "TERMINAL: revenue=$(F $m.TerminalRevenue 2); NI=$(F $m.TerminalNetIncome 2); D&A=$(F $m.TerminalDA 2); capex=$(F $m.TerminalCapex 2); WC=$(F $m.TerminalWC 2); other=$(F $m.TerminalOther 2); net investment=$(F $m.TerminalNetInvestment 2); owner cash=$(F $m.TerminalOwnerCash 2); TV=$(F $m.TerminalValue 2); P10 reinvestment/NOPAT=$(F ($m.ReinvestmentRate*100) 2)%; implied RONIC=$(F ($m.ImpliedRONIC*100) 2)%; BS RONIC=$(F ($m.BalanceSheetRONIC*100) 2)%."
    Write-Output ""
}

[decimal]$O5LoEq = $ExcessAssets + $O5P1OwnerFunding/(Pow-Decimal ((D '1')+$R-(D '0.01')) 1) + $O5P2OwnerFunding/(Pow-Decimal ((D '1')+$R-(D '0.01')) 2)
[decimal]$O5HiEq = $ExcessAssets + $O5P1OwnerFunding/(Pow-Decimal ((D '1')+$R+(D '0.01')) 1) + $O5P2OwnerFunding/(Pow-Decimal ((D '1')+$R+(D '0.01')) 2)
Write-Output "## O5 Capital Restructuring"
Write-Output "Mechanism: P1 owner funding=$(F $O5P1OwnerFunding 2), P2 owner funding=$(F $O5P2OwnerFunding 2), common recovery=$(F $O5CommonRecovery 2), excess assets=$(F $ExcessAssets 2)."
Write-Output "VALUE: equity=$(F $O5Equity 2); unfloored per share=$(F $O5Unfloored 2); floored per share=$(F $O5PerShare 2); rate -100bp=$(F (Max-Zero ($O5LoEq/$Shares)) 2); rate +100bp=$(F (Max-Zero ($O5HiEq/$Shares)) 2)."
Write-Output ""
Write-Output "WEIGHTED SCENARIO VALUE PER SHARE: $(F $Weighted 2)"
