$ErrorActionPreference = 'Stop'

# MOH refute-stage independent recomputation.
# Valuation date: 2026-11-15. Units: USD millions except per-share data.
# This script imports only the model's stated driver register, then calculates
# the statements, owner-cash bridge, balance sheet, terminal value and DCF with
# a separate implementation. It does not read the model-stage schedule rows.

$smoke = [decimal]7 / [decimal]4
if ($smoke -ne [decimal]1.75) { throw 'Decimal arithmetic smoke test failed.' }
function AD([string]$x) { [decimal]$x }
function AArr([string]$x) { @($x.Split(',') | ForEach-Object { AD $_.Trim() }) }

# Baseline reconstruction: FY2025 + 9M26 - 9M25.
$base = [ordered]@{
    Revenue = @((AD '45426'), (AD '32752'), (AD '34051'))
    Premium = @((AD '43052'), (AD '30873'), (AD '32337'))
    NetIncome = @((AD '472'), (AD '112'), (AD '632'))
    DA = @((AD '195'), (AD '117'), (AD '151'))
    Capex = @((AD '101'), (AD '94'), (AD '102'))
    SBC = @((AD '47'), (AD '85'), (AD '27'))
    WCInvestment = @((AD '1289'), (AD '-297'), (AD '1082'))
    Acquisitions = @((AD '245'), (AD '0'), (AD '245'))
    NetBorrowing = @((AD '850'), (AD '0'), (AD '740'))
}
$ttm = [ordered]@{}
foreach ($key in $base.Keys) {
    $ttm[$key] = $base[$key][0] + $base[$key][1] - $base[$key][2]
}
$ttm.OwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex -
    $ttm.WCInvestment - $ttm.Acquisitions + $ttm.NetBorrowing

# Independently entered common valuation inputs.
$valuationDate = [datetime]'2026-11-15'
$treasury = AD '0.0515'
$erp = AD '0.0441'
$auditR = $treasury + $erp
$g = AD '0.0300'
$sharesAudit = AD '52.5'
$excessAudit = AD '208'
$debt0 = AD '3771'
$equity0 = AD '4155'
$ic0 = $debt0 + $equity0 - $excessAudit
$auditL = $debt0 / $ic0
$nwc0 = (AD '4479') + (AD '4100') - $excessAudit + (AD '3359') + (AD '576') - (AD '7394')
$fixed0 = (AD '324') + (AD '2073')
$other0 = (AD '345') + (AD '267') + (AD '129') - (AD '179') - (AD '153')
$capitalRatio = $ic0 / $ttm.Revenue
$nwcRatio = $nwc0 / $ttm.Revenue
$operatingFinancialAssetRatio = ((AD '4479') + (AD '4100') + (AD '345') - $excessAudit) / $ttm.Premium

# Import the model stage's stated outcome drivers. Suppress its schedules. The
# audit implementation below neither calls Build-Model nor reads $results.
$null = . .\03-model-dcf.ps1

