[CmdletBinding()]
param([switch]$Export)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
# The existing input file supplies driver anchors only. The audit builds its own
# opening balance, income, asset funding, cash flows and terminal estimates.
function DMean([decimal]$a,[decimal]$b) { ($a + $b) / 2d }
function DPower([decimal]$a,[int]$years) {
    $product=1d
    for($j=1;$j -le $years;$j++){ $product *= $a }
    $product
}
function ProjectionAnchor($Values,[int]$p) {
    if ($p -le 5) { $left=0; $w=([decimal]$p-1d)/4d }
    elseif ($p -le 8) { $left=1; $w=([decimal]$p-5d)/3d }
    else { $left=2; $w=@{9=.62d;10=1d}[$p] }
    (1d-$w)*[decimal]$Values[$left]+$w*[decimal]$Values[$left+1]
}
function Assert-Near([decimal]$X,[decimal]$Y,[string]$Label,[decimal]$Tolerance=.000001d) {
    if ([math]::Abs($X-$Y) -gt $Tolerance) { throw "$Label expected $Y, computed $X" }
}
function RoundedValue([decimal]$value) { [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero) }

# Source cross-check from the cover and EPS table rather than the diluted input.
$basicPublished=23921510d
$quarterWeightedBasic=23911970d
$quarterWeightedDiluted=24145411d
$valuationShares=($basicPublished+$quarterWeightedDiluted-$quarterWeightedBasic)/1000000d
Assert-Near $valuationShares $shares 'Diluted share proxy'
Assert-Near ($sep.Assets-$sep.Deposits-$sep.OtherLiab-$openingDebt-$preferred) $openingCommon 'September common'
Assert-Near ($sep.Core+$sep.Warehouse+$sep.Factor+$sep.Quick) 5684.505d 'September gross loans'
Assert-Near (1032.524d+201.676d+4.369d) $sep.Liquidity 'Selected September liquidity'
Assert-Near (121d/(DPower 1.1d 2)) 100d 'Known two-period PV'

$firstDate=[datetime]'2026-12-16'
$yearEnd=[datetime]'2026-12-31'
$priorEnd=[datetime]'2026-09-30'
$laterDays=($yearEnd-$firstDate).Days
$quarterDays=($yearEnd-$priorEnd).Days
$elapsedDays=($firstDate-$priorEnd).Days
$oneYear=($firstDate.AddYears(1)-$firstDate).Days
$firstYearFraction=([decimal]$oneYear-$laterDays)/[decimal]365
$quarterStub=[decimal]$laterDays/$quarterDays
$historicalFraction=[decimal]$elapsedDays/$quarterDays
$depositDebt=$openingDebt/($sep.Assets-$sep.Deposits-$sep.OtherLiab-$excessAssets)
# FY2025 10-K Note 7 finite schedule. Note 2 gives May 2025 Greenscreens relationships a 12-year life.
$filedYearAmort=@{2027=8.487d;2028=7.328d;2029=6.064d;2030=4.329d;2031=3.10d;2032=2.45d;2033=2.15d;2034=1.45d;2035=1.05d;2036=.502d;2037=.300d}
$quarterActualAmort=9.828d-7.438d
$indefiniteIntangibles=.850d
Assert-Near ($filedYearAmort[2031]+$filedYearAmort[2032]+$filedYearAmort[2033]+$filedYearAmort[2034]+$filedYearAmort[2035]+$filedYearAmort[2036]+$filedYearAmort[2037]) 11.002d 'Post-2030 acquired amortization'

