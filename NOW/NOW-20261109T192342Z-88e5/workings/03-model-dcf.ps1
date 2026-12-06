$ErrorActionPreference = 'Stop'

# ServiceNow (NYSE: NOW) Stage 03 outcome DCF.
# All dollar inputs and outputs are USD millions; shares are millions.
# Percentages in the input register are decimals. Display rounding never feeds a calculation.

function D([string]$Value) { return [decimal]$Value }
function Pct([decimal]$Value) { return ('{0:N2}%' -f ([decimal]100 * $Value)) }
function Num([decimal]$Value) { return ('{0:N1}' -f $Value) }
function PerShare([decimal]$Value) { return ('$' + ('{0:N2}' -f $Value)) }

function Discount-Factor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    }
    return $factor
}

function New-DecimalArray([string[]]$Values) {
    $result = @()
    foreach ($value in $Values) { $result += (D $value) }
    return $result
}

function Write-Table([string[]]$Headers, [object[]]$Rows) {
    Write-Output ('| ' + ($Headers -join ' | ') + ' |')
    Write-Output ('| ' + (($Headers | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($row in $Rows) { Write-Output ('| ' + ($row -join ' | ') + ' |') }
}

# Required small known-value decimal test.
$decimalTest = (D '1') / (D '3')
Write-Output ('Decimal test 1 / 3 = {0}' -f $decimalTest)

# Common constants and latest balance sheet.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = D '0.0486'       # Treasury Daily Par Yield Curve, 2026-11-06.
$impliedErp = D '0.0420'        # Damodaran, 2026-10-01, TTM adjusted payout.
$r = $treasury10Y + $impliedErp
$shares = D '1045.986'
$excessAssets = D '7511'
$grossDebt = D '7600'
$bookEquity = D '13096'
$initialInvestedCapital = $bookEquity + $grossDebt - $excessAssets
$L = $grossDebt / $initialInvestedCapital
$minimumOperatingCash = D '1500'

# Operating current assets less operating current liabilities at 2026-09-30.
# 1,500 minimum cash + 2,222 AR + 606 current commissions + 1,042 prepaids
# less 231 AP, 1,760 accrued liabilities, 7,600 current deferred revenue,
# and 118 current operating-lease liabilities.
$initialNwc = (D '1500') + (D '2222') + (D '606') + (D '1042') - (D '231') - (D '1760') - (D '7600') - (D '118')
$initialLongOperatingAssets = $initialInvestedCapital - $initialNwc

$ttmRevenue = D '15431'
$ttmSubscription = D '15002'
$ttmOperatingIncome = D '1493'
$ttmNormalizedOperatingIncome = (D '1493') + (D '218') + (D '188') + (D '37')
$ttmReportedAfterTaxReturnOnIc = $ttmOperatingIncome * ((D '1') - (D '0.25')) / $initialInvestedCapital
$ttmNormalizedAfterTaxReturnOnIc = $ttmNormalizedOperatingIncome * ((D '1') - (D '0.25')) / $initialInvestedCapital
$q3AnnualizedRevenue = (D '4106') * (D '4')
$q3ExOneOffOperatingMargin = ((D '385') + (D '35') + (D '87')) / (D '4106')
$q3CapexRate = (D '91') / (D '4106')
$q3DaRate = (D '390') / (D '4106')
$q3EffectiveTaxRate = (D '93') / (D '370')
$q4SubscriptionGuideMid = ((D '4245') + (D '4255')) / (D '2')
$q4ServicesEstimate = D '122' # Judgment: near Q3's 2.9% mix and 2026 flat mix guidance.
$q4TotalEstimate = $q4SubscriptionGuideMid + $q4ServicesEstimate
$remainingQ4Fraction = (D '52') / (D '92')
$firstQ4Fraction = (D '40') / (D '92')

$debtRatePath = New-DecimalArray @('0.042','0.043','0.044','0.046','0.047','0.048','0.049','0.050','0.051','0.051')

# Outcome arrays. P1 total revenue is built from 52/92 of guided Q4 2026,
# full Q1-Q3 2027 judgments, and 40/92 of Q4 2027. Later subscription revenue
# is prior subscription revenue times one plus the specified observable growth.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='AI Orchestrator'; Probability=D '0.29'; TerminalGrowth=D '0.030';
        Q2027=New-DecimalArray @('4600','4750','4950','5150');
        SubGrowth=New-DecimalArray @('0.19','0.18','0.175','0.17','0.16','0.13','0.11','0.09','0.07','0.05');
        Renewal=New-DecimalArray @('0.980','0.980','0.980','0.980','0.980','0.978','0.978','0.975','0.975','0.975');
        Services=New-DecimalArray @('0.030','0.030','0.029','0.028','0.027','0.026','0.025','0.025','0.025','0.025');
        GrossMargin=New-DecimalArray @('0.730','0.742','0.752','0.762','0.772','0.780','0.785','0.790','0.792','0.795');
        OpMargin=New-DecimalArray @('0.140','0.165','0.190','0.220','0.245','0.265','0.280','0.290','0.300','0.305');
        Sbc=New-DecimalArray @('0.145','0.132','0.120','0.108','0.098','0.092','0.087','0.083','0.080','0.078');
        DA=New-DecimalArray @('0.088','0.078','0.070','0.063','0.057','0.053','0.050','0.048','0.046','0.045');
        Capex=New-DecimalArray @('0.035','0.040','0.045','0.050','0.055','0.058','0.061','0.064','0.067','0.070');
        Tax=New-DecimalArray @('0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250');
        WcFunding=D '0.25'; OtherReinvestment=D '0';
        CrpoGrowth=New-DecimalArray @('0.19','0.18','0.17','0.16','0.15','0.13','0.11','0.09','0.07','0.05');
        AiShare=New-DecimalArray @('0.14','0.18','0.22','0.26','0.28','0.30','0.32','0.33','0.34','0.35');
        AcqAcv=New-DecimalArray @('0.70','1.10','1.60','2.10','2.80','3.40','4.00','4.60','5.20','5.80');
        Impairment=New-DecimalArray @('0','0','0','0','0.20','0.20','0.20','0.20','0.20','0.20');
        DefaultPeriod=0
    },
    [pscustomobject]@{
        ID='O2'; Name='Workflow Compounder'; Probability=D '0.40'; TerminalGrowth=D '0.030';
        Q2027=New-DecimalArray @('4500','4650','4800','4950');
        SubGrowth=New-DecimalArray @('0.14','0.13','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05');
        Renewal=New-DecimalArray @('0.980','0.980','0.980','0.980','0.978','0.978','0.975','0.975','0.972','0.970');
        Services=New-DecimalArray @('0.029','0.029','0.028','0.028','0.027','0.027','0.026','0.026','0.025','0.025');
        GrossMargin=New-DecimalArray @('0.725','0.735','0.745','0.752','0.760','0.766','0.771','0.775','0.778','0.780');
        OpMargin=New-DecimalArray @('0.130','0.150','0.170','0.190','0.215','0.225','0.235','0.242','0.248','0.252');
        Sbc=New-DecimalArray @('0.148','0.140','0.132','0.123','0.115','0.108','0.102','0.098','0.095','0.092');
        DA=New-DecimalArray @('0.089','0.080','0.072','0.065','0.059','0.055','0.052','0.049','0.047','0.045');
        Capex=New-DecimalArray @('0.033','0.038','0.043','0.048','0.053','0.057','0.060','0.063','0.066','0.070');
        Tax=New-DecimalArray @('0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250');
        WcFunding=D '0.25'; OtherReinvestment=D '0';
        CrpoGrowth=New-DecimalArray @('0.14','0.13','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05');
        AiShare=New-DecimalArray @('0.11','0.14','0.17','0.19','0.21','0.23','0.25','0.27','0.28','0.29');
        AcqAcv=New-DecimalArray @('0.60','0.80','1.10','1.50','2.00','2.50','3.00','3.50','4.00','4.50');
        Impairment=New-DecimalArray @('0','0','0','0','0','0','0','0','0','0');
        DefaultPeriod=0
    },
    [pscustomobject]@{
        ID='O3'; Name='Acquisition Overreach'; Probability=D '0.17'; TerminalGrowth=D '0.025';
        Q2027=New-DecimalArray @('4400','4500','4600','4700');
        SubGrowth=New-DecimalArray @('0.10','0.10','0.09','0.08','0.07','0.07','0.06','0.05','0.045','0.04');
        Renewal=New-DecimalArray @('0.975','0.970','0.968','0.965','0.960','0.958','0.955','0.955','0.950','0.950');
        Services=New-DecimalArray @('0.032','0.032','0.031','0.030','0.029','0.029','0.028','0.028','0.027','0.027');
        GrossMargin=New-DecimalArray @('0.700','0.695','0.695','0.700','0.705','0.710','0.715','0.720','0.725','0.730');
        OpMargin=New-DecimalArray @('0.100','0.090','0.080','0.090','0.105','0.115','0.130','0.145','0.170','0.185');
        Sbc=New-DecimalArray @('0.155','0.158','0.158','0.155','0.150','0.145','0.140','0.135','0.130','0.125');
        DA=New-DecimalArray @('0.092','0.088','0.083','0.078','0.072','0.067','0.062','0.058','0.054','0.050');
        Capex=New-DecimalArray @('0.030','0.034','0.039','0.044','0.049','0.054','0.058','0.062','0.066','0.070');
        Tax=New-DecimalArray @('0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250');
        WcFunding=D '0.22'; OtherReinvestment=D '0';
        CrpoGrowth=New-DecimalArray @('0.09','0.08','0.07','0.06','0.05','0.05','0.04','0.04','0.03','0.03');
        AiShare=New-DecimalArray @('0.10','0.12','0.14','0.15','0.17','0.18','0.19','0.20','0.20','0.20');
        AcqAcv=New-DecimalArray @('0.45','0.55','0.65','0.75','0.90','0.95','1.00','1.10','1.20','1.30');
        Impairment=New-DecimalArray @('0','0.50','1.50','2.50','3.50','3.50','3.50','3.50','3.50','3.50');
        DefaultPeriod=0
    },
    [pscustomobject]@{
        ID='O4'; Name='Platform Displacement'; Probability=D '0.13'; TerminalGrowth=D '0.010';
        Q2027=New-DecimalArray @('4200','4200','4150','4100');
        SubGrowth=New-DecimalArray @('0.03','0.03','0.02','0.01','0.00','-0.01','0.00','-0.01','0.00','0.01');
        Renewal=New-DecimalArray @('0.970','0.955','0.935','0.925','0.915','0.905','0.900','0.900','0.900','0.900');
        Services=New-DecimalArray @('0.030','0.030','0.030','0.029','0.028','0.028','0.027','0.027','0.027','0.027');
        GrossMargin=New-DecimalArray @('0.690','0.675','0.660','0.650','0.655','0.660','0.670','0.680','0.690','0.700');
        OpMargin=New-DecimalArray @('0.080','0.050','0.010','-0.020','-0.010','0.000','0.010','0.020','0.030','0.045');
        Sbc=New-DecimalArray @('0.155','0.160','0.165','0.165','0.160','0.155','0.150','0.145','0.140','0.135');
        DA=New-DecimalArray @('0.095','0.090','0.085','0.080','0.075','0.070','0.065','0.060','0.055','0.050');
        Capex=New-DecimalArray @('0.025','0.025','0.025','0.025','0.028','0.032','0.037','0.042','0.048','0.055');
        Tax=New-DecimalArray @('0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250');
        WcFunding=D '0.20'; OtherReinvestment=D '0';
        CrpoGrowth=New-DecimalArray @('0.06','0.04','-0.02','-0.04','-0.03','-0.02','-0.01','0.00','0.01','0.01');
        AiShare=New-DecimalArray @('0.08','0.09','0.10','0.10','0.10','0.10','0.11','0.11','0.12','0.12');
        AcqAcv=New-DecimalArray @('0.40','0.45','0.45','0.40','0.35','0.30','0.30','0.30','0.30','0.30');
        Impairment=New-DecimalArray @('0','0','1.00','2.00','2.50','2.50','2.50','2.50','2.50','2.50');
        DefaultPeriod=0
    }
)

function Build-Outcome([object]$Outcome, [decimal]$LeverageShare, [decimal]$DiscountRate) {
    $rows = @()
    $subscription = [decimal]0
    $previousRevenue = $ttmRevenue
    $openingDebt = $grossDebt
    $openingNwc = $initialNwc
    $openingLongAssets = $initialLongOperatingAssets
    $discountFactor = [decimal]1
    $pv = [decimal]0

    $p1Revenue = $q4TotalEstimate * $remainingQ4Fraction + $Outcome.Q2027[0] + $Outcome.Q2027[1] + $Outcome.Q2027[2] + $Outcome.Q2027[3] * $firstQ4Fraction

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($i -eq 0) {
            $totalRevenue = $p1Revenue
            $subscription = $totalRevenue / ([decimal]1 + $Outcome.Services[$i])
        } else {
            $subscription = $subscription * ([decimal]1 + $Outcome.SubGrowth[$i])
            $totalRevenue = $subscription * ([decimal]1 + $Outcome.Services[$i])
        }
        $servicesRevenue = $totalRevenue - $subscription
        $grossProfit = $totalRevenue * $Outcome.GrossMargin[$i]
        $operatingIncome = $totalRevenue * $Outcome.OpMargin[$i]
        $sbc = $totalRevenue * $Outcome.Sbc[$i]
        $interest = $openingDebt * $debtRatePath[$i]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $Outcome.Tax[$i] } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $totalRevenue * $Outcome.DA[$i]
        $capex = $totalRevenue * $Outcome.Capex[$i]
        $wcInvestment = -$Outcome.WcFunding * ($totalRevenue - $previousRevenue)
        $otherReinvestment = $totalRevenue * $Outcome.OtherReinvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $LeverageShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $closingNwc = $openingNwc + $wcInvestment
        $closingLongAssets = $openingLongAssets + $capex - $da + $otherReinvestment
        $closingIc = $closingNwc + $closingLongAssets
        $closingDebt = $openingDebt + $netBorrowing
        $discountFactor = $discountFactor * ([decimal]1 + $DiscountRate)
        $pvCash = $ownerCash / $discountFactor
        $pv += $pvCash
        $grossAdd = $Outcome.SubGrowth[$i] + ([decimal]1 - $Outcome.Renewal[$i])

        $rows += [pscustomobject]@{
            Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');
            Subscription=$subscription; Services=$servicesRevenue; Revenue=$totalRevenue;
            SubGrowth=$Outcome.SubGrowth[$i]; Renewal=$Outcome.Renewal[$i]; GrossAdd=$grossAdd;
            GrossProfit=$grossProfit; GrossMargin=$Outcome.GrossMargin[$i];
            OperatingIncome=$operatingIncome; OpMargin=$Outcome.OpMargin[$i]; SBC=$sbc; SbcRate=$Outcome.Sbc[$i];
            OpeningDebt=$openingDebt; InterestRate=$debtRatePath[$i]; Interest=$interest;
            Pretax=$pretax; Tax=$tax; TaxRate=$Outcome.Tax[$i]; NetIncome=$netIncome;
            DA=$da; DARate=$Outcome.DA[$i]; Capex=$capex; CapexRate=$Outcome.Capex[$i];
            WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerMargin=$ownerCash/$totalRevenue;
            ClosingNwc=$closingNwc; ClosingLongAssets=$closingLongAssets; ClosingIC=$closingIc; ClosingDebt=$closingDebt;
            DiscountFactor=$discountFactor; PVCash=$pvCash; CrpoGrowth=$Outcome.CrpoGrowth[$i];
            AiShare=$Outcome.AiShare[$i]; AcqAcv=$Outcome.AcqAcv[$i]; Impairment=$Outcome.Impairment[$i]
        }
        $previousRevenue = $totalRevenue
        $openingDebt = $closingDebt
        $openingNwc = $closingNwc
        $openingLongAssets = $closingLongAssets
    }

    # Forward terminal year from P10 at g, with P10 operating ratios and the same financing share.
    $last = $rows[-1]
    $g = $Outcome.TerminalGrowth
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalSubscription = $last.Subscription * ([decimal]1 + $g)
    $terminalServices = $terminalRevenue - $terminalSubscription
    $terminalOperatingIncome = $terminalRevenue * $Outcome.OpMargin[9]
    $terminalInterest = $last.ClosingDebt * $debtRatePath[9]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Outcome.Tax[9] } else { [decimal]0 }
    $terminalNi = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $Outcome.DA[9]
    $terminalCapex = $terminalRevenue * $Outcome.Capex[9]
    $terminalWc = -$Outcome.WcFunding * ($terminalRevenue - $last.Revenue)
    $terminalOther = $terminalRevenue * $Outcome.OtherReinvestment
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = $LeverageShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $equityValue = $pv + $pvTerminal + $excessAssets
    $perShareValue = $equityValue / $shares

    # Pre-fade sensitivity: grow P10 at g, but use P8 operating/capex/D&A ratios.
    $preFadeIndex = 7
    $pfOp = $terminalRevenue * $Outcome.OpMargin[$preFadeIndex]
    $pfInterest = $terminalInterest
    $pfPretax = $pfOp - $pfInterest
    $pfTax = if ($pfPretax -gt 0) { $pfPretax * $Outcome.Tax[$preFadeIndex] } else { [decimal]0 }
    $pfNi = $pfPretax - $pfTax
    $pfDa = $terminalRevenue * $Outcome.DA[$preFadeIndex]
    $pfCapex = $terminalRevenue * $Outcome.Capex[$preFadeIndex]
    $pfWc = -$Outcome.WcFunding * ($terminalRevenue - $last.Revenue)
    $pfNetInvestment = $pfCapex - $pfDa + $pfWc
    $pfBorrowing = $LeverageShare * $pfNetInvestment
    $pfOwnerCash = $pfNi + $pfDa - $pfCapex - $pfWc + $pfBorrowing
    $pfTv = $pfOwnerCash / ($DiscountRate - $g)
    $pfEquityValue = $pv + $pfTv / $last.DiscountFactor + $excessAssets

    # Terminal return checks: total reinvestment/NOPAT and balance-sheet marginal return.
    $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $Outcome.Tax[9])
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    $impliedReturnNewCapital = $g / $terminalReinvestmentRate
    $terminalClosingIc = $last.ClosingIC + $terminalNetInvestment
    $balanceSheetRoic = $terminalNopat / (($last.ClosingIC + $terminalClosingIc) / (D '2'))
    $equityReinvestment = ([decimal]1 - $LeverageShare) * $terminalNetInvestment
    $equityReinvestmentRate = $equityReinvestment / $terminalNi

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PVCash=$pv; PVTerminal=$pvTerminal; TerminalValue=$terminalValue;
        EquityValue=$equityValue; PerShare=$perShareValue; P1Revenue=$p1Revenue;
        TerminalRevenue=$terminalRevenue; TerminalSubscription=$terminalSubscription; TerminalServices=$terminalServices;
        TerminalOpMargin=$Outcome.OpMargin[9]; TerminalDA=$terminalDa; TerminalCapex=$terminalCapex;
        TerminalWC=$terminalWc; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing;
        TerminalOwnerCash=$terminalOwnerCash; TerminalNopat=$terminalNopat;
        ReinvestmentRate=$terminalReinvestmentRate; ImpliedReturn=$impliedReturnNewCapital;
        BalanceSheetRoic=$balanceSheetRoic; EquityReinvestmentRate=$equityReinvestmentRate;
        PreFadePerShare=$pfEquityValue/$shares
    }
}

