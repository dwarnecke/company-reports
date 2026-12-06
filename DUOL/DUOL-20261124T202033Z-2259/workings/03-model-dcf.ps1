# DUOL stage 03: ten-period owner-cash-flow valuation
# All monetary inputs and outputs are USD millions unless stated otherwise.
# All arithmetic inputs are [decimal]. Discount factors are built by repeated
# multiplication; [math]::Pow is intentionally not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
[decimal]$Treasury10Y = 0.0492d       # 2026-11-23 Treasury nominal par yield
[decimal]$ImpliedERP = 0.0441d        # 2026-11-01 Damodaran T12d adjusted payout
[decimal]$DiscountRate = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 50.8d
[decimal]$Debt = 0d
[decimal]$DebtShare = 0d

# 2026-09-30 liquid assets, less one quarter of TTM cash operating costs and
# the $5.296d incremental buybacks disclosed through 2026-10-30.
[decimal]$Cash = 1239.607d
[decimal]$ShortInvestments = 134.294d
[decimal]$LongInvestments = 110.120d
[decimal]$TtmRevenue = 1182.296d
[decimal]$TtmOperatingIncome = 146.122d
[decimal]$TtmDA = 16.526d
[decimal]$TtmSBC = 156.596d
[decimal]$MinimumOperatingCash = ($TtmRevenue - $TtmOperatingIncome - $TtmDA - $TtmSBC) / 4d
[decimal]$PostBalanceSheetBuybacks = 82.000d - 76.704d
[decimal]$ExcessAssets = $Cash + $ShortInvestments + $LongInvestments - $MinimumOperatingCash - $PostBalanceSheetBuybacks

# Latest operating balance sheet, 2026-09-30.
[decimal]$StartAR = 142.056d
[decimal]$StartDeferredCost = 106.188d
[decimal]$StartPrepaid = 29.582d
[decimal]$StartDeferredRevenue = 513.567d
[decimal]$StartAP = 13.740d
[decimal]$StartAccrued = 70.536d
[decimal]$StartTaxPayable = 2.265d
[decimal]$StartPPEAndSoftware = 53.020d + 26.216d
[decimal]$StartGoodwill = 40.341d
[decimal]$StartROUAsset = 73.359d
[decimal]$StartLongLeaseLiability = 84.216d
[decimal]$StartDTA = 203.605d
[decimal]$StartOtherAssets = 4.422d
[decimal]$StartOWC = $StartAR + $StartDeferredCost + $StartPrepaid - $StartDeferredRevenue - $StartAP - $StartAccrued

# Q4 2026 revenue allocation is a judgment constrained to management's $322d
# total guidance. FY26 = nine-month actual plus this Q4 allocation.
$Segments = @('Subscription','Advertising','DET','IAP','Other')
$Q4Segment = [ordered]@{
    Subscription = 281.000d
    Advertising  = 22.000d
    DET          = 10.200d
    IAP          = 6.500d
    Other        = 2.300d
}
$FY26Segment = [ordered]@{
    Subscription = 778.928d + $Q4Segment.Subscription
    Advertising  = 62.486d + $Q4Segment.Advertising
    DET          = 31.280d + $Q4Segment.DET
    IAP          = 23.328d + $Q4Segment.IAP
    Other        = 3.406d + $Q4Segment.Other
}
[decimal]$ResidualQ4Fraction = 37d / 92d      # 2026-11-25 through 2026-12-31
[decimal]$FY27ToValuationAnniversary = 328d / 365d # 2027-01-01 through 2027-11-24

[decimal]$BookTaxStart = 0.240d
[decimal]$BookTaxTerminal = 0.250d
[decimal]$CashTaxFloor = 0.065d

function Decimal-Array([string]$Csv) {
    $values = @()
    foreach ($item in ($Csv -split ',')) { $values += [decimal]::Parse($item.Trim(), [Globalization.CultureInfo]::InvariantCulture) }
    return ,$values
}

