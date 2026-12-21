param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Only prior literal driver schedules are loaded. No prior forecasting functions,
# reported forecast numbers or prior DCF outputs feed this rebuild.
$driverNames = @('opening','q4','assumptions','hae','cm','pn','license','profiles','leases','windDown','probabilities','names')
$file = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null; $parseErrors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($file,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count -ne 0) { throw 'Unable to parse drivers.' }
$drivers = @{}
foreach ($statement in $tree.EndBlock.Statements) {
    if ($statement -isnot [System.Management.Automation.Language.AssignmentStatementAst]) { continue }
    $lhs = $statement.Left
    if ($lhs -isnot [System.Management.Automation.Language.VariableExpressionAst]) { continue }
    $name = $lhs.VariablePath.UserPath
    if ($name -notin $driverNames) { continue }
    $drivers[$name] = & ([scriptblock]::Create($statement.Right.Extent.Text))
}
if ($driverNames.Count -ne $drivers.Count) { throw 'Driver set incomplete.' }

$r = [decimal]'0.0498' + [decimal]'0.0462'
$shares = [decimal]'146.638568'
$fed = [decimal]'0.21'
$valuation = [datetime]'2026-12-19'
$maturity = [datetime]'2031-09-04'
$o = $drivers.opening
$q = $drivers.q4
$a = $drivers.assumptions
$l = $o.DebtBook / ($o.Equity + $o.DebtBook + $o.OperatingCash - $o.Stakes - $o.Liquid)
$elapsed = [decimal]80/92
$stub = [decimal]12/92
$fy27 = [decimal]353/365
$commercial27 = [decimal]263/275
$laterCommercial27 = [decimal]202/214
$bridge = $q.Collaboration + $q.InterestIncome + $q.Sbc + $q.Dna - ($q.Rd + $q.Ga + $q.InterestExpense + $q.Capex + $q.WorkingInvestment)
$cashAtValuation = $o.Liquid + $bridge*$elapsed
$excess = $cashAtValuation - $o.OperatingCash + $a.StakeValue
$lPrepaid = $o.Prepaids + $q.WorkingInvestment*$elapsed
$lPpe = $o.Ppe + ($q.Capex-$q.Dna)*$elapsed
$lNwc = $o.Ar+$lPrepaid-$o.Ap-$o.Accrued
$lLease = $o.Rou-$o.Lease
$equityStart = $o.OperatingCash+$lNwc+$lPpe+$lLease+$o.Other-$o.DebtFace
$exitFee = [decimal]'0.0475'
$facilityRate = [decimal]'0.1025'
$share = [decimal]'0.25'
$maturityYearFraction = [decimal]($maturity-$valuation.AddYears(4)).Days / ($valuation.AddYears(5)-$valuation.AddYears(4)).Days

function Tax([decimal]$profit,[int]$year,[hashtable]$pool,[decimal]$stateCap) {
    if ($year -ge 2035) { $pool.Old = [decimal]0 }
    if ($year -ge 2036) { $pool.FC = [decimal]0 }
    if ($year -ge 2033) { $pool.SC = [decimal]0 }
    if ($profit -le 0) {
        $pool.NOL -= $profit; $pool.State -= $profit
        return [decimal]0
    }
    $s = [math]::Min([decimal]$pool.State,$profit*$stateCap)
    $pool.State -= $s
    $stateCharge = ($profit-$s)*$a.StateTax
    $sc = [math]::Min([decimal]$pool.SC,$stateCharge-[decimal]'0.25'*[math]::Max([decimal]0,$stateCharge-[decimal]'0.025'))
    $pool.SC -= $sc
    $stateCharge -= $sc
    $preNol = $profit-$stateCharge
    $old = [math]::Min([decimal]$pool.Old,$preNol)
    $pool.Old -= $old
    $new = [math]::Min([decimal]$pool.NOL,($preNol-$old)*[decimal]'0.80')
    $pool.NOL -= $new
    $federalCharge=($preNol-$old-$new)*$fed
    $fc = [math]::Min([decimal]$pool.FC,$federalCharge-[decimal]'0.25'*[math]::Max([decimal]0,$federalCharge-[decimal]'0.025'))
    $pool.FC -= $fc
    return $stateCharge+$federalCharge-$fc
}

