# NBIS outcome DCF and restructuring recovery model
# Valuation date: 2026-11-24. Currency: USD millions except per-share figures.
# All valuation arithmetic is [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------------
# Inputs: common valuation data
# -------------------------------
[decimal]$Treasury10Y = 0.0491d          # U.S. Treasury nominal 10-year par yield, 2026-11-24
[decimal]$ImpliedErp = 0.0441d           # Damodaran T12M adjusted-payout implied U.S. ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Y + $ImpliedErp
[decimal]$LongRunGrowth = 0.0404d         # (1 + 2.0% real GDP) * (1 + 2.0% PCE inflation) - 1
[decimal]$TaxRate = 0.258d                # Dutch headline corporate tax rate above EUR 200,000
[decimal]$Shares = 323.387949d

[decimal]$ReportedCash = 7425.6d
[decimal]$PostBalanceSheetOperatingAdvance = 230.6d # 2026-10-01 construction-VIE note advance
[decimal]$Cash = $ReportedCash - $PostBalanceSheetOperatingAdvance
[decimal]$MinimumOperatingCash = 1500.0d
[decimal]$NonMarketableInvestments = 1603.9d
[decimal]$ExcessAssets = ($Cash - $MinimumOperatingCash) + $NonMarketableInvestments
[decimal]$Debt = 14162.8d                 # Carrying amount, 2026-09-30
[decimal]$CommonEquity = 12298.2d
[decimal]$Sep30ExcessAssets = ($ReportedCash - $MinimumOperatingCash) + $NonMarketableInvestments
[decimal]$Sep30InvestedCapital = $Debt + $CommonEquity - $Sep30ExcessAssets
[decimal]$OpeningInvestedCapital = $Debt + $CommonEquity - $ExcessAssets
[decimal]$DebtShare = $Debt / $Sep30InvestedCapital

[decimal]$OpeningNowc = -5869.9d          # Operating CA 4,438.3 less operating liabilities 10,308.2
[decimal]$OpeningFixedAndOtherCapital = $OpeningInvestedCapital - $OpeningNowc
[decimal]$OpeningTaxLoss = 140.6d         # Dutch NOL disclosed at 2025-12-31; no unsourced FY26 addition

# Past reported ROIC: TTM EBIT divided by average operating invested capital.
[decimal]$TtmEbit = -503.5d
[decimal]$Dec25Debt = 4127.7d
[decimal]$Dec25Equity = 4594.0d
[decimal]$Dec25Cash = 3678.1d
[decimal]$Dec25Investments = 836.6d
[decimal]$Dec25ExcessAssets = ($Dec25Cash - $MinimumOperatingCash) + $Dec25Investments
[decimal]$Dec25InvestedCapital = $Dec25Debt + $Dec25Equity - $Dec25ExcessAssets
[decimal]$AverageInvestedCapital = ($Dec25InvestedCapital + $Sep30InvestedCapital) / 2d
[decimal]$PastReportedRoic = $TtmEbit / $AverageInvestedCapital

# Terminal benchmarks derived from primary-company filings.
[decimal]$Microsoft26OperatingIncome = 155237d
[decimal]$Microsoft26PretaxIncome = 165934d
[decimal]$Microsoft26IncomeTax = 32185d
[decimal]$Microsoft26Debt = 40294d
[decimal]$Microsoft25Debt = 43151d
[decimal]$Microsoft26Equity = 442387d
[decimal]$Microsoft25Equity = 343479d
[decimal]$Microsoft26CashAndStInvestments = 76843d
[decimal]$Microsoft25CashAndStInvestments = 94565d
[decimal]$Microsoft26OtherInvestments = 36348d
[decimal]$Microsoft25OtherInvestments = 15405d
[decimal]$MicrosoftEffectiveTaxRate = $Microsoft26IncomeTax / $Microsoft26PretaxIncome
[decimal]$Microsoft26InvestedCapital = $Microsoft26Debt + $Microsoft26Equity - $Microsoft26CashAndStInvestments - $Microsoft26OtherInvestments
[decimal]$Microsoft25InvestedCapital = $Microsoft25Debt + $Microsoft25Equity - $Microsoft25CashAndStInvestments - $Microsoft25OtherInvestments
[decimal]$MicrosoftRoic = ($Microsoft26OperatingIncome * (1d - $MicrosoftEffectiveTaxRate)) /
    (($Microsoft26InvestedCapital + $Microsoft25InvestedCapital) / 2d)