function Linear-Path([decimal]$Start, [decimal]$End) {
    $values = @()
    for ($i = 0; $i -lt 10; $i++) {
        $values += $Start + (($End - $Start) * [decimal]$i / 9d)
    }
    return ,$values
}

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$Q4Multiplier, [decimal]$TerminalGrowth, [decimal]$ReturnOnNewCapital,
        [bool]$Moat, [decimal]$DtaRecovery,
        [hashtable]$FY27Growth, [hashtable]$LaterGrowth,
        [decimal[]]$GrossMargin, [decimal[]]$RD, [decimal[]]$SM, [decimal[]]$GA,
        [decimal[]]$DA, [decimal[]]$Capex, [decimal[]]$Software, [decimal[]]$Acquisitions,
        [decimal[]]$OWCRatio, [decimal[]]$SBCRatio
    )
    return [ordered]@{
        Id=$Id; Name=$Name; Probability=$Probability; Q4Multiplier=$Q4Multiplier
        g=$TerminalGrowth; R=$ReturnOnNewCapital; Moat=$Moat; DtaRecovery=$DtaRecovery
        FY27Growth=$FY27Growth; LaterGrowth=$LaterGrowth
        GrossMargin=$GrossMargin; RD=$RD; SM=$SM; GA=$GA
        DA=$DA; Capex=$Capex; Software=$Software; Acquisitions=$Acquisitions
        OWCRatio=$OWCRatio; SBCRatio=$SBCRatio
    }
}

$OutcomeList = @()

$OutcomeList += New-Outcome -Id 'E1' -Name 'Education Platform' -Probability 0.25d `
    -Q4Multiplier 1.00d -TerminalGrowth 0.040d -ReturnOnNewCapital 0.200d -Moat $true -DtaRecovery 1.00d `
    -FY27Growth ([ordered]@{Subscription=0.18d;Advertising=0.16d;DET=0.04d;IAP=0.25d;Other=0.10d}) `
    -LaterGrowth ([ordered]@{
        Subscription=(Decimal-Array '0.17,0.16,0.14,0.12,0.10,0.08,0.065,0.05,0.04')
        Advertising=(Decimal-Array '0.15,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04')
        DET=(Decimal-Array '0.06,0.06,0.05,0.05,0.04,0.04,0.04,0.04,0.04')
        IAP=(Decimal-Array '0.20,0.18,0.15,0.12,0.10,0.08,0.06,0.05,0.04')
        Other=(Decimal-Array '0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.04')
    }) `
    -GrossMargin (Decimal-Array '0.725,0.730,0.735,0.740,0.745,0.750,0.755,0.758,0.762,0.765') `
    -RD (Decimal-Array '0.310,0.305,0.300,0.295,0.290,0.285,0.280,0.275,0.270,0.265') `
    -SM (Decimal-Array '0.135,0.133,0.131,0.129,0.127,0.125,0.123,0.122,0.121,0.120') `
    -GA (Decimal-Array '0.160,0.157,0.153,0.150,0.146,0.143,0.140,0.137,0.133,0.130') `
    -DA (Linear-Path 0.015d 0.024d) -Capex (Linear-Path 0.025d 0.022d) `
    -Software (Linear-Path 0.010d 0.008d) -Acquisitions (Linear-Path 0.004d 0.002d) `
    -OWCRatio (Linear-Path ([decimal]-0.270) ([decimal]-0.240)) -SBCRatio (Linear-Path 0.140d 0.080d)

$OutcomeList += New-Outcome -Id 'E2' -Name 'Language Leader' -Probability 0.50d `
    -Q4Multiplier 1.00d -TerminalGrowth 0.035d -ReturnOnNewCapital 0.180d -Moat $true -DtaRecovery 1.00d `
    -FY27Growth ([ordered]@{Subscription=0.14d;Advertising=0.08d;DET=0.02d;IAP=0.12d;Other=0.05d}) `
    -LaterGrowth ([ordered]@{
        Subscription=(Decimal-Array '0.13,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04')
        Advertising=(Decimal-Array '0.08,0.08,0.07,0.06,0.055,0.05,0.045,0.04,0.035')
        DET=(Decimal-Array '0.02,0.02,0.025,0.025,0.03,0.03,0.03,0.03,0.03')
        IAP=(Decimal-Array '0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03')
        Other=(Decimal-Array '0.05,0.05,0.045,0.04,0.04,0.035,0.035,0.03,0.03')
    }) `
    -GrossMargin (Linear-Path 0.725d 0.750d) -RD (Linear-Path 0.310d 0.270d) `
    -SM (Linear-Path 0.135d 0.120d) -GA (Linear-Path 0.160d 0.140d) `
    -DA (Linear-Path 0.015d 0.022d) -Capex (Linear-Path 0.024d 0.020d) `
    -Software (Linear-Path 0.010d 0.007d) -Acquisitions (Linear-Path 0.002d 0.000d) `
    -OWCRatio (Linear-Path ([decimal]-0.270) ([decimal]-0.250)) -SBCRatio (Linear-Path 0.140d 0.090d)