function AuditOpening([decimal]$AmortQ4) {
    $o=@{}
    foreach($asset in @('Core','Warehouse','Factor','Quick','ACL','Liquidity','WarehouseD','Float','NonintCore')) {
        $o[$asset]=(1d-$historicalFraction)*$sep[$asset]+$historicalFraction*$q4[$asset]
    }
    $bookRiskIncrease=($o.Core-$sep.Core)+.75d*($o.Warehouse-$sep.Warehouse)+($o.Factor-$sep.Factor)+($o.Quick-$sep.Quick)
    $bankCapitalIncrease=$bookRiskIncrease*$base.RiskCapital/(1d-$depositDebt)
    $o.NetFin=$sep.NetFinancial+$bankCapitalIncrease
    $o.PPE=$sep.PPE+$historicalFraction*($q4.PPECapex-$q4.PPEDA)
    $o.Software=$sep.Software+$historicalFraction*($q4.SWCapex-$q4.SWDA)
    $o.Intang=$sep.Intangibles-$historicalFraction*$AmortQ4
    $o.WC=$sep.WC
    $netSpend=$bankCapitalIncrease+($o.PPE-$sep.PPE)+($o.Software-$sep.Software)+($o.Intang-$sep.Intangibles)
    $pretax=($q4.Bank+$q4.Factoring+$q4.Payments+$q4.Intelligence-$q4.Expense-$q4.Provision)*$historicalFraction-
        $openingDebt*$q4.ParentRate*$elapsedDays/365d
    $net=$pretax*(1d-$base.Tax)-$preferredAnnual*$elapsedDays/365d
    $o.Debt=$openingDebt+$netSpend*$depositDebt
    $o.Common=$openingCommon+$net
    $o.RetainedCash=$net-$netSpend*(1d-$depositDebt)
    $o.Liquidity+=$o.RetainedCash
    $o.NetFin+=$o.RetainedCash
    $loans=$o.Core+$o.Warehouse+$o.Factor+$o.Quick
    $o.Deposits=$loans+$o.Liquidity-$o.ACL-$o.NetFin
    $o.IB=$o.Deposits-$o.WarehouseD-$o.Float-$o.NonintCore
    $o.Invested=$o.Debt+$preferred+$o.Common
    Assert-Near $o.Invested ($o.NetFin+$o.PPE+$o.Software+$sep.Goodwill+$o.Intang+$o.WC) 'Opening capital'
    $o
}

