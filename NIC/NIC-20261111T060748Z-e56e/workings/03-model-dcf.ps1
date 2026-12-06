$ErrorActionPreference = 'Stop'

# Nicolet Bankshares (NYSE: NIC) outcome DCF
# Valuation date: 2026-11-11
# Units: USD millions except per-share amounts and ratios.

function D([string]$x) { return [decimal]$x }
function DA([string]$x) { return @($x.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function DF([decimal]$x, [int]$n) {
    $f = [decimal]1
    1..$n | ForEach-Object { $f = $f * ([decimal]1 + $x) }
    return $f
}
function F2([decimal]$x) { return $x.ToString('0.00') }
function P2([decimal]$x) { return ($x * [decimal]100).ToString('0.00') + '%' }
function MaxD([decimal]$a, [decimal]$b) { if ($a -ge $b) { return $a } else { return $b } }
function AbsD([decimal]$x) { if ($x -lt (D '0')) { return -$x } else { return $x } }

# Common constants
$Treasury10Y = D '0.0498'       # U.S. Treasury, 2026-11-10
$ImpliedERP  = D '0.0441'       # Damodaran, 2026-11-01, TTM adjusted payout
$R = $Treasury10Y + $ImpliedERP
$TaxRate = D '0.215'
$Shares = D '21.397055'
$ExcessAssets = D '199.235'
$OpeningDebt = D '92.750'
$OpeningEquity = D '2234.240'
$OpeningInvestedCapital = $OpeningEquity + $OpeningDebt - $ExcessAssets
$L = $OpeningDebt / $OpeningInvestedCapital

# Operating balances at 2026-09-30, with research's excess cash removed.
$OpeningEarningAssets = D '13282.435' # operating cash 301.296 + AFS 1,980.623 + other investments 118.067 + loans 10,882.449
$OpeningLoans = D '10882.449'
$OpeningDeposits = D '12596.635'
$OpeningGrossFees = D '131.144'       # 3Q26 annualized noninterest income, excluding the $0.586m asset loss
$CapitalRate = D '0.113'              # company CET1 ratio at 2026-09-30
$OpeningCET1Capital = D '1391.815'
$RWAtoEarningAssets = ($OpeningCET1Capital / $CapitalRate) / $OpeningEarningAssets
$MSRReinvestmentRate = D '0.040'      # capitalized servicing rights / normalized fee income, rounded
$PhysicalDepRate = D '0.008'
$Durbin = DA '3.70,8.00,8.50,8.50,8.50,8.50,8.50,8.50,8.50,8.50'
$IntangibleAmort = DA '29.08,26.40,23.09,19.75,14.73,10.55,7.84,5.77,4.21,3.14'
$DebtRate = DA '0.0612,0.0580,0.0560,0.05575,0.05575,0.05575,0.05575,0.05575,0.05575,0.05575'
$PeriodEnds = @('2027-11-11','2028-11-11','2029-11-11','2030-11-11','2031-11-11','2032-11-11','2033-11-11','2034-11-11','2035-11-11','2036-11-11')

# Latest-quarter normalized annual run rate used in the period-1 comparison.
$RunRateRevenue = (D '174.430') * (D '4') - (D '7.876') * (D '4') - $ExcessAssets * (D '0.037') + (D '0.586') * (D '4')
$RunRateNetIncome = (D '67.790') * (D '4') - (((D '7.876') * (D '4')) + $ExcessAssets * (D '0.037')) * ([decimal]1 - $TaxRate)
$RunRateNetMargin = $RunRateNetIncome / $RunRateRevenue
$RunRateCapex = (D '10.987') * (D '12') / (D '9')
$RunRateIntangibleAmort = (D '5.959') * (D '4')
$CurrentStubRevenue = $RunRateRevenue * (D '50') / (D '365')

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [string]$EAGrowth, [string]$LoanGrowth, [string]$DepositGrowth, [string]$RelationshipGrowth,
        [string]$FeeGrowth, [string]$NIM, [string]$Efficiency, [string]$ProvisionRate,
        [string]$NCORate, [string]$NPAAssets, [string]$WholesaleFunding, [string]$CET1,
        [string]$CapexRate, [string]$SBCRate, [string]$RecapFlag,
        [bool]$AllowCapitalRelease
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        EAGrowth=DA $EAGrowth; LoanGrowth=DA $LoanGrowth; DepositGrowth=DA $DepositGrowth
        RelationshipGrowth=DA $RelationshipGrowth; FeeGrowth=DA $FeeGrowth; NIM=DA $NIM
        Efficiency=DA $Efficiency; ProvisionRate=DA $ProvisionRate; NCORate=DA $NCORate
        NPAAssets=DA $NPAAssets; WholesaleFunding=DA $WholesaleFunding; CET1=DA $CET1
        CapexRate=DA $CapexRate; SBCRate=DA $SBCRate; RecapFlag=DA $RecapFlag
        AllowCapitalRelease=$AllowCapitalRelease
    }
}