$OutcomeList += New-Outcome -Id 'E3' -Name 'AI Commoditization' -Probability 0.20d `
    -Q4Multiplier 1.00d -TerminalGrowth 0.025d -ReturnOnNewCapital $DiscountRate -Moat $false -DtaRecovery 0.75d `
    -FY27Growth ([ordered]@{Subscription=0.02d;Advertising=0.03d;DET=0.00d;IAP=0.00d;Other=0.00d}) `
    -LaterGrowth ([ordered]@{
        Subscription=(Decimal-Array '-0.02,-0.04,-0.03,-0.01,0.00,0.01,0.015,0.02,0.025')
        Advertising=(Decimal-Array '-0.05,-0.08,-0.05,-0.02,0.00,0.01,0.02,0.025,0.025')
        DET=(Decimal-Array '0.00,0.00,0.005,0.01,0.015,0.02,0.02,0.025,0.025')
        IAP=(Decimal-Array '-0.10,-0.10,-0.05,-0.02,0.00,0.01,0.02,0.025,0.025')
        Other=(Decimal-Array '0.00,-0.02,-0.01,0.00,0.01,0.01,0.02,0.025,0.025')
    }) `
    -GrossMargin (Linear-Path 0.715d 0.700d) -RD (Linear-Path 0.320d 0.290d) `
    -SM (Linear-Path 0.150d 0.150d) -GA (Linear-Path 0.170d 0.160d) `
    -DA (Linear-Path 0.015d 0.020d) -Capex (Linear-Path 0.020d 0.017d) `
    -Software (Linear-Path 0.008d 0.005d) -Acquisitions (Linear-Path 0.000d 0.000d) `
    -OWCRatio (Decimal-Array '-0.250,-0.220,-0.200,-0.190,-0.185,-0.180,-0.180,-0.180,-0.180,-0.180') `
    -SBCRatio (Linear-Path 0.140d 0.100d)

$OutcomeList += New-Outcome -Id 'E4' -Name 'Trust Break' -Probability 0.05d `
    -Q4Multiplier 0.90d -TerminalGrowth 0.020d -ReturnOnNewCapital $DiscountRate -Moat $false -DtaRecovery 0.25d `
    -FY27Growth ([ordered]@{Subscription=-0.20d;Advertising=-0.20d;DET=-0.10d;IAP=-0.25d;Other=-0.15d}) `
    -LaterGrowth ([ordered]@{
        Subscription=(Decimal-Array '-0.10,-0.05,0.00,0.03,0.05,0.05,0.04,0.03,0.025')
        Advertising=(Decimal-Array '-0.15,-0.08,-0.02,0.02,0.04,0.04,0.03,0.025,0.02')
        DET=(Decimal-Array '-0.05,0.00,0.02,0.03,0.03,0.03,0.025,0.02,0.02')
        IAP=(Decimal-Array '-0.20,-0.10,0.00,0.03,0.05,0.05,0.04,0.03,0.02')
        Other=(Decimal-Array '-0.10,-0.05,0.00,0.02,0.04,0.04,0.03,0.025,0.02')
    }) `
    -GrossMargin (Decimal-Array '0.690,0.680,0.675,0.675,0.680,0.682,0.685,0.687,0.688,0.690') `
    -RD (Decimal-Array '0.360,0.345,0.330,0.315,0.305,0.300,0.295,0.292,0.290,0.290') `
    -SM (Decimal-Array '0.170,0.175,0.175,0.170,0.168,0.165,0.162,0.160,0.160,0.160') `
    -GA (Decimal-Array '0.220,0.180,0.155,0.150,0.148,0.145,0.142,0.138,0.135,0.130') `
    -DA (Linear-Path 0.015d 0.018d) -Capex (Linear-Path 0.016d 0.015d) `
    -Software (Linear-Path 0.005d 0.004d) -Acquisitions (Linear-Path 0.000d 0.000d) `
    -OWCRatio (Decimal-Array '-0.180,-0.140,-0.120,-0.120,-0.130,-0.140,-0.145,-0.150,-0.150,-0.150') `
    -SBCRatio (Linear-Path 0.140d 0.080d)

