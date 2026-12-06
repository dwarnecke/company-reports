# Aurora Innovation (AUR) - Stage 04 Refute
# Independent recomputation from the Stage 03 stated driver arrays.
# Currency: USD millions except per-mile pricing and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { $A } else { $B } }

# Required arithmetic test.
[decimal]$test = (D '2.5') * (D '4') + (D '1.25')
if ($test -ne (D '11.25')) { throw "Decimal arithmetic test failed: $test" }

# Import only the model's disclosed driver arrays and baseline constants. The
# valuation below is independently implemented and never calls Invoke-Model.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

# Reverified rate inputs and share alternatives.
[decimal]$treasury10YCorrect = D '0.0498'   # Treasury 2026-11-10, 10-year column
[decimal]$erpReverified = D '0.0441'        # Damodaran 2026-11-01, adjusted payout
[decimal]$rateCorrect = $treasury10YCorrect + $erpReverified
[decimal]$rateAsModeled = D '0.0930'
[decimal]$sharesAsModeled = D '2211.447857'
[decimal]$sharesWithoutOptions = D '2134.447857' # sensitivity only; not applied

# Independent TTM bridge recheck: FY25 + 9M26 - 9M25.
$ttm = [ordered]@{
    Revenue = (D '3') + (D '6') - (D '2')
    NetIncome = (D '-816') + (D '-727') - (D '-610')
    DandA = (D '30') + (D '18') - (D '17')
    Capex = (D '31') + (D '92') - (D '23')
    WorkingCapitalInvestment = (D '-58') + (D '0') - (D '-40')
    SBC = (D '188') + (D '160') - (D '140')
}
$ttmOwnerCash = $ttm.NetIncome + $ttm.DandA - $ttm.Capex - $ttm.WorkingCapitalInvestment

