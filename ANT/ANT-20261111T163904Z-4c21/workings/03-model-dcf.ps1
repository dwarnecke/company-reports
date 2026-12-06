# Anthropic, PBC (proposed Nasdaq: ANT) model-stage DCF.
# Monetary amounts are USD millions; shares are millions; rates are decimals.
# Primary inputs: Anthropic S-1/A No. 2 filed 2026-11-10; U.S. Treasury
# Daily Treasury Par Yield Curve Rates observed 2026-11-10; Damodaran monthly
# implied U.S. ERP observed 2026-11-01 (trailing 12 months, adjusted payout).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    try { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
    catch { throw "Decimal parse failed for value [$Value]." }
}
function Arr([string]$Values) { @($Values.Split(',') | ForEach-Object { D ($_.Trim()) }) }
function F([decimal]$Value, [int]$Places = 1) { $Value.ToString(('N' + $Places), [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$Value, [int]$Places = 1) { ($Value * (D '100')).ToString(('N' + $Places), [Globalization.CultureInfo]::InvariantCulture) + '%' }

# Required arithmetic sanity check.
[decimal]$Known = (D '1.2') + (D '3.4')
if ($Known -ne (D '4.6')) { throw 'Decimal arithmetic test failed.' }
Write-Output ('Decimal test: 1.2 + 3.4 = {0}' -f $Known)

# Common constants.
[decimal]$Treasury10Y = D '0.0498'
[decimal]$ImpliedERP = D '0.0441'
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$G = D '0.03'
[decimal]$InterestRate = D '0.066'
[decimal]$Shares = D '15670.719613'
[decimal]$ProFormaExcessAssets = D '136984'
[decimal]$OptionExerciseProceeds = D '5163.337237'
[decimal]$ResidualAmazonNoteLiability = D '110873'
[decimal]$NetNonOperating = $ProFormaExcessAssets + $OptionExerciseProceeds - $ResidualAmazonNoteLiability

# Opening operating balance sheet at 2026-09-30.
[decimal]$OperatingCash = D '75700'
[decimal]$AccountsReceivable = D '7892'
[decimal]$PrepaidsCurrent = D '1283'
[decimal]$RestrictedCash = D '2540'
[decimal]$OtherAssets = D '4265'
[decimal]$AccountsPayableOperating = (D '9426') - (D '349')
[decimal]$DeferredRevenue = D '1971'
[decimal]$OperatingLeaseLiability = D '2810'
[decimal]$OtherNoncurrentOperatingLiability = (D '1974') - (D '1325')
[decimal]$OpeningNWC = $AccountsReceivable + $PrepaidsCurrent + $RestrictedCash + $OtherAssets - $AccountsPayableOperating - $DeferredRevenue - $OperatingLeaseLiability - $OtherNoncurrentOperatingLiability
[decimal]$OpeningPPE = D '3061'
[decimal]$OpeningOtherInvestedAssets = (D '2839') + (D '595')
[decimal]$OpeningInvestedCapital = $OperatingCash + $OpeningNWC + $OpeningPPE + $OpeningOtherInvestedAssets

# Debt is cash principal supplied by lenders, not the mark-to-market conversion
# feature: Amazon principal plus finance leases. The remaining Amazon fair-value
# liability is instead deducted once above because the fixed diluted count omits
# the shares that would settle that residual liability.
[decimal]$OpeningDebt = (D '6203') + (D '1674')
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital

$PeriodEnds = @('2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10','2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10')

Write-Output ('Constants: Treasury={0}; ERP={1}; r={2}; g={3}; shares={4}; net non-operating={5}; opening IC={6}; opening debt={7}; L={8}' -f (P $Treasury10Y 2),(P $ImpliedERP 2),(P $R 2),(P $G 2),(F $Shares 6),(F $NetNonOperating 3),(F $OpeningInvestedCapital 3),(F $OpeningDebt 3),(P $L 4))

function New-Scenario {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability,
        [decimal]$P1Consumption, [decimal]$P1Subscription,
        [decimal]$P1ConsumptionPriceIndex, [decimal]$P1SubscriptionArpuIndex,
        [decimal[]]$ConsumptionVolumeGrowth, [decimal[]]$ConsumptionPriceGrowth,
        [decimal[]]$SubscriptionSeatGrowth, [decimal[]]$SubscriptionArpuGrowth,
        [decimal[]]$OperatingMargin, [decimal[]]$ComputePct, [decimal[]]$SbcPct,
        [decimal[]]$CapexPct, [decimal[]]$DaPct, [decimal[]]$WcRatio,
        [decimal[]]$OtherReinvestmentPct, [decimal[]]$TaxRate, [decimal[]]$MinTaxPct,
        [int[]]$FrontierActive, [int[]]$CessationMonths, [int[]]$Platform,
        [int[]]$MoatEvidence, [int[]]$SqueezeCause, [int[]]$ExitCause
    )
    foreach ($a in @($OperatingMargin,$ComputePct,$SbcPct,$CapexPct,$DaPct,$WcRatio,$OtherReinvestmentPct,$TaxRate,$MinTaxPct)) {
        if ($a.Count -ne 10) { throw "$ID annual assumption array does not contain 10 values." }
    }
    foreach ($a in @($ConsumptionVolumeGrowth,$ConsumptionPriceGrowth,$SubscriptionSeatGrowth,$SubscriptionArpuGrowth)) {
        if ($a.Count -ne 9) { throw "$ID driver-growth array does not contain 9 values." }
    }
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability
        P1Consumption=$P1Consumption; P1Subscription=$P1Subscription
        P1ConsumptionPriceIndex=$P1ConsumptionPriceIndex; P1SubscriptionArpuIndex=$P1SubscriptionArpuIndex
        ConsumptionVolumeGrowth=$ConsumptionVolumeGrowth; ConsumptionPriceGrowth=$ConsumptionPriceGrowth
        SubscriptionSeatGrowth=$SubscriptionSeatGrowth; SubscriptionArpuGrowth=$SubscriptionArpuGrowth
        OperatingMargin=$OperatingMargin; ComputePct=$ComputePct; SbcPct=$SbcPct
        CapexPct=$CapexPct; DaPct=$DaPct; WcRatio=$WcRatio
        OtherReinvestmentPct=$OtherReinvestmentPct; TaxRate=$TaxRate; MinTaxPct=$MinTaxPct
        FrontierActive=$FrontierActive; CessationMonths=$CessationMonths; Platform=$Platform
        MoatEvidence=$MoatEvidence; SqueezeCause=$SqueezeCause; ExitCause=$ExitCause
    }
}