[decimal]$MicrosoftIntelligentCloudMargin = 56972d / 137791d
[decimal]$CoreWeaveQ3GaapOperatingMargin = 207d / 3661d
[decimal]$CoreWeaveQ3AdjustedOperatingMargin = 379d / 3661d

# Period-1 management-guidance bridge (2026-11-25 through 2027-11-24).
[decimal]$Fy26RevenueGuidancePoint = 3000.0d # Management: low end of the $3.0-$3.4bn range
[decimal]$NineMonth26Revenue = 1962.1d
[decimal]$Fy27RevenueGuidanceMid = 12500.0d
[decimal]$Period1GuidanceBridge = (($Fy26RevenueGuidancePoint - $NineMonth26Revenue) * 37d / 92d) +
    ($Fy27RevenueGuidanceMid * 328d / 365d)

# -------------------------------
# Inputs: outcome paths
# Growth arrays apply after the period-1 segment revenue.
# Margin is consolidated GAAP operating margin and includes SBC and D&A.
# NOWC includes customer prepayments/deferred revenue as operating financing.
# -------------------------------
$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated platform'; Probability=0.30d
        AiP1=11650.0d; AiGrowth=[decimal[]]@(0d,0.40d,0.28d,0.20d,0.15d,0.11d,0.08d,0.065d,0.055d,0.05d)
        AvrideP1=25.0d; AvrideGrowth=[decimal[]]@(0d,0.50d,0.40d,0.30d,0.25d,0.20d,0.15d,0.10d,0.08d,0.06d)
        TripleTenP1=50.0d; TripleTenGrowth=[decimal[]]@(0d,0.10d,0.10d,0.08d,0.07d,0.06d,0.05d,0.05d,0.04d,0.04d)
        EliminationRatio=0.005d
        OperatingMargin=[decimal[]]@(-0.02d,0.04d,0.10d,0.15d,0.19d,0.21d,0.22d,0.22d,0.22d,0.22d)
        DaRatio=[decimal[]]@(0.36d,0.32d,0.28d,0.24d,0.21d,0.19d,0.18d,0.17d,0.165d,0.16d)
        SbcRatio=[decimal[]]@(0.030d,0.025d,0.022d,0.020d,0.018d,0.017d,0.016d,0.015d,0.015d,0.015d)
        CapexRatio=[decimal[]]@(3.643d,1.50d,0.90d,0.60d,0.45d,0.35d,0.28d,0.24d,0.21d,0.19d)
        NowcRatio=[decimal[]]@(-0.90d,-0.75d,-0.58d,-0.43d,-0.32d,-0.23d,-0.17d,-0.13d,-0.10d,-0.08d)
        OtherReinvestmentRatio=[decimal[]]@(0.020d,0.020d,0.020d,0.020d,0.015d,0.015d,0.012d,0.010d,0.010d,0.010d)
        InterestRate=0.055d; BorrowFraction=$DebtShare; ReturnOnNewCapital=0.15d; DurableMoat=$true
    },
    [pscustomobject]@{
        Id='O2'; Name='Capacity supplier'; Probability=0.45d
        AiP1=11000.0d; AiGrowth=[decimal[]]@(0d,0.30d,0.20d,0.14d,0.10d,0.08d,0.065d,0.055d,0.048d,0.045d)
        AvrideP1=20.0d; AvrideGrowth=[decimal[]]@(0d,0.40d,0.30d,0.25d,0.20d,0.15d,0.10d,0.08d,0.06d,0.04d)
        TripleTenP1=45.0d; TripleTenGrowth=[decimal[]]@(0d,0.05d,0.05d,0.05d,0.04d,0.04d,0.04d,0.03d,0.03d,0.03d)
        EliminationRatio=0.005d
        OperatingMargin=[decimal[]]@(-0.05d,0.00d,0.04d,0.07d,0.09d,0.095d,0.09d,0.085d,0.08d,0.08d)
        DaRatio=[decimal[]]@(0.38d,0.36d,0.33d,0.30d,0.28d,0.27d,0.26d,0.255d,0.25d,0.245d)
        SbcRatio=[decimal[]]@(0.030d,0.027d,0.025d,0.023d,0.022d,0.021d,0.020d,0.020d,0.020d,0.020d)
        CapexRatio=[decimal[]]@(3.860d,1.50d,0.90d,0.60d,0.45d,0.35d,0.28d,0.24d,0.22d,0.21d)
        NowcRatio=[decimal[]]@(-0.90d,-0.75d,-0.58d,-0.43d,-0.32d,-0.23d,-0.16d,-0.11d,-0.07d,-0.05d)
        OtherReinvestmentRatio=[decimal[]]@(0.005d,0.005d,0.005d,0d,0d,0d,0d,0d,0d,0d)
        InterestRate=0.060d; BorrowFraction=$DebtShare; ReturnOnNewCapital=$DiscountRate; DurableMoat=$false
    },
    [pscustomobject]@{
        Id='O3'; Name='Buildout stumble'; Probability=0.20d
        AiP1=6500.0d; AiGrowth=[decimal[]]@(0d,-0.10d,0.05d,0.08d,0.07d,0.06d,0.05d,0.045d,0.04d,0.035d)
        AvrideP1=10.0d; AvrideGrowth=[decimal[]]@(0d,0d,0.05d,0.05d,0.05d,0.05d,0.05d,0.04d,0.04d,0.04d)
        TripleTenP1=35.0d; TripleTenGrowth=[decimal[]]@(0d,0d,0d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d)
        EliminationRatio=0.005d
        OperatingMargin=[decimal[]]@(-0.25d,-0.30d,-0.15d,-0.05d,0d,0.02d,0.03d,0.03d,0.03d,0.03d)
        DaRatio=[decimal[]]@(0.50d,0.55d,0.50d,0.45d,0.40d,0.36d,0.33d,0.31d,0.30d,0.29d)
        SbcRatio=[decimal[]]@(0.040d,0.040d,0.038d,0.035d,0.032d,0.030d,0.030d,0.030d,0.030d,0.030d)
        CapexRatio=[decimal[]]@(3.455d,0.80d,0.50d,0.40d,0.35d,0.32d,0.30d,0.28d,0.26d,0.25d)
        NowcRatio=[decimal[]]@(-0.50d,-0.30d,-0.15d,-0.08d,-0.02d,0.01d,0.03d,0.04d,0.05d,0.05d)
        OtherReinvestmentRatio=[decimal[]]@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        InterestRate=0.080d; BorrowFraction=$DebtShare; ReturnOnNewCapital=$DiscountRate; DurableMoat=$false
    }
)

