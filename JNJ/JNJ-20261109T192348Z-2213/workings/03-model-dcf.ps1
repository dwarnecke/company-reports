param(
    [ValidateSet('Summary','O1','O2','O3','O4','O5','All')]
    [string]$View = 'Summary'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Johnson & Johnson model stage. Currency is USD millions except per-share values.
# Observation dates and sources are documented in the accompanying model-stage report.
[decimal]$Treasury10Y = 0.0486       # 2026-11-06 Daily Treasury Par Yield Curve, 10-year
[decimal]$ImpliedERP = 0.0441        # 2026-11-01 Damodaran TTM adjusted-payout U.S. ERP
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 2446.310266       # diluted shares, millions
[decimal]$ExcessAssets = 6052
[decimal]$OpeningDebt = 44651
[decimal]$BookEquity = 81529
[decimal]$OpeningInvestedCapital = $OpeningDebt + $BookEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital

# Period 1 is 55/98 of guided Q4 2026 plus 309/364 of scenario FY2027.
[decimal]$Q4RemainingFraction = [decimal]55 / [decimal]98
[decimal]$FY27IncludedFraction = [decimal]309 / [decimal]364
$PeriodEnds = 1..10 | ForEach-Object { ([datetime]'2026-11-08').AddYears($_).ToString('yyyy-MM-dd') }

# FY2026 segment estimates reconcile exactly to the $101.2bn guidance midpoint.
# IM is estimated from 9M actual plus guided Q4; Orthopaedics is separately monitored for the spin.
$FY26Segment = [ordered]@{ IM=[decimal]65650; MTExOrtho=[decimal]25800; Ortho=[decimal]9750 }
$NineMonth26 = [ordered]@{ IM=[decimal]48567; MTExOrtho=[decimal](26204-7146); Ortho=[decimal]7146 }
$Q4Segment = [ordered]@{}
foreach ($s in $FY26Segment.Keys) { $Q4Segment[$s] = $FY26Segment[$s] - $NineMonth26[$s] }

function D([double]$x) { return [decimal]$x }
function A([double[]]$x) { return @($x | ForEach-Object { [decimal]$_ }) }

function New-Outcome {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,
        [decimal[]]$FY27GrowthIM,[decimal[]]$GrowthIM,[decimal[]]$GrowthMT,[decimal[]]$GrowthOrtho,
        [decimal[]]$MarginIM,[decimal[]]$MarginMT,[decimal[]]$MarginOrtho,
        [decimal[]]$CorpCost,[decimal[]]$TaxRate,[decimal[]]$DARatio,[decimal[]]$CapexRatio,
        [decimal[]]$OtherReinvRatio,[decimal[]]$SbcRatio,[decimal[]]$ExtraLegal,
        [decimal[]]$RenewalCoverage,[int[]]$Platforms,[decimal]$G,[decimal]$TerminalRonicMultiple,
        [int]$DistressFrom,[int]$ForcedActionFrom
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        FY27GrowthIM=$FY27GrowthIM; GrowthIM=$GrowthIM; GrowthMT=$GrowthMT; GrowthOrtho=$GrowthOrtho
        MarginIM=$MarginIM; MarginMT=$MarginMT; MarginOrtho=$MarginOrtho
        CorpCost=$CorpCost; TaxRate=$TaxRate; DARatio=$DARatio; CapexRatio=$CapexRatio
        OtherReinvRatio=$OtherReinvRatio; SbcRatio=$SbcRatio; ExtraLegal=$ExtraLegal
        RenewalCoverage=$RenewalCoverage; Platforms=$Platforms; G=$G
        TerminalRonicMultiple=$TerminalRonicMultiple; DistressFrom=$DistressFrom
        ForcedActionFrom=$ForcedActionFrom
    }
}

