# Aurora Innovation (AUR) - Stage 03 Model
# Annual DCF schedules for all Stage 02 outcomes.
# Currency: USD millions except per-mile pricing and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$Values) { @($Values | ForEach-Object { D $_ }) }
function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { $A } else { $B } }

# Required arithmetic test.
[decimal]$test = (D '2.5') * (D '4') + (D '1.25')
if ($test -ne (D '11.25')) { throw "Decimal arithmetic test failed: $test" }

# Common constants.
[datetime]$valuationDate = [datetime]'2026-11-11'
[decimal]$treasury10Y = D '0.0489'       # 2026-11-10 U.S. Treasury nominal par yield
[decimal]$impliedERP = D '0.0441'        # 2026-11-01 Damodaran TTM adjusted payout
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$rateDown = $r - (D '0.01')
[decimal]$rateUp = $r + (D '0.01')
[decimal]$dilutedShares = D '2211.447857'

# Latest balance sheet, pre-valuation cash use, excess assets and leverage.
[decimal]$cash = D '141'
[decimal]$shortTermInvestments = D '893'
[decimal]$minimumOperatingCash = D '300'
[decimal]$restrictedCash = D '17'
[decimal]$q4CashUseGuidance = D '250'
[decimal]$q4Days = D '92'
[decimal]$preValuationQ4Days = D '42'     # 2026-10-01 through 2026-11-11
[decimal]$preValuationCashUse = $q4CashUseGuidance * $preValuationQ4Days / $q4Days
[decimal]$excessAssetsAtSep30 = $cash + $shortTermInvestments - $minimumOperatingCash
[decimal]$excessAssets = $excessAssetsAtSep30 - $preValuationCashUse

# Opening operating balance sheet at 2026-09-30, adjusted only for separating excess cash.
[decimal]$openingNWC = D '-69'            # other current assets 31 - other current liabilities 100
[decimal]$openingNetPPE = D '189'
[decimal]$otherOperatingAssetsNet = D '659' # restricted cash + ROU + intangibles + other assets - leases/other/derivative liabilities
[decimal]$openingInvestedCapital = $minimumOperatingCash + $openingNWC + $openingNetPPE + $otherOperatingAssetsNet
[decimal]$openingDebt = D '0'
[decimal]$L = if (($openingDebt + $openingInvestedCapital) -eq 0) { D '0' } else { $openingDebt / ($openingDebt + $openingInvestedCapital) }
[decimal]$debtInterestRate = D '0'

# Tax and operating assumptions common to the scenarios.
[decimal]$federalTaxRate = D '0.21'
[decimal]$openingFederalNOL = D '2688'    # 2025 10-K; no credit for unreported 2026 tax losses
[decimal]$maxNolOffsetPct = D '0.80'
[decimal]$wcInvestmentRate = D '0.01'    # judgment: 1% of change in revenue; history is not economically usable
[decimal]$baselineRevenue = D '7'        # TTM to 2026-09-30

# Period 1 calendar-component references.
[decimal]$remainingQ4Days = D '50'        # 2026-11-12 through 2026-12-31
[decimal]$days2027ThroughNov11 = D '315'
[decimal]$q4RevenueGuide = D '3'          # FY26 guide 9 less 9M actual 6
[decimal]$management2027Revenue = D '200'
[decimal]$p1ManagementRevenue = $q4RevenueGuide * $remainingQ4Days / $q4Days + $management2027Revenue * $days2027ThroughNov11 / (D '365')

