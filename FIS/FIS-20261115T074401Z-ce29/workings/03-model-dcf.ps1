# FIS model-stage DCF. All dollar inputs and outputs are USD millions except per-share values.
# Primary inputs: FIS September 2026 Form 10-Q, 2025 Form 10-K, November 2026 Q3
# earnings presentation, U.S. Treasury Daily Par Yield Curve Rates, and Damodaran ERP.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function RoundD([decimal]$value, [int]$places = 1) { return [math]::Round($value, $places) }
function A([string[]]$values) { return @($values | ForEach-Object { D $_ }) }

if (((D '10') / (D '4')) -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

$treasury10Y = (D '5.15') / (D '100')
$impliedErp = (D '4.41') / (D '100')
$r = $treasury10Y + $impliedErp
$shares = D '516.470244'
$excessAssets = D '240'
$openingDebt = D '20769'
$openingEquity = D '16231'
$openingCash = D '740'
$openingInvestedCapital = $openingDebt + $openingEquity - $openingCash
$L = $openingDebt / $openingInvestedCapital
$periodEnds = 1..10 | ForEach-Object { (Get-Date '2026-11-15').AddYears($_).ToString('yyyy-MM-dd') }

# Period 1 is the 365 days from Nov. 15, 2026: 46/92 of 4Q26 plus 319/365 of FY2027.
$q4Fraction = (D '46') / (D '92')
$fy27Fraction = (D '319') / (D '365')
$fy26 = [ordered]@{ Bank = D '9818'; CapitalMarkets = D '3341'; Corporate = D '316' }
$ytd26 = [ordered]@{ Bank = D '7405'; CapitalMarkets = D '2456'; Corporate = D '265' }

function Period1-Revenue([decimal]$totalGrowth, [decimal]$bankGrowth, [decimal]$cmGrowth) {
    $fy27Total = ($fy26.Bank + $fy26.CapitalMarkets + $fy26.Corporate) * ((D '1') + $totalGrowth)
    $fy27Bank = $fy26.Bank * ((D '1') + $bankGrowth)
    $fy27Cm = $fy26.CapitalMarkets * ((D '1') + $cmGrowth)
    $fy27Corp = $fy27Total - $fy27Bank - $fy27Cm
    return [ordered]@{
        Bank = (($fy26.Bank - $ytd26.Bank) * $q4Fraction) + ($fy27Bank * $fy27Fraction)
        CapitalMarkets = (($fy26.CapitalMarkets - $ytd26.CapitalMarkets) * $q4Fraction) + ($fy27Cm * $fy27Fraction)
        Corporate = (($fy26.Corporate - $ytd26.Corporate) * $q4Fraction) + ($fy27Corp * $fy27Fraction)
    }
}

$commonTax = A @('0.1225','0.14','0.16','0.18','0.20','0.215','0.225','0.23','0.235','0.24')
$commonInterest = A @('0.041','0.042','0.045','0.0455','0.046','0.0465','0.047','0.0475','0.048','0.048')

# Rates in arrays are decimals. Adjusted EBITDA margin is before forecast cash integration /
# transformation expense; D&A includes purchase-accounting amortization; other reinvestment
# is deferred contract / implementation cost investment.
$outcomes = [ordered]@{
    O1 = [ordered]@{
        Name='Portfolio separation'; Probability=D '0.15'; P1=Period1-Revenue (D '0.0025') (D '0.0075') (D '-0.005')
        BankGrowth=A @('0','0.035','0.0375','0.035','0.0325','0.030','0.0275','0.025','0.0225','0.020')
        CmGrowth=A @('0','0.040','0.040','0.035','0.0325','0.030','0.0275','0.025','0.0225','0.020')
        CorpGrowth=A @('0','-0.20','-0.15','-0.10','-0.05','0','0','0','0','0')
        EbitdaMargin=A @('0.4095','0.405','0.415','0.422','0.425','0.425','0.424','0.423','0.422','0.420')
        CashCost=A @('0.045','0.050','0.035','0.020','0.010','0.005','0','0','0','0')
        DA=A @('0.190','0.180','0.170','0.160','0.150','0.140','0.130','0.120','0.110','0.100')
        Capex=A @('0.108','0.105','0.100','0.095','0.092','0.092','0.094','0.096','0.098','0.100')
        WC=A @('-0.010','0.008','0.010','0.010','0.008','0.006','0.005','0.005','0.004','0.004')
        Other=A @('0.035','0.045','0.035','0.032','0.030','0.030','0.030','0.031','0.031','0.032')
        Tax=$commonTax; Interest=$commonInterest; G=D '0.020'; EventPeriod=0
    }
    O2 = [ordered]@{
        Name='Platform acceleration'; Probability=D '0.17'; P1=Period1-Revenue (D '0.010') (D '0.015') (D '0.005')
        BankGrowth=A @('0','0.055','0.060','0.055','0.045','0.040','0.035','0.030','0.0275','0.025')
        CmGrowth=A @('0','0.055','0.060','0.055','0.050','0.045','0.040','0.035','0.030','0.025')
        CorpGrowth=A @('0','-0.10','0','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        EbitdaMargin=A @('0.4145','0.422','0.430','0.440','0.445','0.445','0.442','0.438','0.434','0.430')
        CashCost=A @('0.043','0.038','0.030','0.020','0.010','0.005','0','0','0','0')
        DA=A @('0.190','0.180','0.165','0.155','0.145','0.135','0.125','0.1175','0.110','0.105')
        Capex=A @('0.105','0.105','0.100','0.098','0.096','0.096','0.098','0.099','0.100','0.102')
        WC=A @('-0.010','0.010','0.015','0.015','0.012','0.010','0.008','0.006','0.005','0.005')
        Other=A @('0.035','0.035','0.035','0.035','0.033','0.033','0.034','0.034','0.035','0.035')
        Tax=$commonTax; Interest=$commonInterest; G=D '0.025'; EventPeriod=0
    }
    O3 = [ordered]@{
        Name='Recurring normalization'; Probability=D '0.38'; P1=Period1-Revenue (D '0.0025') (D '0.0075') (D '-0.005')
        BankGrowth=A @('0','0.032','0.035','0.035','0.030','0.0275','0.025','0.025','0.0225','0.020')
        CmGrowth=A @('0','0.040','0.040','0.035','0.030','0.030','0.0275','0.025','0.0225','0.020')
        CorpGrowth=A @('0','-0.10','-0.05','0','0','0','0','0','0','0')
        EbitdaMargin=A @('0.4095','0.412','0.417','0.422','0.425','0.425','0.424','0.423','0.422','0.420')
        CashCost=A @('0.045','0.040','0.035','0.025','0.015','0.008','0.003','0','0','0')
        DA=A @('0.190','0.180','0.170','0.160','0.150','0.140','0.130','0.120','0.110','0.105')
        Capex=A @('0.108','0.108','0.105','0.102','0.100','0.098','0.098','0.099','0.100','0.100')
        WC=A @('-0.010','0.010','0.015','0.015','0.012','0.010','0.008','0.006','0.005','0.004')
        Other=A @('0.035','0.035','0.035','0.035','0.033','0.033','0.034','0.034','0.035','0.035')
        Tax=$commonTax; Interest=$commonInterest; G=D '0.020'; EventPeriod=0
    }
    O4 = [ordered]@{
        Name='Captive stagnation'; Probability=D '0.20'; P1=Period1-Revenue (D '-0.005') (D '0') (D '-0.015')
        BankGrowth=A @('0','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        CmGrowth=A @('0','0.015','0.015','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        CorpGrowth=A @('0','-0.10','-0.05','0','0','0','0','0','0','0')
        EbitdaMargin=A @('0.4045','0.400','0.398','0.398','0.400','0.400','0.400','0.400','0.400','0.400')
        CashCost=A @('0.048','0.045','0.040','0.035','0.030','0.025','0.020','0.015','0.010','0.005')
        DA=A @('0.190','0.180','0.170','0.160','0.150','0.140','0.130','0.120','0.110','0.105')
        Capex=A @('0.110','0.110','0.110','0.108','0.105','0.103','0.103','0.104','0.105','0.105')
        WC=A @('-0.010','0.003','0.003','0.002','0.002','0.001','0.001','0.001','0.001','0.001')
        Other=A @('0.035','0.035','0.035','0.035','0.033','0.032','0.030','0.029','0.028','0.028')
        Tax=$commonTax; Interest=$commonInterest; G=D '0.010'; EventPeriod=0
    }
    O5 = [ordered]@{
        Name='Core displacement'; Probability=D '0.08'; P1=Period1-Revenue (D '-0.020') (D '-0.020') (D '0')
        BankGrowth=A @('0','-0.025','-0.025','-0.020','-0.015','-0.010','-0.005','0','0.005','0.010')
        CmGrowth=A @('0','0.010','0.010','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        CorpGrowth=A @('0','-0.10','-0.05','0','0','0','0','0','0','0')
        EbitdaMargin=A @('0.390','0.375','0.360','0.350','0.345','0.345','0.345','0.347','0.350','0.350')
        CashCost=A @('0.055','0.055','0.050','0.045','0.040','0.035','0.030','0.025','0.020','0.015')
        DA=A @('0.190','0.185','0.180','0.170','0.160','0.150','0.140','0.130','0.120','0.110')
        Capex=A @('0.120','0.120','0.120','0.118','0.115','0.112','0.110','0.108','0.105','0.102')
        WC=A @('-0.005','-0.005','-0.005','-0.003','-0.002','-0.001','0','0','0','0')
        Other=A @('0.035','0.035','0.035','0.035','0.033','0.030','0.028','0.026','0.025','0.025')
        Tax=A @('0.10','0.12','0.14','0.16','0.18','0.20','0.215','0.225','0.235','0.24'); Interest=$commonInterest; G=D '0'; EventPeriod=0
    }
    O6 = [ordered]@{
        Name='Funding failure'; Probability=D '0.02'; P1=Period1-Revenue (D '-0.005') (D '0') (D '-0.015')
        BankGrowth=A @('0','-0.12','0','0','0','0','0','0','0','0')
        CmGrowth=A @('0','-0.08','0','0','0','0','0','0','0','0')
        CorpGrowth=A @('0','-0.20','0','0','0','0','0','0','0','0')
        EbitdaMargin=A @('0.360','0.250','0','0','0','0','0','0','0','0')
        CashCost=A @('0.070','0.100','0','0','0','0','0','0','0','0')
        DA=A @('0.190','0.180','0','0','0','0','0','0','0','0')
        Capex=A @('0.100','0.080','0','0','0','0','0','0','0','0')
        WC=A @('-0.010','-0.020','0','0','0','0','0','0','0','0')
        Other=A @('0.025','0.015','0','0','0','0','0','0','0','0')
        Tax=A @('0.10','0','0','0','0','0','0','0','0','0'); Interest=A @('0.050','0.075','0','0','0','0','0','0','0','0'); G=D '0'; EventPeriod=2
    }
}

function Discount-Factor([decimal]$rate, [int]$period) {
    $factor = D '1'
    1..$period | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
    return $factor
}

function Run-Outcome([string]$id, [System.Collections.IDictionary]$o, [decimal]$discountRate, [bool]$zeroBorrowing = $false, [bool]$holdPreFade = $false) {
    $rows = @()
    $bank = $o.P1.Bank
    $cm = $o.P1.CapitalMarkets
    $corp = $o.P1.Corporate
    $debt = $openingDebt
    $ic = $openingInvestedCapital
    $pv = D '0'
    $periodCount = if ($o.EventPeriod -gt 0) { [int]$o.EventPeriod } else { 10 }

    for ($i = 0; $i -lt $periodCount; $i++) {
        if ($i -gt 0) {
            $source = if ($holdPreFade -and $i -ge 5) { 4 } else { $i }
            $bank = $bank * ((D '1') + $o.BankGrowth[$source])
            $cm = $cm * ((D '1') + $o.CmGrowth[$source])
            $corp = $corp * ((D '1') + $o.CorpGrowth[$source])
        }
        $source = if ($holdPreFade -and $i -ge 5) { 4 } else { $i }
        $revenue = $bank + $cm + $corp
        $ebitda = $revenue * $o.EbitdaMargin[$source]
        $cashCost = $revenue * $o.CashCost[$source]
        $da = $revenue * $o.DA[$source]
        $ebit = $ebitda - $cashCost - $da
        $interest = $debt * $o.Interest[$source]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $o.Tax[$source] } else { D '0' }
        $ni = $pretax - $tax
        $capex = $revenue * $o.Capex[$source]
        $wc = $revenue * $o.WC[$source]
        $other = $revenue * $o.Other[$source]
        $netInvestment = $capex - $da + $wc + $other
        if ($zeroBorrowing) {
            $netBorrowing = D '0'
        } elseif ($id -eq 'O6') {
            $netBorrowing = if ($i -eq 0) { -($revenue * (D '0.08')) } else { -($revenue * (D '0.15')) }
        } else {
            $netBorrowing = $L * $netInvestment
        }
        $ownerCash = $ni + $da - $capex - $wc - $other + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endingIc = $ic + $netInvestment
        $ownerCapital = $endingIc - $endingDebt
        $df = Discount-Factor $discountRate ($i + 1)
        $pvOwnerCash = $ownerCash / $df
        $pv += $pvOwnerCash
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; Bank=$bank; CapitalMarkets=$cm; Corporate=$corp; Revenue=$revenue
            EbitdaMargin=$o.EbitdaMargin[$source]; AdjustedEbitda=$ebitda; CashCost=$cashCost; DA=$da; EBIT=$ebit
            OpeningDebt=$debt; InterestRate=$o.Interest[$source]; Interest=$interest; Pretax=$pretax; TaxRate=$o.Tax[$source]; Tax=$tax; NetIncome=$ni
            Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            EndingDebt=$endingDebt; EndingIC=$endingIc; OwnerCapital=$ownerCapital; PVOwnerCash=$pvOwnerCash
        }
        $debt = $endingDebt
        $ic = $endingIc
    }

    $terminal = $null
    $tvPv = D '0'
    if ($o.EventPeriod -eq 0) {
        $last = $rows[-1]
        $terminalRevenue = $last.Revenue * ((D '1') + $o.G)
        $terminalEbitda = $terminalRevenue * $last.EbitdaMargin
        $terminalCashCost = $terminalRevenue * $last.CashCost / $last.Revenue
        $terminalDa = $terminalRevenue * $last.DA / $last.Revenue
        $terminalEbit = $terminalEbitda - $terminalCashCost - $terminalDa
        $terminalInterest = $last.EndingDebt * $o.Interest[9]
        $terminalPretax = $terminalEbit - $terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $o.Tax[9] } else { D '0' }
        $terminalNi = $terminalPretax - $terminalTax
        $terminalCapex = $terminalRevenue * $last.Capex / $last.Revenue
        $terminalWc = $terminalRevenue * $last.WC / $last.Revenue
        $terminalOther = $terminalRevenue * $last.Other / $last.Revenue
        $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
        $terminalNetBorrowing = if ($zeroBorrowing) { D '0' } else { $L * $terminalNetInvestment }
        $terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
        $terminalNopat = $terminalEbit * ((D '1') - $o.Tax[9])
        $reinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { D '0' }
        $impliedRonc = if ($reinvestmentRate -ne 0) { $o.G / $reinvestmentRate } else { D '0' }
        $terminalIc = $last.EndingIC + $terminalNetInvestment
        $balanceSheetRoic = if ($terminalIc -ne 0) { $terminalNopat / $terminalIc } else { D '0' }
        $tv = $terminalOwnerCash / ($discountRate - $o.G)
        $tvPv = $tv / (Discount-Factor $discountRate 10)
        $pv += $tvPv
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; EbitdaMargin=$last.EbitdaMargin; DA=$terminalDa; Capex=$terminalCapex; WC=$terminalWc
            Other=$terminalOther; NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash
            NOPAT=$terminalNopat; ReinvestmentRate=$reinvestmentRate; ImpliedRONC=$impliedRonc; EndingIC=$terminalIc; BalanceSheetROIC=$balanceSheetRoic; TV=$tv; PVTv=$tvPv
        }
    }

    # O6 has no distributable pre-event receipts: negative owner cash is an owner funding need;
    # common recovery at restructuring is a labeled zero judgment.
    $operatingPv = if ($id -eq 'O6') { $pv } else { $pv + $excessAssets }
    $unflooredPerShare = $operatingPv / $shares
    $perShare = if ($unflooredPerShare -lt 0) { D '0' } else { $unflooredPerShare }
    return [pscustomobject]@{ ID=$id; Name=$o.Name; Rows=$rows; Terminal=$terminal; PV=$pv; EquityPV=$operatingPv; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; PVTv=$tvPv }
}

