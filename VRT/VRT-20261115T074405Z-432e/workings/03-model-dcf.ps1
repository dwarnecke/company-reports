$ErrorActionPreference = 'Stop'

# Vertiv Stage 03 (Model) DCF.
# Monetary amounts are USD millions, shares are millions, rates are decimals.
# Period t ends on November 15 in 2026+t and cash is received at period end.

# Known-value test required by the common analytical policy.
$test = [decimal]100
1..2 | ForEach-Object { $test = $test * ([decimal]1 + [decimal]0.10) }
if ($test -ne [decimal]121) { throw "Decimal arithmetic test failed: $test" }

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }

$treasury10y = [decimal]0.0515
$impliedErp = [decimal]0.0441
$equityHurdle = $treasury10y + $impliedErp
$terminalTaxRate = [decimal]0.235
$shares = [decimal]392.746774
$excessAssets = [decimal]1511.7
$openingDebt = [decimal]2928.5
$openingBookEquity = [decimal]5502.0
$openingInvestedCapital = $openingBookEquity + $openingDebt - $excessAssets
$lenderShare = $openingDebt / $openingInvestedCapital
$q4GuidanceMidpoint = [decimal]4413.0
$q3RunAmericas = [decimal]2988.8 * [decimal]4
$q3RunApac = [decimal]779.3 * [decimal]4
$q3RunEmea = [decimal]544.7 * [decimal]4
$q3RunTotal = $q3RunAmericas + $q3RunApac + $q3RunEmea
$postValuationQ4Fraction = [decimal]46 / [decimal]92
$fy2027Fraction = [decimal]319 / [decimal]365
$uigMaximumEarnout = [decimal]1150.0
$q3GaapOperatingMargin = (D '983.8') / (D '4312.8')
$q3AdjustedOperatingMargin = (D '1086.9') / (D '4312.8')
$q3AnnualizedCapex = ((D '139.1') + (D '2.7')) * (D '4')
$q3AnnualizedDA = ((D '39.8') + (D '68.1')) * (D '4')
$q3EffectiveTaxRate = (D '230.3') / ((D '983.8') - (D '6.4') + (D '17.4'))
$q4GaapOperatingMargin = (D '1073.6') / $q4GuidanceMidpoint
$q4AdjustedOperatingMargin = (D '1137.5') / $q4GuidanceMidpoint
$q4EffectiveTaxRate = (D '240.8') / ((D '1073.6') - (D '14.8'))
$fy2026GaapOperatingMargin = (D '3135.4') / (D '14650.0')
$fy2026AdjustedOperatingMargin = (D '3515.0') / (D '14650.0')
$fy2026EffectiveTaxRate = (D '641.5') / ((D '3135.4') - (D '34.2') - (D '6.2') + (D '16.9'))
$fy2025InvestedCapital = (D '3941.3') + (D '2913.0') - (D '1728.4') - (D '99.5')
$fy2025ReturnOnInvestedCapital = ((D '1829.7') * ([decimal]1 - ((D '409.1') / (D '1741.9')))) / $fy2025InvestedCapital

function Linear-Path {
    param([decimal]$Start, [decimal]$Finish, [int]$Count)
    $values = [decimal[]]::new($Count)
    for ($i = 0; $i -lt $Count; $i++) {
        if ($Count -eq 1) { $values[$i] = $Finish }
        else { $values[$i] = $Start + (($Finish - $Start) * [decimal]$i / [decimal]($Count - 1)) }
    }
    return ,$values
}