$InterestRate = A @(0.0370,0.0380,0.0390,0.0400,0.0400,0.0420,0.0420,0.0425,0.0425,0.0425)
$TalcReserveRelease = A @(3000,750,750,750,750,750,750,750,750,0)
$TradeWorkingCapitalShare = [decimal]0.06

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Portfolio Renewal' -Probability (D .36) `
        -FY27GrowthIM (A @(.09,.07,.04)) `
        -GrowthIM (A @(.10,.10,.09,.08,.07,.06,.05,.04,.035)) `
        -GrowthMT (A @(.08,.08,.08,.07,.06,.055,.05,.04,.035)) `
        -GrowthOrtho (A @(.04,.04,.04,.035,.035,.03,.03,.03,.03)) `
        -MarginIM (A @(.34,.35,.36,.37,.38,.38,.37,.36,.35,.34)) `
        -MarginMT (A @(.16,.17,.18,.19,.20,.205,.20,.195,.19,.185)) `
        -MarginOrtho (A @(.12,.13,.14,.15,.15,.15,.145,.14,.135,.13)) `
        -CorpCost (A @(.008,.008,.008,.008,.008,.008,.008,.008,.008,.008)) `
        -TaxRate (A @(.1725,.18,.18,.18,.18,.18,.18,.18,.18,.18)) `
        -DARatio (A @(.080,.079,.078,.077,.076,.075,.075,.074,.074,.074)) `
        -CapexRatio (A @(.058,.057,.056,.055,.054,.053,.052,.051,.050,.050)) `
        -OtherReinvRatio (A @(.050,.040,.035,.030,.0275,.025,.0225,.020,.020,.020)) `
        -SbcRatio (A @(.0143,.014,.014,.0138,.0138,.0135,.0135,.0133,.013,.013)) `
        -ExtraLegal (A @(0,0,0,0,0,0,0,0,0,0)) `
        -RenewalCoverage (A @(.30,.55,.85,1.10,1.30,1.50,1.65,1.75,1.85,1.95)) `
        -Platforms @(1,1,2,2,2,3,3,3,3,3) -G (D .03) -TerminalRonicMultiple (D 1.0) `
        -DistressFrom 0 -ForcedActionFrom 0),
    (New-Outcome -Id 'O2' -Name 'Managed Transition' -Probability (D .46) `
        -FY27GrowthIM (A @(.06,.045,.03)) `
        -GrowthIM (A @(.06,.05,.03,-.02,-.03,.01,.02,.025,.03)) `
        -GrowthMT (A @(.045,.045,.04,.04,.04,.04,.035,.035,.03)) `
        -GrowthOrtho (A @(.03,.03,.025,.025,.025,.025,.025,.025,.025)) `
        -MarginIM (A @(.32,.33,.33,.32,.30,.29,.295,.30,.30,.30)) `
        -MarginMT (A @(.145,.15,.155,.16,.165,.17,.17,.165,.165,.16)) `
        -MarginOrtho (A @(.115,.12,.125,.13,.13,.13,.125,.125,.12,.12)) `
        -CorpCost (A @(.008,.008,.008,.008,.008,.008,.008,.008,.008,.008)) `
        -TaxRate (A @(.1725,.18,.18,.18,.18,.18,.18,.18,.18,.18)) `
        -DARatio (A @(.080,.079,.078,.077,.076,.075,.074,.074,.073,.073)) `
        -CapexRatio (A @(.055,.054,.053,.052,.051,.050,.049,.049,.048,.048)) `
        -OtherReinvRatio (A @(.045,.035,.030,.025,.0225,.020,.018,.017,.016,.015)) `
        -SbcRatio (A @(.0143,.014,.014,.0138,.0138,.0135,.0135,.0133,.013,.013)) `
        -ExtraLegal (A @(0,0,0,0,0,0,0,0,0,0)) `
        -RenewalCoverage (A @(.25,.45,.65,.80,.90,.95,.98,1.00,1.05,1.10)) `
        -Platforms @(1,1,1,2,2,2,2,2,2,2) -G (D .03) -TerminalRonicMultiple (D .90) `
        -DistressFrom 0 -ForcedActionFrom 0),
    (New-Outcome -Id 'O3' -Name 'Erosion Dominates' -Probability (D .10) `
        -FY27GrowthIM (A @(.03,.02,0)) `
        -GrowthIM (A @(.02,-.01,-.05,-.06,-.04,-.02,0,.01,.02)) `
        -GrowthMT (A @(.015,0,-.01,0,.01,.015,.02,.02,.02)) `
        -GrowthOrtho (A @(0,-.01,-.01,0,.01,.015,.02,.02,.02)) `
        -MarginIM (A @(.30,.29,.27,.24,.22,.22,.23,.24,.25,.25)) `
        -MarginMT (A @(.125,.12,.115,.11,.11,.115,.12,.12,.125,.125)) `
        -MarginOrtho (A @(.09,.08,.07,.06,.06,.065,.07,.075,.08,.08)) `
        -CorpCost (A @(.010,.010,.010,.010,.010,.010,.010,.010,.010,.010)) `
        -TaxRate (A @(.1725,.18,.18,.18,.18,.18,.18,.18,.18,.18)) `
        -DARatio (A @(.080,.079,.078,.077,.075,.074,.073,.072,.071,.070)) `
        -CapexRatio (A @(.048,.047,.046,.045,.044,.043,.042,.041,.040,.040)) `
        -OtherReinvRatio (A @(.035,.025,.020,.015,.0125,.010,.008,.007,.006,.005)) `
        -SbcRatio (A @(.0143,.014,.014,.014,.0138,.0135,.0135,.0133,.013,.013)) `
        -ExtraLegal (A @(0,0,0,0,0,0,0,0,0,0)) `
        -RenewalCoverage (A @(.20,.35,.45,.40,.35,.30,.30,.32,.35,.40)) `
        -Platforms @(1,1,1,1,1,1,1,1,1,1) -G (D .02) -TerminalRonicMultiple (D .75) `
        -DistressFrom 0 -ForcedActionFrom 0),
    (New-Outcome -Id 'O4' -Name 'Liability Constraint' -Probability (D .075) `
        -FY27GrowthIM (A @(.05,.035,.02)) `
        -GrowthIM (A @(.05,.04,.02,-.03,-.02,0,.015,.02,.025)) `
        -GrowthMT (A @(.035,.035,.03,.03,.025,.025,.025,.025,.025)) `
        -GrowthOrtho (A @(.02,.02,.02,.02,.02,.02,.02,.02,.02)) `
        -MarginIM (A @(.315,.32,.315,.30,.28,.27,.27,.275,.28,.28)) `
        -MarginMT (A @(.135,.14,.145,.15,.15,.15,.15,.15,.15,.15)) `
        -MarginOrtho (A @(.105,.11,.115,.12,.12,.12,.12,.12,.12,.12)) `
        -CorpCost (A @(.012,.012,.012,.012,.012,.012,.012,.012,.012,.012)) `
        -TaxRate (A @(.18,.18,.18,.18,.18,.18,.18,.18,.18,.18)) `
        -DARatio (A @(.080,.079,.078,.077,.076,.075,.074,.073,.072,.071)) `
        -CapexRatio (A @(.050,.048,.046,.044,.043,.042,.041,.040,.040,.040)) `
        -OtherReinvRatio (A @(.030,.020,.015,.010,.008,.007,.006,.006,.005,.005)) `
        -SbcRatio (A @(.0143,.014,.014,.014,.0138,.0135,.0135,.0133,.013,.013)) `
        -ExtraLegal (A @(5000,7000,6000,4000,3000,0,0,0,0,0)) `
        -RenewalCoverage (A @(.22,.40,.55,.65,.72,.78,.82,.86,.90,.95)) `
        -Platforms @(1,1,1,1,1,1,2,2,2,2) -G (D .025) -TerminalRonicMultiple (D .75) `
        -DistressFrom 0 -ForcedActionFrom 2),
    (New-Outcome -Id 'O5' -Name 'Financial Distress' -Probability (D .005) `
        -FY27GrowthIM (A @(-.12,-.10,-.08)) `
        -GrowthIM (A @(-.15,-.10,-.05,0,.02,.02,.02,.02,.02)) `
        -GrowthMT (A @(-.12,-.08,-.04,0,.02,.02,.02,.02,.02)) `
        -GrowthOrtho (A @(-.10,-.08,-.04,0,.02,.02,.02,.02,.02)) `
        -MarginIM (A @(.20,.12,.08,.10,.12,.14,.15,.16,.17,.18)) `
        -MarginMT (A @(.05,0,-.03,0,.03,.05,.06,.07,.08,.09)) `
        -MarginOrtho (A @(.02,-.02,-.05,-.02,.01,.03,.04,.05,.06,.07)) `
        -CorpCost (A @(.030,.035,.040,.035,.030,.025,.020,.020,.020,.020)) `
        -TaxRate (A @(.18,.18,.18,.18,.18,.18,.18,.18,.18,.18)) `
        -DARatio (A @(.080,.078,.075,.072,.070,.068,.067,.066,.065,.065)) `
        -CapexRatio (A @(.025,.020,.015,.015,.020,.025,.030,.032,.034,.035)) `
        -OtherReinvRatio (A @(0,0,0,0,0,0,0,0,0,0)) `
        -SbcRatio (A @(.0143,.014,.014,.014,.014,.014,.014,.014,.014,.014)) `
        -ExtraLegal (A @(30000,0,0,0,0,0,0,0,0,0)) `
        -RenewalCoverage (A @(0,0,0,0,0,0,0,0,0,0)) `
        -Platforms @(0,0,0,0,0,0,0,0,0,0) -G (D 0) -TerminalRonicMultiple (D 0) `
        -DistressFrom 1 -ForcedActionFrom 1)
)