function Audit-Outcome($inputScenario, [bool]$holdPreFade = $false) {
    $s = [ordered]@{}
    foreach ($key in $inputScenario.Keys) {
        if ($inputScenario[$key] -is [array]) { $s[$key] = @($inputScenario[$key]) }
        else { $s[$key] = $inputScenario[$key] }
    }
    if ($holdPreFade) {
        foreach ($key in @('MedRate','MedVol','McRate','McVol','MktRate','MktVol','MedMcr','McMcr','MktMcr','Ga','Da','Capex','Tax','InvestYield','InterestRate')) {
            foreach ($j in 5..9) { $s[$key][$j] = $s[$key][4] }
        }
    }

    $q4AnnualMed = (AD '8.947') * (AD '4000')
    $q4AnnualMc = (AD '1.550') * (AD '4000')
    $q4AnnualMkt = (AD '0.624') * (AD '4000')
    $q4AnnualOther = (AD '0.006') * (AD '4000')
    $stub = (AD '46') / (AD '365')
    $next = (AD '319') / (AD '365')
    [decimal]$med = $stub*$q4AnnualMed + $next*$s.Annual2027[0]
    [decimal]$mc = $stub*$q4AnnualMc + $next*$s.Annual2027[1]
    [decimal]$mkt = $stub*$q4AnnualMkt + $next*$s.Annual2027[2]
    [decimal]$otherPremium = $stub*$q4AnnualOther + $next*$s.Annual2027[3]
    [decimal]$priorRevenue = $ttm.Revenue
    [decimal]$priorPremium = $ttm.Premium
    [decimal]$openingDebt = $debt0
    [decimal]$openingIC = $ic0
    [decimal]$nwc = $nwc0
    [decimal]$fixed = $fixed0
    [decimal]$otherNet = $other0
    $rows = @()

    foreach ($i in 0..9) {
        if ($i -gt 0) {
            $med *= ((AD '1')+$s.MedRate[$i]) * ((AD '1')+$s.MedVol[$i])
            $mc *= ((AD '1')+$s.McRate[$i]) * ((AD '1')+$s.McVol[$i])
            $mkt *= ((AD '1')+$s.MktRate[$i]) * ((AD '1')+$s.MktVol[$i])
        }
        [decimal]$premium = $med + $mc + $mkt + $otherPremium
        [decimal]$openingFinancial = $priorPremium * $operatingFinancialAssetRatio
        [decimal]$endingFinancial = $premium * $operatingFinancialAssetRatio
        [decimal]$investmentIncome = (($openingFinancial+$endingFinancial)/(AD '2'))*$s.InvestYield[$i]
        [decimal]$premiumTax = $premium*(AD '0.048')
        [decimal]$otherRevenue = $premium*(AD '0.002')
        [decimal]$revenue = $premium + $premiumTax + $investmentIncome + $otherRevenue
        [decimal]$medical = $med*$s.MedMcr[$i] + $mc*$s.McMcr[$i] + $mkt*$s.MktMcr[$i]
        [decimal]$ga = $revenue*$s.Ga[$i]
        [decimal]$da = $revenue*$s.Da[$i]
        [decimal]$operatingIncome = $revenue - $medical - $premiumTax -
            $otherRevenue*(AD '0.90') - $ga - $da - $revenue*(AD '0.001')
        [decimal]$interest = $openingDebt*$s.InterestRate[$i]
        [decimal]$pretax = $operatingIncome-$interest
        [decimal]$tax = $pretax*$s.Tax[$i]
        [decimal]$netIncome = $pretax-$tax
        [decimal]$capex = $revenue*$s.Capex[$i]
        [decimal]$endingIC = $capitalRatio*$revenue + $revenue*$s.StressCapital[$i]
        [decimal]$netInvestment = $endingIC-$openingIC
        [decimal]$wcInvestment = $nwcRatio*($revenue-$priorRevenue)
        [decimal]$otherReinvestment = $netInvestment-($capex-$da)-$wcInvestment
        [decimal]$netBorrowing = $s.L*$netInvestment
        [decimal]$ownerCash = $netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        [decimal]$endDebt = $openingDebt+$netBorrowing
        [decimal]$endEquity = $endingIC-$endDebt
        [decimal]$endNwc = $nwc+$wcInvestment
        [decimal]$endFixed = $fixed+$capex-$da
        [decimal]$endOther = $otherNet+$otherReinvestment

        # Three independent balance-sheet/cash-flow identities.
        $componentError = ($endNwc+$endFixed+$endOther)-$endingIC
        $capitalError = ($endDebt+$endEquity)-$endingIC
        $equityRollError = ($endEquity-($openingIC-$openingDebt))-($netIncome-$ownerCash)
        if ([math]::Abs($componentError) -gt (AD '0.0000001')) { throw "$($s.ID) component balance error" }
        if ([math]::Abs($capitalError) -gt (AD '0.0000001')) { throw "$($s.ID) capital balance error" }
        if ([math]::Abs($equityRollError) -gt (AD '0.0000001')) { throw "$($s.ID) equity roll error" }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; Premium=$premium; Pretax=$pretax;
            NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wcInvestment;
            Other=$otherReinvestment; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
            EndingIC=$endingIC; EndingDebt=$endDebt; EndingEquity=$endEquity;
            ComponentError=$componentError; CapitalError=$capitalError; EquityRollError=$equityRollError;
            Med=$med; Mc=$mc; Mkt=$mkt
        }
        $priorRevenue=$revenue; $priorPremium=$premium; $openingDebt=$endDebt; $openingIC=$endingIC
        $nwc=$endNwc; $fixed=$endFixed; $otherNet=$endOther
    }

    $last=$rows[-1]
    [decimal]$premium11=$last.Premium*((AD '1')+$g)
    [decimal]$med11=$last.Med*((AD '1')+$g)
    [decimal]$mc11=$last.Mc*((AD '1')+$g)
    [decimal]$mkt11=$last.Mkt*((AD '1')+$g)
    [decimal]$investmentIncome11=(($last.Premium+$premium11)/(AD '2'))*$operatingFinancialAssetRatio*$s.InvestYield[9]
    [decimal]$premiumTax11=$premium11*(AD '0.048')
    [decimal]$otherRevenue11=$premium11*(AD '0.002')
    [decimal]$revenue11=$premium11+$premiumTax11+$investmentIncome11+$otherRevenue11
    [decimal]$medical11=$med11*$s.MedMcr[9]+$mc11*$s.McMcr[9]+$mkt11*$s.MktMcr[9]
    [decimal]$da11=$revenue11*$s.Da[9]
    [decimal]$capex11=$revenue11*$s.Capex[9]
    [decimal]$op11=$revenue11-$medical11-$premiumTax11-$otherRevenue11*(AD '0.90')-
        $revenue11*$s.Ga[9]-$da11-$revenue11*(AD '0.001')
    [decimal]$pretax11=$op11-$last.EndingDebt*$s.InterestRate[9]
    [decimal]$netIncome11=$pretax11*((AD '1')-$s.Tax[9])
    [decimal]$endingIC11=$capitalRatio*$revenue11
    [decimal]$netInvestment11=$endingIC11-$last.EndingIC
    [decimal]$wc11=$nwcRatio*($revenue11-$last.Revenue)
    [decimal]$other11=$netInvestment11-($capex11-$da11)-$wc11
    [decimal]$borrow11=$s.L*$netInvestment11
    [decimal]$owner11=$netIncome11+$da11-$capex11-$wc11-$other11+$borrow11
    [decimal]$nopat11=$op11*((AD '1')-$s.Tax[9])

    [decimal]$factor=AD '1'; [decimal]$pvExplicit=AD '0'
    foreach ($row in $rows) { $factor*=((AD '1')+$auditR); $pvExplicit+=$row.OwnerCash/$factor }
    [decimal]$tv=$owner11/($auditR-$g)
    [decimal]$pvTerminal=$tv/$factor
    [decimal]$unfloored=($pvExplicit+$pvTerminal+$excessAudit)/$sharesAudit
    [decimal]$value=if ($unfloored -lt (AD '0')) { AD '0' } else { $unfloored }
    [pscustomobject]@{
        Rows=$rows; Value=$value; Unfloored=$unfloored; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal;
        TerminalRevenue=$revenue11; TerminalOwnerCash=$owner11; TerminalNetInvestment=$netInvestment11;
        TerminalNopat=$nopat11; TerminalRoc=$nopat11/$last.EndingIC;
        TerminalReinvestment=$netInvestment11/$nopat11
    }
}