$Scenarios = @(
    New-Scenario -ID 'O1' -Name 'Frontier Platform' -Probability (D '0.22') `
        -P1Consumption (D '82000') -P1Subscription (D '18000') -P1ConsumptionPriceIndex (D '0.90') -P1SubscriptionArpuIndex (D '1.02') `
        -ConsumptionVolumeGrowth (Arr '0.65,0.48,0.37,0.29,0.23,0.18,0.14,0.09,0.06') -ConsumptionPriceGrowth (Arr '-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0,-0.01') `
        -SubscriptionSeatGrowth (Arr '0.50,0.40,0.32,0.25,0.20,0.15,0.12,0.08,0.05') -SubscriptionArpuGrowth (Arr '0.02,0.02,0.02,0.02,0.01,0.01,0,0,0') `
        -OperatingMargin (Arr '0.08,0.18,0.27,0.32,0.35,0.37,0.38,0.39,0.40,0.41') -ComputePct (Arr '0.60,0.52,0.46,0.42,0.38,0.35,0.33,0.32,0.31,0.30') -SbcPct (Arr '0.17,0.10,0.07,0.06,0.05,0.045,0.04,0.04,0.04,0.04') `
        -CapexPct (Arr '0.04,0.06,0.07,0.07,0.07,0.065,0.06,0.06,0.06,0.06') -DaPct (Arr '0.01,0.02,0.03,0.04,0.045,0.045,0.045,0.04,0.04,0.04') -WcRatio (Arr '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
        -OtherReinvestmentPct (Arr '0.08,0.10,0.11,0.10,0.08,0.08,0.08,0.08,0.08,0.08') -TaxRate (Arr '0.05,0.08,0.12,0.16,0.20,0.22,0.23,0.24,0.25,0.25') -MinTaxPct (Arr '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') `
        -FrontierActive @(1,1,1,1,1,1,1,1,1,1) -CessationMonths @(0,0,0,0,0,0,0,0,0,0) -Platform @(0,0,1,1,1,1,1,1,1,1) -MoatEvidence @(0,0,1,1,1,1,1,1,1,1) -SqueezeCause @(0,0,0,0,0,0,0,0,0,0) -ExitCause @(0,0,0,0,0,0,0,0,0,0)

    New-Scenario -ID 'O2' -Name 'Enterprise Utility' -Probability (D '0.33') `
        -P1Consumption (D '72000') -P1Subscription (D '18000') -P1ConsumptionPriceIndex (D '0.88') -P1SubscriptionArpuIndex (D '1.02') `
        -ConsumptionVolumeGrowth (Arr '0.55,0.40,0.31,0.23,0.18,0.14,0.11,0.08,0.06') -ConsumptionPriceGrowth (Arr '-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,-0.01') `
        -SubscriptionSeatGrowth (Arr '0.45,0.32,0.25,0.18,0.14,0.10,0.08,0.06,0.05') -SubscriptionArpuGrowth (Arr '0,0,0,0,0,0,0,-0.01,-0.01') `
        -OperatingMargin (Arr '0.04,0.12,0.20,0.25,0.28,0.29,0.30,0.30,0.30,0.30') -ComputePct (Arr '0.62,0.55,0.50,0.48,0.45,0.42,0.40,0.39,0.38,0.38') -SbcPct (Arr '0.18,0.11,0.08,0.07,0.06,0.05,0.045,0.04,0.04,0.04') `
        -CapexPct (Arr '0.04,0.055,0.06,0.06,0.06,0.055,0.05,0.05,0.05,0.05') -DaPct (Arr '0.01,0.02,0.03,0.035,0.04,0.04,0.04,0.04,0.04,0.04') -WcRatio (Arr '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
        -OtherReinvestmentPct (Arr '0.08,0.10,0.10,0.09,0.075,0.07,0.065,0.065,0.065,0.065') -TaxRate (Arr '0.04,0.07,0.10,0.14,0.18,0.21,0.23,0.24,0.25,0.25') -MinTaxPct (Arr '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') `
        -FrontierActive @(1,1,1,1,1,1,1,1,1,1) -CessationMonths @(0,0,0,0,0,0,0,0,0,0) -Platform @(0,0,0,0,0,0,0,0,0,0) -MoatEvidence @(0,0,0,0,0,0,0,0,0,0) -SqueezeCause @(0,0,0,0,0,0,0,0,0,0) -ExitCause @(0,0,0,0,0,0,0,0,0,0)

    New-Scenario -ID 'O3' -Name 'Value Squeeze' -Probability (D '0.23') `
        -P1Consumption (D '65000') -P1Subscription (D '17000') -P1ConsumptionPriceIndex (D '0.82') -P1SubscriptionArpuIndex (D '1.02') `
        -ConsumptionVolumeGrowth (Arr '0.55,0.42,0.30,0.22,0.17,0.13,0.10,0.08,0.07') -ConsumptionPriceGrowth (Arr '-0.12,-0.10,-0.10,-0.09,-0.08,-0.07,-0.05,-0.04,-0.04') `
        -SubscriptionSeatGrowth (Arr '0.40,0.30,0.22,0.15,0.10,0.08,0.06,0.05,0.04') -SubscriptionArpuGrowth (Arr '-0.02,-0.02,-0.02,-0.02,-0.02,-0.02,-0.01,-0.01,-0.01') `
        -OperatingMargin (Arr '0,0.03,0.05,0.07,0.08,0.09,0.10,0.11,0.12,0.13') -ComputePct (Arr '0.70,0.68,0.65,0.63,0.60,0.59,0.58,0.57,0.56,0.55') -SbcPct (Arr '0.18,0.12,0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.05') `
        -CapexPct (Arr '0.035,0.05,0.055,0.055,0.05,0.045,0.04,0.04,0.04,0.04') -DaPct (Arr '0.01,0.015,0.02,0.025,0.03,0.03,0.03,0.03,0.03,0.03') -WcRatio (Arr '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05') `
        -OtherReinvestmentPct (Arr '0.12,0.14,0.13,0.12,0.10,0.09,0.09,0.085,0.08,0.08') -TaxRate (Arr '0.01,0.02,0.03,0.05,0.07,0.10,0.12,0.15,0.18,0.20') -MinTaxPct (Arr '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') `
        -FrontierActive @(1,1,1,1,1,1,1,1,1,1) -CessationMonths @(0,0,0,0,0,0,0,0,0,0) -Platform @(0,0,0,0,0,0,0,0,0,0) -MoatEvidence @(0,0,0,0,0,0,0,0,0,0) -SqueezeCause @(1,1,1,1,1,1,1,1,1,1) -ExitCause @(0,0,0,0,0,0,0,0,0,0)

    New-Scenario -ID 'O4' -Name 'Frontier Exit' -Probability (D '0.14') `
        -P1Consumption (D '56000') -P1Subscription (D '16000') -P1ConsumptionPriceIndex (D '0.80') -P1SubscriptionArpuIndex (D '1.02') `
        -ConsumptionVolumeGrowth (Arr '0.20,0.05,-0.12,-0.20,-0.18,-0.12,-0.07,-0.02,0.03') -ConsumptionPriceGrowth (Arr '-0.10,-0.10,-0.10,-0.08,-0.05,-0.03,-0.02,0,0') `
        -SubscriptionSeatGrowth (Arr '0.15,0,-0.10,-0.15,-0.12,-0.08,-0.05,0,0.02') -SubscriptionArpuGrowth (Arr '-0.03,-0.03,-0.03,-0.03,-0.02,-0.02,-0.01,0,0') `
        -OperatingMargin (Arr '-0.05,-0.10,-0.20,-0.20,-0.15,-0.10,-0.05,0,0.03,0.05') -ComputePct (Arr '0.75,0.80,0.85,0.80,0.75,0.70,0.65,0.60,0.57,0.55') -SbcPct (Arr '0.18,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.05,0.05') `
        -CapexPct (Arr '0.03,0.03,0.025,0.02,0.015,0.015,0.015,0.015,0.02,0.02') -DaPct (Arr '0.01,0.015,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02') -WcRatio (Arr '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05') `
        -OtherReinvestmentPct (Arr '0.10,0.08,0.06,0.04,0.03,0.02,0.02,0.02,0.025,0.03') -TaxRate (Arr '0,0,0,0,0,0,0,0,0.05,0.10') -MinTaxPct (Arr '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') `
        -FrontierActive @(1,1,0,0,0,0,0,0,0,0) -CessationMonths @(0,0,6,18,30,42,54,66,78,90) -Platform @(0,0,0,0,0,0,0,0,0,0) -MoatEvidence @(0,0,0,0,0,0,0,0,0,0) -SqueezeCause @(0,0,0,0,0,0,0,0,0,0) -ExitCause @(0,0,1,1,1,1,1,1,1,1)
)