function Get-DiscountFactor([decimal]$rate,[int]$period) {
    [decimal]$f = 1
    for ($i=1; $i -le $period; $i++) { $f = $f * (1 + $rate) }
    return $f
}

function Invoke-Scenario {
    param([pscustomobject]$Outcome,[bool]$ZeroBorrowing=$false,[bool]$PreFade=$false)

    $rows = @()
    [decimal]$debt = $OpeningDebt
    [decimal]$ic = $OpeningInvestedCapital
    [decimal]$priorRevenue = [decimal]99335
    [decimal]$cumExtraLegal = 0
    $rev = [ordered]@{}

    # P1 construction. FY27 growth vector order is IM, MT ex-Ortho, Orthopaedics.
    $segNames = @('IM','MTExOrtho','Ortho')
    for ($j=0; $j -lt 3; $j++) {
        $s = $segNames[$j]
        $fy27 = $FY26Segment[$s] * (1 + $Outcome.FY27GrowthIM[$j])
        $rev[$s] = $Q4Segment[$s] * $Q4RemainingFraction + $fy27 * $FY27IncludedFraction
    }

    for ($t=1; $t -le 10; $t++) {
        $i = $t - 1
        if ($t -gt 1) {
            $rev.IM = $rev.IM * (1 + $Outcome.GrowthIM[$i-1])
            $rev.MTExOrtho = $rev.MTExOrtho * (1 + $Outcome.GrowthMT[$i-1])
            $rev.Ortho = $rev.Ortho * (1 + $Outcome.GrowthOrtho[$i-1])
        }

        $use = $i
        if ($PreFade -and $t -ge 7) { $use = 5 }
        [decimal]$totalRevenue = $rev.IM + $rev.MTExOrtho + $rev.Ortho
        [decimal]$segmentProfit = $rev.IM*$Outcome.MarginIM[$use] + $rev.MTExOrtho*$Outcome.MarginMT[$use] + $rev.Ortho*$Outcome.MarginOrtho[$use]
        [decimal]$corporateCost = $totalRevenue * $Outcome.CorpCost[$use]
        [decimal]$normalEbit = $segmentProfit - $corporateCost
        [decimal]$interest = $debt * $InterestRate[$i]
        [decimal]$extraLegal = $Outcome.ExtraLegal[$i]
        [decimal]$pretax = $normalEbit - $interest - $extraLegal
        # Half of incremental legal expense is assumed deductible; all other pretax income uses the modeled rate.
        [decimal]$tax = ($normalEbit - $interest) * $Outcome.TaxRate[$use] - $extraLegal*$Outcome.TaxRate[$use]*[decimal]0.5
        if ($tax -lt 0) { $tax = 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $totalRevenue * $Outcome.DARatio[$use]
        [decimal]$capex = $totalRevenue * $Outcome.CapexRatio[$use]
        [decimal]$tradeWc = ($totalRevenue - $priorRevenue) * $TradeWorkingCapitalShare
        [decimal]$talcWc = $TalcReserveRelease[$i]
        [decimal]$totalWc = $tradeWc + $talcWc
        [decimal]$otherReinvestment = $totalRevenue * $Outcome.OtherReinvRatio[$use]
        [decimal]$netInvestment = $capex - $da + $totalWc + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $totalWc - $otherReinvestment + $netBorrowing
        [decimal]$openingDebtThisPeriod = $debt
        $debt = $debt + $netBorrowing
        $ic = $ic + $netInvestment
        $cumExtraLegal += $extraLegal
        [decimal]$sbc = $totalRevenue * $Outcome.SbcRatio[$use]

        $rows += [pscustomobject]@{
            T=$t; End=$PeriodEnds[$i]; IM=$rev.IM; MTExOrtho=$rev.MTExOrtho; Ortho=$rev.Ortho
            Revenue=$totalRevenue; SegmentProfit=$segmentProfit; CorporateCost=$corporateCost; EBIT=$normalEbit
            OpeningDebt=$openingDebtThisPeriod; Interest=$interest; ExtraLegal=$extraLegal; Pretax=$pretax
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; TradeWC=$tradeWc; TalcWC=$talcWc
            WorkingCapitalInvestment=$totalWc; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=if($totalRevenue-ne0){$ownerCash/$totalRevenue}else{0}; SBC=$sbc
            ClosingDebt=$debt; ClosingIC=$ic; CumExtraLegal=$cumExtraLegal
            RenewalCoverage=$Outcome.RenewalCoverage[$i]; Platforms=$Outcome.Platforms[$i]
            MedTechMargin=($rev.MTExOrtho*$Outcome.MarginMT[$use]+$rev.Ortho*$Outcome.MarginOrtho[$use])/($rev.MTExOrtho+$rev.Ortho)
            IMContraction=if($t -gt 1 -and $Outcome.GrowthIM[$i-1] -lt 0){1}else{0}
            Distress=if($Outcome.DistressFrom -gt 0 -and $t -ge $Outcome.DistressFrom){1}else{0}
            ForcedAction=if($Outcome.ForcedActionFrom -gt 0 -and $t -ge $Outcome.ForcedActionFrom){1}else{0}
        }
        $priorRevenue = $totalRevenue
    }

    if ($Outcome.Id -eq 'O5') {
        # Insolvency mechanism: only the still-to-come pre-event P1 owner cash is a receipt/claim.
        # Excess assets and post-event operations are unavailable to common; common recovery is zero.
        [decimal]$pvPreEvent = $rows[0].OwnerCash / (1 + $R)
        [decimal]$unfloored = $pvPreEvent / $Shares
        [decimal]$perShare = [decimal]0
        return [pscustomobject]@{ Outcome=$Outcome; Rows=$rows; Terminal=$null; PVExplicit=$pvPreEvent; PVTerminal=0; EquityValue=$pvPreEvent; UnflooredPerShare=$unfloored; PerShare=$perShare; ExcessAdded=0 }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Outcome.G)
    [decimal]$im11 = $last.IM * (1 + $Outcome.G)
    [decimal]$mt11 = $last.MTExOrtho * (1 + $Outcome.G)
    [decimal]$ortho11 = $last.Ortho * (1 + $Outcome.G)
    $useTerminal = if($PreFade){5}else{9}
    [decimal]$segmentProfit11 = $im11*$Outcome.MarginIM[$useTerminal] + $mt11*$Outcome.MarginMT[$useTerminal] + $ortho11*$Outcome.MarginOrtho[$useTerminal]
    [decimal]$corp11 = $terminalRevenue * $Outcome.CorpCost[$useTerminal]
    [decimal]$ebit11 = $segmentProfit11 - $corp11
    [decimal]$interest11 = $last.ClosingDebt * $InterestRate[9]
    [decimal]$tax11 = ($ebit11-$interest11) * $Outcome.TaxRate[$useTerminal]
    [decimal]$ni11 = $ebit11 - $interest11 - $tax11
    [decimal]$nopat10 = $last.EBIT * (1-$Outcome.TaxRate[$useTerminal])
    [decimal]$targetRonic = $R * $Outcome.TerminalRonicMultiple
    [decimal]$netInvestment11 = ($nopat10 * $Outcome.G) / $targetRonic
    [decimal]$da11 = $terminalRevenue * $Outcome.DARatio[$useTerminal]
    [decimal]$capex11 = $terminalRevenue * $Outcome.CapexRatio[$useTerminal]
    [decimal]$wc11 = ($terminalRevenue-$last.Revenue)*$TradeWorkingCapitalShare
    [decimal]$other11 = $netInvestment11 - ($capex11-$da11+$wc11)
    [decimal]$netBorrow11 = if($ZeroBorrowing){0}else{$L*$netInvestment11}
    [decimal]$ownerCash11 = $ni11 + $da11-$capex11-$wc11-$other11+$netBorrow11
    [decimal]$reinvestmentRate = $netInvestment11 / $nopat10
    [decimal]$impliedRonic = $Outcome.G / $reinvestmentRate
    [decimal]$balanceSheetRonic = (($ebit11*(1-$Outcome.TaxRate[$useTerminal]))-$nopat10)/$netInvestment11
    [decimal]$tv = $ownerCash11 / ($R-$Outcome.G)

    [decimal]$pvExplicit=0
    foreach($row in $rows){ $pvExplicit += $row.OwnerCash / (Get-DiscountFactor $R $row.T) }
    [decimal]$pvTerminal = $tv / (Get-DiscountFactor $R 10)
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$perShare = $equityValue/$Shares

    $terminal = [pscustomobject]@{
        Revenue=$terminalRevenue; EBIT=$ebit11; NetIncome=$ni11; DA=$da11; Capex=$capex11; WC=$wc11
        OtherReinvestment=$other11; NetInvestment=$netInvestment11; NetBorrowing=$netBorrow11
        OwnerCash=$ownerCash11; G=$Outcome.G; ReinvestmentRate=$reinvestmentRate
        ImpliedRONIC=$impliedRonic; BalanceSheetRONIC=$balanceSheetRonic; TargetRONIC=$targetRonic
        TerminalValue=$tv
    }
    [pscustomobject]@{ Outcome=$Outcome; Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityValue=$equityValue; UnflooredPerShare=$perShare; PerShare=[math]::Max([double]$perShare,0); ExcessAdded=$ExcessAssets }
}

function Get-ValueAtRate([pscustomobject]$Result,[decimal]$rate) {
    if ($Result.Outcome.Id -eq 'O5') {
        [decimal]$v = $Result.Rows[0].OwnerCash/(1+$rate)/$Shares
        if($v-lt0){return [decimal]0}else{return $v}
    }
    [decimal]$pv=0
    foreach($row in $Result.Rows){ $pv += $row.OwnerCash/(Get-DiscountFactor $rate $row.T) }
    [decimal]$tv = $Result.Terminal.OwnerCash/($rate-$Result.Terminal.G)
    $pv += $tv/(Get-DiscountFactor $rate 10) + $ExcessAssets
    return $pv/$Shares
}

function Add-PartitionFlags([pscustomobject]$Result) {
    $rows=$Result.Rows
    $o4Resolved=$false
    foreach($row in $rows){
        $t=$row.T
        [decimal]$rollingLegal=0
        [decimal]$rollingPreLiabilityOCF=0
        $start=[math]::Max(0,$t-3)
        for($j=$start;$j -lt $t;$j++){
            $rollingLegal += $rows[$j].ExtraLegal
            $rollingPreLiabilityOCF += $rows[$j].OwnerCash + $rows[$j].ExtraLegal*(1-$Result.Outcome.TaxRate[$j]*[decimal]0.5)
        }
        [decimal]$ratio=if($rollingPreLiabilityOCF-gt0){$rollingLegal/$rollingPreLiabilityOCF}else{0}
        $mtP7P10 = if($t-ge10){($rows[6..9] | Measure-Object MedTechMargin -Average).Average}else{0}
        $ocmP7P10 = if($t-ge10){($rows[6..9] | Measure-Object OwnerCashMargin -Average).Average}else{0}
        $twoIMContractions = 0
        if($t-ge3 -and $rows[$t-2].IMContraction -eq 1 -and $row.IMContraction -eq 1){$twoIMContractions=1}
        $o4Threshold = (($t-le5 -and $row.CumExtraLegal-gt15000) -or ($ratio-gt[decimal]0.30)) -and $row.ForcedAction-eq1
        if($o4Threshold){$o4Resolved=$true}
        # P6 supplies the replacement/contraction checkpoint; P10 supplies the P7-P10 averages.
        # Final O1/O3 assignment therefore becomes observable at P10, while the P6 inputs are shown.
        $o1Pass = $false
        $o3Pass = $false
        if($t-eq10){
            $minPlatformsP7P10=($rows[6..9] | Measure-Object Platforms -Minimum).Minimum
            $p6TwoIMContractions=[int]($rows[4].IMContraction-eq1 -and $rows[5].IMContraction-eq1)
            $mtP4P6=($rows[3..5]|Measure-Object MedTechMargin -Average).Average
            $o1Pass=($rows[5].RenewalCoverage-ge1 -and $minPlatformsP7P10-ge2 -and $mtP7P10-ge[decimal]0.15 -and $ocmP7P10-ge[decimal]0.20)
            $o3Pass=($rows[5].RenewalCoverage-lt1 -and ($p6TwoIMContractions-eq1 -or $mtP4P6-le[decimal]0.12) -and $ocmP7P10-le[decimal]0.15)
        }
        $row | Add-Member NoteProperty RollingLegalRatio $ratio
        $row | Add-Member NoteProperty TwoIMContractions $twoIMContractions
        $row | Add-Member NoteProperty O5Pass ([int]($row.Distress-eq1))
        $row | Add-Member NoteProperty O4Pass ([int]$o4Resolved)
        $row | Add-Member NoteProperty O1Pass ([int]$o1Pass)
        $row | Add-Member NoteProperty O3Pass ([int]$o3Pass)
    }
}

$Results = [ordered]@{}
foreach($o in $Outcomes){
    $main=Invoke-Scenario $o $false $false
    Add-PartitionFlags $main
    $zero=Invoke-Scenario $o $true $false
    $prefade=if($o.Id-ne'O5'){Invoke-Scenario $o $false $true}else{$main}
    $Results[$o.Id]=[pscustomobject]@{Main=$main;Zero=$zero;PreFade=$prefade}
}

# Known-calculation check required by the analytical policy.
[decimal]$known = [decimal]100/(1+[decimal]0.10)
if([math]::Abs([double]($known-[decimal]90.90909090909090909090909091))-gt1e-12){throw 'Decimal arithmetic self-test failed'}

function Show-Outcome([string]$id){
    $bundle=$Results[$id]; $r0=$bundle.Main
    "`n$id $($r0.Outcome.Name)"
    $r0.Rows | Select-Object T,End,@{n='IM';e={[math]::Round($_.IM,0)}},@{n='MTxO';e={[math]::Round($_.MTExOrtho,0)}},@{n='Ortho';e={[math]::Round($_.Ortho,0)}},@{n='Revenue';e={[math]::Round($_.Revenue,0)}},@{n='EBIT';e={[math]::Round($_.EBIT,0)}},@{n='Interest';e={[math]::Round($_.Interest,0)}},@{n='Legal';e={[math]::Round($_.ExtraLegal,0)}},@{n='Tax';e={[math]::Round($_.Tax,0)}},@{n='NI';e={[math]::Round($_.NetIncome,0)}} | Format-Table -AutoSize
    $r0.Rows | Select-Object T,@{n='D&A';e={[math]::Round($_.DA,0)}},@{n='Capex';e={[math]::Round($_.Capex,0)}},@{n='TradeWC';e={[math]::Round($_.TradeWC,0)}},@{n='TalcWC';e={[math]::Round($_.TalcWC,0)}},@{n='OtherReinv';e={[math]::Round($_.OtherReinvestment,0)}},@{n='NetInvest';e={[math]::Round($_.NetInvestment,0)}},@{n='NetBorrow';e={[math]::Round($_.NetBorrowing,0)}},@{n='OwnerCash';e={[math]::Round($_.OwnerCash,0)}},@{n='OCMargin';e={('{0:P1}' -f $_.OwnerCashMargin)}},@{n='SBC';e={[math]::Round($_.SBC,0)}} | Format-Table -AutoSize
    $r0.Rows | Select-Object T,@{n='SBC';e={[math]::Round($_.SBC,0)}},@{n='DebtOpen';e={[math]::Round($_.OpeningDebt,0)}},@{n='DebtClose';e={[math]::Round($_.ClosingDebt,0)}},@{n='InvestedCapital';e={[math]::Round($_.ClosingIC,0)}} | Format-Table -AutoSize
    $r0.Rows | Select-Object T,Distress,@{n='CumLegal';e={[math]::Round($_.CumExtraLegal,0)}},@{n='Legal3Y/PreOCF';e={('{0:P1}' -f $_.RollingLegalRatio)}},ForcedAction,@{n='Renewal';e={('{0:P0}' -f $_.RenewalCoverage)}},Platforms,@{n='MTMargin';e={('{0:P1}' -f $_.MedTechMargin)}},TwoIMContractions,@{n='OCMargin';e={('{0:P1}' -f $_.OwnerCashMargin)}},O5Pass,O4Pass,O1Pass,O3Pass | Format-Table -AutoSize
    if($r0.Terminal){$r0.Terminal | Format-List}
}

"Decimal test: 100/1.10 = $known"
"r=$R; Treasury=$Treasury10Y; ERP=$ImpliedERP; opening IC=$OpeningInvestedCapital; L=$L"
"P1 fractions: guided Q4=$Q4RemainingFraction; FY2027=$FY27IncludedFraction"
[decimal]$guidanceRevenue=[decimal]101200
[decimal]$q3AnnualRevenue=[decimal]25399*4
[decimal]$q3AnnualDA=([decimal]6080-[decimal]3963)*4
[decimal]$q3AnnualCapex=([decimal]3732-[decimal]2370)*4
[decimal]$q3NormalizedNI=([decimal]6339-[decimal]1240*(1-[decimal]0.1725))*4
[decimal]$q3NormalizedMargin=$q3NormalizedNI/$q3AnnualRevenue
"P1 comparators: FY26 revenue guidance=$guidanceRevenue; Q3 annualized revenue=$q3AnnualRevenue; normalized NI=$q3NormalizedNI ($('{0:P1}'-f$q3NormalizedMargin)); D&A=$q3AnnualDA; capex=$q3AnnualCapex; tax guidance midpoint=17.25%"
$summary=@()
foreach($id in $Results.Keys){
    $b=$Results[$id]; $m=$b.Main
    $summary += [pscustomobject]@{
        ID=$id; Name=$m.Outcome.Name; Probability=$m.Outcome.Probability
        PerShare=$m.PerShare; ZeroBorrowPerShare=$b.Zero.PerShare
        RateMinus100=Get-ValueAtRate $m ($R-[decimal]0.01)
        RatePlus100=Get-ValueAtRate $m ($R+[decimal]0.01)
        PreFadePerShare=$b.PreFade.PerShare; Unfloored=$m.UnflooredPerShare
        PVExplicit=$m.PVExplicit; PVTerminal=$m.PVTerminal
    }
}
$summary | Format-Table ID,Name,@{n='P';e={('{0:P1}' -f $_.Probability)}},@{n='Value';e={('{0:N2}' -f $_.PerShare)}},@{n='NoBorrow';e={('{0:N2}' -f $_.ZeroBorrowPerShare)}},@{n='r-100bp';e={('{0:N2}' -f $_.RateMinus100)}},@{n='r+100bp';e={('{0:N2}' -f $_.RatePlus100)}},@{n='PreFade';e={('{0:N2}' -f $_.PreFadePerShare)}},@{n='Unfloored';e={('{0:N2}' -f $_.Unfloored)}} -AutoSize
$Results.Values | ForEach-Object {
    $p1=$_.Main.Rows[0]
    [pscustomobject]@{ID=$_.Main.Outcome.Id; Revenue=$p1.Revenue; VsGuide=$p1.Revenue/$guidanceRevenue-1; VsRun=$p1.Revenue/$q3AnnualRevenue-1; NIMargin=$p1.NetIncome/$p1.Revenue; DA=$p1.DA; DAVsRun=$p1.DA/$q3AnnualDA-1; Capex=$p1.Capex; CapexVsRun=$p1.Capex/$q3AnnualCapex-1; TaxRate=$_.Main.Outcome.TaxRate[0]}
} | Format-Table ID,@{n='Revenue';e={('{0:N0}'-f$_.Revenue)}},@{n='vsGuide';e={('{0:P1}'-f$_.VsGuide)}},@{n='vsRun';e={('{0:P1}'-f$_.VsRun)}},@{n='NIMargin';e={('{0:P1}'-f$_.NIMargin)}},@{n='D&A';e={('{0:N0}'-f$_.DA)}},@{n='D&A_vsRun';e={('{0:P1}'-f$_.DAVsRun)}},@{n='Capex';e={('{0:N0}'-f$_.Capex)}},@{n='Capex_vsRun';e={('{0:P1}'-f$_.CapexVsRun)}},@{n='TaxAssump';e={('{0:P2}'-f$_.TaxRate)}} -AutoSize
$summary | Format-Table ID,@{n='PVExplicit';e={('{0:N0}' -f $_.PVExplicit)}},@{n='PVTerminal';e={('{0:N0}' -f $_.PVTerminal)}},@{n='Excess';e={('{0:N0}' -f $Results[$_.ID].Main.ExcessAdded)}},@{n='EquityValue';e={('{0:N0}' -f $Results[$_.ID].Main.EquityValue)}} -AutoSize
$Results.Values | ForEach-Object {
    if($_.Main.Terminal){
        [pscustomobject]@{ID=$_.Main.Outcome.Id; Revenue=$_.Main.Terminal.Revenue; NetIncome=$_.Main.Terminal.NetIncome; DA=$_.Main.Terminal.DA; Capex=$_.Main.Terminal.Capex; WC=$_.Main.Terminal.WC; Other=$_.Main.Terminal.OtherReinvestment; NetInvestment=$_.Main.Terminal.NetInvestment; NetBorrowing=$_.Main.Terminal.NetBorrowing; OwnerCash=$_.Main.Terminal.OwnerCash; ReinvestmentRate=$_.Main.Terminal.ReinvestmentRate; RONIC=$_.Main.Terminal.ImpliedRONIC}
    }
} | Format-Table ID,@{n='TermRev';e={('{0:N0}'-f$_.Revenue)}},@{n='TermNI';e={('{0:N0}'-f$_.NetIncome)}},@{n='D&A';e={('{0:N0}'-f$_.DA)}},@{n='Capex';e={('{0:N0}'-f$_.Capex)}},@{n='WC';e={('{0:N0}'-f$_.WC)}},@{n='Other';e={('{0:N0}'-f$_.Other)}},@{n='NetInv';e={('{0:N0}'-f$_.NetInvestment)}},@{n='NetBorrow';e={('{0:N0}'-f$_.NetBorrowing)}},@{n='OCF';e={('{0:N0}'-f$_.OwnerCash)}},@{n='Reinv%';e={('{0:P1}'-f$_.ReinvestmentRate)}},@{n='RONIC';e={('{0:P2}'-f$_.RONIC)}} -AutoSize
[decimal]$weighted=0
foreach($x in $summary){$weighted += $x.Probability*$x.PerShare}
"Probability-weighted scenario value per share: $('{0:N2}' -f $weighted)"
[decimal]$weightedLowRate=0; [decimal]$weightedHighRate=0; [decimal]$weightedPreFade=0; [decimal]$weightedNoBorrow=0
foreach($x in $summary){$weightedLowRate+=$x.Probability*$x.RateMinus100; $weightedHighRate+=$x.Probability*$x.RatePlus100; $weightedPreFade+=$x.Probability*$x.PreFadePerShare; $weightedNoBorrow+=$x.Probability*$x.ZeroBorrowPerShare}
"Weighted sensitivities: r-100bp=$('{0:N2}'-f$weightedLowRate); r+100bp=$('{0:N2}'-f$weightedHighRate); pre-fade ratios=$('{0:N2}'-f$weightedPreFade); no net borrowing=$('{0:N2}'-f$weightedNoBorrow)"

if($View -eq 'All'){foreach($id in $Results.Keys){Show-Outcome $id}}
elseif($View -ne 'Summary'){Show-Outcome $View}