function A { param([string[]]$Values) return ,[decimal[]]($Values | ForEach-Object { D $_ }) }

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Systems leader'; Probability=D '0.31'; FY2027Revenue=D '17580.0'
        AmericasGrowth=A @('0.18','0.15','0.13','0.11','0.085','0.070','0.060','0.048','0.040')
        ApacGrowth=A @('0.16','0.14','0.12','0.10','0.080','0.065','0.055','0.045','0.040')
        EmeaGrowth=A @('0.14','0.12','0.10','0.08','0.070','0.055','0.048','0.040','0.038')
        EbitMargin=A @('0.230','0.235','0.240','0.245','0.245','0.240','0.235','0.230','0.225','0.220')
        DaMargin=Linear-Path (D '0.032') (D '0.025') 10
        CapexMargin=Linear-Path (D '0.040') (D '0.030') 10
        WcMargin=A @('0.020','0.018','0.015','0.012','0.010','0.008','0.007','0.006','0.005','0.005')
        OtherStart=D '0.020'; TerminalGrowth=D '0.035'; TerminalRonc=D '0.110'
        Mechanism='Integrated systems and service share gains; Americas leads and margin holds above parity.'
    },
    [pscustomobject]@{
        ID='O2'; Name='Competitive parity'; Probability=D '0.38'; FY2027Revenue=D '16701.0'
        AmericasGrowth=A @('0.12','0.10','0.08','0.07','0.060','0.055','0.048','0.042','0.038')
        ApacGrowth=A @('0.11','0.09','0.08','0.07','0.060','0.050','0.045','0.040','0.037')
        EmeaGrowth=A @('0.10','0.08','0.07','0.06','0.050','0.045','0.040','0.037','0.035')
        EbitMargin=A @('0.220','0.225','0.225','0.222','0.220','0.215','0.210','0.205','0.200','0.195')
        DaMargin=Linear-Path (D '0.032') (D '0.026') 10
        CapexMargin=Linear-Path (D '0.038') (D '0.030') 10
        WcMargin=A @('0.020','0.018','0.015','0.012','0.010','0.009','0.008','0.007','0.007','0.007')
        OtherStart=D '0.015'; TerminalGrowth=D '0.030'; TerminalRonc=$equityHurdle
        Mechanism='Open standards preserve multi-vendor competition; Vertiv grows with the market but does not compound excess returns.'
    },
    [pscustomobject]@{
        ID='O3'; Name='Power bottleneck'; Probability=D '0.11'; FY2027Revenue=D '13478.0'
        AmericasGrowth=A @('0.04','0.19','0.16','0.13','0.100','0.075','0.058','0.047','0.039')
        ApacGrowth=A @('0.03','0.17','0.15','0.12','0.090','0.070','0.053','0.044','0.038')
        EmeaGrowth=A @('0.02','0.15','0.13','0.10','0.080','0.060','0.048','0.040','0.035')
        EbitMargin=A @('0.150','0.140','0.180','0.200','0.210','0.210','0.205','0.200','0.195','0.190')
        DaMargin=A @('0.035','0.036','0.035','0.033','0.032','0.031','0.030','0.030','0.030','0.030')
        CapexMargin=A @('0.045','0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030','0.030')
        WcMargin=A @('0.070','0.040','-0.010','0.015','0.010','0.008','0.007','0.006','0.005','0.005')
        OtherStart=D '0.010'; TerminalGrowth=D '0.030'; TerminalRonc=D '0.085'
        Mechanism='Utility, permitting and construction delays defer shipments, build working capital, then release into a catch-up cycle.'
    },
    [pscustomobject]@{
        ID='O4'; Name='Buyer control'; Probability=D '0.08'; FY2027Revenue=D '15822.0'
        AmericasGrowth=A @('0.055','0.025','0.005','0.015','0.025','0.030','0.032','0.033','0.033')
        ApacGrowth=A @('0.065','0.035','0.015','0.025','0.030','0.035','0.035','0.035','0.035')
        EmeaGrowth=A @('0.060','0.030','0.010','0.020','0.030','0.035','0.035','0.035','0.035')
        EbitMargin=A @('0.190','0.180','0.170','0.165','0.160','0.160','0.160','0.160','0.160','0.160')
        DaMargin=Linear-Path (D '0.032') (D '0.030') 10
        CapexMargin=Linear-Path (D '0.035') (D '0.025') 10
        WcMargin=A @('0.020','0.018','0.015','0.012','0.010','0.008','0.007','0.006','0.005','0.005')
        OtherStart=D '0.005'; TerminalGrowth=D '0.025'; TerminalRonc=D '0.080'
        Mechanism='Large buyers multi-source and internalize design, slowing Americas growth and removing pricing leverage.'
    },
    [pscustomobject]@{
        ID='O5'; Name='Demand reset'; Probability=D '0.06'; FY2027Revenue=D '15382.5'
        AmericasGrowth=A @('-0.11','-0.04','0.05','0.065','0.055','0.047','0.040','0.034','0.030')
        ApacGrowth=A @('-0.09','-0.02','0.06','0.060','0.050','0.043','0.038','0.033','0.030')
        EmeaGrowth=A @('-0.08','-0.01','0.05','0.055','0.047','0.040','0.035','0.030','0.028')
        EbitMargin=A @('0.180','0.120','0.100','0.130','0.150','0.160','0.165','0.165','0.165','0.165')
        DaMargin=A @('0.034','0.038','0.039','0.037','0.035','0.034','0.033','0.032','0.032','0.032')
        CapexMargin=A @('0.030','0.025','0.020','0.022','0.024','0.025','0.025','0.025','0.025','0.025')
        WcMargin=A @('0.040','0.080','-0.030','0.010','0.008','0.007','0.006','0.005','0.005','0.005')
        OtherStart=D '0.000'; TerminalGrowth=D '0.020'; TerminalRonc=D '0.075'
        Mechanism='AI infrastructure spending resets broadly, producing a demand trough and later mature-market recovery.'
    },
    [pscustomobject]@{
        ID='O6'; Name='Execution fracture'; Probability=D '0.06'; FY2027Revenue=D '12452.5'
        AmericasGrowth=A @('-0.11','0.09','0.09','0.075','0.065','0.055','0.048','0.042','0.036')
        ApacGrowth=A @('-0.09','0.08','0.08','0.070','0.060','0.050','0.045','0.040','0.035')
        EmeaGrowth=A @('-0.08','0.07','0.07','0.060','0.055','0.048','0.042','0.038','0.034')
        EbitMargin=A @('0.120','0.050','0.090','0.120','0.140','0.150','0.155','0.160','0.160','0.160')
        DaMargin=A @('0.040','0.043','0.042','0.040','0.038','0.036','0.034','0.033','0.032','0.032')
        CapexMargin=A @('0.045','0.050','0.045','0.040','0.036','0.033','0.031','0.030','0.030','0.030')
        WcMargin=A @('0.060','0.080','0.020','0.015','0.012','0.010','0.008','0.007','0.006','0.005')
        OtherStart=D '0.015'; TerminalGrowth=D '0.020'; TerminalRonc=D '0.075'
        Mechanism='Factory, project, product or integration failures cause company-specific losses before a solvent repair.'
    }
)