$Outcomes = @(
    New-Outcome -Id 'O1' -Name 'Platform Compounding' -Probability (D '0.33') -TerminalGrowth (D '0.030') `
      -EAGrowth '0.040,0.055,0.060,0.055,0.050,0.045,0.040,0.035,0.0325,0.030' `
      -LoanGrowth '0.045,0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.0325,0.030' `
      -DepositGrowth '0.040,0.052,0.055,0.050,0.045,0.040,0.035,0.030,0.030,0.030' `
      -RelationshipGrowth '0.045,0.055,0.055,0.050,0.045,0.040,0.035,0.030,0.030,0.030' `
      -FeeGrowth '0.060,0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.0325,0.030' `
      -NIM '0.0400,0.0405,0.0410,0.0408,0.0405,0.0400,0.0395,0.0390,0.0385,0.0380' `
      -Efficiency '0.515,0.505,0.495,0.490,0.490,0.500,0.515,0.525,0.535,0.545' `
      -ProvisionRate '0.0010,0.0012,0.0015,0.0017,0.0018,0.0018,0.0018,0.0018,0.0018,0.0018' `
      -NCORate '0.0003,0.0004,0.0005,0.0006,0.0007,0.0007,0.0008,0.0008,0.0008,0.0008' `
      -NPAAssets '0.0030,0.0030,0.0032,0.0033,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035' `
      -WholesaleFunding '0.030,0.028,0.027,0.027,0.027,0.028,0.028,0.029,0.030,0.030' `
      -CET1 '0.113,0.112,0.111,0.111,0.111,0.110,0.110,0.110,0.110,0.110' `
      -CapexRate '0.025,0.026,0.027,0.028,0.028,0.028,0.027,0.026,0.025,0.025' `
      -SBCRate '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
      -RecapFlag '0,0,0,0,0,0,0,0,0,0' -AllowCapitalRelease $true

    New-Outcome -Id 'O2' -Name 'Mature Regional' -Probability (D '0.45') -TerminalGrowth (D '0.025') `
      -EAGrowth '0.025,0.030,0.030,0.0275,0.025,0.025,0.0225,0.0225,0.0225,0.0225' `
      -LoanGrowth '0.025,0.030,0.030,0.0275,0.025,0.025,0.0225,0.0225,0.0225,0.0225' `
      -DepositGrowth '0.020,0.025,0.025,0.025,0.023,0.023,0.022,0.022,0.022,0.022' `
      -RelationshipGrowth '0.020,0.025,0.025,0.025,0.023,0.023,0.022,0.022,0.022,0.022' `
      -FeeGrowth '0.030,0.030,0.030,0.0275,0.025,0.025,0.025,0.025,0.025,0.025' `
      -NIM '0.0385,0.0380,0.0375,0.0372,0.0370,0.0368,0.0365,0.0362,0.0360,0.0358' `
      -Efficiency '0.550,0.560,0.570,0.575,0.580,0.585,0.590,0.595,0.600,0.600' `
      -ProvisionRate '0.0015,0.0020,0.0025,0.0025,0.0025,0.0025,0.0025,0.0025,0.0025,0.0025' `
      -NCORate '0.0005,0.0008,0.0010,0.0012,0.0012,0.0012,0.0012,0.0012,0.0012,0.0012' `
      -NPAAssets '0.0040,0.0045,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050' `
      -WholesaleFunding '0.040,0.045,0.050,0.050,0.050,0.050,0.050,0.050,0.050,0.050' `
      -CET1 '0.112,0.111,0.110,0.110,0.110,0.109,0.109,0.109,0.109,0.109' `
      -CapexRate '0.024,0.024,0.024,0.024,0.024,0.024,0.023,0.023,0.023,0.023' `
      -SBCRate '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
      -RecapFlag '0,0,0,0,0,0,0,0,0,0' -AllowCapitalRelease $true

    New-Outcome -Id 'O3' -Name 'Franchise Erosion' -Probability (D '0.12') -TerminalGrowth (D '0.015') `
      -EAGrowth '-0.020,-0.030,-0.020,0.000,0.010,0.015,0.015,0.015,0.015,0.015' `
      -LoanGrowth '-0.030,-0.040,-0.030,-0.010,0.005,0.010,0.010,0.010,0.010,0.010' `
      -DepositGrowth '-0.050,-0.060,-0.040,-0.010,0.000,0.010,0.010,0.010,0.010,0.010' `
      -RelationshipGrowth '-0.060,-0.070,-0.050,-0.020,0.000,0.010,0.010,0.010,0.010,0.010' `
      -FeeGrowth '-0.020,-0.040,-0.030,-0.010,0.010,0.015,0.015,0.015,0.015,0.015' `
      -NIM '0.0355,0.0335,0.0320,0.0315,0.0320,0.0325,0.0325,0.0325,0.0325,0.0325' `
      -Efficiency '0.620,0.670,0.710,0.720,0.700,0.680,0.670,0.660,0.650,0.640' `
      -ProvisionRate '0.0025,0.0035,0.0045,0.0035,0.0030,0.0025,0.0025,0.0025,0.0025,0.0025' `
      -NCORate '0.0008,0.0012,0.0015,0.0015,0.0012,0.0012,0.0012,0.0012,0.0012,0.0012' `
      -NPAAssets '0.0050,0.0060,0.0075,0.0080,0.0070,0.0060,0.0060,0.0060,0.0060,0.0060' `
      -WholesaleFunding '0.090,0.130,0.150,0.140,0.120,0.100,0.090,0.080,0.080,0.080' `
      -CET1 '0.109,0.105,0.102,0.102,0.103,0.104,0.104,0.104,0.104,0.104' `
      -CapexRate '0.020,0.019,0.018,0.018,0.019,0.020,0.020,0.020,0.020,0.020' `
      -SBCRate '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018' `
      -RecapFlag '0,0,0,0,0,0,0,0,0,0' -AllowCapitalRelease $false

    New-Outcome -Id 'O4' -Name 'Credit Impairment' -Probability (D '0.08') -TerminalGrowth (D '0.015') `
      -EAGrowth '0.000,-0.040,-0.040,-0.020,0.000,0.010,0.015,0.015,0.015,0.015' `
      -LoanGrowth '-0.010,-0.050,-0.050,-0.020,0.000,0.010,0.015,0.015,0.015,0.015' `
      -DepositGrowth '0.000,-0.020,-0.020,-0.010,0.000,0.010,0.012,0.012,0.012,0.012' `
      -RelationshipGrowth '-0.010,-0.020,-0.020,-0.010,0.000,0.010,0.012,0.012,0.012,0.012' `
      -FeeGrowth '0.000,-0.030,-0.030,-0.010,0.000,0.010,0.015,0.015,0.015,0.015' `
      -NIM '0.0370,0.0345,0.0325,0.0320,0.0325,0.0330,0.0332,0.0333,0.0334,0.0335' `
      -Efficiency '0.600,0.640,0.680,0.700,0.680,0.650,0.640,0.640,0.640,0.640' `
      -ProvisionRate '0.0075,0.0200,0.0240,0.0150,0.0075,0.0050,0.0035,0.0030,0.0025,0.0025' `
      -NCORate '0.0090,0.0130,0.0120,0.0080,0.0040,0.0025,0.0020,0.0015,0.0012,0.0012' `
      -NPAAssets '0.0120,0.0220,0.0280,0.0240,0.0180,0.0120,0.0090,0.0070,0.0060,0.0060' `
      -WholesaleFunding '0.050,0.060,0.070,0.070,0.060,0.050,0.050,0.050,0.050,0.050' `
      -CET1 '0.105,0.093,0.087,0.090,0.095,0.100,0.102,0.103,0.104,0.104' `
      -CapexRate '0.018,0.016,0.015,0.015,0.016,0.018,0.019,0.020,0.020,0.020' `
      -SBCRate '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018' `
      -RecapFlag '0,0,0,0,0,0,0,0,0,0' -AllowCapitalRelease $false
)