function Product([string]$code,[int]$i,[decimal]$w,[decimal]$paid,[bool]$on,[decimal]$failedRd) {
    if (-not $on) { return @{Sales=[decimal]0; Rd=$failedRd*$w; Field=[decimal]0; Cost=[decimal]0} }
    $src=$drivers[$code]
    $startFactor = $a.PnStarts5/600; $priceFactor=$a.PnNet5/[decimal]'0.55'
    $fieldVariable=[decimal]'0.044'; $fixedFactory=[decimal]7
    switch ($code) {
        hae {$startFactor=$a.HaeStarts5/900; $priceFactor=$a.HaeNet5/[decimal]'0.90'; $fieldVariable=[decimal]'0.045'; $fixedFactory=10*$w}
        cm {$startFactor=$a.CmStarts5/2500; $priceFactor=$a.CmNet5/[decimal]'0.30'; $fieldVariable=[decimal]'0.042'; $fixedFactory=[decimal]12}
    }
    $units=[decimal]$src.Units[$i]*$startFactor*$paid
    $sales=$units*[decimal]$src.Price[$i]*$priceFactor
    $fixedField=[decimal]$src.Field[$i]*$a.HaeField10/75*$w
    [decimal]$cost=0
    if ($units -gt 0) { $cost=$fixedFactory+$sales*[decimal]'0.025'+$units*[decimal]$src.Dose[$i]*$a.HaeDoseCost10/[decimal]'0.060' }
    $rd=[decimal]$src.Rd[$i]*$w
    if ($code -ne 'hae' -and $units -eq 0) {$rd*=$a.UnlaunchedAttrRd/100}
    return @{Sales=$sales;Rd=$rd;Field=$fixedField+$sales*$fieldVariable;Cost=$cost}
}