$probabilitySum = [decimal]0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities do not sum to one: $probabilitySum" }

foreach ($o in $outcomes) {
    $terminalNopatMargin = $o.EbitMargin[9] * ([decimal]1 - $terminalTaxRate)
    $terminalReinvestmentMargin = ($o.TerminalGrowth / $o.TerminalRonc) * $terminalNopatMargin
    $terminalOtherMargin = $terminalReinvestmentMargin - ($o.CapexMargin[9] - $o.DaMargin[9] + $o.WcMargin[9])
    $o | Add-Member NoteProperty TerminalOtherMargin $terminalOtherMargin
    $o | Add-Member NoteProperty OtherMargin (Linear-Path $o.OtherStart $terminalOtherMargin 10)
    $period1Revenue = ($q4GuidanceMidpoint * $postValuationQ4Fraction) + ($o.FY2027Revenue * $fy2027Fraction)
    $o | Add-Member NoteProperty Period1Revenue $period1Revenue
}

function Build-Schedule {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [bool]$UseNetBorrowing,
        [bool]$HoldYear5Ratios
    )

    $rows = @()
    $americas = $Outcome.Period1Revenue * ($q3RunAmericas / $q3RunTotal)
    $apac = $Outcome.Period1Revenue * ($q3RunApac / $q3RunTotal)
    $emea = $Outcome.Period1Revenue * ($q3RunEmea / $q3RunTotal)
    $priorRevenue = $q3RunTotal
    $investedCapital = $openingInvestedCapital
    $debt = $openingDebt
    $discountFactor = [decimal]1
    $pvCash = [decimal]0

    for ($t = 1; $t -le 10; $t++) {
        if ($t -gt 1) {
            $growthIndex = $t - 2
            $americas = $americas * ([decimal]1 + $Outcome.AmericasGrowth[$growthIndex])
            $apac = $apac * ([decimal]1 + $Outcome.ApacGrowth[$growthIndex])
            $emea = $emea * ([decimal]1 + $Outcome.EmeaGrowth[$growthIndex])
        }
        $revenue = $americas + $apac + $emea
        $ratioIndex = $t - 1
        if ($HoldYear5Ratios -and $t -gt 5) { $ratioIndex = 4 }
        $ebitMargin = $Outcome.EbitMargin[$ratioIndex]
        $daMargin = $Outcome.DaMargin[$ratioIndex]
        $capexMargin = $Outcome.CapexMargin[$ratioIndex]
        $wcMargin = $Outcome.WcMargin[$ratioIndex]
        $otherMargin = $Outcome.OtherMargin[$ratioIndex]
        $debtRate = if ($t -le 2) { D '0.0513' } else { D '0.0552' }

        $ebit = $revenue * $ebitMargin
        $interest = $debt * $debtRate
        $pretax = $ebit - $interest
        $tax = $pretax * $terminalTaxRate
        $netIncome = $pretax - $tax
        $da = $revenue * $daMargin
        $capex = $revenue * $capexMargin
        $wcInvestment = $revenue * $wcMargin
        $otherReinvestment = $revenue * $otherMargin
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($UseNetBorrowing) { $lenderShare * $netInvestment } else { [decimal]0 }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $investedCapital += $netInvestment
        $debt += $netBorrowing
        $discountFactor = $discountFactor * ([decimal]1 + $DiscountRate)
        $pv = $ownerCash / $discountFactor
        $pvCash += $pv
        $growth = ($revenue / $priorRevenue) - [decimal]1
        $priorRevenue = $revenue

        $rows += [pscustomobject]@{
            Period=$t; EndDate=(Get-Date -Date ("{0}-11-15" -f (2026 + $t))).ToString('yyyy-MM-dd')
            Americas=$americas; APAC=$apac; EMEA=$emea; Revenue=$revenue; Growth=$growth
            EbitMargin=$ebitMargin; EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            InvestedCapital=$investedCapital; Debt=$debt; DiscountFactor=$discountFactor; PV=$pv
        }
    }

    $terminalRatioIndex = if ($HoldYear5Ratios) { 4 } else { 9 }
    $last = $rows[-1]
    $revenue11 = $last.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
    $ebitMargin11 = $Outcome.EbitMargin[$terminalRatioIndex]
    $daMargin11 = $Outcome.DaMargin[$terminalRatioIndex]
    $capexMargin11 = $Outcome.CapexMargin[$terminalRatioIndex]
    $wcMargin11 = $Outcome.WcMargin[$terminalRatioIndex]
    $otherMargin11 = $Outcome.OtherMargin[$terminalRatioIndex]
    $ebit11 = $revenue11 * $ebitMargin11
    $interest11 = $last.Debt * (D '0.0552')
    $pretax11 = $ebit11 - $interest11
    $tax11 = $pretax11 * $terminalTaxRate
    $netIncome11 = $pretax11 - $tax11
    $da11 = $revenue11 * $daMargin11
    $capex11 = $revenue11 * $capexMargin11
    $wc11 = $revenue11 * $wcMargin11
    $other11 = $revenue11 * $otherMargin11
    $netInvestment11 = $capex11 - $da11 + $wc11 + $other11
    $netBorrowing11 = if ($UseNetBorrowing) { $lenderShare * $netInvestment11 } else { [decimal]0 }
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrowing11
    $terminalValue = $ownerCash11 / ($DiscountRate - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquityValue = $pvCash + $pvTerminal + $excessAssets
    $unflooredPerShare = $unflooredEquityValue / $shares
    $perShare = if ($unflooredPerShare -lt [decimal]0) { [decimal]0 } else { $unflooredPerShare }
    $terminalNopat = $ebit11 * ([decimal]1 - $terminalTaxRate)
    $terminalReinvestmentRate = $netInvestment11 / $terminalNopat
    $flowRonc = $Outcome.TerminalGrowth / $terminalReinvestmentRate
    $nextEndInvestedCapital = $last.InvestedCapital + $netInvestment11
    $nopat10 = $last.EBIT * ([decimal]1 - $terminalTaxRate)
    $balanceSheetRonc = ($terminalNopat - $nopat10) / ($nextEndInvestedCapital - $last.InvestedCapital)

    return [pscustomobject]@{
        Rows=$rows; PVCash=$pvCash; PVTerminal=$pvTerminal; TerminalValue=$terminalValue
        UnflooredEquityValue=$unflooredEquityValue; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        Revenue11=$revenue11; EbitMargin11=$ebitMargin11; EBIT11=$ebit11; Interest11=$interest11; Tax11=$tax11
        NetIncome11=$netIncome11; DA11=$da11; Capex11=$capex11; WC11=$wc11; Other11=$other11
        NetInvestment11=$netInvestment11; NetBorrowing11=$netBorrowing11; OwnerCash11=$ownerCash11
        TerminalReinvestmentRate=$terminalReinvestmentRate; FlowRonc=$flowRonc; BalanceSheetRonc=$balanceSheetRonc
    }
}

