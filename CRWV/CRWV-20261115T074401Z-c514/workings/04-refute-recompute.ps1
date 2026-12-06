# CRWV refute-stage independent recomputation
# Monetary amounts are USD billions except per-share values; shares are billions.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function DecArray([string]$Values) { return @($Values.Split(',') | ForEach-Object { Dec $_.Trim() }) }
function Minimum([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A }; return $B }

# Common inputs stated in the model and primary filings.
[decimal]$Treasury10Y = Dec '0.0515'
[decimal]$ImpliedERP = Dec '0.0441'
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$G = Dec '0.035'
[decimal]$Shares = Dec '0.614125724'
[decimal]$ExcessAssets = Dec '2.540'
[decimal]$OpeningDebt = Dec '46.873'
[decimal]$OpeningEquity = Dec '4.025'
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningFederalNol = Dec '4.300'
[decimal]$TaxRate = Dec '0.25'
[decimal]$Q4RevenueMid = Dec '4.836'
[decimal]$Q4CapexMid = Dec '14.442'
[decimal]$Q3QuarterDa = Dec '1.900'
[decimal]$StubQ4Share = Dec '0.5'
[decimal]$Fy2027Share = (Dec '319') / (Dec '365')

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Probability=(Dec '0.27'); Modeled=(Dec '311.18'); ExistingNoBorrow=(Dec '0')
        ActiveGW=(DecArray '2.60,3.70,4.70,5.40,6.10,6.70,7.25,7.65,7.95,8.15')
        RevPerGW=(DecArray '11.92,12.70,12.75,12.95,13.10,13.25,13.38,13.60,13.85,14.10')
        EbitdaRatio=(DecArray '0.60,0.62,0.62,0.61,0.60,0.59,0.58,0.57,0.56,0.55')
        DaRatio=(DecArray '0.38,0.32,0.29,0.26,0.24,0.23,0.22,0.21,0.21,0.22')
        InterestRate=(DecArray '0.079,0.075,0.070,0.068,0.067,0.066,0.065,0.065,0.065,0.065')
        Fy27Capex=(Dec '42'); CapexP2P7=(DecArray '50,48,42,36,30,27')
        WcP1P7=(DecArray '-6,-2,1,1,0.5,0.3,0.2'); TerminalNwcRatio=(Dec '-0.10')
        OtherRatio=(DecArray '0.040,0.020,0.020,0.018,0.016,0.014,0.012,0.011,0.010,0.010')
    },
    [pscustomobject]@{
        ID='O2'; Probability=(Dec '0.38'); Modeled=(Dec '92.94'); ExistingNoBorrow=(Dec '0')
        ActiveGW=(DecArray '2.50,3.40,4.10,4.65,5.10,5.45,5.75,6.00,6.20,6.35')
        RevPerGW=(DecArray '11.20,11.47,11.70,11.83,11.96,12.11,12.18,12.33,12.47,12.68')
        EbitdaRatio=(DecArray '0.58,0.59,0.59,0.58,0.57,0.56,0.55,0.54,0.53,0.52')
        DaRatio=(DecArray '0.40,0.36,0.33,0.31,0.30,0.29,0.28,0.28,0.28,0.28')
        InterestRate=(DecArray '0.079,0.077,0.075,0.073,0.072,0.071,0.070,0.070,0.070,0.070')
        Fy27Capex=(Dec '38'); CapexP2P7=(DecArray '43,40,35,31,27,24')
        WcP1P7=(DecArray '-6,-1,2,1.5,1,0.5,0.2'); TerminalNwcRatio=(Dec '-0.075')
        OtherRatio=(DecArray '0.040,0.020,0.020,0.018,0.016,0.014,0.012,0.011,0.010,0.010')
    },
    [pscustomobject]@{
        ID='O3'; Probability=(Dec '0.12'); Modeled=(Dec '0'); ExistingNoBorrow=(Dec '0')
        ActiveGW=(DecArray '2.10,2.40,2.75,3.15,3.55,3.85,4.10,4.30,4.45,4.60')
        RevPerGW=(DecArray '10.00,10.00,10.55,10.80,10.99,11.17,11.22,11.40,11.46,11.52')
        EbitdaRatio=(DecArray '0.42,0.45,0.48,0.50,0.51,0.51,0.50,0.49,0.48,0.48')
        DaRatio=(DecArray '0.55,0.52,0.48,0.44,0.41,0.38,0.36,0.35,0.35,0.35')
        InterestRate=(DecArray '0.085,0.090,0.095,0.100,0.100,0.100,0.095,0.090,0.085,0.080')
        Fy27Capex=(Dec '24'); CapexP2P7=(DecArray '28,30,28,25,22,20')
        WcP1P7=(DecArray '-2,1.5,2,1.5,1,0.5,0.2'); TerminalNwcRatio=(Dec '0')
        OtherRatio=(DecArray '0.040,0.020,0.018,0.016,0.014,0.012,0.010,0.009,0.008,0.008')
    },
    [pscustomobject]@{
        ID='O4'; Probability=(Dec '0.14'); Modeled=(Dec '0'); ExistingNoBorrow=(Dec '0')
        ActiveGW=(DecArray '2.40,2.80,2.95,3.05,3.15,3.25,3.35,3.45,3.55,3.65')
        RevPerGW=(DecArray '10.40,9.29,8.47,8.20,8.25,8.31,8.36,8.41,8.45,8.55')
        EbitdaRatio=(DecArray '0.50,0.45,0.40,0.36,0.35,0.36,0.37,0.38,0.38,0.38')
        DaRatio=(DecArray '0.45,0.43,0.42,0.39,0.36,0.33,0.31,0.29,0.28,0.28')
        InterestRate=(DecArray '0.085,0.090,0.095,0.095,0.090,0.085,0.080,0.075,0.070,0.070')
        Fy27Capex=(Dec '20'); CapexP2P7=(DecArray '22,16,11,9,8,7')
        WcP1P7=(DecArray '-5,3,3,2,1,0.5,0.2'); TerminalNwcRatio=(Dec '-0.05')
        OtherRatio=(DecArray '0.040,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005,0.005')
    }
)