function Rebuild([string]$id,[decimal]$rate,[int]$stage,[bool]$noDebt,[bool]$freeze) {
    [decimal]$p0=$drivers.probabilities[$id]
    # Changes stage sequentially to attribute each weighted effect exactly.
    if ($stage -ge 5) {
        if ($id -eq 'A') { $p0 -= [decimal]'0.05' }
        if ($id -eq 'D') { $p0 += [decimal]'0.05' }
    }
    if ($id -eq 'G') {
        $w=$drivers.windDown
        $value=$cashAtValuation+$w.Recoveries-$w.Burn1-$w.Burn2-$w.TradeClaims-$w.LeaseClaims-$w.Closure-$o.DebtFace*(1+$exitFee)
        $unfloored=$value/((1+$rate)*(1+$rate))/$shares
        return [pscustomobject]@{ID=$id; P=$p0; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Rows=@()}
    }
    $rNew=$a.TerminalReturn
    if ($stage -ge 1) { $rNew=$rate }
    $g=$a.Growth
    $taxRate=$a.StateTax+(1-$a.StateTax)*$fed
    $af=1-$taxRate
    $p=$drivers.profiles[$id]
    $lease=$drivers.leases[$p.Lease]
    $pool=@{Old=[decimal]'36.9';NOL=[decimal]'1634.4'+$a.New2026Loss;State=[decimal]1678+$a.New2026Loss;FC=$a.FederalCredit;SC=$a.StateCredit}
    $stateCap=[decimal]'0.80'
    if ($stage -ge 4) { $stateCap=[decimal]1 }
    $cash=$o.OperatingCash; $ppe=$lPpe; $nowc=$lNwc; $netLease=$lLease; $other=$o.Other
    $debt=$o.DebtFace; $e=$equityStart
    [decimal]$accumulatedRights=0; [decimal]$factor=1; [decimal]$pv=0; [decimal]$cumCash=0; [decimal]$lowCash=0
    $slope=$null
    $rows=for($y=1;$y -le 10;$y++) {
        $i=$y-1
        $w=[decimal]1; $qwt=[decimal]0; $paid=[decimal]1
        if ($y -eq 1) {$w=$fy27; $qwt=$stub; $paid=$commercial27}
        if ($stage -ge 6 -and $y -eq 1) { $paid=$laterCommercial27 }
        if ($stage -ge 6 -and $y -eq 2 -and $p.H) {
            $paid+=($commercial27-$laterCommercial27)*[decimal]$drivers.hae.Units[0]/[decimal]$drivers.hae.Units[1]
        }
        $h=Product 'hae' $i $w $paid $p.H 0
        [decimal]$cmShutdown=0; [decimal]$pnShutdown=0
        if (!$p.C) {$cmShutdown=[decimal]$p.CmFail[$i]}
        if (!$p.P) {$pnShutdown=[decimal]$p.PnFail[$i]}
        $c=Product 'cm' $i $w $w $p.C $cmShutdown
        $n=Product 'pn' $i $w $w $p.P $pnShutdown
        [decimal]$royalty=0; [decimal]$upfront=0
        if ($id -eq 'D') {
            $lic=$drivers.license
            if ($stage -ge 6 -and $y -eq 2) {
                $paid=1+($commercial27-$laterCommercial27)*[decimal]$lic.OwnUnits[0]/[decimal]$lic.OwnUnits[1]
            }
            $units=[decimal]$lic.OwnUnits[$i]*$paid
            $h.Sales=$units*[decimal]$lic.OwnPrice[$i]
            $h.Rd=[decimal]$lic.Rd[$i]*$w
            $h.Field=[decimal]$lic.Field[$i]*$a.HaeField10/75*$w
            if ($y -le 2) {$h.Cost=$units*[decimal]'0.10'*$a.HaeDoseCost10/[decimal]'0.060'+8*$w}
            $royalty=[decimal]$lic.PartnerUnits[$i]*[decimal]$lic.PartnerPrice[$i]*$a.LicenseRoyalty
            if ($y -eq 2) {$upfront=$a.LicenseUpfront}
        } elseif (!$p.H -and $y -le 2) {
            if ($y -eq 1) {$h.Rd=28*$w; $h.Field=42*$w} else {$h.Rd=[decimal]5}
        }
        $productSales=$h.Sales+$c.Sales+$n.Sales
        $reimbursed=($c.Rd+$n.Rd)*$share+$q.Collaboration*$qwt
        $revenue=$productSales+$reimbursed+$royalty+$upfront
        $cogs=$h.Cost+$c.Cost+$n.Cost
        $shared=[decimal]$p.Shared[$i]*$w
        if ($y -ge 5) {$shared*=$a.DualSharedRd10/105}
        $rd=$h.Rd+$c.Rd+$n.Rd+$shared+$q.Rd*$qwt
        $sga=$h.Field+$c.Field+$n.Field+[decimal]$p.Corporate[$i]*$w+$q.Ga*$qwt
        [decimal]$partner=0
        foreach ($program in @($c,$n)) {
            if ($program.Sales -gt 0) {$partner+=($program.Sales-$program.Field-$program.Cost)*$share}
        }
        $ebit=$revenue-$cogs-$rd-$sga-$partner
        $sbc=($sga+$rd)*[decimal]'0.115'
        $capex=5*$w+$productSales*$a.CapexSalesRatio+$q.Capex*$qwt
        if ($id -eq 'D' -and $y -ge 3) {$capex=[decimal]'0.7'}
        $dnaRate=[decimal]'0.20'
        if ($y -le 2) {$dnaRate=[decimal]'0.40'}
        $dna=$dnaRate*($ppe+$capex/2)*$w+$q.Dna*$qwt
        $ar=$a.ProductArRatio*$productSales+$reimbursed*[decimal]'0.25'+$royalty*[decimal]'0.20'
        $inventory=$a.InventoryCogsRatio*$cogs
        $cashCost=$rd+$sga+$cogs-$sbc-$dna
        $pre=$cashCost*[decimal]'0.055'; $ap=$cashCost*[decimal]'0.035'; $accrued=$cashCost*[decimal]'0.085'
        $working=$ar+$inventory+$pre-$ap-$accrued
        if ($y -eq $p.Fade) {$slope=@{C=$capex/$revenue; D=$dna/$revenue; W=$working/$revenue; M=$ebit/$revenue}}
        if ($freeze -and $y -gt $p.Fade) {
            $capex=$slope.C*$revenue; $dna=$slope.D*$revenue
            $wcTarget=$slope.W*$revenue
            $pre += [math]::Max([decimal]0,$wcTarget-$working)
            $accrued += [math]::Max([decimal]0,$working-$wcTarget)
            $working=$wcTarget
            $sga+=$ebit-$slope.M*$revenue
            $ebit=$slope.M*$revenue
        }
        $cashEnd=[decimal]50
        if ($id -in @('E','F') -and $y -le 4) {$cashEnd=75}
        if (($id -eq 'D' -and $y -ge 3) -or ($id -eq 'F' -and $y -ge 5)) {$cashEnd=25}
        $rou=[decimal]$lease.Rou[$i]; $leaseDebt=[decimal]$lease.Lease[$i]; $otherAssets=[decimal]$lease.Other[$i]
        $dWorking=$working-$nowc
        $otherInvestment=($cashEnd-$cash)+($rou-$leaseDebt-$netLease)+($otherAssets-$other)
        $initialInvestment=$capex-$dna+$dWorking+$otherInvestment
        [decimal]$rights=0
        if ($y -ge 8) {
            $target=$g/$rNew*[math]::Max([decimal]0,$ebit)*$af
            $rights=[math]::Max([decimal]0,$target-$initialInvestment)*([decimal]($y-7)/3)
        }
        $otherInvestment+=$rights
        $netInv=$initialInvestment+$rights
        $accumulatedRights+=$rights

        [decimal]$debtChange=0; [decimal]$fees=0
        if ($y -eq 1 -and $p.H -and !$noDebt) {$debtChange=$a.ApprovalDraw}
        if ($y -le 3) {
            $fraction=[decimal]1; if ($y -eq 3) {$fraction=[decimal]'0.25'}
            $fees=[decimal]'0.005'*(225-[math]::Max([decimal]0,$debt-$o.DebtFace))*$fraction
        }
        if ($y -eq 5) {
            if ($id -eq 'D') {$debtChange=25-$debt}
            $fees=$debt*$exitFee+($debt+$debtChange)*[decimal]'0.01'
        }
        if ($y -gt 5 -and $id -ne 'D' -and !$noDebt) {$debtChange=[math]::Max(-$debt,$l*$netInv)}
        $interest=$debt*$facilityRate
        if ($y -gt 5) {$interest=$debt*[decimal]$p.RefiRate}
        if ($y -eq 5 -and $stage -ge 3) {
            $interest=$debt*$facilityRate*$maturityYearFraction+($debt+$debtChange)*[decimal]$p.RefiRate*(1-$maturityYearFraction)
        }
        $pretax=$ebit-$interest-$fees
        $tax=Tax $pretax (2026+$y) $pool $stateCap
        $net=$pretax-$tax
        $fc=$net+$dna-$capex-$dWorking-$otherInvestment+$debtChange
        $factor*=1+$rate
        $pv+=$fc/$factor
        $cumCash+=$fc; $lowCash=[math]::Min($lowCash,$cumCash)
        $e+=$net-$fc
        $debt+=$debtChange
        $ppe+=$capex-$dna
        $assets=$ar+$inventory+$pre+$cashEnd+$ppe+$rou+$otherAssets+$accumulatedRights
        $liabilities=$ap+$accrued+$leaseDebt
        $difference=$assets-$liabilities-$debt-$e
        if ([math]::Abs([decimal]$difference) -gt [decimal]'0.000000001') {throw "Unbalanced rebuild $id/$y"}
        [pscustomobject]@{ID=$id;P=$y;Revenue=$revenue;Hae=$h.Sales;Cm=$c.Sales;Pn=$n.Sales;OtherRevenue=$reimbursed+$royalty+$upfront
            Cogs=$cogs;Rd=$rd;Ga=$sga;Partner=$partner;Sbc=$sbc;Ebit=$ebit;Margin=$ebit/$revenue;Interest=$interest;Fees=$fees;Tax=$tax;Net=$net
            Dna=$dna;Capex=$capex;Working=$dWorking;Other=$otherInvestment;GrowthOutlay=$rights;Borrowing=$debtChange;OwnerCf=$fc;PV=$fc/$factor
            Cash=$cashEnd;Ar=$ar;Inventory=$inventory;Prepaid=$pre;Ppe=$ppe;Rou=$rou;OtherAsset=$otherAssets;GrowthRights=$accumulatedRights
            Payables=$ap;Accrued=$accrued;Lease=$leaseDebt;Assets=$assets;Liabilities=$liabilities;Debt=$debt;Equity=$e;Balance=$difference}
        $cash=$cashEnd; $nowc=$working; $netLease=$rou-$leaseDebt; $other=$otherAssets
    }
    $end=$rows[-1]
    $tOperating=$end.Ebit*(1+$g)
    $nopat=$tOperating*$af
    $newInv=$g/$rNew*$nopat
    [decimal]$newBorrow=0
    if (!$noDebt) {$newBorrow=$l*$newInv}
    $debtRate=[decimal]$p.RefiRate
    $tPretax=$tOperating-$debt*$debtRate
    $tNet=$tPretax*$af
    $tCash=$tNet-$newInv+$newBorrow
    $rawTerminal=$tCash/($rate-$g)
    [decimal]$financingAdjustment=0
    if ($stage -ge 2) {
        # Actual interest is on cumulative borrowings, with a fixed component
        # from the difference between closing debt and growth-consistent debt.
        $financingAdjustment=$af*$debtRate*($debt-$newBorrow/$g)*(1/($rate-$g)-1/$rate)
    }
    $impDebt=$debt; $impBorrow=$newBorrow; $curEbit=$tOperating
    $taxFactor=$factor
    [decimal]$taxPv=0
    for($future=1;$future -le 100;$future++) {
        if ($pool.NOL+$pool.State+$pool.Old+$pool.FC+$pool.SC -le 0) {break}
        if ($stage -ge 2) {$tTaxIncome=$curEbit-$impDebt*$debtRate} else {$tTaxIncome=$tPretax}
        if ($tTaxIncome -le 0) {break}
        $taxFactor*=1+$rate
        $taxPv+=($tTaxIncome*$taxRate-(Tax $tTaxIncome (2036+$future) $pool $stateCap))/$taxFactor
        $curEbit*=1+$g; $impDebt+=$impBorrow; $impBorrow*=1+$g; $tPretax*=1+$g
    }
    $pvTerminal=($rawTerminal+$financingAdjustment)/$factor
    $unfloored=($pv+$pvTerminal+$taxPv+$excess)/$shares
    return [pscustomobject]@{ID=$id;P=$p0;Value=[math]::Max([decimal]0,$unfloored);Unfloored=$unfloored;PV=$pv;PVTerminal=$pvTerminal;PVShield=$taxPv
        FinancingPV=$financingAdjustment/$factor; Nopat=$nopat; TerminalInvestment=$newInv; TerminalBorrowing=$newBorrow; TerminalOwnerCf=$tCash
        PeakFunding=-$lowCash;ExtraFunding=[math]::Max([decimal]0,-$lowCash-$excess);Rows=$rows}
}

