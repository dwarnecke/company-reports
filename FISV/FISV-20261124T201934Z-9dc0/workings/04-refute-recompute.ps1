# Independent refutation of the Fiserv outcome valuation
# Valuation date: 2026-11-24
# Monetary amounts are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

# A small known decimal calculation is checked before the valuation. Discount
# factors below are built by repeated division; [math]::Pow is not used.
[decimal]$known = ([decimal]100 / [decimal]1.10) / [decimal]1.10
[decimal]$expected = D '82.64462809917355371900826446'
[decimal]$difference = $known - $expected
if ($difference -lt 0) { $difference = -$difference }
if ($difference -gt (D '0.00000000000000000000000001')) {
    throw "Decimal check failed: $known"
}

# Common inputs, re-entered from the Model report rather than imported from its
# script. This makes the recomputation independent while holding its drivers
# fixed unless a confirmed finding requires a change.
[decimal]$treasury = D '.0491'
[decimal]$erp = D '.0441'
[decimal]$r = $treasury + $erp
[decimal]$taxRate = D '.19'
[decimal]$debtRate = D '.05'
[decimal]$shares = D '533.6'
[decimal]$fy2026Merchant = D '10092'
[decimal]$fy2026Financial = D '9417'
[decimal]$days2026 = D '37'
[decimal]$days2027 = D '328'
[decimal]$days = D '365'
[decimal]$openingDepreciableAssets = D '13887'
[decimal]$openingAdjustedRevenue = D '19390'
[decimal]$reportedFinancingDebt = D '26422' # $27,063 reported less $641 settlement lines
[decimal]$equity = D '21084'
[decimal]$affiliateInvestments = D '1122'
[decimal]$otherEquityInvestments = D '109'
[decimal]$nonOperatingInvestments = $affiliateInvestments + $otherEquityInvestments
[decimal]$accruedInterest = D '184'

# Historical ROIC is restated on the same corrected classification. At the two
# year ends, settlement-funded foreign lines are operating, investments are
# non-operating, and accrued interest is financing.
[decimal]$nopat2025 = (D '5818') * ((D '1') - $taxRate)
[decimal]$correctedIc2024 = ((D '1110')+(D '23730')-(D '784')+(D '335')+(D '27686')-(D '1506')-(D '250'))
[decimal]$correctedIc2025 = ((D '28997')-(D '762')+(D '417')+(D '25809')-(D '1046')-(D '126'))
[decimal]$correctedRoic2025 = $nopat2025 / (($correctedIc2024+$correctedIc2025)/(D '2'))

# Re-derived trailing baseline: FY2025 plus nine months 2026 less nine months
# 2025. Positive working-capital and advance figures are cash investment.
$ttm = [pscustomobject]@{
    Revenue = (D '21193')+(D '15515')-(D '15909')
    OperatingIncome = (D '5818')-(D '3561')-(D '4527')
    NetIncome = (D '3490')-(D '4736')-(D '2677')
    NetIncomeCommon = (D '3480')-(D '4743')-(D '2669')
    Da = (D '3207')+(D '2554')-(D '2392')
    Cfo = (D '6062')+(D '3094')-(D '4118')
    Capex = (D '1763')+(D '1438')-(D '1321')
    WorkingCapitalAndOther = (D '22')+(D '968')-(D '720')
    Sbc = (D '357')+(D '345')-(D '302')
    Acquisitions = (D '820')+(D '0')-(D '369')
    Advances = (D '636')-(D '227')-(D '614')
}