Write-Output "`nCOMMON CONSTANTS"
Write-Output ('Treasury={0}; ERP={1}; r={2}' -f (Pct $treasury10Y), (Pct $impliedErp), (Pct $r))
Write-Output ('Invested capital = equity {0} + gross debt {1} - excess assets {2} = {3}; L = {4}' -f $bookEquity,$grossDebt,$excessAssets,$initialInvestedCapital,(Pct $L))
Write-Output ('Opening operating NWC={0}; opening net long operating assets={1}; shares={2}' -f $initialNwc,$initialLongOperatingAssets,$shares)
Write-Output ('P1 timing fractions: Q4-2026 remaining={0}; Q4-2027 first portion={1}' -f $remainingQ4Fraction,$firstQ4Fraction)
Write-Output ('TTM after-tax operating return / opening IC: reported={0}; one-off-normalized reference={1}' -f (Pct $ttmReportedAfterTaxReturnOnIc),(Pct $ttmNormalizedAfterTaxReturnOnIc))
Write-Output ('Q3 annualized run rate: revenue={0}; ex-one-off operating margin={1}; capex/revenue={2}; D&A/revenue={3}; effective tax={4}' -f $q3AnnualizedRevenue,(Pct $q3ExOneOffOperatingMargin),(Pct $q3CapexRate),(Pct $q3DaRate),(Pct $q3EffectiveTaxRate))

