# FICO stage 03 model: outcome DCFs as of 2026-11-15.
# Units are USD millions except per-share amounts, ratios, and dates.
# Source inputs are documented in the stage report; assumptions are declared here for reruns.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic test required by the analytical policy.
$decimalTest = [decimal]1.10 * [decimal]1.10
if ($decimalTest -ne [decimal]1.21) { throw "Decimal arithmetic test failed: $decimalTest" }

# Common constants.
$valuationDate = [datetime]'2026-11-15'
$treasury10y = [decimal]0.0515       # U.S. Treasury, 2026-11-13
$impliedErp = [decimal]0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedErp
$shares = [decimal]21.493929
$excessAssets = [decimal]154.023

# FY2026 segment starting revenue.
$scoresRevenue0 = [decimal]1652.222
$softwareRevenue0 = [decimal]882.651

# 2026-09-30 operating balance-sheet reconstruction.
$reportedAssets = [decimal]2075.022
$excessCash = [decimal]117.599
$deferredCompSecurities = [decimal]51.714
$equitySaleAssetAfterTax = [decimal]36.424
$operatingLiabilities = [decimal]689.929
$investedCapital0 = $reportedAssets - $excessCash - $deferredCompSecurities - $equitySaleAssetAfterTax - $operatingLiabilities
$debt0 = [decimal]5288.063
$L = $debt0 / $investedCapital0

# Calibrate the credit-agreement EBITDA definition to management's 3.29x current leverage disclosure,
# then enforce the filed 4.0x/3.5x covenant ceilings when the mechanical L path would exceed them.
$normalizedOperatingIncome0 = [decimal]1357.987
$da0 = [decimal]16.718
$currentLeverage = [decimal]3.29
$adjustedEbitdaFactor = ($debt0 / $currentLeverage) / ($normalizedOperatingIncome0 + $da0)
$knownPeriod1LiabilityPayments = [decimal]65.000 + [decimal]22.794 # settlement + restructuring accrual

# Estimate the 46-day unreported stub from fiscal year-end to the valuation date.
# The Q4 call said FCF was being used to pay down debt while buybacks were paused.
$normalizedOwnerCashPreFinancing = [decimal]807.581
$stubDays = [decimal]46
$stubDebtReduction = $normalizedOwnerCashPreFinancing * $stubDays / [decimal]365
$valuationDebt0 = $debt0 - $stubDebtReduction

# Existing weighted rate in period 1; the newest long-dated coupon thereafter.
$interestRates = @(
    [decimal]0.0564,
    [decimal]0.0625,[decimal]0.0625,[decimal]0.0625,[decimal]0.0625,
    [decimal]0.0625,[decimal]0.0625,[decimal]0.0625,[decimal]0.0625,[decimal]0.0625
)

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$ScoresGrowth,
        [decimal[]]$SoftwareGrowth,
        [decimal[]]$OperatingMargin,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$WcRatio,
        [decimal[]]$OtherRatio,
        [decimal]$TerminalGrowth
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        ScoresGrowth=$ScoresGrowth; SoftwareGrowth=$SoftwareGrowth
        OperatingMargin=$OperatingMargin; DaRatio=$DaRatio; CapexRatio=$CapexRatio
        WcRatio=$WcRatio; OtherRatio=$OtherRatio; TerminalGrowth=$TerminalGrowth
    }
}