# Latest-quarter annualized comparators. Q3 D&A and capex are 9M 2026 less 6M 2026.
[decimal]$q3Revenue = D '3'
[decimal]$q3CostOfRevenue = D '8'
[decimal]$q3AnnualizedRevenue = $q3Revenue * (D '4')
[decimal]$q3GrossMargin = ($q3Revenue - $q3CostOfRevenue) / $q3Revenue
[decimal]$q3DA = (D '18') - (D '12')
[decimal]$q3AnnualizedDA = $q3DA * (D '4')
[decimal]$q3Capex = (D '92') - (D '56')
[decimal]$q3AnnualizedCapex = $q3Capex * (D '4')
[decimal]$q3AnnualizedTax = D '0'

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$TaaSTrucks,
        [decimal[]]$TaaSMiles,
        [decimal[]]$TaaSPrice,
        [decimal[]]$DaaSTrucks,
        [decimal[]]$DaaSMiles,
        [decimal[]]$DaaSPrice,
        [decimal[]]$GrossMargin,
        [decimal[]]$RandD,
        [decimal[]]$SgAndA,
        [decimal[]]$DandA,
        [decimal[]]$Capex,
        [decimal[]]$SBC,
        [decimal[]]$OtherReinvestment,
        [decimal]$TerminalGrowth,
        [int]$PreFadeYear,
        [bool]$GoingConcern,
        [int]$RecoveryPeriod = 0,
        [decimal]$CommonRecovery = 0
    )
    foreach ($array in @($TaaSTrucks,$TaaSMiles,$TaaSPrice,$DaaSTrucks,$DaaSMiles,$DaaSPrice,$GrossMargin,$RandD,$SgAndA,$DandA,$Capex,$SBC,$OtherReinvestment)) {
        if ($array.Count -ne 10) { throw "$Id requires ten values in every schedule array." }
    }
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability;
        TaaSTrucks=$TaaSTrucks; TaaSMiles=$TaaSMiles; TaaSPrice=$TaaSPrice;
        DaaSTrucks=$DaaSTrucks; DaaSMiles=$DaaSMiles; DaaSPrice=$DaaSPrice;
        GrossMargin=$GrossMargin; RandD=$RandD; SgAndA=$SgAndA;
        DandA=$DandA; Capex=$Capex; SBC=$SBC; OtherReinvestment=$OtherReinvestment;
        TerminalGrowth=$TerminalGrowth; PreFadeYear=$PreFadeYear; GoingConcern=$GoingConcern;
        RecoveryPeriod=$RecoveryPeriod; CommonRecovery=$CommonRecovery
    }
}

