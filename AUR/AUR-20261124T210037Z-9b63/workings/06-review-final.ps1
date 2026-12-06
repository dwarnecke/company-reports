# Independent final review of the outcomes changed by refute-stage finding R1.
# Units: USD millions except per-share amounts and percentages.
# All financial arithmetic is [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$Text) { [decimal]::Parse($Text,[Globalization.CultureInfo]::InvariantCulture) }
function DecArray([string[]]$Text) { @($Text | ForEach-Object { Dec $_ }) }

# Valuation inputs.
[decimal]$Rate = 0.0491d + 0.0441d
[decimal]$LongGrowth = 0.035d
[decimal]$TaxRate = 0.25d
[decimal]$NolUseLimit = 0.80d
[decimal]$OpeningNol = 2688d
[decimal]$Shares = 2211.447857d
[decimal]$OpeningNwc = -69d
[decimal]$ExcessAssets = 734.54347826086956521739130435d
[decimal]$DebtShare = 0d
[decimal]$MoatSpread = 0.0568d

# R1 source inputs: Q3 2026 cost of revenue, R&D and SG&A.
[decimal]$Q3CostOfRevenue = 8d
[decimal]$Q3ResearchAndDevelopment = 203d
[decimal]$Q3SellingGeneralAdministrative = 49d
[decimal]$QuarterlyOperatingCost = $Q3CostOfRevenue + $Q3ResearchAndDevelopment + $Q3SellingGeneralAdministrative
[decimal]$AnnualOperatingCostFloor = $QuarterlyOperatingCost * 4d

# Changed outcome drivers, independently copied from the model schedules.
$ChangedCases = @(
    [pscustomobject]@{
        Id='A'; Name='Scaled moat'; Probability=0.25d; HasMoat=$true
        Taas=DecArray @('350','500','500','400','300','200','150','120','100','80')
        Daas=DecArray @('350','1500','4000','8000','14000','21000','29000','36000','40000','41000')
        TaasUnit=0.400d; TaasGrowth=0.025d; DaasUnit=0.2125d; DaasGrowth=0.025d
        Margin=DecArray @('-3.00','-0.70','0','0.12','0.20','0.24','0.27','0.29','0.295','0.30')
        Da=DecArray @('45','55','65','80','100','125','160','200','240','280')
        Capex=DecArray @('200','180','160','150','160','180','220','260','300','340')
        NwcRatio=DecArray @('0.020','0.020','0.020','0.020','0.020','0.025','0.025','0.025','0.025','0.025')
    },
    [pscustomobject]@{
        Id='B'; Name='Open competition'; Probability=0.35d; HasMoat=$false
        Taas=DecArray @('300','450','450','400','300','220','160','120','90','70')
        Daas=DecArray @('250','900','2200','4000','6500','9000','11500','13500','14500','14800')
        TaasUnit=0.400d; TaasGrowth=0.015d; DaasUnit=0.2125d; DaasGrowth=0.010d
        Margin=DecArray @('-4.00','-1.50','-0.40','-0.05','0.05','0.10','0.14','0.16','0.17','0.18')
        Da=DecArray @('45','50','55','65','75','85','95','105','115','120')
        Capex=DecArray @('180','150','110','90','85','90','95','100','105','110')
        NwcRatio=DecArray @('0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020')
    }
)

function Get-Revenue([object]$Case) {
    $Revenue = @()
    [decimal]$TaasUnit = $Case.TaasUnit
    [decimal]$DaasUnit = $Case.DaasUnit
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $TaasUnit *= 1d + $Case.TaasGrowth
            $DaasUnit *= 1d + $Case.DaasGrowth
        }
        $Revenue += $Case.Taas[$i]*$TaasUnit + $Case.Daas[$i]*$DaasUnit
    }
    $Revenue
}