if ((($Scenarios | ForEach-Object Probability) | Measure-Object -Sum).Sum -ne (D '0.92')) { throw 'Operating outcome probabilities should sum to 0.92 before O5.' }

function Invoke-Scenario {
    param([pscustomobject]$S)

    [decimal]$BaseConsumption = D '27977'
    [decimal]$BaseSubscription = D '7305'
    [decimal]$ConsumptionPriceIndex = $S.P1ConsumptionPriceIndex
    [decimal]$ConsumptionVolumeIndex = $S.P1Consumption / ($BaseConsumption * $ConsumptionPriceIndex)
    [decimal]$SubscriptionArpuIndex = $S.P1SubscriptionArpuIndex
    [decimal]$SubscriptionSeatIndex = $S.P1Subscription / ($BaseSubscription * $SubscriptionArpuIndex)
    [decimal]$PPE = $OpeningPPE
    [decimal]$OtherInvested = $OpeningOtherInvestedAssets
    [decimal]$NWC = $OpeningNWC
    [decimal]$Debt = $OpeningDebt
    [decimal]$CumulativeOwnerCash = D '0'
    [decimal]$PriorRevenue = D '0'
    [int]$DeclineStreak = 0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $ConsumptionVolumeIndex *= ((D '1') + $S.ConsumptionVolumeGrowth[$i-1])
            $ConsumptionPriceIndex *= ((D '1') + $S.ConsumptionPriceGrowth[$i-1])
            $SubscriptionSeatIndex *= ((D '1') + $S.SubscriptionSeatGrowth[$i-1])
            $SubscriptionArpuIndex *= ((D '1') + $S.SubscriptionArpuGrowth[$i-1])
        }
        [decimal]$ConsumptionRevenue = $BaseConsumption * $ConsumptionVolumeIndex * $ConsumptionPriceIndex
        [decimal]$SubscriptionRevenue = $BaseSubscription * $SubscriptionSeatIndex * $SubscriptionArpuIndex
        [decimal]$Revenue = $ConsumptionRevenue + $SubscriptionRevenue
        [decimal]$Compute = $Revenue * $S.ComputePct[$i]
        [decimal]$OperatingIncome = $Revenue * $S.OperatingMargin[$i]
        [decimal]$OtherOperatingExpense = $Revenue - $Compute - $OperatingIncome
        [decimal]$SBC = $Revenue * $S.SbcPct[$i]
        [decimal]$Interest = $Debt * $InterestRate
        [decimal]$Pretax = $OperatingIncome - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $S.TaxRate[$i] } else { $Revenue * $S.MinTaxPct[$i] }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$DA = $Revenue * $S.DaPct[$i]
        [decimal]$Capex = $Revenue * $S.CapexPct[$i]
        [decimal]$EndingNWC = $Revenue * $S.WcRatio[$i]
        [decimal]$WCInvestment = $EndingNWC - $NWC
        [decimal]$OtherReinvestment = $Revenue * $S.OtherReinvestmentPct[$i]
        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $DA - $Capex - $WCInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$OwnerCashNoBorrow = $NetIncome + $DA - $Capex - $WCInvestment - $OtherReinvestment
        $PPE += ($Capex - $DA)
        $OtherInvested += $OtherReinvestment
        $NWC = $EndingNWC
        $Debt += $NetBorrowing
        [decimal]$InvestedCapital = $OperatingCash + $NWC + $PPE + $OtherInvested
        $CumulativeOwnerCash += $OwnerCash
        if (($i -gt 0) -and ($Revenue -lt $PriorRevenue)) { $DeclineStreak++ } else { $DeclineStreak = 0 }
        [int]$O4Pass = if ((($i -eq 4) -or ($i -eq 9)) -and ($S.CessationMonths[$i] -ge 18) -and ($S.ExitCause[$i] -eq 1)) { 1 } else { 0 }
        [int]$O3Pass = if (($i -eq 9) -and ($S.FrontierActive[$i] -eq 1) -and ($CumulativeOwnerCash -le 0) -and (($OwnerCash / $Revenue) -le (D '0.05')) -and ($S.SqueezeCause[$i] -eq 1)) { 1 } else { 0 }
        [int]$O1Pass = if (($i -eq 9) -and ($S.FrontierActive[$i] -eq 1) -and ($S.Platform[$i] -eq 1) -and ($S.MoatEvidence[$i] -eq 1) -and ($CumulativeOwnerCash -gt 0) -and (($OwnerCashNoBorrow / $Revenue) -ge (D '0.20'))) { 1 } else { 0 }
        [int]$O2Residual = if (($i -eq 9) -and ($O4Pass -eq 0) -and ($O3Pass -eq 0) -and ($O1Pass -eq 0) -and ($S.FrontierActive[$i] -eq 1)) { 1 } else { 0 }
        $Rows += [pscustomobject]@{
            T=$i+1; End=$PeriodEnds[$i]; ConsumptionVolumeIndex=$ConsumptionVolumeIndex; ConsumptionPriceIndex=$ConsumptionPriceIndex
            SubscriptionSeatIndex=$SubscriptionSeatIndex; SubscriptionArpuIndex=$SubscriptionArpuIndex
            ConsumptionRevenue=$ConsumptionRevenue; SubscriptionRevenue=$SubscriptionRevenue; Revenue=$Revenue
            Compute=$Compute; OtherOperatingExpense=$OtherOperatingExpense; SBC=$SBC; OperatingIncome=$OperatingIncome
            OpeningDebt=($Debt-$NetBorrowing); Interest=$Interest; Pretax=$Pretax; Tax=$Tax; NetIncome=$NetIncome
            DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; OwnerCashNoBorrow=$OwnerCashNoBorrow; CumulativeOwnerCash=$CumulativeOwnerCash
            NWC=$NWC; PPE=$PPE; OtherInvested=$OtherInvested; OperatingCash=$OperatingCash; InvestedCapital=$InvestedCapital; Debt=$Debt
            FrontierActive=$S.FrontierActive[$i]; CessationMonths=$S.CessationMonths[$i]; DeclineStreak=$DeclineStreak
            Platform=$S.Platform[$i]; MoatEvidence=$S.MoatEvidence[$i]; SqueezeCause=$S.SqueezeCause[$i]; ExitCause=$S.ExitCause[$i]
            O4Pass=$O4Pass; O3Pass=$O3Pass; O1Pass=$O1Pass; O2Residual=$O2Residual
        }
        $PriorRevenue = $Revenue
    }

    # Terminal cash from P10 at stable g and P10 ratios.
    $Last = $Rows[-1]
    [decimal]$TerminalRevenue = $Last.Revenue * ((D '1') + $G)
    [decimal]$TerminalOperatingIncome = $TerminalRevenue * $S.OperatingMargin[9]
    [decimal]$TerminalInterest = $Last.Debt * $InterestRate
    [decimal]$TerminalPretax = $TerminalOperatingIncome - $TerminalInterest
    [decimal]$TerminalTax = if ($TerminalPretax -gt 0) { $TerminalPretax * $S.TaxRate[9] } else { $TerminalRevenue * $S.MinTaxPct[9] }
    [decimal]$TerminalNetIncome = $TerminalPretax - $TerminalTax
    [decimal]$TerminalDA = $TerminalRevenue * $S.DaPct[9]
    [decimal]$TerminalCapex = $TerminalRevenue * $S.CapexPct[9]
    [decimal]$TerminalNWC = $TerminalRevenue * $S.WcRatio[9]
    [decimal]$TerminalWCInvestment = $TerminalNWC - $Last.NWC
    [decimal]$TerminalOther = $TerminalRevenue * $S.OtherReinvestmentPct[9]
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWCInvestment + $TerminalOther
    [decimal]$TerminalNetBorrowing = $L * $TerminalNetInvestment
    [decimal]$TerminalOwnerCash = $TerminalNetIncome + $TerminalDA - $TerminalCapex - $TerminalWCInvestment - $TerminalOther + $TerminalNetBorrowing
    [decimal]$TerminalNopat = $TerminalOperatingIncome * ((D '1') - (D '0.25'))
    [decimal]$P10Nopat = $Last.OperatingIncome * ((D '1') - (D '0.25'))
    [decimal]$TerminalReinvestmentRate = $TerminalNetInvestment / $TerminalNopat
    [decimal]$ImpliedRonic = $G / $TerminalReinvestmentRate
    [decimal]$BalanceSheetRonic = ($TerminalNopat - $P10Nopat) / $TerminalNetInvestment

    # Pre-fade sensitivity: P5 operating and reinvestment ratios held into the terminal year.
    [int]$Pf = 4
    [decimal]$PreFadeOperatingIncome = $TerminalRevenue * $S.OperatingMargin[$Pf]
    [decimal]$PreFadePretax = $PreFadeOperatingIncome - $TerminalInterest
    [decimal]$PreFadeTax = if ($PreFadePretax -gt 0) { $PreFadePretax * $S.TaxRate[$Pf] } else { $TerminalRevenue * $S.MinTaxPct[$Pf] }
    [decimal]$PreFadeNI = $PreFadePretax - $PreFadeTax
    [decimal]$PreFadeDA = $TerminalRevenue * $S.DaPct[$Pf]
    [decimal]$PreFadeCapex = $TerminalRevenue * $S.CapexPct[$Pf]
    [decimal]$PreFadeNWC = $TerminalRevenue * $S.WcRatio[$Pf]
    [decimal]$PreFadeWCInvestment = $PreFadeNWC - $Last.NWC
    [decimal]$PreFadeOther = $TerminalRevenue * $S.OtherReinvestmentPct[$Pf]
    [decimal]$PreFadeNetInvestment = $PreFadeCapex - $PreFadeDA + $PreFadeWCInvestment + $PreFadeOther
    [decimal]$PreFadeBorrowing = $L * $PreFadeNetInvestment
    [decimal]$PreFadeOwnerCash = $PreFadeNI + $PreFadeDA - $PreFadeCapex - $PreFadeWCInvestment - $PreFadeOther + $PreFadeBorrowing

    [pscustomobject]@{
        Scenario=$S; Rows=$Rows; TerminalRevenue=$TerminalRevenue; TerminalOperatingIncome=$TerminalOperatingIncome
        TerminalDA=$TerminalDA; TerminalCapex=$TerminalCapex; TerminalWCInvestment=$TerminalWCInvestment; TerminalOther=$TerminalOther
        TerminalNetInvestment=$TerminalNetInvestment; TerminalNetBorrowing=$TerminalNetBorrowing; TerminalOwnerCash=$TerminalOwnerCash
        TerminalNopat=$TerminalNopat; TerminalReinvestmentRate=$TerminalReinvestmentRate; ImpliedRonic=$ImpliedRonic; BalanceSheetRonic=$BalanceSheetRonic
        PreFadeOwnerCash=$PreFadeOwnerCash
    }
}