$outcomes = @(
    New-Outcome -Id 'O1' -Name 'Standard renewal' -Probability (D '0.26') `
      -ScoresGrowth @((D '.09'),(D '.09'),(D '.08'),(D '.08'),(D '.08'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.045')) `
      -SoftwareGrowth @((D '.11'),(D '.11'),(D '.11'),(D '.10'),(D '.10'),(D '.08'),(D '.07'),(D '.06'),(D '.055'),(D '.05')) `
      -OperatingMargin @((D '.545'),(D '.555'),(D '.565'),(D '.575'),(D '.585'),(D '.59'),(D '.595'),(D '.60'),(D '.60'),(D '.60')) `
      -DaRatio @((D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006')) `
      -CapexRatio @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
      -WcRatio @((D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
      -OtherRatio @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) `
      -TerminalGrowth (D '.035')

    New-Outcome -Id 'O2' -Name 'Dual standard' -Probability (D '0.47') `
      -ScoresGrowth @((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.025'),(D '.03'),(D '.03'),(D '.032')) `
      -SoftwareGrowth @((D '.10'),(D '.10'),(D '.10'),(D '.10'),(D '.10'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04')) `
      -OperatingMargin @((D '.52'),(D '.52'),(D '.52'),(D '.52'),(D '.52'),(D '.525'),(D '.53'),(D '.535'),(D '.54'),(D '.54')) `
      -DaRatio @((D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006')) `
      -CapexRatio @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
      -WcRatio @((D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012')) `
      -OtherRatio @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) `
      -TerminalGrowth (D '.035')

    New-Outcome -Id 'O3' -Name 'Software counterweight' -Probability (D '0.16') `
      -ScoresGrowth @((D '-.07'),(D '-.07'),(D '-.07'),(D '-.07'),(D '-.07'),(D '0'),(D '.01'),(D '.02'),(D '.025'),(D '.03')) `
      -SoftwareGrowth @((D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.09'),(D '.08'),(D '.07'),(D '.06'),(D '.05')) `
      -OperatingMargin @((D '.49'),(D '.46'),(D '.43'),(D '.41'),(D '.40'),(D '.41'),(D '.42'),(D '.43'),(D '.44'),(D '.45')) `
      -DaRatio @((D '.008'),(D '.008'),(D '.009'),(D '.009'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
      -CapexRatio @((D '.018'),(D '.018'),(D '.019'),(D '.019'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
      -WcRatio @((D '.013'),(D '.013'),(D '.014'),(D '.014'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
      -OtherRatio @((D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.007'),(D '.007'),(D '.007'),(D '.007'),(D '.007'),(D '.007')) `
      -TerminalGrowth (D '.035')

    New-Outcome -Id 'O4' -Name 'Bureau displacement' -Probability (D '0.10') `
      -ScoresGrowth @((D '-.12'),(D '-.12'),(D '-.12'),(D '-.12'),(D '-.12'),(D '-.02'),(D '-.015'),(D '-.01'),(D '-.005'),(D '0')) `
      -SoftwareGrowth @((D '.04'),(D '.04'),(D '.04'),(D '.04'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.0225'),(D '.02')) `
      -OperatingMargin @((D '.45'),(D '.39'),(D '.34'),(D '.30'),(D '.28'),(D '.29'),(D '.30'),(D '.31'),(D '.32'),(D '.33')) `
      -DaRatio @((D '.010'),(D '.010'),(D '.011'),(D '.011'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012')) `
      -CapexRatio @((D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
      -WcRatio @((D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
      -OtherRatio @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) `
      -TerminalGrowth (D '.015')
)

function Get-Dcf {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [decimal]$FinancingShare,
        [switch]$HoldPreFade
    )

    $taxRate = [decimal]0.26
    $scores = $scoresRevenue0
    $software = $softwareRevenue0
    $openingDebt = $valuationDebt0
    $openingCapital = $investedCapital0
    $discountFactor = [decimal]1
    $pvFlows = [decimal]0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        # Period 1 is 10.5 months of FY2027 plus 1.5 months of FY2028.
        if ($i -eq 0) {
            $scoresFy27 = $scoresRevenue0 * (1 + $Outcome.ScoresGrowth[0])
            $scores = ([decimal]10.5/[decimal]12)*$scoresFy27 + ([decimal]1.5/[decimal]12)*($scoresFy27*(1+$Outcome.ScoresGrowth[1]))
            $softwareFy27 = $softwareRevenue0 * (1 + $Outcome.SoftwareGrowth[0])
            $software = ([decimal]10.5/[decimal]12)*$softwareFy27 + ([decimal]1.5/[decimal]12)*($softwareFy27*(1+$Outcome.SoftwareGrowth[1]))
        } else {
            $scores = $scores * (1 + $Outcome.ScoresGrowth[$i])
            $software = $software * (1 + $Outcome.SoftwareGrowth[$i])
        }
        $revenue = $scores + $software

        $ratioIndex = $i
        if ($HoldPreFade -and $i -ge 5) { $ratioIndex = 4 }
        $opMargin = $Outcome.OperatingMargin[$ratioIndex]
        $daRatio = $Outcome.DaRatio[$ratioIndex]
        $capexRatio = $Outcome.CapexRatio[$ratioIndex]
        $wcRatio = $Outcome.WcRatio[$ratioIndex]
        $otherRatio = $Outcome.OtherRatio[$ratioIndex]

        $operatingIncome = $revenue * $opMargin
        $interest = $openingDebt * $interestRates[$i]
        $pretaxIncome = $operatingIncome - $interest
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { [decimal]0 }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $wcInvestment = $revenue * $wcRatio
        if ($period -eq 1) { $wcInvestment += $knownPeriod1LiabilityPayments }
        $otherInvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $desiredNetBorrowing = $FinancingShare * $netInvestment
        $leverageCeiling = if ($period -eq 1) { [decimal]4.0 } else { [decimal]3.5 }
        $lenderDebtCapacity = $leverageCeiling * ($operatingIncome + $da) * $adjustedEbitdaFactor
        if ($FinancingShare -eq 0) {
            $netBorrowing = [decimal]0
        } else {
            $capacityChange = $lenderDebtCapacity - $openingDebt
            $netBorrowing = if ($desiredNetBorrowing -lt $capacityChange) { $desiredNetBorrowing } else { $capacityChange }
        }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $endingDebt = $openingDebt + $netBorrowing
        $endingCapital = $openingCapital + $netInvestment

        $discountFactor = $discountFactor * (1 + $DiscountRate)
        $pv = $ownerCash / $discountFactor
        $pvFlows += $pv
        $endDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate; ScoresRevenue=$scores; SoftwareRevenue=$software; Revenue=$revenue
            OperatingMargin=$opMargin; OperatingIncome=$operatingIncome; Interest=$interest; PretaxIncome=$pretaxIncome
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            DesiredNetBorrowing=$desiredNetBorrowing; LenderDebtCapacity=$lenderDebtCapacity
            OwnerCash=$ownerCash; OpeningCapital=$openingCapital; EndingCapital=$endingCapital
            OpeningDebt=$openingDebt; EndingDebt=$endingDebt; DiscountFactor=$discountFactor; PV=$pv
        }
        $openingDebt = $endingDebt
        $openingCapital = $endingCapital
    }

    # Terminal year is period 11 grown from period 10 and discounted as a value at the end of period 10.
    $terminalRevenue = ($scores + $software) * (1 + $Outcome.TerminalGrowth)
    $terminalRatioIndex = if ($HoldPreFade) { 4 } else { 9 }
    $terminalOpMargin = $Outcome.OperatingMargin[$terminalRatioIndex]
    $terminalDaRatio = $Outcome.DaRatio[$terminalRatioIndex]
    $terminalCapexRatio = $Outcome.CapexRatio[$terminalRatioIndex]
    $terminalWcRatio = $Outcome.WcRatio[$terminalRatioIndex]
    $terminalOtherRatio = $Outcome.OtherRatio[$terminalRatioIndex]
    $terminalOperatingIncome = $terminalRevenue * $terminalOpMargin
    $terminalInterest = $openingDebt * $interestRates[9]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $terminalDaRatio
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalWc = $terminalRevenue * $terminalWcRatio
    $terminalOther = $terminalRevenue * $terminalOtherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalDesiredNetBorrowing = $FinancingShare * $terminalNetInvestment
    $terminalLenderDebtCapacity = [decimal]3.5 * ($terminalOperatingIncome + $terminalDa) * $adjustedEbitdaFactor
    if ($FinancingShare -eq 0) {
        $terminalNetBorrowing = [decimal]0
    } else {
        $terminalCapacityChange = $terminalLenderDebtCapacity - $openingDebt
        $terminalNetBorrowing = if ($terminalDesiredNetBorrowing -lt $terminalCapacityChange) { $terminalDesiredNetBorrowing } else { $terminalCapacityChange }
    }
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $discountFactor
    $equityValue = $pvFlows + $pvTerminal + $excessAssets
    $perShare = $equityValue / $shares

    $terminalNopat = $terminalOperatingIncome * (1 - $taxRate)
    $reinvestmentRate = $terminalNetInvestment / $terminalNopat
    $impliedRonic = $Outcome.TerminalGrowth / $reinvestmentRate
    $balanceSheetRoic = $terminalNopat / $openingCapital

    [pscustomobject]@{
        Rows=$rows; PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$terminalOpMargin
        TerminalOperatingIncome=$terminalOperatingIncome; TerminalNetIncome=$terminalNetIncome
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWC=$terminalWc; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalDesiredNetBorrowing=$terminalDesiredNetBorrowing; TerminalLenderDebtCapacity=$terminalLenderDebtCapacity
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$perShare; TerminalNopat=$terminalNopat
        ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic; BalanceSheetRoic=$balanceSheetRoic
        TerminalOpeningCapital=$openingCapital; TerminalOpeningDebt=$openingDebt
    }
}

$probabilityCheck = [decimal]0
foreach ($o in $outcomes) { $probabilityCheck += $o.Probability }
$probabilityCheck += [decimal]0.01 # O5
$probabilityDifference = $probabilityCheck - [decimal]1
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw "Probability check failed: $probabilityCheck" }

Write-Output ("Decimal test: 1.10 x 1.10 = {0:N2}" -f $decimalTest)
Write-Output ("r = {0:P2} + {1:P2} = {2:P2}" -f $treasury10y,$impliedErp,$r)
Write-Output ("Invested capital = {0:N3} - {1:N3} - {2:N3} - {3:N3} - {4:N3} = {5:N3}; L = {6:N3} / {5:N3} = {7:N6}x" -f $reportedAssets,$excessCash,$deferredCompSecurities,$equitySaleAssetAfterTax,$operatingLiabilities,$investedCapital0,$debt0,$L)
Write-Output ("Covenant EBITDA calibration = ({0:N3} / {1:N2}) / ({2:N3} + {3:N3}) = {4:N6}x" -f $debt0,$currentLeverage,$normalizedOperatingIncome0,$da0,$adjustedEbitdaFactor)
Write-Output ("Period-1 known accrued-liability cash payments: 65.000 settlement + 22.794 restructuring = {0:N3}" -f $knownPeriod1LiabilityPayments)
Write-Output ("46-day normalized owner-cash stub/debt reduction = {0:N3} x 46 / 365 = {1:N3}; valuation-date opening debt = {2:N3}" -f $normalizedOwnerCashPreFinancing,$stubDebtReduction,$valuationDebt0)

$weightedValue = [decimal]0
foreach ($o in $outcomes) {
    $main = Get-Dcf -Outcome $o -DiscountRate $r -FinancingShare $L
    $zeroBorrow = Get-Dcf -Outcome $o -DiscountRate $r -FinancingShare ([decimal]0)
    $lowRate = Get-Dcf -Outcome $o -DiscountRate ($r-[decimal]0.01) -FinancingShare $L
    $highRate = Get-Dcf -Outcome $o -DiscountRate ($r+[decimal]0.01) -FinancingShare $L
    $preFade = Get-Dcf -Outcome $o -DiscountRate $r -FinancingShare $L -HoldPreFade
    $weightedValue += $o.Probability * $main.PerShare

    Write-Output ''
    Write-Output ("{0} {1}: probability {2:P0}; per share {3:N2}; no net borrowing {4:N2}; r-100bp {5:N2}; r+100bp {6:N2}; pre-fade ratios held {7:N2}" -f $o.Id,$o.Name,$o.Probability,$main.PerShare,$zeroBorrow.PerShare,$lowRate.PerShare,$highRate.PerShare,$preFade.PerShare)
    $main.Rows | Select-Object Period,EndDate,ScoresRevenue,SoftwareRevenue,Revenue,OperatingMargin,OperatingIncome,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherInvestment,NetBorrowing,OwnerCash,EndingCapital,EndingDebt,PV | Format-Table -AutoSize
    foreach ($row in $main.Rows) {
        Write-Output ("DATA|{0}|{1}|{2:N3}|{3:N3}|{4:N3}|{5:P2}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N3}|{18:N3}|{19:N3}" -f $o.Id,$row.EndDate,$row.ScoresRevenue,$row.SoftwareRevenue,$row.Revenue,$row.OperatingMargin,$row.OperatingIncome,$row.Interest,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.DesiredNetBorrowing,$row.NetBorrowing,$row.OwnerCash,$row.EndingCapital,$row.EndingDebt,$row.PV)
    }
    Write-Output ("Terminal: revenue {0:N3}; op margin {1:P2}; NI {2:N3}; D&A {3:N3}; capex {4:N3}; WC {5:N3}; other {6:N3}; net investment {7:N3}; net borrowing {8:N3}; owner cash {9:N3}; TV {10:N3}; PV(TV) {11:N3}" -f $main.TerminalRevenue,$main.TerminalOperatingMargin,$main.TerminalNetIncome,$main.TerminalDA,$main.TerminalCapex,$main.TerminalWC,$main.TerminalOther,$main.TerminalNetInvestment,$main.TerminalNetBorrowing,$main.TerminalOwnerCash,$main.TerminalValue,$main.PVTerminal)
    Write-Output ("Terminal NOPAT {0:N3}; reinvestment rate {1:P3}; implied RONIC {2:P2}; balance-sheet ROIC {3:P2}; opening IC {4:N3}; opening debt {5:N3}" -f $main.TerminalNopat,$main.ReinvestmentRate,$main.ImpliedRonic,$main.BalanceSheetRoic,$main.TerminalOpeningCapital,$main.TerminalOpeningDebt)

    Add-Member -InputObject $o -NotePropertyName Main -NotePropertyValue $main
    Add-Member -InputObject $o -NotePropertyName ZeroBorrow -NotePropertyValue $zeroBorrow
    Add-Member -InputObject $o -NotePropertyName LowRate -NotePropertyValue $lowRate
    Add-Member -InputObject $o -NotePropertyName HighRate -NotePropertyValue $highRate
    Add-Member -InputObject $o -NotePropertyName PreFade -NotePropertyValue $preFade
}

# O5 is a restructuring mechanism rather than a going-concern DCF.
$o5Probability = [decimal]0.01
$o5ScoresFy27 = $scoresRevenue0 * (1 + (D '-.35'))
$o5Scores1 = ([decimal]10.5/[decimal]12)*$o5ScoresFy27 + ([decimal]1.5/[decimal]12)*($o5ScoresFy27*(1+(D '-.40')))
$o5SoftwareFy27 = $softwareRevenue0 * (1 + (D '-.10'))
$o5Software1 = ([decimal]10.5/[decimal]12)*$o5SoftwareFy27 + ([decimal]1.5/[decimal]12)*($o5SoftwareFy27*(1+(D '-.20')))
$o5Revenue1 = $o5Scores1 + $o5Software1
$o5OperatingIncome1 = $o5Revenue1 * (D '.20')
$o5Interest1 = $valuationDebt0 * $interestRates[0]
$o5Pretax1 = $o5OperatingIncome1 - $o5Interest1
$o5Tax1 = if ($o5Pretax1 -gt 0) { $o5Pretax1 * (D '.26') } else { [decimal]0 }
$o5NetIncome1 = $o5Pretax1 - $o5Tax1
$o5Da1 = $o5Revenue1 * (D '.02')
$o5Capex1 = $o5Revenue1 * (D '.02')
$o5OwnerCashPreFin1 = $o5NetIncome1 + $o5Da1 - $o5Capex1
$o5Scores2 = $o5Scores1 * (1 + (D '-.40'))
$o5Software2 = $o5Software1 * (1 + (D '-.20'))
$o5Revenue2 = $o5Scores2 + $o5Software2
$o5OperatingIncome2 = $o5Revenue2 * (D '-.05')
$o5Interest2 = $valuationDebt0 * $interestRates[1]
$o5NetIncome2 = $o5OperatingIncome2 - $o5Interest2
$o5Da2 = $o5Revenue2 * (D '.02')
$o5Capex2 = $o5Revenue2 * (D '.02')
$o5OwnerCashPreFin2 = $o5NetIncome2 + $o5Da2 - $o5Capex2
$reportedBookDeficit = [decimal]-3873.211
$o5UnflooredPerShare = $reportedBookDeficit / $shares
$o5PerShare = [decimal]0
$weightedValue += $o5Probability * $o5PerShare

Write-Output ''
Write-Output ("O5 stress path: P1 revenue {0:N3}, operating margin 20.00%, interest {1:N3}, tax {2:N3}, NI {3:N3}, D&A/capex {4:N3}/{5:N3}, pre-financing owner cash {6:N3}; P2 revenue {7:N3}, operating margin -5.00%, interest {8:N3}, NI and pre-financing owner cash {9:N3}. No common distributions before the event." -f $o5Revenue1,$o5Interest1,$o5Tax1,$o5NetIncome1,$o5Da1,$o5Capex1,$o5OwnerCashPreFin1,$o5Revenue2,$o5Interest2,$o5OwnerCashPreFin2)
Write-Output ("O5 Capital restructuring: latest reported common book deficit {0:N3} / {1:N6} shares = unfloored {2:N2} per share; zero common recovery judgment and floor => {3:N2}" -f $reportedBookDeficit,$shares,$o5UnflooredPerShare,$o5PerShare)
Write-Output ("Probability-weighted scenario value = {0:N2} per share" -f $weightedValue)