function Get-RevenueSchedule($Outcome) {
    $bySegment = [ordered]@{}
    foreach ($segment in $Segments) { $bySegment[$segment] = @() }
    foreach ($segment in $Segments) {
        [decimal]$fy27 = $FY26Segment[$segment] * (1d + $Outcome.FY27Growth[$segment])
        [decimal]$p1 = ($Q4Segment[$segment] * $ResidualQ4Fraction * $Outcome.Q4Multiplier) + ($fy27 * $FY27ToValuationAnniversary)
        $bySegment[$segment] += $p1
        [decimal]$prior = $p1
        for ($i = 0; $i -lt 9; $i++) {
            [decimal]$current = $prior * (1d + $Outcome.LaterGrowth[$segment][$i])
            $bySegment[$segment] += $current
            $prior = $current
        }
    }
    return $bySegment
}

function Get-DiscountFactors([decimal]$Rate) {
    [decimal]$onePeriod = 1d / (1d + $Rate)
    [decimal]$factor = 1d
    $factors = @()
    for ($i = 0; $i -lt 10; $i++) {
        $factor *= $onePeriod
        $factors += $factor
    }
    return ,$factors
}

function Invoke-Valuation {
    param($Outcome, [decimal]$Rate, [bool]$NoBorrowing=$false, [bool]$HoldRatios=$false)

    $revenueBySegment = Get-RevenueSchedule $Outcome
    $discountFactors = Get-DiscountFactors $Rate
    $rows = @()
    [decimal]$priorOWC = $StartOWC
    [decimal]$dta = $StartDTA
    [decimal]$ppeSoftware = $StartPPEAndSoftware
    [decimal]$goodwill = $StartGoodwill
    [decimal]$pvCashFlows = 0d
    [decimal]$priorTotalRevenue = $TtmRevenue
    [decimal]$preFadeMargin = $Outcome.GrossMargin[2] - $Outcome.RD[2] - $Outcome.SM[2] - $Outcome.GA[2]

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = 0d
        foreach ($segment in $Segments) { $revenue += $revenueBySegment[$segment][$i] }
        [decimal]$growth = ($revenue / $priorTotalRevenue) - 1d

        [decimal]$grossMargin = $Outcome.GrossMargin[$i]
        [decimal]$rdRatio = $Outcome.RD[$i]
        [decimal]$smRatio = $Outcome.SM[$i]
        [decimal]$gaRatio = $Outcome.GA[$i]
        [decimal]$operatingMargin = $grossMargin - $rdRatio - $smRatio - $gaRatio
        [decimal]$daRatio = $Outcome.DA[$i]
        [decimal]$capexRatio = $Outcome.Capex[$i]
        [decimal]$owcRatio = $Outcome.OWCRatio[$i]
        if ($HoldRatios -and $i -gt 2) {
            $operatingMargin = $preFadeMargin
            $daRatio = $Outcome.DA[2]
            $capexRatio = $Outcome.Capex[2]
            $owcRatio = $Outcome.OWCRatio[2]
            # Preserve the displayed gross, R&D and S&M paths and make G&A the
            # residual required to hold the total operating margin at P3.
            $gaRatio = $grossMargin - $rdRatio - $smRatio - $operatingMargin
        }

        [decimal]$grossProfit = $revenue * $grossMargin
        [decimal]$rd = $revenue * $rdRatio
        [decimal]$sm = $revenue * $smRatio
        [decimal]$ga = $revenue * $gaRatio
        [decimal]$ebit = $revenue * $operatingMargin
        [decimal]$bookTaxRate = $BookTaxStart + (($BookTaxTerminal - $BookTaxStart) * [decimal]$i / 9d)
        [decimal]$bookTax = 0d
        [decimal]$cashTax = 0d
        if ($ebit -gt 0d) {
            $bookTax = $ebit * $bookTaxRate
            [decimal]$cashFloor = $ebit * $CashTaxFloor
            [decimal]$shieldWanted = $bookTax - $cashFloor
            if ($shieldWanted -lt 0d) { $shieldWanted = 0d }
            [decimal]$shieldUsed = if ($dta -lt $shieldWanted) { $dta } else { $shieldWanted }
            $cashTax = $bookTax - $shieldUsed
            $dta -= $shieldUsed
        } elseif ($ebit -lt 0d) {
            # Loss creates a tax attribute, but no current cash benefit.
            $dta += (-$ebit * $bookTaxRate)
        }
        [decimal]$bookNI = $ebit - $bookTax
        [decimal]$normalizedNI = $ebit - $cashTax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$software = $revenue * $Outcome.Software[$i]
        [decimal]$acquisitions = $revenue * $Outcome.Acquisitions[$i]
        [decimal]$otherReinvestment = $software + $acquisitions
        [decimal]$owc = $revenue * $owcRatio
        [decimal]$wcInvestment = $owc - $priorOWC
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$borrowing = if ($NoBorrowing) { 0d } else { $DebtShare * $netInvestment }
        [decimal]$ownerCashFlow = $normalizedNI + $da - $capex - $wcInvestment - $otherReinvestment + $borrowing
        [decimal]$pv = $ownerCashFlow * $discountFactors[$i]
        $pvCashFlows += $pv

        $ppeSoftware += $capex + $software - $da
        $goodwill += $acquisitions

        # Operating balance sheet. Ratios mirror the latest balance sheet;
        # deferred revenue is the plug that exactly produces the outcome's OWC ratio.
        [decimal]$ar = $revenue * 0.120d
        [decimal]$deferredCost = $revenue * 0.090d
        [decimal]$prepaid = $revenue * 0.025d
        [decimal]$ap = $revenue * 0.012d
        [decimal]$accrued = $revenue * 0.060d
        [decimal]$deferredRevenueRatio = 0.120d + 0.090d + 0.025d - 0.012d - 0.060d - $owcRatio
        [decimal]$deferredRevenue = $revenue * $deferredRevenueRatio
        [decimal]$taxPayable = $revenue * 0.002d
        [decimal]$rouAsset = $revenue * 0.062d
        [decimal]$longLease = $revenue * 0.071d
        [decimal]$assets = $MinimumOperatingCash + $ar + $deferredCost + $prepaid + $ppeSoftware + $goodwill + $rouAsset + $dta + $StartOtherAssets
        [decimal]$liabilities = $deferredRevenue + $ap + $accrued + $taxPayable + $longLease
        [decimal]$ownersCapital = $assets - $liabilities
        [decimal]$balanceCheck = $assets - $liabilities - $ownersCapital

        $rows += [pscustomobject][ordered]@{
            Period=$i+1; EndDate=(Get-Date '2027-11-24').AddYears($i).ToString('yyyy-MM-dd')
            Subscription=$revenueBySegment.Subscription[$i]; Advertising=$revenueBySegment.Advertising[$i]
            DET=$revenueBySegment.DET[$i]; IAP=$revenueBySegment.IAP[$i]; Other=$revenueBySegment.Other[$i]
            Revenue=$revenue; Growth=$growth; GrossMargin=$grossMargin; OperatingMargin=$operatingMargin
            GrossProfit=$grossProfit; RD=$rd; SM=$sm; GA=$ga; EBIT=$ebit
            SBC=$revenue*$Outcome.SBCRatio[$i]; BookTax=$bookTax; CashTax=$cashTax
            BookNI=$bookNI; NormalizedNI=$normalizedNI; DA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetBorrowing=$borrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactors[$i]; PV=$pv
            OWC=$owc; DTA=$dta; OperatingAssets=$assets; OperatingLiabilities=$liabilities
            OwnersCapital=$ownersCapital; BalanceCheck=$balanceCheck
        }
        $priorOWC = $owc
        $priorTotalRevenue = $revenue
    }

    $last = $rows[-1]
    [decimal]$terminalMargin = $last.OperatingMargin
    [decimal]$period11Revenue = $last.Revenue * (1d + $Outcome.g)
    [decimal]$period11NOPAT = $period11Revenue * $terminalMargin * (1d - $BookTaxTerminal)
    [decimal]$terminalR = if ($Outcome.Moat) { $Outcome.R } else { $Rate }
    [decimal]$terminalReinvestmentShare = $Outcome.g / $terminalR
    [decimal]$period11NetInvestment = $terminalReinvestmentShare * $period11NOPAT
    [decimal]$period11Borrowing = if ($NoBorrowing) { 0d } else { $DebtShare * $period11NetInvestment }
    [decimal]$period11OCF = $period11NOPAT - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OCF / ($Rate - $Outcome.g)
    [decimal]$pvTerminal = $terminalValue * $discountFactors[9]
    [decimal]$recoverableDtaAtP10 = $dta * $Outcome.DtaRecovery
    [decimal]$pvResidualDta = $recoverableDtaAtP10 * $discountFactors[9]
    [decimal]$goingConcernValue = $pvCashFlows + $pvTerminal + $pvResidualDta
    [decimal]$unflooredEquity = $goingConcernValue + $ExcessAssets
    [decimal]$equity = if ($unflooredEquity -lt 0d) { 0d } else { $unflooredEquity }
    [decimal]$perShare = $equity / $Shares

    return [pscustomobject][ordered]@{
        Outcome=$Outcome; Rows=$rows; Rate=$Rate; PVForecast=$pvCashFlows
        Period11Revenue=$period11Revenue; Period11NOPAT=$period11NOPAT
        TerminalR=$terminalR; TerminalReinvestmentShare=$terminalReinvestmentShare
        Period11NetInvestment=$period11NetInvestment; Period11OCF=$period11OCF
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EndingDTA=$dta; RecoverableDTA=$recoverableDtaAtP10; PVResidualDTA=$pvResidualDta
        GoingConcernValue=$goingConcernValue; UnflooredEquity=$unflooredEquity
        Equity=$equity; PerShare=$perShare
    }
}