function Get-TaxAndNol {
    param([decimal]$PretaxIncome, [decimal]$OpeningNol)
    [decimal]$tax = 0d
    [decimal]$closingNol = $OpeningNol
    if ($PretaxIncome -lt 0d) {
        $closingNol = $OpeningNol + (-$PretaxIncome)
    }
    elseif ($PretaxIncome -gt 0d) {
        # Dutch losses are indefinite, but annual use is capped at EUR1d plus 50% of profit above EUR1d.
        [decimal]$offsetLimit = $PretaxIncome
        if ($PretaxIncome -gt 1d) { $offsetLimit = 1d + 0.5d * ($PretaxIncome - 1d) }
        [decimal]$offset = [math]::Min($OpeningNol, $offsetLimit)
        [decimal]$taxable = $PretaxIncome - $offset
        $tax = $taxable * $TaxRate
        $closingNol = $OpeningNol - $offset
    }
    [pscustomobject]@{ Tax=$tax; ClosingNol=$closingNol }
}

function Invoke-OutcomeValuation {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate = $DiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$ai = $Outcome.AiP1
    [decimal]$avride = $Outcome.AvrideP1
    [decimal]$tripleTen = $Outcome.TripleTenP1
    [decimal]$openingDebtLocal = $Debt
    [decimal]$openingNowcLocal = $OpeningNowc
    [decimal]$fixedCapital = $OpeningFixedAndOtherCapital
    [decimal]$nol = $OpeningTaxLoss
    [decimal]$pvOwnerCashFlow = 0d
    [decimal]$discountFactor = 1d
    [decimal]$onePeriodFactor = 1d / (1d + $Rate)
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $ai *= (1d + $Outcome.AiGrowth[$i])
            $avride *= (1d + $Outcome.AvrideGrowth[$i])
            $tripleTen *= (1d + $Outcome.TripleTenGrowth[$i])
        }
        [decimal]$segmentRevenue = $ai + $avride + $tripleTen
        [decimal]$eliminations = -$segmentRevenue * $Outcome.EliminationRatio
        [decimal]$revenue = $segmentRevenue + $eliminations

        [decimal]$opMargin = $Outcome.OperatingMargin[$i]
        [decimal]$daRatio = $Outcome.DaRatio[$i]
        [decimal]$capexRatio = $Outcome.CapexRatio[$i]
        [decimal]$nowcRatio = $Outcome.NowcRatio[$i]
        if ($HoldPreFadeRatios -and $i -gt 3) {
            $opMargin = $Outcome.OperatingMargin[3]
            $daRatio = $Outcome.DaRatio[3]
            $capexRatio = $Outcome.CapexRatio[3]
            $nowcRatio = $Outcome.NowcRatio[3]
        }

        [decimal]$ebit = $revenue * $opMargin
        [decimal]$da = $revenue * $daRatio
        [decimal]$sbc = $revenue * $Outcome.SbcRatio[$i]
        [decimal]$cashOperatingCostsExSbcDa = $revenue - $ebit - $da - $sbc
        [decimal]$interest = $openingDebtLocal * $Outcome.InterestRate
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxAndNol -PretaxIncome $pretax -OpeningNol $nol
        [decimal]$tax = $taxResult.Tax
        $nol = $taxResult.ClosingNol
        [decimal]$netIncome = $pretax - $tax

        [decimal]$capex = $revenue * $capexRatio
        [decimal]$nowc = $revenue * $nowcRatio
        [decimal]$workingCapitalInvestment = $nowc - $openingNowcLocal
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0d
        if (-not $NoNewBorrowing) { $netBorrowing = $Outcome.BorrowFraction * $netInvestment }
        if (($openingDebtLocal + $netBorrowing) -lt 0d) { $netBorrowing = -$openingDebtLocal }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$closingDebt = $openingDebtLocal + $netBorrowing
        $fixedCapital += ($capex - $da + $otherReinvestment)
        [decimal]$operatingInvestedCapital = $fixedCapital + $nowc
        [decimal]$ownersCapital = $operatingInvestedCapital - $closingDebt
        [decimal]$balanceCheck = $operatingInvestedCapital - $closingDebt - $ownersCapital

        $discountFactor *= $onePeriodFactor
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvOwnerCashFlow += $pv

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2027-11-24').AddYears($i).ToString('yyyy-MM-dd')
            AiRevenue=$ai; AvrideRevenue=$avride; TripleTenRevenue=$tripleTen; Eliminations=$eliminations; Revenue=$revenue
            CashOperatingCostsExSbcDa=$cashOperatingCostsExSbcDa; Sbc=$sbc; Da=$da; OperatingMargin=$opMargin; Ebit=$ebit
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; Nol=$nol
            Capex=$capex; Nowc=$nowc; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PvOwnerCashFlow=$pv
            FixedAndOtherCapital=$fixedCapital; OperatingInvestedCapital=$operatingInvestedCapital
            Debt=$closingDebt; OwnersCapital=$ownersCapital; BalanceCheck=$balanceCheck
        }
        $openingDebtLocal = $closingDebt
        $openingNowcLocal = $nowc
    }

    $last = $rows[-1]
    [decimal]$terminalMargin = $last.OperatingMargin
    [decimal]$period11Revenue = $last.Revenue * (1d + $LongRunGrowth)
    [decimal]$period11Ebit = $period11Revenue * $terminalMargin
    [decimal]$period11Nopat = $period11Ebit * (1d - $TaxRate)
    [decimal]$terminalR = $Outcome.ReturnOnNewCapital
    if (-not $Outcome.DurableMoat) { $terminalR = $Rate }
    [decimal]$period11NetInvestment = ($LongRunGrowth / $terminalR) * $period11Nopat
    [decimal]$period11Interest = $last.Debt * $Outcome.InterestRate
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11Tax = 0d
    if ($period11Pretax -gt 0d) { $period11Tax = $period11Pretax * $TaxRate }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$terminalBorrowFraction = $Outcome.BorrowFraction
    if ($NoNewBorrowing) { $terminalBorrowFraction = 0d }
    [decimal]$period11NetBorrowing = $terminalBorrowFraction * $period11NetInvestment
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $LongRunGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvOwnerCashFlow + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = [math]::Max(0d, $unflooredEquityValue)
    [decimal]$perShare = $equityValue / $Shares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $Shares

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Rate=$Rate; TerminalR=$terminalR
        TerminalReinvestmentShare=($LongRunGrowth / $terminalR)
        Period11Revenue=$period11Revenue; Period11Ebit=$period11Ebit; Period11Nopat=$period11Nopat
        Period11NetInvestment=$period11NetInvestment; Period11NetIncome=$period11NetIncome
        Period11NetBorrowing=$period11NetBorrowing; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PvForecast=$pvOwnerCashFlow; PvTerminal=$pvTerminal
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Known check: $100 discounted for two years at 10% must equal 82.644628099...
[decimal]$checkFactor = 1d
[decimal]$checkStep = 1d / 1.10d
$checkFactor *= $checkStep
$checkFactor *= $checkStep
[decimal]$checkPv = 100d * $checkFactor
if ([math]::Abs($checkPv - 82.64462809917355371900826446d) -gt 0.000000000000000000000001d) {
    throw "Repeated-multiplication discount check failed: $checkPv"
}