function Audit-CapitalBreak {
    [decimal]$p1Pretax=(AD '43200')*(AD '-0.03')
    [decimal]$p1Net=$p1Pretax*((AD '1')-(AD '0.255'))
    [decimal]$p1Owner=$p1Net+(AD '160')-(AD '130')-(AD '300')-(AD '500')
    [decimal]$p2Pretax=(AD '20000')*(AD '-0.05')
    [decimal]$p2Net=$p2Pretax*((AD '1')-(AD '0.255'))
    [decimal]$p2Owner=$p2Net+(AD '70')-(AD '50')-(AD '-200')-(AD '400')
    [decimal]$f1=(AD '1')+$auditR; [decimal]$f2=$f1*((AD '1')+$auditR)
    [decimal]$unfloored=($p1Owner/$f1+$p2Owner/$f2+$excessAudit)/$sharesAudit
    [pscustomobject]@{P1=$p1Owner;P2=$p2Owner;Unfloored=$unfloored;Value=(AD '0')}
}

Write-Output "Decimal smoke test: $smoke"
Write-Output 'Baseline recomputation (FY2025 + 9M26 - 9M25)'
foreach ($key in $ttm.Keys) { Write-Output ('{0,-18} {1,12:N3}' -f $key,[double]$ttm[$key]) }
Write-Output ('r = {0:P6} + {1:P6} = {2:P6}' -f [double]$treasury,[double]$erp,[double]$auditR)
Write-Output ('Opening balance: NWC {0:N3} + fixed/intangibles {1:N3} + other {2:N3} = IC {3:N3}; L {4:P10}' -f [double]$nwc0,[double]$fixed0,[double]$other0,[double]$ic0,[double]$auditL)