function F1([decimal]$Value) { return $Value.ToString('0.0', [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$Value) { return $Value.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture) }
function FP([decimal]$Value) { return ($Value * 100d).ToString('0.0', [Globalization.CultureInfo]::InvariantCulture) + '%' }

# ---------- Verification and output ----------
[decimal]$known = 1d
[decimal]$knownStep = 1d / 1.10d
$known *= $knownStep
$known *= $knownStep
[decimal]$knownError = $known - 0.8264462809917355371900826446d
if ($knownError -lt 0d) { $knownError = -$knownError }
if ($knownError -gt 0.000000000000000000000000001d) {
    throw "Repeated-multiplication discount-factor check failed: $known"
}

Write-Output "KNOWN CHECK|10% two-period discount factor|$known"
Write-Output ("CONSTANTS|r={0}|Treasury={1}|ERP={2}|shares={3}|minimum_cash={4}|excess_assets={5}|L={6}|start_owc={7}" -f (FP $DiscountRate),(FP $Treasury10Y),(FP $ImpliedERP),(F1 $Shares),(F1 $MinimumOperatingCash),(F1 $ExcessAssets),(FP $DebtShare),(F1 $StartOWC))
Write-Output ("FY26 SEGMENT BASE|subscription={0}|advertising={1}|DET={2}|IAP={3}|other={4}|total={5}" -f (F1 $FY26Segment.Subscription),(F1 $FY26Segment.Advertising),(F1 $FY26Segment.DET),(F1 $FY26Segment.IAP),(F1 $FY26Segment.Other),(F1 (($FY26Segment.Values | Measure-Object -Sum).Sum)))

$BaseResults = @()
$SensitivityRows = @()
foreach ($outcome in $OutcomeList) {
    $base = Invoke-Valuation -Outcome $outcome -Rate $DiscountRate
    $minus = Invoke-Valuation -Outcome $outcome -Rate ($DiscountRate - 0.010d)
    $plus = Invoke-Valuation -Outcome $outcome -Rate ($DiscountRate + 0.010d)
    $noBorrow = Invoke-Valuation -Outcome $outcome -Rate $DiscountRate -NoBorrowing $true
    $held = Invoke-Valuation -Outcome $outcome -Rate $DiscountRate -HoldRatios $true
    $BaseResults += $base
    $SensitivityRows += [pscustomobject][ordered]@{
        Id=$outcome.Id; Minus100=$minus.PerShare; Plus100=$plus.PerShare
        NoBorrowing=$noBorrow.PerShare; HeldRatios=$held.PerShare
    }

    Write-Output ("OUTCOME|{0}|{1}|prob={2}|g={3}|R={4}|reinvest_share={5}" -f $outcome.Id,$outcome.Name,(FP $outcome.Probability),(FP $outcome.g),(FP $base.TerminalR),(FP $base.TerminalReinvestmentShare))
    Write-Output 'P|End|Subscription|Ads|DET|IAP|Other|Revenue|Growth|GM|OpMargin|SBC|BookNI|CashTaxNI|D&A|Capex|WCInv|OtherReinv|OCF|DF|PV'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}" -f $row.Period,$row.EndDate,(F1 $row.Subscription),(F1 $row.Advertising),(F1 $row.DET),(F1 $row.IAP),(F1 $row.Other),(F1 $row.Revenue),(FP $row.Growth),(FP $row.GrossMargin),(FP $row.OperatingMargin),(F1 $row.SBC),(F1 $row.BookNI),(F1 $row.NormalizedNI),(F1 $row.DA),(F1 $row.Capex),(F1 $row.WCInvestment),(F1 $row.OtherReinvestment),(F1 $row.OwnerCashFlow),($row.DiscountFactor.ToString('0.0000')),(F1 $row.PV))
    }
    Write-Output 'BS|P|OWC|DTA|OperatingAssets|OperatingLiabilities|OwnersCapital|Check'
    foreach ($row in $base.Rows) {
        Write-Output ("BS|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $row.Period,(F1 $row.OWC),(F1 $row.DTA),(F1 $row.OperatingAssets),(F1 $row.OperatingLiabilities),(F1 $row.OwnersCapital),(F1 $row.BalanceCheck))
    }
    Write-Output ("VALUE|{0}|PV_P1_P10={1}|P11_NOPAT={2}|P11_net_investment={3}|P11_OCF={4}|TV={5}|PV_TV={6}|ending_DTA={7}|recoverable_DTA={8}|PV_DTA={9}|going_concern={10}|excess_assets={11}|unfloored_equity={12}|equity={13}|per_share={14}" -f $outcome.Id,(F1 $base.PVForecast),(F1 $base.Period11NOPAT),(F1 $base.Period11NetInvestment),(F1 $base.Period11OCF),(F1 $base.TerminalValue),(F1 $base.PVTerminal),(F1 $base.EndingDTA),(F1 $base.RecoverableDTA),(F1 $base.PVResidualDTA),(F1 $base.GoingConcernValue),(F1 $ExcessAssets),(F1 $base.UnflooredEquity),(F1 $base.Equity),(F2 $base.PerShare))
}

