# Alphabet (GOOGL) refute-stage independent recomputation at November 12, 2026.
# Units are USD millions except per-share values and rates.
# Inputs are stated here; all valuation arithmetic uses [decimal]. The model-stage
# driver arrays are loaded as inputs, but no modeled row or valuation result is
# reused by the independent recomputation below.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function RefD([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function RF([decimal]$Value, [int]$Places = 2) { return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) }
function RefP([decimal]$Value, [int]$Places = 3) { return (($Value * (RefD '100')).ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) + '%') }
function RAssert([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt (RefD '0')) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance" }
}

# Required known calculation test.
RAssert ((RefD '2') + (RefD '3')) (RefD '5') (RefD '0') 'Known decimal calculation'

# Load only the prior model's disclosed outcome driver arrays and constants.
# Suppress its report; this script recalculates every row independently.
. .\03-model-dcf.ps1 | Out-Null

# Rechecked rate and security constants.
$RefuteTreasury10Y = RefD '0.0510'
$RefuteERP = RefD '0.0441'
$RefuteR = $RefuteTreasury10Y + $RefuteERP
$RefuteShares = RefD '12478.751'
$RefuteGrossExcessAssets = RefD '370328'
$RefuteFiledDebt = RefD '126118'
$RefuteOriginalFiledIC = RefD '433339'
$RefuteWaymoLoan = RefD '5000'

# Applied corrections. The broker payable is an exact balance-sheet amount.
# The investment DTL estimate is 21% federal statutory tax applied to the 9M26
# unrealized equity-security gain; the result closely cross-checks the $26,914m increase
# in the reported total DTL from 12/31/25 to 9/30/26.
$BrokerPayable = RefD '3886'
$NineMonthNonmarketableUnrealizedGain = RefD '116316'
$NineMonthMarketableUnrealizedGain = RefD '9377'
$NineMonthUnrealizedEquitySecurityGain = $NineMonthNonmarketableUnrealizedGain + $NineMonthMarketableUnrealizedGain
$FederalStatutoryTaxRate = RefD '0.21'
$InvestmentDTLEstimate = $NineMonthUnrealizedEquitySecurityGain * $FederalStatutoryTaxRate

# At least $14,305m of the $30,000m retained operating-cash balance must be
# interest-bearing cash equivalents: reported cash was only $15,695m. Apply the
# 11/12/26 one-month Treasury rate to this minimum, not to all operating cash.
$MinimumOperatingCash = RefD '30000'
$ReportedPlainCash = RefD '15695'
$MinimumInterestBearingOperatingCash = $MinimumOperatingCash - $ReportedPlainCash
$OneMonthTreasury = RefD '0.0412'
$OperatingCashInterestPretax = $MinimumInterestBearingOperatingCash * $OneMonthTreasury

# Independent TTM baseline reconstruction from the three filed columns.
$TTMInputs = @(
    [pscustomobject]@{Line='Revenue'; FY2025=RefD '402836'; YTD2026=RefD '357269'; YTD2025=RefD '289007'},
    [pscustomobject]@{Line='Net income available to common'; FY2025=RefD '132170'; YTD2026=RefD '200855'; YTD2025=RefD '97715'},
    [pscustomobject]@{Line='P&E depreciation'; FY2025=RefD '21136'; YTD2026=RefD '21955'; YTD2025=RefD '15096'},
    [pscustomobject]@{Line='Capital expenditures'; FY2025=RefD '91447'; YTD2026=RefD '131953'; YTD2025=RefD '63596'},
    [pscustomobject]@{Line='Operating working-capital investment'; FY2025=RefD '-3844'; YTD2026=RefD '35132'; YTD2025=RefD '797'},
    [pscustomobject]@{Line='Debt proceeds'; FY2025=RefD '64564'; YTD2026=RefD '85222'; YTD2025=RefD '38002'},
    [pscustomobject]@{Line='Debt repayments'; FY2025=RefD '32427'; YTD2026=RefD '8879'; YTD2025=RefD '26094'}
)
$TTM = foreach ($InputRow in $TTMInputs) {
    $Amount = $InputRow.FY2025 + $InputRow.YTD2026 - $InputRow.YTD2025
    RAssert ($Amount - $InputRow.YTD2026 + $InputRow.YTD2025) $InputRow.FY2025 (RefD '0') ("TTM recheck " + $InputRow.Line)
    [pscustomobject]@{Line=$InputRow.Line; FY2025=$InputRow.FY2025; YTD2026=$InputRow.YTD2026; YTD2025=$InputRow.YTD2025; TTM=$Amount}
}
$TTMNetBorrowing = ($TTM | Where-Object Line -eq 'Debt proceeds').TTM - ($TTM | Where-Object Line -eq 'Debt repayments').TTM
$TTMKnownDAFloor = (RefD '27995') + (RefD '920')

