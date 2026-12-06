$ErrorActionPreference = 'Stop'

# Independent refutation-stage recomputation of the CRWV model.
# Currency is USD billions except per-share values. All financial arithmetic is
# decimal; discount factors are multiplied iteratively.

function D([string]$x) { [decimal]$x }
function A([string[]]$xs) { @($xs | ForEach-Object { [decimal]$_ }) }
function AD([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function F([decimal]$x,[int]$n=4) { $x.ToString("N$n",[Globalization.CultureInfo]::InvariantCulture) }

# Recheck a known decimal calculation first.
$Known = (D '100') / (D '4')
if ($Known -ne (D '25')) { throw 'Decimal arithmetic check failed' }

# Rate and valuation constants independently re-entered from primary sources.
$Treasury10Y = D '.0488'
$ERP = D '.0441'
$R = $Treasury10Y + $ERP
$Shares = D '.616370916'
$ExcessAssets = D '3.539'
$ValuationDate = [datetime]'2026-11-09'

# TTM = FY25 + 6M26 - 6M25. USD millions, copied from the filed statements.
$TTMInputs = [ordered]@{
    Revenue = @(5131,4653,2194)
    NetIncomeCommon = @(-1196,-1366,-634)
    DA = @(2454,2540,1003)
    Capex = @(10309,14117,3860)
    SBC = @(630,318,329)
    NetBorrowing = @(8430,11528,2821)
    OtherReinvestment = @(156,688,2)
}
$TTM = [ordered]@{}
foreach ($k in $TTMInputs.Keys) {
    $v = $TTMInputs[$k]
    $TTM[$k] = [decimal]$v[0] + [decimal]$v[1] - [decimal]$v[2]
}
# WC investment is the negative of filed operating-asset/liability cash-flow changes.
$WCSourceFY25 = (D '-2.749') + (D '-.784') + (D '.253') + (D '4.174') + (D '-.262')
$WCSource6M26 = (D '.607') + (D '-.611') + (D '.304') + (D '1.365') + (D '-.182')
$WCSource6M25 = (D '-1.505') + (D '-.070') + (D '-.289') + (D '.743') + (D '-.110')
$TTMWCInvestment = -$WCSourceFY25 - $WCSource6M26 + $WCSource6M25
$TTMOwnerCash = (D '-1.928') + (D '3.991') - (D '20.566') - $TTMWCInvestment - (D '.842') + (D '17.137')

# June 30, 2026 balance sheet.
$Assets = D '77.070'
$Debt = D '35.068'
$OldOperatingLiabilities = D '20.438'
$OperatingLeaseLiabilities = D '16.319'
$FinanceLeaseLiabilities = D '.221'
$CorrectOperatingLiabilities = $OldOperatingLiabilities + $OperatingLeaseLiabilities + $FinanceLeaseLiabilities
$OldIC = $Assets - $ExcessAssets - $OldOperatingLiabilities
$CorrectIC = $Assets - $ExcessAssets - $CorrectOperatingLiabilities
$OldL = $Debt / $OldIC
$CorrectL = $Debt / $CorrectIC

# June-to-valuation-date non-cash-flow opening bridge used in the challenged model.
$Q3Revenue = D '3.525'; $H1Revenue = D '4.653'; $FYRevenue = D '12.8'
$Q4Revenue = $FYRevenue - $H1Revenue - $Q3Revenue
$StubRevenue = $Q3Revenue + $Q4Revenue * (D '40') / (D '92')
$Q3Capex = D '12.5'; $H1Capex = D '14.117'; $FYCapex = D '37.0'
$Q4Capex = $FYCapex - $H1Capex - $Q3Capex
$StubCapex = $Q3Capex + $Q4Capex * (D '40') / (D '92')
$StubDA = (D '1.8') + (D '2.0') * (D '40') / (D '92')
$StubWC = D '-1.4'; $StubOther = D '.6'
$JunePPE = D '46.736'; $JuneNWC = D '-6.832'; $OpeningDebt = D '42.151'

function New-Case {
    param($Id,$Name,$Probability,$EndGW,$UnitRevenue,$PlatformRevenue,$OpMargin,$Capex,$DA,$WC,$Other,$Interest,$Tax,$SBC,$PlatformRepeat,$Renewal,$Reusable,$LossPct,$Restructure,$CoreGP,$PlatformGP,$G,$TerminalMargin,$TerminalInterest,$TerminalTax,$RestructurePeriod)
    [pscustomobject]@{Id=$Id;Name=$Name;Probability=[decimal]$Probability;EndGW=$EndGW;UnitRevenue=$UnitRevenue;PlatformRevenue=$PlatformRevenue;OpMargin=$OpMargin;Capex=$Capex;DA=$DA;WC=$WC;Other=$Other;Interest=$Interest;Tax=$Tax;SBC=$SBC;PlatformRepeat=$PlatformRepeat;Renewal=$Renewal;Reusable=$Reusable;LossPct=$LossPct;Restructure=$Restructure;CoreGP=[decimal]$CoreGP;PlatformGP=[decimal]$PlatformGP;G=[decimal]$G;TerminalMargin=[decimal]$TerminalMargin;TerminalInterest=[decimal]$TerminalInterest;TerminalTax=[decimal]$TerminalTax;RestructurePeriod=$RestructurePeriod}
}

$Cases = @()
$Cases += (New-Case 'O1' 'Platform breakout' .15 `
 (A @('3','4','5','5.8','6.5','6.6','6.6','6.6','6.6','6.6')) (A @('8.8','9','9.1','9.1','9','8.9','8.8','8.7','8.6','8.5')) (A @('3','5.5','8.5','12','16','20','23.5','26.5','29','31')) `
 (A @('.03','.10','.15','.18','.20','.21','.18','.14','.10','.065')) (A @('35','30','25','20','15','12','10','9','8.5','8.2')) (A @('10','15','19','22','23','22','20','18','16','14')) `
 (A @('-3','-2','-1','0','.5','.8','1','1','1','1')) (A @('1','.8','.6','.5','.4','.3','.2','.2','.2','.2')) (A @('.085','.080','.075','.070','.068','.065','.063','.062','.061','.060')) `
 (A @('0','.10','.18','.25','.25','.25','.25','.25','.25','.25')) (A @('.06','.05','.04','.03','.025','.02','.02','.02','.02','.02')) `
 @(0,0,0,1,1,1,1,1,1,1) @(0,0,0,1,1,1,1,1,1,1) @(1,1,1,1,1,1,1,1,1,1) (A @('0','0','0','0','0','0','0','0','0','0')) @(0,0,0,0,0,0,0,0,0,0) .35 .65 .025 .065 .060 .25 0)
$Cases += (New-Case 'O2' 'Capacity compounder' .40 `
 (A @('3.1','4.5','6.3','8','9.2','10.2','11','11.6','12','12.3')) (A @('9.2','9.4','9.5','9.4','9.2','9','8.8','8.6','8.4','8.2')) (A @('1.5','2.5','3.5','4.5','5.5','6.5','7.5','8','8.5','9')) `
 (A @('.04','.10','.14','.16','.17','.16','.13','.10','.075','.05')) (A @('38','42','40','35','30','24','19','15','12','10')) (A @('10','16','22','27','30','31','30','27','23','19')) `
 (A @('-3','-2','-1','0','.5','.8','1','1','1','1')) (A @('1','.8','.7','.6','.5','.4','.3','.2','.2','.2')) (A @('.085','.082','.080','.078','.075','.073','.071','.070','.069','.068')) `
 (A @('0','.10','.18','.25','.25','.25','.25','.25','.25','.25')) (A @('.06','.05','.04','.03','.025','.02','.02','.02','.02','.02')) `
 @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,1,1,1,1,1,1,1) @(1,1,1,1,1,1,1,1,1,1) (A @('0','0','0','0','0','0','0','0','0','0')) @(0,0,0,0,0,0,0,0,0,0) .35 .55 .025 .05 .068 .25 0)
$Cases += (New-Case 'O3' 'Contract harvest' .23 `
 (A @('2.7','3','3.1','3','2.7','2.3','1.9','1.6','1.4','1.3')) (A @('8.8','8.8','8.5','8','7.3','6.7','6.2','5.8','5.5','5.3')) (A @('.8','1','1.2','1.3','1.2','1','.8','.6','.5','.4')) `
 (A @('.03','.09','.12','.10','.07','.04','.01','-.02','-.04','-.05')) (A @('25','18','12','8','5','3','2','1.5','1.2','1')) (A @('10','14','16','16','14','11','8','6','4','3')) `
 (A @('-2','-1','0','1','2','2','1.5','1','.5','.2')) (A @('.5','.4','.3','.2','.1','.1','.1','.1','.1','.1')) (A @('.085','.087','.090','.092','.094','.095','.095','.095','.095','.095')) `
 (A @('0','0','0','0','0','0','0','0','0','0')) (A @('.06','.05','.04','.03','.03','.03','.03','.03','.03','.03')) `
 @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,0,0,0,0,0,0,0) @(1,1,1,1,1,1,1,1,1,1) (A @('0','0','0','0','0','0','0','0','0','0')) @(0,0,0,0,0,0,0,0,0,0) .32 .50 -.02 -.05 .095 0 0)
$Cases += (New-Case 'O4' 'Contract impairment' .14 `
 (A @('2.4','2.5','2.3','2','1.8','1.6','1.5','1.4','1.4','1.4')) (A @('7.5','7','6.5','6','5.8','5.7','5.6','5.5','5.4','5.3')) (A @('.5','.6','.6','.5','.4','.3','.3','.2','.2','.2')) `
 (A @('-.12','-.20','-.15','-.10','-.07','-.05','-.03','-.02','-.02','-.02')) (A @('22','12','6','4','3','2','1.5','1.2','1','1')) (A @('10','13','13','11','9','7','5','4','3','2.5')) `
 (A @('1','3','3','2','1','.5','.2','0','0','0')) (A @('.5','.5','.4','.3','.2','.1','.1','.1','.1','.1')) (A @('.10','.11','.12','.12','.12','.12','.12','.12','.12','.12')) `
 (A @('0','0','0','0','0','0','0','0','0','0')) (A @('.07','.07','.06','.06','.05','.05','.05','.05','.05','.05')) `
 @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,0,0,0,0,0,0,0) @(1,0,0,0,0,0,0,0,0,0) (A @('0','.15','.12','.10','.08','.05','.03','.02','.02','.02')) @(0,0,0,0,0,0,0,0,0,0) .25 .40 0 -.02 .12 0 0)
