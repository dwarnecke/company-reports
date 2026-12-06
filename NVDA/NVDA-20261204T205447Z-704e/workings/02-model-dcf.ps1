param(
    [ValidateSet('Report','Screen','All')][string]$Mode='All',
    [hashtable]$Override=@{},
    [switch]$Markdown,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Known calculation: discount 121 cash in two years at 10% to 100.
[decimal]$knownDiscount = 1
for ($testYear=1; $testYear -le 2; $testYear++) { $knownDiscount *= [decimal]1.10 }
if ([decimal]121 / $knownDiscount -ne [decimal]100) { throw 'Decimal discount check failed.' }
$r = $treasury + $erp
function Input-Value {
    param([hashtable]$Change,[string]$Key,[decimal]$Default)
    if ($Change.ContainsKey($Key)) { return [decimal]$Change[$Key] }
    return $Default
}
function Get-Opening {
    param([hashtable]$Change,[decimal]$Discount=$r)
    $minimum = Input-Value $Change 'CashReserve' $cashMinimum
    $private = Input-Value $Change 'Private' $privateRealization
    $excluded = [decimal]$account.Cash + [decimal]$account.DebtSecurities + [decimal]$account.EquitySecurities + [decimal]$account.Nonmarket + $longLock - $minimum
    $invested = [decimal]$account.Equity + [decimal]$account.Debt - $excluded
    $netCurrent = [decimal]$account.Receivable + [decimal]$account.Inventory + [decimal]$account.Prepaid - [decimal]$account.Payable - [decimal]$account.Accrued
    $plainLiquid = [decimal]$account.Cash + [decimal]$account.DebtSecurities - $publicConvertible - $minimum
    $saleablePublic = [decimal]$account.EquitySecurities + $publicConvertible - $shortLock
    $oneYear = [decimal]1 + $Discount
    $twoYears = $oneYear * $oneYear
    $lockedSecurityPV=$shortLock*$shortLockRecovery/$oneYear+$longLock*$longLockRecovery/$twoYears
    $excessOctober = $plainLiquid + $publicRealization*$saleablePublic + $private*[decimal]$account.Nonmarket
    $fraction = $stub.Days / $q4.Days
    $stubRevenue = $q4.Revenue * $fraction
    $stubEBIT = ($q4.Revenue*$q4.GM - $q4.RD - $q4.SGA)*$fraction
    $stubInterest = $annualCoupon*$stub.Days/$days
    $stubNI = ($stubEBIT-$stubInterest)*([decimal]1-$stub.Tax)
    $stubDeltaWC = $stub.AR+$stub.Inv+$stub.Prepaids-$stub.AP-$stub.Accrued
    $stubOCF = $stubNI+$stub.DandA-$stub.Capex-$stubDeltaWC-$stub.CashReserve-$stub.Support
    $stubBuyback = $stub.PriorBuyback*$stub.Days/$stub.PriorDays
    $operatingCurrent = [decimal]$account.Payable+[decimal]$account.Accrued
    $grossNoncurrent = [decimal]$account.Assets - $excluded - ($minimum+$netCurrent+$operatingCurrent)
    $netFixedStart = [decimal]$account.PPE+[decimal]$account.Intangible
    return @{
        InvestedOct=$invested; L=[decimal]$account.Debt/$invested; Debt=[decimal]$account.Debt
        Receivable=[decimal]$account.Receivable+$stub.AR; Inventory=[decimal]$account.Inventory+$stub.Inv
        Prepaid=[decimal]$account.Prepaid+$stub.Prepaids; Payable=[decimal]$account.Payable+$stub.AP
        Accrued=[decimal]$account.Accrued+$stub.Accrued; WC=$netCurrent+$stubDeltaWC
        Cash=$minimum+$stub.CashReserve; Fixed=$netFixedStart+$stub.Capex-$stub.DandA
        OtherNC=$grossNoncurrent-$netFixedStart+$stub.Support; OtherNL=[decimal]$account.OtherLiabilities
        LTLease=[decimal]$account.LTLease; Excess=$excessOctober+$stubOCF-$stubBuyback+$lockedSecurityPV
        LockedPV=$lockedSecurityPV
        ExcessOctober=$excessOctober; StubRevenue=$stubRevenue; StubNI=$stubNI; StubWC=$stubDeltaWC
        StubOCF=$stubOCF; StubBuyback=$stubBuyback; PlainLiquid=$plainLiquid; SaleablePublic=$saleablePublic
        Equity=$invested-[decimal]$account.Debt+$stubNI-$stubOCF
    }
}

function New-Projection {
    param([string]$Id,[hashtable]$Change,[decimal]$Discount,[switch]$NoNewDebt,[switch]$Freeze)
    $opening=Get-Opening $Change $Discount
    $scenario=$paths[$Id]
    $useGrowth=Input-Value $Change 'G' $g
    $capitalReturn=[decimal]$scenario.R
    if ($Id -eq 'A') { $capitalReturn=Input-Value $Change 'Return' $capitalReturn }
    if ($Id -in 'C','D') { $capitalReturn=Input-Value $Change ($Id+'return') $capitalReturn }
    if ($capitalReturn -eq 0) { $capitalReturn=$Discount }
    if ($Discount -le $useGrowth -or $capitalReturn -le $useGrowth) { throw 'Invalid terminal rate.' }
    $leverage=$opening.L
    if ($NoNewDebt) { $leverage=[decimal]0 }
    $debt=$opening.Debt
    $wc=$opening.WC
    $cash=$opening.Cash
    $fixed=$opening.Fixed
    $otherNC=$opening.OtherNC
    $lease=$opening.LTLease
    $equity=$opening.Equity
    $oldRevenue=$q4.Revenue*$days/$q4.Days
    $discountDenominator=[decimal]1
    $pv=[decimal]0
    $rows=@()
    $volumeLimit=Input-Value $Change 'Market' $baseMarketGW
    $costDelta=Input-Value $Change 'DCcost' 0
    $aspLimit=Input-Value $Change 'Price' 18
    $baseShare=[decimal]$scenario.Share[-1]
    $shareLimit=Input-Value $Change ($Id+'share') $baseShare
    $refiRate=[decimal]$scenario.DebtRate+(Input-Value $Change 'Refi' 0)
    $cycleLoss=Input-Value $Change 'Cycle' $cohortTrough
    $terminalTax=Input-Value $Change 'Tax' .20
    $daysDelta=Input-Value $Change 'ARDays' 0
    $capDelta=Input-Value $Change 'Capex' 0
    $rdDelta=Input-Value $Change 'RD' 0
    $claimFactor=Input-Value $Change 'Claims' 1
    for ($i=0; $i -lt 10; $i++) {
        $p=$i+1
        $fade=[decimal]$i/[decimal]9
        $fabric=$q4.Fabric+([decimal]$scenario.FabEnd-$q4.Fabric)*$fade
        $graphicsCost=$graphicsCogsStart+($graphicsCogsEnd-$graphicsCogsStart)*$fade
        $market=[decimal]0
        $units=[decimal]0
        $asp=[decimal]0
        $charges=[decimal]0
        if ($p -eq 1) {
            $remaining=($q4.Days-$stub.Days)/$q4.Days
            $part=[decimal]34/[decimal]91
            $firstFY28=[decimal]$scenario.Q[0]+[decimal]$scenario.Q[1]+[decimal]$scenario.Q[2]+[decimal]$scenario.Q[3]*$part
            $newGraphics=[decimal]$scenario.GS[0]+[decimal]$scenario.GS[1]+[decimal]$scenario.GS[2]+[decimal]$scenario.GS[3]*$part
            $newEdge=[decimal]$scenario.Edge[0]+[decimal]$scenario.Edge[1]+[decimal]$scenario.Edge[2]+[decimal]$scenario.Edge[3]*$part
            $newDC=$firstFY28-$newGraphics-$newEdge
            $total=$firstFY28+$q4.Revenue*$remaining
            $graphics=$newGraphics+$q4.Graphics*$remaining
            $edge=$newEdge+$q4.Edge*$remaining
            $dc=$total-$graphics-$edge
            $cogs=$q4.Revenue*([decimal]1-$q4.GM)*$remaining + $newDC*[decimal]$scenario.QCost + $newGraphics*$graphicsCost + $newEdge*$edgeCogsStart
            $rnd=$q4.RD*$remaining+$firstFY28*[decimal]$scenario.QRD
            $sga=$q4.SGA*$remaining+$firstFY28*[decimal]$scenario.QSGA
            $capRate=[decimal]0.042
            $daRate=[decimal]0.0115
            $arDays=[decimal]64
            $invDays=[decimal]116
            $debtRate=$annualCoupon/$opening.Debt
        } else {
            $k=$i-1
            # A/B/D share the funded market. Other markets use their own coverage of a common equipment-demand change.
            $market=[decimal]$scenario.Market[$k]*(1+($volumeLimit/[decimal]105-1)*$fade)
            $share=[decimal]$scenario.Share[$k]
            $share+=($shareLimit-$baseShare)*$fade
            $asModeled=[decimal]$scenario.ASP[$k]
            $asp=$asModeled*(1+($aspLimit/[decimal]18-1)*$fade)
            $units=$market*$share
            $gfxCycle=[decimal]1
            if ($p -eq 3) {
                $market *= ([decimal]1-$marketTrough)
                $units *= $exposed*([decimal]1-$cycleLoss)+([decimal]1-$exposed)*([decimal]1-$marketTrough)
                $gfxCycle -= $cycleLoss
            }
            $dc=$units*$asp
            $graphics=([decimal]$scenario.GU[$k]*$gfxCycle)*[decimal]$scenario.GP[$k]+[decimal]$scenario.GSub[$k]
            $edge=[decimal]$scenario.EU[$k]*[decimal]$scenario.EP[$k]+[decimal]$scenario.ESub[$k]
            $total=$dc+$graphics+$edge
            $baseDCCost=$units*$asModeled*([decimal]$scenario.DC[$k]+$costDelta*$fade)
            $charges=$units*$asModeled*[decimal]$scenario.InvRisk[$k]
            $cogs=$baseDCCost+$charges+$graphics*$graphicsCost+$edge*$edgeCogsStart
            $rnd=$total*([decimal]$scenario.RD[$k]+$rdDelta*$fade)
            $sga=$total*[decimal]$scenario.SGA[$k]
            $capRate=[decimal]$scenario.Cap[$k]+$capDelta*$fade
            $daRate=[decimal]$scenario.DA[$k]
            $arDays=[decimal]$scenario.AR[$k]+$daysDelta*$fade
            $invDays=[decimal]$scenario.Inv[$k]
            $debtRate=$refiRate
        }
        $prepaidRate=[decimal]0.008+[decimal]0.002*$fade
        $accrualRate=[decimal]0.072-[decimal]0.011*$fade
        # Use the period's sales and cost run rates for the operating balance sheet.
        $ar=$total*$arDays/$days
        $inventory=$cogs*$invDays/$days
        $payables=$cogs*[decimal]$scenario.AP/$days
        $prepaid=$total*$prepaidRate
        $accrued=$total*$accrualRate
        if ($Freeze -and $p -gt $prefadePeriod) {
            $reference=$rows[$prefadePeriod-1]
            $cogs=$total*$reference.COGS/$reference.Sales
            $rnd=$total*$reference.RD/$reference.Sales
            $sga=$total*$reference.SGA/$reference.Sales
            $capRate=$reference.Capex/$reference.Sales
            $daRate=$reference.DA/$reference.Sales
            $ar=$reference.AR/$reference.Sales*$total
            $inventory=$reference.Inventory/$reference.Sales*$total
            $payables=$reference.AP/$reference.Sales*$total
            $prepaid=$reference.Prepaid/$reference.Sales*$total
            $accrued=$reference.Accrued/$reference.Sales*$total
        }
        $compute=$dc*([decimal]1-$fabric)
        $network=$dc*$fabric
        $operatingIncome=$total-$cogs-$rnd-$sga-$unallocatedMin
        $interest=$debt*$debtRate
        $taxRate=$taxRates[$i]+($terminalTax-[decimal]0.20)*$fade
        $pretax=$operatingIncome-$interest
        $cashTax=$pretax*$taxRate-$taxCredits[$i]
        $netIncome=$pretax-$cashTax
        $capex=$capRate*$total
        $da=$daRate*$total
        $working=$ar+$inventory+$prepaid-$payables-$accrued
        $deltaWC=$working-$wc
        $minCash=$opening.Cash/($q4.Revenue*$days/$q4.Days)*$total
        $support=[decimal]$scenario.Support[$i]
        $loss=[decimal]$scenario.Loss[$i]*$claimFactor
        $other=$minCash-$cash+$support+$loss
        $netInvestment=$capex-$da+$deltaWC+$other
        $needsBorrowing=$leverage*$netInvestment
        if ($debt+$needsBorrowing -lt 0) { $needsBorrowing=-$debt }
        $owner=$netIncome-$netInvestment+$needsBorrowing
        $debt+=$needsBorrowing
        $fixed+=$capex-$da
        $leaseBuild=[decimal]0.012*$total-$lease
        $lease+=$leaseBuild
        $otherNC+=$support+$leaseBuild
        $equity+=$netIncome-$owner-$loss
        $opAssets=$minCash+$ar+$inventory+$prepaid+$fixed+$otherNC
        $opLiabilities=$payables+$accrued+$lease+$opening.OtherNL
        $error=$opAssets-$opLiabilities-$debt-$equity
        if ([math]::Abs([decimal]$error) -gt [decimal]0.0000001) { throw "Operating balance error $Id period $p : $error" }
        $discountDenominator*=([decimal]1+$Discount)
        $pvYear=$owner/$discountDenominator
        $pv+=$pvYear
        $row=[pscustomobject][ordered]@{
           ID=$Id; P=$p; Date=$valuation.AddYears($p).ToString('yyyy-MM-dd'); Market=$market; Units=$units; ASP=$asp
           Compute=$compute; Network=$network; OtherCompute=$edge; Graphics=$graphics; Sales=$total; Growth=$total/$oldRevenue-1
           COGS=$cogs; COGSProvision=$charges; RD=$rnd; SGA=$sga; EBIT=$operatingIncome; Margin=$operatingIncome/$total
           Interest=$interest; Tax=$cashTax; NI=$netIncome; DA=$da; Capex=$capex; WCUse=$deltaWC; Other=$other; Loss=$loss
           NetInvestment=$netInvestment; Borrow=$needsBorrowing; Owner=$owner; PV=$pvYear
           Cash=$minCash; AR=$ar; Inventory=$inventory; Prepaid=$prepaid; AP=$payables; Accrued=$accrued
           WC=$working; Fixed=$fixed; OtherNC=$otherNC; Lease=$lease; OtherNL=$opening.OtherNL; Assets=$opAssets
           Liabilities=$opLiabilities; Debt=$debt; Equity=$equity; BalanceError=$error
        }
        $rows+=@($row)
        $wc=$working
        $cash=$minCash
        $oldRevenue=$total
    }
    $last=$rows[-1]
    $termRevenue=$last.Sales*([decimal]1+$useGrowth)
    $termEBIT=$last.Margin*$termRevenue
    $termInterest=$debt*$refiRate
    $termTax=($termEBIT-$termInterest)*$taxRate
    $termNOPAT=$termEBIT*([decimal]1-$taxRate)
    $termNI=$termEBIT-$termInterest-$termTax
    $termInvestment=$useGrowth/$capitalReturn*$termNOPAT
    $termBorrow=$leverage*$termInvestment
    $termOwner=$termNI-$termInvestment+$termBorrow
    $terminal=$termOwner/($Discount-$useGrowth)
    $pvTerminal=$terminal/$discountDenominator
    $unfloored=($pv+$pvTerminal+$opening.Excess)/$shares
    return [pscustomobject]@{
        ID=$Id; Name=$scenario.Name; Prob=$scenario.P; Value=[math]::Max([decimal]0,$unfloored); Raw=$unfloored; PV=$pv; PVTerminal=$pvTerminal
        Rows=$rows; Terminal=$terminal; TSales=$termRevenue; TEBIT=$termEBIT; TInterest=$termInterest
        TTax=$termTax; NOPAT=$termNOPAT; TNI=$termNI; TInv=$termInvestment; TBorrow=$termBorrow; TOwner=$termOwner
        Return=$capitalReturn; Reinvest=$useGrowth/$capitalReturn
    }
}
function Get-Restructuring {
    param([decimal]$Discount)
    $recovery=[decimal]$inc.CashRecovery+[decimal]$inc.PortfolioRecovery+[decimal]$inc.OperatingSale-[decimal]$inc.Principal-[decimal]$inc.OtherPriority-[decimal]$inc.DeficitClaims-[decimal]$inc.Costs
    # First project guarantee phases start FY29. Use year four for the illustrative residual.
    $factor=[decimal]1
    for ($j=0; $j -lt 4; $j++) { $factor*=([decimal]1+$Discount) }
    $raw=$recovery/$shares/$factor
    return [pscustomobject]@{ID='F'; Name='Creditor Restructuring'; Prob=[decimal]0.01; Value=[math]::Max([decimal]0,$raw); Raw=$raw}
}
function Get-Weighted {
    param([hashtable]$Change)
    $total=[decimal]0
    foreach ($id in $paths.Keys) {
        $item=New-Projection $id $Change $r
        $total+=$item.Prob*$item.Value
    }
    $distress=Get-Restructuring $r
    return ($total+$distress.Value*$distress.Prob)
}
function Format-Value {
    param([decimal]$Number,[int]$Digits=2)
    return $Number.ToString("F$Digits",[cultureinfo]::InvariantCulture)
}

if ($Mode -ne 'Screen') {
    $o=Get-Opening $Override
    "r=$r; g=$(Input-Value $Override 'G' $g); shares=$shares; IC=$(Format-Value $o.InvestedOct 3); L=$(Format-Value (100*$o.L) 5)%; excess=$(Format-Value $o.Excess 3)"
    "Stub: gross sales $(Format-Value $o.StubRevenue 3); NI $(Format-Value $o.StubNI 3); WC $(Format-Value $o.StubWC 3); OCF $(Format-Value $o.StubOCF 3); distributions $(Format-Value $o.StubBuyback 3); October excess before scheduled release $(Format-Value $o.ExcessOctober 3); PV of expected lock-up release $(Format-Value $o.LockedPV 3)"
    "Opening: Cash $($o.Cash), WC $($o.WC), Fixed $($o.Fixed), OtherNC $($o.OtherNC), LTLease $($o.LTLease), OtherNL $($o.OtherNL), Equity $($o.Equity)"
    $priorIC=$null
    foreach($h in $history) {
        $historicalIC=[decimal]$h.Equity+[decimal]$h.Debt-[decimal]$h.Liquid-[decimal]$h.Private+[decimal]$h.Reserve
        $historicalNOPAT=[decimal]$h.EBIT*([decimal]1-[decimal]$h.CashTax/[decimal]$h.Pretax)
        if ($null -ne $priorIC) {
            "$($h.Year) invested close $(Format-Value $historicalIC 3); NOPAT $(Format-Value $historicalNOPAT 3); Avg-book ROIC $(Format-Value (200*$historicalNOPAT/($historicalIC+$priorIC)) 1)%"
        }
        $priorIC=$historicalIC
    }
    $weight=[decimal]0
    $sum=[decimal]0
    foreach ($id in $paths.Keys) {
        $base=New-Projection $id $Override $r
        $down=New-Projection $id $Override ($r-[decimal]0.01)
        $up=New-Projection $id $Override ($r+[decimal]0.01)
        $noDebt=New-Projection $id $Override $r -NoNewDebt
        $flat=New-Projection $id $Override $r -Freeze
        $sum+=$base.Prob
        $weight+=$base.Prob*$base.Value
        "$id | $(Format-Value $base.Prob) | $(Format-Value $base.Value) | Raw $(Format-Value $base.Raw) | PV $(Format-Value $base.PV) | PVT $(Format-Value $base.PVTerminal) | Sens $(Format-Value $down.Value) / $(Format-Value $up.Value) / $(Format-Value $noDebt.Value) / $(Format-Value $flat.Value)"
        "Terminal $id | R $(Format-Value (100*$base.Return))% | Reinvest $(Format-Value (100*$base.Reinvest))% | $(Format-Value $base.TSales), $(Format-Value $base.TEBIT), $(Format-Value $base.TInterest), $(Format-Value $base.TTax), $(Format-Value $base.NOPAT), $(Format-Value $base.TNI), $(Format-Value $base.TInv), $(Format-Value $base.TBorrow), $(Format-Value $base.TOwner), $(Format-Value $base.Terminal)"
        if ($WriteSchedules) {
            $base.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") -NoTypeInformation
        }
        if ($Markdown) {
            '| P | Compute | Network | Other C&N | Graphics | Total | GM % | R&D | SG&A | EBIT | EBIT % | Int. | Tax | NI |'
            '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
            foreach($row in $base.Rows) {
                $values=@($row.P,$row.Compute,$row.Network,$row.OtherCompute,$row.Graphics,$row.Sales,(100*(1-$row.COGS/$row.Sales)),$row.RD,$row.SGA,$row.EBIT,(100*$row.Margin),$row.Interest,$row.Tax,$row.NI)
                '| '+(($values | ForEach-Object {Format-Value $_ 1}) -join ' | ')+' |'
            }
            '| P | DA | Capex | dWC | Other | Borrow | Owner CF | Cash floor | WC | Fixed + other NC | LT operating liab. | Debt | Operating equity |'
            '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
            foreach($row in $base.Rows) {
                $values=@($row.P,$row.DA,$row.Capex,$row.WCUse,$row.Other,$row.Borrow,$row.Owner,$row.Cash,$row.WC,($row.Fixed+$row.OtherNC),($row.Lease+$row.OtherNL),$row.Debt,$row.Equity)
                '| '+(($values | ForEach-Object {Format-Value $_ 1}) -join ' | ')+' |'
            }
        }
    }
    $f=Get-Restructuring $r
    $sum+=$f.Prob
    $weight+=$f.Prob*$f.Value
    if ($sum -ne [decimal]1) {throw "Probability total is $sum"}
    "F | $(Format-Value $f.Prob) | $(Format-Value $f.Value) | Raw $(Format-Value $f.Raw)"
    "Weighted $(Format-Value $weight 4); probability $sum"
}
if ($Mode -ne 'Report') {
    $results=foreach($test in $screen) {
        $lo=@{}+$Override; $lo[$test.Key]=$test.Low
        $hi=@{}+$Override; $hi[$test.Key]=$test.High
        $lower=Get-Weighted $lo
        $higher=Get-Weighted $hi
        [pscustomobject]@{ Key=$test.Key; Low=$test.Low; High=$test.High; Lower=$lower; Higher=$higher; Span=[math]::Abs([decimal]($higher-$lower)) }
    }
    $results | Sort-Object Span -Descending | ForEach-Object {
       "$($_.Key) | $($_.Low) to $($_.High) | $(Format-Value $_.Lower) | $(Format-Value $_.Higher) | $(Format-Value $_.Span)"
    }
}