function Invoke-IndependentAudit {
    param(
        [pscustomobject]$Scenario,
        [decimal]$DiscountRate,
        [decimal]$ShareCount,
        [int]$HoldRatiosAfter = 0,
        [bool]$UseFederalCredits = $false
    )

    [decimal]$nol = D '2688'
    [decimal]$taxCredit = if ($UseFederalCredits) { D '248' } else { D '0' }
    [decimal]$nwc = D '-69'
    [decimal]$netPpe = D '189'
    [decimal]$otherNet = D '659'
    [decimal]$operatingCash = D '300'
    [decimal]$debt = D '0'
    [decimal]$previousRevenue = D '7'
    [decimal]$factor = D '1'
    [decimal]$pvExplicit = D '0'
    [decimal]$maxBalanceError = D '0'
    $rows = @()

    [decimal]$holdGm = 0; [decimal]$holdRdPct = 0; [decimal]$holdSgaPct = 0
    [decimal]$holdDaPct = 0; [decimal]$holdCapexPct = 0

    for ($i = 0; $i -lt 10; $i++) {
        [int]$t = $i + 1
        [decimal]$taas = $Scenario.TaaSTrucks[$i] * $Scenario.TaaSMiles[$i] * $Scenario.TaaSPrice[$i] / (D '1000000')
        [decimal]$daas = $Scenario.DaaSTrucks[$i] * $Scenario.DaaSMiles[$i] * $Scenario.DaaSPrice[$i] / (D '1000000')
        [decimal]$revenue = $taas + $daas
        [decimal]$gm = $Scenario.GrossMargin[$i]
        [decimal]$rd = $Scenario.RandD[$i]
        [decimal]$sga = $Scenario.SgAndA[$i]
        [decimal]$da = $Scenario.DandA[$i]
        [decimal]$capex = $Scenario.Capex[$i]
        [decimal]$otherReinvestment = $Scenario.OtherReinvestment[$i]

        if ($HoldRatiosAfter -gt 0 -and $t -eq $HoldRatiosAfter) {
            $holdGm = $gm
            $holdRdPct = $rd / $revenue
            $holdSgaPct = $sga / $revenue
            $holdDaPct = $da / $revenue
            $holdCapexPct = $capex / $revenue
        }
        if ($HoldRatiosAfter -gt 0 -and $t -gt $HoldRatiosAfter -and $revenue -ne 0) {
            $gm = $holdGm
            $rd = $revenue * $holdRdPct
            $sga = $revenue * $holdSgaPct
            $da = $revenue * $holdDaPct
            $capex = $revenue * $holdCapexPct
        }

        [decimal]$operatingIncome = $revenue * $gm - $rd - $sga
        [decimal]$interest = $debt * (D '0')
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$nolUsed = D '0'
        [decimal]$tax = D '0'
        if ($pretax -gt 0) {
            $nolUsed = MinD $nol ($pretax * (D '0.80'))
            $tax = ($pretax - $nolUsed) * (D '0.21')
            $nol -= $nolUsed
            if ($taxCredit -gt 0) {
                # IRC section 38(c)(1) / Form 3800 corporate limitation, assuming
                # no tentative minimum tax: the credit cannot reduce tax below
                # 25% of net income tax above $25,000 ($0.025m).
                [decimal]$minimumTaxAfterCredit = if ($tax -gt (D '0.025')) { ($tax - (D '0.025')) * (D '0.25') } else { D '0' }
                [decimal]$annualCreditLimit = $tax - $minimumTaxAfterCredit
                [decimal]$creditUsed = MinD $taxCredit $annualCreditLimit
                $tax -= $creditUsed
                $taxCredit -= $creditUsed
            }
        }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$wcInvestment = ($revenue - $previousRevenue) * (D '0.01')
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = D '0' # debt and L are zero in every outcome
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        if ($Scenario.RecoveryPeriod -eq $t) { $ownerCash += $Scenario.CommonRecovery }

        [decimal]$openingIc = $operatingCash + $nwc + $netPpe + $otherNet
        $nwc += $wcInvestment
        $netPpe += ($capex - $da)
        if ($netPpe -lt 0) { $netPpe = D '0' }
        $otherNet += $otherReinvestment

        [bool]$reset = $Scenario.RecoveryPeriod -eq $t -and -not $Scenario.GoingConcern
        if ($reset) {
            $operatingCash = D '0'; $nwc = D '0'; $netPpe = D '0'; $otherNet = D '0'; $debt = D '0'
        }
        [decimal]$endingIc = $operatingCash + $nwc + $netPpe + $otherNet
        if (-not $reset) {
            [decimal]$balanceError = $endingIc - ($openingIc + $netInvestment)
            if ([math]::Abs([double]$balanceError) -gt [double]$maxBalanceError) { $maxBalanceError = [decimal][math]::Abs([double]$balanceError) }
        }

        $factor *= ((D '1') + $DiscountRate)
        [decimal]$pv = $ownerCash / $factor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            T=$t; Revenue=$revenue; GrossMargin=$gm; OperatingIncome=$operatingIncome;
            RandD=$rd; SgAndA=$sga;
            Tax=$tax; NolUsed=$nolUsed; EndingNol=$nol; NetIncome=$netIncome;
            EndingFederalCredit=$taxCredit;
            DandA=$da; Capex=$capex; WCInvestment=$wcInvestment;
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash; InvestedCapital=$endingIc; DiscountFactor=$factor; PV=$pv
        }
        $previousRevenue = if ($reset) { D '0' } else { $revenue }
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = D '0'; [decimal]$terminalOpIncome = D '0'
    [decimal]$terminalTax = D '0'; [decimal]$terminalDa = D '0'; [decimal]$terminalCapex = D '0'
    [decimal]$terminalWc = D '0'; [decimal]$terminalNetInvestment = D '0'
    [decimal]$terminalOwnerCash = D '0'; [decimal]$terminalValue = D '0'; [decimal]$pvTerminal = D '0'
    [decimal]$terminalNopat = D '0'; [decimal]$reinvestmentRate = D '0'
    $impliedRonic = $null; $balanceSheetReturn = $null

    if ($Scenario.GoingConcern -and $last.Revenue -gt 0) {
        [decimal]$g = $Scenario.TerminalGrowth
        $terminalRevenue = $last.Revenue * ((D '1') + $g)
        [decimal]$rd = $terminalRevenue * ($last.RandD / $last.Revenue)
        [decimal]$sga = $terminalRevenue * ($last.SgAndA / $last.Revenue)
        $terminalDa = $terminalRevenue * ($last.DandA / $last.Revenue)
        $terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
        $terminalOpIncome = $terminalRevenue * $last.GrossMargin - $rd - $sga
        if ($terminalOpIncome -gt 0) { $terminalTax = $terminalOpIncome * (D '0.21') }
        $terminalWc = ($terminalRevenue - $last.Revenue) * (D '0.01')
        $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc
        $terminalOwnerCash = ($terminalOpIncome - $terminalTax) + $terminalDa - $terminalCapex - $terminalWc
        $terminalNopat = $terminalOpIncome - $terminalTax
        if ($terminalNopat -ne 0) { $reinvestmentRate = $terminalNetInvestment / $terminalNopat }
        if ($reinvestmentRate -ne 0) { $impliedRonic = $g / $reinvestmentRate }
        [decimal]$terminalIc = $last.InvestedCapital + $terminalNetInvestment
        if ($terminalIc -ne 0) { $balanceSheetReturn = $terminalNopat / $terminalIc }
        if ($terminalOwnerCash -gt 0 -and $DiscountRate -gt $g) {
            $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
            $pvTerminal = $terminalValue / $last.DiscountFactor
        }
    }

    [decimal]$unfloored = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$equity = MaxD $unfloored (D '0')
    [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal;
        TerminalRevenue=$terminalRevenue; TerminalOperatingIncome=$terminalOpIncome;
        TerminalTax=$terminalTax; TerminalDandA=$terminalDa; TerminalCapex=$terminalCapex;
        TerminalWCInvestment=$terminalWc; TerminalNetInvestment=$terminalNetInvestment;
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue;
        TerminalNopat=$terminalNopat; ReinvestmentRate=$reinvestmentRate;
        ImpliedRonic=$impliedRonic; BalanceSheetReturn=$balanceSheetReturn;
        Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$ShareCount;
        MaxBalanceError=$maxBalanceError
    }
}

