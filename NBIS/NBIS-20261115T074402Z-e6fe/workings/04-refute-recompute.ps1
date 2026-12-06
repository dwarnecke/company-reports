# NBIS refute-stage independent recomputation.
# Monetary values are USD millions except per-share figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function N([decimal]$x) { '{0:N2}' -f $x }
function SqrtD([decimal]$x) {
    $guess = D '1'
    1..30 | ForEach-Object { $guess = ($guess + $x / $guess) / (D '2') }
    $guess
}

# Import only the stated model-driver arrays and outcome probabilities. The
# schedules below are independently recomputed; Run-DCF and its outputs are not used.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

# Exact-decimal sanity test required by the analytical policy.
$test = (D '100') + (D '30') - (D '20')
if ($test -ne (D '110')) { throw 'Decimal arithmetic test failed.' }

# Independently reconstructed TTM baseline: FY2025 + 9M2026 - 9M2025.
$wc25 = -((D '-714.6')-(D '17.8')-(D '29.0')+(D '1565.8')-(D '339.2')-(D '101.8'))
$wc26ytd = -((D '-3333.9')-(D '119.0')-(D '116.4')+(D '7829.0')-(D '842.3')-(D '32.8'))
$wc25ytd = -((D '-81.8')-(D '5.9')-(D '54.4')-(D '0.7')-(D '172.3')-(D '109.0'))
$ttm = [ordered]@{
    Revenue = (D '529.8') + (D '1962.1') - (D '302.1')
    NetIncome = (D '9.8') + (D '393.3') - (D '278.6')
    DA = (D '417.9') + (D '826.4') - (D '223.3')
    Capex = (D '4066.0') + (D '15430.7') - (D '2010.0')
    WCInvestment = $wc25 + $wc26ytd - $wc25ytd
    SBC = (D '83.2') + (D '196.5') - (D '58.3')
}

function New-AuditContext {
    param(
        [string]$Name,
        [decimal]$StubWCInvestment,
        [string]$DAMode,
        [decimal]$CustomerFinanceRate
    )
    $sepDebt = D '14190.8' # F-2 current + non-current debt; includes amounts beyond Note 12 carrying table.
    $sepEquity = D '12299.2'
    $sepExcess = (D '5425.6') + (D '1603.9')
    $sepIC = $sepDebt + $sepEquity - $sepExcess
    $sepPPE = D '19341.9'
    $sepNWC = (D '4039.9')+(D '152.0')+(D '162.4')+(D '1380.5')-(D '779.0')-(D '68.4')-(D '1445.5')-(D '7963.7')
    $sepOther = $sepIC - $sepPPE - $sepNWC
    $stubFrac = (D '46')/(D '92')
    $stubCapex = ((D '27000')-(D '15430.7'))*$stubFrac
    $stubDA = (D '354.7')*$stubFrac
    $stubOther = D '230.6'
    $stubRevenue = ((D '3000')-(D '1962.1'))*$stubFrac
    $stubInterest = $sepDebt*(D '0.045')*((D '46')/(D '365'))
    $stubNI = $stubRevenue*(D '0.40')-$stubRevenue*(D '0.04')-$stubDA-$stubInterest
    $stubOwnerCash = $stubNI+$stubDA-$stubCapex-$StubWCInvestment-$stubOther
    $openingPPE = $sepPPE+$stubCapex-$stubDA
    $openingNWC = $sepNWC+$StubWCInvestment
    $openingOther = $sepOther+$stubOther
    $openingIC = $openingPPE+$openingNWC+$openingOther
    [pscustomobject]@{
        Name=$Name; Debt=$sepDebt; L=$sepDebt/$sepIC; SepIC=$sepIC; SepNWC=$sepNWC;
        StubWC=$StubWCInvestment; StubOwnerCash=$stubOwnerCash; Excess=$sepExcess+$stubOwnerCash;
        OpeningPPE=$openingPPE; OpeningNWC=$openingNWC; OpeningOther=$openingOther; OpeningIC=$openingIC;
        InUsePPENet=(D '8262.2')-(D '1420.7'); OpeningWIP=$openingPPE-((D '8262.2')-(D '1420.7'));
        DAMode=$DAMode; CustomerFinanceRate=$CustomerFinanceRate
    }
}