$Cases += (New-Case 'O5' 'Capital restructuring' .08 `
 (A @('2.2','1.8','0','0','0','0','0','0','0','0')) (A @('7','5','0','0','0','0','0','0','0','0')) (A @('.5','.3','0','0','0','0','0','0','0','0')) `
 (A @('-.20','-.40','0','0','0','0','0','0','0','0')) (A @('18','4','0','0','0','0','0','0','0','0')) (A @('10','11','0','0','0','0','0','0','0','0')) `
 (A @('2','3','0','0','0','0','0','0','0','0')) (A @('1','1','0','0','0','0','0','0','0','0')) (A @('.12','.15','0','0','0','0','0','0','0','0')) `
 (A @('0','0','0','0','0','0','0','0','0','0')) (A @('.08','.08','0','0','0','0','0','0','0','0')) `
 @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,0,0,0,0,0,0,0) @(1,0,0,0,0,0,0,0,0,0) (A @('0','.20','0','0','0','0','0','0','0','0')) @(0,1,1,1,1,1,1,1,1,1) .20 .35 0 0 0 0 2)

function Run-Case {
    param($C,[decimal]$StartingIC,[decimal]$L,[string]$FundingMode,[bool]$LossTax,[bool]$NoFade=$false)
    $OtherJune = $StartingIC - $JunePPE - $JuneNWC
    $ppe = $JunePPE + $StubCapex - $StubDA
    $nwc = $JuneNWC + $StubWC
    $other = $OtherJune + $StubOther
    $debt = $OpeningDebt
    $priorGW = D '1.85'; $rows=@(); $repeatCount=0; $platformResolved=0; $impairmentEver=0; $capacityGrowthCount=0
    $lossRate = (D '.146') / (D '1.220')

    for ($i=0;$i -lt 10;$i++) {
        $p=$i+1
        if ($C.RestructurePeriod -gt 0 -and $p -gt $C.RestructurePeriod) { $avg=D '0';$core=D '0';$rev=D '0';$priorGW=D '0' }
        else { $avg=($priorGW+$C.EndGW[$i])/(D '2');$core=$avg*$C.UnitRevenue[$i];$rev=$core+$C.PlatformRevenue[$i] }
        $margin=$C.OpMargin[$i];$capex=$C.Capex[$i];$da=$C.DA[$i];$wc=$C.WC[$i];$oth=$C.Other[$i]
        if ($NoFade -and $i -ge 7 -and $rev -ne 0) {
            $p7avg=($C.EndGW[5]+$C.EndGW[6])/(D '2');$p7rev=$p7avg*$C.UnitRevenue[6]+$C.PlatformRevenue[6]
            $margin=$C.OpMargin[6];$capex=$rev*($C.Capex[6]/$p7rev);$da=$rev*($C.DA[6]/$p7rev);$wc=$rev*($C.WC[6]/$p7rev);$oth=$rev*($C.Other[6]/$p7rev)
        }
        if ($C.RestructurePeriod -gt 0 -and $p -gt $C.RestructurePeriod) { $debt=D '0';$ppe=D '0';$nwc=D '0';$other=D '0';$debtOpen=D '0' } else { $debtOpen=$debt }
        $ebit=$rev*$margin;$interest=$debtOpen*$C.Interest[$i];$pretax=$ebit-$interest
        if ($pretax -gt 0) { $tax=$pretax*$C.Tax[$i] } elseif ($LossTax) { $tax=(-$pretax)*$lossRate } else { $tax=D '0' }
        $ni=$pretax-$tax;$netInv=$capex-$da+$wc+$oth
        if ($FundingMode -eq 'Original' -and ($C.Id -eq 'O1' -or $C.Id -eq 'O2')) { $share=D '.80' }
        elseif (($C.Id -eq 'O4' -or $C.Id -eq 'O5') -and $i -gt 0) { $share=D '0' }
        else { $share=$L }
        $nb=$share*$netInv;if (($debtOpen+$nb) -lt 0) { $nb=-$debtOpen }
        $debtClose=$debtOpen+$nb;$owner=$ni-$netInv+$nb
        $ppeClose=$ppe+$capex-$da;if($ppeClose -lt 0){$ppeClose=D '0'};$nwcClose=$nwc+$wc;$otherClose=$other+$oth;$icClose=$ppeClose+$nwcClose+$otherClose
        $ownerMargin=if($rev -ne 0){$owner/$rev}else{D '0'}
        $platRevShare=if($rev -ne 0){$C.PlatformRevenue[$i]/$rev}else{D '0'}
        $gp=$core*$C.CoreGP+$C.PlatformRevenue[$i]*$C.PlatformGP;$platGPShare=if($gp -ne 0){$C.PlatformRevenue[$i]*$C.PlatformGP/$gp}else{D '0'}
        $platformScale=($platRevShare -ge (D '.15') -or $platGPShare -ge (D '.20'))
        $single=($platformScale -and $C.PlatformRepeat[$i] -eq 1 -and $ownerMargin -ge (D '.10') -and $nb -le 0)
        if($single){$repeatCount++}else{$repeatCount=0};if($repeatCount -ge 2){$platformResolved=1}
        $growth=[int]($C.EndGW[$i] -gt $priorGW);if($p -ge 6 -and $p -le 10 -and $growth){$capacityGrowthCount++}
        $capacityByP5=if($p -ge 5){[int]($C.EndGW[4] -ge (D '3'))}else{0}
        $renewed=if($p -ge 4){[int](($C.Renewal[3..$i]|Measure-Object -Sum).Sum -gt 0)}else{0}
        $capacityPass=[int]($p -eq 10 -and $capacityByP5 -eq 1 -and $renewed -eq 1 -and $capacityGrowthCount -ge 3 -and $C.Reusable[$i] -eq 1)
        $impair=[int]($C.LossPct[$i] -ge (D '.10'));if($impair){$impairmentEver=1}
        $residual=[int]($p -eq 10 -and $C.Restructure[$i] -eq 0 -and $impairmentEver -eq 0 -and $platformResolved -eq 0 -and $capacityPass -eq 0)
        $ownerCapital=$icClose-$debtClose
        $rows += [pscustomobject]@{P=$p;Revenue=$rev;EBIT=$ebit;Interest=$interest;Pretax=$pretax;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$oth;NetInv=$netInv;Share=$share;NB=$nb;OwnerCash=$owner;OwnerMargin=$ownerMargin;PPE=$ppeClose;NWC=$nwcClose;OtherCap=$otherClose;IC=$icClose;Debt=$debtClose;OwnerCapital=$ownerCapital;PlatformResolved=$platformResolved;CapacityPass=$capacityPass;Residual=$residual;Impairment=$impairmentEver;Restructure=$C.Restructure[$i]}
        $debt=$debtClose;$ppe=$ppeClose;$nwc=$nwcClose;$other=$otherClose;$priorGW=$C.EndGW[$i]
    }

    $terminal=$null
    if($C.RestructurePeriod -eq 0){
        $last=$rows[9];$termRev=$last.Revenue*((D '1')+$C.G)
        if($NoFade){
            $p7=$rows[6];$tm=$C.OpMargin[6];$tda=$termRev*($p7.DA/$p7.Revenue);$tcapex=$termRev*($p7.Capex/$p7.Revenue);$twc=$termRev*($p7.WC/$p7.Revenue);$toth=$termRev*($p7.Other/$p7.Revenue);$tinv=$tcapex-$tda+$twc+$toth
        }else{
            $tm=$C.TerminalMargin;$tda=$termRev*($last.DA/$last.Revenue);$twc=($termRev-$last.Revenue)*($last.WC/$last.Revenue);$toth=$termRev*($last.Other/$last.Revenue);$tinv=$C.G*$last.IC;$tcapex=$tda+$tinv-$twc-$toth
        }
        $tebit=$termRev*$tm;$tinterest=$last.Debt*$C.TerminalInterest;$tpretax=$tebit-$tinterest
        if($tpretax -gt 0){$ttax=$tpretax*$C.TerminalTax}elseif($LossTax){$ttax=(-$tpretax)*$lossRate}else{$ttax=D '0'}
        $tni=$tpretax-$ttax
        if($FundingMode -eq 'Original' -and ($C.Id -eq 'O1' -or $C.Id -eq 'O2')){$tshare=D '.80'}else{$tshare=$L}
        $tnb=$tshare*$tinv;if(($last.Debt+$tnb)-lt 0){$tnb=-$last.Debt};$toc=$tni-$tinv+$tnb
        $tnopat=$tebit*((D '1')-$C.TerminalTax);$bsroc=if(($last.IC+$tinv)-ne 0){$tnopat/($last.IC+$tinv)}else{$null}
        $terminal=[pscustomobject]@{Revenue=$termRev;NI=$tni;NetInv=$tinv;NB=$tnb;OwnerCash=$toc;NOPAT=$tnopat;BSROC=$bsroc}
    }
    $factor=D '1';$pv=D '0';foreach($x in $rows){$factor=$factor*((D '1')+$R);$pv+=$x.OwnerCash/$factor}
    $tv=D '0';$pvtv=D '0';if($terminal){$tv=$terminal.OwnerCash/($R-$C.G);$pvtv=$tv/$factor}
    $unfloored=$pv+$pvtv+$ExcessAssets;$value=if($unfloored -lt 0){D '0'}else{$unfloored/$Shares}
    [pscustomobject]@{Id=$C.Id;Name=$C.Name;Probability=$C.Probability;Rows=$rows;Terminal=$terminal;PVExplicit=$pv;TV=$tv;PVTV=$pvtv;UnflooredPS=$unfloored/$Shares;Value=$value;OpeningIC=$StartingIC+($StubCapex-$StubDA+$StubWC+$StubOther);L=$L}
}

function Run-Set([string]$Name,[decimal]$IC,[decimal]$L,[string]$Funding,[bool]$LossTax,[bool]$NoFade=$false){
    $rs=@();foreach($c in $Cases){$rs+=Run-Case $c $IC $L $Funding $LossTax $NoFade}
    $weighted=D '0';foreach($x in $rs){$weighted+=$x.Probability*$x.Value}
    [pscustomobject]@{Name=$Name;Results=$rs;Weighted=$weighted}
}

$Sets=@()
$Sets += Run-Set 'MODELED_RECOMPUTE' $OldIC $OldL 'Original' $false
$Sets += Run-Set 'R1_LEASE_CORRECTED' $CorrectIC $CorrectL 'Original' $false
$Sets += Run-Set 'R2_FINANCING_CORRECTED' $CorrectIC $CorrectL 'BalanceSheetL' $false
$Sets += Run-Set 'FINAL_WITH_LOSS_TAX' $CorrectIC $CorrectL 'BalanceSheetL' $true
$Sets += Run-Set 'FINAL_NO_FADE' $CorrectIC $CorrectL 'BalanceSheetL' $true $true

Write-Output "KNOWN 100/4=$(F $Known 2)"
Write-Output "RATE treasury=$(F $Treasury10Y 4) erp=$(F $ERP 4) r=$(F $R 4)"
Write-Output "TTM revenue_m=$(F $TTM.Revenue 0) ni_common_m=$(F $TTM.NetIncomeCommon 0) da_m=$(F $TTM.DA 0) capex_m=$(F $TTM.Capex 0) wc_inv_m=$(F ($TTMWCInvestment*1000) 0) other_m=$(F $TTM.OtherReinvestment 0) net_borrow_m=$(F $TTM.NetBorrowing 0) owner_cash_m=$(F ($TTMOwnerCash*1000) 0)"
Write-Output "LEASE_CHECK old_ic=$(F $OldIC 3) corrected_ic=$(F $CorrectIC 3) old_L=$(F $OldL 6) corrected_L=$(F $CorrectL 6)"
Write-Output "OPENING corrected_ic=$(F ($CorrectIC+($StubCapex-$StubDA+$StubWC+$StubOther)) 3) debt=$(F $OpeningDebt 3) implied_owner_capital=$(F (($CorrectIC+($StubCapex-$StubDA+$StubWC+$StubOther))-$OpeningDebt) 3)"
foreach($s in $Sets){
    Write-Output "SET $($s.Name) weighted=$(F $s.Weighted 6)"
    foreach($x in $s.Results){
        $p10=$x.Rows[9];$termoc=if($x.Terminal){F $x.Terminal.OwnerCash 4}else{'na'};$bsroc=if($x.Terminal -and $x.Terminal.BSROC -ne $null){F $x.Terminal.BSROC 6}else{'na'}
        Write-Output "RESULT $($x.Id) value=$(F $x.Value 6) unfloored=$(F $x.UnflooredPS 6) pv_explicit=$(F $x.PVExplicit 4) pv_terminal=$(F $x.PVTV 4) p10_ic=$(F $p10.IC 4) p10_debt=$(F $p10.Debt 4) p10_owner_cap=$(F $p10.OwnerCapital 4) terminal_oc=$termoc bsroc=$bsroc O1resolved=$($p10.PlatformResolved) O2pass=$($p10.CapacityPass) O3residual=$($p10.Residual) impairment=$($p10.Impairment) restructure=$($p10.Restructure)"
    }
}

# Sequential effects, suitable for the ledger/change log.
for($i=0;$i -lt 5;$i++){
    $a=$Sets[0].Results[$i];$b=$Sets[1].Results[$i];$c=$Sets[2].Results[$i];$d=$Sets[3].Results[$i]
    Write-Output "EFFECT $($a.Id) R1=$(F ($b.Value-$a.Value) 6) R2=$(F ($c.Value-$b.Value) 6) R3=$(F ($d.Value-$c.Value) 6) total=$(F ($d.Value-$a.Value) 6)"
}
Write-Output "EFFECT WEIGHTED R1=$(F ($Sets[1].Weighted-$Sets[0].Weighted) 6) R2=$(F ($Sets[2].Weighted-$Sets[1].Weighted) 6) R3=$(F ($Sets[3].Weighted-$Sets[2].Weighted) 6) total=$(F ($Sets[3].Weighted-$Sets[0].Weighted) 6)"

# Explicit identities and probability check.
$prob=D '0';foreach($c in $Cases){$prob+=$c.Probability};Write-Output "CHECK probability=$(F $prob 12)"
$maxBridge=D '0';$maxBalance=D '0';foreach($x in $Sets[3].Results){foreach($z in $x.Rows){$bridge=AD (($z.NI+$z.DA-$z.Capex-$z.WC-$z.Other+$z.NB)-$z.OwnerCash);if($bridge -gt $maxBridge){$maxBridge=$bridge};$bal=AD (($z.PPE+$z.NWC+$z.OtherCap)-$z.IC);if($bal -gt $maxBalance){$maxBalance=$bal}}};Write-Output "CHECK max_owner_bridge_error=$(F $maxBridge 12) max_operating_bs_error=$(F $maxBalance 12)"

# Period detail for the corrected final schedules and their partition tests.
foreach($x in $Sets[3].Results){
    Write-Output "FINAL_SCHEDULE $($x.Id)"
    Write-Output 'P|End|Revenue|EBIT|Interest|Pretax|Tax|NI|DA|Capex|WC|Other|NetInv|FinShare|NetBorrow|OwnerCash|OCMargin|IC|Debt|OwnerCapital|O1Resolved|O2Pass|O3Residual|Impairment|Restructure'
    foreach($z in $x.Rows){$end=$ValuationDate.AddYears($z.P).ToString('yyyy-MM-dd');Write-Output (($z.P,$end,(F $z.Revenue 3),(F $z.EBIT 3),(F $z.Interest 3),(F $z.Pretax 3),(F $z.Tax 3),(F $z.NI 3),(F $z.DA 3),(F $z.Capex 3),(F $z.WC 3),(F $z.Other 3),(F $z.NetInv 3),(F $z.Share 6),(F $z.NB 3),(F $z.OwnerCash 3),(F $z.OwnerMargin 6),(F $z.IC 3),(F $z.Debt 3),(F $z.OwnerCapital 3),$z.PlatformResolved,$z.CapacityPass,$z.Residual,$z.Impairment,$z.Restructure)-join '|')}
}