function F1([decimal]$n) { return ('{0:N1}' -f $n) }
function P1([decimal]$n) { return ('{0:P1}' -f $n) }
function P2([decimal]$n) { return ('{0:P2}' -f $n) }
function Money([decimal]$n) { return ('$' + ('{0:N2}' -f $n)) }

Write-Output ("Decimal test: {0:N2}" -f $test)
Write-Output ("r: {0:P2} = {1:P2} + {2:P2}" -f $equityHurdle,$treasury10y,$impliedErp)
Write-Output ("Opening invested capital: {0:N1}; L: {1:P4}; probability sum: {2:N9}" -f $openingInvestedCapital,$lenderShare,$probabilitySum)
Write-Output ("Q3 annualized comparators: revenue={0:N1}; GAAP/adjusted margin={1:P2}/{2:P2}; capex={3:N1}; D&A={4:N1}; tax={5:P2}" -f $q3RunTotal,$q3GaapOperatingMargin,$q3AdjustedOperatingMargin,$q3AnnualizedCapex,$q3AnnualizedDA,$q3EffectiveTaxRate)
Write-Output ("Guidance comparators: Q4 annualized revenue={0:N1}; Q4 GAAP/adjusted margin={1:P2}/{2:P2}; Q4 tax={3:P2}; FY26 GAAP/adjusted margin={4:P2}/{5:P2}; FY26 tax={6:P2}; capex at 4%={7:N1}" -f ($q4GuidanceMidpoint*[decimal]4),$q4GaapOperatingMargin,$q4AdjustedOperatingMargin,$q4EffectiveTaxRate,$fy2026GaapOperatingMargin,$fy2026AdjustedOperatingMargin,$fy2026EffectiveTaxRate,((D '14650')*(D '0.04')))
Write-Output ("FY2025 year-end ROIC check: invested capital={0:N1}; NOPAT/year-end IC={1:P2}" -f $fy2025InvestedCapital,$fy2025ReturnOnInvestedCapital)
Write-Output ''