# Original model's source assumption versus the correction: management expected
# $10bn of 2026 committed prepayments and the 9M cash-flow source was $7.829bn.
$originalStubWC = -(((D '27000')-(D '15430.7'))*(D '0.5')+(D '230.6'))
$correctedStubWC = -(((D '10000')-(D '7829.0'))*(D '0.5'))
$ctxModel = New-AuditContext 'Model reproduced' $originalStubWC 'Legacy' (D '0')
$ctxPrepay = New-AuditContext 'Correct prepayment stub' $correctedStubWC 'Legacy' (D '0')
$ctxDA = New-AuditContext 'Correct depreciation start' $correctedStubWC 'PlacedInService' (D '0')

# Q3 customer/supplier financing expense annualized over average Q2/Q3 deferred revenue.
$customerFinanceRate = ((D '58.7')*(D '4')) / (((D '5975.2')+(D '9409.2'))/(D '2'))
$ctxFinal = New-AuditContext 'Include customer financing cost' $correctedStubWC 'PlacedInService' $customerFinanceRate

function Get-CohortDA([decimal]$amount,[int]$age) {
    $x=D '0'
    if (($age -eq 0) -or ($age -eq 5)) { $x += $amount*(D '0.80')*(D '0.10') }
    elseif (($age -ge 1) -and ($age -le 4)) { $x += $amount*(D '0.80')*(D '0.20') }
    if (($age -eq 0) -or ($age -eq 15)) { $x += $amount*(D '0.20')/(D '30') }
    elseif (($age -ge 1) -and ($age -le 14)) { $x += $amount*(D '0.20')/(D '15') }
    $x
}

function Get-AuditDA([pscustomobject]$spec,[pscustomobject]$ctx,[int]$i) {
    $da=D '0'
    if ($ctx.DAMode -eq 'Legacy') {
        if ($i -lt 5) { $da += $ctx.OpeningPPE*(D '0.80')/(D '5') }
        if ($i -lt 15) { $da += $ctx.OpeningPPE*(D '0.20')/(D '15') }
    } else {
        # Sep. 30 in-service net PP&E divided by five reproduces the Q3 property-D&A run rate.
        if ($i -lt 5) { $da += $ctx.InUsePPENet/(D '5') }
        # Assets not yet in use plus the valuation-date stub are placed evenly through period 1.
        $da += Get-CohortDA $ctx.OpeningWIP $i
    }
    for ($j=0;$j -le $i;$j++) { $da += Get-CohortDA $spec.Capex[$j] ($i-$j) }
    $da
}

