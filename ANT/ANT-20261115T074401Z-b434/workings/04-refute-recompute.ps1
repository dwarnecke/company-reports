$ErrorActionPreference = 'Stop'

# Stage 04 independent recomputation for Anthropic, PBC (ANT).
# Monetary values are USD millions; share counts are millions.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function A([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { D $_.Trim() })
}

function AbsD([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

# Calculation-tool smoke tests required by the analytical policy.
if (((D '2') + (D '3')) -ne (D '5')) { throw 'Decimal addition test failed.' }
[decimal]$TestFactor = 1
1..2 | ForEach-Object { $TestFactor *= (1 + (D '0.10')) }
if ($TestFactor -ne (D '1.21')) { throw 'Repeated decimal discount-factor test failed.' }
Write-Output ('TEST|2+3={0}|1.10^2={1}' -f ((D '2')+(D '3')),$TestFactor)

# Common constants and opening operating balance sheet.
[decimal]$Treasury10Y = D '0.0515'
[decimal]$ImpliedErp = D '0.0441'
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$G = ((1 + (D '0.018')) * (1 + (D '0.020'))) - 1
[decimal]$Shares = D '18012.993379'
[decimal]$PublicBenefitShares = D '846.840960'
[decimal]$ActualExcessAssets = D '61145'
[decimal]$OfferingNetCashIncrease = (D '212684') - (D '131845')
[decimal]$CorrectedExcessAssets = $ActualExcessAssets + $OfferingNetCashIncrease
[decimal]$OperatingCash = D '70700'
[decimal]$RestrictedCash = D '2540'
[decimal]$OpeningNonCashNwc = (D '7892') + (D '1283') - (D '9077') - (D '1971')
[decimal]$OpeningNetPpe = D '3061'
[decimal]$OpeningOther = D '4211'
[decimal]$OperatingLeaseNet = D '29'
[decimal]$OpeningIc = $OperatingCash + $RestrictedCash + $OpeningNonCashNwc + $OpeningNetPpe + $OpeningOther + $OperatingLeaseNet
[decimal]$OpeningDebt = D '1674'
[decimal]$L = $OpeningDebt / $OpeningIc
[decimal]$DebtRate = D '0.066'
[decimal]$OpeningNol = D '8200'
[decimal]$FederalTax = D '0.21'
[decimal]$NolLimit = D '0.80'
[decimal]$TerminalTax = D '0.24'
[decimal]$ModeledRevenueTax = D '0.01'
[decimal]$IpoSbcCatchup = D '14200'

# TTM bridge, re-entered from the filed statements rather than prior outputs.
$TtmInputs = [ordered]@{
    Revenue = @(4585,33242,2545)
    NetIncome = @(-41965,-104039,-25107)
    DA = @(40,250,24)
    CashCapex = @(131,925,111)
    WcCashEffect = @(3270,427,2364)
    SBC = @(1158,3255,584)
}
foreach ($Line in $TtmInputs.Keys) {
    [decimal]$TtmValue = [decimal]$TtmInputs[$Line][0] + [decimal]$TtmInputs[$Line][1] - [decimal]$TtmInputs[$Line][2]
    if ($Line -eq 'WcCashEffect') { $TtmValue = -$TtmValue }
    Write-Output ('TTM|{0}|FY25={1}|9M26={2}|9M25={3}|TTM={4}' -f $Line,$TtmInputs[$Line][0],$TtmInputs[$Line][1],$TtmInputs[$Line][2],$TtmValue)
}

function New-S {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [int]$EventYear,
        [decimal[]]$Customers, [decimal[]]$Spend, [decimal[]]$LongTail,
        [decimal[]]$Margin, [decimal[]]$Capex, [decimal[]]$Other,
        [decimal[]]$Nwc, [decimal[]]$Cash, [decimal[]]$Compute,
        [decimal[]]$Personnel, [decimal[]]$Sales, [decimal[]]$OtherOpex,
        [decimal[]]$Sbc, [decimal]$TerminalRonic
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; EventYear=$EventYear;
        Customers=$Customers; Spend=$Spend; LongTail=$LongTail; Margin=$Margin;
        Capex=$Capex; Other=$Other; Nwc=$Nwc; Cash=$Cash; Compute=$Compute;
        Personnel=$Personnel; Sales=$Sales; OtherOpex=$OtherOpex; Sbc=$Sbc;
        TerminalRonic=$TerminalRonic
    }
}

[decimal]$OctoberRunRate = D '81000'
[decimal]$P1O1 = ($OctoberRunRate*46 + (D '120000')*319) / 365
[decimal]$P1O2 = ($OctoberRunRate*46 + (D '100000')*319) / 365
[decimal]$P1O3 = ($OctoberRunRate*46 + (D '80000')*319) / 365
[decimal]$P1O4 = ($OctoberRunRate*46 + (D '70000')*319) / 365

$O1 = New-S -Id 'O1' -Name 'Agent Standard' -Probability (D '0.30') -EventYear 0 `
    -Customers (A '20,28,38,50,60,70,80,88,95,100') `
    -Spend (A '4,4.5,5,5.2,5.4,5.5,5.5,5.5,5.5,5.5') `
    -LongTail (@($P1O1-(D '80000')) + (A '44000,50000,60000,76000,85000,90000,96000,97500,100000')) `
    -Margin (A '0.145,0.22,0.28,0.34,0.38,0.41,0.43,0.44,0.45,0.45') `
    -Capex (A '0.12,0.15,0.18,0.22,0.25,0.26,0.27,0.27,0.275,0.278') `
    -Other (A '0.04,0.04,0.045,0.05,0.055,0.06,0.065,0.07,0.075,0.08') `
    -Nwc (A '-0.06,-0.06,-0.06,-0.06,-0.06,-0.06,-0.06,-0.06,-0.06,-0.06') `
    -Cash (A '70700,65000,60000,55000,50000,45000,40000,35000,30000,25000') `
    -Compute (A '0.50,0.49,0.46,0.43,0.41,0.40,0.39,0.385,0.375,0.375') `
    -Personnel (A '0.10,0.09,0.08,0.07,0.065,0.06,0.055,0.05,0.05,0.05') `
    -Sales (A '0.12,0.11,0.10,0.09,0.085,0.08,0.075,0.075,0.075,0.075') `
    -OtherOpex (A '0.135,0.09,0.08,0.07,0.06,0.05,0.05,0.05,0.05,0.05') `
    -Sbc (A '0.08,0.06,0.05,0.04,0.035,0.03,0.025,0.025,0.025,0.025') -TerminalRonic (D '0.12')

$O2 = New-S -Id 'O2' -Name 'Multi-Model Utility' -Probability (D '0.45') -EventYear 0 `
    -Customers (A '18,24,32,42,50,58,65,72,78,82') `
    -Spend (A '3,3.2,3.4,3.5,3.6,3.7,3.8,3.8,3.8,3.8') `
    -LongTail (@($P1O2-(D '54000')) + (A '53200,61200,73000,80000,75400,68000,61400,53600,48400')) `
    -Margin (A '0.06,0.12,0.16,0.20,0.22,0.23,0.24,0.25,0.25,0.25') `
    -Capex (A '0.10,0.14,0.18,0.22,0.24,0.25,0.25,0.26,0.27,0.272') `
    -Other (A '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
    -Nwc (A '-0.05,-0.045,-0.04,-0.035,-0.03,-0.025,-0.02,-0.015,-0.01,-0.005') `
    -Cash (A '70700,68000,65000,62000,58000,54000,50000,46000,42000,38000') `
    -Compute (A '0.52,0.53,0.52,0.505,0.50,0.49,0.485,0.47,0.46,0.46') `
    -Personnel (A '0.11,0.10,0.09,0.085,0.08,0.075,0.07,0.07,0.07,0.07') `
    -Sales (A '0.14,0.13,0.12,0.11,0.10,0.10,0.095,0.09,0.09,0.09') `
    -OtherOpex (A '0.17,0.12,0.11,0.10,0.10,0.105,0.11,0.12,0.13,0.13') `
    -Sbc (A '0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.035,0.035') -TerminalRonic $R

$O3 = New-S -Id 'O3' -Name 'Capacity Overhang' -Probability (D '0.20') -EventYear 0 `
    -Customers (A '14,15,17,22,25,27,29,31,33,35') `
    -Spend (A '2.8,2.7,2.6,2.8,2.9,3,3,3,3,3') `
    -LongTail (@($P1O3-(D '39200')) + (A '37500,40800,53400,49500,45000,42000,39000,36000,35000')) `
    -Margin (A '-0.08,-0.20,-0.25,-0.20,-0.12,-0.05,0,0.05,0.08,0.10') `
    -Capex (A '0.12,0.18,0.22,0.25,0.25,0.23,0.20,0.18,0.185,0.187') `
    -Other (A '0.08,0.08,0.07,0.06,0.05,0.04,0.03,0.02,0.015,0.01') `
    -Nwc (A '-0.04,-0.02,0,0.02,0.04,0.05,0.05,0.04,0.03,0.02') `
    -Cash (A '70700,70000,68000,65000,60000,55000,50000,45000,40000,35000') `
    -Compute (A '0.70,0.77,0.80,0.78,0.73,0.69,0.67,0.65,0.64,0.62') `
    -Personnel (A '0.12,0.13,0.14,0.13,0.12,0.11,0.10,0.09,0.09,0.09') `
    -Sales (A '0.14,0.15,0.16,0.15,0.14,0.13,0.12,0.11,0.10,0.10') `
    -OtherOpex (A '0.12,0.15,0.15,0.14,0.13,0.12,0.11,0.10,0.09,0.09') `
    -Sbc (A '0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.05,0.04,0.04') -TerminalRonic $R

$O4 = New-S -Id 'O4' -Name 'Funding Restructuring' -Probability (D '0.05') -EventYear 3 `
    -Customers (A '13,9,4,0,0,0,0,0,0,0') `
    -Spend (A '2.6,2.5,2.5,0,0,0,0,0,0,0') `
    -LongTail (@($P1O4-(D '33800')) + (A '22500,10000,0,0,0,0,0,0,0')) `
    -Margin (A '-0.19,-1.00,-2.00,0,0,0,0,0,0,0') `
    -Capex (A '0.12,0.06,0,0,0,0,0,0,0,0') `
    -Other (A '0.05,0.03,0.01,0,0,0,0,0,0,0') `
    -Nwc (A '-0.02,0.05,0.10,0,0,0,0,0,0,0') `
    -Cash (A '70700,70700,70700,0,0,0,0,0,0,0') `
    -Compute (A '0.72,1.20,2.10,0,0,0,0,0,0,0') `
    -Personnel (A '0.13,0.20,0.30,0,0,0,0,0,0,0') `
    -Sales (A '0.14,0.20,0.25,0,0,0,0,0,0,0') `
    -OtherOpex (A '0.20,0.40,0.35,0,0,0,0,0,0,0') `
    -Sbc (A '0.10,0.15,0.20,0,0,0,0,0,0,0') -TerminalRonic $R

$Scenarios = @($O1,$O2,$O3,$O4)

function Get-DA {
    param([decimal[]]$Capex, [int]$Index)
    [decimal]$Result = 0
    if ($Index -lt 4) { $Result += $OpeningNetPpe / 4 }
    for ($Vintage=0; $Vintage -le $Index; $Vintage++) {
        [int]$Age = $Index - $Vintage
        if (($Age -eq 0) -or ($Age -eq 4)) { $Result += $Capex[$Vintage] / 8 }
        elseif (($Age -ge 1) -and ($Age -le 3)) { $Result += $Capex[$Vintage] / 4 }
    }
    return $Result
}

function Get-TaxResult {
    param([decimal]$Pretax, [decimal]$Revenue, [decimal]$Nol, [decimal]$RevenueTax)
    [decimal]$Used = 0
    [decimal]$Taxable = 0
    if ($Pretax -gt 0) {
        [decimal]$MaxUse = $Pretax * $NolLimit
        $Used = if ($Nol -lt $MaxUse) { $Nol } else { $MaxUse }
        $Taxable = $Pretax - $Used
    }
    return [pscustomobject]@{
        Tax = $Revenue*$RevenueTax + $Taxable*$FederalTax
        Nol = $Nol-$Used
    }
}

# Period-aligned gross finance-lease payments. The first term uses half of the
# Sep. 30-Dec. 31 payment after Nov. 15; later terms allocate 319/365 and 46/365.
[decimal[]]$O4GrossLeasePayments = @(
    ((D '121')*46/92 + (D '438')*319/365),
    ((D '438')*46/365 + (D '422')*319/365),
    ((D '422')*46/365 + (D '406')*319/365)
)

function Recalc {
    param(
        $Scenario, [decimal]$ExcessAssets, [decimal]$CatchupSbc = 0,
        [switch]$AmortizeO4, [switch]$ZeroBorrowing, [switch]$HoldPreFade,
        [decimal]$RevenueTax = $ModeledRevenueTax, [decimal]$TerminalRonicOverride = -1,
        [decimal]$Rate = $R
    )
    [decimal[]]$CapexHistory = @(0,0,0,0,0,0,0,0,0,0,0)
    [decimal]$Debt = $OpeningDebt
    [decimal]$OpeningWc = $OperatingCash + $RestrictedCash + $OpeningNonCashNwc
    [decimal]$Ppe = $OpeningNetPpe
    [decimal]$OtherAssets = $OpeningOther
    [decimal]$Nol = $OpeningNol
    [decimal]$PreviousRevenue = 0
    [decimal]$PreviousNopat = 0
    [decimal]$Ic = $OpeningIc
    [decimal]$PvFlows = 0
    [decimal]$Factor = 1
    [decimal]$MaxIcError = 0
    [decimal]$MaxDebtShareError = 0
    $Rows = @()
    [int]$Years = if ($Scenario.EventYear -gt 0) { $Scenario.EventYear } else { 10 }
    for ($i=0; $i -lt $Years; $i++) {
        [int]$k = if ($HoldPreFade -and $i -ge 4) { 3 } else { $i }
        [decimal]$Revenue = $Scenario.Customers[$i]*1000*$Scenario.Spend[$i] + $Scenario.LongTail[$i]
        [decimal]$OneOff = if ($i -eq 0) { $CatchupSbc } else { 0 }
        [decimal]$OperatingIncomeBeforeOneOff = $Revenue*$Scenario.Margin[$k]
        [decimal]$Interest = $Debt*$DebtRate
        [decimal]$Pretax = $OperatingIncomeBeforeOneOff - $OneOff - $Interest
        $TaxResult = Get-TaxResult -Pretax $Pretax -Revenue $Revenue -Nol $Nol -RevenueTax $RevenueTax
        [decimal]$Tax = $TaxResult.Tax
        $Nol = $TaxResult.Nol
        [decimal]$NetIncome = $Pretax-$Tax
        $CapexHistory[$i] = $Revenue*$Scenario.Capex[$k]
        [decimal]$DA = Get-DA -Capex $CapexHistory -Index $i
        [decimal]$ClosingWc = $Scenario.Cash[$k] + $RestrictedCash + $Revenue*$Scenario.Nwc[$k]
        [decimal]$WcInvestment = $ClosingWc-$OpeningWc
        [decimal]$OtherInvestment = $Revenue*$Scenario.Other[$k]
        [decimal]$NetInvestment = $CapexHistory[$i]-$DA+$WcInvestment+$OtherInvestment
        [decimal]$NetBorrowing = 0
        if ($Scenario.Id -eq 'O4') {
            if ($AmortizeO4) {
                [decimal]$Principal = $O4GrossLeasePayments[$i]-$Interest
                if ($Principal -gt $Debt) { $Principal=$Debt }
                $NetBorrowing = -$Principal
            }
        } elseif (-not $ZeroBorrowing) {
            $NetBorrowing = $L*$NetInvestment
            if ($Debt+$NetBorrowing -lt 0) { $NetBorrowing=-$Debt }
        }
        [decimal]$ClosingDebt = $Debt+$NetBorrowing
        [decimal]$OwnerCash = $NetIncome+$DA-$CapexHistory[$i]-$WcInvestment-$OtherInvestment+$NetBorrowing
        [decimal]$ClosingPpe = $Ppe+$CapexHistory[$i]-$DA
        [decimal]$ClosingOther = $OtherAssets+$OtherInvestment
        [decimal]$ClosingIc = $ClosingWc+$ClosingPpe+$ClosingOther+$OperatingLeaseNet
        [decimal]$IcError = AbsD ($ClosingIc-($Ic+$NetInvestment))
        if ($IcError -gt $MaxIcError) { $MaxIcError=$IcError }
        if (($Scenario.Id -ne 'O4') -and (-not $ZeroBorrowing)) {
            [decimal]$DebtShareError = AbsD ($ClosingDebt-$L*$ClosingIc)
            if ($DebtShareError -gt $MaxDebtShareError) { $MaxDebtShareError=$DebtShareError }
        }
        [decimal]$OpexIdentity = AbsD (($Scenario.Compute[$k]+$Scenario.Personnel[$k]+$Scenario.Sales[$k]+$Scenario.OtherOpex[$k])-(1-$Scenario.Margin[$k]))
        [decimal]$Nopat = $Revenue*$Scenario.Margin[$k]*(1-$TerminalTax)
        $Factor *= (1+$Rate)
        $PvFlows += $OwnerCash/$Factor
        $Rows += [pscustomobject]@{
            T=$i+1; Revenue=$Revenue; MarginBeforeOneOff=$Scenario.Margin[$k];
            MarginAfterOneOff=($OperatingIncomeBeforeOneOff-$OneOff)/$Revenue;
            OneOffSbc=$OneOff; SbcMemo=$Revenue*$Scenario.Sbc[$k]; Tax=$Tax;
            DA=$DA; Capex=$CapexHistory[$i]; OwnerCash=$OwnerCash; Debt=$ClosingDebt;
            NetBorrowing=$NetBorrowing; Ic=$ClosingIc; OpexIdentityError=$OpexIdentity;
            Nopat=$Nopat; Growth=if($i -eq 0){0}else{$Revenue/$PreviousRevenue-1}
        }
        $PreviousRevenue=$Revenue; $PreviousNopat=$Nopat; $OpeningWc=$ClosingWc
        $Ppe=$ClosingPpe; $OtherAssets=$ClosingOther; $Ic=$ClosingIc; $Debt=$ClosingDebt
    }
    [decimal]$TerminalValue = 0
    [decimal]$PvTerminal = 0
    $Terminal = $null
    if ($Scenario.EventYear -eq 0) {
        [int]$k = if ($HoldPreFade) { 3 } else { 9 }
        [decimal]$Revenue11 = $Rows[9].Revenue*(1+$G)
        [decimal]$OpIncome11 = $Revenue11*$Scenario.Margin[$k]
        [decimal]$Nopat11 = $OpIncome11*(1-$TerminalTax)
        $CapexHistory[10] = $Revenue11*$Scenario.Capex[$k]
        [decimal]$DA11 = Get-DA -Capex $CapexHistory -Index 10
        [decimal]$Wc11 = $Scenario.Cash[$k]+$RestrictedCash+$Revenue11*$Scenario.Nwc[$k]
        [decimal]$WcInvestment11 = $Wc11-($Scenario.Cash[$k]+$RestrictedCash+$Rows[9].Revenue*$Scenario.Nwc[$k])
        [decimal]$Other11 = $Revenue11*$Scenario.Other[$k]
        [decimal]$NetInvestment11 = $CapexHistory[10]-$DA11+$WcInvestment11+$Other11
        [decimal]$Ronic = if ($TerminalRonicOverride -ge 0) { $TerminalRonicOverride } else { $Scenario.TerminalRonic }
        [decimal]$RequiredInvestment = $Nopat11*$G/$Ronic
        [decimal]$CompetitiveCapex = 0
        if ($NetInvestment11 -lt $RequiredInvestment) {
            $CompetitiveCapex = ($RequiredInvestment-$NetInvestment11)/(D '0.875')
            $CapexHistory[10]+=$CompetitiveCapex
            $DA11=Get-DA -Capex $CapexHistory -Index 10
            $NetInvestment11=$CapexHistory[10]-$DA11+$WcInvestment11+$Other11
        }
        [decimal]$NetBorrowing11 = if ($ZeroBorrowing) { 0 } else { $L*$NetInvestment11 }
        [decimal]$Interest11 = $Rows[9].Debt*$DebtRate
        [decimal]$Pretax11 = $OpIncome11-$Interest11
        $TaxResult11=Get-TaxResult -Pretax $Pretax11 -Revenue $Revenue11 -Nol $Nol -RevenueTax $RevenueTax
        [decimal]$OwnerCash11 = ($Pretax11-$TaxResult11.Tax)+$DA11-$CapexHistory[10]-$WcInvestment11-$Other11+$NetBorrowing11
        $TerminalValue=$OwnerCash11/($Rate-$G)
        $PvTerminal=$TerminalValue/$Factor
        $Terminal=[pscustomobject]@{ Revenue=$Revenue11; OwnerCash=$OwnerCash11; NetInvestment=$NetInvestment11; Ronic=$G/($NetInvestment11/$Nopat11); CompetitiveCapex=$CompetitiveCapex }
    }
    [decimal]$Unfloored=$ExcessAssets+$PvFlows+$PvTerminal
    [decimal]$Equity=if($Unfloored -gt 0){$Unfloored}else{0}
    return [pscustomobject]@{
        Id=$Scenario.Id; Probability=$Scenario.Probability; Rows=$Rows; Terminal=$Terminal;
        PvFlows=$PvFlows; PvTerminal=$PvTerminal; Unfloored=$Unfloored; Equity=$Equity;
        PerShare=$Equity/$Shares; MaxIcError=$MaxIcError; MaxDebtShareError=$MaxDebtShareError
    }
}

function Get-Set {
    param([decimal]$ExcessAssets, [decimal]$CatchupSbc=0, [switch]$AmortizeO4, [switch]$ZeroBorrowing, [switch]$HoldPreFade, [decimal]$RevenueTax=$ModeledRevenueTax, [decimal]$O1Ronic=(D '0.12'), [decimal]$Rate=$R)
    $Set=@()
    foreach($S in $Scenarios) {
        [decimal]$Override=if($S.Id -eq 'O1'){$O1Ronic}else{-1}
        $Set+=Recalc -Scenario $S -ExcessAssets $ExcessAssets -CatchupSbc $CatchupSbc -AmortizeO4:$AmortizeO4 -ZeroBorrowing:$ZeroBorrowing -HoldPreFade:$HoldPreFade -RevenueTax $RevenueTax -TerminalRonicOverride $Override -Rate $Rate
    }
    return $Set
}

function Print-Set([string]$Label,$Set) {
    [decimal]$Weighted=0
    foreach($V in $Set) {
        $Weighted+=$V.Probability*$V.PerShare
        Write-Output ('VALUE|{0}|{1}|per_share={2:F9}|unfloored={3:F3}|pv_flows={4:F3}|pv_terminal={5:F3}|ic_error={6:F9}|debt_share_error={7:F9}' -f $Label,$V.Id,$V.PerShare,$V.Unfloored,$V.PvFlows,$V.PvTerminal,$V.MaxIcError,$V.MaxDebtShareError)
    }
    Write-Output ('WEIGHTED|{0}|probability={1:F12}|per_share={2:F9}' -f $Label,(($Set|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum),$Weighted)
}

$Base=Get-Set -ExcessAssets $ActualExcessAssets
$R1=Get-Set -ExcessAssets $CorrectedExcessAssets
$R12=Get-Set -ExcessAssets $CorrectedExcessAssets -CatchupSbc $IpoSbcCatchup
$Final=Get-Set -ExcessAssets $CorrectedExcessAssets -CatchupSbc $IpoSbcCatchup -AmortizeO4
$NoBorrow=Get-Set -ExcessAssets $ActualExcessAssets -ZeroBorrowing
$HoldFade=Get-Set -ExcessAssets $ActualExcessAssets -HoldPreFade
$RonicCap=Get-Set -ExcessAssets $ActualExcessAssets -O1Ronic $R
$LowRate=Get-Set -ExcessAssets $ActualExcessAssets -Rate ($R-(D '0.01'))
$HighRate=Get-Set -ExcessAssets $ActualExcessAssets -Rate ($R+(D '0.01'))

Print-Set 'MODELED_RECOMPUTE' $Base
Print-Set 'R1_CASH' $R1
Print-Set 'R1_R2_CASH_SBC' $R12
Print-Set 'FINAL' $Final
Print-Set 'ZERO_BORROWING_CHECK' $NoBorrow
Print-Set 'HOLD_PREFADE_CHECK' $HoldFade
Print-Set 'O1_RONIC_AT_R_NOT_APPLIED' $RonicCap
Print-Set 'LOW_RATE_CHECK' $LowRate
Print-Set 'HIGH_RATE_CHECK' $HighRate

foreach($S in $Scenarios) {
    $B=$Base|Where-Object Id -eq $S.Id
    $C1=$R1|Where-Object Id -eq $S.Id
    $C2=$R12|Where-Object Id -eq $S.Id
    $CF=$Final|Where-Object Id -eq $S.Id
    Write-Output ('EFFECT|R1|{0}|{1:F9}' -f $S.Id,($C1.PerShare-$B.PerShare))
    Write-Output ('EFFECT|R2|{0}|{1:F9}' -f $S.Id,($C2.PerShare-$C1.PerShare))
    Write-Output ('EFFECT|R3|{0}|{1:F9}' -f $S.Id,($CF.PerShare-$C2.PerShare))
    Write-Output ('P1|{0}|revenue={1:F3}|margin_modeled={2:P4}|margin_after_sbc={3:P4}|sbc_memo={4:F3}|catchup={5:F3}|tax_corrected={6:F3}|capex={7:F3}|da={8:F3}|owner_cash={9:F3}' -f $S.Id,$CF.Rows[0].Revenue,$CF.Rows[0].MarginBeforeOneOff,$CF.Rows[0].MarginAfterOneOff,$CF.Rows[0].SbcMemo,$CF.Rows[0].OneOffSbc,$CF.Rows[0].Tax,$CF.Rows[0].Capex,$CF.Rows[0].DA,$CF.Rows[0].OwnerCash)
}

[decimal]$WeightedBase=0; [decimal]$WeightedR1=0; [decimal]$WeightedR12=0; [decimal]$WeightedFinal=0
for($i=0;$i -lt $Scenarios.Count;$i++) {
    $WeightedBase+=$Scenarios[$i].Probability*$Base[$i].PerShare
    $WeightedR1+=$Scenarios[$i].Probability*$R1[$i].PerShare
    $WeightedR12+=$Scenarios[$i].Probability*$R12[$i].PerShare
    $WeightedFinal+=$Scenarios[$i].Probability*$Final[$i].PerShare
}
Write-Output ('WEIGHTED_EFFECT|R1|{0:F9}' -f ($WeightedR1-$WeightedBase))
Write-Output ('WEIGHTED_EFFECT|R2|{0:F9}' -f ($WeightedR12-$WeightedR1))
Write-Output ('WEIGHTED_EFFECT|R3|{0:F9}' -f ($WeightedFinal-$WeightedR12))

$FinalO4=$Final|Where-Object Id -eq 'O4'
foreach($Row in $FinalO4.Rows) {
    Write-Output ('O4_DEBT|t={0}|net_borrowing={1:F6}|debt={2:F6}|owner_cash={3:F6}' -f $Row.T,$Row.NetBorrowing,$Row.Debt,$Row.OwnerCash)
}

# Rejected denominator objection: effect if subsidiary-held benefit shares were excluded.
foreach($V in $Base) {
    [decimal]$AltPerShare=$V.Equity/($Shares-$PublicBenefitShares)
    Write-Output ('EFFECT|PUBLIC_BENEFIT_EXCLUSION_NOT_APPLIED|{0}|{1:F9}' -f $V.Id,($AltPerShare-$V.PerShare))
}
[decimal]$PublicBenefitWeighted=0
foreach($V in $Base) {
    [decimal]$AltPerShare=$V.Equity/($Shares-$PublicBenefitShares)
    $PublicBenefitWeighted+=$V.Probability*($AltPerShare-$V.PerShare)
}
Write-Output ('WEIGHTED_EFFECT|PUBLIC_BENEFIT_EXCLUSION_NOT_APPLIED|{0:F9}' -f $PublicBenefitWeighted)
Write-Output ('WEIGHTED_EFFECT|O1_RONIC_AT_R_NOT_APPLIED|{0:F9}' -f ((D '0.30')*($RonicCap[0].PerShare-$Base[0].PerShare)))

Write-Output ('CONSTANTS|r={0:P4}|g={1:P4}|L={2:P6}|shares={3:F6}|actual_excess={4:F3}|offering_cash_increase={5:F3}|corrected_excess={6:F3}|opening_ic={7:F3}' -f $R,$G,$L,$Shares,$ActualExcessAssets,$OfferingNetCashIncrease,$CorrectedExcessAssets,$OpeningIc)
Write-Output ('O4_LEASE_TIMING|p1={0:F6}|p2={1:F6}|p3={2:F6}' -f $O4GrossLeasePayments[0],$O4GrossLeasePayments[1],$O4GrossLeasePayments[2])
