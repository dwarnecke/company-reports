# Veeva Systems compare-stage diagnostics
# USD millions except per-share amounts. All arithmetic is decimal.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$Inv = [Globalization.CultureInfo]::InvariantCulture

function F([decimal]$X, [int]$N=3) { return $X.ToString("N$N", $Inv) }

# Reuse the complete model produced in stage 03 without reproducing its printed report.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Known-value decimal check.
[decimal]$Known = [decimal]'1.2' + [decimal]'2.3'
if ($Known -ne [decimal]'3.5') { throw 'Decimal test failed' }

# MarketScreener/aggregator GAAP consensus by fiscal year ending January 31.
# Revenue and net income are USD millions.
$ConsensusAnnual = @(
    [pscustomobject]@{Fy='FY27'; Revenue=[decimal]'3690'; NetIncome=[decimal]'1079'; OtherIncome=[decimal]'266'},
    [pscustomobject]@{Fy='FY28'; Revenue=[decimal]'4143'; NetIncome=[decimal]'1213'; OtherIncome=[decimal]'270'},
    [pscustomobject]@{Fy='FY29'; Revenue=[decimal]'4649'; NetIncome=[decimal]'1410'; OtherIncome=[decimal]'274'}
)

function Rebase-P1([string]$Property) {
    return $ConsensusAnnual[0].$Property * [decimal]77/[decimal]365 + $ConsensusAnnual[1].$Property * [decimal]288/[decimal]365
}
function Rebase-P2([string]$Property) {
    # The twelve months ending November 15, 2028 span 77 days of FY28 and
    # 289 days of leap-year FY29; use each fiscal year's daily run rate.
    return $ConsensusAnnual[1].$Property * [decimal]77/[decimal]365 + $ConsensusAnnual[2].$Property * [decimal]289/[decimal]366
}

$Consensus = @(
    [pscustomobject]@{Period=1; Revenue=(Rebase-P1 'Revenue'); NetIncome=(Rebase-P1 'NetIncome'); OtherIncome=(Rebase-P1 'OtherIncome')},
    [pscustomobject]@{Period=2; Revenue=(Rebase-P2 'Revenue'); NetIncome=(Rebase-P2 'NetIncome'); OtherIncome=(Rebase-P2 'OtherIncome')}
)
foreach($C in $Consensus) { $C | Add-Member -NotePropertyName Eps -NotePropertyValue ($C.NetIncome/$Shares) }

# Probability-weighted model and highest-probability O2 for periods 1 and 2.
$ModelCompare = @()
foreach($i in 0..1) {
    [decimal]$WeightedRevenue=0; [decimal]$WeightedNi=0
    foreach($M in $Models) {
        $WeightedRevenue += $M.Probability*$M.Rows[$i].Revenue
        $WeightedNi += $M.Probability*$M.Rows[$i].NetIncome
    }
    $O2 = $Models | Where-Object Id -eq 'O2'
    $ModelCompare += [pscustomobject]@{
        Period=$i+1; WeightedRevenue=$WeightedRevenue; WeightedNetIncome=$WeightedNi; WeightedEps=$WeightedNi/$Shares
        O2Revenue=$O2.Rows[$i].Revenue; O2NetIncome=$O2.Rows[$i].NetIncome; O2Eps=$O2.Rows[$i].NetIncome/$Shares
        O2Tax=$O2.Rows[$i].TaxRate
    }
}

# Split consensus minus O2 net-income gap. The basis estimate uses the detailed
# outside report's forecast other income because consensus does not publish its
# own interest/FX decomposition. Scale is the revenue difference at O2 net margin;
# margin is the exact residual, so the three parts add to the gap.
$Gaps=@()
foreach($i in 0..1) {
    $C=$Consensus[$i]; $M=$ModelCompare[$i]
    [decimal]$Gap=$C.NetIncome-$M.O2NetIncome
    [decimal]$Basis=$C.OtherIncome*([decimal]1-$M.O2Tax)
    [decimal]$Scale=($C.Revenue-$M.O2Revenue)*($M.O2NetIncome/$M.O2Revenue)
    [decimal]$Margin=$Gap-$Basis-$Scale
    if ([math]::Abs([double](($Basis+$Scale+$Margin)-$Gap)) -gt 0.000001) { throw 'Gap split failed' }
    $Gaps += [pscustomobject]@{Period=$i+1; Gap=$Gap; Basis=$Basis; Scale=$Scale; Margin=$Margin}
}

function Value-With-TerminalGrowth($Model, $Outcome, [decimal]$NewG) {
    $R10=$Model.Rows[9]
    [decimal]$Rev=$R10.Revenue*(1+$NewG)
    [decimal]$Nwc=$Rev*$Outcome.NwcRatio[9]
    [decimal]$Wc=$Nwc-$R10.Nwc
    [decimal]$Dna=$Rev*$Outcome.DnaRatio[9]
    [decimal]$Capex=$Rev*$Outcome.CapexRatio[9]
    [decimal]$Other=$Rev*$Outcome.OtherReinvestmentRatio[9]
    [decimal]$Ni=$Rev*$R10.OperatingMargin*(1-$Outcome.TaxRate[9])
    [decimal]$Ocf=$Ni+$Dna-$Capex-$Wc-$Other
    [decimal]$Tv=$Ocf/($Rate-$NewG)
    return ($Model.PvExplicit+$Tv/$R10.DiscountFactor+$ExcessAssets)/$Shares
}