function Get-TaxAndNol {
    param([decimal]$Pretax, [decimal]$Nol)
    [decimal]$tax = 0
    [decimal]$endingNol = $Nol
    if ($Pretax -gt 0) {
        [decimal]$offset = Minimum $Nol ($Pretax * (Dec '0.80'))
        $tax = ($Pretax - $offset) * $TaxRate
        $endingNol = $Nol - $offset
    }
    return [pscustomobject]@{ Tax=$tax; Nol=$endingNol }
}

function Get-OperatingInputs {
    param($Outcome)
    [decimal[]]$revenue = @(0) * 10
    [decimal[]]$daRatio = @($Outcome.DaRatio)
    [decimal[]]$capex = @(0) * 10
    [decimal[]]$wc = @(0) * 10
    [decimal]$fy27Revenue = $Outcome.ActiveGW[0] * $Outcome.RevPerGW[0]
    $revenue[0] = $Q4RevenueMid * $StubQ4Share + $fy27Revenue * $Fy2027Share
    1..9 | ForEach-Object { $revenue[$_] = $Outcome.ActiveGW[$_] * $Outcome.RevPerGW[$_] }
    [decimal]$p1Da = $Q3QuarterDa * $StubQ4Share + ($fy27Revenue * $daRatio[0]) * $Fy2027Share
    $daRatio[0] = $p1Da / $revenue[0]
    $capex[0] = $Q4CapexMid * $StubQ4Share + $Outcome.Fy27Capex * $Fy2027Share
    1..6 | ForEach-Object { $capex[$_] = $Outcome.CapexP2P7[$_ - 1] }
    0..6 | ForEach-Object { $wc[$_] = $Outcome.WcP1P7[$_] }
    7..9 | ForEach-Object { $wc[$_] = $Outcome.TerminalNwcRatio * ($revenue[$_] - $revenue[$_ - 1]) }
    [decimal]$terminalEbit = $revenue[9] * ($Outcome.EbitdaRatio[9] - $daRatio[9])
    [decimal]$terminalNopat = $(if ($terminalEbit -gt 0) { $terminalEbit * ((Dec '1') - $TaxRate) } else { Dec '0' })
    [decimal]$terminalNetInvestment = $terminalNopat * $G / $R
    [decimal]$terminalDa = $revenue[9] * $daRatio[9]
    [decimal]$terminalOther = $revenue[9] * $Outcome.OtherRatio[9]
    [decimal]$targetCapex = $terminalDa + $terminalNetInvestment - $wc[9] - $terminalOther
    [decimal]$ratio7 = $capex[6] / $revenue[6]
    [decimal]$ratio10 = $targetCapex / $revenue[9]
    7..9 | ForEach-Object {
        [decimal]$step = [decimal]($_ - 6) / (Dec '3')
        [decimal]$ratio = $ratio7 + ($ratio10 - $ratio7) * $step
        $capex[$_] = $revenue[$_] * $ratio
    }
    return [pscustomobject]@{ Revenue=$revenue; DaRatio=$daRatio; Capex=$capex; Wc=$wc }
}

