
$ErrorActionPreference = 'Stop'

# USD millions, except rates and per-share values. Source references are in the stage report.
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[decimal]$shares = 317.7
[decimal]$sofr = 0.0398
[decimal]$refi=0.061
[decimal]$quarterCash=1558
[decimal]$preDateCashFlow=450
[decimal]$operatingCash=600
[decimal]$foreignReserve=200
[decimal]$commonBasic=317.031836
[decimal]$declaredDividend=0.40
[decimal]$openingDebt=16005
[decimal]$bookDebt=15856
[decimal]$minorityBook=83
[decimal]$lease=323
[decimal]$legacyReserve=815
[decimal]$unfundedPension=139
[decimal]$revolver=3000
[decimal]$grossLeverageCap=3.5
[decimal]$netLeveragePolicy=2.5
[decimal]$preDateWC=90
[decimal]$q4Capex=222
[decimal]$q4DA=135
[decimal]$q4Other=20
[decimal]$q4SBC=31
[decimal]$q4RD=236
[decimal]$q4SGA=470
[decimal]$q4Env=24
[decimal]$q4AcqAm=27
[decimal]$q4Minority=10
[decimal]$q4Brand=56.25
[decimal]$nineMonthProFormaAdjEBIT=1061d+1016d+1161d
[decimal[]]$transitionPayments=@(85d,15d,0d,0d,0d,0d,0d,0d,0d,0d)
[decimal]$transitionReserve=100
[decimal]$taxNear=0.195
[decimal]$taxMature=0.205
[decimal]$taxStat=0.21
[decimal]$historicalTax=0.21
$probabilities=@{A=0.60d; B=0.20d; C=0.15d; D=0.05d}
$periods=@(1..10)
[decimal[]]$nineMonth=@(5299d,4341d,3878d)
[decimal[]]$q4Sales=@(2030d,1645d,1385d)
[decimal[]]$q4Gross=@(0.440d,0.270d,0.384d)
[decimal[]]$sbc=@(0.006d,0.006d,0.006d,0.006d,0.006d,0.006d,0.006d,0.006d,0.006d,0.006d)
[decimal[]]$brand=@(225d,225d,225d,225d,112.5d,0d,0d,0d,0d,0d)
[decimal[]]$acqAm=@(105d,103d,98d,92d,86d,78d,70d,63d,55d,49d)
[decimal]$ongoingEnvPct=0.005
[decimal]$minorityPct=0.0021
$fixedNotes=[ordered]@{
    '2028'=@(1250d,0.039d)
    '2029'=@(1750d,((1250d*0.04d+500d*($sofr+0.0063d))/1750d))
    '2031'=@(2000d,0.043d)
    '2033'=@(1750d,0.046d)
    '2036'=@(3250d,0.0495d)
    '2046'=@(1000d,0.05622d)
    '2056'=@(3500d,0.05732d)
    '2066'=@(1500d,0.05852d)
}
# September balance sheet components. All leases, environmental reserves and tax accounts
# are operating. US pension net assets are separately ring fenced. Gross debt is at face.
$balance=@{ Assets=23032d; Cash=1558d; PensionAsset=3039d; Liabilities=25521d; PensionLiab=139d; AccruedInterest=24d
    AR=2324d; Inv=4624d; ContractAsset=1467d; AP=2931d; ContractLiab=2687d; CapitalAssets=7592d }