# Timings and the original treatment are explicit so the audit can isolate changes.
function Build-AuditCase([string]$Id,[decimal]$Discount,[decimal]$PartnerReturn,
    [bool]$CapNOLStub,[bool]$NoAdditionalDebt,[bool]$FreezeMargins,[bool]$FiledAmortization=$false) {
    if ($Id -eq 'D') {
        $sold=$sep.Core*$distress.CoreRecovery+$sep.Warehouse*$distress.WarehouseRecovery+
              $sep.Factor*$distress.FactorRecovery+$sep.Quick*$distress.QuickRecovery+
              $sep.Liquidity*$distress.LiquidityRecovery+$sep.PPE*$distress.PPERecovery+
              $sep.Software*$distress.SoftwareRecovery+$sep.OtherAssets*$distress.OtherRecovery+$distress.FranchiseBid
        $claims=$sep.Deposits+$sep.OtherLiab+70d+51.031d+$preferred+$distress.RunoffCost
        $residual=$sold-$claims
        $unfloored=$residual/(DPower (1d+$Discount) $distress.Year)/$valuationShares
        return [pscustomobject]@{ID='D';Name=$distress.Name;Probability=$distress.Probability;Recovery=$residual;Unfloored=$unfloored;Value=[math]::Max($unfloored,0d)}
    }
    $spec=$case[$Id]
    $amortQ4=$q4.Amort
    if($FiledAmortization){$amortQ4=$quarterActualAmort}
    $initial=AuditOpening $amortQ4
    $prev=$initial
    $schedules=[System.Collections.Generic.List[object]]::new()
    $lossPools=[decimal[]]$startNOL.Clone()
    $present=0d
    $freeze=$null
    for($p=1;$p -le 10;$p++){
        $y=$p-1
        $t=[decimal]$y/9d
        $a=@{}
        foreach($key in $spec.Keys){if($spec[$key] -is [array]){$a[$key]=ProjectionAnchor $spec[$key] $p}}
        $fiscal=1d
        $fromQ4=0d
        if($p -eq 1){$fiscal=$firstYearFraction;$fromQ4=$quarterStub}
        $factorInvoices=$a.FactorCount*$cycleVolume[$y]*(1d+($base.FactorVolumes-1d)*$t)
        $factoredDollars=$factorInvoices*$a.FactorFace*$cyclePrice[$y]
        $payUnits=$a.Paid*$cycleVolume[$y]*(1d+($base.PaymentVolumes-1d)*$t)
        $auditUnits=$a.Audit*$cycleVolume[$y]*(1d+($base.PaymentVolumes-1d)*$t)
        $n=@{
            Core=$a.Core; Warehouse=$a.Warehouse; Factor=$factoredDollars*36d/365d
            Quick=$a.Quick*$cycleVolume[$y]; Float=$a.Float*$cycleVolume[$y]; WarehouseD=$a.WarehouseD
        }
        if($p -eq 1){foreach($tag in @($n.Keys)){$n[$tag]=$fiscal*$n[$tag]+(1d-$fiscal)*$q4[$tag]}}
        $n.Gross=$n.Core+$n.Warehouse+$n.Factor+$n.Quick
        $n.ACL=$n.Gross*$aclPct[$y]
        $n.Liquidity=35d+.072d*$n.Gross+.19d*$n.Float+.47d*[math]::Max($n.WarehouseD-$n.Warehouse,0d)
        $exposure=($n.Core+$n.Factor+$n.Quick+.75d*$n.Warehouse)-($sep.Core+$sep.Factor+$sep.Quick+.75d*$sep.Warehouse)
        $cycleCapital=0d
        if($p -in 3,4){$cycleCapital=30d}
        elseif($p -eq 5){$cycleCapital=15d}
        $n.NetFin=$sep.NetFinancial+$exposure*$base.RiskCapital/(1d-$depositDebt)+$cycleCapital
        $n.Deposits=$n.Gross+$n.Liquidity-$n.ACL-$n.NetFin
        $n.NonintCore=$sep.NonintCore*$n.Core/$sep.Core
        $n.IB=$n.Deposits-$n.NonintCore-$n.WarehouseD-$n.Float
        $ma=@{}
        foreach($i in @('Core','Warehouse','Factor','Quick','Float','WarehouseD','Liquidity','IB')){$ma[$i]=DMean $prev[$i] $n[$i]}
        $cashYield=$shortYield[$y]
        $internalFunding=.029d+.20d*($cashYield-.040d)+$base.FundingShift*$t
        $termIB=.15d*$ma.IB+.30d*[math]::Max($ma.IB-2300d-.25d*($ma.Core-$sep.Core),0d)
        $depositorInterest=$ma.IB*($depositRate[$y]+$base.FundingShift*$t)+.0125d*$termIB
        $rebate=[math]::Max($ma.WarehouseD-$ma.Warehouse,0d)*[math]::Max($cashYield-.003d,0d)
        $factFunding=$ma.Factor*$internalFunding
        $quickFunding=$ma.Quick*$internalFunding
        $floatRent=$ma.Float*$cashYield
        $loanBankRevenue=$ma.Core*($bookCoreYield[$y]+$base.CoreYieldShift*$t)+$ma.Warehouse*.0512d
        $extraBankRevenue=($ma.Liquidity-65d)*$cashYield+26d*$ma.Core/$sep.Core
        $rawBank=$loanBankRevenue+$extraBankRevenue-$depositorInterest-$rebate+$factFunding+$quickFunding-$floatRent
        $rawFactor=$factoredDollars*($a.FactorFee+$base.FactorFeeShift*$t)+.83d*$factorInvoices-$factFunding
        $feeAdjust=1d+($base.PaymentPrice-1d)*$t
        $rawPayFees=($payUnits*$a.PaidFee+$auditUnits*$a.AuditFee)*$feeAdjust+$a.Wallet*(665d+140d*$t)/1000000d
        $rawPay=$rawPayFees+$ma.Quick*.078d-$quickFunding+$floatRent
        $api=$a.API
        if($Id -eq 'A'){$api*=1d+($base.PartnerRevenue-1d)*$t}
        $rawData=$a.Subs*$a.SubPrice/1000000d+$api
        $b=$fiscal*$rawBank+$fromQ4*$q4.Bank
        $f=$fiscal*$rawFactor+$fromQ4*$q4.Factoring
        $pay=$fiscal*$rawPay+$fromQ4*$q4.Payments
        $data=$fiscal*$rawData+$fromQ4*$q4.Intelligence
        $revenue=$b+$f+$pay+$data
        $ppCap=$fiscal*$a.CapPPE+$fromQ4*$q4.PPECapex
        $swCap=$fiscal*$a.CapSW*(1d+($base.SoftwareCapex-1d)*$t)+$fromQ4*$q4.SWCapex
        $ppD=$fiscal*(.100d*$prev.PPE+.24d*$a.CapPPE)+$fromQ4*$q4.PPEDA
        $swD=$fiscal*(.207d*$prev.Software+.176d*$a.CapSW)+$fromQ4*$q4.SWDA
        $am=[math]::Min($prev.Intang,$fiscal*$amortSchedule[$y]+$fromQ4*$q4.Amort)
        if($FiledAmortization){
            $endingYear=2026+$p
            $newFYDays=365d
            if([datetime]::IsLeapYear($endingYear)){$newFYDays=366d}
            $currentAmort=$filedYearAmort[$endingYear]*($newFYDays-$laterDays)/$newFYDays
            if($p -eq 1){$priorAmort=$amortQ4*$quarterStub}
            else {
                $oldFYDays=365d
                if([datetime]::IsLeapYear($endingYear-1)){$oldFYDays=366d}
                $priorAmort=$filedYearAmort[$endingYear-1]*$laterDays/$oldFYDays
            }
            $am=[math]::Min([math]::Max($prev.Intang-$indefiniteIntangibles,0d),$currentAmort+$priorAmort)
        }
        $n.WC=$structuralOtherNet+$revenue*$a.WCRatio*(1d+($base.WC-1d)*$t)
        if($FreezeMargins -and $p -gt $preFadeYear){
            $ppCap=$revenue*$freeze.PPECap
            $swCap=$revenue*$freeze.SWCap
            $ppD=$revenue*$freeze.PPED
            $swD=[math]::Max($revenue*$freeze.TotalD-$ppD-$am,0d)
            $n.WC=$structuralOtherNet+$revenue*$freeze.WC
        }
        $da=$ppD+$swD+$am
        $capex=$ppCap+$swCap
        $n.PPE=$prev.PPE+$ppCap-$ppD
        $n.Software=$prev.Software+$swCap-$swD
        $n.Intang=$prev.Intang-$am
        $cov=$n.ACL-$prev.ACL
        $bankLoss=$fiscal*($ma.Core+$ma.Warehouse)*$lossBank[$y]*$base.CreditLoss+3.1d*$fromQ4+$cov*($n.Core+$n.Warehouse)/$n.Gross
        $factorLoss=$fiscal*$ma.Factor*$lossFactor[$y]*$base.CreditLoss+2.2d*$fromQ4+$cov*$n.Factor/$n.Gross
        $payLoss=$fiscal*$ma.Quick*$lossQuick[$y]*$base.CreditLoss+.3d*$fromQ4+$cov*$n.Quick/$n.Gross
        $provision=$bankLoss+$factorLoss+$payLoss
        $bankCost=$fiscal*($a.BankFixed+.0055d*($ma.Core+$ma.Warehouse))+.26d*($ppD+$swD)+.10d*$am+.295d*$q4.Expense*$fromQ4
        $factorCost=$fiscal*($a.FactorFixed+$factorInvoices*$a.FactorUnit)+.14d*($ppD+$swD)+.04d*$am+.185d*$q4.Expense*$fromQ4
        $payCost=$fiscal*($a.PayFixed+.44d*($payUnits+.60d*$auditUnits)+$a.PayCostShare*$rawPay+3.5d+.00020d*$a.Wallet)+.29d*($ppD+$swD)+.32d*$am+.17d*$q4.Expense*$fromQ4
        $dataCost=$fiscal*($a.IntelFixed+.32d*$rawData)+.07d*($ppD+$swD)+.49d*$am+.065d*$q4.Expense*$fromQ4
        $centralCost=$fiscal*($a.CorpFixed+$base.CorporateCostShift*$t)+.24d*($ppD+$swD)+.05d*$am+
            (.285d*$q4.Expense-$q4.PPEDA-$q4.SWDA-$amortQ4)*$fromQ4
        $opex=$bankCost+$factorCost+$payCost+$dataCost+$centralCost
        $op=$revenue-$provision-$opex
        if($FreezeMargins -and $p -gt $preFadeYear){
            $op=$revenue*$freeze.Margin
            $opex=$revenue-$provision-$op
        }
        $parentInterest=$prev.Debt*(($parentRate[$y]+$base.DebtRateShift)*$fiscal+$q4.ParentRate*$fromQ4*$quarterDays/365d)
        $pretax=$op-$parentInterest
        $nolClock=$fiscal+$fromQ4*$quarterDays/365d
        if($CapNOLStub -and $p -eq 1){$nolClock=$fiscal}
        $nolApplied=0d
        for($k=0;$k -lt $lossPools.Count;$k++){
            $use=[math]::Min([math]::Max($pretax-$nolApplied,0d),[math]::Min($lossPools[$k],$annualNOLCaps[$k]*$nolClock))
            $lossPools[$k]-=$use
            $nolApplied+=$use
        }
        $tax=[math]::Max($pretax,0d)*$base.Tax-.21d*$nolApplied
        $profit=$pretax-$tax-$preferredAnnual
        $opLiability=$sep.OtherLiab*$n.Deposits/$sep.Deposits
        $otherAsset=$opLiability+$n.WC
        $assetTotal=$n.Gross+$n.Liquidity+$n.PPE+$n.Software+$sep.Goodwill+$n.Intang+$otherAsset-$n.ACL
        $n.Invested=$assetTotal-$n.Deposits-$opLiability
        $spend=$n.Invested-$prev.Invested
        $newDebt=$spend*$depositDebt
        if($NoAdditionalDebt){$newDebt=0d}
        $n.Debt=$prev.Debt+$newDebt
        $n.Common=$n.Invested-$n.Debt-$preferred
        $owner=$profit+$da-$capex-($n.WC-$prev.WC)-($n.NetFin-$prev.NetFin)+$newDebt
        Assert-Near $assetTotal ($n.Deposits+$opLiability+$n.Debt+$preferred+$n.Common) "$Id P$p asset balance"
        Assert-Near ($n.Common-$prev.Common) ($profit-$owner) "$Id P$p retained income"
        Assert-Near $revenue ($op+$opex+$provision) "$Id P$p income additions"
        $present+=$owner/(DPower (1d+$Discount) $p)
        $schedules.Add([pscustomobject]@{
            ID=$Id;P=$p;Revenue=$revenue;Bank=$b;Factor=$f;Payments=$pay;Intelligence=$data;Op=$op;Opex=$opex
            Provision=$provision;Net=$profit;Owner=$owner;Shares=$valuationShares;Tax=$tax;NOL=$nolApplied
            ParentInterest=$parentInterest;Capex=$capex;DA=$da;WC=($n.WC-$prev.WC);BankReinvestment=($n.NetFin-$prev.NetFin);Borrow=$newDebt
            Assets=$assetTotal;OtherOpLiab=$opLiability;Deposits=$n.Deposits;Debt=$n.Debt;Common=$n.Common
            Intang=$n.Intang;AcquiredAmort=$am
            CashPV=$owner/(DPower (1d+$Discount) $p)
        })
        if($p -eq $preFadeYear){$freeze=@{Margin=$op/$revenue;PPECap=$ppCap/$revenue;SWCap=$swCap/$revenue;PPED=$ppD/$revenue;TotalD=$da/$revenue;WC=($n.WC-$structuralOtherNet)/$revenue}}
        $prev=$n
    }
    $rNew=$Discount
    if($Id -eq 'A'){$rNew=[math]::Max($PartnerReturn,$Discount)}
    $last=$schedules[9]
    $termOp=$last.Op*(1d+$base.Growth)
    $termNOPAT=$termOp*(1d-$base.Tax)
    $termNI=$termNOPAT-$prev.Debt*($parentRate[9]+$base.DebtRateShift)*(1d-$base.Tax)-$preferredAnnual
    $required=$base.Growth/$rNew*$termNOPAT
    $termDraw=$required*$depositDebt
    if($NoAdditionalDebt){$termDraw=0d}
    $termCF=$termNI-$required+$termDraw
    $termPV=$termCF/($Discount-$base.Growth)/(DPower (1d+$Discount) 10)
    $unfloored=($present+$termPV+$excessAssets)/$valuationShares
    [pscustomobject]@{
        ID=$Id;Name=$spec.Name;Probability=$spec.Probability;Rows=$schedules;Opening=$initial
        R=$rNew;PVExplicit=$present;PVTerminal=$termPV;TNOPAT=$termNOPAT;TNet=$termNI
        TReinvestment=$required;TBorrow=$termDraw;TCash=$termCF;TerminalValue=$termCF/($Discount-$base.Growth)
        Unfloored=$unfloored;Value=[math]::Max($unfloored,0d)
    }
}

