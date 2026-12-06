# Aurora Innovation (AUR) - Stage 04 independent recomputation and corrections
# All monetary figures are USD millions except per-share amounts.
# Inputs are restated here; this script does not import the Stage 03 model.

$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]$Value }
function MinD([decimal]$A,[decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function Floor0([decimal]$A) { if ($A -lt 0) { D '0' } else { $A } }

$sanity = ((D '7') + (D '3')) / (D '2')
if ($sanity -ne (D '5')) { throw 'Decimal arithmetic sanity check failed.' }

# Reported baseline inputs: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = @((D '3'),(D '6'),(D '2'))
    NetIncome = @((D '-816'),(D '-727'),(D '-610'))
    DA = @((D '30'),(D '18'),(D '17'))
    Capex = @((D '31'),(D '92'),(D '23'))
    WCInvestment = @((D '-58'),(D '0'),(D '-40'))
    SBC = @((D '188'),(D '160'),(D '140'))
}

$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
}
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment

# Common valuation inputs.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = D '0.0488'
$erp = D '0.0441'
$r = $treasury10Y + $erp
$taxRate = D '0.21'
$nolOffset = D '0.80'
$openingNol = D '2688'
$openingIC = D '1762'
$priorRevenue = D '7'
$grossShares = D '2211.447857'
$sharesExOptions = D '2134.447857' # basic + RSUs + earnouts
$optionShares = D '77'
$optionStrike = D '2.26'
$optionProceeds = $optionShares * $optionStrike
$modeledExcessAssets = D '34'
$correctedExcessAssets = D '0'
$probabilities = @((D '0.28'),(D '0.37'),(D '0.25'),(D '0.10'))
$probabilitySum = (D '0')
foreach ($p in $probabilities) { $probabilitySum += $p }

$discountFactors = @()
$factor = D '1'
1..10 | ForEach-Object { $factor *= ((D '1') + $r); $discountFactors += $factor }

function New-OperatingCase {
    param(
        [string]$ID,
        [decimal[]]$Revenue,
        [decimal[]]$GrossMargin,
        [decimal[]]$Rnd,
        [decimal[]]$Sga,
        [decimal[]]$DA,
        [decimal[]]$Capex,
        [decimal]$WCRatio,
        [decimal]$TerminalGrowth,
        [decimal]$ExcessAssets,
        [bool]$UseCorrectTerminalFormula,
        [decimal]$OpeningInvestedCapital = $openingIC
    )
    $rows = @()
    $nol = $openingNol
    $previousRevenue = $priorRevenue
    $ic = $OpeningInvestedCapital
    $pvExplicit = D '0'
    $factor = D '1'
    for ($i=0; $i -lt 10; $i++) {
        $ebit = $Revenue[$i]*$GrossMargin[$i] - $Rnd[$i] - $Sga[$i]
        $tax = D '0'
        if ($ebit -lt 0) {
            $nol += -$ebit
        } elseif ($ebit -gt 0) {
            $used = MinD $nol ($ebit*$nolOffset)
            $tax = ($ebit-$used)*$taxRate
            $nol -= $used
        }
        $ni = $ebit-$tax
        $wc = ($Revenue[$i]-$previousRevenue)*$WCRatio
        $netInvestment = $Capex[$i]-$DA[$i]+$wc
        $ownerCash = $ni+$DA[$i]-$Capex[$i]-$wc
        $ic += $netInvestment
        $factor *= ((D '1')+$r)
        $pv = $ownerCash/$factor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue[$i]; GrossMargin=$GrossMargin[$i]
            EBIT=$ebit; Tax=$tax; NetIncome=$ni; DA=$DA[$i]; Capex=$Capex[$i]
            WC=$wc; NetInvestment=$netInvestment; OwnerCash=$ownerCash
            InvestedCapital=$ic; DiscountFactor=$factor; PV=$pv; EndNol=$nol
        }
        $previousRevenue=$Revenue[$i]
    }
    $p10=$rows[9]
    $terminalRevenue=$p10.Revenue*((D '1')+$TerminalGrowth)
    $terminalNopat=D '0'; $terminalNetInvestment=D '0'; $terminalOwnerCash=D '0'; $terminalValue=D '0'; $pvTerminal=D '0'
    if ($TerminalGrowth -gt 0) {
        $terminalEbit=$terminalRevenue*($p10.GrossMargin-$Rnd[9]/$p10.Revenue-$Sga[9]/$p10.Revenue)
        $terminalNopat=$terminalEbit*((D '1')-$taxRate)
        $p10Nopat=$p10.EBIT*((D '1')-$taxRate)
        $terminalNetInvestment = if ($UseCorrectTerminalFormula) {
            $TerminalGrowth*$terminalNopat/$r
        } else {
            $TerminalGrowth*$p10Nopat/$r
        }
        $terminalOwnerCash=$terminalNopat-$terminalNetInvestment
        $terminalValue=$terminalOwnerCash/($r-$TerminalGrowth)
        $pvTerminal=$terminalValue/$p10.DiscountFactor
    }
    $unfloored=$pvExplicit+$pvTerminal+$ExcessAssets
    [pscustomobject]@{
        ID=$ID; Rows=$rows; PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue
        TerminalNopat=$terminalNopat; TerminalNetInvestment=$terminalNetInvestment
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; UnflooredEquity=$unfloored
        Equity=(Floor0 $unfloored); PerShare=(Floor0 $unfloored)/$grossShares
    }
}