function Value-With-TerminalMargin($Model, $Outcome, [decimal]$NewMargin) {
    $R10=$Model.Rows[9]
    [decimal]$Rev=$Model.Terminal.Revenue
    [decimal]$Ni=$Rev*$NewMargin*(1-$Outcome.TaxRate[9])
    [decimal]$Ocf=$Ni-$Model.Terminal.NetInvestment
    [decimal]$Tv=$Ocf/($Rate-$Model.G)
    return ($Model.PvExplicit+$Tv/$R10.DiscountFactor+$ExcessAssets)/$Shares
}

function Value-With-SbcAddback($Model, $Outcome) {
    [decimal]$PvAdd=0; [decimal]$Factor=1
    foreach($R0 in $Model.Rows) {
        $Factor *= (1+$Rate)
        $PvAdd += $R0.Sbc/$Factor
    }
    [decimal]$TerminalSbc=$Model.Terminal.Revenue*$Outcome.SbcRatio[9]
    [decimal]$PvTerminalAdd=($TerminalSbc/($Rate-$Model.G))/$Factor
    return $Model.PerShare+($PvAdd+$PvTerminalAdd)/$Shares
}

[decimal]$WeightedValue=0; [decimal]$WeightedAtOutsideRate=0; [decimal]$WeightedOutsideShares=0
[decimal]$WeightedG25=0; [decimal]$WeightedMargin3723=0; [decimal]$WeightedSbcAddback=0
$Diagnostics=@()
foreach($i in 0..($Models.Count-1)) {
    $M=$Models[$i]; $O=$Outcomes[$i]
    [decimal]$AtRate=Get-PerShareAtRate $M ([decimal]'0.0977')
    [decimal]$AtShares=$M.EquityValue/[decimal]'163.7'
    [decimal]$AtG=Value-With-TerminalGrowth $M $O ([decimal]'0.025')
    [decimal]$AtMargin=Value-With-TerminalMargin $M $O ([decimal]'0.3723')
    [decimal]$AtSbc=Value-With-SbcAddback $M $O
    $WeightedValue += $M.Probability*$M.PerShare
    $WeightedAtOutsideRate += $M.Probability*$AtRate
    $WeightedOutsideShares += $M.Probability*$AtShares
    $WeightedG25 += $M.Probability*$AtG
    $WeightedMargin3723 += $M.Probability*$AtMargin
    $WeightedSbcAddback += $M.Probability*$AtSbc
    $Diagnostics += [pscustomobject]@{Id=$M.Id; Base=$M.PerShare; Rate=$AtRate; Shares=$AtShares; G25=$AtG; Margin3723=$AtMargin; Sbc=$AtSbc}
}

[decimal]$OutsideCashAndInvestments=[decimal]'1357.3'+[decimal]'5139.6'
[decimal]$CashConventionEffect=($OutsideCashAndInvestments-$ExcessAssets)/$Shares
[decimal]$GoodwillAddEffect=[decimal]'439.9'/$Shares
[decimal]$MorningstarGap=[decimal]'287'-$WeightedValue
[decimal]$HenryGaapGap=[decimal]'186.13'-$WeightedValue
[decimal]$HenryAdjustedGap=[decimal]'228.23'-$WeightedValue

"Decimal test=$(F $Known 1); shares=$(F $Shares 6); base weighted value=$(F $WeightedValue 6)"
foreach($i in 0..1) {
    $C=$Consensus[$i]; $M=$ModelCompare[$i]; $G=$Gaps[$i]
    "P$($i+1): consensus revenue=$(F $C.Revenue); NI=$(F $C.NetIncome); EPS=$(F $C.Eps 4); weighted model revenue=$(F $M.WeightedRevenue); NI=$(F $M.WeightedNetIncome); EPS=$(F $M.WeightedEps 4); O2 revenue=$(F $M.O2Revenue); NI=$(F $M.O2NetIncome); EPS=$(F $M.O2Eps 4); gap=$(F $G.Gap); basis=$(F $G.Basis); scale=$(F $G.Scale); margin=$(F $G.Margin)"
}
foreach($D in $Diagnostics) {
    "$($D.Id): base=$(F $D.Base 6); rate9.77=$(F $D.Rate 6) effect=$(F ($D.Rate-$D.Base) 6); shares163.7=$(F $D.Shares 6) effect=$(F ($D.Shares-$D.Base) 6); g2.5=$(F $D.G25 6) effect=$(F ($D.G25-$D.Base) 6); terminal-margin37.23=$(F $D.Margin3723 6) effect=$(F ($D.Margin3723-$D.Base) 6); SBC-addback=$(F $D.Sbc 6) effect=$(F ($D.Sbc-$D.Base) 6)"
}
"WEIGHTED: rate9.77=$(F $WeightedAtOutsideRate 6) effect=$(F ($WeightedAtOutsideRate-$WeightedValue) 6); shares163.7=$(F $WeightedOutsideShares 6) effect=$(F ($WeightedOutsideShares-$WeightedValue) 6); g2.5=$(F $WeightedG25 6) effect=$(F ($WeightedG25-$WeightedValue) 6); terminal-margin37.23=$(F $WeightedMargin3723 6) effect=$(F ($WeightedMargin3723-$WeightedValue) 6); SBC-addback=$(F $WeightedSbcAddback 6) effect=$(F ($WeightedSbcAddback-$WeightedValue) 6)"
"ASSETS: outside cash+investments=$(F $OutsideCashAndInvestments); cash convention effect=$(F $CashConventionEffect 6); goodwill add effect=$(F $GoodwillAddEffect 6)"
"OUTSIDE VALUE GAPS: Morningstar287=$(F $MorningstarGap 6); HenryGAAP186.13=$(F $HenryGaapGap 6); HenryAdjusted228.23=$(F $HenryAdjustedGap 6)"