function Invoke-Valuation {
    param([pscustomobject]$Model, [decimal]$Rate, [switch]$NoNetBorrowing, [switch]$PreFade)
    [decimal]$PV = D '0'
    [decimal]$Factor = D '1'
    [decimal]$DebtNoBorrow = $OpeningDebt
    foreach ($Row in $Model.Rows) {
        $Factor *= ((D '1') + $Rate)
        if ($NoNetBorrowing) {
            [decimal]$Interest = $DebtNoBorrow * $InterestRate
            [decimal]$Pretax = $Row.OperatingIncome - $Interest
            [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Model.Scenario.TaxRate[$Row.T-1] } else { $Row.Revenue * $Model.Scenario.MinTaxPct[$Row.T-1] }
            [decimal]$NI = $Pretax - $Tax
            [decimal]$CF = $NI + $Row.DA - $Row.Capex - $Row.WCInvestment - $Row.OtherReinvestment
            $PV += ($CF / $Factor)
        } else {
            $PV += ($Row.OwnerCash / $Factor)
        }
    }
    [decimal]$TerminalCF = D '0'
    if ($PreFade) {
        $TerminalCF = $Model.PreFadeOwnerCash
    } elseif ($NoNetBorrowing) {
        [decimal]$OI = $Model.TerminalRevenue * $Model.Scenario.OperatingMargin[9]
        [decimal]$Pretax = $OI - ($DebtNoBorrow * $InterestRate)
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Model.Scenario.TaxRate[9] } else { $Model.TerminalRevenue * $Model.Scenario.MinTaxPct[9] }
        [decimal]$NI = $Pretax - $Tax
        $TerminalCF = $NI + $Model.TerminalDA - $Model.TerminalCapex - $Model.TerminalWCInvestment - $Model.TerminalOther
    } else {
        $TerminalCF = $Model.TerminalOwnerCash
    }
    [decimal]$TV = $TerminalCF / ($Rate - $G)
    $PV += ($TV / $Factor)
    [decimal]$Equity = $PV + $NetNonOperating
    [decimal]$UnflooredPerShare = $Equity / $Shares
    [decimal]$PerShare = if ($UnflooredPerShare -lt 0) { D '0' } else { $UnflooredPerShare }
    [pscustomobject]@{ PVFuture=$PV; TerminalValue=$TV; Equity=$Equity; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare }
}