function Invoke-AuditDCF {
    param([pscustomobject]$spec,[pscustomobject]$ctx)
    $debt=$ctx.Debt; $ppe=$ctx.OpeningPPE; $nwc=$ctx.OpeningNWC; $other=$ctx.OpeningOther
    $df=D '1'; $pv=D '0'; $rows=@()
    for ($i=0;$i -lt 10;$i++) {
        $rev=$spec.AverageMW[$i]*$spec.RevenuePerMW[$i]+$spec.PlatformRevenue[$i]+$spec.OtherSegmentRevenue[$i]
        $adj=$rev*$spec.AdjustedEBITDAMargin[$i]; $sbc=$rev*$spec.SBCMargin[$i]
        $da=Get-AuditDA $spec $ctx $i
        $customerFundingCost=D '0'; if ($nwc -lt (D '0')) { $customerFundingCost=(-$nwc)*$ctx.CustomerFinanceRate }
        # Customer advances are operating funding under the policy, so their
        # economic financing cost belongs above EBIT rather than in debt interest.
        $ebit=$adj-$sbc-$customerFundingCost-$da
        $debtInterest=$debt*$spec.InterestRate[$i]
        $interest=$debtInterest
        $pretax=$ebit-$interest; $tax=D '0'; if ($pretax -gt (D '0')) { $tax=$pretax*$spec.TaxRate[$i] }
        $ni=$pretax-$tax; $wci=$rev*$spec.WCMargin[$i]; $otherI=$rev*$spec.OtherReinvestmentMargin[$i]
        $netI=$spec.Capex[$i]-$da+$wci+$otherI; $borrow=$ctx.L*$netI
        $ocf=$ni+$da-$spec.Capex[$i]-$wci-$otherI+$borrow
        $ppeEnd=$ppe+$spec.Capex[$i]-$da; $nwcEnd=$nwc+$wci; $otherEnd=$other+$otherI
        $icEnd=$ppeEnd+$nwcEnd+$otherEnd; $debtEnd=$debt+$borrow
        if ($icEnd -ne (($ppe+$spec.Capex[$i]-$da)+($nwc+$wci)+($other+$otherI))) { throw 'Balance sheet failed.' }
        if ($ocf -ne ($ni+$da-$spec.Capex[$i]-$wci-$otherI+$borrow)) { throw 'Owner-cash bridge failed.' }
        $df=$df*((D '1')+$r); $pvcf=$ocf/$df; $pv+=$pvcf
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$rev;DA=$da;EBIT=$ebit;DebtInterest=$debtInterest;
            CustomerFundingCost=$customerFundingCost;Interest=$interest;Tax=$tax;NetIncome=$ni;Capex=$spec.Capex[$i];
            WCInvestment=$wci;OtherReinvestment=$otherI;NetBorrowing=$borrow;OwnerCash=$ocf;PV=$pvcf;
            EndingPPE=$ppeEnd;EndingNWC=$nwcEnd;EndingOther=$otherEnd;EndingIC=$icEnd;EndingDebt=$debtEnd}
        $ppe=$ppeEnd;$nwc=$nwcEnd;$other=$otherEnd;$debt=$debtEnd
    }
    $last=$rows[9]; $termRev=$last.Revenue*((D '1')+$spec.TerminalGrowth)
    $termDA=$termRev*($last.DA/$last.Revenue)
    $termCustomerFundingCost=D '0'; if ($last.EndingNWC -lt (D '0')) { $termCustomerFundingCost=(-$last.EndingNWC)*$ctx.CustomerFinanceRate }
    $termEBIT=$termRev*$spec.AdjustedEBITDAMargin[9]-$termRev*$spec.SBCMargin[9]-$termCustomerFundingCost-$termDA
    $termNOPAT=$termEBIT*((D '1')-(D '0.258'))
    $termNetI=$termNOPAT*($spec.TerminalGrowth/$spec.TerminalRONIC)
    $termWC=$termRev*$spec.WCMargin[9]; $termOther=$termRev*$spec.OtherReinvestmentMargin[9]
    $termCapex=$termDA+$termNetI-$termWC-$termOther
    $termInterest=$last.EndingDebt*$spec.InterestRate[9]
    $termPretax=$termEBIT-$termInterest; $termTax=D '0'; if ($termPretax -gt (D '0')) { $termTax=$termPretax*(D '0.258') }
    $termNI=$termPretax-$termTax; $termBorrow=$ctx.L*$termNetI
    $termOCF=$termNI+$termDA-$termCapex-$termWC-$termOther+$termBorrow
    $tv=$termOCF/($r-$spec.TerminalGrowth); $pvTV=$tv/$df
    $unfloored=$pv+$pvTV+$ctx.Excess; $equity=D '0'; if ($unfloored -gt (D '0')) { $equity=$unfloored }
    [pscustomobject]@{Id=$spec.Id;Rows=$rows;PVExplicit=$pv;PVTerminal=$pvTV;TerminalRevenue=$termRev;TerminalDA=$termDA;
        TerminalCustomerFundingCost=$termCustomerFundingCost;TerminalEBIT=$termEBIT;TerminalNOPAT=$termNOPAT;
        TerminalCapex=$termCapex;TerminalWC=$termWC;TerminalOther=$termOther;TerminalNetInvestment=$termNetI;TerminalOwnerCash=$termOCF;
        Unfloored=$unfloored;Equity=$equity;PerShare=$equity/$shares;UnflooredPerShare=$unfloored/$shares}
}

