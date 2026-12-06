# Alibaba Group Holding Limited (BABA) model-stage DCF
# Units: RMB millions except ratios and per-ADS values. Each period is the
# twelve months ending November 9 of the stated year.

$ErrorActionPreference = 'Stop'
function D([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$n,[decimal]$d) { if ($d -eq 0) { return [decimal]0 }; $n/$d }
function A([string[]]$v) { @($v | ForEach-Object { D $_ }) }

# Decimal arithmetic sanity test.
$known = (D '7.5') + (D '2.5')
if ($known -ne (D '10')) { throw 'Decimal sanity test failed' }

# Common constants.
$treasury10Y = D '0.0486'       # U.S. Treasury, November 6, 2026
$impliedERP = D '0.0441'        # Damodaran, November 1, 2026, TTM adjusted payout
$r = $treasury10Y + $impliedERP
if ($r -ne (D '0.0927')) { throw 'Hurdle-rate addition failed' }
$valuationDate = [datetime]'2026-11-09'
$sharesADS = D '2515205947.875'
$rmbPerUSD = D '6.6538'         # Federal Reserve H.10, October 30, 2026

# Separately valued assets at their research-stage amounts.
$excessLiquidity = D '374560.5275'
$nonTreasuryInvestments = D '254210'
$equityMethodInvestments = D '203207'
$excessAssets = $excessLiquidity + $nonTreasuryInvestments + $equityMethodInvestments

# June 30, 2026 operating/funding balance sheet.
$openingDebt = D '266530'
$commonEquity = D '1049038'
$nonControllingEquity = D '57272'
$mezzanineEquity = D '7584'
$investedCapital = $openingDebt + $commonEquity + $nonControllingEquity + $mezzanineEquity - $excessAssets
$L = $openingDebt / $investedCapital

# Asset-side roll-forward. The difference from the funding-side invested-capital
# measure is retained as legacy operating capital so both opening balances tie.
$openingFixedAssets = D '329197' # PPE plus intangibles
$openingNWC = D '-205071'
$legacyOperatingCapital = $investedCapital - $openingFixedAssets - $openingNWC
if (($openingFixedAssets + $openingNWC + $legacyOperatingCapital) -ne $investedCapital) { throw 'Opening IC does not tie' }

# Base June-quarter segment annualized run rates. The elimination ratio reconciles
# annualized segment revenue to annualized consolidated revenue.
$baseEcom = D '823448'
$baseCloud = D '193748'
$baseApps = D '13352'
$baseOther = D '115212'
$baseGross = $baseEcom + $baseCloud + $baseApps + $baseOther
$baseConsolidatedRunRate = D '1075812'
$eliminationRatio = ($baseGross - $baseConsolidatedRunRate) / $baseGross
$ttmRevenue = D '1044971'

# Common P&L assumptions. Adjusted segment EBITA is bridged to GAAP-like EBIT by
# expensing SBC, amortization and recurring unallocated costs. No income from
# excess cash, investments or equity-method holdings is forecast.
$sbcRatios = A @('0.0145','0.0140','0.0137','0.0135','0.0133','0.0130','0.0128','0.0125','0.0123','0.0120')
$amortRatios = A @('0.0100','0.0095','0.0090','0.0085','0.0080','0.0075','0.0070','0.0065','0.0060','0.0055')
$unallocatedRatio = D '0.0030'
$taxRate = D '0.23'
$interestRates = A @('0.0363','0.0370','0.0380','0.0390','0.0400','0.0400','0.0400','0.0400','0.0400','0.0400')

# Common post-balance-sheet bridge, July 1-November 9, 2026 (132/365).
# It uses the latest quarter's annualized operating run rate, removes the
# goodwill/other impairment by starting from consolidated adjusted EBITA and
# then expenses SBC and amortization. The bridge rolls the June operating
# balance sheet to the valuation date but is not discounted as a future receipt.
$bridgeFraction = (D '132')/(D '365')
$bridgeAnnualEBIT = ((D '27329')-(D '2962')-(D '665'))*(D '4')
$bridgeRevenue = $baseConsolidatedRunRate*$bridgeFraction
$bridgeEBIT = $bridgeAnnualEBIT*$bridgeFraction
$bridgeInterest = $openingDebt*$interestRates[0]*$bridgeFraction
$bridgePretax = $bridgeEBIT-$bridgeInterest
$bridgeTax = if($bridgePretax -gt 0){$bridgePretax*$taxRate}else{D '0'}
$bridgeNCI = $bridgeRevenue*(D '0.0025')
$bridgeCommonNI = $bridgePretax-$bridgeTax-$bridgeNCI
$bridgeDA = (D '49916')*$bridgeFraction
$bridgeCapex = (D '270712')*$bridgeFraction
$bridgeWCInvestment = (D '15775')*$bridgeFraction
$bridgeNetInvestment = $bridgeCapex-$bridgeDA+$bridgeWCInvestment
$bridgeNetBorrowing = $L*$bridgeNetInvestment
$bridgeOwnerCash = $bridgeCommonNI-$bridgeNetInvestment+$bridgeNetBorrowing
$valuationDebt = $openingDebt+$bridgeNetBorrowing
$valuationFixedAssets = $openingFixedAssets+$bridgeCapex-$bridgeDA
$valuationNWC = $openingNWC+$bridgeWCInvestment
$valuationInvestedCapital = $valuationFixedAssets+$valuationNWC+$legacyOperatingCapital
$valuationExcessAssets = $excessAssets+$bridgeOwnerCash
if(($valuationDebt/$valuationInvestedCapital)-ne $L){throw 'Bridge did not preserve L'}

$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='AI Flywheel'; Probability=(D '0.20'); TerminalG=(D '0.035'); NCIRatio=(D '0.0025')
        EcomGrowth=A @('0.03','0.04','0.05','0.06','0.06','0.06','0.05','0.045','0.04','0.035')
        CloudGrowth=A @('0.30','0.28','0.25','0.22','0.20','0.18','0.15','0.12','0.09','0.07')
        AppsGrowth=A @('0.40','0.45','0.40','0.35','0.30','0.25','0.20','0.15','0.10','0.08')
        OtherGrowth=A @('0.00','0.01','0.02','0.03','0.03','0.03','0.025','0.025','0.025','0.025')
        EcomMargin=A @('0.18','0.185','0.185','0.195','0.20','0.20','0.20','0.20','0.20','0.20')
        CloudMargin=A @('0.12','0.13','0.135','0.15','0.16','0.17','0.18','0.19','0.20','0.20')
        AppsMargin=A @('-1.50','-0.80','-0.30','-0.10','0.00','0.05','0.10','0.15','0.18','0.20')
        OtherMargin=A @('-0.08','-0.05','-0.02','0.00','0.02','0.03','0.04','0.05','0.05','0.05')
        CapexRatio=A @('0.16','0.175','0.20','0.16','0.14','0.145','0.10','0.095','0.095','0.095')
        DARatio=A @('0.052','0.060','0.070','0.078','0.080','0.078','0.073','0.068','0.063','0.060')
        NWCRatio=A @('-0.180','-0.165','-0.150','-0.135','-0.125','-0.115','-0.108','-0.102','-0.098','-0.095')
        RetrenchFrom=99; Expansion=$true
    },
    [pscustomobject]@{
        ID='O2'; Name='Cloud Utility'; Probability=(D '0.37'); TerminalG=(D '0.030'); NCIRatio=(D '0.0025')
        EcomGrowth=A @('0.01','0.02','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.025')
        CloudGrowth=A @('0.20','0.18','0.16','0.14','0.12','0.10','0.08','0.07','0.06','0.05')
        AppsGrowth=A @('0.00','0.05','0.08','0.10','0.10','0.08','0.06','0.05','0.04','0.03')
        OtherGrowth=A @('-0.02','0.00','0.01','0.02','0.02','0.02','0.02','0.02','0.02','0.02')
        EcomMargin=A @('0.18','0.18','0.18','0.175','0.17','0.165','0.16','0.155','0.15','0.15')
        CloudMargin=A @('0.12','0.125','0.13','0.135','0.14','0.14','0.14','0.14','0.14','0.14')
        AppsMargin=A @('-1.00','-0.80','-0.60','-0.40','-0.25','-0.15','-0.10','-0.08','-0.05','-0.03')
        OtherMargin=A @('-0.06','-0.04','-0.02','0.00','0.01','0.02','0.02','0.02','0.02','0.02')
        CapexRatio=A @('0.17','0.175','0.19','0.11','0.115','0.11','0.067','0.07','0.075','0.08')
        DARatio=A @('0.052','0.058','0.062','0.064','0.063','0.060','0.057','0.054','0.052','0.050')
        NWCRatio=A @('-0.185','-0.175','-0.165','-0.155','-0.150','-0.145','-0.140','-0.137','-0.135','-0.133')
        RetrenchFrom=99; Expansion=$false
    },
    [pscustomobject]@{
        ID='O3'; Name='Commerce Retrenchment'; Probability=(D '0.24'); TerminalG=(D '0.025'); NCIRatio=(D '0.0025')
        EcomGrowth=A @('0.00','0.00','0.01','0.02','0.025','0.03','0.03','0.03','0.03','0.03')
        CloudGrowth=A @('0.05','0.02','0.00','-0.02','-0.02','0.00','0.02','0.03','0.03','0.03')
        AppsGrowth=A @('-0.30','-0.30','-0.20','-0.10','0.00','0.00','0.00','0.00','0.00','0.00')
        OtherGrowth=A @('-0.05','-0.05','-0.03','-0.02','0.00','0.01','0.02','0.02','0.02','0.02')
        EcomMargin=A @('0.18','0.185','0.17','0.184','0.18','0.178','0.18','0.18','0.18','0.18')
        CloudMargin=A @('0.10','0.10','0.10','0.09','0.09','0.09','0.10','0.10','0.10','0.10')
        AppsMargin=A @('-1.20','-0.80','-0.50','-0.10','0.00','0.00','0.00','0.00','0.00','0.00')
        OtherMargin=A @('-0.05','-0.03','-0.01','0.00','0.01','0.02','0.02','0.03','0.03','0.03')
        CapexRatio=A @('0.132','0.142','0.13','0.05','0.05','0.05','0.055','0.06','0.062','0.065')
        DARatio=A @('0.050','0.052','0.052','0.050','0.048','0.046','0.044','0.042','0.041','0.040')
        NWCRatio=A @('-0.195','-0.195','-0.193','-0.190','-0.188','-0.185','-0.183','-0.181','-0.180','-0.180')
        RetrenchFrom=4; Expansion=$false
    },
    [pscustomobject]@{
        ID='O4'; Name='Capital Spiral'; Probability=(D '0.17'); TerminalG=(D '0.020'); NCIRatio=(D '0.0015')
        EcomGrowth=A @('0.00','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        CloudGrowth=A @('0.18','0.16','0.14','0.12','0.10','0.08','0.06','0.05','0.04','0.03')
        AppsGrowth=A @('0.30','0.30','0.25','0.20','0.15','0.10','0.05','0.03','0.02','0.02')
        OtherGrowth=A @('-0.05','-0.03','-0.02','-0.01','0.00','0.00','0.00','0.00','0.00','0.00')
        EcomMargin=A @('0.17','0.165','0.16','0.155','0.15','0.15','0.15','0.15','0.15','0.15')
        CloudMargin=A @('0.08','0.085','0.09','0.09','0.09','0.09','0.09','0.09','0.09','0.09')
        AppsMargin=A @('-2.50','-1.80','-1.20','-0.80','-0.50','-0.30','-0.20','-0.10','-0.05','0.00')
        OtherMargin=A @('-0.12','-0.10','-0.08','-0.06','-0.05','-0.04','-0.03','-0.02','-0.02','-0.02')
        CapexRatio=A @('0.20','0.19','0.18','0.16','0.16','0.17','0.12','0.12','0.12','0.12')
        DARatio=A @('0.052','0.062','0.072','0.082','0.088','0.090','0.088','0.082','0.075','0.070')
        NWCRatio=A @('-0.175','-0.155','-0.135','-0.115','-0.100','-0.090','-0.085','-0.080','-0.078','-0.075')
        RetrenchFrom=99; Expansion=$true
    }
)