function Get-Input([object]$o, [string]$name, [int]$i, [bool]$NoFade) {
    $j = $i
    if ($NoFade -and $i -ge 5) { $j = 4 }
    return $o.$name[$j]
}

function Build-Forecast([object]$o, [bool]$ZeroBorrowing=$false, [bool]$NoFade=$false) {
    $ea = $OpeningEarningAssets; $loans = $OpeningLoans; $deposits = $OpeningDeposits
    $grossFees = $OpeningGrossFees; $relationshipIndex = D '100'; $debt = $OpeningDebt
    $investedCapital = $OpeningInvestedCapital; $df = D '1'; $pvCash = D '0'
    # Research's excess cash is added at time zero. Removing it also removes CET1,
    # so the schedule explicitly charges owners for any replacement capital.
    $regulatoryCapitalBalance = $OpeningCET1Capital - $ExcessAssets
    $rows = @(); $priorNCO = D '0'; $priorWindowStartLoans = $OpeningLoans
    $priorCreditTriple = $false; $priorErosionCondition = $false
    $metricStreak = 0

    for ($i=0; $i -lt 10; $i++) {
        $eaGrowth = Get-Input $o 'EAGrowth' $i $NoFade
        $loanGrowth = Get-Input $o 'LoanGrowth' $i $NoFade
        $depositGrowth = Get-Input $o 'DepositGrowth' $i $NoFade
        $relationshipGrowth = Get-Input $o 'RelationshipGrowth' $i $NoFade
        $feeGrowth = Get-Input $o 'FeeGrowth' $i $NoFade
        $nim = Get-Input $o 'NIM' $i $NoFade
        $eff = Get-Input $o 'Efficiency' $i $NoFade
        $provRate = Get-Input $o 'ProvisionRate' $i $NoFade
        $ncoRate = Get-Input $o 'NCORate' $i $NoFade
        $npaAssets = Get-Input $o 'NPAAssets' $i $NoFade
        $wholesale = Get-Input $o 'WholesaleFunding' $i $NoFade
        $cet1 = Get-Input $o 'CET1' $i $NoFade
        $capexRate = Get-Input $o 'CapexRate' $i $NoFade
        $sbcRate = Get-Input $o 'SBCRate' $i $NoFade
        $recap = Get-Input $o 'RecapFlag' $i $NoFade

        $startEA = $ea; $startLoans = $loans
        $endEA = $startEA * ([decimal]1 + $eaGrowth)
        $avgEA = ($startEA + $endEA) / [decimal]2
        $endLoans = $startLoans * ([decimal]1 + $loanGrowth)
        $avgLoans = ($startLoans + $endLoans) / [decimal]2
        $endDeposits = $deposits * ([decimal]1 + $depositGrowth)
        $relationshipIndex = $relationshipIndex * ([decimal]1 + $relationshipGrowth)
        $grossFees = $grossFees * ([decimal]1 + $feeGrowth)
        $fees = $grossFees - $Durbin[$i]

        $debtInterest = $debt * $DebtRate[$i]
        $niiAfterDebt = $avgEA * $nim
        $niiBeforeDebt = $niiAfterDebt + $debtInterest
        $revenue = $niiAfterDebt + $fees
        $dAndA = $IntangibleAmort[$i] + ($revenue * $PhysicalDepRate)
        $operatingExpense = $revenue * $eff
        $cashOperatingExpense = $operatingExpense - $dAndA
        $provision = $avgLoans * $provRate
        $preTax = $revenue - $operatingExpense - $provision
        $tax = $preTax * $TaxRate
        $netIncome = $preTax - $tax
        $sbc = $revenue * $sbcRate

        $capex = $revenue * $capexRate
        $requiredRegulatoryCapital = $cet1 * $endEA * $RWAtoEarningAssets
        $requiredChange = $requiredRegulatoryCapital - $regulatoryCapitalBalance
        if ($o.AllowCapitalRelease) { $regulatoryReinvestment = $requiredChange }
        else { $regulatoryReinvestment = MaxD (D '0') $requiredChange }
        $regulatoryCapitalBalance = $regulatoryCapitalBalance + $regulatoryReinvestment
        $msrReinvestment = $fees * $MSRReinvestmentRate
        $otherReinvestment = $regulatoryReinvestment + $msrReinvestment
        $workingCapital = D '0'
        $netInvestment = $capex - $dAndA + $workingCapital + $otherReinvestment
        if ($ZeroBorrowing) { $netBorrowing = D '0' } else { $netBorrowing = $L * $netInvestment }
        $ownerCash = $netIncome + $dAndA - $capex - $workingCapital - $otherReinvestment + $netBorrowing

        $endingDebt = $debt + $netBorrowing
        $endingInvestedCapital = $investedCapital + $netInvestment
        $avgAssets = ($avgEA / (D '0.895')) + $ExcessAssets
        $coreROA = $netIncome / $avgAssets
        $nco = $avgLoans * $ncoRate
        if ($i -eq 0) { $rollingTwoNCO = D '0' }
        else { $rollingTwoNCO = ($priorNCO + $nco) / $priorWindowStartLoans }

        $creditTriple = ($npaAssets -ge (D '0.020')) -and ($provRate -ge (D '0.010')) -and ($coreROA -lt (D '0.0075'))
        $o4Pass = ($rollingTwoNCO -ge (D '0.020')) -or ($creditTriple -and $priorCreditTriple)
        $erosionCondition = (($relationshipIndex -le (D '90')) -or ($wholesale -ge (D '0.12'))) -and (($nim -lt (D '0.034')) -or ($eff -gt (D '0.65')))
        $o3Pass = $erosionCondition -and $priorErosionCondition
        $metricPass = ($coreROA -ge (D '0.015')) -and ($nim -ge (D '0.038')) -and ($eff -le (D '0.55')) -and ($cet1 -ge (D '0.10'))
        if ($metricPass) { $metricStreak++ } else { $metricStreak = 0 }

        $df = $df * ([decimal]1 + $R)
        $pv = $ownerCash / $df
        $pvCash += $pv

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$PeriodEnds[$i]; StartEA=$startEA; EarningAssets=$endEA; EAGrowth=$eaGrowth
            StartLoans=$startLoans; Loans=$endLoans; LoanGrowth=$loanGrowth; Deposits=$endDeposits
            RelationshipIndex=$relationshipIndex; WholesaleFunding=$wholesale
            NIIBeforeDebt=$niiBeforeDebt; DebtInterest=$debtInterest; NII=$niiAfterDebt; NIM=$nim; FeeIncome=$fees; Revenue=$revenue
            Efficiency=$eff; CashOperatingExpense=$cashOperatingExpense; DandA=$dAndA; OperatingExpense=$operatingExpense
            Provision=$provision; ProvisionRate=$provRate; PreTax=$preTax; Tax=$tax; NetIncome=$netIncome; NetMargin=$netIncome/$revenue
            SBC=$sbc; Capex=$capex; WorkingCapital=$workingCapital; RegulatoryReinvestment=$regulatoryReinvestment
            RegulatoryCapital=$regulatoryCapitalBalance; MSRReinvestment=$msrReinvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            Debt=$endingDebt; InvestedCapital=$endingInvestedCapital; CoreROA=$coreROA; NCO=$nco; RollingTwoNCO=$rollingTwoNCO
            NPAAssets=$npaAssets; CET1=$cet1; RecapPass=[int]($recap -eq (D '1')); O4Pass=[int]$o4Pass
            O3Condition=[int]$erosionCondition; O3Pass=[int]$o3Pass; O1MetricPass=[int]$metricPass; O1MetricStreak=$metricStreak
            DiscountFactor=$df; PVCash=$pv
        }

        $priorNCO = $nco; $priorWindowStartLoans = $startLoans
        $priorCreditTriple = $creditTriple; $priorErosionCondition = $erosionCondition
        $ea=$endEA; $loans=$endLoans; $deposits=$endDeposits; $debt=$endingDebt; $investedCapital=$endingInvestedCapital
    }

    $last = $rows[-1]
    $g = $o.TerminalGrowth
    $avgEA11 = $last.EarningAssets * ([decimal]1 + ($g / [decimal]2))
    $loans11Avg = $last.Loans * ([decimal]1 + ($g / [decimal]2))
    $fee11 = $last.FeeIncome * ([decimal]1 + $g)
    $debtInterest11 = $last.Debt * $DebtRate[-1]
    $nii11 = $avgEA11 * $last.EAGrowth * [decimal]0 # initialize as decimal without hidden double
    $nii11 = $avgEA11 * (Get-Input $o 'NIM' 9 $NoFade)
    $revenue11 = $nii11 + $fee11
    $cashExpenseRatio = $last.CashOperatingExpense / $last.Revenue
    $dAndA11 = $revenue11 * $PhysicalDepRate
    $operatingExpense11 = ($revenue11 * $cashExpenseRatio) + $dAndA11
    $provision11 = $loans11Avg * (Get-Input $o 'ProvisionRate' 9 $NoFade)
    $preTax11 = $revenue11 - $operatingExpense11 - $provision11
    $tax11 = $preTax11 * $TaxRate
    $netIncome11 = $preTax11 - $tax11
    $capex11 = $revenue11 * (Get-Input $o 'CapexRate' 9 $NoFade)
    $regulatoryReinvestment11 = $last.RegulatoryCapital * $g
    $msrReinvestment11 = $fee11 * $MSRReinvestmentRate
    $otherReinvestment11 = $regulatoryReinvestment11 + $msrReinvestment11
    $netInvestment11 = $capex11 - $dAndA11 + $otherReinvestment11
    if ($ZeroBorrowing) { $netBorrowing11 = D '0' } else { $netBorrowing11 = $L * $netInvestment11 }
    $ownerCash11 = $netIncome11 + $dAndA11 - $capex11 - $otherReinvestment11 + $netBorrowing11
    $terminalValue = $ownerCash11 / ($R - $g)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquity = $pvCash + $pvTerminal + $ExcessAssets
    $equityValue = MaxD (D '0') $unflooredEquity
    $perShare = $equityValue / $Shares

    $ownerReinvestment11 = $netInvestment11 - $netBorrowing11
    $reinvestmentRate = $ownerReinvestment11 / $netIncome11
    $impliedRONC = $g / $reinvestmentRate
    $ownerInvestedCapital10 = $last.InvestedCapital - $last.Debt
    $balanceSheetReturn = $last.NetIncome / $ownerInvestedCapital10

    [pscustomobject]@{
        Outcome=$o; Rows=$rows; PVCash=$pvCash; TerminalRevenue=$revenue11; TerminalNII=$nii11
        TerminalMargin=$netIncome11/$revenue11; TerminalDandA=$dAndA11; TerminalCapex=$capex11
        TerminalWorkingCapital=(D '0'); TerminalOtherReinvestment=$otherReinvestment11
        TerminalNetInvestment=$netInvestment11; TerminalNetBorrowing=$netBorrowing11; TerminalOwnerCash=$ownerCash11
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity
        EquityValue=$equityValue; PerShare=$perShare; ReinvestmentRate=$reinvestmentRate
        ImpliedRONC=$impliedRONC; BalanceSheetReturn=$balanceSheetReturn
    }
}