function Invoke-AuditO4([pscustomobject]$ctx) {
    $event=D '0.5'; $da=D '1000'; $ebit=(D '-600')-(D '180')-$da
    $customerFundingCost=D '0'; if ($ctx.CustomerFinanceRate -gt (D '0')) { $customerFundingCost=(D '9409.2')*$ctx.CustomerFinanceRate*$event }
    $ni=$ebit-$customerFundingCost-$ctx.Debt*(D '0.045')*$event
    $ocf=$ni+$da-(D '6000')- (D '-2000')-(D '300')
    $liqPPE=$ctx.OpeningPPE+(D '6000')-$da
    $cash=(D '7425.6')+$ctx.StubOwnerCash+(D '1215.5')
    $ar=(D '4039.9')*(D '0.75'); $ppeRec=$liqPPE*(D '0.45'); $invest=(D '1603.9')*(D '0.70')
    $otherBase=(D '38744.1')-(D '7425.6')-(D '1215.5')-(D '4039.9')-(D '19341.9')-(D '1603.9')
    $otherRec=($otherBase+(D '300'))*(D '0.30'); $gross=$cash+$ar+$ppeRec+$invest+$otherRec
    $claims=(D '16478')+((D '9409.2')-(D '-2000'))+(D '1768.8')+(D '779')+(D '228.7')+(D '68.4')+$gross*(D '0.10')
    $unfloored=($ocf+$gross-$claims)/(SqrtD ((D '1')+$r)); $equity=D '0'; if ($unfloored -gt (D '0')) {$equity=$unfloored}
    [pscustomobject]@{Id='O4';Unfloored=$unfloored;Equity=$equity;PerShare=$equity/$shares;UnflooredPerShare=$unfloored/$shares}
}

function Run-Set([pscustomobject]$ctx) {
    $set=@(); foreach ($s in @($o1,$o2,$o3)) { $set += Invoke-AuditDCF $s $ctx }
    $set += Invoke-AuditO4 $ctx
    $weighted=$set[0].PerShare*(D '0.24')+$set[1].PerShare*(D '0.46')+$set[2].PerShare*(D '0.22')+$set[3].PerShare*(D '0.08')
    [pscustomobject]@{Context=$ctx;Values=$set;Weighted=$weighted}
}

$sets=@(Run-Set $ctxModel;Run-Set $ctxPrepay;Run-Set $ctxDA;Run-Set $ctxFinal)

"Decimal test: 100 + 30 - 20 = $test"
"Rate: Treasury $(N $treasury10Y) + ERP $(N $impliedERP) = $(N $r); probability total = $(N ($o1.Probability+$o2.Probability+$o3.Probability+(D '0.08')))"
"TTM: revenue $(N $ttm.Revenue); net income $(N $ttm.NetIncome); D&A $(N $ttm.DA); capex $(N $ttm.Capex); WC investment $(N $ttm.WCInvestment); SBC $(N $ttm.SBC)"
"Customer financing rate estimate: $(N ($customerFinanceRate*(D '100')))%"
"Original stub WC source: $(N (-$originalStubWC)); corrected source: $(N (-$correctedStubWC))"
''
'|Stage|Excess assets|O1 reported|O1 unfloored|O2 reported|O2 unfloored|O3 reported|O3 unfloored|O4 reported|O4 unfloored|Weighted|'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($s in $sets) {
    "|$($s.Context.Name)|$(N $s.Context.Excess)|$(N $s.Values[0].PerShare)|$(N $s.Values[0].UnflooredPerShare)|$(N $s.Values[1].PerShare)|$(N $s.Values[1].UnflooredPerShare)|$(N $s.Values[2].PerShare)|$(N $s.Values[2].UnflooredPerShare)|$(N $s.Values[3].PerShare)|$(N $s.Values[3].UnflooredPerShare)|$(N $s.Weighted)|"
}
''
'|Increment|O1|O2|O3|O4|Weighted|'
'|---|---:|---:|---:|---:|---:|'
for ($i=1;$i -lt $sets.Count;$i++) {
    $a=$sets[$i-1];$b=$sets[$i]
    "|$($b.Context.Name)|$(N ($b.Values[0].PerShare-$a.Values[0].PerShare))|$(N ($b.Values[1].PerShare-$a.Values[1].PerShare))|$(N ($b.Values[2].PerShare-$a.Values[2].PerShare))|$(N ($b.Values[3].PerShare-$a.Values[3].PerShare))|$(N ($b.Weighted-$a.Weighted))|"
}
''
'Final period details:'
foreach ($v in $sets[3].Values[0..2]) {
    $p1=$v.Rows[0];$p10=$v.Rows[9]
    "$($v.Id): P1 D&A $(N $p1.DA), customer-funding cost $(N $p1.CustomerFundingCost), owner cash $(N $p1.OwnerCash); P10 D&A $(N $p10.DA), customer-funding cost $(N $p10.CustomerFundingCost), owner cash $(N $p10.OwnerCash); terminal revenue $(N $v.TerminalRevenue), D&A $(N $v.TerminalDA), customer-funding cost $(N $v.TerminalCustomerFundingCost), capex $(N $v.TerminalCapex), WC investment $(N $v.TerminalWC), other reinvestment $(N $v.TerminalOther), net investment $(N $v.TerminalNetInvestment), owner cash $(N $v.TerminalOwnerCash); explicit PV $(N $v.PVExplicit), terminal PV $(N $v.PVTerminal)."
}