function Get-TerminalPresentValue {
    param(
        [decimal]$Revenue10, [decimal]$EbitdaRatio10, [decimal]$DaRatio10,
        [decimal]$Debt10, [decimal]$Nol10, [decimal]$InterestRate,
        [decimal]$DiscountFactor10, [bool]$AllowNetBorrowing
    )
    [decimal]$revenue = $Revenue10
    [decimal]$debt = $Debt10
    [decimal]$nol = $Nol10
    [decimal]$terminalFactor = 1
    [decimal]$pvAtYear10 = 0
    [decimal]$lastOwnerCash = 0
    for ($k = 1; $k -le 400; $k++) {
        $revenue = $revenue * ((Dec '1') + $G)
        [decimal]$ebit = $revenue * ($EbitdaRatio10 - $DaRatio10)
        [decimal]$interest = $debt * $InterestRate
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxAndNol -Pretax $pretax -Nol $nol
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax - $taxResult.Tax
        [decimal]$nopat = $(if ($ebit -gt 0) { $ebit * ((Dec '1') - $TaxRate) } else { Dec '0' })
        [decimal]$netInvestment = $nopat * $G / $R
        [decimal]$netBorrowing = $(if ($AllowNetBorrowing) { $L * $netInvestment } else { Dec '0' })
        $lastOwnerCash = $netIncome - $netInvestment + $netBorrowing
        $debt = $debt + $netBorrowing
        $terminalFactor = $terminalFactor * ((Dec '1') + $R)
        $pvAtYear10 = $pvAtYear10 + $lastOwnerCash / $terminalFactor
    }
    [decimal]$tailAt400 = ($lastOwnerCash * ((Dec '1') + $G)) / ($R - $G)
    $pvAtYear10 = $pvAtYear10 + $tailAt400 / $terminalFactor
    return $pvAtYear10 / $DiscountFactor10
}