$Models = @($Scenarios | ForEach-Object { Invoke-Scenario $_ })

# O5 restructuring/default mechanism. Owner cash is after the specifically
# evidenced $14.795 billion undrawn revolver is exhausted; common recovery is zero.
$O5OwnerCash = Arr '-25920,-69205,0,0,0,0,0,0,0,0'
$O5Borrowing = Arr '10000,4795,0,0,0,0,0,0,0,0'
function Invoke-O5Valuation([decimal]$Rate, [switch]$NoNetBorrowing) {
    [decimal]$PV = D '0'; [decimal]$Factor = D '1'
    for ($i=0; $i -lt 10; $i++) {
        $Factor *= ((D '1') + $Rate)
        [decimal]$CF = $O5OwnerCash[$i]
        if ($NoNetBorrowing) { $CF -= $O5Borrowing[$i] }
        $PV += ($CF / $Factor)
    }
    [decimal]$Equity = $PV + $NetNonOperating
    [decimal]$Unfloored = $Equity / $Shares
    [decimal]$Floored = if ($Unfloored -lt 0) { D '0' } else { $Unfloored }
    [pscustomobject]@{ PVFuture=$PV; Equity=$Equity; UnflooredPerShare=$Unfloored; PerShare=$Floored }
}

$Results = @()
foreach ($M in $Models) {
    $Base = Invoke-Valuation $M $R
    $NoBorrow = Invoke-Valuation $M $R -NoNetBorrowing
    $LowRate = Invoke-Valuation $M ($R - (D '0.01'))
    $HighRate = Invoke-Valuation $M ($R + (D '0.01'))
    $PreFade = Invoke-Valuation $M $R -PreFade
    $Results += [pscustomobject]@{ ID=$M.Scenario.ID; Name=$M.Scenario.Name; Probability=$M.Scenario.Probability; Model=$M; Base=$Base; NoBorrow=$NoBorrow; LowRate=$LowRate; HighRate=$HighRate; PreFade=$PreFade }
}
$O5Base = Invoke-O5Valuation $R
$O5NoBorrow = Invoke-O5Valuation $R -NoNetBorrowing
$O5Low = Invoke-O5Valuation ($R - (D '0.01'))
$O5High = Invoke-O5Valuation ($R + (D '0.01'))
$Results += [pscustomobject]@{ ID='O5'; Name='Capital Break'; Probability=(D '0.08'); Model=$null; Base=$O5Base; NoBorrow=$O5NoBorrow; LowRate=$O5Low; HighRate=$O5High; PreFade=$O5Base }