$audit = @()
foreach ($scenario in $scenarios) {
    $modeledBasis = Invoke-IndependentAudit $scenario $rateAsModeled $sharesAsModeled
    $rateCorrected = Invoke-IndependentAudit $scenario $rateCorrect $sharesAsModeled
    $fullyCorrected = Invoke-IndependentAudit $scenario $rateCorrect $sharesAsModeled 0 $true
    $optionSensitivity = Invoke-IndependentAudit $scenario $rateCorrect $sharesWithoutOptions 0 $true
    $preFade = if ($scenario.PreFadeYear -gt 0) { Invoke-IndependentAudit $scenario $rateCorrect $sharesAsModeled $scenario.PreFadeYear $true } else { $null }
    $audit += [pscustomobject]@{Scenario=$scenario; ModeledBasis=$modeledBasis; RateCorrected=$rateCorrected; Corrected=$fullyCorrected; OptionSensitivity=$optionSensitivity; PreFade=$preFade}
}

[decimal]$weightedModeledBasis = D '0'; [decimal]$weightedRateCorrected = D '0'; [decimal]$weightedCorrected = D '0'; [decimal]$weightedOptionSensitivity = D '0'
foreach ($item in $audit) {
    $weightedModeledBasis += $item.ModeledBasis.PerShare * $item.Scenario.Probability
    $weightedRateCorrected += $item.RateCorrected.PerShare * $item.Scenario.Probability
    $weightedCorrected += $item.Corrected.PerShare * $item.Scenario.Probability
    $weightedOptionSensitivity += $item.OptionSensitivity.PerShare * $item.Scenario.Probability
}