# Fiscal-year 2027 growth, and then November year-end growth in periods 2 through 10.
# Growth components are annual segment volume / mix and realization from pricing.
$cases=[ordered]@{
 A=@{
  Name='Gradual Recovery'; g=0.025d; R=0.14d; Spread=0d; Credit=$true
  ESv=@(.050d,.059d,.057d,.048d,.039d,.030d,.022d,.017d,.012d,.010d)
  EPv=@(.047d,.055d,.048d,.036d,.030d,.025d,.018d,.015d,.011d,.010d)
  CSv=@(.037d,.045d,.050d,.042d,.033d,.026d,.020d,.015d,.011d,.010d)
  Price=@(.017d,.018d,.018d,.017d,.016d,.016d,.016d,.016d,.015d,.015d)
  ESg=@(.443d,.447d,.450d,.451d,.452d,.452d,.451d,.450d,.449d,.448d)
  EPg=@(.278d,.287d,.303d,.316d,.324d,.328d,.330d,.330d,.328d,.327d)
  CSg=@(.387d,.389d,.393d,.396d,.397d,.398d,.398d,.397d,.396d,.395d)
  RD=@(.044d,.043d,.042d,.041d,.040d,.040d,.040d,.040d,.040d,.040d)
  SGA=@(.085d,.083d,.081d,.080d,.079d,.079d,.079d,.079d,.079d,.079d)
  Cap=@(.041d,.043d,.044d,.041d,.037d,.035d,.034d,.034d,.034d,.034d)
  DA=@(.026d,.026d,.026d,.026d,.0255d,.025d,.0248d,.0245d,.0245d,.0245d)
  WC=@(.149d,.149d,.148d,.147d,.146d,.145d,.145d,.145d,.145d,.145d)
  Other=@(.0035d,.004d,.004d,.0038d,.0035d,.0034d,.0033d,.0032d,.0032d,.0032d)
 }
 B=@{
  Name='Fleet Upgrade Adoption'; g=0.025d; R=0.14d; Spread=0d; Credit=$true
  ESv=@(.055d,.075d,.090d,.087d,.074d,.060d,.047d,.032d,.021d,.010d)
  EPv=@(.048d,.058d,.063d,.052d,.044d,.035d,.026d,.019d,.014d,.010d)
  CSv=@(.038d,.049d,.056d,.056d,.050d,.039d,.029d,.022d,.015d,.010d)
  Price=@(.017d,.018d,.019d,.019d,.018d,.018d,.017d,.016d,.015d,.015d)
  ESg=@(.444d,.452d,.460d,.467d,.470d,.473d,.473d,.472d,.470d,.468d)
  EPg=@(.279d,.289d,.307d,.324d,.334d,.337d,.338d,.337d,.335d,.334d)
  CSg=@(.387d,.390d,.395d,.399d,.402d,.403d,.403d,.402d,.401d,.400d)
  RD=@(.046d,.047d,.047d,.046d,.044d,.043d,.042d,.041d,.041d,.041d)
  SGA=@(.085d,.083d,.081d,.080d,.078d,.077d,.076d,.076d,.076d,.076d)
  Cap=@(.043d,.046d,.047d,.045d,.041d,.038d,.037d,.036d,.036d,.036d)
  DA=@(.026d,.027d,.028d,.028d,.028d,.027d,.0265d,.026d,.026d,.026d)
  WC=@(.150d,.152d,.153d,.153d,.152d,.151d,.150d,.150d,.150d,.150d)
  Other=@(.0045d,.005d,.0055d,.0055d,.005d,.0045d,.004d,.0038d,.0036d,.0036d)
 }
 C=@{
  Name='Aftermarket Access Widens'; g=0.020d; R=0d; Spread=0.008d; Credit=$false
  ESv=@(.046d,.040d,.030d,.022d,.016d,.014d,.014d,.013d,.012d,.012d)
  EPv=@(.041d,.031d,.019d,.009d,.002d,.002d,.005d,.008d,.010d,.012d)
  CSv=@(.036d,.039d,.037d,.034d,.031d,.025d,.021d,.018d,.015d,.012d)
  Price=@(.014d,.011d,.007d,.005d,.005d,.006d,.007d,.008d,.008d,.008d)
  ESg=@(.441d,.442d,.439d,.433d,.428d,.422d,.419d,.418d,.418d,.418d)
  EPg=@(.275d,.279d,.275d,.265d,.254d,.249d,.245d,.244d,.244d,.244d)
  CSg=@(.386d,.387d,.386d,.383d,.379d,.377d,.375d,.374d,.374d,.374d)
  RD=@(.044d,.044d,.044d,.044d,.044d,.043d,.043d,.042d,.042d,.042d)
  SGA=@(.086d,.085d,.085d,.085d,.084d,.084d,.083d,.083d,.083d,.083d)
  Cap=@(.040d,.042d,.041d,.038d,.035d,.033d,.032d,.032d,.032d,.032d)
  DA=@(.026d,.026d,.026d,.0255d,.025d,.0245d,.024d,.024d,.024d,.024d)
  WC=@(.150d,.153d,.154d,.154d,.154d,.153d,.152d,.152d,.152d,.152d)
  Other=@(.0035d,.004d,.004d,.0038d,.0035d,.0033d,.0032d,.0030d,.0030d,.0030d)
 }
}
# Distress stress inputs. These are recovery judgments, not marks.
[decimal]$distressedEbitda=2350
[decimal]$distressedCapex=550
[decimal]$distressedCashTax=350
[decimal]$distressedWorkingAndOther=130
[decimal]$distressedReserve=400
[decimal]$distressedSeniorAdditional=600
[int]$recoveryYear=3