$o1Revenue=@((D '190.3125'),(D '1000'),(D '2600'),(D '5000'),(D '5650'),(D '5950'),(D '6100'),(D '6250'),(D '6350'),(D '6500'))
$o1GM=@((D '0'),(D '0.30'),(D '0.45'),(D '0.45'),(D '0.48'),(D '0.50'),(D '0.51'),(D '0.51'),(D '0.505'),(D '0.50'))
$o1Rnd=@((D '800'),(D '820'),(D '800'),(D '800'),(D '790'),(D '785'),(D '780'),(D '775'),(D '770'),(D '770'))
$o1Sga=@((D '180'),(D '200'),(D '250'),(D '400'),(D '420'),(D '440'),(D '450'),(D '460'),(D '470'),(D '480'))
$o1DA=@((D '35'),(D '70'),(D '90'),(D '100'),(D '105'),(D '110'),(D '115'),(D '120'),(D '125'),(D '130'))
$o1Capex=@((D '179'),(D '50'),(D '40'),(D '50'),(D '100'),(D '160'),(D '230'),(D '310'),(D '400'),(D '475'))

$o2Revenue=@((D '138.8471503546511627906976743'),(D '266'),(D '507.5'),(D '943.75'),(D '1262.5'),(D '1475'),(D '1602.5'),(D '1687.5'),(D '1761.875'),(D '1825.625'))
$o2GM=@((D '-0.20'),(D '0.10'),(D '0.30'),(D '0.40'),(D '0.38'),(D '0.36'),(D '0.35'),(D '0.34'),(D '0.335'),(D '0.33'))
$o2Rnd=@((D '780'),(D '600'),(D '400'),(D '300'),(D '260'),(D '240'),(D '230'),(D '225'),(D '220'),(D '220'))
$o2Sga=@((D '145'),(D '150'),(D '150'),(D '130'),(D '140'),(D '150'),(D '155'),(D '160'),(D '165'),(D '175'))
$o2DA=@((D '30'),(D '50'),(D '65'),(D '80'),(D '85'),(D '90'),(D '95'),(D '90'),(D '80'),(D '72'))
$o2Capex=@((D '179'),(D '150'),(D '120'),(D '100'),(D '90'),(D '85'),(D '90'),(D '95'),(D '105'),(D '110'))

$o3Revenue=@((D '61.6960670029556650246305410'),(D '55'),(D '50'),(D '45'),(D '43'),(D '45'),(D '47'),(D '49'),(D '50'),(D '50.5'))
$o3GM=@((D '-0.20'),(D '0'),(D '0.20'),(D '0.50'),(D '0.60'),(D '0.65'),(D '0.68'),(D '0.69'),(D '0.70'),(D '0.70'))
$o3Rnd=@((D '650'),(D '350'),(D '150'),(D '60'),(D '40'),(D '30'),(D '27'),(D '25'),(D '25.2'),(D '25.35'))
$o3Sga=@((D '120'),(D '80'),(D '50'),(D '30'),(D '20'),(D '18'),(D '17'),(D '16'),(D '15'),(D '15'))
$o3DA=@((D '25'),(D '30'),(D '20'),(D '10'),(D '5'),(D '4'),(D '3'),(D '2.5'),(D '2.5'),(D '2.5'))
$o3Capex=@((D '80'),(D '20'),(D '10'),(D '5'),(D '2'),(D '1'),(D '1'),(D '1'),(D '1'),(D '1'))