Write-Output ("DECIMAL TEST: {0}" -f $test)
Write-Output ("TTM: revenue={0}; net income={1}; D&A={2}; capex={3}; WC investment={4}; SBC={5}; owner cash={6}" -f $ttm.Revenue,$ttm.NetIncome,$ttm.DandA,$ttm.Capex,$ttm.WorkingCapitalInvestment,$ttm.SBC,$ttmOwnerCash)
Write-Output ("RATE: as-modeled={0:P4}; corrected={1:P4}=Treasury {2:P4}+ERP {3:P4}; difference={4:P2}" -f $rateAsModeled,$rateCorrect,$treasury10YCorrect,$erpReverified,($rateCorrect-$rateAsModeled))
Write-Output ("L CHECK: debt={0}; operating invested capital={1}; debt/IC={2:P4}" -f $openingDebt,$openingInvestedCapital,($(if ($openingInvestedCapital -eq 0) { D '0' } else { $openingDebt/$openingInvestedCapital })))
Write-Output ''
Write-Output 'RECOMPUTATION'
Write-Output ('{0,3} {1,-18} {2,11} {3,11} {4,11} {5,11} {6,11} {7,12} {8,11}' -f 'ID','Name','ModelBasis','RateOnly','Corrected','RateEffect','CreditEff','NoOptions','PreFade')
foreach ($item in $audit) {
    $preFadeText = if ($null -eq $item.PreFade) { 'NM' } else { '{0:N4}' -f $item.PreFade.PerShare }
    Write-Output ('{0,3} {1,-18} {2,11:N4} {3,11:N4} {4,11:N4} {5,11:N4} {6,11:N4} {7,12:N4} {8,11}' -f $item.Scenario.Id,$item.Scenario.Name,$item.ModeledBasis.PerShare,$item.RateCorrected.PerShare,$item.Corrected.PerShare,($item.RateCorrected.PerShare-$item.ModeledBasis.PerShare),($item.Corrected.PerShare-$item.RateCorrected.PerShare),$item.OptionSensitivity.PerShare,$preFadeText)
}
Write-Output ("WEIGHTED: model-basis={0:N6}; rate-only={1:N6}; corrected={2:N6}; rate effect={3:N6}; credit effect={4:N6}; no-options sensitivity={5:N6}; option-count effect={6:N6}" -f $weightedModeledBasis,$weightedRateCorrected,$weightedCorrected,($weightedRateCorrected-$weightedModeledBasis),($weightedCorrected-$weightedRateCorrected),$weightedOptionSensitivity,($weightedOptionSensitivity-$weightedCorrected))
Write-Output ''
Write-Output 'TERMINAL CHECKS (corrected rate)'
Write-Output ('{0,3} {1,11} {2,11} {3,11} {4,11} {5,11} {6,11} {7,11}' -f 'ID','Revenue','NOPAT','NetInvest','ReinvRate','ImpliedRONIC','BSReturn','Unfloored')
foreach ($item in $audit) {
    $m = $item.Corrected
    $ir = if ($null -eq $m.ImpliedRonic) { 'NM' } else { '{0:P2}' -f $m.ImpliedRonic }
    $br = if ($null -eq $m.BalanceSheetReturn) { 'NM' } else { '{0:P2}' -f $m.BalanceSheetReturn }
    Write-Output ('{0,3} {1,11:N1} {2,11:N1} {3,11:N1} {4,11:P2} {5,11} {6,11} {7,11:N1}' -f $item.Scenario.Id,$m.TerminalRevenue,$m.TerminalNopat,$m.TerminalNetInvestment,$m.ReinvestmentRate,$ir,$br,$m.Unfloored)
}

Write-Output ''
Write-Output 'PERIOD 1 CHECKS'
Write-Output ('{0,3} {1,11} {2,11} {3,11} {4,11} {5,11}' -f 'ID','Revenue','GM','Capex','D&A','Tax')
foreach ($item in $audit) {
    $p1 = $item.Corrected.Rows[0]
    Write-Output ('{0,3} {1,11:N3} {2,11:P2} {3,11:N1} {4,11:N1} {5,11:N1}' -f $item.Scenario.Id,$p1.Revenue,$p1.GrossMargin,$p1.Capex,$p1.DandA,$p1.Tax)
}