$scenarios = @(
    New-Scenario -Id 'O1' -Name 'DaaS Flywheel' -Probability (D '0.28') `
        -TaaSTrucks (A @('400','500','500','500','500','500','500','500','500','500')) `
        -TaaSMiles (A @('200000','200000','200000','200000','200000','200000','200000','200000','200000','200000')) `
        -TaaSPrice (A @('2','2','2','2','2','2','2','2','2','2')) `
        -DaaSTrucks (A @('67','3500','9000','20000','28000','35000','40000','43000','44500','45000')) `
        -DaaSMiles (A @('250000','250000','250000','240000','245000','245000','245000','245000','245000','245000')) `
        -DaaSPrice (A @('0.85','0.85','0.85','0.80','0.80','0.78','0.76','0.74','0.72','0.71')) `
        -GrossMargin (A @('0.05','0.25','0.48','0.58','0.55','0.50','0.40','0.30','0.23','0.20')) `
        -RandD (A @('780','760','720','700','720','750','820','850','850','840')) `
        -SgAndA (A @('180','220','280','400','480','500','550','600','640','650')) `
        -DandA (A @('30','40','45','50','50','55','60','65','70','75')) `
        -Capex (A @('180','50','35','35','40','50','60','70','75','80')) `
        -SBC (A @('210','210','205','200','190','180','170','160','150','140')) `
        -OtherReinvestment (A @('0','0','0','0','0','0','0','0','0','0')) `
        -TerminalGrowth (D '0.0025') -PreFadeYear 4 -GoingConcern $true

    New-Scenario -Id 'O2' -Name 'Shared Platform' -Probability (D '0.24') `
        -TaaSTrucks (A @('300','500','500','500','500','500','500','500','500','500')) `
        -TaaSMiles (A @('200000','200000','200000','200000','200000','200000','200000','200000','200000','200000')) `
        -TaaSPrice (A @('2','2','2','2','2','2','2','2','2','2')) `
        -DaaSTrucks (A @('12','1500','3500','6000','8000','9500','10500','11000','11250','11500')) `
        -DaaSMiles (A @('250000','230000','230000','220000','220000','220000','220000','220000','220000','220000')) `
        -DaaSPrice (A @('0.85','0.65','0.62','0.60','0.58','0.56','0.54','0.52','0.50','0.49')) `
        -GrossMargin (A @('-0.05','0.10','0.25','0.35','0.42','0.40','0.35','0.30','0.25','0.22')) `
        -RandD (A @('750','700','600','450','300','280','250','220','200','180')) `
        -SgAndA (A @('160','170','180','170','150','140','130','120','110','100')) `
        -DandA (A @('28','32','32','30','28','25','23','21','20','19')) `
        -Capex (A @('150','80','50','35','30','28','25','23','22','21')) `
        -SBC (A @('210','200','185','170','155','145','135','125','115','105')) `
        -OtherReinvestment (A @('0','0','0','0','0','0','0','0','0','0')) `
        -TerminalGrowth (D '0.0025') -PreFadeYear 5 -GoingConcern $true

    New-Scenario -Id 'O3' -Name 'Corridor Niche' -Probability (D '0.28') `
        -TaaSTrucks (A @('160','400','500','500','500','500','500','500','500','500')) `
        -TaaSMiles (A @('200000','200000','200000','200000','200000','200000','200000','200000','200000','200000')) `
        -TaaSPrice (A @('2','2','2','2','2','2','2','2','2','2')) `
        -DaaSTrucks (A @('11','300','600','1000','1500','2000','2300','2500','2600','2650')) `
        -DaaSMiles (A @('250000','200000','200000','200000','200000','200000','200000','200000','200000','200000')) `
        -DaaSPrice (A @('0.85','0.55','0.55','0.55','0.55','0.55','0.55','0.55','0.55','0.55')) `
        -GrossMargin (A @('-0.20','0','0.05','0.10','0.15','0.18','0.18','0.18','0.19','0.20')) `
        -RandD (A @('700','550','400','300','220','170','130','105','85','70')) `
        -SgAndA (A @('150','130','100','80','60','50','40','35','30','25')) `
        -DandA (A @('25','30','30','28','25','22','20','18','17','16')) `
        -Capex (A @('100','50','35','30','25','22','20','18','17','16')) `
        -SBC (A @('190','170','150','130','110','90','75','60','50','40')) `
        -OtherReinvestment (A @('0','0','0','0','0','0','0','0','0','0')) `
        -TerminalGrowth (D '0') -PreFadeYear 0 -GoingConcern $true

    New-Scenario -Id 'O4' -Name 'Safety Reset' -Probability (D '0.10') `
        -TaaSTrucks (A @('190','90','25','50','130','250','400','500','500','500')) `
        -TaaSMiles (A @('200000','180000','100000','100000','150000','180000','200000','200000','200000','200000')) `
        -TaaSPrice (A @('2','2','2','2','2','2','2','2','2','2')) `
        -DaaSTrucks (A @('20','35','20','45','110','250','550','950','1400','1800')) `
        -DaaSMiles (A @('250000','180000','100000','100000','150000','180000','200000','200000','200000','200000')) `
        -DaaSPrice (A @('0.85','0.65','0.50','0.50','0.50','0.50','0.50','0.50','0.50','0.50')) `
        -GrossMargin (A @('-0.10','-1.00','-2.00','-1.00','-0.30','0','0.10','0.15','0.18','0.20')) `
        -RandD (A @('750','500','250','180','160','150','140','130','120','100')) `
        -SgAndA (A @('200','350','200','150','100','80','70','65','60','50')) `
        -DandA (A @('25','25','20','18','16','15','15','16','18','20')) `
        -Capex (A @('130','40','10','10','15','20','25','30','35','40')) `
        -SBC (A @('190','150','100','80','60','50','45','40','35','30')) `
        -OtherReinvestment (A @('0','0','0','0','0','0','0','0','0','0')) `
        -TerminalGrowth (D '0') -PreFadeYear 0 -GoingConcern $false

    New-Scenario -Id 'O5' -Name 'Funding Failure' -Probability (D '0.10') `
        -TaaSTrucks (A @('130','190','0','0','0','0','0','0','0','0')) `
        -TaaSMiles (A @('200000','200000','0','0','0','0','0','0','0','0')) `
        -TaaSPrice (A @('2','2','0','0','0','0','0','0','0','0')) `
        -DaaSTrucks (A @('7','35','0','0','0','0','0','0','0','0')) `
        -DaaSMiles (A @('250000','200000','0','0','0','0','0','0','0','0')) `
        -DaaSPrice (A @('0.85','0.55','0','0','0','0','0','0','0','0')) `
        -GrossMargin (A @('-0.30','-0.20','0','0','0','0','0','0','0','0')) `
        -RandD (A @('650','350','0','0','0','0','0','0','0','0')) `
        -SgAndA (A @('150','180','0','0','0','0','0','0','0','0')) `
        -DandA (A @('25','20','0','0','0','0','0','0','0','0')) `
        -Capex (A @('100','30','0','0','0','0','0','0','0','0')) `
        -SBC (A @('180','100','0','0','0','0','0','0','0','0')) `
        -OtherReinvestment (A @('0','0','0','0','0','0','0','0','0','0')) `
        -TerminalGrowth (D '0') -PreFadeYear 0 -GoingConcern $false -RecoveryPeriod 2 -CommonRecovery (D '0')
)