# Independent reproduction of Stage 03, including its terminal convention.
$originalO1=New-OperatingCase O1 $o1Revenue $o1GM $o1Rnd $o1Sga $o1DA $o1Capex (D '0.02') (D '0.02') $modeledExcessAssets $false
$originalO2=New-OperatingCase O2 $o2Revenue $o2GM $o2Rnd $o2Sga $o2DA $o2Capex (D '0.02') (D '0.02') $modeledExcessAssets $false
$originalO3=New-OperatingCase O3 $o3Revenue $o3GM $o3Rnd $o3Sga $o3DA $o3Capex (D '0.01') (D '0') $modeledExcessAssets $false
$o4Pv=(D '-930')/$discountFactors[0]+(D '-520')/$discountFactors[1]
$originalO4Unfloored=$o4Pv+$modeledExcessAssets

# R1: correct terminal reinvestment to use terminal-year NOPAT.
$formulaO1=New-OperatingCase O1 $o1Revenue $o1GM $o1Rnd $o1Sga $o1DA $o1Capex (D '0.02') (D '0.02') $modeledExcessAssets $true
$formulaO2=New-OperatingCase O2 $o2Revenue $o2GM $o2Rnd $o2Sga $o2DA $o2Capex (D '0.02') (D '0.02') $modeledExcessAssets $true

# R2: no structural moat supports a perpetual O1 rent.  Keep P1-P4.  From P5,
# maintain P4 end invested-capital/revenue and derive capex from that balance;
# linearly fade gross margin so terminal NOPAT / P10 invested capital equals r.
$p4IC=$formulaO1.Rows[3].InvestedCapital
$capitalRevenueRatio=$p4IC/$o1Revenue[3]
$correctedCapex=[decimal[]]$o1Capex.Clone()
$previousIC=$p4IC
for($i=4;$i-lt 10;$i++){
    $targetIC=$capitalRevenueRatio*$o1Revenue[$i]
    $wc=($o1Revenue[$i]-$o1Revenue[$i-1])*(D '0.02')
    $correctedCapex[$i]=$o1DA[$i]+($targetIC-$previousIC)-$wc
    $previousIC=$targetIC
}
$p10IC=$previousIC
$terminalRevenue=$o1Revenue[9]*(D '1.02')
$terminalRnd=$terminalRevenue*($o1Rnd[9]/$o1Revenue[9])
$terminalSga=$terminalRevenue*($o1Sga[9]/$o1Revenue[9])
$terminalEbitTarget=$r*$p10IC/((D '1')-$taxRate)
$terminalGMTarget=($terminalEbitTarget+$terminalRnd+$terminalSga)/$terminalRevenue
$p10GMTarget=$terminalGMTarget
$correctedGM=[decimal[]]$o1GM.Clone()
$fadeStep=($o1GM[3]-$p10GMTarget)/(D '6')
for($i=4;$i-lt 10;$i++){$correctedGM[$i]=$o1GM[3]-$fadeStep*(D (($i-3).ToString()))}
$moatO1=New-OperatingCase O1 $o1Revenue $correctedGM $o1Rnd $o1Sga $o1DA $correctedCapex (D '0.02') (D '0.02') $modeledExcessAssets $true

# R3: the $23 million earnout derivative liability is non-operating.  Because
# the five million earnout shares are already included in diluted shares, omit
# that liability from operating invested capital rather than counting it in the
# operating-liability aggregate.  Rebuild the no-moat fade on corrected IC.
$correctedP4IC=$p4IC+(D '23')
$correctedCapitalRevenueRatio=$correctedP4IC/$o1Revenue[3]
$icCorrectedCapex=[decimal[]]$o1Capex.Clone()
$previousCorrectedIC=$correctedP4IC
for($i=4;$i-lt 10;$i++){
    $targetIC=$correctedCapitalRevenueRatio*$o1Revenue[$i]
    $wc=($o1Revenue[$i]-$o1Revenue[$i-1])*(D '0.02')
    $icCorrectedCapex[$i]=$o1DA[$i]+($targetIC-$previousCorrectedIC)-$wc
    $previousCorrectedIC=$targetIC
}
$correctedP10IC=$previousCorrectedIC
$icTerminalEbitTarget=$r*$correctedP10IC/((D '1')-$taxRate)
$icTerminalGMTarget=($icTerminalEbitTarget+$terminalRnd+$terminalSga)/$terminalRevenue
$icCorrectedGM=[decimal[]]$o1GM.Clone()
$icFadeStep=($o1GM[3]-$icTerminalGMTarget)/(D '6')
for($i=4;$i-lt 10;$i++){$icCorrectedGM[$i]=$o1GM[3]-$icFadeStep*(D (($i-3).ToString()))}
$icCorrectO1=New-OperatingCase O1 $o1Revenue $icCorrectedGM $o1Rnd $o1Sga $o1DA $icCorrectedCapex (D '0.02') (D '0.02') $modeledExcessAssets $true -OpeningInvestedCapital (D '1785')