[decimal]$ProbabilitySum = (($Results | ForEach-Object Probability) | Measure-Object -Sum).Sum
if ($ProbabilitySum -ne (D '1.00')) { throw "Probability sum failed: $ProbabilitySum" }
[decimal]$WeightedValue = D '0'
foreach ($Result in $Results) { $WeightedValue += ($Result.Probability * $Result.Base.PerShare) }

foreach ($Result in $Results | Where-Object ID -ne 'O5') {
    $M = $Result.Model
    Write-Output ''
    Write-Output ("=== {0} {1} ===" -f $Result.ID,$Result.Name)
    Write-Output 'Statement and drivers: T|End|ConsVolIdx|ConsPriceIdx|ConsRev|SeatIdx|ARPUIdx|SubRev|Revenue|Compute|OtherOpEx|SBC|OpIncome|Interest|Tax|NetIncome'
    foreach ($x in $M.Rows) {
        Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}' -f $x.T,$x.End,(F $x.ConsumptionVolumeIndex 3),(F $x.ConsumptionPriceIndex 3),(F $x.ConsumptionRevenue),(F $x.SubscriptionSeatIndex 3),(F $x.SubscriptionArpuIndex 3),(F $x.SubscriptionRevenue),(F $x.Revenue),(F $x.Compute),(F $x.OtherOperatingExpense),(F $x.SBC),(F $x.OperatingIncome),(F $x.Interest),(F $x.Tax),(F $x.NetIncome))
    }
    Write-Output 'Owner cash bridge: T|NetIncome|D&A|Capex|WCInvest|OtherReinvest|NetInvest|NetBorrow|OwnerCash|OwnerMargin|OwnerMarginNoBorrow|Cumulative'
    foreach ($x in $M.Rows) {
        Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}' -f $x.T,(F $x.NetIncome),(F $x.DA),(F $x.Capex),(F $x.WCInvestment),(F $x.OtherReinvestment),(F $x.NetInvestment),(F $x.NetBorrowing),(F $x.OwnerCash),(P ($x.OwnerCash/$x.Revenue)),(P ($x.OwnerCashNoBorrow/$x.Revenue)),(F $x.CumulativeOwnerCash))
    }
    Write-Output 'Operating balance sheet: T|OperatingCash|NWC|PPE|OtherInvested|InvestedCapital|Debt|DebtShare'
    foreach ($x in $M.Rows) {
        Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}' -f $x.T,(F $x.OperatingCash),(F $x.NWC),(F $x.PPE),(F $x.OtherInvested),(F $x.InvestedCapital),(F $x.Debt),(P ($x.Debt/$x.InvestedCapital) 4))
    }
    Write-Output 'Partition tests: T|Break|Frontier|CessationMonths|DeclineStreak|Platform|Moat|SqueezeCause|ExitCause|CumOC|OCMargin|O4Pass|O3Pass|O1Pass|O2Residual'
    foreach ($x in $M.Rows) {
        Write-Output ('{0}|0|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}' -f $x.T,$x.FrontierActive,$x.CessationMonths,$x.DeclineStreak,$x.Platform,$x.MoatEvidence,$x.SqueezeCause,$x.ExitCause,(F $x.CumulativeOwnerCash),(P ($x.OwnerCash/$x.Revenue)),$x.O4Pass,$x.O3Pass,$x.O1Pass,$x.O2Residual)
    }
    Write-Output ('Terminal: revenue={0}; op margin={1}; D&A={2}; capex={3}; WC invest={4}; other reinvest={5}; net reinvest={6}; net borrowing={7}; owner cash={8}; reinvest rate={9}; implied RONIC={10}; BS delta-NOPAT/delta-IC={11}' -f (F $M.TerminalRevenue),(P $M.Scenario.OperatingMargin[9]),(F $M.TerminalDA),(F $M.TerminalCapex),(F $M.TerminalWCInvestment),(F $M.TerminalOther),(F $M.TerminalNetInvestment),(F $M.TerminalNetBorrowing),(F $M.TerminalOwnerCash),(P $M.TerminalReinvestmentRate),(P $M.ImpliedRonic),(P $M.BalanceSheetRonic))
    Write-Output ('Valuation: PV future={0}; equity={1}; unfloored/share={2}; value/share={3}; no-borrow/share={4}; r-100bp={5}; r+100bp={6}; P5-ratios terminal sensitivity={7}' -f (F $Result.Base.PVFuture),(F $Result.Base.Equity),(F $Result.Base.UnflooredPerShare 2),(F $Result.Base.PerShare 2),(F $Result.NoBorrow.PerShare 2),(F $Result.LowRate.PerShare 2),(F $Result.HighRate.PerShare 2),(F $Result.PreFade.PerShare 2))
}