$Results = @{}
$Sensitivities = @{}
foreach ($outcome in $Outcomes) {
    $base = Invoke-OutcomeValuation -Outcome $outcome
    $Results[$outcome.Id] = $base
    $Sensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100=(Invoke-OutcomeValuation -Outcome $outcome -Rate ($DiscountRate - 0.01d)).PerShare
        Plus100=(Invoke-OutcomeValuation -Outcome $outcome -Rate ($DiscountRate + 0.01d)).PerShare
        NoBorrow=(Invoke-OutcomeValuation -Outcome $outcome -NoNewBorrowing).PerShare
        HoldRatios=(Invoke-OutcomeValuation -Outcome $outcome -HoldPreFadeRatios).PerShare
    }
}

# O4 restructuring: direct recovery waterfall, not a going-concern DCF.
$RecoveryAssets = @(
    [pscustomobject]@{ Item='Unrestricted cash'; Book=$Cash; RecoveryRate=1.00d },
    [pscustomobject]@{ Item='Restricted cash'; Book=1215.5d; RecoveryRate=0.80d },
    [pscustomobject]@{ Item='Accounts receivable'; Book=4039.9d; RecoveryRate=0.70d },
    [pscustomobject]@{ Item='Other current operating assets'; Book=843.4d; RecoveryRate=0.25d },
    [pscustomobject]@{ Item='Property and equipment'; Book=19341.9d; RecoveryRate=0.35d },
    [pscustomobject]@{ Item='ROU assets'; Book=2134.3d; RecoveryRate=0d },
    [pscustomobject]@{ Item='Non-marketable investments'; Book=1603.9d; RecoveryRate=0.60d },
    [pscustomobject]@{ Item='Goodwill and intangibles'; Book=687.6d; RecoveryRate=0d },
    [pscustomobject]@{ Item='Other non-current assets'; Book=(1412.5d + $PostBalanceSheetOperatingAdvance); RecoveryRate=0.20d }
)
[decimal]$GrossRecovery = 0d
foreach ($item in $RecoveryAssets) {
    $item | Add-Member -NotePropertyName Recovery -NotePropertyValue ($item.Book * $item.RecoveryRate)
    $GrossRecovery += $item.Recovery
}
$RecoveryClaims = @(
    [pscustomobject]@{ Item='Debt at contractual/accreted principal'; Claim=16478.0d },
    [pscustomobject]@{ Item='Accounts payable and accrued liabilities'; Claim=779.0d },
    [pscustomobject]@{ Item='Taxes payable'; Claim=68.4d },
    [pscustomobject]@{ Item='Customer deferred-revenue claims'; Claim=9409.2d },
    [pscustomobject]@{ Item='Lease liabilities'; Claim=1768.8d },
    [pscustomobject]@{ Item='Other accrued liabilities'; Claim=228.7d },
    [pscustomobject]@{ Item='Restructuring and wind-down cost'; Claim=1500.0d }
)
[decimal]$TotalClaims = 0d
foreach ($claim in $RecoveryClaims) { $TotalClaims += $claim.Claim }
[decimal]$UnflooredRecoveryEquity = $GrossRecovery - $TotalClaims
[decimal]$RecoveryEquity = [math]::Max(0d, $UnflooredRecoveryEquity)
[decimal]$RecoveryPerShare = $RecoveryEquity / $Shares
[decimal]$UnflooredRecoveryPerShare = $UnflooredRecoveryEquity / $Shares