[decimal]$factor=1
for ($i=1; $i -le 2; $i++) { $factor *= 1.10d }
if ((121d/$factor) -ne 100d) { throw 'Decimal check failed.' }
[decimal]$r=$treasury+$erp
[decimal]$q3NetOp=$balance.Assets-$balance.Cash-$balance.PensionAsset-
    ($balance.Liabilities-$bookDebt-$balance.PensionLiab-$balance.AccruedInterest)
[decimal]$q3WC=$balance.AR+$balance.Inv+$balance.ContractAsset-$balance.AP-$balance.ContractLiab
[decimal]$q3Other=$q3NetOp-$q3WC-$balance.CapitalAssets
[decimal]$icQ3=$q3NetOp+$operatingCash
[decimal]$L=$openingDebt/$icQ3
[decimal]$excess=$quarterCash+$preDateCashFlow-$declaredDividend*$commonBasic-$operatingCash-$foreignReserve
[decimal]$novWC=$q3WC+$preDateWC
[decimal]$novFixed=$balance.CapitalAssets+($q4Capex-$q4DA)*2d/3d
[decimal]$novOther=$q3Other+$q4Other*2d/3d-$transitionReserve
[decimal]$novIC=$operatingCash+$novWC+$novFixed+$novOther
[decimal]$novEquity=$novIC-$openingDebt-$minorityBook
[decimal]$q4Total=0d
[decimal]$q4GP=0d
for ($j=0;$j -lt 3;$j++) {
    $q4Total += $q4Sales[$j]
    $q4GP += $q4Sales[$j]*$q4Gross[$j]
}
[decimal]$q4EBIT=$q4GP-$q4RD-$q4SGA-$q4SBC-$q4Brand-$q4Env-$q4AcqAm