$results = @{}
$weightedValue = [decimal]0
foreach ($o in $outcomes) {
    $base = Build-Schedule $o $equityHurdle $true $false
    $noBorrow = Build-Schedule $o $equityHurdle $false $false
    $lowRate = Build-Schedule $o ($equityHurdle - (D '0.01')) $true $false
    $highRate = Build-Schedule $o ($equityHurdle + (D '0.01')) $true $false
    $preFade = Build-Schedule $o $equityHurdle $true $true
    $results[$o.ID] = [pscustomobject]@{ Base=$base; NoBorrow=$noBorrow; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
    $weightedValue += $o.Probability * $base.PerShare

    Write-Output ("## {0} {1}" -f $o.ID,$o.Name)
    Write-Output ("Value/share {0}; no-net-borrowing {1}; r-100bp {2}; r+100bp {3}; year-5-ratios-held {4}" -f (Money $base.PerShare),(Money $noBorrow.PerShare),(Money $lowRate.PerShare),(Money $highRate.PerShare),(Money $preFade.PerShare))
    Write-Output '| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $base.Rows) {
        Write-Output ("| {0} / {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |" -f $row.Period,$row.EndDate,(F1 $row.Americas),(F1 $row.APAC),(F1 $row.EMEA),(F1 $row.Revenue),(P1 $row.Growth),(P1 $row.EbitMargin),(F1 $row.EBIT))
    }
    Write-Output '| P | Interest | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | End IC | End debt | PV |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $base.Rows) {
        Write-Output ("| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |" -f $row.Period,(F1 $row.Interest),(F1 $row.Tax),(F1 $row.NetIncome),(F1 $row.DA),(F1 $row.Capex),(F1 $row.WCInvestment),(F1 $row.OtherReinvestment),(F1 $row.NetBorrowing),(F1 $row.OwnerCash),(F1 $row.InvestedCapital),(F1 $row.Debt),(F1 $row.PV))
    }
    Write-Output ("Terminal y11: revenue {0}; EBIT margin {1}; D&A {2}; capex {3}; WC {4}; other reinvestment {5}; total net investment {6}; net borrowing {7}; owner cash {8}; reinvestment rate {9}; flow RONC {10}; balance-sheet incremental RONC {11}; PV terminal {12}; unfloored/share {13}." -f (F1 $base.Revenue11),(P1 $base.EbitMargin11),(F1 $base.DA11),(F1 $base.Capex11),(F1 $base.WC11),(F1 $base.Other11),(F1 $base.NetInvestment11),(F1 $base.NetBorrowing11),(F1 $base.OwnerCash11),(P1 $base.TerminalReinvestmentRate),(P1 $base.FlowRonc),(P1 $base.BalanceSheetRonc),(F1 $base.PVTerminal),(Money $base.UnflooredPerShare))
    Write-Output ''
}

