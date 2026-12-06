$ErrorActionPreference = 'Stop'

# All financial values are USD millions except per-share values and ratios.
# Test required by the policy: 100 / (1 + 10%) = 90.9090909090909...
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
Write-Output ("KNOWN_TEST`t{0}" -f $known)

$r = [decimal]0.0918
$rLow = [decimal]0.0818
$rHigh = [decimal]0.1018
$shares = [decimal]24242
$excess = [decimal]96892
$debt = [decimal]33366
$minimumCash = [decimal]15000
$startNwc = [decimal]56024
$startPpe = [decimal]14285
$fixedOperatingAssets = [decimal]52461 # goodwill, intangibles, leases, DTA and other operating assets
$otherOperatingLiabilities = [decimal]15903
$startEquity = [decimal]88501
$historicalNormalizedNi = [decimal]167230.166230344
$historicalInvestedCapital = $startEquity + $debt - $minimumCash
$historicalRoc = $historicalNormalizedNi / $historicalInvestedCapital

$periods = @('P1','P2','P3','P4','P5','P6','P7','P8','P9','P10')
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

$outcomes = @(
    @{
        Id='O1'; Name='Platform Compounding'; Probability=[decimal]0.37; G=[decimal]0.03
        Revenue=@(610000,820000,990000,1120000,1240000,1330000,1410000,1470000,1525000,1600000)
        Graphics=@(30000,33000,36000,39000,42000,45000,48000,51000,54000,57000)
        GrossMargin=@(.72,.725,.72,.71,.70,.69,.68,.67,.665,.66)
        OpexRatio=@(.09,.10,.11,.12,.13,.14,.15,.16,.17,.18)
        Charge=@(0,0,0,0,0,0,0,0,0,0)
        TaxRate=@(.17,.17,.175,.175,.18,.18,.18,.18,.18,.18)
        CapexRatio=@(.035,.04,.04,.038,.036,.034,.032,.03,.029,.03)
        DaRatio=@(.012,.014,.017,.02,.022,.023,.024,.024,.024,.024)
        NwcRatio=@(.18,.17,.16,.15,.145,.14,.135,.13,.125,.12)
        OtherRatio=@(.04,.04,.04,.04,.04,.038,.037,.036,.035,.038)
        SbcRatio=@(.022,.020,.018,.017,.016,.015,.014,.013,.012,.011)
    },
    @{
        Id='O2'; Name='Workload Bifurcation'; Probability=[decimal]0.31; G=[decimal]0.025
        Revenue=@(570000,680000,760000,840000,925000,985000,1035000,1080000,1125000,1180000)
        Graphics=@(30000,32000,34000,36000,38000,40000,42000,44000,46000,48000)
        GrossMargin=@(.71,.69,.67,.65,.63,.62,.61,.60,.59,.58)
        OpexRatio=@(.10,.12,.14,.16,.18,.19,.20,.215,.23,.24)
        Charge=@(0,0,0,0,0,0,0,0,0,0)
        TaxRate=@(.17,.175,.18,.18,.185,.185,.19,.19,.19,.19)
        CapexRatio=@(.035,.04,.04,.038,.035,.032,.03,.028,.027,.026)
        DaRatio=@(.012,.015,.018,.021,.022,.023,.023,.023,.023,.023)
        NwcRatio=@(.18,.17,.16,.15,.14,.13,.125,.12,.118,.115)
        OtherRatio=@(.04,.04,.038,.036,.034,.033,.032,.031,.03,.03)
        SbcRatio=@(.023,.022,.021,.020,.019,.018,.017,.016,.015,.014)
    },
    @{
        Id='O3'; Name='Open Compute'; Probability=[decimal]0.16; G=[decimal]0.025
        Revenue=@(500000,520000,500000,510000,530000,550000,570000,590000,610000,630000)
        Graphics=@(30000,31000,32000,33000,34000,35000,36000,37000,38000,39000)
        GrossMargin=@(.69,.62,.55,.52,.50,.48,.47,.46,.47,.465)
        OpexRatio=@(.11,.16,.20,.23,.25,.27,.28,.29,.295,.30)
        Charge=@(0,0,0,0,0,0,0,0,0,0)
        TaxRate=@(.17,.175,.18,.18,.185,.19,.19,.19,.19,.19)
        CapexRatio=@(.032,.035,.03,.028,.026,.024,.023,.022,.021,.02)
        DaRatio=@(.012,.015,.018,.02,.022,.023,.023,.023,.023,.023)
        NwcRatio=@(.18,.17,.16,.15,.14,.13,.12,.115,.11,.105)
        OtherRatio=@(.035,.035,.032,.03,.025,.027,.029,.031,.035,.0365)
        SbcRatio=@(.024,.024,.023,.022,.021,.020,.019,.018,.017,.016)
    },
    @{
        Id='O4'; Name='Demand Retrenchment'; Probability=[decimal]0.15; G=[decimal]0.025
        Revenue=@(460000,350000,280000,300000,330000,350000,370000,390000,408000,424000)
        Graphics=@(30000,28000,26000,27000,28000,29000,30000,31000,32000,33000)
        GrossMargin=@(.68,.55,.42,.45,.48,.50,.51,.52,.525,.53)
        OpexRatio=@(.14,.25,.35,.34,.34,.35,.36,.37,.375,.38)
        Charge=@(0,50000,57000,20000,10000,0,0,0,0,0)
        TaxRate=@(.17,.17,.15,.18,.19,.19,.19,.19,.19,.19)
        CapexRatio=@(.03,.035,.025,.02,.022,.025,.028,.03,.031,.032)
        DaRatio=@(.012,.016,.022,.028,.03,.03,.03,.03,.03,.03)
        NwcRatio=@(.18,.16,.13,.12,.12,.12,.12,.12,.12,.12)
        OtherRatio=@(.05,.12,.10,.04,.025,.025,.025,.025,.025,.025)
        SbcRatio=@(.025,.028,.030,.029,.027,.025,.023,.021,.019,.018)
    }
)