$rate=$treasury+$erp
$oldResult=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json') -Raw | ConvertFrom-Json
$oldSens=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$ids=@('A','B','C','D')
$reproduced=@()
$terminalGate=@()
$taxClock=@()
$corrected=@()
$sens=@()
for($i=0;$i -lt $ids.Count;$i++){
    $id=$ids[$i]
    $old=$oldResult.Outcomes[$i]
    $copy=Build-AuditCase $id $rate $base.AReturn $false $false $false
    Assert-Near $copy.Unfloored ([decimal]$old.Unfloored) "$id starting value"
    if($copy.Rows){
        Assert-Near $copy.Opening.Invested ([decimal]$old.Opening.IC) "$id opening"
        for($p=0;$p -lt 10;$p++){
            $row=$copy.Rows[$p]
            $prior=$old.Rows[$p]
            Assert-Near $row.Assets ([decimal]$prior.Assets) "$id yearly assets"
            Assert-Near $row.Owner ([decimal]$prior.OwnerCF) "$id year cash"
            Assert-Near $row.Revenue ([decimal]$prior.Revenue) "$id revenue"
            Assert-Near $row.Net ([decimal]$prior.Net) "$id earnings"
        }
        Assert-Near $copy.TReinvestment ([decimal]$old.TerminalInvestment) "$id terminal net investment"
    }
    Assert-Near (Build-AuditCase $id ($rate-.01d) $base.AReturn $false $false $false).Value ([decimal]$oldSens[$i].Minus100) "$id minus 100bp"
    Assert-Near (Build-AuditCase $id ($rate+.01d) $base.AReturn $false $false $false).Value ([decimal]$oldSens[$i].Plus100) "$id plus 100bp"
    Assert-Near (Build-AuditCase $id $rate $base.AReturn $false $true $false).Value ([decimal]$oldSens[$i].NoBorrow) "$id block debt"
    Assert-Near (Build-AuditCase $id $rate $base.AReturn $false $false $true).Value ([decimal]$oldSens[$i].PreFade) "$id freeze"
    $reproduced+=$copy
    $terminalGate+=Build-AuditCase $id $rate $rate $false $false $false
    $taxClock+=Build-AuditCase $id $rate $rate $true $false $false
    $corrected+=Build-AuditCase $id $rate $rate $true $false $false $true
    $sens += [pscustomobject]@{
        ID=$id
        Minus100=(Build-AuditCase $id ($rate-.01d) ($rate-.01d) $true $false $false $true).Value
        Plus100=(Build-AuditCase $id ($rate+.01d) ($rate+.01d) $true $false $false $true).Value
        BlockDebt=(Build-AuditCase $id $rate $rate $true $true $false $true).Value
        Freeze=(Build-AuditCase $id $rate $rate $true $false $true $true).Value
    }
}
function Get-Weighted($Outcomes,[switch]$Printed) {
    $sum=0d
    $prob=0d
    foreach($outcome in $Outcomes){
        $amount=$outcome.Value
        if($Printed){$amount=RoundedValue $amount}
        $sum+=$outcome.Probability*$amount
        $prob+=$outcome.Probability
    }
    Assert-Near $prob 1d 'Probability total' .000000001d
    $sum
}
function Report($o) {
    $o | Select-Object ID,Name,Probability,@{n='Value';e={RoundedValue $_.Value}},
        @{n='Unfloored';e={RoundedValue $_.Unfloored}},@{n='PVInterim';e={RoundedValue $_.PVExplicit}},
        @{n='PVTerminal';e={RoundedValue $_.PVTerminal}},@{n='TerminalReinvestment';e={RoundedValue $_.TReinvestment}} | Format-Table -AutoSize
}
'Original reproduced'
Report $reproduced
'After R gate'
Report $terminalGate
'After tax-stub repair'
Report $taxClock
'After acquired-amortization update'
Report $corrected
'Exact weighted'
(Get-Weighted $reproduced)
(Get-Weighted $terminalGate)
(Get-Weighted $taxClock)
(Get-Weighted $corrected)
'Printed weighted'
(Get-Weighted $corrected -Printed)
$sens | Format-Table -AutoSize
if($Export){
    $result=[pscustomobject]@{
        Rate=$rate;Shares=$valuationShares;L=$depositDebt;Reproduced=$reproduced;AfterGate=$terminalGate
        AfterTax=$taxClock;Corrected=$corrected;Sensitivities=$sens;Weighted=(Get-Weighted $corrected -Printed)
    }
    $result | ConvertTo-Json -Depth 7 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checks.json') -Encoding utf8
}