function Recompute-Outcome {
    param($Outcome, [bool]$AllowNetBorrowing)
    $inputs = Get-OperatingInputs $Outcome
    [decimal]$debt = $OpeningDebt
    [decimal]$nol = $OpeningFederalNol
    [decimal]$discountFactor = 1
    [decimal]$pvOwnerCash = 0
    [decimal]$investedCapital = $OpeningInvestedCapital
    [decimal]$maxBalanceError = 0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = $inputs.Revenue[$i]
        [decimal]$da = $revenue * $inputs.DaRatio[$i]
        [decimal]$ebit = $revenue * ($Outcome.EbitdaRatio[$i] - $inputs.DaRatio[$i])
        [decimal]$interest = $debt * $Outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxAndNol -Pretax $pretax -Nol $nol
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax - $taxResult.Tax
        [decimal]$other = $revenue * $Outcome.OtherRatio[$i]
        [decimal]$netInvestment = $inputs.Capex[$i] - $da + $inputs.Wc[$i] + $other
        [decimal]$netBorrowing = $(if ($AllowNetBorrowing) { $L * $netInvestment } else { Dec '0' })
        [decimal]$ownerCash = $netIncome - $netInvestment + $netBorrowing
        $investedCapital = $investedCapital + $netInvestment
        $debt = $debt + $netBorrowing
        [decimal]$endingBookEquity = $investedCapital - $debt
        [decimal]$balanceError = $investedCapital - $debt - $endingBookEquity
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }
        $discountFactor = $discountFactor * ((Dec '1') + $R)
        $pvOwnerCash = $pvOwnerCash + $ownerCash / $discountFactor
    }

    [decimal]$revenue11 = $inputs.Revenue[9] * ((Dec '1') + $G)
    [decimal]$ebit11 = $revenue11 * ($Outcome.EbitdaRatio[9] - $inputs.DaRatio[9])
    [decimal]$interest11 = $debt * $Outcome.InterestRate[9]
    [decimal]$pretax11 = $ebit11 - $interest11
    $tax11Result = Get-TaxAndNol -Pretax $pretax11 -Nol $nol
    [decimal]$netIncome11 = $pretax11 - $tax11Result.Tax
    [decimal]$nopat11 = $(if ($ebit11 -gt 0) { $ebit11 * ((Dec '1') - $TaxRate) } else { Dec '0' })
    [decimal]$netInvestment11 = $nopat11 * $G / $R
    [decimal]$netBorrowing11 = $(if ($AllowNetBorrowing) { $L * $netInvestment11 } else { Dec '0' })
    [decimal]$originalTerminalOwnerCash = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$originalTerminalPv = ($originalTerminalOwnerCash / ($R - $G)) / $discountFactor
    [decimal]$correctedTerminalPv = Get-TerminalPresentValue `
        -Revenue10 $inputs.Revenue[9] -EbitdaRatio10 $Outcome.EbitdaRatio[9] -DaRatio10 $inputs.DaRatio[9] `
        -Debt10 $debt -Nol10 $nol -InterestRate $Outcome.InterestRate[9] `
        -DiscountFactor10 $discountFactor -AllowNetBorrowing $AllowNetBorrowing
    [decimal]$originalUnfloored = ($pvOwnerCash + $originalTerminalPv + $ExcessAssets) / $Shares
    [decimal]$correctedUnfloored = ($pvOwnerCash + $correctedTerminalPv + $ExcessAssets) / $Shares
    [decimal]$correctedFloored = $(if ($correctedUnfloored -gt 0) { $correctedUnfloored } else { Dec '0' })
    return [pscustomobject]@{
        ID=$Outcome.ID; OriginalUnfloored=$originalUnfloored; CorrectedUnfloored=$correctedUnfloored
        CorrectedFloored=$correctedFloored; OriginalTerminalPv=$originalTerminalPv
        CorrectedTerminalPv=$correctedTerminalPv; EndingDebt=$debt; MaxBalanceError=$maxBalanceError
    }
}

Write-Output ('Known decimal test: 100 / 4 = {0}' -f ((Dec '100') / (Dec '4')))
Write-Output ('r = {0:P6}; L = {1:P6}; probability total = {2:N9}' -f $R, $L, (($Outcomes | Measure-Object -Property Probability -Sum).Sum + (Dec '0.09')))

# Reproduce and correct the research TTM working-capital classification.
[decimal]$Fy25WcIncludingLeases = Dec '0.632'
[decimal]$NineM26WcIncludingLeases = Dec '1.623'
[decimal]$NineM25WcIncludingLeases = Dec '-0.215'
[decimal]$Fy25LeaseLiabilityCash = Dec '-0.262'
[decimal]$NineM26LeaseLiabilityCash = Dec '-0.295'
[decimal]$NineM25LeaseLiabilityCash = Dec '-0.181'
[decimal]$TtmWcIncludingLeases = $Fy25WcIncludingLeases + $NineM26WcIncludingLeases - $NineM25WcIncludingLeases
[decimal]$TtmWcExcludingLeases = ($Fy25WcIncludingLeases - $Fy25LeaseLiabilityCash) + ($NineM26WcIncludingLeases - $NineM26LeaseLiabilityCash) - ($NineM25WcIncludingLeases - $NineM25LeaseLiabilityCash)
Write-Output ('TTM WC cash source, reported bridge = {0:N3}; corrected ex lease liabilities = {1:N3}; correction = {2:N3}' -f $TtmWcIncludingLeases, $TtmWcExcludingLeases, ($TtmWcExcludingLeases-$TtmWcIncludingLeases))
[decimal]$OwnerCashBeforeBorrowCorrected = (Dec '-2.527') + (Dec '5.250') - (Dec '27.618') + $TtmWcExcludingLeases - (Dec '1.210')
[decimal]$OwnerCashAfterBorrowCorrected = $OwnerCashBeforeBorrowCorrected + (Dec '23.377')
Write-Output ('Corrected TTM owner cash before borrowing={0:N3}; after borrowing={1:N3}' -f $OwnerCashBeforeBorrowCorrected, $OwnerCashAfterBorrowCorrected)

$AnnualWc = @(
    [pscustomobject]@{ Year=2022; Revenue=(Dec '0.015830'); OriginalSource=(Dec '0.007905'); LeaseCash=(Dec '0') },
    [pscustomobject]@{ Year=2023; Revenue=(Dec '0.228943'); OriginalSource=(Dec '1.700697'); LeaseCash=(Dec '-0.009302') },
    [pscustomobject]@{ Year=2024; Revenue=(Dec '1.915426'); OriginalSource=(Dec '1.677884'); LeaseCash=(Dec '-0.087611') },
    [pscustomobject]@{ Year=2025; Revenue=(Dec '5.131'); OriginalSource=(Dec '0.632'); LeaseCash=(Dec '-0.262') }
)
foreach ($year in $AnnualWc) {
    [decimal]$correctedSource = $year.OriginalSource - $year.LeaseCash
    Write-Output ('WC history {0}: original investment/revenue={1:P1}; corrected ex leases={2:P1}' -f $year.Year, (-$year.OriginalSource/$year.Revenue), (-$correctedSource/$year.Revenue))
}

[decimal]$weightedOriginal = 0
[decimal]$weightedCorrected = 0
foreach ($outcome in $Outcomes) {
    $base = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true
    $noBorrow = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $false
    [decimal]$reproducedFloored = $(if ($base.OriginalUnfloored -gt 0) { $base.OriginalUnfloored } else { Dec '0' })
    $weightedOriginal += $outcome.Probability * $reproducedFloored
    $weightedCorrected += $outcome.Probability * $base.CorrectedFloored
    Write-Output ('{0} modeled={1:N2}; reproduced={2:N2}; corrected={3:N2} (unfloored {4:N2}); terminal PV {5:N3}->{6:N3}; published no-borrow={7:N2}; debt-path-only no-borrow unfloored={8:N2}; fully corrected no-borrow={9:N2} (unfloored {10:N2}); balance error={11}' -f `
        $outcome.ID, $outcome.Modeled, $reproducedFloored, $base.CorrectedFloored, $base.CorrectedUnfloored, `
        $base.OriginalTerminalPv, $base.CorrectedTerminalPv, $outcome.ExistingNoBorrow, $noBorrow.OriginalUnfloored, $noBorrow.CorrectedFloored, $noBorrow.CorrectedUnfloored, $base.MaxBalanceError)
}
Write-Output ('Weighted original={0:N2}; weighted corrected={1:N2}; change={2:N2}' -f $weightedOriginal, $weightedCorrected, ($weightedCorrected-$weightedOriginal))
[decimal]$O5Unfloored = ($ExcessAssets - (Dec '4')/((Dec '1')+$R) - (Dec '2')/(((Dec '1')+$R)*((Dec '1')+$R))) / $Shares
Write-Output ('O5 independently recomputed unfloored={0:N2}; floored=0.00' -f $O5Unfloored)

# Classification test: include the filed $0.649bn finance-lease liability in debt
# and invested capital, leaving operating-lease liabilities in operations.
$OpeningDebt = Dec '47.522'
$OpeningInvestedCapital = $OpeningDebt + $OpeningEquity - $ExcessAssets
$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$weightedFinanceLease = 0
Write-Output ('Finance-lease debt test: opening debt={0:N3}; invested capital={1:N3}; L={2:P6}' -f $OpeningDebt, $OpeningInvestedCapital, $L)
foreach ($outcome in $Outcomes) {
    $leaseCase = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true
    $leaseNoBorrow = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $false
    $weightedFinanceLease += $outcome.Probability * $leaseCase.CorrectedFloored
    Write-Output ('Finance-lease debt {0}: corrected={1:N2} (unfloored {2:N2}); no-borrow={3:N2} (unfloored {4:N2})' -f $outcome.ID, $leaseCase.CorrectedFloored, $leaseCase.CorrectedUnfloored, $leaseNoBorrow.CorrectedFloored, $leaseNoBorrow.CorrectedUnfloored)
}
Write-Output ('Finance-lease debt weighted={0:N2}' -f $weightedFinanceLease)

# Period-1 CapEx correction.  The model subtracted 9M cash PP&E purchases
# ($23.558bn) from management's FY CapEx midpoint ($38.0bn).  Management's
# presentation defines that CapEx measure and reports 9M CapEx of $30.650bn.
# On the model's stated half-quarter timing convention, future Q4 CapEx is
# 0.5 * ($38.0bn - $30.650bn) = $3.675bn.
$Q4CapexMid = (Dec '38.000') - (Dec '30.650')
[decimal]$weightedCapexCorrected = 0
Write-Output ('CapEx-definition correction: full-Q4 amount={0:N3}; post-valuation half={1:N3}; prior post-valuation half={2:N3}' -f $Q4CapexMid, ($Q4CapexMid*$StubQ4Share), ((Dec '14.442')*$StubQ4Share))
foreach ($outcome in $Outcomes) {
    $capexCase = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true
    $capexNoBorrow = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $false
    $weightedCapexCorrected += $outcome.Probability * $capexCase.CorrectedFloored
    Write-Output ('All corrections {0}: value={1:N2} (unfloored {2:N2}); no-borrow={3:N2} (unfloored {4:N2}); terminal PV={5:N3}' -f $outcome.ID, $capexCase.CorrectedFloored, $capexCase.CorrectedUnfloored, $capexNoBorrow.CorrectedFloored, $capexNoBorrow.CorrectedUnfloored, $capexCase.CorrectedTerminalPv)
}
Write-Output ('All-corrections weighted={0:N2}; versus original={1:N2}' -f $weightedCapexCorrected, ($weightedCapexCorrected-$weightedOriginal))

Write-Output 'Corrected period-1 checks:'
foreach ($outcome in $Outcomes) {
    $inputs = Get-OperatingInputs $outcome
    [decimal]$p1Revenue = $inputs.Revenue[0]
    [decimal]$p1Da = $p1Revenue * $inputs.DaRatio[0]
    [decimal]$p1Ebit = $p1Revenue * ($outcome.EbitdaRatio[0] - $inputs.DaRatio[0])
    [decimal]$p1Interest = $OpeningDebt * $outcome.InterestRate[0]
    $p1TaxResult = Get-TaxAndNol -Pretax ($p1Ebit-$p1Interest) -Nol $OpeningFederalNol
    Write-Output ('{0}: revenue={1:N6}; EBITDA margin={2:P2}; capex={3:N6}; D&A={4:N6}; tax={5:N6}; interest={6:N6}' -f $outcome.ID, $p1Revenue, $outcome.EbitdaRatio[0], $inputs.Capex[0], $p1Da, $p1TaxResult.Tax, $p1Interest)
}

# Isolate the published zero-net-borrowing sensitivity error: cash owner flow
# omits borrowing, but debt and interest incorrectly continue to grow as though
# borrowing occurred.  All other corrections are held fixed.
function Get-BuggedNoBorrowValue {
    param($Outcome)
    $inputs = Get-OperatingInputs $Outcome
    [decimal]$debt = $OpeningDebt; [decimal]$nol = $OpeningFederalNol
    [decimal]$df = 1; [decimal]$pv = 0
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$rev=$inputs.Revenue[$i]; [decimal]$da=$rev*$inputs.DaRatio[$i]
        [decimal]$ebit=$rev*($Outcome.EbitdaRatio[$i]-$inputs.DaRatio[$i])
        $taxResult=Get-TaxAndNol -Pretax ($ebit-$debt*$Outcome.InterestRate[$i]) -Nol $nol; $nol=$taxResult.Nol
        [decimal]$ni=$ebit-$debt*$Outcome.InterestRate[$i]-$taxResult.Tax
        [decimal]$netInv=$inputs.Capex[$i]-$da+$inputs.Wc[$i]+$rev*$Outcome.OtherRatio[$i]
        $debt += $L*$netInv
        $df *= ((Dec '1')+$R); $pv += ($ni-$netInv)/$df
    }
    [decimal]$revT=$inputs.Revenue[9]; [decimal]$factor=1; [decimal]$terminalAt10=0; [decimal]$last=0
    for ($k=1; $k -le 400; $k++) {
        $revT*=((Dec '1')+$G)
        [decimal]$ebitT=$revT*($Outcome.EbitdaRatio[9]-$inputs.DaRatio[9])
        $taxResult=Get-TaxAndNol -Pretax ($ebitT-$debt*$Outcome.InterestRate[9]) -Nol $nol; $nol=$taxResult.Nol
        [decimal]$niT=$ebitT-$debt*$Outcome.InterestRate[9]-$taxResult.Tax
        [decimal]$nopatT=$(if($ebitT -gt 0){$ebitT*((Dec '1')-$TaxRate)}else{Dec '0'})
        [decimal]$netInvT=$nopatT*$G/$R
        $last=$niT-$netInvT; $debt += $L*$netInvT
        $factor*=((Dec '1')+$R); $terminalAt10 += $last/$factor
    }
    $terminalAt10 += ($last*((Dec '1')+$G)/($R-$G))/$factor
    [decimal]$unfloored=($pv+$terminalAt10/$df+$ExcessAssets)/$Shares
    return [pscustomobject]@{Unfloored=$unfloored; Floored=$(if($unfloored -gt 0){$unfloored}else{Dec '0'})}
}
Write-Output 'Zero-borrowing debt-roll error isolated at corrected inputs:'
foreach ($outcome in $Outcomes) {
    $bug=Get-BuggedNoBorrowValue $outcome
    $fixed=Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $false
    Write-Output ('{0}: bugged={1:N2} (unfloored {2:N2}); fixed={3:N2} (unfloored {4:N2}); signed floor effect={5:N2}' -f $outcome.ID,$bug.Floored,$bug.Unfloored,$fixed.CorrectedFloored,$fixed.CorrectedUnfloored,($fixed.CorrectedFloored-$bug.Floored))
}