$results = @{}

foreach ($o in $outcomes) {
    $calc = @{
        Revenue=@(); Compute=@(); Graphics=@(); Growth=@(); GrossProfit=@(); Cogs=@();
        Opex=@(); Research=@(); Sga=@(); Sbc=@(); Charge=@(); OperatingIncome=@(); Interest=@();
        Pretax=@(); Tax=@(); NetIncome=@(); Capex=@(); Da=@(); Nwc=@(); NwcInvestment=@();
        OtherReinvestment=@(); OwnerCash=@(); OwnerMargin=@(); DiscountFactor=@(); PvOwnerCash=@();
        OperatingCurrentAssets=@(); OperatingCurrentLiabilities=@(); Ppe=@(); GrowthAssets=@();
        TotalOperatingAssets=@(); Equity=@(); BalanceCheck=@()
    }
    $previousRevenue = [decimal]302970
    $previousNwc = $startNwc
    $previousPpe = $startPpe
    $previousGrowthAssets = [decimal]0
    $previousEquity = $startEquity
    $factor = [decimal]1
    $sumPv = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $revenue = [decimal]$o.Revenue[$i]
        $graphics = [decimal]$o.Graphics[$i]
        $compute = $revenue - $graphics
        $growth = $revenue / $previousRevenue - [decimal]1
        $grossProfit = $revenue * [decimal]$o.GrossMargin[$i]
        $cogs = $revenue - $grossProfit
        $opex = $revenue * [decimal]$o.OpexRatio[$i]
        $research = $opex * [decimal]0.84
        $sga = $opex - $research
        $sbc = $revenue * [decimal]$o.SbcRatio[$i]
        $charge = [decimal]$o.Charge[$i]
        $operatingIncome = $grossProfit - $opex - $charge
        $interest = [decimal]1170
        $pretax = $operatingIncome - $interest
        $tax = $pretax * [decimal]$o.TaxRate[$i]
        $netIncome = $pretax - $tax
        $capex = $revenue * [decimal]$o.CapexRatio[$i]
        $da = $revenue * [decimal]$o.DaRatio[$i]
        $nwc = $revenue * [decimal]$o.NwcRatio[$i]
        $nwcInvestment = $nwc - $previousNwc
        $otherReinvestment = $revenue * [decimal]$o.OtherRatio[$i]
        $ownerCash = $netIncome + $da - $capex - $nwcInvestment - $otherReinvestment
        $ownerMargin = $ownerCash / $revenue

        $factor = $factor * ([decimal]1 + $r)
        $pv = $ownerCash / $factor
        $sumPv = $sumPv + $pv

        $operatingCurrentLiabilities = $revenue * [decimal]0.14
        $operatingCurrentAssets = $nwc + $operatingCurrentLiabilities
        $ppe = $previousPpe + $capex - $da
        $growthAssets = $previousGrowthAssets + $otherReinvestment
        $totalAssets = $minimumCash + $operatingCurrentAssets + $ppe + $fixedOperatingAssets + $growthAssets
        $equity = $totalAssets - $operatingCurrentLiabilities - $otherOperatingLiabilities - $debt
        $equityRoll = $previousEquity + $netIncome - $ownerCash
        $balanceCheck = $equity - $equityRoll

        $calc.Revenue += $revenue; $calc.Compute += $compute; $calc.Graphics += $graphics; $calc.Growth += $growth
        $calc.GrossProfit += $grossProfit; $calc.Cogs += $cogs; $calc.Opex += $opex
        $calc.Research += $research; $calc.Sga += $sga; $calc.Sbc += $sbc; $calc.Charge += $charge
        $calc.OperatingIncome += $operatingIncome; $calc.Interest += $interest; $calc.Pretax += $pretax
        $calc.Tax += $tax; $calc.NetIncome += $netIncome; $calc.Capex += $capex; $calc.Da += $da
        $calc.Nwc += $nwc; $calc.NwcInvestment += $nwcInvestment; $calc.OtherReinvestment += $otherReinvestment
        $calc.OwnerCash += $ownerCash; $calc.OwnerMargin += $ownerMargin; $calc.DiscountFactor += $factor
        $calc.PvOwnerCash += $pv; $calc.OperatingCurrentAssets += $operatingCurrentAssets
        $calc.OperatingCurrentLiabilities += $operatingCurrentLiabilities; $calc.Ppe += $ppe
        $calc.GrowthAssets += $growthAssets; $calc.TotalOperatingAssets += $totalAssets
        $calc.Equity += $equity; $calc.BalanceCheck += $balanceCheck

        $previousRevenue = $revenue; $previousNwc = $nwc; $previousPpe = $ppe
        $previousGrowthAssets = $growthAssets; $previousEquity = $equity
    }

    # Period 11 is used only to capitalize cash at the end of P10.
    $rev11 = $calc.Revenue[9] * ([decimal]1 + [decimal]$o.G)
    $gp11 = $rev11 * [decimal]$o.GrossMargin[9]
    $opex11 = $rev11 * [decimal]$o.OpexRatio[9]
    $oi11 = $gp11 - $opex11
    $pretax11 = $oi11 - [decimal]1170
    $tax11 = $pretax11 * [decimal]$o.TaxRate[9]
    $ni11 = $pretax11 - $tax11
    $capex11 = $rev11 * [decimal]$o.CapexRatio[9]
    $da11 = $rev11 * [decimal]$o.DaRatio[9]
    $nwc11 = $rev11 * [decimal]$o.NwcRatio[9]
    $wc11 = $nwc11 - $calc.Nwc[9]
    $other11 = $rev11 * [decimal]$o.OtherRatio[9]
    $fcfe11 = $ni11 + $da11 - $capex11 - $wc11 - $other11
    $terminalValue = $fcfe11 / ($r - [decimal]$o.G)
    $pvTerminal = $terminalValue / $calc.DiscountFactor[9]
    $equityValue = $sumPv + $pvTerminal + $excess
    $perShare = $equityValue / $shares
    $terminalReinvestment = $capex11 - $da11 + $wc11 + $other11
    $terminalReinvestmentRate = $terminalReinvestment / $ni11
    $impliedRonic = [decimal]$o.G / $terminalReinvestmentRate

    $ppe11 = $calc.Ppe[9] + $capex11 - $da11
    $growthAssets11 = $calc.GrowthAssets[9] + $other11
    $ocl11 = $rev11 * [decimal]0.14
    $oca11 = $nwc11 + $ocl11
    $assets11 = $minimumCash + $oca11 + $ppe11 + $fixedOperatingAssets + $growthAssets11
    $equity11 = $assets11 - $ocl11 - $otherOperatingLiabilities - $debt
    $ic10 = $calc.Equity[9] + $debt - $minimumCash
    $ic11 = $equity11 + $debt - $minimumCash
    $balanceSheetRonic = ($ni11 - $calc.NetIncome[9]) / ($ic11 - $ic10)

    # Rate sensitivities use the identical operating path.
    $factorLow=[decimal]1; $factorHigh=[decimal]1; $pvLow=[decimal]0; $pvHigh=[decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $factorLow = $factorLow * ([decimal]1 + $rLow)
        $factorHigh = $factorHigh * ([decimal]1 + $rHigh)
        $pvLow = $pvLow + $calc.OwnerCash[$i] / $factorLow
        $pvHigh = $pvHigh + $calc.OwnerCash[$i] / $factorHigh
    }
    $pvLow = $pvLow + ($fcfe11 / ($rLow - [decimal]$o.G)) / $factorLow + $excess
    $pvHigh = $pvHigh + ($fcfe11 / ($rHigh - [decimal]$o.G)) / $factorHigh + $excess
    $perShareLowRate = $pvLow / $shares
    $perShareHighRate = $pvHigh / $shares

    # Pre-fade sensitivity: terminal P11 uses P5 operating/reinvestment ratios on P11 revenue.
    $gp11PreFade = $rev11 * [decimal]$o.GrossMargin[4]
    $opex11PreFade = $rev11 * [decimal]$o.OpexRatio[4]
    $pretax11PreFade = $gp11PreFade - $opex11PreFade - [decimal]1170
    $ni11PreFade = $pretax11PreFade * ([decimal]1 - [decimal]$o.TaxRate[4])
    $capex11PreFade = $rev11 * [decimal]$o.CapexRatio[4]
    $da11PreFade = $rev11 * [decimal]$o.DaRatio[4]
    $nwc11PreFade = $rev11 * [decimal]$o.NwcRatio[4]
    $other11PreFade = $rev11 * [decimal]$o.OtherRatio[4]
    $fcfe11PreFade = $ni11PreFade + $da11PreFade - $capex11PreFade - ($nwc11PreFade - $calc.Nwc[9]) - $other11PreFade
    $preFadeEquityValue = $sumPv + ($fcfe11PreFade / ($r - [decimal]$o.G)) / $calc.DiscountFactor[9] + $excess
    $preFadePerShare = $preFadeEquityValue / $shares

    $calc.SumPv = $sumPv; $calc.Rev11 = $rev11; $calc.Ni11 = $ni11; $calc.Capex11 = $capex11
    $calc.Da11 = $da11; $calc.Nwc11 = $nwc11; $calc.Wc11 = $wc11; $calc.Other11 = $other11
    $calc.Fcfe11 = $fcfe11; $calc.TerminalValue = $terminalValue; $calc.PvTerminal = $pvTerminal
    $calc.EquityValue = $equityValue; $calc.PerShare = $perShare; $calc.TerminalReinvestment = $terminalReinvestment
    $calc.TerminalReinvestmentRate = $terminalReinvestmentRate; $calc.ImpliedRonic = $impliedRonic
    $calc.BalanceSheetRonic = $balanceSheetRonic; $calc.PerShareLowRate = $perShareLowRate
    $calc.PerShareHighRate = $perShareHighRate; $calc.PreFadePerShare = $preFadePerShare
    $calc.TerminalShare = $pvTerminal / $equityValue; $calc.Outcome = $o
    $results[$o.Id] = $calc
}