$modelResults = @()
foreach ($outcome in $outcomes) {
    $result = Build-Outcome $outcome $L $r
    $noBorrow = Build-Outcome $outcome (D '0') $r
    $lowRate = Build-Outcome $outcome $L ($r - (D '0.01'))
    $highRate = Build-Outcome $outcome $L ($r + (D '0.01'))
    $result | Add-Member -NotePropertyName NoBorrowPerShare -NotePropertyValue $noBorrow.PerShare
    $result | Add-Member -NotePropertyName LowRatePerShare -NotePropertyValue $lowRate.PerShare
    $result | Add-Member -NotePropertyName HighRatePerShare -NotePropertyValue $highRate.PerShare
    $modelResults += $result

    Write-Output ("`n{0} {1} - INCOME SCHEDULE" -f $outcome.ID,$outcome.Name)
    $incomeRows = @()
    foreach ($x in $result.Rows) {
        $incomeRows += ,@($x.Period,$x.End,(Num $x.Subscription),(Num $x.Services),(Num $x.Revenue),(Pct $x.GrossMargin),(Num $x.GrossProfit),(Pct $x.OpMargin),(Num $x.OperatingIncome),(Num $x.Interest),(Num $x.Pretax),(Num $x.Tax),(Num $x.NetIncome))
    }
    Write-Table @('P','End','Subscription','Services','Revenue','GM','Gross profit','OM','Op income','Interest','Pretax','Tax','NI common') $incomeRows

    Write-Output ("`n{0} {1} - OWNER CASH AND OPERATING BALANCE SHEET" -f $outcome.ID,$outcome.Name)
    $cashRows = @()
    foreach ($x in $result.Rows) {
        $cashRows += ,@($x.Period,(Num $x.NetIncome),(Num $x.DA),(Num $x.Capex),(Num $x.WcInvestment),(Num $x.OtherReinvestment),(Num $x.NetInvestment),(Num $x.NetBorrowing),(Num $x.OwnerCash),(Pct $x.OwnerMargin),(Num $x.ClosingNwc),(Num $x.ClosingLongAssets),(Num $x.ClosingIC),(Num $x.ClosingDebt))
    }
    Write-Table @('P','NI','D&A','Capex','WC inv.','Other reinv.','Net inv.','Net borrowing','Owner cash','Owner margin','Close NWC','Close long op. assets','Close IC','Close debt') $cashRows

    Write-Output ("`n{0} {1} - PARTITION TEST VARIABLES" -f $outcome.ID,$outcome.Name)
    $testRows = @()
    foreach ($x in $result.Rows) {
        $displacementPeriodPass = if ($x.SubGrowth -le (D '0.05') -and ($x.Renewal -lt (D '0.94') -or $x.CrpoGrowth -lt 0)) { 1 } else { 0 }
        $acqConditionCount = 0
        if ($x.Impairment -ge (D '3')) { $acqConditionCount++ }
        if ($x.OwnerMargin -lt (D '0.12')) { $acqConditionCount++ }
        $acqThreshold = if ($x.Period -le 5) { D '1' } else { D '2' }
        if ($x.AcqAcv -lt $acqThreshold) { $acqConditionCount++ }
        $o1Gate = if ($x.Period -eq 5 -and $x.AiShare -ge (D '0.25') -and $x.Subscription -ge (D '30000') -and $x.OwnerMargin -ge (D '0.18')) { 1 } else { 0 }
        $testRows += ,@($x.Period,$x.End,(Pct $x.SubGrowth),(Pct $x.Renewal),(Pct $x.CrpoGrowth),(Pct $x.AiShare),(Num ($x.Subscription/(D '1000'))),(Pct $x.OwnerMargin),(Num $x.AcqAcv),(Num $x.Impairment),$displacementPeriodPass,$acqConditionCount,$o1Gate,0)
    }
    Write-Table @('P','End','Sub growth','Renewal','cRPO growth','AI ACV share','Sub rev $bn','Owner margin','Acq ACV $bn','Cum. impair $bn','O4 period pass','O3 count','O1 P5 gate','Default') $testRows

    Write-Output ("`n{0} VALUATION" -f $outcome.ID)
    Write-Output ('PV explicit={0}; PV terminal={1}; excess assets={2}; equity={3}; per share={4}; no-net-borrowing per share={5}' -f (Num $result.PVCash),(Num $result.PVTerminal),(Num $excessAssets),(Num $result.EquityValue),(PerShare $result.PerShare),(PerShare $result.NoBorrowPerShare))
    Write-Output ('Rate sensitivity: r-100bp={0}; r={1}; r+100bp={2}; P8-ratios terminal sensitivity={3}' -f (PerShare $result.LowRatePerShare),(PerShare $result.PerShare),(PerShare $result.HighRatePerShare),(PerShare $result.PreFadePerShare))
    Write-Output ('Terminal: revenue={0}; op margin={1}; D&A={2}; capex={3}; WC inv={4}; net inv={5}; net borrowing={6}; owner cash={7}; total reinvestment rate={8}; g/reinvestment={9}; balance-sheet ROIC={10}; equity reinvestment rate={11}' -f (Num $result.TerminalRevenue),(Pct $result.TerminalOpMargin),(Num $result.TerminalDA),(Num $result.TerminalCapex),(Num $result.TerminalWC),(Num $result.TerminalNetInvestment),(Num $result.TerminalNetBorrowing),(Num $result.TerminalOwnerCash),(Pct $result.ReinvestmentRate),(Pct $result.ImpliedReturn),(Pct $result.BalanceSheetRoic),(Pct $result.EquityReinvestmentRate))
}