# Output is intentionally verbose so a later stage can audit and alter assumptions.
"KNOWN CHECK|PV of 100 in two years at 10%|{0:N12}" -f $checkPv
"CONSTANTS|r={0:P4}|Treasury={1:P4}|ERP={2:P4}|g={3:P4}|shares={4:N6}|adjusted cash={5:N1}|excess assets={6:N1}|L={7:P4}|past ROIC={8:P4}|P1 guide bridge={9:N1}" -f $DiscountRate,$Treasury10Y,$ImpliedErp,$LongRunGrowth,$Shares,$Cash,$ExcessAssets,$DebtShare,$PastReportedRoic,$Period1GuidanceBridge
"BENCHMARKS|Microsoft FY26 derived ROIC={0:P4}|Microsoft Intelligent Cloud GAAP operating margin={1:P4}|CoreWeave Q3 GAAP operating margin={2:P4}|CoreWeave Q3 adjusted operating margin={3:P4}" -f $MicrosoftRoic,$MicrosoftIntelligentCloudMargin,$CoreWeaveQ3GaapOperatingMargin,$CoreWeaveQ3AdjustedOperatingMargin

foreach ($outcome in $Outcomes) {
    $result = $Results[$outcome.Id]
    "OUTCOME|{0}|{1}|prob={2:P0}" -f $outcome.Id,$outcome.Name,$outcome.Probability
    "P|Date|AI rev|Avride rev|TripleTen rev|Elim|Revenue|Cash opex ex SBC/D&A|SBC|D&A|EBIT margin|EBIT|Interest|Tax|NI"
    foreach ($row in $result.Rows) {
        "{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:P2}|{11:N1}|{12:N1}|{13:N1}|{14:N1}" -f $row.Period,$row.EndDate,$row.AiRevenue,$row.AvrideRevenue,$row.TripleTenRevenue,$row.Eliminations,$row.Revenue,$row.CashOperatingCostsExSbcDa,$row.Sbc,$row.Da,$row.OperatingMargin,$row.Ebit,$row.Interest,$row.Tax,$row.NetIncome
    }
    "P|D&A|Capex|NOWC|Delta NOWC|Other reinvest|Net investment|Net borrowing|Owner CF|DF|PV owner CF"
    foreach ($row in $result.Rows) {
        "{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N6}|{10:N1}" -f $row.Period,$row.Da,$row.Capex,$row.Nowc,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PvOwnerCashFlow
    }
    "P|NOWC|Fixed/other operating capital|Operating invested capital|Debt|Owners capital|Balance check"
    foreach ($row in $result.Rows) {
        "{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N6}" -f $row.Period,$row.Nowc,$row.FixedAndOtherCapital,$row.OperatingInvestedCapital,$row.Debt,$row.OwnersCapital,$row.BalanceCheck
    }
    "TERMINAL|R={0:P4}|reinvestment/NOPAT={1:P4}|P11 revenue={2:N1}|NOPAT={3:N1}|net investment={4:N1}|NI={5:N1}|net borrowing={6:N1}|owner CF={7:N1}|TV={8:N1}|PV explicit={9:N1}|PV TV={10:N1}|unfloored equity={11:N1}|per share={12:N2}|unfloored per share={13:N2}" -f $result.TerminalR,$result.TerminalReinvestmentShare,$result.Period11Revenue,$result.Period11Nopat,$result.Period11NetInvestment,$result.Period11NetIncome,$result.Period11NetBorrowing,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PvForecast,$result.PvTerminal,$result.UnflooredEquityValue,$result.PerShare,$result.UnflooredPerShare
    $s = $Sensitivities[$outcome.Id]
    "SENS|minus100={0:N2}|plus100={1:N2}|no borrow={2:N2}|hold P4 ratios={3:N2}" -f $s.Minus100,$s.Plus100,$s.NoBorrow,$s.HoldRatios
}