function Get-Value($c, [decimal]$discount, [bool]$noBorrow, [bool]$freeze, $baseRows) {
    [decimal]$g=$c.g
    [decimal]$return=$c.R
    if ($return -eq 0d) { $return=$discount }
    [decimal]$explicitReturn=$c.R
    if ($explicitReturn -eq 0d) { $explicitReturn=$r }
    [decimal]$debt=$openingDebt
    [decimal]$wc=$novWC
    [decimal]$fixed=$novFixed
    [decimal]$otherBS=$novOther
    [decimal]$equity=$novEquity
    [decimal]$pv=0d
    [decimal]$df=1d
    [decimal]$cumulativeDebt=0d
    [decimal[]]$sales=@(0d,0d,0d)
    $rows = foreach ($p in $periods) {
        $i=$p-1
        $oi=$i
        if ($freeze -and $p -gt 4) { $oi=3 }
        [decimal[]]$growth=@(($c.ESv[$i]+$c.Price[$i]),($c.EPv[$i]+$c.Price[$i]),($c.CSv[$i]+$c.Price[$i]))
        [decimal[]]$margin=@($c.ESg[$oi],$c.EPg[$oi],$c.CSg[$oi])
        [decimal]$annual=0d
        [decimal]$partial=0d
        [decimal]$salesTotal=0d
        [decimal]$gross=0d
        for ($j=0;$j -lt 3;$j++) {
            if ($p -eq 1) {
                [decimal]$annualSegment=($nineMonth[$j]+$q4Sales[$j])*(1d+$growth[$j])
                [decimal]$partialSegment=$annualSegment-$q4Sales[$j]/3d*(1d+$growth[$j])
                $annual += $annualSegment
                $partial += $partialSegment
                $sales[$j]=$partialSegment+$q4Sales[$j]/3d
                $gross += $partialSegment*$margin[$j]+$q4Sales[$j]/3d*$q4Gross[$j]
            } else {
                $sales[$j] *= (1d+$growth[$j])
                $gross += $sales[$j]*$margin[$j]
            }
            $salesTotal += $sales[$j]
        }
        [decimal]$rd=$salesTotal*$c.RD[$oi]
        [decimal]$sga=$salesTotal*$c.SGA[$oi]
        [decimal]$stock=$salesTotal*$sbc[$i]
        [decimal]$env=$salesTotal*$ongoingEnvPct
        [decimal]$amort=$acqAm[$i]
        [decimal]$minority=$salesTotal*$minorityPct
        [decimal]$da=$salesTotal*$c.DA[$oi]
        [decimal]$cap=$salesTotal*$c.Cap[$oi]
        [decimal]$other=$salesTotal*$c.Other[$i]
        if ($p -eq 1) {
            $rd=$q4RD/3d+$partial*$c.RD[$i]
            $sga=$q4SGA/3d+$partial*$c.SGA[$i]
            $stock=$q4SBC/3d+$partial*$sbc[$i]
            $env=$q4Env/3d+$partial*$ongoingEnvPct
            $amort=$q4AcqAm/3d+$acqAm[$i]*11d/12d
            $minority=$q4Minority/3d+$partial*$minorityPct
            $da=$q4DA/3d+$partial*$c.DA[$i]
            $cap=$q4Capex/3d+$partial*$c.Cap[$i]
            $other=$q4Other/3d+$partial*$c.Other[$i]
        }
        [decimal]$ebit=$gross-$rd-$sga-$stock-$env-$amort-$brand[$i]
        if ($freeze -and $p -gt 4) { $ebit=$salesTotal*$frozenMargin }
        if ($p -eq 4) { [decimal]$frozenMargin=$ebit/$salesTotal }
        [decimal]$taxRate=$taxMature
        if ($p -le 2) { $taxRate=$taxNear }
        [decimal]$credit=0d
        if ($p -le 2) { $credit=5d }
        [decimal]$wEnd=$salesTotal*$c.WC[$oi]
        [decimal]$deltaWC=$wEnd-$wc
        [decimal]$nopat=$ebit*(1d-$taxRate)
        # Phase in continuing program rights, capitalized engineering, and technology
        # replenishment over the last two years. Keep plant and equipment capex separate.
        if ($p -ge 9) {
            if ($freeze) {
                $other=$baseRows[$i].Other
            } else {
                [decimal]$requiredOther=$nopat*$g/$explicitReturn-$cap+$da-$deltaWC
                if ($p -eq 9) { $other=($other+$requiredOther)/2d } else { $other=$requiredOther }
            }
        }
        [decimal]$operatingInvestment=$cap-$da+$deltaWC+$other
        [decimal]$invest=$operatingInvestment+$transitionPayments[$i]
        [decimal]$interest=5d*($refi+$c.Spread)
        [int]$openYear=2025+$p
        foreach ($maturity in $fixedNotes.Keys) {
            $tranche=$fixedNotes[$maturity]
            if ([int]$maturity -le $openYear) {
                $interest += $tranche[0]*($refi+$c.Spread)
            } else {
                $interest += $tranche[0]*$tranche[1]
            }
        }
        $interest += $cumulativeDebt*($refi+$c.Spread)
        [decimal]$pretax=$ebit-$interest
        [decimal]$tax=$pretax*$taxRate-$credit
        [decimal]$net=$pretax-$tax-$minority
        [decimal]$netBorrow=0d
        if ($c.Credit -and -not $noBorrow -and $operatingInvestment -gt 0d) {
            [decimal]$adjustedEBITDA=$ebit+$da+$stock+$env+$brand[$i]
            [decimal]$debtLimit=[math]::Min($grossLeverageCap*($ebit+$da),$netLeveragePolicy*$adjustedEBITDA+$operatingCash)
            [decimal]$headroom=[math]::Max(0d,$debtLimit-$debt)
            $netBorrow=[math]::Min([math]::Min($L*$operatingInvestment,$operatingInvestment),[math]::Min($headroom,$revolver-$cumulativeDebt))
        }
        [decimal]$ocf=$net-$invest+$netBorrow
        $df *= 1d+$discount
        [decimal]$pvCash=$ocf/$df
        $pv += $pvCash
        $wc=$wEnd
        $fixed += $cap-$da
        $otherBS += $other+$transitionPayments[$i]
        $debt += $netBorrow
        $cumulativeDebt += $netBorrow
        $equity += $net-$ocf
        [decimal]$assets=$operatingCash+$wc+$fixed+$otherBS
        [decimal]$sources=$debt+$minorityBook+$equity
        if ([math]::Abs($assets-$sources) -gt .000001d) { throw ('Unbalanced period ' + $p) }
        [pscustomobject][ordered]@{
            P=$p; Annual27=$annual; Nov27Stub=$partial; ES=$sales[0]; EP=$sales[1]; CS=$sales[2]; Sales=$salesTotal
            Gross=$gross; RD=$rd; SGA=$sga; SBC=$stock; Env=$env; AcqAM=$amort; Brand=$brand[$i]; EBIT=$ebit
            Margin=100d*$ebit/$salesTotal; Int=$interest; Tax=$tax; Minority=$minority; NI=$net
            DA=$da; Cap=$cap; WCinv=$deltaWC; Other=$other; Sep=$transitionPayments[$i]; Invest=$invest; Borrow=$netBorrow
            FCFE=$ocf; PV=$pvCash; Cash=$operatingCash; WC=$wc; Fixed=$fixed; OtherBS=$otherBS
            Total=$assets; Debt=$debt; NCI=$minorityBook; Common=$equity; Diff=$assets-$sources
        }
    }
    $last=$rows[-1]
    [decimal]$sales11=$last.Sales*(1d+$g)
    [decimal]$ebit11=$last.EBIT*(1d+$g)
    [decimal]$nopat11=$ebit11*(1d-$taxMature)
    [decimal]$interest11=$debt*($refi+$c.Spread)
    [decimal]$ni11=($ebit11-$interest11)*(1d-$taxMature)-$sales11*$minorityPct
    [decimal]$netInvest11=$g/$return*$nopat11
    [decimal]$cap11=$last.Cap*(1d+$g)
    [decimal]$da11=$last.DA*(1d+$g)
    [decimal]$wc11=$last.WC*$g
    [decimal]$other11=$netInvest11-$cap11+$da11-$wc11
    [decimal]$borrow11=0d
    if ($c.Credit -and -not $noBorrow) {
        # Recurring borrowing maintains or lowers opening debt relative to sales and EBITDA.
        [decimal]$economicEBITDA11=$ebit11+$last.DA*(1d+$g)
        [decimal]$adjustedEBITDA11=$economicEBITDA11+($last.SBC+$last.Env)*(1d+$g)
        [decimal]$debtLimit11=[math]::Min($grossLeverageCap*$economicEBITDA11,$netLeveragePolicy*$adjustedEBITDA11+$operatingCash)
        [decimal]$headroom=[math]::Max(0d,$debtLimit11-$debt)
        $borrow11=[math]::Min([math]::Min($L*$netInvest11,$netInvest11),[math]::Min($debt*$g,$headroom))
    }
    [decimal]$owner11=$ni11-$netInvest11+$borrow11
    [decimal]$tv=$owner11/($discount-$g)
    [decimal]$pvtv=$tv/$df
    [decimal]$value=($pv+$pvtv+$excess)/$shares
    [pscustomobject]@{
        Rows=$rows; G=$g; R=$return; ReinvestRate=$g/$return; Sales11=$sales11; EBIT11=$ebit11; NOPAT11=$nopat11
        Int11=$interest11; NI11=$ni11; Invest11=$netInvest11; Cap11=$cap11; DA11=$da11; WC11=$wc11; Other11=$other11; Borrow11=$borrow11; FCFE11=$owner11
        TV=$tv; PVTV=$pvtv; PVExplicit=$pv; Unfloored=$value; Value=[math]::Max(0d,$value)
    }
}