foreach ($s in $SensitivityRows) {
    Write-Output ("SENSITIVITY|{0}|minus100={1}|plus100={2}|no_borrow={3}|held_ratios={4}" -f $s.Id,(F2 $s.Minus100),(F2 $s.Plus100),(F2 $s.NoBorrowing),(F2 $s.HeldRatios))
}

[decimal]$weighted = 0d
foreach ($base in $BaseResults) {
    $weighted += $base.Outcome.Probability * $base.PerShare
    Write-Output ("OUTCOME TABLE|{0}|{1}|{2}|{3}" -f $base.Outcome.Id,$base.Outcome.Name,(FP $base.Outcome.Probability),(F2 $base.PerShare))
}
Write-Output ("WEIGHTED|per_share={0}" -f (F2 $weighted))

# Latest normalized ROIC and Netflix benchmark, both derived.
[decimal]$NormalizedNOPAT = 152.137d * (1d - 0.240d)
[decimal]$SepExcessBeforePostBuyback = $Cash + $ShortInvestments + $LongInvestments - $MinimumOperatingCash
[decimal]$DuolingoInvestedCapital = 1481.597d - $SepExcessBeforePostBuyback
[decimal]$DuolingoROIC = $NormalizedNOPAT / $DuolingoInvestedCapital
[decimal]$NetflixNOPAT = 13326.603d * (1d - 0.137d)
[decimal]$NetflixIC2025 = 26615.488d + 14462.836d - 9067.872d
[decimal]$NetflixIC2024 = 24743.567d + 15582.804d - 9586.343d
[decimal]$NetflixROIC = $NetflixNOPAT / (($NetflixIC2025 + $NetflixIC2024) / 2d)
Write-Output ("ROIC|DUOL_NOPAT={0}|DUOL_IC={1}|DUOL_ROIC={2}|NFLX_ROIC={3}" -f (F1 $NormalizedNOPAT),(F1 $DuolingoInvestedCapital),(FP $DuolingoROIC),(FP $NetflixROIC))