$auditResults=[ordered]@{}
[decimal]$weightedAudit=AD '0'; [decimal]$probabilityAudit=AD '0'
foreach ($id in @('O1','O2','O3','O4')) {
    $out=Audit-Outcome $scenarios[$id]
    $pre=Audit-Outcome $scenarios[$id] $true
    $auditResults[$id]=$out
    $weightedAudit += $scenarios[$id].Probability*$out.Value
    $probabilityAudit += $scenarios[$id].Probability
    $maxBalance=($out.Rows | ForEach-Object { [math]::Abs($_.ComponentError)+[math]::Abs($_.CapitalError)+[math]::Abs($_.EquityRollError) } | Measure-Object -Maximum).Maximum
    Write-Output ('{0} value {1:N8}; PV explicit {2:N6}; PV terminal {3:N6}; pre-fade {4:N8}; terminal ROC {5:P8}; max balance error {6}' -f
        $id,[double]$out.Value,[double]$out.PvExplicit,[double]$out.PvTerminal,[double]$pre.Value,[double]$out.TerminalRoc,$maxBalance)
}
$o5Audit=Audit-CapitalBreak
$weightedAudit += (AD '0.02')*$o5Audit.Value
$probabilityAudit += AD '0.02'
Write-Output ('O5 unfloored {0:N8}; floored {1:N2}; P1 {2:N3}; P2 {3:N3}' -f [double]$o5Audit.Unfloored,[double]$o5Audit.Value,[double]$o5Audit.P1,[double]$o5Audit.P2)
Write-Output ('Probability total {0:N12}; weighted value {1:N8}' -f [double]$probabilityAudit,[double]$weightedAudit)

# Applied O5 timing correction. The second funding flow is explicitly described
# as ending at the June 15, 2028 maturity/event, 19 months after valuation,
# rather than the second November anniversary. The no-tax-benefit calculation
# below is an unapplied sensitivity: Molina reports deferred-tax assets and an
# intercompany tax-allocation arrangement, but realization in O5 is unresolved.
[decimal]$annualFactor=(AD '1')+$auditR
[decimal]$oldP2Factor=$annualFactor*$annualFactor
[decimal]$june2028Factor=[decimal][math]::Pow([double]$annualFactor,([double]19/[double]12))
[decimal]$timingEffect=($o5Audit.P2/$june2028Factor-$o5Audit.P2/$oldP2Factor)/$sharesAudit
[decimal]$timingCorrectedO5Unfloored=$o5Audit.Unfloored+$timingEffect
[decimal]$p1NoBenefit=(AD '-1296')+(AD '160')-(AD '130')-(AD '300')-(AD '500')
[decimal]$p2NoBenefit=(AD '-1000')+(AD '70')-(AD '50')-(AD '-200')-(AD '400')
[decimal]$taxEffect=(($p1NoBenefit-$o5Audit.P1)/$annualFactor+($p2NoBenefit-$o5Audit.P2)/$june2028Factor)/$sharesAudit
[decimal]$correctedO5Unfloored=($p1NoBenefit/$annualFactor+$p2NoBenefit/$june2028Factor+$excessAudit)/$sharesAudit
Write-Output ('O5 applied timing: effect {0:N8}/share; timing-corrected unfloored {1:N8}; floor 0.00' -f [double]$timingEffect,[double]$timingCorrectedO5Unfloored)
Write-Output ('O5 unapplied no-tax-benefit sensitivity: incremental effect {0:N8}/share; unfloored after both issues {1:N8}; floor 0.00' -f [double]$taxEffect,[double]$correctedO5Unfloored)

# Exact effect if the unproven $208 excess-asset judgment were reduced to zero.
$assetEffectPerShare = -$excessAudit/$sharesAudit
$assetWeightedEffect = $assetEffectPerShare*(AD '0.98') # O5 remains at its zero floor.
Write-Output ('No-excess-asset bound: O1-O4 {0:N8}/share; O5 0.00 at floor; weighted {1:N8}/share' -f [double]$assetEffectPerShare,[double]$assetWeightedEffect)

if ($ttm.Revenue -ne (AD '44127') -or $ttm.OwnerCash -ne (AD '220')) { throw 'Baseline audit failed.' }
if ($auditR -ne (AD '0.0956')) { throw 'Rate audit failed.' }
if ($probabilityAudit -ne (AD '1')) { throw 'Probability audit failed.' }
if ([decimal]::Round($weightedAudit,2) -ne (AD '98.06')) { throw 'Weighted value audit failed.' }
Write-Output 'All independent refute-stage checks passed.'