function Get-Value([object]$Case,[decimal]$DiscountRate,[bool]$ApplyFloor,[bool]$HoldPreFadeRatios,[decimal]$BorrowingShare) {
    $Revenue = Get-Revenue $Case
    [decimal]$Nol = $OpeningNol
    [decimal]$LastNwc = $OpeningNwc
    [decimal]$DiscountFactor = 1d
    [decimal]$PvOwnerCashFlow = 0d
    $Rows = @()
    [decimal]$P5CapexRatio = $Case.Capex[4]/$Revenue[4]
    [decimal]$P5DaRatio = $Case.Da[4]/$Revenue[4]

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$Margin = $Case.Margin[$i]
        [decimal]$Da = $Case.Da[$i]
        [decimal]$Capex = $Case.Capex[$i]
        [decimal]$NwcRatio = $Case.NwcRatio[$i]
        if ($HoldPreFadeRatios -and $i -ge 5) {
            $Margin = $Case.Margin[4]
            $Da = $Revenue[$i]*$P5DaRatio
            $Capex = $Revenue[$i]*$P5CapexRatio
            $NwcRatio = $Case.NwcRatio[4]
        }

        [decimal]$OperatingIncome = $Revenue[$i]*$Margin
        [decimal]$PreFloorOperatingCost = $Revenue[$i]-$OperatingIncome
        if ($ApplyFloor -and $PreFloorOperatingCost -lt $AnnualOperatingCostFloor) {
            $OperatingIncome = $Revenue[$i]-$AnnualOperatingCostFloor
            $Margin = $OperatingIncome/$Revenue[$i]
        }

        [decimal]$CashTax = 0d
        if ($OperatingIncome -le 0d) {
            $Nol -= $OperatingIncome
        } else {
            [decimal]$MaximumNolUse = $OperatingIncome*$NolUseLimit
            [decimal]$NolUse = if ($Nol -lt $MaximumNolUse) { $Nol } else { $MaximumNolUse }
            $CashTax = ($OperatingIncome-$NolUse)*$TaxRate
            $Nol -= $NolUse
        }
        [decimal]$NetIncome = $OperatingIncome-$CashTax
        [decimal]$Nwc = $Revenue[$i]*$NwcRatio
        [decimal]$NwcInvestment = $Nwc-$LastNwc
        [decimal]$NetInvestment = $Capex-$Da+$NwcInvestment
        [decimal]$NetBorrowing = $BorrowingShare*$NetInvestment
        [decimal]$OwnerCashFlow = $NetIncome+$Da-$Capex-$NwcInvestment+$NetBorrowing
        $DiscountFactor /= 1d+$DiscountRate
        [decimal]$PresentValue = $OwnerCashFlow*$DiscountFactor
        $PvOwnerCashFlow += $PresentValue
        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue[$i]; PreFloorCost=$PreFloorOperatingCost;
            OperatingIncome=$OperatingIncome; NetIncome=$NetIncome; Da=$Da; Capex=$Capex;
            NwcInvestment=$NwcInvestment; OwnerCashFlow=$OwnerCashFlow; DiscountFactor=$DiscountFactor;
            PresentValue=$PresentValue; Margin=$Margin
        }
        $LastNwc = $Nwc
    }

    [decimal]$ReturnOnNewCapital = if ($Case.HasMoat) { $DiscountRate+$MoatSpread } else { $DiscountRate }
    [decimal]$Period11Revenue = $Revenue[9]*(1d+$LongGrowth)
    [decimal]$Period11Nopat = $Period11Revenue*$Rows[9].Margin*(1d-$TaxRate)
    [decimal]$Period11NetInvestment = ($LongGrowth/$ReturnOnNewCapital)*$Period11Nopat
    [decimal]$Period11OwnerCashFlow = $Period11Nopat-$Period11NetInvestment+$BorrowingShare*$Period11NetInvestment
    [decimal]$TerminalValue = $Period11OwnerCashFlow/($DiscountRate-$LongGrowth)
    [decimal]$PvTerminal = $TerminalValue*$DiscountFactor
    [decimal]$UnflooredPerShare = ($PvOwnerCashFlow+$PvTerminal+$ExcessAssets)/$Shares
    [decimal]$PerShare = if ($UnflooredPerShare -lt 0d) { 0d } else { $UnflooredPerShare }
    [pscustomobject]@{
        Id=$Case.Id; Rows=$Rows; PvOwnerCashFlow=$PvOwnerCashFlow; PvTerminal=$PvTerminal;
        Period11Nopat=$Period11Nopat; Period11NetInvestment=$Period11NetInvestment;
        Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalValue=$TerminalValue;
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare; R=$ReturnOnNewCapital
    }
}

# Known-value control before valuation.
[decimal]$KnownFactor = 1d
$KnownFactor /= 1.10d
$KnownFactor /= 1.10d
[decimal]$KnownValue = 100d*$KnownFactor
[decimal]$KnownError = $KnownValue-82.64462809917355371900826446d
if ($KnownError -lt 0d) { $KnownError = -$KnownError }
if ($KnownError -gt 0.00000000000000000000000001d) { throw 'Known calculation failed' }
Write-Output ("KNOWN_CHECK={0:N12} PASS" -f $KnownValue)
Write-Output ("R1_BASELINE quarterly-cost={0:N6}; annual-floor={1:N6}" -f $QuarterlyOperatingCost,$AnnualOperatingCostFloor)