# Three states permit a sequential error attribution. In R1, the investments
# become excess assets and are removed from operating invested capital. In R2,
# accrued interest is moved from operating working capital to financing debt.
$modes = @{
    Original = [pscustomobject]@{
        Name = 'Original model classification'
        Debt = $reportedFinancingDebt
        InvestedCapital = $reportedFinancingDebt + $equity
        ExcessAssets = D '0'
        OpeningWorkingCapital = D '1670'
        WcRatioShift = D '0'
    }
    R1 = [pscustomobject]@{
        Name = 'R1 investments corrected'
        Debt = $reportedFinancingDebt
        InvestedCapital = $reportedFinancingDebt + $equity - $nonOperatingInvestments
        ExcessAssets = $nonOperatingInvestments
        OpeningWorkingCapital = D '1670'
        WcRatioShift = D '0'
    }
    Corrected = [pscustomobject]@{
        Name = 'R1 and R2 corrected'
        Debt = $reportedFinancingDebt + $accruedInterest
        InvestedCapital = $reportedFinancingDebt + $accruedInterest + $equity - $nonOperatingInvestments
        ExcessAssets = $nonOperatingInvestments
        OpeningWorkingCapital = D '1854'
        WcRatioShift = $accruedInterest / $openingAdjustedRevenue
    }
}

foreach ($mode in $modes.Values) {
    Add-Member -InputObject $mode -NotePropertyName DebtShare -NotePropertyValue ($mode.Debt / $mode.InvestedCapital)
    Add-Member -InputObject $mode -NotePropertyName OpeningOtherOperatingAssets -NotePropertyValue ($mode.InvestedCapital - $openingDepreciableAssets - $mode.OpeningWorkingCapital)
}

function New-Case {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$Fy2027Merchant,
        [decimal]$Fy2027Financial,
        [decimal[]]$MerchantGrowth,
        [decimal[]]$FinancialGrowth,
        [decimal[]]$MerchantMargin,
        [decimal[]]$FinancialMargin,
        [decimal[]]$CorporateCost,
        [decimal[]]$Da,
        [decimal[]]$Capex,
        [decimal[]]$WorkingCapital,
        [decimal[]]$OtherInvestment,
        [decimal]$TerminalGrowth,
        [decimal]$TerminalReturn,
        [bool]$TerminalMoat
    )
    foreach ($series in @($MerchantMargin,$FinancialMargin,$CorporateCost,$Da,$Capex,$WorkingCapital,$OtherInvestment)) {
        if ($series.Count -ne 10) { throw "$Id needs ten ratios." }
    }
    if ($MerchantGrowth.Count -ne 9 -or $FinancialGrowth.Count -ne 9) {
        throw "$Id needs nine growth rates."
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Fy2027Merchant=$Fy2027Merchant; Fy2027Financial=$Fy2027Financial
        MerchantGrowth=$MerchantGrowth; FinancialGrowth=$FinancialGrowth
        MerchantMargin=$MerchantMargin; FinancialMargin=$FinancialMargin
        CorporateCost=$CorporateCost; Da=$Da; Capex=$Capex
        WorkingCapital=$WorkingCapital; OtherInvestment=$OtherInvestment
        TerminalGrowth=$TerminalGrowth; TerminalReturn=$TerminalReturn
        TerminalMoat=$TerminalMoat
    }
}