$probabilitySum = [decimal]0
$scenarioPerShare = [decimal]0
foreach ($o in $outcomes) {
    $probabilitySum = $probabilitySum + [decimal]$o.Probability
    $scenarioPerShare = $scenarioPerShare + [decimal]$o.Probability * [decimal]$results[$o.Id].PerShare
}

# O5: immediate P1 restructuring. Excess assets enter at research's full amount.
# Existing operating assets receive 30% in liquidation; a 10% cancellation claim is
# applied to the disclosed $279bn supply/capacity commitments. These two rates are judgments.
$o5RecoverableExcess = $excess
$o5RecoverableOperatingAssets = [decimal]179789 * [decimal]0.30
$o5OnBalanceClaims = [decimal]91288
$o5GuaranteeClaim = [decimal]105000
$o5SupplyCancellationClaim = [decimal]279000 * [decimal]0.10
$o5EventRecoveryBeforeCommon = $o5RecoverableExcess + $o5RecoverableOperatingAssets - $o5OnBalanceClaims - $o5GuaranteeClaim - $o5SupplyCancellationClaim
$o5Factor = [decimal]1 + $r
$o5UnflooredEquity = $o5EventRecoveryBeforeCommon / $o5Factor
$o5ReportedEquity = [decimal]0
if ($o5UnflooredEquity -gt 0) { $o5ReportedEquity = $o5UnflooredEquity }
$o5PerShare = $o5ReportedEquity / $shares
$probabilitySum = $probabilitySum + [decimal]0.01
$scenarioPerShare = $scenarioPerShare + [decimal]0.01 * $o5PerShare