# O5 is a restructuring mechanism, not a going-concern DCF. The representative path
# assumes no distributions before a P3 payment default and zero recovery for common.
$o5Probability = D '0.01'
$o5UnflooredEquity = D '0'
$o5PerShare = [decimal]0

Write-Output "`nO5 Capital Distress - RESTRUCTURING PATH"
$o5Rows = @()
$o5Rows += ,@(1,$valuationDate.AddYears(1).ToString('yyyy-MM-dd'),'Commercial paper rolled only through liquidity use; no common distribution','0',0)
$o5Rows += ,@(2,$valuationDate.AddYears(2).ToString('yyyy-MM-dd'),'Operating/acquisition shock exhausts refinancing capacity; no common distribution','0',0)
$o5Rows += ,@(3,$valuationDate.AddYears(3).ToString('yyyy-MM-dd'),'Payment default not cured within 30 days; restructuring waterfall','0',1)
Write-Table @('P','End','Observable condition','Common receipt','Pass') $o5Rows
Write-Output ('O5 unfloored equity={0}; floor-applied equity={1}; per share={2}. Existing assets, including excess assets, are in the debtor estate and are not added again to a zero common recovery.' -f $o5UnflooredEquity,[decimal]0,(PerShare $o5PerShare))

$weightedValue = [decimal]0
foreach ($result in $modelResults) { $weightedValue += $result.Outcome.Probability * $result.PerShare }
$weightedValue += $o5Probability * $o5PerShare
$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + $o5Probability

Write-Output "`nOUTCOME SUMMARY"
$summaryRows = @()
foreach ($result in $modelResults) {
    $summaryRows += ,@($result.Outcome.ID,$result.Outcome.Name,(Pct $result.Outcome.Probability),(PerShare $result.PerShare),(PerShare $result.NoBorrowPerShare))
}
$summaryRows += ,@('O5','Capital Distress',(Pct $o5Probability),(PerShare $o5PerShare),(PerShare $o5PerShare))
Write-Table @('ID','Name','Probability','Per-share value','No-net-borrowing value') $summaryRows
Write-Output ('Probability sum={0}; weighted scenario value per share={1}' -f $probabilitySum,(PerShare $weightedValue))