# R4: the September 30 excess was consumed by the pre-valuation guided cash use;
# unknown interim ATM receipts prevent estimating a negative operating-cash gap.
$cashO1=New-OperatingCase O1 $o1Revenue $icCorrectedGM $o1Rnd $o1Sga $o1DA $icCorrectedCapex (D '0.02') (D '0.02') $correctedExcessAssets $true -OpeningInvestedCapital (D '1785')
$cashO2=New-OperatingCase O2 $o2Revenue $o2GM $o2Rnd $o2Sga $o2DA $o2Capex (D '0.02') (D '0.02') $correctedExcessAssets $true
$cashO3=New-OperatingCase O3 $o3Revenue $o3GM $o3Rnd $o3Sga $o3DA $o3Capex (D '0.01') (D '0') $correctedExcessAssets $true
$cashO4Unfloored=$o4Pv+$correctedExcessAssets

# R5: option exercise proceeds must accompany gross option shares.  Use a
# circularity-safe test: include options only if the resulting value exceeds strike.
$preOptionValue=$cashO1.Equity/$sharesExOptions
if ($preOptionValue -gt $optionStrike) {
    $finalO1PerShare=($cashO1.Equity+$optionProceeds)/$grossShares
    $optionTreatment='in the money: gross shares plus exercise proceeds'
} else {
    $finalO1PerShare=$cashO1.Equity/$sharesExOptions
    $optionTreatment='out of the money: options excluded'
}
$finalO2PerShare=(Floor0 $cashO2.UnflooredEquity)/$sharesExOptions
$finalO3PerShare=(Floor0 $cashO3.UnflooredEquity)/$sharesExOptions
$finalO4PerShare=(Floor0 $cashO4Unfloored)/$sharesExOptions
$weightedFinal=(D '0.28')*$finalO1PerShare+(D '0.37')*$finalO2PerShare+(D '0.25')*$finalO3PerShare+(D '0.10')*$finalO4PerShare

# Sequential effects for the applied-finding ledger and change log.
$v0=$originalO1.PerShare
$v1=$formulaO1.PerShare
$v2=$moatO1.PerShare
$v3=$icCorrectO1.PerShare
$v4=$cashO1.Equity/$grossShares
$v5=$finalO1PerShare