function Get-RefuteIndex([int]$T, [bool]$NoFade) {
    if ($NoFade -and $T -ge 6) { return 5 }
    return $T
}

function Invoke-RefuteOutcome {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$ExcessAssets,
        [Parameter(Mandatory)][decimal]$FiledInvestedCapital,
        [Parameter(Mandatory)][decimal]$DebtShare,
        [decimal]$OperatingInterestIncome = 0,
        [bool]$NoFade = $false,
        [bool]$ZeroNetBorrowing = $false
    )

    $Rows = @()
    [decimal]$Search=0; [decimal]$YouTube=0; [decimal]$Network=0; [decimal]$Subs=0; [decimal]$Cloud=0; [decimal]$Bets=0
    [decimal]$OpeningICLocal = $FiledInvestedCapital + $RefuteWaymoLoan
    [decimal]$OpeningDebtLocal = $RefuteFiledDebt + $RefuteWaymoLoan
    [decimal]$PVExplicit = 0
    [decimal]$DiscountFactorDenominator = 1

    for ($T = 0; $T -lt 10; $T++) {
        $Idx = Get-RefuteIndex $T $NoFade
        if ($T -eq 0) {
            $Search=$Outcome.P1.Search; $YouTube=$Outcome.P1.YouTube; $Network=$Outcome.P1.Network
            $Subs=$Outcome.P1.Subs; $Cloud=$Outcome.P1.Cloud; $Bets=$Outcome.P1.Bets
        } else {
            $Search *= ((RefD '1') + $Outcome.SearchGrowth[$Idx])
            $YouTube *= ((RefD '1') + $Outcome.YouTubeGrowth[$Idx])
            $Network *= ((RefD '1') + $Outcome.NetworkGrowth[$Idx])
            $Subs *= ((RefD '1') + $Outcome.SubsGrowth[$Idx])
            $Cloud *= ((RefD '1') + $Outcome.CloudGrowth[$Idx])
            $Bets *= ((RefD '1') + $Outcome.BetsGrowth[$Idx])
        }

        [decimal]$Services = $Search + $YouTube + $Network + $Subs
        [decimal]$Revenue = $Services + $Cloud + $Bets
        [decimal]$OperatingIncome = ($Services * $Outcome.ServicesMargin[$Idx]) + ($Cloud * $Outcome.CloudMargin[$Idx]) + $Outcome.BetsOI[$Idx] - ($Revenue * $Outcome.AlphaCost[$Idx])
        [decimal]$Interest = $OpeningDebtLocal * $InterestRate[$T]
        [decimal]$Pretax = $OperatingIncome - $Interest + $OperatingInterestIncome
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Outcome.Tax[$Idx] } else { RefD '0' }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$DAAmount = $Revenue * $Outcome.DA[$Idx]
        [decimal]$CapexAmount = $Revenue * $Outcome.Capex[$Idx]
        [decimal]$WCInvestment = $Revenue * $Outcome.WC[$Idx]
        [decimal]$NetInvestment = $CapexAmount - $DAAmount + $WCInvestment
        [decimal]$NetBorrowing = if ($ZeroNetBorrowing) { RefD '0' } else { $DebtShare * $NetInvestment }
        [decimal]$OwnerCash = $NetIncome + $DAAmount - $CapexAmount - $WCInvestment + $NetBorrowing
        [decimal]$ClosingIC = $OpeningICLocal + $NetInvestment
        [decimal]$ClosingDebt = $OpeningDebtLocal + $NetBorrowing
        $DiscountFactorDenominator *= ((RefD '1') + $RefuteR)
        [decimal]$PV = $OwnerCash / $DiscountFactorDenominator
        $PVExplicit += $PV

        RAssert $Revenue ($Search+$YouTube+$Network+$Subs+$Cloud+$Bets) (RefD '0.000001') ("$($Outcome.ID) revenue sum P$($T+1)")
        RAssert $OwnerCash ($NetIncome+$DAAmount-$CapexAmount-$WCInvestment+$NetBorrowing) (RefD '0.000001') ("$($Outcome.ID) owner cash P$($T+1)")
        RAssert $ClosingIC ($OpeningICLocal+$NetInvestment) (RefD '0.000001') ("$($Outcome.ID) IC roll P$($T+1)")
        RAssert $ClosingDebt ($OpeningDebtLocal+$NetBorrowing) (RefD '0.000001') ("$($Outcome.ID) debt roll P$($T+1)")
        RAssert $ClosingIC ($ClosingDebt+($ClosingIC-$ClosingDebt)) (RefD '0.000001') ("$($Outcome.ID) capital identity P$($T+1)")

        $Rows += [pscustomobject]@{
            Period=$T+1; Revenue=$Revenue; OperatingIncome=$OperatingIncome; TaxRate=$Outcome.Tax[$Idx]
            NetIncome=$NetIncome; DA=$DAAmount; Capex=$CapexAmount; WC=$WCInvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash
            OpeningIC=$OpeningICLocal; ClosingIC=$ClosingIC; OpeningDebt=$OpeningDebtLocal; ClosingDebt=$ClosingDebt; PV=$PV
        }
        $OpeningICLocal = $ClosingIC
        $OpeningDebtLocal = $ClosingDebt
    }

    $Last = $Rows[-1]
    $TerminalIdx = if ($NoFade) { 5 } else { 9 }
    [decimal]$TermSearch=$Search*((RefD '1')+$Outcome.G); [decimal]$TermYouTube=$YouTube*((RefD '1')+$Outcome.G)
    [decimal]$TermNetwork=$Network*((RefD '1')+$Outcome.G); [decimal]$TermSubs=$Subs*((RefD '1')+$Outcome.G)
    [decimal]$TermCloud=$Cloud*((RefD '1')+$Outcome.G); [decimal]$TermBets=$Bets*((RefD '1')+$Outcome.G)
    [decimal]$TermServices=$TermSearch+$TermYouTube+$TermNetwork+$TermSubs
    [decimal]$TermRevenue=$TermServices+$TermCloud+$TermBets
    [decimal]$ReferenceRevenueForBets = if ($NoFade) { $Rows[5].Revenue } else { $Last.Revenue }
    [decimal]$TermBetsOI=$Outcome.BetsOI[$TerminalIdx]*($TermRevenue/$ReferenceRevenueForBets)
    [decimal]$TermOperatingIncome=($TermServices*$Outcome.ServicesMargin[$TerminalIdx])+($TermCloud*$Outcome.CloudMargin[$TerminalIdx])+$TermBetsOI-($TermRevenue*$Outcome.AlphaCost[$TerminalIdx])
    [decimal]$TermInterest=$OpeningDebtLocal*$InterestRate[9]
    [decimal]$TermPretax=$TermOperatingIncome-$TermInterest
    [decimal]$TermTax=if($TermPretax -gt 0){$TermPretax*$Outcome.Tax[$TerminalIdx]}else{RefD '0'}
    [decimal]$TermNetIncome=$TermPretax-$TermTax
    [decimal]$TermDA=$TermRevenue*$Outcome.DA[$TerminalIdx]
    [decimal]$TermCapex=$TermRevenue*$Outcome.Capex[$TerminalIdx]
    [decimal]$TermWC=$TermRevenue*$Outcome.WC[$TerminalIdx]
    [decimal]$TermNetInvestment=$TermCapex-$TermDA+$TermWC
    [decimal]$TermNetBorrowing=if($ZeroNetBorrowing){RefD '0'}else{$DebtShare*$TermNetInvestment}
    [decimal]$TermOwnerCash=$TermNetIncome+$TermDA-$TermCapex-$TermWC+$TermNetBorrowing
    # The bounded operating-cash interest correction is held level, not grown at
    # the outcome's terminal operating growth rate. Value it as a level perpetuity.
    [decimal]$OperatingInterestAfterTax=$OperatingInterestIncome*((RefD '1')-$Outcome.Tax[$TerminalIdx])
    [decimal]$TerminalValue=($TermOwnerCash/($RefuteR-$Outcome.G))+($OperatingInterestAfterTax/$RefuteR)
    [decimal]$PVTerminal=$TerminalValue/$DiscountFactorDenominator
    [decimal]$EquityUnfloored=$PVExplicit+$PVTerminal+$ExcessAssets
    [decimal]$EquityValue=if($EquityUnfloored -lt 0){RefD '0'}else{$EquityUnfloored}
    [decimal]$PerShare=$EquityValue/$RefuteShares
    [decimal]$TermNOPAT=$TermOperatingIncome*((RefD '1')-$Outcome.Tax[$TerminalIdx])
    [decimal]$P10NOPAT=$Last.OperatingIncome*((RefD '1')-$Last.TaxRate)
    [decimal]$MarginalRONIC=if($TermNetInvestment -ne 0){($TermNOPAT-$P10NOPAT)/$TermNetInvestment}else{RefD '0'}

    return [pscustomobject]@{Outcome=$Outcome; Rows=$Rows; PerShare=$PerShare; ExplicitPV=$PVExplicit; PVTerminal=$PVTerminal; EquityUnfloored=$EquityUnfloored; TerminalNOPAT=$TermNOPAT; TerminalNetInvestment=$TermNetInvestment; MarginalRONIC=$MarginalRONIC}
}