function Value-At-Rate([object]$forecast, [decimal]$rate) {
    $pv = D '0'; $df = D '1'
    foreach ($row in $forecast.Rows) { $df = $df * ([decimal]1 + $rate); $pv += $row.OwnerCash / $df }
    $tv = $forecast.TerminalOwnerCash / ($rate - $forecast.Outcome.TerminalGrowth)
    $equity = $pv + ($tv / $df) + $ExcessAssets
    return ((MaxD (D '0') $equity) / $Shares)
}

$Results = @()
foreach ($o in $Outcomes) {
    $base = Build-Forecast $o $false $false
    $zero = Build-Forecast $o $true $false
    $noFade = Build-Forecast $o $false $true
    $Results += [pscustomobject]@{
        Outcome=$o; Base=$base; ZeroBorrow=$zero; NoFade=$noFade
        RateMinus100=Value-At-Rate $base ($R - (D '0.01'))
        RatePlus100=Value-At-Rate $base ($R + (D '0.01'))
    }
}

# Assertions required by the outcome definitions and probability policy.
$probabilitySum = ($Outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + (D '0.02')
if ((AbsD ($probabilitySum - (D '1'))) -gt (D '0.000000001')) { throw "Probabilities do not sum to one: $probabilitySum" }
if ($R -ne (D '0.0939')) { throw "Hurdle rate error: $R" }
$o1Check = $Results | Where-Object { $_.Outcome.Id -eq 'O1' }
$o3Check = $Results | Where-Object { $_.Outcome.Id -eq 'O3' }
$o4Check = $Results | Where-Object { $_.Outcome.Id -eq 'O4' }
$o1P1 = $o1Check.Base.Rows[0]; $o1P3 = $o1Check.Base.Rows[2]; $o1P10 = $o1Check.Base.Rows[9]
$o1GrowthPass = ($o1P3.Loans -ge ($o1P1.Loans * (D '1.04') * (D '1.04'))) -and ($o1P3.RelationshipIndex -ge ($o1P1.RelationshipIndex * (D '1.04') * (D '1.04')))
if (-not $o1GrowthPass -or $o1P3.O1MetricStreak -lt 3 -or $o1P10.CoreROA -lt (D '0.014') -or $o1P10.NIM -lt (D '0.036') -or $o1P10.Efficiency -gt (D '0.58')) { throw 'O1 forecast does not satisfy O1 tests' }
if (($o3Check.Base.Rows | Measure-Object -Property O3Pass -Maximum).Maximum -ne 1) { throw 'O3 forecast does not satisfy O3 tests' }
if (($o4Check.Base.Rows | Measure-Object -Property O4Pass -Maximum).Maximum -ne 1) { throw 'O4 forecast does not satisfy O4 tests' }

"CONSTANTS"
"r=$($R.ToString('0.0000')); Treasury=$($Treasury10Y.ToString('0.0000')); ERP=$($ImpliedERP.ToString('0.0000')); shares=$Shares; excess=$ExcessAssets; IC=$OpeningInvestedCapital; debt=$OpeningDebt; L=$($L.ToString('0.000000'))"
"Period-1 reference: normalized revenue=$(F2 $RunRateRevenue); normalized net income=$(F2 $RunRateNetIncome); normalized margin=$(P2 $RunRateNetMargin); 9M annualized capex=$(F2 $RunRateCapex); annualized disclosed intangible amortization=$(F2 $RunRateIntangibleAmort); 50-day stub revenue=$(F2 $CurrentStubRevenue)"
""
foreach ($result in $Results) {
    $b=$result.Base
    "OUTCOME $($result.Outcome.Id) $($result.Outcome.Name)"
    "Period|End|EA|Loans|NII|Fees|Revenue|Eff%|Provision|NetIncome|D&A|Capex|OtherReinv|NetBorrow|OwnerCash|Debt|IC|DF|PV"
    foreach ($x in $b.Rows) {
        "$($x.Period)|$($x.EndDate)|$(F2 $x.EarningAssets)|$(F2 $x.Loans)|$(F2 $x.NII)|$(F2 $x.FeeIncome)|$(F2 $x.Revenue)|$(P2 $x.Efficiency)|$(F2 $x.Provision)|$(F2 $x.NetIncome)|$(F2 $x.DandA)|$(F2 $x.Capex)|$(F2 $x.OtherReinvestment)|$(F2 $x.NetBorrowing)|$(F2 $x.OwnerCash)|$(F2 $x.Debt)|$(F2 $x.InvestedCapital)|$(F2 $x.DiscountFactor)|$(F2 $x.PVCash)"
    }
    "Terminal: revenue=$(F2 $b.TerminalRevenue); margin=$(P2 $b.TerminalMargin); D&A=$(F2 $b.TerminalDandA); capex=$(F2 $b.TerminalCapex); otherReinv=$(F2 $b.TerminalOtherReinvestment); netBorrow=$(F2 $b.TerminalNetBorrowing); ownerCash=$(F2 $b.TerminalOwnerCash); TV=$(F2 $b.TerminalValue); PVTV=$(F2 $b.PVTerminal)"
    "Value: unfloored=$(F2 $b.UnflooredEquity); perShare=$(F2 $b.PerShare); zeroBorrow=$(F2 $result.ZeroBorrow.PerShare); noFade=$(F2 $result.NoFade.PerShare); r-100=$(F2 $result.RateMinus100); r+100=$(F2 $result.RatePlus100)"
    "Terminal returns: reinvestRate=$(P2 $b.ReinvestmentRate); impliedRONC=$(P2 $b.ImpliedRONC); balanceSheetReturn=$(P2 $b.BalanceSheetReturn)"
    "Tests: period|relDepIndex|wholesale|NIM|eff|ROA|CET1|rolling2NCO|NPA|O5|O4|O3condition|O3|O1metric|streak"
    foreach ($x in $b.Rows) {
        "$($x.Period)|$(F2 $x.RelationshipIndex)|$(P2 $x.WholesaleFunding)|$(P2 ((Get-Input $result.Outcome 'NIM' ($x.Period-1) $false)))|$(P2 $x.Efficiency)|$(P2 $x.CoreROA)|$(P2 $x.CET1)|$(P2 $x.RollingTwoNCO)|$(P2 $x.NPAAssets)|$($x.RecapPass)|$($x.O4Pass)|$($x.O3Condition)|$($x.O3Pass)|$($x.O1MetricPass)|$($x.O1MetricStreak)"
    }
    ""
}

"O5 RECAP/RESOLUTION"
"Period|End|Pre-event common receipt|Common recovery|Qualifying event|Pass"
"1|2027-11-11|0.00|n/a|Capital retained during accelerating stress|0"
"2|2028-11-11|0.00|0.00|FDIC resolution or forced distressed recapitalization|1"
3..10 | ForEach-Object { "$_|$($PeriodEnds[$_-1])|0.00|0.00|Post-resolution|1" }
"O5 value: unfloored=0.00; floor=0.00; perShare=0.00"

""
"OUTCOME SUMMARY"
foreach ($result in $Results) {
    "$($result.Outcome.Id)|$($result.Outcome.Name)|$($result.Outcome.Probability)|$(F2 $result.Base.PerShare)|$(F2 $result.ZeroBorrow.PerShare)|$(F2 $result.NoFade.PerShare)|$(F2 $result.RateMinus100)|$(F2 $result.RatePlus100)"
}
"O5|Recap/Resolution|0.02|0.00|0.00|0.00|0.00|0.00"
$weighted = D '0'
foreach ($result in $Results) { $weighted += $result.Outcome.Probability * $result.Base.PerShare }
"Weighted scenario value=$(F2 $weighted)"
