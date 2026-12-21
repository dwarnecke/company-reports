$ErrorActionPreference = 'Stop'
# Load only the PS data section, before the original model's first function.
$model = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw -Encoding UTF8
$data = ($model -split '(?m)^function Get-NetAssets', 2)[0]
. ([scriptblock]::Create($data))

# Source checks and new scenario inputs, USD millions except ratios.
$ConservationBuffer = .025
$CountercyclicalBuffer = .010
$TreasuryRepo = 231
$TreasuryAndStructuredFin = 518
$RepoShare = $TreasuryRepo / $TreasuryAndStructuredFin
$LightPortfolioRetain = @(.242,.175,.150)
$LightNetIncomeConcession = .075
$LightFairCreditReduction = .040
$LightSeniorSupport = .010
$LightWeight = .10
$FtcEscrow = 16.0
$SepIC = (6332+10001+518+1057+347+659+25)-(1826+12733+994)
$DebtShare = 792 / $SepIC
$OpeningDebt = 792
$YearEndIC = (6517+10550+535+1115+330+659+25)-(1905+13110+1100)
$Stub = 12.0 / 92.0
$OpeningIC = $YearEndIC * (1 - $Stub) + $SepIC * $Stub
$InitialDebt = $OpeningDebt + ($OpeningIC - $SepIC) * $DebtShare
$LegalCash = $ClaimGross * $ClaimRetained * (1 - $ClaimTax)

$light = @{}
foreach ($key in $Cases.A.Keys) { $light[$key] = $Cases.A[$key] }
$light.Label = 'Capital Light Lending'
$light.P = $LightWeight
$light.TerminalReturn = 0
$Cases['G'] = $light

