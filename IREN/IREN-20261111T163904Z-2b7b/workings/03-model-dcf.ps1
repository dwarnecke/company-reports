[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

function D([string]$Text) { return [decimal]::Parse($Text, [System.Globalization.CultureInfo]::InvariantCulture) }
function Pow-Decimal([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    for ($i = 1; $i -le $Exponent; $i++) { $result *= $Base }
    return $result
}
function Max-Decimal([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A } return $B }
function F([decimal]$Value, [int]$Places = 3) { return $Value.ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture) }

# All monetary inputs and outputs are USD millions unless stated otherwise.
# Dates and common constants.
$ValuationDate = [datetime]'2026-11-11'
$Treasury10Y = D '0.0498'     # 4.98%, observed 2026-11-10
$ImpliedERP = D '0.0441'      # 4.41%, published/observed 2026-11-01
$R = $Treasury10Y + $ImpliedERP
$Shares = D '456.077478'      # million diluted shares
$ExcessAssets = D '2522'      # unrestricted cash above $1,000m operating minimum

# September 30, 2026 operating-capital reconstruction.
$TotalAssets = D '20613'
$OperatingLiabilities = D '5289' # AP/accruals 2,583 + deferred revenue 2,544 + other/tax/operating lease 162
$InvestedCapital0 = $TotalAssets - $ExcessAssets - $OperatingLiabilities
$Debt0 = (D '10041') + (D '311') # principal debt plus finance leases
$L = $Debt0 / $InvestedCapital0
$PPE0 = D '12344'
$NWC0 = D '-4185'
$OtherOperatingAssets0 = $InvestedCapital0 - $PPE0 - $NWC0

# Reproducibility tests required before the substantive calculations.
$ArithmeticTest = (D '0.1') + (D '0.2')
$DiscountTest = Pow-Decimal (D '1.10') 2
if ($ArithmeticTest -ne (D '0.3') -or $DiscountTest -ne (D '1.21')) { throw 'Decimal arithmetic test failed.' }

$Periods = 1..10 | ForEach-Object {
    [pscustomobject]@{ Period = $_; EndDate = $ValuationDate.AddYears($_).ToString('yyyy-MM-dd') }
}

# Period 1 is built from the four still-future intervals after the valuation date.
# The four day counts total 365: remaining current quarter, Q3 FY27, Q4 FY27, and first 134 days of FY28.
$P1Days = @((D '50'), (D '90'), (D '91'), (D '134'))
function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$P1MW, [decimal[]]$P1Rate,
        [decimal[]]$AverageMW, [decimal[]]$RevenuePerMW, [decimal[]]$BitcoinRevenue,
        [decimal[]]$EndMW, [decimal[]]$PostValuationMW, [int[]]$CustomerGroups,
        [decimal[]]$EbitdaMargin, [decimal[]]$SbcPct, [decimal[]]$Capex,
        [decimal[]]$NwcBalance, [decimal[]]$OtherReinvestment, [decimal[]]$DepRate,
        [decimal[]]$InterestRate, [decimal[]]$TaxRate, [decimal[]]$Impairment,
        [int[]]$MaterialReset, [int[]]$CreditorEvent,
        [decimal]$TerminalGrowth, [decimal]$TerminalRonic,
        [int]$PreFadePeriod, [decimal[]]$FinancingShare, [int]$AssetLife
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; P1MW=$P1MW; P1Rate=$P1Rate;
        AverageMW=$AverageMW; RevenuePerMW=$RevenuePerMW; BitcoinRevenue=$BitcoinRevenue;
        EndMW=$EndMW; PostValuationMW=$PostValuationMW; CustomerGroups=$CustomerGroups;
        EbitdaMargin=$EbitdaMargin; SbcPct=$SbcPct; Capex=$Capex; NwcBalance=$NwcBalance;
        OtherReinvestment=$OtherReinvestment; DepRate=$DepRate; InterestRate=$InterestRate;
        TaxRate=$TaxRate; Impairment=$Impairment; MaterialReset=$MaterialReset;
        CreditorEvent=$CreditorEvent; TerminalGrowth=$TerminalGrowth; TerminalRonic=$TerminalRonic;
        PreFadePeriod=$PreFadePeriod; FinancingShare=$FinancingShare; AssetLife=$AssetLife
    }
}

$L10 = 1..10 | ForEach-Object { $L }
$Zero10 = 1..10 | ForEach-Object { D '0' }