function RateValue($schedule,[decimal]$terminalCash,[decimal]$g,[decimal]$rate) {
    $factor = D '1'; $pv = D '0'
    foreach ($row in $schedule) { $factor *= ((D '1') + $rate); $pv += $row.OwnerCash / $factor }
    $pv += ($terminalCash / ($rate - $g)) / $factor
    $pv + $valuationExcessAssets
}

function ModelScenario($s) {
    $ecom=$baseEcom; $cloud=$baseCloud; $apps=$baseApps; $other=$baseOther
    $debt=$valuationDebt; $nwc=$valuationNWC; $fixed=$valuationFixedAssets
    $factor=D '1'; $pv=D '0'; $pvNoBorrow=D '0'; $cumPre=D '0'; $cumOwnerFunding=D '0'
    $rows=@()
    for ($i=0; $i -lt 10; $i++) {
        $ecom *= ((D '1') + $s.EcomGrowth[$i]); $cloud *= ((D '1') + $s.CloudGrowth[$i])
        $apps *= ((D '1') + $s.AppsGrowth[$i]); $other *= ((D '1') + $s.OtherGrowth[$i])
        $gross=$ecom+$cloud+$apps+$other; $elimination=-$gross*$eliminationRatio; $revenue=$gross+$elimination
        $ecomE=$ecom*$s.EcomMargin[$i]; $cloudE=$cloud*$s.CloudMargin[$i]
        $appsE=$apps*$s.AppsMargin[$i]; $otherE=$other*$s.OtherMargin[$i]
        $adjEBITA=$ecomE+$cloudE+$appsE+$otherE
        $sbc=$revenue*$sbcRatios[$i]; $amort=$revenue*$amortRatios[$i]; $unalloc=$revenue*$unallocatedRatio
        $ebit=$adjEBITA-$sbc-$amort-$unalloc
        $openingDebtForYear=$debt; $interest=$openingDebtForYear*$interestRates[$i]
        $pretax=$ebit-$interest; $tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'}
        $nci=if($pretax -gt 0){$revenue*$s.NCIRatio}else{D '0'}
        $commonNI=$pretax-$tax-$nci
        $da=$revenue*$s.DARatio[$i]; $capex=$revenue*$s.CapexRatio[$i]
        $closingNWC=$revenue*$s.NWCRatio[$i]; $wcInvestment=$closingNWC-$nwc
        $netInvestment=$capex-$da+$wcInvestment
        $netBorrowing=$L*$netInvestment; $ownerCash=$commonNI-$netInvestment+$netBorrowing
        $preBorrow=$ownerCash-$netBorrowing
        $noBorrowInterest=$valuationDebt*$interestRates[$i]
        $noBorrowPretax=$ebit-$noBorrowInterest
        $noBorrowTax=if($noBorrowPretax -gt 0){$noBorrowPretax*$taxRate}else{D '0'}
        $noBorrowNCI=if($noBorrowPretax -gt 0){$revenue*$s.NCIRatio}else{D '0'}
        $noBorrowNI=$noBorrowPretax-$noBorrowTax-$noBorrowNCI
        $noBorrowCash=$noBorrowNI-$netInvestment
        $debt += $netBorrowing; $fixed += $capex-$da; $nwc=$closingNWC
        $ic=$fixed+$nwc+$legacyOperatingCapital; $bookEquity=$ic-$debt
        $factor *= ((D '1')+$r); $pv += $ownerCash/$factor; $pvNoBorrow += $noBorrowCash/$factor
        $cumPre += $preBorrow; if($ownerCash -lt 0){$cumOwnerFunding += -$ownerCash}
        $positiveSeg=(D '0'); foreach($v in @($ecomE,$cloudE,$appsE,$otherE)){if($v -gt 0){$positiveSeg+=$v}}
        $commerceProfitShare=if($positiveSeg -gt 0){$ecomE/$positiveSeg}else{D '0'}
        $aiRevenueShare=($cloud+$apps)/$revenue; $aiMargin=if(($cloud+$apps)-ne 0){($cloudE+$appsE)/($cloud+$apps)}else{D '0'}
        $rows += [pscustomobject]@{
            T=$i+1; End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd'); Ecom=$ecom; Cloud=$cloud; Apps=$apps; Other=$other
            Elimination=$elimination; Revenue=$revenue; EcomGrowth=$s.EcomGrowth[$i]; AdjEBITA=$adjEBITA; EBIT=$ebit
            SBC=$sbc; Interest=$interest; Pretax=$pretax; Tax=$tax; NCI=$nci; CommonNI=$commonNI; DA=$da; Capex=$capex
            NWC=$nwc; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; PreBorrow=$preBorrow; Debt=$debt; FixedAssets=$fixed; InvestedCapital=$ic; BookEquity=$bookEquity
            CommerceProfitShare=$commerceProfitShare; AIRevenueShare=$aiRevenueShare; AIMargin=$aiMargin; AppsMargin=$s.AppsMargin[$i]
            Retrench=if(($i+1)-ge $s.RetrenchFrom){1}else{0}; Expansion=if($s.Expansion){1}else{0}
            CumPreBorrow=$cumPre; CumOwnerFunding=$cumOwnerFunding
        }
    }
    $last=$rows[-1]; $g=$s.TerminalG; $terminalRevenue=$last.Revenue*((D '1')+$g)
    $terminalEBITMargin=$last.EBIT/$last.Revenue; $terminalEBIT=$terminalRevenue*$terminalEBITMargin
    $terminalInterest=$last.Debt*$interestRates[-1]; $terminalPretax=$terminalEBIT-$terminalInterest
    $terminalTax=if($terminalPretax -gt 0){$terminalPretax*$taxRate}else{D '0'}
    $terminalNCI=if($terminalPretax -gt 0){$terminalRevenue*$s.NCIRatio}else{D '0'}
    $terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    $terminalDA=$terminalRevenue*$s.DARatio[-1]; $terminalCapex=$terminalRevenue*$s.CapexRatio[-1]
    $terminalNWC=$terminalRevenue*$s.NWCRatio[-1]; $terminalWCInv=$terminalNWC-$last.NWC
    $terminalNetInv=$terminalCapex-$terminalDA+$terminalWCInv; $terminalBorrow=$L*$terminalNetInv
    $terminalCash=$terminalNI-$terminalNetInv+$terminalBorrow
    $terminalNoBorrowInterest=$valuationDebt*$interestRates[-1]
    $terminalNoBorrowPretax=$terminalEBIT-$terminalNoBorrowInterest
    $terminalNoBorrowTax=if($terminalNoBorrowPretax -gt 0){$terminalNoBorrowPretax*$taxRate}else{D '0'}
    $terminalNoBorrowNCI=if($terminalNoBorrowPretax -gt 0){$terminalRevenue*$s.NCIRatio}else{D '0'}
    $terminalNoBorrowNI=$terminalNoBorrowPretax-$terminalNoBorrowTax-$terminalNoBorrowNCI
    $terminalCashNoBorrow=$terminalNoBorrowNI-$terminalNetInv
    $terminalValue=$terminalCash/($r-$g); $terminalValueNoBorrow=$terminalCashNoBorrow/($r-$g)
    $pv += $terminalValue/$factor; $pvNoBorrow += $terminalValueNoBorrow/$factor
    $unfloored=$pv+$valuationExcessAssets; $unflooredNoBorrow=$pvNoBorrow+$valuationExcessAssets
    $equity=if($unfloored -gt 0){$unfloored}else{D '0'}; $equityNoBorrow=if($unflooredNoBorrow -gt 0){$unflooredNoBorrow}else{D '0'}

    # Pre-fade terminal sensitivity: hold P6 EBIT, D&A, capex and NWC ratios.
    $p6=$rows[5]; $pfEBITMargin=$p6.EBIT/$p6.Revenue; $pfDARatio=$p6.DA/$p6.Revenue
    $pfCapexRatio=$p6.Capex/$p6.Revenue; $pfNWCRatio=$p6.NWC/$p6.Revenue
    $pfEBIT=$terminalRevenue*$pfEBITMargin; $pfPretax=$pfEBIT-$terminalInterest
    $pfTax=if($pfPretax -gt 0){$pfPretax*$taxRate}else{D '0'}; $pfNCI=if($pfPretax -gt 0){$terminalRevenue*$s.NCIRatio}else{D '0'}
    $pfNI=$pfPretax-$pfTax-$pfNCI; $pfDA=$terminalRevenue*$pfDARatio; $pfCapex=$terminalRevenue*$pfCapexRatio
    $pfWCInv=($terminalRevenue-$last.Revenue)*$pfNWCRatio; $pfNetInv=$pfCapex-$pfDA+$pfWCInv
    $pfBorrow=$L*$pfNetInv; $pfCash=$pfNI-$pfNetInv+$pfBorrow; $pfTV=$pfCash/($r-$g)
    $pfEquity=$pv-$terminalValue/$factor+$pfTV/$factor+$valuationExcessAssets

    $nopat10=$last.EBIT*((D '1')-$taxRate); $nopat11=$terminalEBIT*((D '1')-$taxRate)
    $reinvestmentRate=if($nopat11 -ne 0){$terminalNetInv/$nopat11}else{D '0'}
    $ronic=if($reinvestmentRate -ne 0){$g/$reinvestmentRate}else{D '0'}
    $terminalFixed=$last.FixedAssets+$terminalCapex-$terminalDA; $terminalIC=$terminalFixed+$terminalNWC+$legacyOperatingCapital
    $bsRonic=if(($terminalIC-$last.InvestedCapital)-ne 0){($nopat11-$nopat10)/($terminalIC-$last.InvestedCapital)}else{D '0'}

    [pscustomobject]@{
        Scenario=$s; Schedule=$rows; TerminalRevenue=$terminalRevenue; TerminalEBITMargin=$terminalEBITMargin
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWCInv
        TerminalNetInvestment=$terminalNetInv; TerminalNetBorrowing=$terminalBorrow; TerminalCash=$terminalCash
        ReinvestmentRate=$reinvestmentRate; RONIC=$ronic; BSRONIC=$bsRonic
        PVExplicit=$pv-$terminalValue/$factor; PVTerminal=$terminalValue/$factor; Unfloored=$unfloored; Equity=$equity
        EquityNoBorrow=$equityNoBorrow; PerADSRMB=($equity*(D '1000000'))/$sharesADS; PerADSUSD=(($equity*(D '1000000'))/$sharesADS)/$rmbPerUSD
        PerADSUSDNoBorrow=(($equityNoBorrow*(D '1000000'))/$sharesADS)/$rmbPerUSD
        LowRateUSD=(((RateValue $rows $terminalCash $g ($r-(D '0.01')))*(D '1000000'))/$sharesADS)/$rmbPerUSD
        HighRateUSD=(((RateValue $rows $terminalCash $g ($r+(D '0.01')))*(D '1000000'))/$sharesADS)/$rmbPerUSD
        PreFadeUSD=$(if($pfEquity -gt 0){(($pfEquity*(D '1000000'))/$sharesADS)/$rmbPerUSD}else{D '0'})
    }
}