[decimal]$probabilityTotal = D '0'
foreach ($s in $scenarios) { $probabilityTotal += $s.Probability }
if ($probabilityTotal -ne (D '1')) { throw "Outcome probabilities do not sum to one: $probabilityTotal" }

function Invoke-Model {
    param(
        [pscustomobject]$Scenario,
        [decimal]$DiscountRate,
        [bool]$ForceZeroBorrowing = $false,
        [int]$HoldRatiosAfter = 0
    )

    [decimal]$nol = $openingFederalNOL
    [decimal]$nwc = $openingNWC
    [decimal]$netPPE = $openingNetPPE
    [decimal]$otherAssetsNet = $otherOperatingAssetsNet
    [decimal]$operatingCash = $minimumOperatingCash
    [decimal]$debt = $openingDebt
    [decimal]$priorRevenue = $baselineRevenue
    [decimal]$discountFactor = D '1'
    [decimal]$pvOwnerCash = D '0'
    [decimal]$cumulativeOwnerFunding = D '0'
    $rows = @()

    [decimal]$heldGm = 0; [decimal]$heldRandDPct = 0; [decimal]$heldSgPct = 0
    [decimal]$heldDaPct = 0; [decimal]$heldCapexPct = 0; [decimal]$heldSbcPct = 0

    for ($i = 0; $i -lt 10; $i++) {
        [int]$t = $i + 1
        [datetime]$endDate = $valuationDate.AddYears($t)
        [decimal]$taasRevenue = $Scenario.TaaSTrucks[$i] * $Scenario.TaaSMiles[$i] * $Scenario.TaaSPrice[$i] / (D '1000000')
        [decimal]$daasRevenue = $Scenario.DaaSTrucks[$i] * $Scenario.DaaSMiles[$i] * $Scenario.DaaSPrice[$i] / (D '1000000')
        [decimal]$revenue = $taasRevenue + $daasRevenue

        [decimal]$gm = $Scenario.GrossMargin[$i]
        [decimal]$randD = $Scenario.RandD[$i]
        [decimal]$sgAndA = $Scenario.SgAndA[$i]
        [decimal]$da = $Scenario.DandA[$i]
        [decimal]$capex = $Scenario.Capex[$i]
        [decimal]$sbc = $Scenario.SBC[$i]
        [decimal]$otherReinvestment = $Scenario.OtherReinvestment[$i]

        if ($HoldRatiosAfter -gt 0 -and $t -eq $HoldRatiosAfter) {
            $heldGm = $gm
            if ($revenue -ne 0) {
                $heldRandDPct = $randD / $revenue
                $heldSgPct = $sgAndA / $revenue
                $heldDaPct = $da / $revenue
                $heldCapexPct = $capex / $revenue
                $heldSbcPct = $sbc / $revenue
            }
        }
        if ($HoldRatiosAfter -gt 0 -and $t -gt $HoldRatiosAfter -and $revenue -ne 0) {
            $gm = $heldGm
            $randD = $revenue * $heldRandDPct
            $sgAndA = $revenue * $heldSgPct
            $da = $revenue * $heldDaPct
            $capex = $revenue * $heldCapexPct
            $sbc = $revenue * $heldSbcPct
        }

        [decimal]$grossProfit = $revenue * $gm
        [decimal]$operatingIncome = $grossProfit - $randD - $sgAndA
        [decimal]$openingDebtThisPeriod = $debt
        [decimal]$interestExpense = $openingDebtThisPeriod * $debtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$tax = D '0'
        [decimal]$nolUsed = D '0'
        if ($pretaxIncome -gt 0) {
            [decimal]$maxDeduction = $pretaxIncome * $maxNolOffsetPct
            $nolUsed = MinD $nol $maxDeduction
            [decimal]$taxableIncome = $pretaxIncome - $nolUsed
            $tax = $taxableIncome * $federalTaxRate
            $nol -= $nolUsed
        }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$wcInvestment = ($revenue - $priorRevenue) * $wcInvestmentRate
        [decimal]$netInvestmentBeforeBorrowing = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$leverageShare = if ($ForceZeroBorrowing) { D '0' } else { $L }
        [decimal]$netBorrowing = $leverageShare * $netInvestmentBeforeBorrowing
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$recovery = if ($Scenario.RecoveryPeriod -eq $t) { $Scenario.CommonRecovery } else { D '0' }
        $ownerCash += $recovery

        $nwc += $wcInvestment
        $netPPE += ($capex - $da)
        if ($netPPE -lt 0) { $netPPE = D '0' }
        $otherAssetsNet += $otherReinvestment
        $debt += $netBorrowing
        # A restructuring/liquidation outcome stops using the generic operating statements.
        # The event-period common recovery is already in owner cash; all post-event
        # operating balances are extinguished so no synthetic WC release is counted.
        if ($Scenario.RecoveryPeriod -eq $t -and -not $Scenario.GoingConcern) {
            $operatingCash = D '0'
            $nwc = D '0'
            $netPPE = D '0'
            $otherAssetsNet = D '0'
            $debt = D '0'
        }
        [decimal]$investedCapital = $operatingCash + $nwc + $netPPE + $otherAssetsNet
        [decimal]$ownerFunding = if ($ownerCash -lt 0) { -$ownerCash } else { D '0' }
        $cumulativeOwnerFunding += $ownerFunding

        $discountFactor *= ((D '1') + $DiscountRate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv

        $rows += [pscustomobject]@{
            T=$t; EndDate=$endDate.ToString('yyyy-MM-dd');
            TaaSTrucks=$Scenario.TaaSTrucks[$i]; DaaSTrucks=$Scenario.DaaSTrucks[$i];
            TaaSRevenue=$taasRevenue; DaaSRevenue=$daasRevenue; Revenue=$revenue;
            Growth=if ($priorRevenue -ne 0) { $revenue / $priorRevenue - (D '1') } else { $null };
            GrossMargin=$gm; GrossProfit=$grossProfit; RandD=$randD; SgAndA=$sgAndA;
            OperatingIncome=$operatingIncome; InterestExpense=$interestExpense; PretaxIncome=$pretaxIncome;
            Tax=$tax; NolUsed=$nolUsed; EndingNOL=$nol; NetIncome=$netIncome; SBC=$sbc;
            DandA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            NetBorrowing=$netBorrowing; Recovery=$recovery; OwnerCash=$ownerCash;
            OperatingCash=$operatingCash; NWC=$nwc; NetPPE=$netPPE; OtherOperatingAssetsNet=$otherAssetsNet;
            InvestedCapital=$investedCapital; OpeningDebt=$openingDebtThisPeriod; EndingDebt=$debt;
            OwnerFunding=$ownerFunding; CumulativeOwnerFunding=$cumulativeOwnerFunding;
            DiscountFactor=$discountFactor; PVOwnerCash=$pv
        }
        $priorRevenue = if ($Scenario.RecoveryPeriod -eq $t -and -not $Scenario.GoingConcern) { D '0' } else { $revenue }
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = D '0'; [decimal]$terminalGrossMargin = D '0'; [decimal]$terminalRandD = D '0'
    [decimal]$terminalSgAndA = D '0'; [decimal]$terminalOperatingIncome = D '0'; [decimal]$terminalTax = D '0'
    [decimal]$terminalNetIncome = D '0'; [decimal]$terminalDA = D '0'; [decimal]$terminalCapex = D '0'
    [decimal]$terminalWCInvestment = D '0'; [decimal]$terminalOtherReinvestment = D '0'; [decimal]$terminalNetBorrowing = D '0'
    [decimal]$terminalOwnerCash = D '0'; [decimal]$terminalValue = D '0'; [decimal]$pvTerminal = D '0'
    [decimal]$terminalNopat = D '0'; [decimal]$terminalNetInvestment = D '0'; [decimal]$terminalReinvestmentRate = D '0'
    $impliedRonic = $null; $balanceSheetRonic = $null

    if ($Scenario.GoingConcern -and $last.Revenue -gt 0) {
        [decimal]$g = $Scenario.TerminalGrowth
        $terminalRevenue = $last.Revenue * ((D '1') + $g)
        $terminalGrossMargin = $last.GrossMargin
        [decimal]$lastRandDPct = $last.RandD / $last.Revenue
        [decimal]$lastSgPct = $last.SgAndA / $last.Revenue
        [decimal]$lastDaPct = $last.DandA / $last.Revenue
        [decimal]$lastCapexPct = $last.Capex / $last.Revenue
        [decimal]$lastOtherPct = if ($last.Revenue -ne 0) { $last.OtherReinvestment / $last.Revenue } else { D '0' }
        $terminalRandD = $terminalRevenue * $lastRandDPct
        $terminalSgAndA = $terminalRevenue * $lastSgPct
        $terminalDA = $terminalRevenue * $lastDaPct
        $terminalCapex = $terminalRevenue * $lastCapexPct
        $terminalOtherReinvestment = $terminalRevenue * $lastOtherPct
        [decimal]$terminalGrossProfit = $terminalRevenue * $terminalGrossMargin
        $terminalOperatingIncome = $terminalGrossProfit - $terminalRandD - $terminalSgAndA
        $terminalTax = if ($terminalOperatingIncome -gt 0) { $terminalOperatingIncome * $federalTaxRate } else { D '0' }
        $terminalNetIncome = $terminalOperatingIncome - $terminalTax
        $terminalWCInvestment = ($terminalRevenue - $last.Revenue) * $wcInvestmentRate
        $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
        [decimal]$leverageShare = if ($ForceZeroBorrowing) { D '0' } else { $L }
        $terminalNetBorrowing = $leverageShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
        $terminalNopat = $terminalOperatingIncome - $terminalTax
        if ($terminalNopat -ne 0) { $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat }
        if ($terminalReinvestmentRate -ne 0) { $impliedRonic = $g / $terminalReinvestmentRate }
        [decimal]$terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
        if ($terminalInvestedCapital -ne 0) { $balanceSheetRonic = $terminalNopat / $terminalInvestedCapital }
        if ($terminalOwnerCash -gt 0 -and $DiscountRate -gt $g) {
            $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
            $pvTerminal = $terminalValue / $last.DiscountFactor
        }
    }

    [decimal]$unflooredEquityValue = $pvOwnerCash + $pvTerminal + $excessAssets
    [decimal]$equityValue = MaxD $unflooredEquityValue (D '0')
    [decimal]$perShare = $equityValue / $dilutedShares

    [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; PVOwnerCash=$pvOwnerCash;
        TerminalRevenue=$terminalRevenue; TerminalGrossMargin=$terminalGrossMargin;
        TerminalRandD=$terminalRandD; TerminalSgAndA=$terminalSgAndA;
        TerminalOperatingIncome=$terminalOperatingIncome; TerminalTax=$terminalTax;
        TerminalNetIncome=$terminalNetIncome; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex;
        TerminalWCInvestment=$terminalWCInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment;
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; TerminalNopat=$terminalNopat;
        TerminalNetInvestment=$terminalNetInvestment; TerminalReinvestmentRate=$terminalReinvestmentRate;
        ImpliedRonic=$impliedRonic; BalanceSheetRonic=$balanceSheetRonic;
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare
    }
}

$results = @()
foreach ($scenario in $scenarios) {
    $base = Invoke-Model -Scenario $scenario -DiscountRate $r
    $zeroBorrow = Invoke-Model -Scenario $scenario -DiscountRate $r -ForceZeroBorrowing $true
    $lowRate = Invoke-Model -Scenario $scenario -DiscountRate $rateDown
    $highRate = Invoke-Model -Scenario $scenario -DiscountRate $rateUp
    $preFade = if ($scenario.PreFadeYear -gt 0) { Invoke-Model -Scenario $scenario -DiscountRate $r -HoldRatiosAfter $scenario.PreFadeYear } else { $null }
    $results += [pscustomobject]@{ Base=$base; ZeroBorrow=$zeroBorrow; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
}

[decimal]$weightedPerShare = D '0'
foreach ($result in $results) { $weightedPerShare += $result.Base.PerShare * $result.Base.Scenario.Probability }

Write-Output ("DECIMAL TEST: {0}" -f $test)
Write-Output ("CONSTANTS: r={0:P4} = Treasury {1:P4} + ERP {2:P4}; excess assets={3:N4}; diluted shares={4:N6}; opening invested capital={5:N1}; debt={6:N1}; L={7:P4}; units=USDm except per-mile and per-share" -f $r,$treasury10Y,$impliedERP,$excessAssets,$dilutedShares,$openingInvestedCapital,$openingDebt,$L)
Write-Output ("Cash timing: Sep-30 excess {0:N4} - pre-valuation guided burn {1:N4} = Nov-11 excess {2:N4}" -f $excessAssetsAtSep30,$preValuationCashUse,$excessAssets)
Write-Output ("Period-1 management component: remaining Q4 revenue {0:N4} + Jan-1 to Nov-11 share of 2027 target {1:N4} = {2:N4}" -f ($q4RevenueGuide*$remainingQ4Days/$q4Days),($management2027Revenue*$days2027ThroughNov11/(D '365')),$p1ManagementRevenue)
Write-Output ("Q3 annualized comparators: revenue {0:N1}; gross margin {1:P2}; capex {2:N1}; D&A {3:N1}; tax {4:N1}" -f $q3AnnualizedRevenue,$q3GrossMargin,$q3AnnualizedCapex,$q3AnnualizedDA,$q3AnnualizedTax)
Write-Output ("Probability total: {0:N9}" -f $probabilityTotal)

foreach ($result in $results) {
    $m = $result.Base
    Write-Output ''
    Write-Output ("{0} {1} probability {2:P2}" -f $m.Scenario.Id,$m.Scenario.Name,$m.Scenario.Probability)
    Write-Output 'INCOME AND DRIVER SCHEDULE'
    Write-Output ('{0,2} {1,10} {2,8} {3,8} {4,9} {5,9} {6,7} {7,9} {8,9} {9,9} {10,9} {11,9} {12,9} {13,9} {14,9}' -f 'T','End','TaaS','DaaS','TaaSRev','DaaSRev','GM%','GP','R&D','SG&A','OpInc','Interest','Pretax','Tax','NetInc')
    foreach ($row in $m.Rows) {
        Write-Output ('{0,2} {1,10} {2,8:N0} {3,8:N0} {4,9:N1} {5,9:N1} {6,7:P1} {7,9:N1} {8,9:N1} {9,9:N1} {10,9:N1} {11,9:N1} {12,9:N1} {13,9:N1} {14,9:N1}' -f $row.T,$row.EndDate,$row.TaaSTrucks,$row.DaaSTrucks,$row.TaaSRevenue,$row.DaaSRevenue,$row.GrossMargin,$row.GrossProfit,$row.RandD,$row.SgAndA,$row.OperatingIncome,$row.InterestExpense,$row.PretaxIncome,$row.Tax,$row.NetIncome)
    }
    Write-Output 'OWNER CASH AND OPERATING BALANCE SHEET'
    Write-Output ('{0,2} {1,10} {2,9} {3,8} {4,8} {5,8} {6,8} {7,8} {8,9} {9,8} {10,8} {11,8} {12,9} {13,8} {14,10} {15,9}' -f 'T','End','NetInc','D&A','Capex','WCInv','Other','NetDebt','OwnerCash','OpCash','NWC','NetPPE','InvCap','Debt','CumFunding','PV OCF')
    foreach ($row in $m.Rows) {
        Write-Output ('{0,2} {1,10} {2,9:N1} {3,8:N1} {4,8:N1} {5,8:N1} {6,8:N1} {7,8:N1} {8,9:N1} {9,8:N1} {10,8:N1} {11,8:N1} {12,9:N1} {13,8:N1} {14,10:N1} {15,9:N1}' -f $row.T,$row.EndDate,$row.NetIncome,$row.DandA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.OperatingCash,$row.NWC,$row.NetPPE,$row.InvestedCapital,$row.EndingDebt,$row.CumulativeOwnerFunding,$row.PVOwnerCash)
    }
    Write-Output ("SBC memo (embedded in expenses, never added back): {0}" -f (($m.Rows | ForEach-Object { '{0:N1}' -f $_.SBC }) -join ', '))
    Write-Output ("TERMINAL: Revenue {0:N1}; GM {1:P2}; R&D {2:N1}; SG&A {3:N1}; OpInc {4:N1}; tax {5:N1}; NI {6:N1}; D&A {7:N1}; capex {8:N1}; WCInv {9:N1}; other {10:N1}; net borrowing {11:N1}; owner cash {12:N1}; net investment {13:N1}; reinvestment rate {14:P2}; implied RONIC {15}; balance-sheet ROIC/RONIC {16}; r {17:P2}" -f `
        $m.TerminalRevenue,$m.TerminalGrossMargin,$m.TerminalRandD,$m.TerminalSgAndA,$m.TerminalOperatingIncome,$m.TerminalTax,$m.TerminalNetIncome,$m.TerminalDA,$m.TerminalCapex,$m.TerminalWCInvestment,$m.TerminalOtherReinvestment,$m.TerminalNetBorrowing,$m.TerminalOwnerCash,$m.TerminalNetInvestment,$m.TerminalReinvestmentRate,($(if ($null -eq $m.ImpliedRonic) {'NM'} else {'{0:P2}' -f $m.ImpliedRonic})),($(if ($null -eq $m.BalanceSheetRonic) {'NM'} else {'{0:P2}' -f $m.BalanceSheetRonic})),$r)
    Write-Output ("VALUATION: PV explicit {0:N1}; PV terminal {1:N1}; excess assets {2:N1}; unfloored equity {3:N1}; floored equity {4:N1}; per share {5:N4}; zero-borrowing per share {6:N4}; r-100bp {7:N4}; r+100bp {8:N4}; pre-fade ratios sensitivity {9}" -f `
        $m.PVOwnerCash,$m.PVTerminal,$excessAssets,$m.UnflooredEquityValue,$m.EquityValue,$m.PerShare,$result.ZeroBorrow.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare,($(if ($null -eq $result.PreFade) {'NM'} else {'{0:N4}' -f $result.PreFade.PerShare})))
}

Write-Output ''
Write-Output 'OUTCOME SUMMARY'
Write-Output ('{0,3} {1,-18} {2,12} {3,14} {4,14} {5,14} {6,14}' -f 'ID','Name','Probability','PerShare','ZeroBorrow','PreFadeSens','Weighted')
foreach ($result in $results) {
    $m = $result.Base
    [decimal]$weighted = $m.PerShare * $m.Scenario.Probability
    Write-Output ('{0,3} {1,-18} {2,12:P2} {3,14:N4} {4,14:N4} {5,14} {6,14:N4}' -f $m.Scenario.Id,$m.Scenario.Name,$m.Scenario.Probability,$m.PerShare,$result.ZeroBorrow.PerShare,($(if ($null -eq $result.PreFade) {'NM'} else {'{0:N4}' -f $result.PreFade.PerShare})),$weighted)
}
Write-Output ("Probability-weighted scenario value per share: {0:N4}" -f $weightedPerShare)
