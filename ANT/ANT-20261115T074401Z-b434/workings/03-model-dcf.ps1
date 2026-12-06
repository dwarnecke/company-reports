$ErrorActionPreference = 'Stop'

# Anthropic, PBC (ANT) model-stage DCF. Monetary amounts are USD millions;
# customer counts are thousands; average spend is USD millions per customer.

[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedErp = 0.0441
[decimal]$Hurdle = $Treasury10Y + $ImpliedErp
[decimal]$TerminalRealGrowth = 0.018
[decimal]$TerminalInflation = 0.020
[decimal]$TerminalGrowth = (1 + $TerminalRealGrowth) * (1 + $TerminalInflation) - 1
[decimal]$Shares = 18012.993379
[decimal]$ExcessAssets = 61145

[decimal]$OperatingCash = 70700
[decimal]$RestrictedCash = 2540
[decimal]$AccountsReceivable = 7892
[decimal]$Prepaids = 1283
[decimal]$OperatingPayables = 9077
[decimal]$DeferredRevenue = 1971
[decimal]$OpeningNonCashNwc = $AccountsReceivable + $Prepaids - $OperatingPayables - $DeferredRevenue
[decimal]$OpeningNetPpe = 3061
[decimal]$OpeningOtherNetAssets = 4211
[decimal]$OperatingLeaseNetAsset = 29
[decimal]$OpeningInvestedCapital = $OperatingCash + $RestrictedCash + $OpeningNonCashNwc + $OpeningNetPpe + $OpeningOtherNetAssets + $OperatingLeaseNetAsset
[decimal]$OpeningDebt = 1674
[decimal]$Leverage = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningNol = 8200
[decimal]$DebtRate = 0.066
[decimal]$CashTaxOnRevenue = 0.01
[decimal]$FederalTaxRate = 0.21
[decimal]$NolUseLimit = 0.80
[decimal]$TerminalTaxRate = 0.24

$ValuationDate = [datetime]'2026-11-15'
$PeriodEnds = 1..10 | ForEach-Object { $ValuationDate.AddYears($_).ToString('yyyy-MM-dd') }
[decimal]$RemainingDays2026 = 46
[decimal]$DaysAfter2026 = 319
[decimal]$OctoberRunRate = 81000

function D([string]$v) { return [decimal]::Parse($v, [Globalization.CultureInfo]::InvariantCulture) }

function New-Scenario {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$CustomerK, [decimal[]]$AverageSpend, [decimal[]]$LongTail,
        [decimal[]]$OperatingMargin, [decimal[]]$CapexRatio, [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$NwcRatio, [decimal[]]$OperatingCashPath,
        [decimal[]]$ComputeRatio, [decimal[]]$PersonnelRatio, [decimal[]]$SalesRatio,
        [decimal[]]$OtherExpenseRatio, [decimal[]]$SbcRatio,
        [decimal]$LendingShare, [decimal]$TerminalRonicCeiling, [int]$EventYear = 0
    )
        [pscustomobject]@{
            Id=$Id; Name=$Name; Probability=$Probability; CustomerK=$CustomerK; AverageSpend=$AverageSpend;
            LongTail=$LongTail; OperatingMargin=$OperatingMargin; CapexRatio=$CapexRatio;
            OtherReinvestmentRatio=$OtherReinvestmentRatio; NwcRatio=$NwcRatio;
            OperatingCashPath=$OperatingCashPath; ComputeRatio=$ComputeRatio; PersonnelRatio=$PersonnelRatio;
            SalesRatio=$SalesRatio; OtherExpenseRatio=$OtherExpenseRatio; SbcRatio=$SbcRatio;
            LendingShare=$LendingShare; TerminalRonicCeiling=$TerminalRonicCeiling; EventYear=$EventYear
        }
}

# Period 1 is explicitly built from the 46 days remaining in 2026 at the October
# run rate and 319 days at each outcome's FY2027 mechanism-specific anchor.
[decimal]$O1P1 = ($OctoberRunRate * $RemainingDays2026 + 120000 * $DaysAfter2026) / 365
[decimal]$O2P1 = ($OctoberRunRate * $RemainingDays2026 + 100000 * $DaysAfter2026) / 365
[decimal]$O3P1 = ($OctoberRunRate * $RemainingDays2026 + 80000 * $DaysAfter2026) / 365
[decimal]$O4P1 = ($OctoberRunRate * $RemainingDays2026 + 70000 * $DaysAfter2026) / 365

$ScenarioO1 = New-Scenario -Id 'O1' -Name 'Agent Standard' -Probability (D '0.30') `
      -CustomerK ((D '20'),(D '28'),(D '38'),(D '50'),(D '60'),(D '70'),(D '80'),(D '88'),(D '95'),(D '100')) `
      -AverageSpend ((D '4'),(D '4.5'),(D '5'),(D '5.2'),(D '5.4'),(D '5.5'),(D '5.5'),(D '5.5'),(D '5.5'),(D '5.5')) `
      -LongTail (($O1P1-(D '80000')),(D '44000'),(D '50000'),(D '60000'),(D '76000'),(D '85000'),(D '90000'),(D '96000'),(D '97500'),(D '100000')) `
      -OperatingMargin ((D '0.145'),(D '0.22'),(D '0.28'),(D '0.34'),(D '0.38'),(D '0.41'),(D '0.43'),(D '0.44'),(D '0.45'),(D '0.45')) `
      -CapexRatio ((D '0.12'),(D '0.15'),(D '0.18'),(D '0.22'),(D '0.25'),(D '0.26'),(D '0.27'),(D '0.27'),(D '0.275'),(D '0.278')) `
      -OtherReinvestmentRatio ((D '0.04'),(D '0.04'),(D '0.045'),(D '0.05'),(D '0.055'),(D '0.06'),(D '0.065'),(D '0.07'),(D '0.075'),(D '0.08')) `
      -NwcRatio ((D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06'),(D '-0.06')) `
      -OperatingCashPath ((D '70700'),(D '65000'),(D '60000'),(D '55000'),(D '50000'),(D '45000'),(D '40000'),(D '35000'),(D '30000'),(D '25000')) `
      -ComputeRatio ((D '0.50'),(D '0.49'),(D '0.46'),(D '0.43'),(D '0.41'),(D '0.40'),(D '0.39'),(D '0.385'),(D '0.375'),(D '0.375')) `
      -PersonnelRatio ((D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.065'),(D '0.06'),(D '0.055'),(D '0.05'),(D '0.05'),(D '0.05')) `
      -SalesRatio ((D '0.12'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.085'),(D '0.08'),(D '0.075'),(D '0.075'),(D '0.075'),(D '0.075')) `
      -OtherExpenseRatio ((D '0.135'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05')) `
      -SbcRatio ((D '0.08'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.025'),(D '0.025'),(D '0.025'),(D '0.025')) `
      -LendingShare $Leverage -TerminalRonicCeiling (D '0.12')

$ScenarioO2 = New-Scenario -Id 'O2' -Name 'Multi-Model Utility' -Probability (D '0.45') `
      -CustomerK ((D '18'),(D '24'),(D '32'),(D '42'),(D '50'),(D '58'),(D '65'),(D '72'),(D '78'),(D '82')) `
      -AverageSpend ((D '3'),(D '3.2'),(D '3.4'),(D '3.5'),(D '3.6'),(D '3.7'),(D '3.8'),(D '3.8'),(D '3.8'),(D '3.8')) `
      -LongTail (($O2P1-(D '54000')),(D '53200'),(D '61200'),(D '73000'),(D '80000'),(D '75400'),(D '68000'),(D '61400'),(D '53600'),(D '48400')) `
      -OperatingMargin ((D '0.06'),(D '0.12'),(D '0.16'),(D '0.20'),(D '0.22'),(D '0.23'),(D '0.24'),(D '0.25'),(D '0.25'),(D '0.25')) `
      -CapexRatio ((D '0.10'),(D '0.14'),(D '0.18'),(D '0.22'),(D '0.24'),(D '0.25'),(D '0.25'),(D '0.26'),(D '0.27'),(D '0.272')) `
      -OtherReinvestmentRatio ((D '0.04'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.04')) `
      -NwcRatio ((D '-0.05'),(D '-0.045'),(D '-0.04'),(D '-0.035'),(D '-0.03'),(D '-0.025'),(D '-0.02'),(D '-0.015'),(D '-0.01'),(D '-0.005')) `
      -OperatingCashPath ((D '70700'),(D '68000'),(D '65000'),(D '62000'),(D '58000'),(D '54000'),(D '50000'),(D '46000'),(D '42000'),(D '38000')) `
      -ComputeRatio ((D '0.52'),(D '0.53'),(D '0.52'),(D '0.505'),(D '0.50'),(D '0.49'),(D '0.485'),(D '0.47'),(D '0.46'),(D '0.46')) `
      -PersonnelRatio ((D '0.11'),(D '0.10'),(D '0.09'),(D '0.085'),(D '0.08'),(D '0.075'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07')) `
      -SalesRatio ((D '0.14'),(D '0.13'),(D '0.12'),(D '0.11'),(D '0.10'),(D '0.10'),(D '0.095'),(D '0.09'),(D '0.09'),(D '0.09')) `
      -OtherExpenseRatio ((D '0.17'),(D '0.12'),(D '0.11'),(D '0.10'),(D '0.10'),(D '0.105'),(D '0.11'),(D '0.12'),(D '0.13'),(D '0.13')) `
      -SbcRatio ((D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.045'),(D '0.04'),(D '0.035'),(D '0.035'),(D '0.035')) `
      -LendingShare $Leverage -TerminalRonicCeiling $Hurdle

$ScenarioO3 = New-Scenario -Id 'O3' -Name 'Capacity Overhang' -Probability (D '0.20') `
      -CustomerK ((D '14'),(D '15'),(D '17'),(D '22'),(D '25'),(D '27'),(D '29'),(D '31'),(D '33'),(D '35')) `
      -AverageSpend ((D '2.8'),(D '2.7'),(D '2.6'),(D '2.8'),(D '2.9'),(D '3'),(D '3'),(D '3'),(D '3'),(D '3')) `
      -LongTail (($O3P1-(D '39200')),(D '37500'),(D '40800'),(D '53400'),(D '49500'),(D '45000'),(D '42000'),(D '39000'),(D '36000'),(D '35000')) `
      -OperatingMargin ((D '-0.08'),(D '-0.20'),(D '-0.25'),(D '-0.20'),(D '-0.12'),(D '-0.05'),(D '0'),(D '0.05'),(D '0.08'),(D '0.10')) `
      -CapexRatio ((D '0.12'),(D '0.18'),(D '0.22'),(D '0.25'),(D '0.25'),(D '0.23'),(D '0.20'),(D '0.18'),(D '0.185'),(D '0.187')) `
      -OtherReinvestmentRatio ((D '0.08'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.02'),(D '0.015'),(D '0.01')) `
      -NwcRatio ((D '-0.04'),(D '-0.02'),(D '0'),(D '0.02'),(D '0.04'),(D '0.05'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.02')) `
      -OperatingCashPath ((D '70700'),(D '70000'),(D '68000'),(D '65000'),(D '60000'),(D '55000'),(D '50000'),(D '45000'),(D '40000'),(D '35000')) `
      -ComputeRatio ((D '0.70'),(D '0.77'),(D '0.80'),(D '0.78'),(D '0.73'),(D '0.69'),(D '0.67'),(D '0.65'),(D '0.64'),(D '0.62')) `
      -PersonnelRatio ((D '0.12'),(D '0.13'),(D '0.14'),(D '0.13'),(D '0.12'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.09'),(D '0.09')) `
      -SalesRatio ((D '0.14'),(D '0.15'),(D '0.16'),(D '0.15'),(D '0.14'),(D '0.13'),(D '0.12'),(D '0.11'),(D '0.10'),(D '0.10')) `
      -OtherExpenseRatio ((D '0.12'),(D '0.15'),(D '0.15'),(D '0.14'),(D '0.13'),(D '0.12'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.09')) `
      -SbcRatio ((D '0.10'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.05'),(D '0.04'),(D '0.04')) `
      -LendingShare $Leverage -TerminalRonicCeiling $Hurdle

$ScenarioO4 = New-Scenario -Id 'O4' -Name 'Funding Restructuring' -Probability (D '0.05') `
      -CustomerK ((D '13'),(D '9'),(D '4'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -AverageSpend ((D '2.6'),(D '2.5'),(D '2.5'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -LongTail (($O4P1-(D '33800')),(D '22500'),(D '10000'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -OperatingMargin ((D '-0.19'),(D '-1.00'),(D '-2.00'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -CapexRatio ((D '0.12'),(D '0.06'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -OtherReinvestmentRatio ((D '0.05'),(D '0.03'),(D '0.01'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -NwcRatio ((D '-0.02'),(D '0.05'),(D '0.10'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -OperatingCashPath ((D '70700'),(D '70700'),(D '70700'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -ComputeRatio ((D '0.72'),(D '1.20'),(D '2.10'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -PersonnelRatio ((D '0.13'),(D '0.20'),(D '0.30'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -SalesRatio ((D '0.14'),(D '0.20'),(D '0.25'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -OtherExpenseRatio ((D '0.20'),(D '0.40'),(D '0.35'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -SbcRatio ((D '0.10'),(D '0.15'),(D '0.20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -LendingShare (D '0') -TerminalRonicCeiling $Hurdle -EventYear 3

$Scenarios = @($ScenarioO1,$ScenarioO2,$ScenarioO3,$ScenarioO4)

function Get-Depreciation {
    param([decimal[]]$Capex, [int]$Index)
    [decimal]$da = 0
    if ($Index -lt 4) { $da += $OpeningNetPpe / 4 }
    for ($j = 0; $j -le $Index; $j++) {
        [int]$age = $Index - $j
        if ($age -eq 0 -or $age -eq 4) { $da += $Capex[$j] / 8 }
        elseif ($age -ge 1 -and $age -le 3) { $da += $Capex[$j] / 4 }
    }
    return $da
}

function Get-Tax {
    param([decimal]$Pretax, [decimal]$Revenue, [decimal]$Nol)
    [decimal]$nolUsed = 0
    [decimal]$taxable = 0
    if ($Pretax -gt 0) {
        [decimal]$maxUse = $Pretax * $NolUseLimit
        $nolUsed = if ($Nol -lt $maxUse) { $Nol } else { $maxUse }
        $taxable = $Pretax - $nolUsed
    }
    [decimal]$tax = $Revenue * $CashTaxOnRevenue + $taxable * $FederalTaxRate
    return [pscustomobject]@{ Tax=$tax; NolUsed=$nolUsed; NolEnd=$Nol-$nolUsed }
}

function Build-Schedule {
    param($Scenario, [switch]$ZeroBorrowing, [switch]$HoldPreFade)

    $rows = @()
    [decimal[]]$capex = @(0,0,0,0,0,0,0,0,0,0,0)
    [decimal]$openingDebtLocal = $OpeningDebt
    [decimal]$openingWc = $OperatingCash + $RestrictedCash + $OpeningNonCashNwc
    [decimal]$openingPpe = $OpeningNetPpe
    [decimal]$openingOther = $OpeningOtherNetAssets
    [decimal]$nol = $OpeningNol
    [decimal]$openingIc = $OpeningInvestedCapital
    [decimal]$lending = if ($ZeroBorrowing) { 0 } else { $Scenario.LendingShare }
    [int]$years = if ($Scenario.EventYear -gt 0) { $Scenario.EventYear } else { 10 }

    for ($i=0; $i -lt $years; $i++) {
        [int]$ratioIndex = if ($HoldPreFade -and $i -ge 4) { 3 } else { $i }
        [decimal]$enterpriseRevenue = $Scenario.CustomerK[$i] * 1000 * $Scenario.AverageSpend[$i]
        [decimal]$revenue = $enterpriseRevenue + $Scenario.LongTail[$i]
        [decimal]$opMargin = $Scenario.OperatingMargin[$ratioIndex]
        [decimal]$opIncome = $revenue * $opMargin
        [decimal]$capexRatio = $Scenario.CapexRatio[$ratioIndex]
        $capex[$i] = $revenue * $capexRatio
        [decimal]$da = Get-Depreciation -Capex $capex -Index $i
        [decimal]$interest = $openingDebtLocal * $DebtRate
        [decimal]$pretax = $opIncome - $interest
        $taxResult = Get-Tax -Pretax $pretax -Revenue $revenue -Nol $nol
        [decimal]$tax = $taxResult.Tax
        $nol = $taxResult.NolEnd
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nwcRatio = $Scenario.NwcRatio[$ratioIndex]
        [decimal]$cashBalance = $Scenario.OperatingCashPath[$ratioIndex]
        [decimal]$closingWc = $cashBalance + $RestrictedCash + $revenue * $nwcRatio
        [decimal]$wcInvestment = $closingWc - $openingWc
        [decimal]$otherReinvestment = $revenue * $Scenario.OtherReinvestmentRatio[$ratioIndex]
        [decimal]$netInvestment = $capex[$i] - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $lending * $netInvestment
        if ($openingDebtLocal + $netBorrowing -lt 0) { $netBorrowing = -$openingDebtLocal }
        [decimal]$closingDebt = $openingDebtLocal + $netBorrowing
        [decimal]$ownerCash = $netIncome + $da - $capex[$i] - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingPpe = $openingPpe + $capex[$i] - $da
        [decimal]$closingOther = $openingOther + $otherReinvestment
        [decimal]$closingIc = $closingWc + $closingPpe + $closingOther + $OperatingLeaseNetAsset
        [decimal]$sbc = $revenue * $Scenario.SbcRatio[$ratioIndex]
        [decimal]$nopat = $opIncome * (1-$TerminalTaxRate)

        $rows += [pscustomobject]@{
            T=$i+1; End=$PeriodEnds[$i]; EnterpriseCustomersK=$Scenario.CustomerK[$i]; AverageSpend=$Scenario.AverageSpend[$i];
            EnterpriseRevenue=$enterpriseRevenue; LongTailRevenue=$Scenario.LongTail[$i]; Revenue=$revenue;
            Growth=if($i -eq 0){$null}else{($revenue/$rows[$i-1].Revenue)-1};
            Compute=$revenue*$Scenario.ComputeRatio[$ratioIndex]; Personnel=$revenue*$Scenario.PersonnelRatio[$ratioIndex];
            Sales=$revenue*$Scenario.SalesRatio[$ratioIndex]; OtherExpense=$revenue*$Scenario.OtherExpenseRatio[$ratioIndex];
            OperatingMargin=$opMargin; OperatingIncome=$opIncome; SBC=$sbc; Interest=$interest; Tax=$tax; NetIncome=$netIncome;
            DA=$da; Capex=$capex[$i]; WorkingCapitalInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
            OperatingCash=$cashBalance; NonCashNwc=$revenue*$nwcRatio; NetPpe=$closingPpe; OtherNetAssets=$closingOther;
            InvestedCapital=$closingIc; Debt=$closingDebt; Nopat=$nopat; Nol=$nol
        }
        $openingDebtLocal=$closingDebt; $openingWc=$closingWc; $openingPpe=$closingPpe; $openingOther=$closingOther; $openingIc=$closingIc
    }

    if ($Scenario.EventYear -gt 0) {
        return [pscustomobject]@{ Rows=$rows; Terminal=$null; ZeroBorrowing=[bool]$ZeroBorrowing; HoldPreFade=[bool]$HoldPreFade }
    }

    # Terminal year (period 11) starts with period-10 ratios and grows at nominal
    # potential GDP. Competitive capex is increased if needed so terminal RONIC
    # cannot exceed the scenario ceiling: r for O2/O3, 12% for O1 where the named
    # outcome-dependent IP and proprietary-task moats are assumed to endure.
    $i=10
    [int]$ratioIndex = if ($HoldPreFade) { 3 } else { 9 }
    [decimal]$rev10 = $rows[9].Revenue
    [decimal]$revenue11 = $rev10 * (1+$TerminalGrowth)
    [decimal]$opMargin11 = $Scenario.OperatingMargin[$ratioIndex]
    [decimal]$opIncome11 = $revenue11 * $opMargin11
    [decimal]$nopat11 = $opIncome11 * (1-$TerminalTaxRate)
    $capex[$i] = $revenue11 * $Scenario.CapexRatio[$ratioIndex]
    [decimal]$da11 = Get-Depreciation -Capex $capex -Index $i
    [decimal]$cash11 = $Scenario.OperatingCashPath[$ratioIndex]
    [decimal]$closingWc11 = $cash11 + $RestrictedCash + $revenue11 * $Scenario.NwcRatio[$ratioIndex]
    [decimal]$wcInvestment11 = $closingWc11 - ($rows[9].OperatingCash + $RestrictedCash + $rows[9].NonCashNwc)
    [decimal]$other11 = $revenue11 * $Scenario.OtherReinvestmentRatio[$ratioIndex]
    [decimal]$netInvestment11 = $capex[$i] - $da11 + $wcInvestment11 + $other11
    [decimal]$requiredNetInvestment = $nopat11 * $TerminalGrowth / $Scenario.TerminalRonicCeiling
    [decimal]$competitiveCapex = 0
    if ($netInvestment11 -lt $requiredNetInvestment) {
        $competitiveCapex = ($requiredNetInvestment - $netInvestment11) / (D '0.875')
        $capex[$i] += $competitiveCapex
        $da11 = Get-Depreciation -Capex $capex -Index $i
        $netInvestment11 = $capex[$i] - $da11 + $wcInvestment11 + $other11
    }
    [decimal]$netBorrowing11 = $lending * $netInvestment11
    [decimal]$interest11 = $rows[9].Debt * $DebtRate
    [decimal]$pretax11 = $opIncome11 - $interest11
    $taxResult11 = Get-Tax -Pretax $pretax11 -Revenue $revenue11 -Nol $rows[9].Nol
    [decimal]$tax11 = $taxResult11.Tax
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$ownerCash11 = $netIncome11 + $da11 - $capex[$i] - $wcInvestment11 - $other11 + $netBorrowing11
    [decimal]$ic11 = $rows[9].InvestedCapital + $netInvestment11
    [decimal]$reinvestmentRate = $netInvestment11 / $nopat11
    [decimal]$economicRonic = $TerminalGrowth / $reinvestmentRate
    [decimal]$balanceSheetRonic = ($nopat11-$rows[9].Nopat)/($ic11-$rows[9].InvestedCapital)

    $terminal = [pscustomobject]@{
        Revenue=$revenue11; Growth=$TerminalGrowth; OperatingMargin=$opMargin11; OperatingIncome=$opIncome11;
        Nopat=$nopat11; DA=$da11; Capex=$capex[$i]; CompetitiveCapex=$competitiveCapex;
        WorkingCapitalInvestment=$wcInvestment11; OtherReinvestment=$other11; NetInvestment=$netInvestment11;
        NetBorrowing=$netBorrowing11; Interest=$interest11; Tax=$tax11; NetIncome=$netIncome11; OwnerCash=$ownerCash11;
        InvestedCapital=$ic11; ReinvestmentRate=$reinvestmentRate; EconomicRonic=$economicRonic;
        BalanceSheetRonic=$balanceSheetRonic
    }
    return [pscustomobject]@{ Rows=$rows; Terminal=$terminal; ZeroBorrowing=[bool]$ZeroBorrowing; HoldPreFade=[bool]$HoldPreFade }
}

function Value-Schedule {
    param($Schedule, [decimal]$Rate)
    [decimal]$factor=1
    [decimal]$pvFlows=0
    foreach ($row in $Schedule.Rows) {
        $factor *= (1+$Rate)
        $pvFlows += $row.OwnerCash/$factor
    }
    [decimal]$terminalValue=0
    [decimal]$pvTerminal=0
    if ($null -ne $Schedule.Terminal) {
        $terminalValue = $Schedule.Terminal.OwnerCash/($Rate-$TerminalGrowth)
        $pvTerminal = $terminalValue/$factor
    }
    [decimal]$unfloored = $ExcessAssets + $pvFlows + $pvTerminal
    [decimal]$equity = if ($unfloored -gt 0) { $unfloored } else { 0 }
    [pscustomobject]@{ PvFlows=$pvFlows; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$Shares }
}

$Results = @()
foreach($s in $Scenarios) {
    $baseSchedule = Build-Schedule -Scenario $s
    $zeroSchedule = Build-Schedule -Scenario $s -ZeroBorrowing
    $baseValue = Value-Schedule -Schedule $baseSchedule -Rate $Hurdle
    $zeroValue = Value-Schedule -Schedule $zeroSchedule -Rate $Hurdle
    $lowRateValue = Value-Schedule -Schedule $baseSchedule -Rate ($Hurdle-(D '0.01'))
    $highRateValue = Value-Schedule -Schedule $baseSchedule -Rate ($Hurdle+(D '0.01'))
    $preFadeSchedule = if ($s.EventYear -eq 0) { Build-Schedule -Scenario $s -HoldPreFade } else { $baseSchedule }
    $preFadeValue = Value-Schedule -Schedule $preFadeSchedule -Rate $Hurdle
    $Results += [pscustomobject]@{ Scenario=$s; Schedule=$baseSchedule; Base=$baseValue; Zero=$zeroValue; LowRate=$lowRateValue; HighRate=$highRateValue; PreFade=$preFadeValue }
}

[decimal]$probabilitySum = ($Scenarios | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
[decimal]$weightedPerShare = 0
foreach($result in $Results) { $weightedPerShare += $result.Scenario.Probability * $result.Base.PerShare }

Write-Output ('CONSTANTS|Treasury={0:P4}|ERP={1:P4}|r={2:P4}|g={3:P4}|shares_m={4:F6}|excess_assets={5:F3}|operating_IC={6:F3}|debt={7:F3}|L={8:P6}|prob_sum={9:F12}|weighted_per_share={10:F6}' -f $Treasury10Y,$ImpliedErp,$Hurdle,$TerminalGrowth,$Shares,$ExcessAssets,$OpeningInvestedCapital,$OpeningDebt,$Leverage,$probabilitySum,$weightedPerShare)
Write-Output ('PERIOD1_INPUTS|days_2026={0}|days_2027={1}|october_run_rate={2:F3}|O1={3:F3}|O2={4:F3}|O3={5:F3}|O4={6:F3}' -f $RemainingDays2026,$DaysAfter2026,$OctoberRunRate,$O1P1,$O2P1,$O3P1,$O4P1)

foreach($result in $Results) {
    $s=$result.Scenario
    Write-Output ('OUTCOME|{0}|{1}|p={2:F4}|value={3:F6}|unfloored={4:F3}|zero_borrow_value={5:F6}|r_minus_100bp={6:F6}|r_plus_100bp={7:F6}|prefade_ratios={8:F6}' -f $s.Id,$s.Name,$s.Probability,$result.Base.PerShare,$result.Base.Unfloored,$result.Zero.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare,$result.PreFade.PerShare)
    foreach($row in $result.Schedule.Rows) {
        Write-Output ('ROW|{0}|{1}|{2}|cust_k={3:F3}|avg_spend={4:F3}|enterprise_rev={5:F3}|longtail_rev={6:F3}|revenue={7:F3}|growth={8}|compute={9:F3}|personnel={10:F3}|sales={11:F3}|other_opex={12:F3}|op_margin={13:P3}|op_income={14:F3}|sbc={15:F3}|interest={16:F3}|tax={17:F3}|net_income={18:F3}|da={19:F3}|capex={20:F3}|wc_inv={21:F3}|other_reinv={22:F3}|net_borrow={23:F3}|owner_cash={24:F3}|op_cash={25:F3}|noncash_nwc={26:F3}|net_ppe={27:F3}|other_net={28:F3}|IC={29:F3}|debt={30:F3}' -f $s.Id,$row.T,$row.End,$row.EnterpriseCustomersK,$row.AverageSpend,$row.EnterpriseRevenue,$row.LongTailRevenue,$row.Revenue,($(if($null -eq $row.Growth){'NA'}else{'{0:P3}' -f $row.Growth})),$row.Compute,$row.Personnel,$row.Sales,$row.OtherExpense,$row.OperatingMargin,$row.OperatingIncome,$row.SBC,$row.Interest,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.OperatingCash,$row.NonCashNwc,$row.NetPpe,$row.OtherNetAssets,$row.InvestedCapital,$row.Debt)
    }
    if ($null -ne $result.Schedule.Terminal) {
        $t=$result.Schedule.Terminal
        Write-Output ('TERMINAL|{0}|revenue={1:F3}|growth={2:P4}|op_margin={3:P3}|nopat={4:F3}|da={5:F3}|capex={6:F3}|competitive_capex={7:F3}|wc_inv={8:F3}|other_reinv={9:F3}|net_investment={10:F3}|net_borrow={11:F3}|owner_cash={12:F3}|IC={13:F3}|reinvestment_rate={14:P4}|economic_RONIC={15:P4}|BS_RONIC={16:P4}|TV={17:F3}|PV_TV={18:F3}|PV_flows={19:F3}' -f $s.Id,$t.Revenue,$t.Growth,$t.OperatingMargin,$t.Nopat,$t.DA,$t.Capex,$t.CompetitiveCapex,$t.WorkingCapitalInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.InvestedCapital,$t.ReinvestmentRate,$t.EconomicRonic,$t.BalanceSheetRonic,$result.Base.TerminalValue,$result.Base.PvTerminal,$result.Base.PvFlows)
    }
}