"RECOVERY ASSETS|Item|Book|Recovery rate|Recovery"
foreach ($item in $RecoveryAssets) { "RECOVERY ASSET|{0}|{1:N1}|{2:P0}|{3:N1}" -f $item.Item,$item.Book,$item.RecoveryRate,$item.Recovery }
"RECOVERY CLAIMS|Item|Claim"
foreach ($claim in $RecoveryClaims) { "RECOVERY CLAIM|{0}|{1:N1}" -f $claim.Item,$claim.Claim }
"RECOVERY TOTAL|gross={0:N1}|claims={1:N1}|unfloored equity={2:N1}|equity={3:N1}|per share={4:N2}|unfloored per share={5:N2}" -f $GrossRecovery,$TotalClaims,$UnflooredRecoveryEquity,$RecoveryEquity,$RecoveryPerShare,$UnflooredRecoveryPerShare

[decimal]$ProbabilityCheck = 0d
[decimal]$WeightedPerShare = 0d
foreach ($outcome in $Outcomes) {
    $ProbabilityCheck += $outcome.Probability
    $WeightedPerShare += $outcome.Probability * $Results[$outcome.Id].PerShare
}
$ProbabilityCheck += 0.05d
$WeightedPerShare += 0.05d * $RecoveryPerShare
"WEIGHTED|probability={0:N2}|per share={1:N2}" -f $ProbabilityCheck,$WeightedPerShare