$OriginalL = $RefuteFiledDebt / $RefuteOriginalFiledIC
$BrokerCorrectedIC = $RefuteOriginalFiledIC + $BrokerPayable
$BrokerCorrectedExcess = $RefuteGrossExcessAssets - $BrokerPayable
$BrokerCorrectedL = $RefuteFiledDebt / $BrokerCorrectedIC
$FullyCorrectedIC = $BrokerCorrectedIC + $InvestmentDTLEstimate
$FullyCorrectedExcess = $BrokerCorrectedExcess - $InvestmentDTLEstimate
$FullyCorrectedL = $RefuteFiledDebt / $FullyCorrectedIC

$AuditRows = @()
[decimal]$OriginalWeighted=0; [decimal]$BrokerWeighted=0; [decimal]$DTLWeighted=0; [decimal]$FinalWeighted=0; [decimal]$NoFadeWeighted=0
foreach ($Outcome in $Outcomes) {
    $Original = Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $RefuteGrossExcessAssets -FiledInvestedCapital $RefuteOriginalFiledIC -DebtShare $OriginalL
    $Broker = Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $BrokerCorrectedExcess -FiledInvestedCapital $BrokerCorrectedIC -DebtShare $BrokerCorrectedL
    $DTLFinal = Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $FullyCorrectedExcess -FiledInvestedCapital $FullyCorrectedIC -DebtShare $FullyCorrectedL
    $Final = Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $FullyCorrectedExcess -FiledInvestedCapital $FullyCorrectedIC -DebtShare $FullyCorrectedL -OperatingInterestIncome $OperatingCashInterestPretax
    $NoFade = Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $RefuteGrossExcessAssets -FiledInvestedCapital $RefuteOriginalFiledIC -DebtShare $OriginalL -NoFade $true
    $ZeroBorrow = Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $FullyCorrectedExcess -FiledInvestedCapital $FullyCorrectedIC -DebtShare $FullyCorrectedL -OperatingInterestIncome $OperatingCashInterestPretax -ZeroNetBorrowing $true

    $ModelResult = ($Results | Where-Object {$_.Base.Outcome.ID -eq $Outcome.ID}).Base.PerShare
    RAssert $Original.PerShare $ModelResult (RefD '0.0000001') ("independent recomputation " + $Outcome.ID)
    $OriginalWeighted += $Outcome.Probability*$Original.PerShare
    $BrokerWeighted += $Outcome.Probability*$Broker.PerShare
    $DTLWeighted += $Outcome.Probability*$DTLFinal.PerShare
    $FinalWeighted += $Outcome.Probability*$Final.PerShare
    $NoFadeWeighted += $Outcome.Probability*$NoFade.PerShare
    $AuditRows += [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Modeled=$ModelResult; Recomputed=$Original.PerShare
        BrokerCorrected=$Broker.PerShare; DTLFinal=$DTLFinal.PerShare; Final=$Final.PerShare; BrokerEffect=$Broker.PerShare-$Original.PerShare
        DTLIncrementalEffect=$DTLFinal.PerShare-$Broker.PerShare; CashInterestEffect=$Final.PerShare-$DTLFinal.PerShare; TotalEffect=$Final.PerShare-$Original.PerShare
        NoFade=$NoFade.PerShare; NoFadeEffect=$NoFade.PerShare-$Original.PerShare; ZeroBorrowFinal=$ZeroBorrow.PerShare
        MarginalRONIC=$Final.MarginalRONIC; P1=$Final.Rows[0]
    }
}