function Get-Stage([int]$stage) {
    foreach ($id in 'A','B','C','D','E','F','G') {Rebuild $id $r $stage $false $false}
}
function Weighted($set) {
    [decimal]$sum=0
    foreach ($x in $set) {$sum+=$x.P*$x.Value}
    return $sum
}

if (([decimal]121 / ([decimal]'1.10' * [decimal]'1.10')) -ne 100) {throw 'Discount control failed.'}
$all=@{}; $changes=@()
for ($stage=0;$stage -le 6;$stage++) {
    $all[$stage]=@(Get-Stage $stage)
    "Stage $stage weighted: $(Weighted $all[$stage])"
    if ($stage -eq 0) {continue}
    for ($i=0;$i -lt 7;$i++) {
        $before=$all[$stage-1][$i]; $after=$all[$stage][$i]
        if ($before.Value -eq $after.Value -and $before.P -eq $after.P) {continue}
        $changes += [pscustomobject]@{Stage=$stage;ID=$after.ID;BeforeP=$before.P;AfterP=$after.P;Before=$before.Value;After=$after.Value;WeightedChange=$after.P*$after.Value-$before.P*$before.Value}
    }
}
# Prior filed schedules and valuation are used only after all independent calculations complete.
$prior=Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$priorRows=Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
foreach ($oldRow in $priorRows) {
    $case=$all[0] | Where-Object ID -eq $oldRow.ID
    $newRow=$case.Rows[([int]$oldRow.P)-1]
    foreach ($field in @{ Revenue='Revenue'; Ebit='Ebit'; Net='Net'; OwnerCf='OwnerCf'; OpAssets='Assets'; OpLiabilities='Liabilities'; Debt='Debt'; Equity='Equity' }.GetEnumerator()) {
        $delta=[math]::Abs([decimal]$oldRow.($field.Key)-[decimal]$newRow.($field.Value))
        if ($delta -gt [decimal]'0.00000001') {throw "Source-model difference $($oldRow.ID)/$($oldRow.P)/$($field.Key), $delta"}
    }
}
foreach ($row in $all[0]) {
    $old=($prior|Where-Object ID -eq $row.ID)
    if ([math]::Abs([decimal]$old.Unfloored-$row.Unfloored) -gt [decimal]'0.00000001') {throw "Prior value did not replicate: $($row.ID)"}
}
'All 60 prior period balances and prior per-share values reproduced within USD 0.00000001.'
"Opening cash $cashAtValuation; excess $excess; L $l; P5 term loan time fraction $maturityYearFraction."
$final=$all[6]
$main=foreach ($x in $final) {
    $original=$all[0]|Where-Object ID -eq $x.ID
    [pscustomobject]@{ID=$x.ID;Name=$drivers.names[$x.ID];Probability=$x.P;Original=$original.Value;Value=$x.Value;Unfloored=$x.Unfloored
        PV=$x.PV;PVTerminal=$x.PVTerminal;PVShield=$x.PVShield;FinancingPV=$x.FinancingPV;Nopat=$x.Nopat;TerminalInvestment=$x.TerminalInvestment
        TerminalBorrowing=$x.TerminalBorrowing;TerminalOwnerCf=$x.TerminalOwnerCf;ExtraFunding=$x.ExtraFunding}
}
$sens=foreach ($x in $final) {
    $i=$x.ID
    [pscustomobject]@{ID=$i;LowerR=(Rebuild $i ($r-[decimal]'0.01') 6 $false $false).Value
        HigherR=(Rebuild $i ($r+[decimal]'0.01') 6 $false $false).Value;WithoutNewDebt=(Rebuild $i $r 6 $true $false).Value
        Freeze=(Rebuild $i $r 6 $false $true).Value}
}
$main | ConvertTo-Csv -NoTypeInformation
$sens | ConvertTo-Csv -NoTypeInformation
$changes | ConvertTo-Csv -NoTypeInformation
$outcomes=foreach ($line in $main) {[ordered]@{name=$line.Name;probability=$line.Probability;fair_value=[math]::Round([decimal]$line.Value,2)}}
[decimal]$printed=0; [decimal]$sumP=0
foreach ($x in $outcomes) {
    $sumP+=$x.probability; $printed+=$x.probability*$x.fair_value
    if (($x.probability -ge [decimal]'0.10' -and $x.probability%[decimal]'0.05' -ne 0) -or $x.probability%[decimal]'0.01' -ne 0) {throw 'Invalid probability step.'}
}
if ([math]::Abs($sumP-1) -gt [decimal]'0.000000001') {throw 'Probability sum failed.'}
"Printed weighted: $printed; weighted to cents: $([math]::Round($printed,2)); unrounded weighted: $(Weighted $final)."
if ($Export) {
    $main|Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $sens|Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $changes|Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
    $final|ForEach-Object {$_.Rows}|Where-Object {$_}|Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $json=ConvertTo-Json -InputObject @($outcomes) -Depth 3
    $parsed=ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne 7 -or ($parsed|Where-Object {@($_.PSObject.Properties).Count -ne 3})) {throw 'JSON shape failed.'}
    $json|Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
}