function Format-Schedule($rows, [string[]]$cols) {
    '| ' + ($cols -join ' | ') + ' |'
    '| ' + (($cols | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($row in $rows) {
        '| ' + (($cols | ForEach-Object {
            if ($_ -eq 'Margin') { '{0:F2}%' -f $row.$_ } else { '{0:N0}' -f $row.$_ }
        }) -join ' | ') + ' |'
    }
}

'Decimal check: 121 discounted at 10% for two years = 100.'
'Rates: r={0:P2}; Treasury={1:P2}; ERP={2:P2}; L={3:P6}' -f $r,$treasury,$erp,$L
'Capital: Q3 net operating={0:N2}, Q3 IC={1:N2}, Nov WC={2:N2}, fixed={3:N2}, other={4:N2}, IC={5:N2}, common={6:N2}, excess={7:N4}' -f $q3NetOp,$icQ3,$novWC,$novFixed,$novOther,$novIC,$novEquity,$excess
'Q4: sales={0:N0}; gross={1:N2}; EBIT={2:N2}; Q4 standalone adjusted proxy={3:N2}; FY2026 sales={4:N0}; FY2026 comparable growth={5:P2}' -f $q4Total,$q4GP,$q4EBIT,($q4EBIT+$q4SBC+$q4Brand+$q4Env+$q4AcqAm),(13518d+$q4Total),((13518d+$q4Total)/17716d-1d)
[decimal]$historicalIC24=16845d-244d-8017d
[decimal]$historicalIC25=17685d-213d-(9189d-9d)
[decimal]$historicalROIC25=3716d*(1d-$historicalTax)/(($historicalIC24+$historicalIC25)/2d)
[decimal]$ttmROIC=3264d*(1d-$historicalTax)/(($historicalIC25+$q3NetOp)/2d)
'FY2026 pro forma adjusted EBIT proxy={0:N2}; FY2026 capex={1:N0}' -f ($nineMonthProFormaAdjEBIT+$q4EBIT+$q4SBC+$q4Brand+$q4Env+$q4AcqAm),(428d+$q4Capex)
'Historical ex-cash IC24={0:N0}; IC25={1:N0}; Q3 IC ex cash={2:N0}; 2025 ROIC={3:P2}; TTM ROIC proxy={4:P2}' -f $historicalIC24,$historicalIC25,$q3NetOp,$historicalROIC25,$ttmROIC
[decimal]$weighted=0d
foreach ($id in $cases.Keys) {
    $c=$cases[$id]
    $v=Get-Value $c $r $false $false
    ''
    '{0}: {1}' -f $id,$c.Name
    'FY27 sales {0:N2}; Jan-Nov 27 sales {1:N2}; Dec26 sales {2:N2}' -f $v.Rows[0].Annual27,$v.Rows[0].Nov27Stub,($q4Total/3d)
    Format-Schedule $v.Rows @('P','ES','EP','CS','Sales','Gross','RD','SGA','SBC','Env','AcqAM','Brand','EBIT','Margin','Int','Tax','Minority','NI')
    Format-Schedule $v.Rows @('P','DA','Cap','WCinv','Other','Sep','Invest','Borrow','FCFE','PV','WC','Fixed','OtherBS','Total','Debt','Common','Diff')
    'P11 rev {0:N2}; EBIT {1:N2}; NOPAT {2:N2}; interest {3:N2}; NIc {4:N2}; I {5:N2}; borrowing {6:N2}; FCFE {7:N2}' -f $v.Sales11,$v.EBIT11,$v.NOPAT11,$v.Int11,$v.NI11,$v.Invest11,$v.Borrow11,$v.FCFE11
    'P11 split capex {0:N2}; DA {1:N2}; working capital {2:N2}; other {3:N2}' -f $v.Cap11,$v.DA11,$v.WC11,$v.Other11
    'g {0:P2}; R {1:P2}; reinvestment {2:P2}; TV {3:N2}; PVTV {4:N2}; PVEX {5:N2}; unfloored {6:N4}; value {7:N4}' -f $v.G,$v.R,$v.ReinvestRate,$v.TV,$v.PVTV,$v.PVExplicit,$v.Unfloored,$v.Value
    $low=Get-Value $c ($r-.01d) $false $false
    $hi=Get-Value $c ($r+.01d) $false $false
    $no=Get-Value $c $r $true $false
    $f=Get-Value $c $r $false $true $v.Rows
    'Sensitivity: {0:N4} | {1:N4} | {2:N4} | {3:N4}' -f $low.Value,$hi.Value,$no.Value,$f.Value
    'P4 capex/D&A/WC ratios: {0:P3} | {1:P3} | {2:P3}; P10: {3:P3} | {4:P3} | {5:P3}' -f ($v.Rows[3].Cap/$v.Rows[3].Sales),($v.Rows[3].DA/$v.Rows[3].Sales),($v.Rows[3].WC/$v.Rows[3].Sales),($v.Rows[9].Cap/$v.Rows[9].Sales),($v.Rows[9].DA/$v.Rows[9].Sales),($v.Rows[9].WC/$v.Rows[9].Sales)
    $weighted += $v.Value*$probabilities[$id]
}
[decimal]$distressedCash=$distressedEbitda-$distressedCapex-$distressedCashTax-$distressedWorkingAndOther
[decimal]$distressedEnterprise=$distressedCash/$r
[decimal]$dResidual=$distressedEnterprise+$distressedReserve-$openingDebt-$distressedSeniorAdditional-$minorityBook
[decimal]$dfD=1d
for ($p=1;$p -le $recoveryYear;$p++) { $dfD*=1d+$r }
'D: enterprise={0:N0}; residual={1:N0}; unfloored per share={2:N4}; floored per share={3:N4}' -f $distressedEnterprise,$dResidual,($dResidual/$dfD/$shares),([math]::Max(0d,$dResidual)/$dfD/$shares)
'D sensitivity residual at r - 100 bp: {0:N2}; at r + 100 bp: {1:N2}' -f ($distressedCash/($r-.01d)+$distressedReserve-$openingDebt-$distressedSeniorAdditional-$minorityBook),($distressedCash/($r+.01d)+$distressedReserve-$openingDebt-$distressedSeniorAdditional-$minorityBook)
$weighted += [math]::Max(0d,$dResidual)/$dfD/$shares*$probabilities.D
'Weighted value per share: {0:N4}' -f $weighted