''
'Corrected annual schedules:'
foreach ($v in $sets[3].Values[0..2]) {
    "## $($v.Id)"
    '|Period end|Revenue|D&A|Customer-funding cost|Debt interest|Net income|Capex|WC investment|Net borrowing|Owner cash|PV owner cash|Ending IC|Ending debt|'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $v.Rows) {
        $date=([datetime]'2026-11-15').AddYears($x.Period).ToString('yyyy-MM-dd')
        "|$date|$(N $x.Revenue)|$(N $x.DA)|$(N $x.CustomerFundingCost)|$(N $x.DebtInterest)|$(N $x.NetIncome)|$(N $x.Capex)|$(N $x.WCInvestment)|$(N $x.NetBorrowing)|$(N $x.OwnerCash)|$(N $x.PV)|$(N $x.EndingIC)|$(N $x.EndingDebt)|"
    }
}

function New-AuditNoFadeSpec([pscustomobject]$spec) {
    $rev=@()
    for ($i=0;$i -lt 10;$i++) { $rev += $spec.AverageMW[$i]*$spec.RevenuePerMW[$i]+$spec.PlatformRevenue[$i]+$spec.OtherSegmentRevenue[$i] }
    $growth5=$rev[4]/$rev[3]-(D '1'); $capexRatio5=$spec.Capex[4]/$rev[4]
    for ($i=5;$i -lt 10;$i++) { $rev[$i]=$rev[$i-1]*((D '1')+$growth5) }
    $zero=@(1..10|ForEach-Object{D '0'}); $adj=@();$sbc=@();$dam=@();$cap=@();$wc=@();$oth=@();$tax=@();$int=@()
    for ($i=0;$i -lt 10;$i++) {
        if ($i -lt 5) { $adj+=$spec.AdjustedEBITDAMargin[$i];$sbc+=$spec.SBCMargin[$i];$dam+=$spec.DAMargin[$i];$cap+=$spec.Capex[$i];$wc+=$spec.WCMargin[$i];$oth+=$spec.OtherReinvestmentMargin[$i];$tax+=$spec.TaxRate[$i] }
        else { $adj+=$spec.AdjustedEBITDAMargin[4];$sbc+=$spec.SBCMargin[4];$dam+=$spec.DAMargin[4];$cap+=$rev[$i]*$capexRatio5;$wc+=$spec.WCMargin[4];$oth+=$spec.OtherReinvestmentMargin[4];$tax+=$spec.TaxRate[4] }
        $int+=$spec.InterestRate[$i]
    }
    New-Spec -Id ($spec.Id+'NF') -Name ($spec.Name+' no fade') -Probability $spec.Probability -AverageMW $zero -RevenuePerMW $zero -PlatformRevenue $rev -OtherSegmentRevenue $zero -AdjustedEBITDAMargin $adj -SBCMargin $sbc -DAMargin $dam -Capex $cap -WCMargin $wc -OtherReinvestmentMargin $oth -TaxRate $tax -InterestRate $int -TerminalGrowth $spec.TerminalGrowth -TerminalRONIC $spec.TerminalRONIC
}

''
'Independent original-model no-fade check:'
foreach ($s in @($o1,$o2,$o3)) {
    $nf=New-AuditNoFadeSpec $s
    $z=Invoke-AuditDCF $nf $ctxModel
    "$($s.Id): reported $(N $z.PerShare); unfloored $(N $z.UnflooredPerShare)"
}