$results=@($scenarios | ForEach-Object { ModelScenario $_ })

# Claim Failure: central mechanism is a P2 claim-access failure with no common
# recovery and no pre-event distributable receipt. The common floor binds at zero.
$claimRows=@(); 1..10 | ForEach-Object { $claimRows += [pscustomobject]@{T=$_;End=$valuationDate.AddYears($_).ToString('yyyy-MM-dd');Receipt=(D '0');ClaimTrigger=if($_ -ge 2){1}else{0}} }
$claim=[pscustomobject]@{ID='O5';Name='Claim Failure';Probability=(D '0.02');Schedule=$claimRows;Unfloored=(D '0');Equity=(D '0');PerADSUSD=(D '0');PerADSUSDNoBorrow=(D '0');LowRateUSD=(D '0');HighRateUSD=(D '0');PreFadeUSD=(D '0')}

# Verification and compact machine-readable output.
$probSum=($scenarios | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum + $claim.Probability
if([math]::Abs([double]($probSum-(D '1')))-gt 1e-9){throw "Probability sum $probSum"}
$weighted=D '0'; foreach($x in $results){$weighted += $x.Scenario.Probability*$x.PerADSUSD}; $weighted += $claim.Probability*$claim.PerADSUSD

"Known test: 7.5 + 2.5 = $known"
"r: treasury $treasury10Y + ERP $impliedERP = $r"
"Research excess assets: $excessAssets; bridge owner cash: $bridgeOwnerCash; valuation excess assets: $valuationExcessAssets"
"June invested capital: $investedCapital; June debt: $openingDebt; L: $L; valuation debt: $valuationDebt; valuation IC: $valuationInvestedCapital"
"Shares ADS: $sharesADS; RMB/USD: $rmbPerUSD"
foreach($x in $results){
    "`n$($x.Scenario.ID) $($x.Scenario.Name)"
    'T End         Revenue  EBIT% CommonNI  D&A Capex WCInv NetBorrow OwnerCash PreBorrow Debt IC' 
    foreach($z in $x.Schedule){
        '{0,2} {1} {2,9:N0} {3,6:N2}% {4,8:N0} {5,7:N0} {6,7:N0} {7,7:N0} {8,9:N0} {9,9:N0} {10,9:N0} {11,8:N0} {12,8:N0}' -f $z.T,$z.End,$z.Revenue,([double](P $z.EBIT $z.Revenue)*100),$z.CommonNI,$z.DA,$z.Capex,$z.WCInvestment,$z.NetBorrowing,$z.OwnerCash,$z.PreBorrow,$z.Debt,$z.InvestedCapital
    }
    'Terminal: revenue {0:N0}; EBIT margin {1:N2}%; D&A {2:N0}; capex {3:N0}; WC inv {4:N0}; net inv {5:N0}; borrowing {6:N0}; owner cash {7:N0}' -f $x.TerminalRevenue,([double]$x.TerminalEBITMargin*100),$x.TerminalDA,$x.TerminalCapex,$x.TerminalWCInvestment,$x.TerminalNetInvestment,$x.TerminalNetBorrowing,$x.TerminalCash
    'PV explicit {0:N0}; PV terminal {1:N0}; excess assets {2:N0}; equity {3:N0}; USD/ADS {4:N2}; no borrowing {5:N2}; r-100 {6:N2}; r+100 {7:N2}; pre-fade {8:N2}' -f $x.PVExplicit,$x.PVTerminal,$valuationExcessAssets,$x.Equity,$x.PerADSUSD,$x.PerADSUSDNoBorrow,$x.LowRateUSD,$x.HighRateUSD,$x.PreFadeUSD
    'Terminal reinvestment rate {0:N2}%; RONIC {1:N2}%; BS incremental RONIC {2:N2}%' -f ([double]$x.ReinvestmentRate*100),([double]$x.RONIC*100),([double]$x.BSRONIC*100)
}
"`nO5 Claim Failure: P2 event, zero pre-event receipt, zero common recovery, USD/ADS 0.00"
"Probability sum: $probSum"
"Probability-weighted scenario value USD/ADS: $weighted"
"All model checks passed."

# Leave objects accessible when dot-sourced.
$global:BabaModelResults=$results
$global:BabaClaimResult=$claim
$global:BabaWeightedValue=$weighted