$o1 = New-Case -Id 'O1' -Name 'Service Recovery' -Probability (D '.35') `
    -Fy2027Merchant (D '10596.60') -Fy2027Financial (D '9699.51') `
    -MerchantGrowth @((D '.050'),(D '.048'),(D '.045'),(D '.042'),(D '.038'),(D '.035'),(D '.032'),(D '.029'),(D '.027')) `
    -FinancialGrowth @((D '.035'),(D '.035'),(D '.034'),(D '.032'),(D '.030'),(D '.028'),(D '.027'),(D '.026'),(D '.025')) `
    -MerchantMargin @((D '.290'),(D '.305'),(D '.315'),(D '.322'),(D '.328'),(D '.332'),(D '.335'),(D '.337'),(D '.339'),(D '.340')) `
    -FinancialMargin @((D '.385'),(D '.395'),(D '.403'),(D '.410'),(D '.415'),(D '.420'),(D '.423'),(D '.426'),(D '.428'),(D '.430')) `
    -CorporateCost @((D '.115'),(D '.105'),(D '.098'),(D '.093'),(D '.089'),(D '.085'),(D '.082'),(D '.079'),(D '.077'),(D '.075')) `
    -Da @((D '.170'),(D '.160'),(D '.150'),(D '.140'),(D '.130'),(D '.120'),(D '.110'),(D '.105'),(D '.102'),(D '.100')) `
    -Capex @((D '.100'),(D '.100'),(D '.095'),(D '.090'),(D '.088'),(D '.086'),(D '.084'),(D '.082'),(D '.081'),(D '.080')) `
    -WorkingCapital @((D '.088'),(D '.089'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090')) `
    -OtherInvestment @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) `
    -TerminalGrowth (D '.025') -TerminalReturn (D '.1507') -TerminalMoat $true

$o2 = New-Case -Id 'O2' -Name 'Durable Plateau' -Probability (D '.40') `
    -Fy2027Merchant (D '10243.38') -Fy2027Financial (D '9511.17') `
    -MerchantGrowth @((D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
    -FinancialGrowth @((D '.015'),(D '.015'),(D '.016'),(D '.017'),(D '.018'),(D '.019'),(D '.020'),(D '.020'),(D '.020')) `
    -MerchantMargin @((D '.285'),(D '.290'),(D '.293'),(D '.295'),(D '.297'),(D '.298'),(D '.299'),(D '.300'),(D '.300'),(D '.300')) `
    -FinancialMargin @((D '.380'),(D '.385'),(D '.390'),(D '.392'),(D '.394'),(D '.396'),(D '.397'),(D '.398'),(D '.399'),(D '.400')) `
    -CorporateCost @((D '.120'),(D '.113'),(D '.108'),(D '.104'),(D '.101'),(D '.098'),(D '.095'),(D '.093'),(D '.091'),(D '.090')) `
    -Da @((D '.170'),(D '.160'),(D '.150'),(D '.145'),(D '.140'),(D '.135'),(D '.130'),(D '.125'),(D '.120'),(D '.115')) `
    -Capex @((D '.095'),(D '.093'),(D '.092'),(D '.091'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090')) `
    -WorkingCapital @((D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086')) `
    -OtherInvestment @((D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025')) `
    -TerminalGrowth (D '.020') -TerminalReturn (D '.1008') -TerminalMoat $true

$o3 = New-Case -Id 'O3' -Name 'Franchise Erosion' -Probability (D '.20') `
    -Fy2027Merchant (D '9688.32') -Fy2027Financial (D '9134.49') `
    -MerchantGrowth @((D '-.030'),(D '-.020'),(D '-.010'),(D '.000'),(D '.005'),(D '.010'),(D '.010'),(D '.010'),(D '.0125')) `
    -FinancialGrowth @((D '-.025'),(D '-.020'),(D '-.010'),(D '.000'),(D '.005'),(D '.010'),(D '.010'),(D '.010'),(D '.0125')) `
    -MerchantMargin @((D '.270'),(D '.260'),(D '.250'),(D '.240'),(D '.230'),(D '.225'),(D '.220'),(D '.220'),(D '.220'),(D '.220')) `
    -FinancialMargin @((D '.370'),(D '.360'),(D '.350'),(D '.340'),(D '.330'),(D '.320'),(D '.310'),(D '.305'),(D '.300'),(D '.300')) `
    -CorporateCost @((D '.130'),(D '.130'),(D '.128'),(D '.125'),(D '.120'),(D '.115'),(D '.110'),(D '.105'),(D '.102'),(D '.100')) `
    -Da @((D '.170'),(D '.160'),(D '.150'),(D '.140'),(D '.130'),(D '.120'),(D '.110'),(D '.100'),(D '.090'),(D '.080')) `
    -Capex @((D '.085'),(D '.080'),(D '.075'),(D '.070'),(D '.065'),(D '.060'),(D '.055'),(D '.050'),(D '.050'),(D '.050')) `
    -WorkingCapital @((D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085')) `
    -OtherInvestment @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    -TerminalGrowth (D '.010') -TerminalReturn $r -TerminalMoat $false

$outcomes = @($o1,$o2,$o3)
[decimal]$o4Probability = D '.05'
[decimal]$probabilityCheck = $o1.Probability + $o2.Probability + $o3.Probability + $o4Probability
if ($probabilityCheck -ne (D '1')) { throw "Probabilities sum to $probabilityCheck" }

function Invoke-Case {
    param(
        [pscustomobject]$Case,
        [pscustomobject]$Mode,
        [decimal]$Rate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFade = $false
    )
    [decimal]$merchant = (($fy2026Merchant * $days2026) + ($Case.Fy2027Merchant * $days2027)) / $days
    [decimal]$financial = (($fy2026Financial * $days2026) + ($Case.Fy2027Financial * $days2027)) / $days
    [decimal]$debt = $Mode.Debt
    [decimal]$depAssets = $openingDepreciableAssets
    [decimal]$workingCapital = $Mode.OpeningWorkingCapital
    [decimal]$otherOperatingAssets = $Mode.OpeningOtherOperatingAssets
    [decimal]$discountFactor = D '1'
    [decimal]$pvYears = D '0'
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        if ($period -gt 1) {
            $merchant *= (D '1') + $Case.MerchantGrowth[$i-1]
            $financial *= (D '1') + $Case.FinancialGrowth[$i-1]
        }
        [int]$j = $i
        if ($HoldPreFade -and $i -gt 2) { $j = 2 }

        [decimal]$revenue = $merchant + $financial
        [decimal]$merchantIncome = $merchant * $Case.MerchantMargin[$j]
        [decimal]$financialIncome = $financial * $Case.FinancialMargin[$j]
        [decimal]$corporateCost = $revenue * $Case.CorporateCost[$j]
        [decimal]$ebit = $merchantIncome + $financialIncome - $corporateCost
        [decimal]$interest = $debt * $debtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        [decimal]$nci = $revenue * (D '.0005')
        [decimal]$netIncome = $pretax - $tax - $nci
        [decimal]$da = $revenue * $Case.Da[$j]
        [decimal]$capex = $revenue * $Case.Capex[$j]
        # The model said its forecast WC ratios were anchored to opening WC.
        # R2 therefore shifts every forecast ratio by the same amount as the
        # corrected opening ratio, avoiding an artificial P1 cash release.
        [decimal]$newWorkingCapital = $revenue * ($Case.WorkingCapital[$j] + $Mode.WcRatioShift)
        [decimal]$wcInvestment = $newWorkingCapital - $workingCapital
        [decimal]$otherInvestment = $revenue * $Case.OtherInvestment[$j]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowing = if ($AllowBorrowing) { $Mode.DebtShare * $netInvestment } else { D '0' }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $borrowing

        $debt += $borrowing
        $depAssets += $capex - $da
        $workingCapital = $newWorkingCapital
        $otherOperatingAssets += $otherInvestment
        [decimal]$investedCapital = $depAssets + $workingCapital + $otherOperatingAssets
        [decimal]$ownerCapital = $investedCapital - $debt
        [decimal]$balanceCheck = $investedCapital - $debt - $ownerCapital

        $discountFactor /= (D '1') + $Rate
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvYears += $pv
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; Ebit=$ebit; Interest=$interest
            NetIncome=$netIncome; Da=$da; Capex=$capex; WcInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PresentValue=$pv
            InvestedCapital=$investedCapital; Debt=$debt; OwnerCapital=$ownerCapital
            BalanceCheck=$balanceCheck
        }
    }

    $last = $rows[-1]
    [decimal]$g = $Case.TerminalGrowth
    [decimal]$terminalR = if ($Case.TerminalMoat) { $Case.TerminalReturn } else { $Rate }
    [decimal]$p11Revenue = $last.Revenue * ((D '1') + $g)
    [decimal]$p10Margin = $last.Ebit / $last.Revenue
    [decimal]$p11Ebit = $p11Revenue * $p10Margin
    [decimal]$p11Nopat = $p11Ebit * ((D '1') - $taxRate)
    [decimal]$p11Interest = $last.Debt * $debtRate
    [decimal]$p11Pretax = $p11Ebit - $p11Interest
    [decimal]$p11Tax = if ($p11Pretax -gt 0) { $p11Pretax * $taxRate } else { D '0' }
    [decimal]$p11NetIncome = $p11Pretax - $p11Tax - ($p11Revenue * (D '.0005'))
    [decimal]$p11NetInvestment = ($g / $terminalR) * $p11Nopat
    [decimal]$p11Borrowing = if ($AllowBorrowing) { $Mode.DebtShare * $p11NetInvestment } else { D '0' }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $g)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquity = $pvYears + $pvTerminal + $Mode.ExcessAssets
    [decimal]$equityValue = if ($unflooredEquity -gt 0) { $unflooredEquity } else { D '0' }

    return [pscustomobject]@{
        Rows=$rows; PvYears=$pvYears; P11Revenue=$p11Revenue; P11Ebit=$p11Ebit
        P11Nopat=$p11Nopat; P11NetIncome=$p11NetIncome
        P11NetInvestment=$p11NetInvestment; P11Borrowing=$p11Borrowing
        P11OwnerCashFlow=$p11OwnerCashFlow; TerminalR=$terminalR
        ReinvestmentShare=($p11NetInvestment/$p11Nopat)
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; PerShare=($equityValue/$shares)
        UnflooredPerShare=($unflooredEquity/$shares)
    }
}

$values = @{}
foreach ($modeName in @('Original','R1','Corrected')) {
    $mode = $modes[$modeName]
    $values[$modeName] = @{}
    foreach ($outcome in $outcomes) {
        $values[$modeName][$outcome.Id] = Invoke-Case -Case $outcome -Mode $mode -Rate $r
    }
}

$sensitivities = @{}
foreach ($outcome in $outcomes) {
    $sensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100 = Invoke-Case -Case $outcome -Mode $modes.Corrected -Rate ($r-(D '.01'))
        Plus100 = Invoke-Case -Case $outcome -Mode $modes.Corrected -Rate ($r+(D '.01'))
        NoBorrowing = Invoke-Case -Case $outcome -Mode $modes.Corrected -Rate $r -AllowBorrowing $false
        PreFade = Invoke-Case -Case $outcome -Mode $modes.Corrected -Rate $r -HoldPreFade $true
    }
}

function Get-Weighted([string]$ModeName) {
    [decimal]$weighted = D '0'
    foreach ($outcome in $outcomes) {
        $weighted += $outcome.Probability * $values[$ModeName][$outcome.Id].PerShare
    }
    return $weighted # O4 is floored at zero.
}

"Known decimal check: {0:N12}" -f $known
"Probability check: {0:N2}" -f $probabilityCheck
"Discount rate: {0:P4}" -f $r
"Corrected FY2025 ROIC: {0:P6} (NOPAT {1:N2}; IC 2024 {2:N1}; IC 2025 {3:N1})" -f $correctedRoic2025,$nopat2025,$correctedIc2024,$correctedIc2025
"TTM check: revenue {0:N1}; EBIT {1:N1}; net income {2:N1}; NI common {3:N1}; D&A {4:N1}; CFO {5:N1}; capex {6:N1}; WC/other invest {7:N1}; SBC {8:N1}; acquisitions {9:N1}; advances {10:N1}" -f $ttm.Revenue,$ttm.OperatingIncome,$ttm.NetIncome,$ttm.NetIncomeCommon,$ttm.Da,$ttm.Cfo,$ttm.Capex,$ttm.WorkingCapitalAndOther,$ttm.Sbc,$ttm.Acquisitions,$ttm.Advances
foreach ($modeName in @('Original','R1','Corrected')) {
    $mode = $modes[$modeName]
    "{0}: debt {1:N1}; IC {2:N1}; L {3:P6}; excess assets {4:N1}; opening WC {5:N1}; WC ratio shift {6:P6}; other op assets {7:N1}" -f $modeName,$mode.Debt,$mode.InvestedCapital,$mode.DebtShare,$mode.ExcessAssets,$mode.OpeningWorkingCapital,$mode.WcRatioShift,$mode.OpeningOtherOperatingAssets
}

""
"Sequential values"
"ID | Original | R1 | Corrected | R1 change | R2 change"
foreach ($outcome in $outcomes) {
    $original = $values.Original[$outcome.Id].PerShare
    $r1 = $values.R1[$outcome.Id].PerShare
    $corrected = $values.Corrected[$outcome.Id].PerShare
    "{0} | {1:N4} | {2:N4} | {3:N4} | {4:N4} | {5:N4}" -f $outcome.Id,$original,$r1,$corrected,($r1-$original),($corrected-$r1)
}
"Weighted | {0:N4} | {1:N4} | {2:N4} | {3:N4} | {4:N4}" -f (Get-Weighted 'Original'),(Get-Weighted 'R1'),(Get-Weighted 'Corrected'),((Get-Weighted 'R1')-(Get-Weighted 'Original')),((Get-Weighted 'Corrected')-(Get-Weighted 'R1'))

foreach ($outcome in $outcomes) {
    $v = $values.Corrected[$outcome.Id]
    ""
    "{0} {1}: corrected schedule" -f $outcome.Id,$outcome.Name
    "P | Revenue | EBIT | Interest | NI common | D&A | Capex | WC invest | Other invest | Net invest | Borrow | Owner CF | DF | PV | IC | Debt | Owner capital | Check"
    foreach ($row in $v.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N6} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N6}" -f $row.Period,$row.Revenue,$row.Ebit,$row.Interest,$row.NetIncome,$row.Da,$row.Capex,$row.WcInvestment,$row.OtherInvestment,$row.NetInvestment,$row.Borrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue,$row.InvestedCapital,$row.Debt,$row.OwnerCapital,$row.BalanceCheck
    }
    "P11 revenue {0:N1}; EBIT {1:N1}; NOPAT {2:N1}; NI common {3:N1}; net investment {4:N1}; borrow {5:N1}; owner CF {6:N1}; R {7:P4}; reinvest/NOPAT {8:P4}" -f $v.P11Revenue,$v.P11Ebit,$v.P11Nopat,$v.P11NetIncome,$v.P11NetInvestment,$v.P11Borrowing,$v.P11OwnerCashFlow,$v.TerminalR,$v.ReinvestmentShare
    "PV years {0:N1}; terminal {1:N1}; PV terminal {2:N1}; excess {3:N1}; equity {4:N1}; per share {5:N4}" -f $v.PvYears,$v.TerminalValue,$v.PvTerminal,$modes.Corrected.ExcessAssets,$v.UnflooredEquity,$v.PerShare
    "Sensitivities: minus100 {0:N4}; plus100 {1:N4}; no borrowing {2:N4}; pre-fade {3:N4}" -f $sensitivities[$outcome.Id].Minus100.PerShare,$sensitivities[$outcome.Id].Plus100.PerShare,$sensitivities[$outcome.Id].NoBorrowing.PerShare,$sensitivities[$outcome.Id].PreFade.PerShare
}

# O4's original recovery was already below zero. Reclassifying assets and
# liabilities does not alter total recovery assets or total claims, so common
# remains floored at zero. The original unfloored result is printed for audit.
[decimal]$recoveredAssets = (D '545') + ((D '3826')*(D '.90')) + ((D '3030')*(D '.30')) + ((D '3367')*(D '.50')) + ((D '4274')*(D '.20')) + ((D '5190')*(D '.10')) + ((D '1122')*(D '.50')) + ((D '2885')*(D '.30'))
[decimal]$operatingClaims = ((D '51503')-(D '16339')-(D '27063'))+(D '641')
[decimal]$o4Unfloored = $recoveredAssets-$operatingClaims-$reportedFinancingDebt
""
"O4 recovered assets {0:N1}; operating claims {1:N1}; financing debt {2:N1}; unfloored equity {3:N1}; unfloored/share {4:N4}; floored/share 0.0000" -f $recoveredAssets,$operatingClaims,$reportedFinancingDebt,$o4Unfloored,($o4Unfloored/$shares)