$Outcomes = @(
    (New-Outcome -Id 'S1' -Name 'Repeatable scale' -Probability (D '0.30') `
        -P1MW @((D '100'),(D '200'),(D '300'),(D '500')) -P1Rate @((D '10'),(D '13'),(D '14'),(D '14.5')) `
        -AverageMW @((D '320.54794520547945205479452055'),(D '900'),(D '1250'),(D '1500'),(D '1700'),(D '1750'),(D '1700'),(D '1650'),(D '1650'),(D '1650')) `
        -RevenuePerMW @((D '13.95612505390088475125485158'),(D '16'),(D '18'),(D '18'),(D '17'),(D '16'),(D '16'),(D '16'),(D '16.2'),(D '16.45')) `
        -BitcoinRevenue @((D '15'),$Zero10[1],$Zero10[2],$Zero10[3],$Zero10[4],$Zero10[5],$Zero10[6],$Zero10[7],$Zero10[8],$Zero10[9]) `
        -EndMW @((D '750'),(D '1100'),(D '1400'),(D '1600'),(D '1800'),(D '1750'),(D '1700'),(D '1650'),(D '1650'),(D '1650')) `
        -PostValuationMW @((D '300'),(D '650'),(D '950'),(D '1150'),(D '1350'),(D '1300'),(D '1200'),(D '1100'),(D '1000'),(D '900')) `
        -CustomerGroups @(2,3,3,4,4,4,4,4,4,4) `
        -EbitdaMargin @((D '0.38'),(D '0.43'),(D '0.46'),(D '0.46'),(D '0.44'),(D '0.44'),(D '0.43'),(D '0.42'),(D '0.40'),(D '0.39')) `
        -SbcPct @((D '0.10'),(D '0.06'),(D '0.04'),(D '0.03'),(D '0.025'),(D '0.022'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020')) `
        -Capex @((D '18000'),(D '12000'),(D '8000'),(D '6000'),(D '5000'),(D '4500'),(D '4000'),(D '3600'),(D '3300'),(D '3100')) `
        -NwcBalance @((D '-6000'),(D '-7000'),(D '-6500'),(D '-5000'),(D '-3500'),(D '-2500'),(D '-1500'),(D '-1000'),(D '-800'),(D '-700')) `
        -OtherReinvestment @((D '800'),(D '600'),(D '400'),(D '300'),(D '200'),(D '150'),(D '100'),(D '100'),(D '100'),(D '100')) `
        -DepRate @((D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15')) `
        -InterestRate @((D '0.025'),(D '0.0325'),(D '0.0375'),(D '0.0425'),(D '0.0475'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.050')) `
        -TaxRate @((D '0'),(D '0.05'),(D '0.12'),(D '0.18'),(D '0.22'),(D '0.24'),(D '0.25'),(D '0.25'),(D '0.25'),(D '0.25')) `
        -Impairment $Zero10 -MaterialReset @(0,0,0,0,0,0,0,0,0,0) -CreditorEvent @(0,0,0,0,0,0,0,0,0,0) `
        -TerminalGrowth (D '0.025') -TerminalRonic $R -PreFadePeriod 7 -FinancingShare $L10 -AssetLife 7),

    (New-Outcome -Id 'S2' -Name 'Finite buildout' -Probability (D '0.43') `
        -P1MW @((D '100'),(D '180'),(D '260'),(D '400')) -P1Rate @((D '10'),(D '13'),(D '13.5'),(D '13.5')) `
        -AverageMW @((D '269.15068493150684931506849315'),(D '625'),(D '725'),(D '725'),(D '675'),(D '625'),(D '600'),(D '600'),(D '600'),(D '600')) `
        -RevenuePerMW @((D '13.24421413409312262616915207'),(D '15'),(D '15'),(D '14'),(D '13'),(D '13'),(D '13'),(D '13'),(D '13'),(D '13')) `
        -BitcoinRevenue @((D '15'),$Zero10[1],$Zero10[2],$Zero10[3],$Zero10[4],$Zero10[5],$Zero10[6],$Zero10[7],$Zero10[8],$Zero10[9]) `
        -EndMW @((D '550'),(D '700'),(D '750'),(D '700'),(D '650'),(D '600'),(D '600'),(D '600'),(D '600'),(D '600')) `
        -PostValuationMW @((D '150'),(D '300'),(D '350'),(D '300'),(D '250'),(D '200'),(D '200'),(D '200'),(D '200'),(D '200')) `
        -CustomerGroups @(2,2,2,2,2,2,2,2,2,2) `
        -EbitdaMargin @((D '0.38'),(D '0.48'),(D '0.50'),(D '0.48'),(D '0.44'),(D '0.43'),(D '0.42'),(D '0.42'),(D '0.42'),(D '0.42')) `
        -SbcPct @((D '0.11'),(D '0.07'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03')) `
        -Capex @((D '14000'),(D '4000'),(D '2000'),(D '1500'),(D '1500'),(D '1300'),(D '1000'),(D '800'),(D '700'),(D '700')) `
        -NwcBalance @((D '-5500'),(D '-5500'),(D '-4500'),(D '-3000'),(D '-1800'),(D '-1000'),(D '-600'),(D '-400'),(D '-300'),(D '-250')) `
        -OtherReinvestment @((D '500'),(D '300'),(D '200'),(D '150'),(D '100'),(D '80'),(D '60'),(D '50'),(D '50'),(D '50')) `
        -DepRate @((D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15')) `
        -InterestRate @((D '0.025'),(D '0.035'),(D '0.0425'),(D '0.0475'),(D '0.050'),(D '0.0525'),(D '0.055'),(D '0.055'),(D '0.055'),(D '0.055')) `
        -TaxRate @((D '0'),(D '0'),(D '0.10'),(D '0.15'),(D '0.20'),(D '0.22'),(D '0.23'),(D '0.23'),(D '0.23'),(D '0.23')) `
        -Impairment $Zero10 -MaterialReset @(0,0,0,0,0,0,0,0,0,0) -CreditorEvent @(0,0,0,0,0,0,0,0,0,0) `
        -TerminalGrowth (D '0.015') -TerminalRonic (D '0.075') -PreFadePeriod 7 -FinancingShare $L10 -AssetLife 7),

    (New-Outcome -Id 'S3' -Name 'Contract reset' -Probability (D '0.20') `
        -P1MW @((D '95'),(D '150'),(D '220'),(D '300')) -P1Rate @((D '9'),(D '11'),(D '11'),(D '11.5')) `
        -AverageMW @((D '214.57534246575342465753424658'),(D '375'),(D '225'),(D '250'),(D '325'),(D '350'),(D '325'),(D '275'),(D '225'),(D '225')) `
        -RevenuePerMW @((D '11.13361320017833398646721238'),(D '11'),(D '9'),(D '9'),(D '10'),(D '10'),(D '9.5'),(D '9.5'),(D '9.5'),(D '9.64')) `
        -BitcoinRevenue @((D '15'),$Zero10[1],$Zero10[2],$Zero10[3],$Zero10[4],$Zero10[5],$Zero10[6],$Zero10[7],$Zero10[8],$Zero10[9]) `
        -EndMW @((D '500'),(D '250'),(D '200'),(D '300'),(D '350'),(D '350'),(D '300'),(D '250'),(D '225'),(D '225')) `
        -PostValuationMW @((D '100'),(D '150'),(D '50'),(D '100'),(D '150'),(D '150'),(D '100'),(D '75'),(D '50'),(D '50')) `
        -CustomerGroups @(2,2,1,1,2,2,2,2,2,2) `
        -EbitdaMargin @((D '0.30'),(D '0.35'),(D '0.20'),(D '0.25'),(D '0.32'),(D '0.34'),(D '0.30'),(D '0.27'),(D '0.26'),(D '0.26')) `
        -SbcPct @((D '0.13'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06')) `
        -Capex @((D '8000'),(D '1000'),(D '500'),(D '800'),(D '1000'),(D '900'),(D '700'),(D '600'),(D '500'),(D '500')) `
        -NwcBalance @((D '-5000'),(D '-3500'),(D '-1500'),(D '-800'),(D '-500'),(D '-300'),(D '-200'),(D '-150'),(D '-100'),(D '-75')) `
        -OtherReinvestment @((D '400'),(D '150'),(D '100'),(D '100'),(D '80'),(D '50'),(D '40'),(D '40'),(D '40'),(D '40')) `
        -DepRate @((D '0.16'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18')) `
        -InterestRate @((D '0.03'),(D '0.045'),(D '0.055'),(D '0.060'),(D '0.065'),(D '0.070'),(D '0.070'),(D '0.070'),(D '0.070'),(D '0.070')) `
        -TaxRate @((D '0'),(D '0'),(D '0'),(D '0'),(D '0.10'),(D '0.15'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18')) `
        -Impairment @((D '0'),(D '3000'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -MaterialReset @(0,1,1,1,1,1,1,1,1,1) -CreditorEvent @(0,0,0,0,0,0,0,0,0,0) `
        -TerminalGrowth (D '0') -TerminalRonic (D '0') -PreFadePeriod 7 -FinancingShare $L10 -AssetLife 6),

    (New-Outcome -Id 'S4' -Name 'Creditor control' -Probability (D '0.07') `
        -P1MW @((D '90'),(D '130'),(D '170'),(D '180')) -P1Rate @((D '9'),(D '10'),(D '10'),(D '9')) `
        -AverageMW @((D '157.15068493150684931506849315'),(D '250'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -RevenuePerMW @((D '9.21917211227966855787510898'),(D '10'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -BitcoinRevenue @((D '15'),$Zero10[1],$Zero10[2],$Zero10[3],$Zero10[4],$Zero10[5],$Zero10[6],$Zero10[7],$Zero10[8],$Zero10[9]) `
        -EndMW @((D '400'),(D '100'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -PostValuationMW @((D '50'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -CustomerGroups @(1,1,0,0,0,0,0,0,0,0) `
        -EbitdaMargin @((D '0.20'),(D '-0.10'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -SbcPct @((D '0.15'),(D '0.15'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -Capex @((D '7000'),(D '500'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -NwcBalance @((D '-5000'),(D '-1000'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -OtherReinvestment @((D '300'),(D '50'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -DepRate @((D '0.16'),(D '0.18'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -InterestRate @((D '0.03'),(D '0.10'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -TaxRate $Zero10 -Impairment @((D '0'),(D '6000'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -MaterialReset @(0,1,1,1,1,1,1,1,1,1) -CreditorEvent @(0,1,1,1,1,1,1,1,1,1) `
        -TerminalGrowth (D '0') -TerminalRonic (D '0') -PreFadePeriod 1 `
        -FinancingShare @($L,(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) -AssetLife 6)
)

# Straight-line depreciation of the September 2026 estate, reflecting the filed five-year HPC hardware,
# four-year mining equipment and 20-year buildings, while leaving land non-depreciable. The sequence sums
# to $11.1bn and leaves the balance as land/residual value. New capex uses a seven-year composite life in
# S1/S2 and a shorter six-year life in reset paths, with a half-year convention.
$OpeningDASchedule = @((D '0.8'),(D '1.4'),(D '1.6'),(D '1.6'),(D '1.5'),(D '1.3'),(D '1.1'),(D '0.8'),(D '0.6'),(D '0.4'))

function Get-VintageDA([object]$Outcome, [int]$PeriodIndex) {
    $da = $OpeningDASchedule[$PeriodIndex]
    for ($j=0; $j -le $PeriodIndex; $j++) {
        $age = $PeriodIndex - $j
        if ($age -eq 0 -or $age -eq $Outcome.AssetLife) {
            $da += $Outcome.Capex[$j] * (D '0.5') / [decimal]$Outcome.AssetLife
        } elseif ($age -lt $Outcome.AssetLife) {
            $da += $Outcome.Capex[$j] / [decimal]$Outcome.AssetLife
        }
    }
    return $da
}

function Get-P1Revenue([object]$Outcome) {
    $ai = D '0'
    $mwDays = D '0'
    for ($i=0; $i -lt 4; $i++) {
        $ai += $Outcome.P1MW[$i] * $Outcome.P1Rate[$i] * $P1Days[$i] / (D '365')
        $mwDays += $Outcome.P1MW[$i] * $P1Days[$i]
    }
    $averageMW = $mwDays / (D '365')
    [pscustomobject]@{ AI=$ai; Total=$ai+$Outcome.BitcoinRevenue[0]; AverageMW=$averageMW; RevenuePerMW=$ai/$averageMW }
}

function Get-Schedule([object]$Outcome, [decimal]$DiscountRate = $R, [switch]$ZeroBorrowing) {
    $rows = @()
    $ppe = $PPE0
    $nwc = $NWC0
    $otherAssets = $OtherOperatingAssets0
    $debt = $Debt0
    $retentionCount = 0
    $p1 = Get-P1Revenue $Outcome
    for ($i=0; $i -lt 10; $i++) {
        $revenue = if ($i -eq 0) { $p1.Total } else { $Outcome.AverageMW[$i] * $Outcome.RevenuePerMW[$i] + $Outcome.BitcoinRevenue[$i] }
        $aiRevenue = if ($i -eq 0) { $p1.AI } else { $Outcome.AverageMW[$i] * $Outcome.RevenuePerMW[$i] }
        $averageMW = if ($i -eq 0) { $p1.AverageMW } else { $Outcome.AverageMW[$i] }
        $revenuePerMW = if ($i -eq 0) { $p1.RevenuePerMW } else { $Outcome.RevenuePerMW[$i] }
        $ebitda = $revenue * $Outcome.EbitdaMargin[$i]
        $sbc = $revenue * $Outcome.SbcPct[$i]
        $daCandidate = Get-VintageDA $Outcome $i
        $da = [decimal](Max-Decimal (D '0') ([decimal]$daCandidate))
        $availablePpe = $ppe + $Outcome.Capex[$i]
        if ($da -gt $availablePpe) { $da = $availablePpe }
        $ebit = $ebitda - $da
        $interest = $debt * $Outcome.InterestRate[$i]
        $pretax = $ebit - $interest
        $tax = (Max-Decimal $pretax (D '0')) * $Outcome.TaxRate[$i]
        $netIncome = $pretax - $tax
        $wcInvestment = $Outcome.NwcBalance[$i] - $nwc
        $netInvestment = $Outcome.Capex[$i] - $da + $wcInvestment + $Outcome.OtherReinvestment[$i]
        $netBorrowing = if ($ZeroBorrowing) { D '0' } else { $Outcome.FinancingShare[$i] * $netInvestment }
        $ownerCash = $netIncome + $da - $Outcome.Capex[$i] - $wcInvestment - $Outcome.OtherReinvestment[$i] + $netBorrowing
        $ownerCashMargin = if ($revenue -eq 0) { D '0' } else { $ownerCash / $revenue }
        $ppeEnd = Max-Decimal (D '0') ($ppe + $Outcome.Capex[$i] - $da - $Outcome.Impairment[$i])
        $otherAssetsEnd = Max-Decimal (D '0') ($otherAssets + $Outcome.OtherReinvestment[$i])
        $investedCapital = $ppeEnd + $Outcome.NwcBalance[$i] + $otherAssetsEnd
        $debtEnd = Max-Decimal (D '0') ($debt + $netBorrowing)
        $commonInvestedCapital = $investedCapital - $debtEnd
        $discountFactor = Pow-Decimal ((D '1') + $DiscountRate) ($i+1)
        $pvOwnerCash = $ownerCash / $discountFactor
        if (($i+1) -ge 6 -and $Outcome.EndMW[$i] -ge (D '800')) { $retentionCount++ }
        $scalePass = if (($i+1) -ge 5 -and $Outcome.EndMW[4] -ge (D '1000')) { 1 } else { 0 }
        $newContractPass = if (($i+1) -ge 5 -and $Outcome.PostValuationMW[4] -ge (D '400') -and $Outcome.CustomerGroups[4] -ge 2) { 1 } else { 0 }
        $retentionPass = if (($i+1) -eq 10 -and $retentionCount -ge 3 -and $Outcome.EndMW[9] -ge (D '800')) { 1 } else { 0 }
        $rows += [pscustomobject]@{
            Outcome=$Outcome.Id; Period=$i+1; EndDate=$Periods[$i].EndDate; AverageMW=$averageMW; RevenuePerMW=$revenuePerMW;
            AIRevenue=$aiRevenue; BitcoinRevenue=$Outcome.BitcoinRevenue[$i]; Revenue=$revenue; EbitdaMargin=$Outcome.EbitdaMargin[$i]; EBITDA=$ebitda;
            SBC=$sbc; DA=$da; EBIT=$ebit; OpeningDebt=$debt; InterestRate=$Outcome.InterestRate[$i]; Interest=$interest; Pretax=$pretax;
            TaxRate=$Outcome.TaxRate[$i]; Tax=$tax; NetIncome=$netIncome; Capex=$Outcome.Capex[$i]; NWCBalance=$Outcome.NwcBalance[$i];
            WCInvestment=$wcInvestment; OtherReinvestment=$Outcome.OtherReinvestment[$i]; NetInvestment=$netInvestment;
            FinancingShare=if ($ZeroBorrowing) { D '0' } else { $Outcome.FinancingShare[$i] }; NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin; PPE=$ppeEnd; OtherOperatingAssets=$otherAssetsEnd;
            InvestedCapital=$investedCapital; Debt=$debtEnd; CommonInvestedCapital=$commonInvestedCapital;
            DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash; EndMW=$Outcome.EndMW[$i];
            PostValuationMW=$Outcome.PostValuationMW[$i]; CustomerGroups=$Outcome.CustomerGroups[$i];
            CreditorEvent=$Outcome.CreditorEvent[$i]; MaterialReset=$Outcome.MaterialReset[$i];
            ScalePass=$scalePass; NewContractPass=$newContractPass; RetentionCount=$retentionCount; RetentionPass=$retentionPass
        }
        $ppe = $ppeEnd
        $nwc = $Outcome.NwcBalance[$i]
        $otherAssets = $otherAssetsEnd
        $debt = $debtEnd
    }
    return $rows
}

function Get-Terminal([object]$Outcome, [object[]]$Rows, [decimal]$DiscountRate=$R, [switch]$ZeroBorrowing, [switch]$PreFadeRatios) {
    if ($Outcome.Id -eq 'S4') {
        return [pscustomobject]@{ Revenue=D '0'; EbitdaMargin=D '0'; EBITDA=D '0'; DA=D '0'; Interest=D '0'; Tax=D '0'; NetIncome=D '0';
            Growth=D '0'; Ronic=D '0'; ReinvestmentRate=D '0'; WCInvestment=D '0'; Capex=D '0'; OtherReinvestment=D '0'; NetInvestment=D '0';
            NetBorrowing=D '0'; OwnerCash=D '0'; TerminalValue=D '0'; PVTerminal=D '0'; BalanceSheetRonic=D '0' }
    }
    $p10 = $Rows[9]
    $revenue = $p10.Revenue * ((D '1') + $Outcome.TerminalGrowth)
    $source = if ($PreFadeRatios) { $Rows[$Outcome.PreFadePeriod-1] } else { $p10 }
    $margin = $source.EbitdaMargin
    $ebitda = $revenue * $margin
    $daRatio = if ($source.Revenue -eq 0) { D '0' } else { $source.DA / $source.Revenue }
    $da = $revenue * $daRatio
    $interest = $p10.Debt * $Outcome.InterestRate[9]
    $pretax = $ebitda - $da - $interest
    $tax = (Max-Decimal $pretax (D '0')) * $Outcome.TaxRate[9]
    $netIncome = $pretax - $tax
    $reinvestmentRate = if ($Outcome.TerminalRonic -eq 0) { D '0' } else { $Outcome.TerminalGrowth / $Outcome.TerminalRonic }
    if ($PreFadeRatios) {
        $capexRatio = if ($source.Revenue -eq 0) { D '0' } else { $source.Capex / $source.Revenue }
        $wcRatio = if ($source.Revenue -eq 0) { D '0' } else { $source.WCInvestment / $source.Revenue }
        $otherRatio = if ($source.Revenue -eq 0) { D '0' } else { $source.OtherReinvestment / $source.Revenue }
        $capex = $revenue * $capexRatio
        $wcInvestment = $revenue * $wcRatio
        $otherReinvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
    } else {
        $netInvestment = (Max-Decimal $netIncome (D '0')) * $reinvestmentRate
        $nwcToRevenue = if ($p10.Revenue -eq 0) { D '0' } else { $p10.NWCBalance / $p10.Revenue }
        $wcInvestment = $nwcToRevenue * ($revenue - $p10.Revenue)
        $otherReinvestment = D '0'
        $capex = $da + $netInvestment - $wcInvestment
    }
    $netBorrowing = if ($ZeroBorrowing) { D '0' } else { $Outcome.FinancingShare[9] * $netInvestment }
    $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
    $terminalValue = $ownerCash / ($DiscountRate - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / (Pow-Decimal ((D '1') + $DiscountRate) 10)
    $balanceSheetRonic = if ($netInvestment -eq 0) { D '0' } else { ($netIncome * $Outcome.TerminalGrowth) / $netInvestment }
    [pscustomobject]@{ Revenue=$revenue; EbitdaMargin=$margin; EBITDA=$ebitda; DA=$da; Interest=$interest; Tax=$tax; NetIncome=$netIncome;
        Growth=$Outcome.TerminalGrowth; Ronic=$Outcome.TerminalRonic; ReinvestmentRate=$reinvestmentRate; WCInvestment=$wcInvestment; Capex=$capex;
        OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; BalanceSheetRonic=$balanceSheetRonic }
}

function Get-Valuation([object]$Outcome, [decimal]$DiscountRate=$R, [switch]$ZeroBorrowing, [switch]$PreFadeRatios) {
    $rows = @(Get-Schedule $Outcome -DiscountRate $DiscountRate -ZeroBorrowing:$ZeroBorrowing)
    $terminal = Get-Terminal $Outcome $rows -DiscountRate $DiscountRate -ZeroBorrowing:$ZeroBorrowing -PreFadeRatios:$PreFadeRatios
    $valuationRows = if ($Outcome.Id -eq 'S4') { $rows | Select-Object -First 2 } else { $rows }
    $pvExplicit = ($valuationRows | Measure-Object -Property PVOwnerCash -Sum).Sum
    # S4 common recovery is a judgment of zero; the filed excess assets are still added and then consumed by negative pre-event owner cash.
    $unflooredEquity = [decimal]$pvExplicit + $terminal.PVTerminal + $ExcessAssets
    $equity = Max-Decimal (D '0') $unflooredEquity
    [pscustomobject]@{ Rows=$rows; Terminal=$terminal; PVExplicit=[decimal]$pvExplicit; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$equity/$Shares; UnflooredPerShare=$unflooredEquity/$Shares }
}

$ProbabilityTotal = ($Outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($ProbabilityTotal - (D '1'))) -gt 1e-9) { throw 'Probabilities do not sum to one.' }

Write-Output "DECIMAL TEST: 0.1 + 0.2 = $(F $ArithmeticTest 1); 1.10^2 = $(F $DiscountTest 2)"
Write-Output "CONSTANTS: Treasury=$(F $Treasury10Y 4); ERP=$(F $ImpliedERP 4); r=$(F $R 4); shares=$(F $Shares 6)m; excess assets=$(F $ExcessAssets 0)m"
Write-Output "OPENING CAPITAL: assets=$(F $TotalAssets 0); excess=$(F $ExcessAssets 0); operating liabilities=$(F $OperatingLiabilities 0); invested capital=$(F $InvestedCapital0 0); debt=$(F $Debt0 0); L=$(F $L 9)"
Write-Output "OPENING COMPONENTS: PPE=$(F $PPE0 0); NWC=$(F $NWC0 0); other operating assets=$(F $OtherOperatingAssets0 0); sum=$(F ($PPE0+$NWC0+$OtherOperatingAssets0) 0)"
Write-Output "PROBABILITY TOTAL: $(F ([decimal]$ProbabilityTotal) 12)"

$Results = @{}
foreach ($outcome in $Outcomes) {
    $base = Get-Valuation $outcome
    $zero = Get-Valuation $outcome -ZeroBorrowing
    $lowRate = Get-Valuation $outcome -DiscountRate ($R-(D '0.01'))
    $highRate = Get-Valuation $outcome -DiscountRate ($R+(D '0.01'))
    $prefade = Get-Valuation $outcome -PreFadeRatios
    $Results[$outcome.Id] = $base
    Write-Output ""
    Write-Output "$($outcome.Id) $($outcome.Name.ToUpperInvariant())"
    Write-Output "P1 COMPONENTS: interval_days|avg_MW|revenue_per_MW|AI_revenue"
    for ($j=0; $j -lt 4; $j++) { Write-Output "$(F $P1Days[$j] 0)|$(F $outcome.P1MW[$j] 0)|$(F $outcome.P1Rate[$j] 2)|$(F ($outcome.P1MW[$j]*$outcome.P1Rate[$j]*$P1Days[$j]/(D '365')) 3)" }
    Write-Output "SCHEDULE: P|End|AvgMW|$/MW|AIrev|BTCrev|Revenue|EBITDA%|EBITDA|SBC|D&A|EBIT|OpenDebt|Int%|Interest|Pretax|Tax%|Tax|NetIncome"
    foreach ($x in $base.Rows) {
        Write-Output "$($x.Period)|$($x.EndDate)|$(F $x.AverageMW 1)|$(F $x.RevenuePerMW 2)|$(F $x.AIRevenue 1)|$(F $x.BitcoinRevenue 1)|$(F $x.Revenue 1)|$(F ($x.EbitdaMargin*100) 1)|$(F $x.EBITDA 1)|$(F $x.SBC 1)|$(F $x.DA 1)|$(F $x.EBIT 1)|$(F $x.OpeningDebt 1)|$(F ($x.InterestRate*100) 2)|$(F $x.Interest 1)|$(F $x.Pretax 1)|$(F ($x.TaxRate*100) 1)|$(F $x.Tax 1)|$(F $x.NetIncome 1)"
    }
    Write-Output "OWNER CASH / BALANCE SHEET: P|NI|D&A|-Capex|-WCinv|-Other|+Borrow|OwnerCash|OCF%|NWC|PPE|OtherAssets|IC|Debt|CommonIC|DF|PV"
    foreach ($x in $base.Rows) {
        Write-Output "$($x.Period)|$(F $x.NetIncome 1)|$(F $x.DA 1)|$(F (-$x.Capex) 1)|$(F (-$x.WCInvestment) 1)|$(F (-$x.OtherReinvestment) 1)|$(F $x.NetBorrowing 1)|$(F $x.OwnerCash 1)|$(F ($x.OwnerCashMargin*100) 1)|$(F $x.NWCBalance 1)|$(F $x.PPE 1)|$(F $x.OtherOperatingAssets 1)|$(F $x.InvestedCapital 1)|$(F $x.Debt 1)|$(F $x.CommonInvestedCapital 1)|$(F $x.DiscountFactor 6)|$(F $x.PVOwnerCash 1)"
    }
    $t=$base.Terminal
    Write-Output "TERMINAL: Revenue=$(F $t.Revenue 1); EBITDA%=$(F ($t.EbitdaMargin*100) 1); D&A=$(F $t.DA 1); capex=$(F $t.Capex 1); WCinv=$(F $t.WCInvestment 1); other=$(F $t.OtherReinvestment 1); NI=$(F $t.NetIncome 1); netinv=$(F $t.NetInvestment 1); borrowing=$(F $t.NetBorrowing 1); OCF=$(F $t.OwnerCash 1); g=$(F ($t.Growth*100) 2)%; reinvest%=$(F ($t.ReinvestmentRate*100) 2)%; RONIC=$(F ($t.Ronic*100) 2)%; BS_RONIC=$(F ($t.BalanceSheetRonic*100) 2)%"
    Write-Output "VALUATION: PVexplicit=$(F $base.PVExplicit 1); PVterminal=$(F $base.Terminal.PVTerminal 1); excess=$(F $ExcessAssets 1); unfloored=$(F $base.UnflooredEquity 1); equity=$(F $base.Equity 1); per_share=$(F $base.PerShare 2); unfloored_ps=$(F $base.UnflooredPerShare 2); zero_borrow_ps=$(F $zero.PerShare 2); rate_minus100=$(F $lowRate.PerShare 2); rate_plus100=$(F $highRate.PerShare 2); prefade_ratio_ps=$(F $prefade.PerShare 2)"
    $rev15 = [decimal](($base.Rows | Select-Object -First 5 | Measure-Object -Property Revenue -Sum).Sum)
    $ocf15 = [decimal](($base.Rows | Select-Object -First 5 | Measure-Object -Property OwnerCash -Sum).Sum)
    $rev610 = [decimal](($base.Rows | Select-Object -Skip 5 | Measure-Object -Property Revenue -Sum).Sum)
    $ocf610 = [decimal](($base.Rows | Select-Object -Skip 5 | Measure-Object -Property OwnerCash -Sum).Sum)
    Write-Output "CUMULATIVE OWNER-CASH MARGINS: P1-P5=$(F (($ocf15/$rev15)*100) 2)%; P6-P10=$(if($rev610 -eq 0){'n/m'}else{(F (($ocf610/$rev610)*100) 2)+'%'})"
    Write-Output "PARTITION: P|creditor|reset|endMW|postValMW|groups|scalePass|newContractPass|retentionCount|retentionPass"
    foreach ($x in $base.Rows) {
        Write-Output "$($x.Period)|$($x.CreditorEvent)|$($x.MaterialReset)|$(F $x.EndMW 0)|$(F $x.PostValuationMW 0)|$($x.CustomerGroups)|$($x.ScalePass)|$($x.NewContractPass)|$($x.RetentionCount)|$($x.RetentionPass)"
    }
}

$Weighted = D '0'
$WeightedZero = D '0'; $WeightedLow = D '0'; $WeightedHigh = D '0'; $WeightedPreFade = D '0'
foreach ($o in $Outcomes) {
    $Weighted += $o.Probability * $Results[$o.Id].PerShare
    $WeightedZero += $o.Probability * (Get-Valuation $o -ZeroBorrowing).PerShare
    $WeightedLow += $o.Probability * (Get-Valuation $o -DiscountRate ($R-(D '0.01'))).PerShare
    $WeightedHigh += $o.Probability * (Get-Valuation $o -DiscountRate ($R+(D '0.01'))).PerShare
    $WeightedPreFade += $o.Probability * (Get-Valuation $o -PreFadeRatios).PerShare
}
Write-Output ""
Write-Output "OUTCOME TABLE: ID|Name|Probability|Per-share value"
foreach ($o in $Outcomes) { Write-Output "$($o.Id)|$($o.Name)|$(F ($o.Probability*100) 1)%|$(F $Results[$o.Id].PerShare 2)" }
Write-Output "WEIGHTED SCENARIO VALUE: $(F $Weighted 2) per share"
Write-Output "WEIGHTED SENSITIVITIES: zero_borrow=$(F $WeightedZero 2); rate_minus100=$(F $WeightedLow 2); rate_plus100=$(F $WeightedHigh 2); prefade_ratios=$(F $WeightedPreFade 2)"