Write-Output "Decimal sanity: (7+3)/2=$sanity"
Write-Output "Date=$($valuationDate.ToString('yyyy-MM-dd')); Treasury=$treasury10Y; ERP=$erp; r=$r; probability sum=$probabilitySum"
Write-Output "TTM baseline and owner-cash bridge"
foreach($line in $baseline.Keys){$v=$baseline[$line]; Write-Output ("{0}: FY25={1}; 9M26={2}; 9M25={3}; TTM={4}" -f $line,$v[0],$v[1],$v[2],$ttm[$line])}
Write-Output "TTM owner cash=$ttmOwnerCash"
Write-Output "Discount factors=$($discountFactors -join ', ')"
Write-Output "Independent original reproduction"
foreach($o in @($originalO1,$originalO2,$originalO3)){Write-Output ("{0}: explicitPV={1}; terminalPV={2}; unfloored={3}; reported/share={4}" -f $o.ID,$o.PVExplicit,$o.PVTerminal,$o.UnflooredEquity,$o.PerShare)}
Write-Output "O4: explicitPV=$o4Pv; unfloored=$originalO4Unfloored; reported/share=$((Floor0 $originalO4Unfloored)/$grossShares)"
Write-Output "Terminal formula correction"
Write-Output ("O1 net investment {0} -> {1}; PV terminal {2} -> {3}; per share {4} -> {5}" -f $originalO1.TerminalNetInvestment,$formulaO1.TerminalNetInvestment,$originalO1.PVTerminal,$formulaO1.PVTerminal,$v0,$v1)
Write-Output ("O2 net investment {0} -> {1}; PV terminal {2} -> {3}; unfloored {4} -> {5}" -f $originalO2.TerminalNetInvestment,$formulaO2.TerminalNetInvestment,$originalO2.PVTerminal,$formulaO2.PVTerminal,$originalO2.UnflooredEquity,$formulaO2.UnflooredEquity)
Write-Output "No-moat O1 correction"
Write-Output "P4 corrected IC=$correctedP4IC; IC/revenue=$correctedCapitalRevenueRatio; P10 IC=$correctedP10IC; terminal GM target=$icTerminalGMTarget"
Write-Output "P5-P10 GM=$($icCorrectedGM[4..9] -join ', ')"
Write-Output "P5-P10 capex=$($icCorrectedCapex[4..9] -join ', ')"
$cashO1.Rows|Select-Object Period,Revenue,GrossMargin,EBIT,Tax,NetIncome,DA,Capex,WC,OwnerCash,InvestedCapital,PV|Format-Table -AutoSize|Out-String -Width 260|Write-Output
$cashO1.Rows|Select-Object Period,InvestedCapital,DiscountFactor,PV,EndNol|Format-Table -AutoSize|Out-String -Width 180|Write-Output
foreach($row in $cashO1.Rows){Write-Output ("CORR|{0}|{1}|{2}|{3}|{4}" -f $row.Period,$row.InvestedCapital,$row.DiscountFactor,$row.PV,$row.EndNol)}
Write-Output ("Corrected valuation before option count: explicitPV={0}; terminalPV={1}; excess={2}; equity={3}; gross-share per share={4}" -f $cashO1.PVExplicit,$cashO1.PVTerminal,$correctedExcessAssets,$cashO1.Equity,($cashO1.Equity/$grossShares))
$terminalDA=$o1DA[9]*(D '1.02')
$terminalWC=($cashO1.TerminalRevenue-$o1Revenue[9])*(D '0.02')
$terminalCapex=$terminalDA+$cashO1.TerminalNetInvestment-$terminalWC
$terminalReinvestmentRate=$cashO1.TerminalNetInvestment/$cashO1.TerminalNopat
Write-Output ("Terminal: revenue={0}; NOPAT={1}; NOPAT/P10IC={2}; DA={3}; capex={4}; WC={5}; net investment={6}; reinvestment rate={7}; g/reinvestment={8}; owner cash={9}; TV={10}; PVTV={11}" -f $cashO1.TerminalRevenue,$cashO1.TerminalNopat,($cashO1.TerminalNopat/$correctedP10IC),$terminalDA,$terminalCapex,$terminalWC,$cashO1.TerminalNetInvestment,$terminalReinvestmentRate,((D '0.02')/$terminalReinvestmentRate),$cashO1.TerminalOwnerCash,$cashO1.TerminalValue,$cashO1.PVTerminal)
Write-Output ("IC correction: P4 IC {0} -> {1}; P10 IC {2}; per share {3} -> {4}" -f $p4IC,$correctedP4IC,$correctedP10IC,$v2,$v3)
Write-Output "Sequential O1 values: modeled=$v0; terminal formula=$v1; no-moat=$v2; IC-classification=$v3; excess-assets=$v4; options=$v5"
Write-Output "Option treatment=$optionTreatment; option proceeds=$optionProceeds; shares ex options=$sharesExOptions; gross shares=$grossShares"
Write-Output "Final: O1=$finalO1PerShare; O2=$finalO2PerShare (unfloored $($cashO2.UnflooredEquity/$sharesExOptions)); O3=$finalO3PerShare (unfloored $($cashO3.UnflooredEquity/$sharesExOptions)); O4=$finalO4PerShare (unfloored $($cashO4Unfloored/$sharesExOptions)); weighted=$weightedFinal"
Write-Output "Sequential effects and weighted effects"
Write-Output ("R1 O1={0}; weighted={1}" -f ($v1-$v0),((D '0.28')*($v1-$v0)))
Write-Output ("R2 O1={0}; weighted={1}" -f ($v2-$v1),((D '0.28')*($v2-$v1)))
Write-Output ("R3 O1={0}; weighted={1}" -f ($v3-$v2),((D '0.28')*($v3-$v2)))
Write-Output ("R4 O1={0}; weighted={1}" -f ($v4-$v3),((D '0.28')*($v4-$v3)))
Write-Output ("R5 O1={0}; weighted={1}" -f ($v5-$v4),((D '0.28')*($v5-$v4)))