Write-Output ("Probability-weighted scenario value/share: {0}" -f (Money $weightedValue))
Write-Output ("Full UIG earnout paid at P1 PV/share bound: {0} with L funding; {1} with no net borrowing" -f `
    (Money ((($uigMaximumEarnout * ([decimal]1 - $lenderShare)) / ([decimal]1 + $equityHurdle)) / $shares)), `
    (Money (($uigMaximumEarnout / ([decimal]1 + $equityHurdle)) / $shares)))
foreach ($o in $outcomes) {
    $maxLeverage = [decimal]0
    $maxLeveragePeriod = 0
    foreach ($row in $results[$o.ID].Base.Rows) {
        $leverage = $row.Debt / ($row.EBIT + $row.DA)
        if ($leverage -gt $maxLeverage) { $maxLeverage = $leverage; $maxLeveragePeriod = $row.Period }
    }
    Write-Output ("{0} maximum gross debt/(EBIT+D&A): {1:N2}x in P{2}" -f $o.ID,$maxLeverage,$maxLeveragePeriod)
}
Write-Output ''
Write-Output 'Period-1 comparison data:'
foreach ($o in $outcomes) {
    $row = $results[$o.ID].Base.Rows[0]
    Write-Output ("{0}: revenue={1}; EBIT margin={2}; capex={3} ({4}); D&A={5} ({6}); tax rate={7}" -f $o.ID,(F1 $row.Revenue),(P1 $row.EbitMargin),(F1 $row.Capex),(P1 ($row.Capex/$row.Revenue)),(F1 $row.DA),(P1 ($row.DA/$row.Revenue)),(P1 ($row.Tax/($row.EBIT-$row.Interest))))
}