function Interpolate([array]$v, [int]$p) {
    $segments = @(@(1,5),@(5,10),@(10,20))
    for ($i=0;$i -lt $v.Count-1;$i++) {
        $left,$right = $segments[$i]
        if ($p -le $right) { return ($v[$i] * ($right-$p) + $v[$i+1] * ($p-$left))/($right-$left) }
    }
    $v[-1]
}
function Market([string]$id,[int]$period,[int]$stage,$old) {
    $c = $Cases[$id]
    $x = @{}
    foreach ($name in @('FairMix','FullMix','PLPrice','PFPrice','FFPrice','Members','Fee','Ads','FFRetain','PLRetain','Capital','DepRate','Proc','Credit','Labor','SBC','Capex','Float')) {
        $x[$name] = Interpolate $c[$name] $period
    }
    $sh = switch ($period) { 3 {1.0}; 4 {0.3}; default {0.0} }
    $vol = $c.InitialTicket * [math]::Pow(1 + $c.TicketGrowth,$period-1) * $c.Users[$period-1] * $c.Frequency[$period-1]
    $fullVolume = $vol * $x.FullMix
    $fairVolume = $vol * $x.FairMix
    $laterVolume = $vol - $fullVolume - $fairVolume
    $released = if ($id -eq 'G') { $x.FFRetain - (Interpolate $LightPortfolioRetain $period) } else {0}
    $fairBook = $fairVolume * ($x.FFRetain - $released)
    $loanBook = $fairBook + $laterVolume * $x.PLRetain
    $cash = $loanBook * (.6 - .002*[math]::Min(10,$period) + .025*$sh)
    $otherFin = $loanBook * (.05 + $LightSeniorSupport * $released/.08)
    $tied = $loanBook * (.086 - .002*[math]::Min(10,$period))
    $portfolioCapital = $loanBook * ($x.Capital + .016*$sh)
    $d = $loanBook + $cash + $otherFin - $tied - $portfolioCapital
    $paid = $x.Members * $x.Fee
    $repoIncome = if ($stage -ge 3) { ($old.OtherFin + $otherFin)/2 * .0235 * $RepoShare } else {0}
    $laterRevenue = $laterVolume * ($x.PLPrice - .00025*$sh)
    $fullRevenue = $fullVolume * $x.PFPrice
    $fairRevenue = $fairVolume * ($x.FFPrice - $released*$LightNetIncomeConcession - .0021*$sh) + .105 * ($old.FairBook - $fairBook)/2
    $otherRevenue = $paid + $x.Ads*$vol + .0235*($cash+$old.Cash)/2 + $repoIncome
    $rev = $laterRevenue + $fullRevenue + $fairRevenue + $otherRevenue
    $proc = ($laterVolume*.0071+$fullVolume*.0053+$fairVolume*.0063)*$x.Proc + $paid*.28
    $credit = ($laterVolume*.0061+$fullVolume*.0006+$fairVolume*.0155)*$x.Credit + $sh*($laterVolume*.0019+$fairVolume*.0055) - $fairVolume*$released*$LightFairCreditReduction
    $fund = ($d+$old.Deposits)*($x.DepRate+.005*$sh)/2 + ($tied+$old.Tied)*(.058+.012*$sh)/2 + $vol*(.00038+.0002*$sh)
    $staff = 0.0
    for($i=0;$i -lt 4;$i++) { $staff += $BaseOpex[$i]*[math]::Pow($rev/4800,$OpexElasticity[$i]) }
    $sbc = $rev*$x.SBC
    $da = $rev*(.016+.003*[math]::Exp(-$period/4))
    $capex = [math]::Max($x.Capex*$rev,110-$old.Fixed+$da)
    $operating = $staff*[math]::Pow(1.022,$period-1)*$x.Labor*(1-.025*$sh)+$sbc+$da
    # Four rate classes for the Dec 19 to Dec 19 bridge; 0.25 is fixed expense season share.
    $zero = if($stage -ge 5){0.0}else{0}
    $nci = 23*[math]::Pow(1+$G,$period-1)+.002*[math]::Max($zero,$rev-4800)
    [pscustomobject]@{
        FairBook=$fairBook; Cash=$cash; Loans=$loanBook; OtherFin=$otherFin; Tied=$tied; Deposits=$d
        Fixed=$old.Fixed+$capex-$da; Current=$vol*.0074; Accounts=$vol*(.0074+$x.Float)
        V=@($vol,$laterRevenue,$fullRevenue,$fairRevenue,$otherRevenue,$proc,$credit,$fund,$operating,$capex,$da,$sbc,$nci)
    }
}
function OptionAllocation([double]$equity,[int]$stage) {
    if ($equity -le 0) { return 0.0 }
    $gross = if($stage -lt 5){[math]::Max(0,$equity)}else{$equity}
    $units = $Shares
    foreach($line in $ExistingOptions) {
        if ($gross/$units -le $line.Strike) {break}
        $gross += $line.Shares*$line.Strike
        $units += $line.Shares
    }
    $gross/$units
}
function Valuation([string]$id,[int]$stage,[double]$rate,[string]$mode,$peak) {
    $c = $Cases[$id]
    $prev = [pscustomobject]@{Cash=6517; FairBook=4730; Loans=10550; OtherFin=535; Tied=1100; Deposits=13110; Current=1115; Accounts=1905; Fixed=330; V=@(43600,555,45,335,122,263,200,147,400,10,27,51,6)}
    $openWc = (1115-1905)*(1-$Stub) + (1057-1826)*$Stub
    if($stage -ge 6){
        $prev.Cash -= $FtcEscrow
        $prev.Accounts -= $FtcEscrow
        $openWc += $FtcEscrow
    }
    $openFixed = 330*(1-$Stub)+347*$Stub
    $opening = $OpeningIC
    $debt = $InitialDebt
    $bailIn = 0.0
    $defer = 650.0
    $table = [System.Collections.Generic.List[object]]::new()
    $present = 0.0
    $strength = @(0,.25,.60,1)
    $season = @($Q4Share,$Q4Share,$Q4Share,$Q4Share,$Q4Share,.28,.28,.28,.25,.25,.25,.25,.25)
    $zero = if($stage -ge 5){0.0}else{0}
    $accrualBuffer = if($stage -ge 1){.0075+$ConservationBuffer+$CountercyclicalBuffer}else{.0075}
    for($p=1;$p -le $c.Users.Count;$p++) {
        $cy = Market $id $p $stage $prev
        $f = for($k=0;$k -lt 13;$k++){
            $tail = if($p -eq 1){$prev.V[$k]*$Stub}else{$prev.V[$k]*$Stub*$season[$k]}
            $cy.V[$k]*(1-$Stub*$season[$k])+$tail
        }
        $gmv,$later,$full,$fair,$other,$processing,$credit,$assetCost,$overhead,$capex,$da,$sbc,$nci=$f
        $rev=$later+$full+$fair+$other
        $income=$rev-$processing-$credit-$assetCost-$overhead
        $cash=$cy.Cash*(1-$Stub)+$prev.Cash*$Stub
        $loans=$cy.Loans*(1-$Stub)+$prev.Loans*$Stub
        $otherFin=$cy.OtherFin*(1-$Stub)+$prev.OtherFin*$Stub
        $current=$cy.Current*(1-$Stub)+$prev.Current*$Stub
        $accounts=$cy.Accounts*(1-$Stub)+$prev.Accounts*$Stub
        $dep=$cy.Deposits*(1-$Stub)+$prev.Deposits*$Stub
        $tied=$cy.Tied*(1-$Stub)+$prev.Tied*$Stub
        $wc=$current-$accounts
        if($mode -eq 'peak' -and $p -ge $peak.Period){
            $income=$peak.Margin*$rev
            $overhead=$rev-$processing-$credit-$assetCost-$income
            $capex=$peak.CapRate*$rev
            $da=$peak.DaRate*$rev
            $wc=$peak.WcRate*$rev
            $accounts=$current-$wc
        }
        $fixed=$openFixed+$capex-$da
        $asset=$cash+$loans+$otherFin+$current+$fixed+684
        $operatingClaims=$accounts+$dep+$tied
        $capital=$asset-$operatingClaims
        $needed=$capital-$opening
        $interest=$debt*$c.BorrowRate+.075*$bailIn
        $borrow=0.0
        if($mode -ne 'unlevered'){
            $newDebt=$debt+[math]::Max(-$debt,$DebtShare*$needed)
            $targetRisk=($MrelRwa+$accrualBuffer-$BankOwnFundsRate)*$BankRwaPerLoan
            $targetLev=$MrelLeverage*$BankExposurePerLoan-$BankOwnFundsRate*$BankRwaPerLoan
            $newEligible=[math]::Max($zero,$strength[[math]::Min($p,3)]*$loans*[math]::Max($targetRisk,$targetLev)-.30*$newDebt)
            $borrow=$newDebt+$newEligible-$debt-$bailIn
            $debt=$newDebt
            $bailIn=$newEligible
        }
        $pretax=$income-$interest
        $floor=.006*$rev
        $grossTax=[math]::Max($floor,.24*$pretax)
        $use=[math]::Max($zero,[math]::Min($defer,[math]::Min(.35*$pretax,($grossTax-$floor)/.24)))
        $tax=$grossTax-.24*$use
        $defer-=$use
        $profit=$pretax-$tax-$nci
        $owner=$profit-$needed+$borrow
        $pv=$owner/[math]::Pow(1+$rate,$p)
        $present+=$pv
        $common=$asset-$operatingClaims-$debt-$bailIn-231
        $preDebt=$debt+$bailIn-$borrow
        $priorEquity=$opening-$preDebt-231
        if([math]::Abs($common-$priorEquity-$profit+$owner) -gt 1e-7){throw "Equity bridge $id P$p"}
        $table.Add([pscustomobject][ordered]@{ID=$id; Period=$p; GMV=$gmv; Later=$later; Full=$full; Fair=$fair; Other=$other; Rev=$rev; Processing=$processing; Credit=$credit; OpFunding=$assetCost; Overhead=$overhead; SBC=$sbc; EBIT=$income; Margin=($income/$rev); Interest=$interest; Tax=$tax; Minority=$nci; NI=$profit; Capex=$capex; DA=$da; WC=($wc-$openWc); OtherInvestment=($needed-($wc-$openWc)-($capex-$da)); Investment=$needed; Borrow=$borrow; Owner=$owner; PV=$pv; Asset=$asset; Cash=$cash; Loans=$loans; OtherFin=$otherFin; Current=$current; Fixed=$fixed; OtherAssets=($asset-$cash-$loans-$otherFin); OperatingClaims=$operatingClaims; Deposits=$dep; Tied=$tied; Accounts=$accounts; Debt=$debt; MREL=$bailIn; NCI=231; NOA=$capital; Common=$common; WcRate=($wc/$rev); DaRate=($da/$rev); CapRate=($capex/$rev); NOL=$defer})
        $prev=$cy
        $opening=$capital
        $openWc=$wc
        $openFixed=$fixed
    }
    $terminal=$table[-1]
    $marginal=if($stage -ge 2 -or $c.TerminalReturn -eq 0){$rate}else{$c.TerminalReturn}
    $normalized=$terminal.EBIT*(1+$G)
    $terminalInterest=$debt*$c.BorrowRate+$bailIn*.075
    $terminalTax=[math]::Max($terminal.Rev*(1+$G)*.006,.24*($normalized-$terminalInterest))
    $terminalNet=$normalized-$terminalInterest-$terminalTax-$terminal.Minority*(1+$G)
    $terminalI=$G/$marginal*($normalized*(1-.24))
    $terminalB=if($mode -eq 'unlevered'){0}else{$DebtShare*$terminalI}
    $termCF=$terminalNet-$terminalI+$terminalB
    $termValue=$termCF/($rate-$G)/[math]::Pow(1+$rate,$table.Count)
    $terminalTaxPV=0.0
    $cap=[math]::Max($zero,[math]::Min(.35*($normalized-$terminalInterest),($terminalTax-$terminal.Rev*(1+$G)*.006)/.24))
    if($cap -gt 0){
        for($y=0;$defer -gt 1e-6;$y++){
            $used=[math]::Min($defer,$cap*[math]::Pow(1+$G,$y))
            $defer-=$used
            $terminalTaxPV+=$used*.24/[math]::Pow(1+$rate,$table.Count+1+$y)
        }
    }
    $pvEquity=$present+$termValue+$terminalTaxPV
    $pvLegal=$LegalCash/[math]::Pow(1+$rate,4)
    $l0=OptionAllocation $pvEquity $stage
    $l1=OptionAllocation ($pvEquity+$pvLegal) $stage
    [pscustomobject]@{Rows=$table; Explicit=$present; TermPV=$termValue; TaxTail=$terminalTaxPV; R=$marginal; TerminalRevenue=$terminal.Rev*(1+$G); TerminalEBIT=$normalized; TerminalNOPAT=$normalized*.76; TerminalNI=$terminalNet; TerminalInvestment=$terminalI; TerminalBorrow=$terminalB; TerminalOwner=$termCF; L0=$l0; L1=$l1; Base=.35*$l0+.65*$l1}
}
function Resolve([double]$rate) {
    $a=6332*.97+10001*.77+518*.65+522*.75+535*.45+24*.40+350
    $b=12733+994+1826+792+231+320
    $n=($a-$b)/[math]::Pow(1+$rate,2)
    $l=$n+$LegalCash/[math]::Pow(1+$rate,4)
    return [pscustomobject]@{Receipts=$a; Claims=$b; L0Raw=$n/$Shares; L1Raw=$l/$Shares; L0=[math]::Max(0.0,$n)/$Shares; L1=[math]::Max(0.0,$l)/$Shares; Unfloored=(.35*$n+.65*$l)/$Shares; Base=(.35*[math]::Max(0.0,$n)+.65*[math]::Max(0.0,$l))/$Shares}
}
$stages=[System.Collections.Generic.List[object]]::new()
$annual=[System.Collections.Generic.List[object]]::new()
$summary=[System.Collections.Generic.List[object]]::new()
$existing=Import-Csv (Join-Path $PSScriptRoot '02-model-summary.csv')
$finalStage = 6
for($s=0;$s -le $finalStage;$s++){
    $weights=0.02d
    $weighted=0.0
    foreach($id in $Cases.Keys){
        if($id -eq 'G' -and $s -lt 4){continue}
        $w=if($s -ge 4 -and $id -eq 'A'){.35d}else{[decimal]$Cases[$id].P}
        $weights+=$w
        $v=Valuation $id $s .096 'base' $null
        if($s -eq 0){
            $orig=$existing|Where-Object ID -eq $id
            if([math]::Abs([double]$orig.Base-$v.Base) -gt .00001){
                $v.Rows | Select-Object Period,Rev,EBIT,NI,Interest,Owner,NOA,Debt,MREL | Format-Table -AutoSize | Out-Host
                throw "Input rebuild discrepancy for $id $($orig.Base) vs $($v.Base), explicit $($v.Explicit), terminal $($v.TermPV), debt share $DebtShare"
            }
        }
        $weighted+=[double]$w*$v.Base
        $stages.Add([pscustomobject]@{Stage=$s;ID=$id;P=$w;Value=$v.Base})
        if($s -ne $finalStage){continue}
        foreach($row in $v.Rows){$annual.Add($row)}
        $peak=$v.Rows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
        $lo=Valuation $id $s .086 'base' $null
        $hi=Valuation $id $s .106 'base' $null
        $unlev=Valuation $id $s .096 'unlevered' $null
        $held=Valuation $id $s .096 'peak' $peak
        $l=$v.Rows[-1]
        $summary.Add([pscustomobject][ordered]@{ID=$id;Name=$Cases[$id].Label;P=$w;Value=$v.Base;L0=$v.L0;L1=$v.L1;Down=$lo.Base;Up=$hi.Base;Unlevered=$unlev.Base;Peak=$held.Base;PeakP=$peak.Period;LastP=$l.Period;LastMargin=$l.Margin;R=$v.R;P1Rev=$v.Rows[0].Rev;P1NI=$v.Rows[0].NI;P2Rev=$v.Rows[1].Rev;P2NI=$v.Rows[1].NI;P5Rev=$v.Rows[4].Rev;P10Rev=$v.Rows[9].Rev;ExplicitPV=$v.Explicit;TerminalPV=$v.TermPV;TailPV=$v.TaxTail;TRev=$v.TerminalRevenue;TEBIT=$v.TerminalEBIT;TNOPAT=$v.TerminalNOPAT;TNI=$v.TerminalNI;TInvestment=$v.TerminalInvestment;TBorrow=$v.TerminalBorrow;TOwner=$v.TerminalOwner})
    }
    if($weights -ne 1d){throw "Weights $weights at stage $s"}
    $stages.Add([pscustomobject]@{Stage=$s;ID='Weighted';P=1d;Value=$weighted})
}
$f=Resolve .096
$summary.Add([pscustomobject][ordered]@{ID='F';Name='Funding Led Resolution';P=.02d;Value=$f.Base;L0=$f.L0;L1=$f.L1;Down=(Resolve .086).Base;Up=(Resolve .106).Base;Unlevered=$f.Base;Peak=$f.Base;PeakP=0;P1Rev=0;P1NI=0;P2Rev=0;P2NI=0})
$stages | Export-Csv (Join-Path $PSScriptRoot '03-refute-stages.csv') -NoTypeInformation
$annual | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
$summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-summary.csv') -NoTypeInformation
$display = @($summary | Sort-Object ID | ForEach-Object { [pscustomobject][ordered]@{name=$_.Name;probability=$_.P;fair_value=[math]::Round($_.Value,2)} })
$displayed = ($display | ForEach-Object {$_.probability*[decimal]$_.fair_value} | Measure-Object -Sum).Sum
$lastWeighted=($stages|Where-Object {$_.Stage -eq $finalStage -and $_.ID -eq 'Weighted'}).Value
if([math]::Abs($displayed-$lastWeighted) -gt .005){throw "Per-share rounding exceeds half a cent: $displayed vs $lastWeighted"}
$culture=[cultureinfo]::InvariantCulture
$j=for($i=0;$i -lt $display.Count;$i++){
    $last=if($i -eq $display.Count-1){''}else{','}
    '  {"name": "'+$display[$i].name+'", "probability": '+$display[$i].probability.ToString('0.00',$culture)+', "fair_value": '+([decimal]$display[$i].fair_value).ToString('0.00',$culture)+'}'+$last
}
@('[')+$j+@(']')|Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$loaded = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$jsonTotal=[decimal]0
$jsonValue=[decimal]0
foreach($item in $loaded){
    $jsonTotal += [decimal]$item.probability
    $jsonValue += [decimal]$item.probability * [decimal]$item.fair_value
}
if($jsonTotal -ne 1d -or [math]::Abs($jsonValue-$displayed) -gt 1e-7){throw 'JSON reconciliation failed'}
$stages | Format-Table -AutoSize | Out-Host
$summary | Select-Object ID,Value,Down,Up,Unlevered,Peak,P1Rev,P1NI,P5Rev,P10Rev | Format-Table -AutoSize | Out-Host
$f | Format-List | Out-Host
Write-Output ('Valuation from two-decimal table {0:N4}, internal value {1:N4}' -f $displayed,$lastWeighted)