Write-Output ("GLOBAL`tProbabilitySum={0}`tScenarioPerShare={1}`tHistoricalROC={2}" -f $probabilitySum,$scenarioPerShare,$historicalRoc)
Write-Output ("O5`tRecoverableExcess={0}`tRecoverableOperatingAssets={1}`tOnBalanceClaims={2}`tGuaranteeClaim={3}`tSupplyCancellationClaim={4}`tEventDeficit={5}`tUnflooredPV={6}`tReportedEquity={7}`tPerShare={8}" -f $o5RecoverableExcess,$o5RecoverableOperatingAssets,$o5OnBalanceClaims,$o5GuaranteeClaim,$o5SupplyCancellationClaim,$o5EventRecoveryBeforeCommon,$o5UnflooredEquity,$o5ReportedEquity,$o5PerShare)

foreach ($o in $outcomes) {
    $c = $results[$o.Id]
    Write-Output ("SUMMARY`t{0}`t{1}`tProb={2}`tPVExplicit={3}`tPVTerminal={4}`tExcess={5}`tEquity={6}`tPerShare={7}`tLowRatePS={8}`tHighRatePS={9}`tPreFadePS={10}`tTerminalShare={11}`tTermReinvestRate={12}`tImpliedRONIC={13}`tBSRONIC={14}" -f $o.Id,$o.Name,$o.Probability,$c.SumPv,$c.PvTerminal,$excess,$c.EquityValue,$c.PerShare,$c.PerShareLowRate,$c.PerShareHighRate,$c.PreFadePerShare,$c.TerminalShare,$c.TerminalReinvestmentRate,$c.ImpliedRonic,$c.BalanceSheetRonic)
    for ($i=0; $i -lt 10; $i++) {
        Write-Output ("SCHEDULE`t{0}`t{1}`t{2}`tRevenue={3}`tCompute={4}`tGraphics={5}`tGrowth={6}`tGP={7}`tCOGS={8}`tOpex={9}`tRND={10}`tSGA={11}`tSBC={12}`tCharge={13}`tOI={14}`tInterest={15}`tPretax={16}`tTax={17}`tNI={18}`tDA={19}`tCapex={20}`tWCInv={21}`tOtherReinv={22}`tOwnerCash={23}`tOwnerMargin={24}`tDF={25}`tPV={26}" -f $o.Id,$periods[$i],$dates[$i],$c.Revenue[$i],$c.Compute[$i],$c.Graphics[$i],$c.Growth[$i],$c.GrossProfit[$i],$c.Cogs[$i],$c.Opex[$i],$c.Research[$i],$c.Sga[$i],$c.Sbc[$i],$c.Charge[$i],$c.OperatingIncome[$i],$c.Interest[$i],$c.Pretax[$i],$c.Tax[$i],$c.NetIncome[$i],$c.Da[$i],$c.Capex[$i],$c.NwcInvestment[$i],$c.OtherReinvestment[$i],$c.OwnerCash[$i],$c.OwnerMargin[$i],$c.DiscountFactor[$i],$c.PvOwnerCash[$i])
        Write-Output ("BALANCE`t{0}`t{1}`t{2}`tMinCash={3}`tOCA={4}`tOCL={5}`tNWC={6}`tPPE={7}`tFixedOpAssets={8}`tGrowthAssets={9}`tTotalAssets={10}`tOtherOpLiab={11}`tDebt={12}`tEquity={13}`tCheck={14}" -f $o.Id,$periods[$i],$dates[$i],$minimumCash,$c.OperatingCurrentAssets[$i],$c.OperatingCurrentLiabilities[$i],$c.Nwc[$i],$c.Ppe[$i],$fixedOperatingAssets,$c.GrowthAssets[$i],$c.TotalOperatingAssets[$i],$otherOperatingLiabilities,$debt,$c.Equity[$i],$c.BalanceCheck[$i])
    }
    Write-Output ("TERMINAL`t{0}`tRev11={1}`tNI11={2}`tDA11={3}`tCapex11={4}`tWCInv11={5}`tOther11={6}`tFCFE11={7}`tTV={8}`tTermReinvest={9}" -f $o.Id,$c.Rev11,$c.Ni11,$c.Da11,$c.Capex11,$c.Wc11,$c.Other11,$c.Fcfe11,$c.TerminalValue,$c.TerminalReinvestment)
}