[decimal]$WeightedBefore = 0d
[decimal]$WeightedAfter = 0d
foreach ($Case in $ChangedCases) {
    $Before = Get-Value $Case $Rate $false $false $DebtShare
    $After = Get-Value $Case $Rate $true $false $DebtShare
    $Minus100 = Get-Value $Case ($Rate-0.01d) $true $false $DebtShare
    $Plus100 = Get-Value $Case ($Rate+0.01d) $true $false $DebtShare
    $NoBorrowing = Get-Value $Case $Rate $true $false 0d
    $PreFade = Get-Value $Case $Rate $true $true $DebtShare
    $WeightedBefore += $Case.Probability*$Before.PerShare
    $WeightedAfter += $Case.Probability*$After.PerShare
    Write-Output ("OUTCOME {0}: before={1:N10}; after={2:N10}; delta={3:N10}; pv-ocf={4:N9}; pv-terminal={5:N9}; R={6:P6}; P11-NOPAT={7:N9}; P11-investment={8:N9}; P11-OCF={9:N9}; terminal={10:N9}" -f $Case.Id,$Before.PerShare,$After.PerShare,($After.PerShare-$Before.PerShare),$After.PvOwnerCashFlow,$After.PvTerminal,$After.R,$After.Period11Nopat,$After.Period11NetInvestment,$After.Period11OwnerCashFlow,$After.TerminalValue)
    Write-Output ("SENSITIVITY {0}: minus100={1:N10}; plus100={2:N10}; no-borrowing={3:N10}; pre-fade={4:N10}" -f $Case.Id,$Minus100.PerShare,$Plus100.PerShare,$NoBorrowing.PerShare,$PreFade.PerShare)
    foreach ($Row in $After.Rows) {
        if ($Row.PreFloorCost -lt $AnnualOperatingCostFloor) {
            Write-Output ("FLOOR {0} P{1}: revenue={2:N9}; pre-floor-cost={3:N9}; corrected-op-income={4:N9}; corrected-OCF={5:N9}; DF={6:N12}; PV={7:N9}" -f $Case.Id,$Row.Period,$Row.Revenue,$Row.PreFloorCost,$Row.OperatingIncome,$Row.OwnerCashFlow,$Row.DiscountFactor,$Row.PresentValue)
        }
    }
}
Write-Output ("R1_WEIGHTED_EFFECT={0:N10}" -f ($WeightedAfter-$WeightedBefore))

# Final outcome-table and JSON checks. Values for C-E were unchanged by R1 or compare.
$Final = @(
    [pscustomobject]@{ Id='A'; Name='Scaled moat'; Probability=0.25d; FairValue=8.09d },
    [pscustomobject]@{ Id='B'; Name='Open competition'; Probability=0.35d; FairValue=0.86d },
    [pscustomobject]@{ Id='C'; Name='Industrial reset'; Probability=0.20d; FairValue=0.00d },
    [pscustomobject]@{ Id='D'; Name='Safety reversal'; Probability=0.10d; FairValue=0.00d },
    [pscustomobject]@{ Id='E'; Name='Funding failure'; Probability=0.10d; FairValue=0.00d }
)
[decimal]$ProbabilitySum = 0d
[decimal]$PrintedWeightedValue = 0d
$SeenIds = @{}
foreach ($Outcome in $Final) {
    if ([string]::IsNullOrWhiteSpace($Outcome.Id) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) { throw 'Missing outcome ID or name' }
    if ($SeenIds.ContainsKey($Outcome.Id)) { throw "Duplicate outcome ID $($Outcome.Id)" }
    $SeenIds[$Outcome.Id] = $true
    [decimal]$StepUnits = $Outcome.Probability/0.05d
    if ($StepUnits -ne [decimal][int]$StepUnits) { throw "Probability for $($Outcome.Id) is not in 0.05 steps" }
    $ProbabilitySum += $Outcome.Probability
    $PrintedWeightedValue += $Outcome.Probability*$Outcome.FairValue
}
[decimal]$ProbabilityError = $ProbabilitySum-1d
if ($ProbabilityError -lt 0d) { $ProbabilityError = -$ProbabilityError }
if ($ProbabilityError -gt 0.000000001d) { throw 'Probabilities do not sum to one within 1e-9' }
if ($Final.Count -ne 5) { throw 'Wrong number of final outcomes' }

$JsonObjects = @($Final | ForEach-Object {
    [ordered]@{ name=$_.Name; probability=$_.Probability; fair_value=$_.FairValue }
})
[string]$Json = ConvertTo-Json -InputObject $JsonObjects -Compress
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne $Final.Count) { throw 'JSON outcome count mismatch' }
for ($i=0; $i -lt $Final.Count; $i++) {
    $PropertyNames = @($Parsed[$i].PSObject.Properties.Name)
    if (($PropertyNames -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema mismatch' }
    if ($Parsed[$i].name -ne $Final[$i].Name -or [decimal]$Parsed[$i].probability -ne $Final[$i].Probability -or [decimal]$Parsed[$i].fair_value -ne $Final[$i].FairValue) { throw 'JSON/table mismatch' }
}
Write-Output ("FINAL_CHECK probability-sum={0:N10}; printed-weighted={1:N10}; rounded-weighted={2:N2}; JSON=PASS" -f $ProbabilitySum,$PrintedWeightedValue,$PrintedWeightedValue)
Write-Output $Json