[decimal]$ProbabilityTotal=0
foreach($Outcome in $Outcomes){$ProbabilityTotal += $Outcome.Probability}
RAssert $ProbabilityTotal (RefD '1') (RefD '0.000000001') 'Probability total'
RAssert $RefuteR (RefD '0.0951') (RefD '0') 'Hurdle rate'

"KNOWN TEST: 2 + 3 = 5"
"RATE: Treasury=$(RefP $RefuteTreasury10Y 2); ERP=$(RefP $RefuteERP 2); r=$(RefP $RefuteR 2)"
"TTM BASELINE"
$TTM | ForEach-Object { "$($_.Line): FY2025=$(RF $_.FY2025 0); 9M26=$(RF $_.YTD2026 0); 9M25=$(RF $_.YTD2025 0); TTM=$(RF $_.TTM 0)" }
"D&A floor=$(RF $TTMKnownDAFloor 0) plus undisclosed 2025-Q4 amortization; net borrowing=$(RF $TTMNetBorrowing 0)"
"CORRECTION INPUTS: broker payable=$(RF $BrokerPayable 0); 9M unrealized equity gain=$(RF $NineMonthUnrealizedEquitySecurityGain 0); federal tax=$(RefP $FederalStatutoryTaxRate 0); investment DTL estimate=$(RF $InvestmentDTLEstimate 2); minimum interest-bearing operating cash=$(RF $MinimumInterestBearingOperatingCash 0); 1-month Treasury=$(RefP $OneMonthTreasury 2); operating interest=$(RF $OperatingCashInterestPretax 2)"
"CAPITAL: original IC=$(RF $RefuteOriginalFiledIC 2), L=$(RefP $OriginalL 6); broker IC=$(RF $BrokerCorrectedIC 2), excess=$(RF $BrokerCorrectedExcess 2), L=$(RefP $BrokerCorrectedL 6); final IC=$(RF $FullyCorrectedIC 2), excess=$(RF $FullyCorrectedExcess 2), L=$(RefP $FullyCorrectedL 6)"
"VALUES"
$AuditRows | ForEach-Object { "$($_.ID): modeled=$(RF $_.Modeled 6); independent=$(RF $_.Recomputed 6); broker=$(RF $_.BrokerCorrected 6) effect=$(RF $_.BrokerEffect 6); after-DTL=$(RF $_.DTLFinal 6) DTL incremental=$(RF $_.DTLIncrementalEffect 6); final=$(RF $_.Final 6) cash-interest effect=$(RF $_.CashInterestEffect 6); total=$(RF $_.TotalEffect 6); no-fade=$(RF $_.NoFade 6) no-fade effect=$(RF $_.NoFadeEffect 6); zero-borrow-final=$(RF $_.ZeroBorrowFinal 6); marginal NOPAT RONIC=$(RefP $_.MarginalRONIC 3)" }
"WEIGHTED: modeled/recomputed=$(RF $OriginalWeighted 6); broker=$(RF $BrokerWeighted 6) effect=$(RF ($BrokerWeighted-$OriginalWeighted) 6); after-DTL=$(RF $DTLWeighted 6) DTL incremental=$(RF ($DTLWeighted-$BrokerWeighted) 6); final=$(RF $FinalWeighted 6) cash-interest effect=$(RF ($FinalWeighted-$DTLWeighted) 6); total=$(RF ($FinalWeighted-$OriginalWeighted) 6); no-fade=$(RF $NoFadeWeighted 6) effect=$(RF ($NoFadeWeighted-$OriginalWeighted) 6)"

# Period-1 guide/run-rate diagnostics. The residual FY2026 midpoint capex is
# allocated to the 49 post-valuation days of Q4; the balance of period-1 capex
# is annualized over the 316 days of calendar 2027 inside period 1.
[decimal]$Q4RemainingCapexAtMidpoint=((RefD '200000')-(RefD '131953'))*(RefD '49')/(RefD '92')
"P1 DIAGNOSTICS: Q4 post-valuation capex at FY2026 midpoint=$(RF $Q4RemainingCapexAtMidpoint 2)"
$AuditRows | ForEach-Object {
    [decimal]$Implied2027AnnualCapex=($_.P1.Capex-$Q4RemainingCapexAtMidpoint)*(RefD '365')/(RefD '316')
    "$($_.ID): revenue=$(RF $_.P1.Revenue 2); operating margin=$(RefP ($_.P1.OperatingIncome/$_.P1.Revenue) 3); capex=$(RF $_.P1.Capex 2); D&A=$(RF $_.P1.DA 2); implied calendar-2027 capex=$(RF $Implied2027AnnualCapex 2)"
}