"DECIMAL TEST: 10 / 4 = $((D '10') / (D '4'))"
"RATE: 0.0515 + 0.0441 = $r"
"INVESTED CAPITAL: 20,769 + 16,231 - 740 = $openingInvestedCapital"
"L: 20,769 / 36,260 = $L"
"PERIOD 1 FRACTIONS: Q4 2026 = $q4Fraction; FY2027 = $fy27Fraction"

$results = [ordered]@{}
foreach ($id in $outcomes.Keys) {
    $o = $outcomes[$id]
    $result = Run-Outcome $id $o $r $false $false
    $results[$id] = $result
    "`n$id $($o.Name)"
    'P | End | Bank | CM | Corp | Revenue | EBITDA% | Adj EBITDA | Cash costs | D&A | EBIT | Open debt | Int% | Interest | Pretax | Tax% | Tax | NI | Capex | WC | Other | Net invest | Net borrowing | Owner cash | End debt | End IC | Owner capital | PV owner cash'
    foreach ($x in $result.Rows) {
        "$($x.Period) | $($x.EndDate) | $(RoundD $x.Bank) | $(RoundD $x.CapitalMarkets) | $(RoundD $x.Corporate) | $(RoundD $x.Revenue) | $(RoundD ($x.EbitdaMargin*100) 2) | $(RoundD $x.AdjustedEbitda) | $(RoundD $x.CashCost) | $(RoundD $x.DA) | $(RoundD $x.EBIT) | $(RoundD $x.OpeningDebt) | $(RoundD ($x.InterestRate*100) 2) | $(RoundD $x.Interest) | $(RoundD $x.Pretax) | $(RoundD ($x.TaxRate*100) 2) | $(RoundD $x.Tax) | $(RoundD $x.NetIncome) | $(RoundD $x.Capex) | $(RoundD $x.WC) | $(RoundD $x.Other) | $(RoundD $x.NetInvestment) | $(RoundD $x.NetBorrowing) | $(RoundD $x.OwnerCash) | $(RoundD $x.EndingDebt) | $(RoundD $x.EndingIC) | $(RoundD $x.OwnerCapital) | $(RoundD $x.PVOwnerCash)"
    }
    if ($null -ne $result.Terminal) {
        $t = $result.Terminal
        "TERMINAL | Revenue $(RoundD $t.Revenue) | EBITDA% $(RoundD ($t.EbitdaMargin*100) 2) | D&A $(RoundD $t.DA) | Capex $(RoundD $t.Capex) | WC $(RoundD $t.WC) | Other $(RoundD $t.Other) | Net investment $(RoundD $t.NetInvestment) | Net borrowing $(RoundD $t.NetBorrowing) | Owner cash $(RoundD $t.OwnerCash) | Reinvestment rate $(RoundD ($t.ReinvestmentRate*100) 2)% | RONC $(RoundD ($t.ImpliedRONC*100) 2)% | IC $(RoundD $t.EndingIC) | ROIC $(RoundD ($t.BalanceSheetROIC*100) 2)% | TV $(RoundD $t.TV) | PV TV $(RoundD $t.PVTv)"
    } else {
        'TERMINAL | none; common recovery at restructuring = 0 judgment'
    }
    $zero = Run-Outcome $id $o $r $true $false
    $lowRate = Run-Outcome $id $o ($r-(D '0.01')) $false $false
    $highRate = Run-Outcome $id $o ($r+(D '0.01')) $false $false
    $hold = Run-Outcome $id $o $r $false $true
    "VALUE | equity PV $(RoundD $result.EquityPV) | unfloored/share $(RoundD $result.UnflooredPerShare 2) | reported/share $(RoundD $result.PerShare 2) | no-borrowing/share $(RoundD $zero.PerShare 2) | r-100bp $(RoundD $lowRate.PerShare 2) | r+100bp $(RoundD $highRate.PerShare 2) | hold-period5-ratios $(RoundD $hold.PerShare 2)"
}

$weighted = D '0'
"`nOUTCOME TABLE"
'ID | Name | Probability | Per-share value | Weighted per-share'
foreach ($id in $outcomes.Keys) {
    $w = $outcomes[$id].Probability * $results[$id].PerShare
    $weighted += $w
    "$id | $($outcomes[$id].Name) | $($outcomes[$id].Probability) | $(RoundD $results[$id].PerShare 2) | $(RoundD $w 2)"
}
"TOTAL PROBABILITY = $((($outcomes.Values | ForEach-Object { $_.Probability }) | Measure-Object -Sum).Sum)"
"WEIGHTED VALUE PER SHARE = $(RoundD $weighted 2)"