Write-Output ''
Write-Output '=== O5 Capital Break ==='
Write-Output 'Mechanism: T|End|RevenueReceipts|OperatingPayments|Capex|Other/EventCosts|Interest+Tax|NetBorrowing|OwnerCash|BreakFlag|CommonRecovery'
Write-Output ('1|{0}|75,000.0|80,000.0|5,000.0|25,000.0|920.0|10,000.0|{1}|0|0.0' -f $PeriodEnds[0],(F $O5OwnerCash[0]))
Write-Output ('2|{0}|40,000.0|75,000.0|3,000.0|35,000.0|1,000.0|4,795.0|{1}|1|0.0' -f $PeriodEnds[1],(F $O5OwnerCash[1]))
for ($i=2; $i -lt 10; $i++) { Write-Output ('{0}|{1}|0.0|0.0|0.0|0.0|0.0|0.0|0.0|1|0.0' -f ($i+1),$PeriodEnds[$i]) }
Write-Output ('Valuation: PV future={0}; equity={1}; unfloored/share={2}; floored/share={3}; no-borrow unfloored/share={4}; no-borrow floored/share={5}; r-100bp={6}; r+100bp={7}' -f (F $O5Base.PVFuture),(F $O5Base.Equity),(F $O5Base.UnflooredPerShare 2),(F $O5Base.PerShare 2),(F $O5NoBorrow.UnflooredPerShare 2),(F $O5NoBorrow.PerShare 2),(F $O5Low.PerShare 2),(F $O5High.PerShare 2))

Write-Output ''
Write-Output 'Outcome values: ID|Name|Probability|PerShare|WeightedContribution'
foreach ($Result in $Results) {
    Write-Output ('{0}|{1}|{2}|{3}|{4}' -f $Result.ID,$Result.Name,(P $Result.Probability 0),(F $Result.Base.PerShare 2),(F ($Result.Probability*$Result.Base.PerShare) 2))
}
Write-Output ('Probability sum={0}; weighted scenario value/share={1}' -f (F $ProbabilitySum 9),(F $WeightedValue 2))
