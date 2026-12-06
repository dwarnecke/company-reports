[CmdletBinding()]
param([switch]$ShowAnnual,[switch]$CompareModel)
$ErrorActionPreference = 'Stop'

# Independent source inputs, USD millions historically and USD billions in valuation.
$valuation = [datetime]'2026-11-30'
$october = [datetime]'2026-10-25'
$fy27End = [datetime]'2027-01-31'
$fy28Q4Begins = [datetime]'2027-10-31'
$fy28End = [datetime]'2028-01-30'
$discount = 0.0493d + 0.0441d
$diluted = 24.186d
$odds = [ordered]@{A=0.50d;B=0.20d;C=0.10d;D=0.10d;E=0.09d;F=0.01d}
$hypothesisOrder = [ordered]@{Base=0;R1=1;R2=2;R3=3;R4=4}
$assumedRefi = 0.055d
$payout26 = 22.122d
$seller = 0.986d
$originalDebt = 32.371d
$legacyNotes = @(
    @('2028-06-15',1.25d,0.0155d), @('2028-06-15',3.5d,0.0425d), @('2029-06-15',3.5d,0.0435d),
    @('2030-04-01',1.5d,0.0285d), @('2031-06-15',1.25d,0.0200d), @('2031-06-15',4d,0.0450d),
    @('2033-06-15',3.5d,0.0475d), @('2036-06-15',4d,0.0495d), @('2040-04-01',1d,0.0350d),
    @('2046-06-15',3d,0.0555d), @('2050-04-01',2d,0.0350d), @('2056-06-15',3.5d,0.05625d),
    @('2060-04-01',0.5d,0.0370d)
)
$q4 = @{CN=120d; Graphics=10d; GM=0.715d; RD=8.9d; SGA=2.1d; Cap=6d; DA=1.45d; Other=0.8d; Tax=0.175d}
# Filing order for working balances: operating cash, receivables, inventory,
# prepaids, payables, operating accruals. Supplier and accrual balances are positive.
$actual = @(12d,81.033d,39.724d,3.506d,21.074d,(33.287d-$seller))
$cashReported = 29.089d
$actualProductive = 19.227d+26.451d+4.056d+17.166d-4.669d
$actualTaxAsset = 11.383d
$actualLeaseAsset = 6.383d
$actualLeaseLiab = 5.777d
$longOpLiab = 13.013d
$fixedRatios = @{Cash=0.026d;Prepaid=0.008d;Accrued=0.07d;Lease=0.0125d;Run=0.40d;GraphicsGM=0.56d}
$taxRealization = @(0.050d,0.040d,0.030d,0d,0d,0d,0d,0d,0d,0d)
$graphicsGrowthIndependent = @(0.10d,0.075d,0.06d,0.055d,0.05d,0.045d,0.04d,0.0375d,0.035d)

# R1: exact Anthropic restricted Class N subscription. The 40% treatment
# is the model's existing nonmarketable-security haircut, not a quote.
$placementShares = 120481927d
$placementPrice = 83d
$placementPaid = $placementShares * $placementPrice / 1000000000d
$nonmarketHaircut = 0.40d

# R2: filed approximate seller consideration, and a judgment for incremental
# economic SBC at half of the disclosed retention pool cap over four years.
$hfPrice = 11.9d
$hfRetentionCap = 1d
$hfExpectedRetention = $hfRetentionCap * 0.50d
$hfRetentionMonths = @(5d,12d,12d,12d,7d,0d,0d,0d,0d,0d)
$hfTermMonths = 48d

# Source rows are [FY26, nine months FY27, nine months FY26].
$history = [ordered]@{
 Revenue=@(215938d,293681d,147811d); Gross=@(153463d,219976d,102370d)
 EBIT=@(130387d,194791d,86088d); NI=@(120067d,183297d,77107d)
 RD=@(18497d,20829d,12985d); SGandA=@(4579d,4356d,3297d)
 DA=@(2843d,3378d,2031d); SBC=@(6386d,6042d,4753d)
 Capital=@(6042d,8856d,4758d); AssetPrincipal=@(101d,147d,97d)
 AcquisitionOther=@(1535d,3031d,1370d); GroqInvest=@(13000d,0d,0d); GroqFinance=@(0d,2944d,0d)
 EquityGains=@(8918d,25474d,3426d); CFO=@(102718d,122675d,66530d)
}
$workingHistory = @(
    @(-15399d,-11324d,577d,3096d,5257d,1844d),
    @(-42642d,-18352d,-7846d,8550d,9666d,3867d),
    @(-10325d,-9703d,857d,2032d,4204d,1311d)
)

# Read only Model's stated scenario inputs. The original model is not run and
# no cash flow, forecast schedule, discounting or valuation functions are borrowed.
$sourceScript = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($sourceScript,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count -ne 0) { throw 'Could not parse scenario declarations.' }
$wanted = @('taxRates','exportTaxRates','cases')
$assignments = $ast.FindAll({
    param($node)
    $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
    $node.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
    $wanted -contains $node.Left.VariablePath.UserPath
}, $false)
if ($assignments.Count -ne $wanted.Count) { throw 'Scenario declaration count failed.' }
foreach ($assignment in $assignments) { Invoke-Expression $assignment.Extent.Text }

function Sum-Values($Values) {
    [decimal]$result = 0
    foreach ($entry in $Values) { $result += [decimal]$entry }
    return $result
}

function Assert-Close([decimal]$Observed,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Observed-$Expected) -gt 0.0000000001d) {
        throw "$Label failed: $Observed vs $Expected"
    }
}

function Get-NetWorking($Balances) {
    return $Balances[0]+$Balances[1]+$Balances[2]+$Balances[3]-$Balances[4]-$Balances[5]
}

function Get-ClosingWorking([decimal]$Sales,[decimal]$GM,[decimal]$AR,[decimal]$Inv,[decimal]$AP) {
    $salesPerDay = $Sales / 365d
    $costPerDay = $salesPerDay * (1d - $GM)
    return @(
        ($Sales*$fixedRatios.Cash),($salesPerDay*$AR),($costPerDay*$Inv),
        ($Sales*$fixedRatios.Prepaid),($costPerDay*$AP),($Sales*$fixedRatios.Accrued)
    )
}

function Get-OperatingLedger($Working,[decimal]$Plant,[decimal]$TaxAsset,[decimal]$Lease,[decimal]$LeaseDebt,[decimal]$CapitalDebt) {
    $asset = (Sum-Values $Working[0..3])+$Plant+$TaxAsset+$Lease
    $opClaim = $Working[4]+$Working[5]+$LeaseDebt+$longOpLiab
    $invested = $asset-$opClaim
    return @{Asset=$asset;OpClaim=$opClaim;Invested=$invested;Equity=$invested-$CapitalDebt}
}

function Get-AnnualCoupon([decimal]$Borrowing,[datetime]$Start,[datetime]$End,[bool]$ExactDates) {
    $cashCost = $Borrowing * $assumedRefi
    foreach ($tranche in $legacyNotes) {
        $date = [datetime]$tranche[0]
        if ($date -le $Start) { continue }
        [decimal]$originalFraction = 1
        if ($ExactDates -and $date -lt $End) {
            $originalFraction = [decimal]($date-$Start).Days/[decimal]($End-$Start).Days
        }
        $initialShare = $tranche[1]/$faceTotal*$originalDebt
        $cashCost -= $initialShare * ($assumedRefi - $tranche[2]) * $originalFraction
    }
    return $cashCost
}

Assert-Close (100d*1.1d*1.1d) 121d 'Known decimal multiplication'
Assert-Close (Sum-Values $odds.Values) 1d 'Outcome weights'
Assert-Close $discount 0.0934d 'Treasury and ERP'
Assert-Close (Sum-Values $hfRetentionMonths) $hfTermMonths 'Retention allocation'

$trailing = [ordered]@{}
foreach ($line in $history.Keys) {
    $source = $history[$line]
    $trailing[$line] = $source[0]+($source[1]-$source[2])
}
$trailingWorking = for ($j=0;$j -lt 6;$j++) {
    $workingHistory[0][$j]+$workingHistory[1][$j]-$workingHistory[2][$j]
}
$trailing['WCFive'] = -(Sum-Values $trailingWorking[0..4])
$trailing['WCSix'] = -(Sum-Values $trailingWorking)
$trailing['CapexCash'] = $trailing.Capital+$trailing.AssetPrincipal
$trailing['GroqCash'] = $trailing.GroqInvest+$trailing.GroqFinance
$trailing['CashAfterCapex'] = $trailing.CFO-$trailing.CapexCash
Assert-Close ($trailing.Gross-$trailing.RD-$trailing.SGandA) $trailing.EBIT 'TTM EBIT'

$faceTotal = Sum-Values ($legacyNotes | ForEach-Object {$_[1]})
$octLedger = Get-OperatingLedger $actual $actualProductive $actualTaxAsset $actualLeaseAsset $actualLeaseLiab $originalDebt
$debtFraction = $originalDebt/$octLedger.Invested
$realizableAtOctober = ($cashReported-$actual[0]-1.7d)+20.952d+3.471d*0.8d+44.219d*0.9d+
    4.669d*0.8d+65.528d*(1d-$nonmarketHaircut)-$seller
$rawNonOp = $cashReported-$actual[0]+20.952d+3.471d+44.219d+4.669d+65.528d
Assert-Close ($octLedger.Asset+$rawNonOp) 372.188d 'Filed total assets'
Assert-Close ($octLedger.Equity+$rawNonOp-$seller) 266.666d 'Filed common equity'

$pastDays = [decimal]($valuation-$october).Days
$fy27Q4Days = [decimal]($fy27End-$october).Days
$fy28Q4Days = [decimal]($fy28End-$fy28Q4Begins).Days
$monthsAfterFY28Q3 = [decimal]($valuation.AddYears(1)-$fy28Q4Begins).Days
$oldPart = $pastDays/$fy27Q4Days
$newPart = 1d-$oldPart
$partialQ428 = $monthsAfterFY28Q3/$fy28Q4Days
$sales27Q4 = $q4.CN+$q4.Graphics
$octRun = 115.844d*4d
$fy27Run = $sales27Q4*364d/$fy27Q4Days
$janWorking = Get-ClosingWorking $fy27Run $q4.GM 64d 120d 68d
$novWorking = for ($j=0;$j -lt 6;$j++) { (1d-$oldPart)*$actual[$j]+$oldPart*$janWorking[$j] }
$novWorkingUse = (Get-NetWorking $novWorking)-(Get-NetWorking $actual)
$novRun = $octRun+($fy27Run-$octRun)*$oldPart
$novProductive = $actualProductive+($q4.Cap+$q4.Other-$q4.DA)*$oldPart
$novLease = ($novRun-$octRun)*$fixedRatios.Lease
$baseCoupon = Get-AnnualCoupon $originalDebt $valuation ($valuation.AddYears(1)) $false
$elapsedProfit = (($sales27Q4*$q4.GM-$q4.RD-$q4.SGA)*$oldPart-$baseCoupon*$pastDays/365d)*(1d-$q4.Tax)
$elapsedCash = $elapsedProfit-($q4.Cap+$q4.Other-$q4.DA)*$oldPart-$novWorkingUse
$estimatedRepurchases = $payout26*$pastDays/91d
$baseExcess = $realizableAtOctober+$elapsedCash-$estimatedRepurchases
$novLedger = Get-OperatingLedger $novWorking $novProductive $actualTaxAsset ($actualLeaseAsset+$novLease) ($actualLeaseLiab+$novLease) $originalDebt
$earlyFY28Days = [decimal]($valuation.AddYears(1)-$fy27End).Days
Assert-Close ($earlyFY28Days+$fy27Q4Days-$pastDays) 365d 'Period 1 fiscal windows'

function Rebuild-Annual($InputCase,[int]$Fixes,[bool]$NoNew,$PreFade) {
    $records = [System.Collections.Generic.List[object]]::new()
    $balance = $novLedger
    $working = $novWorking
    $plant = $novProductive
    $taxAsset = $actualTaxAsset
    $debt = $originalDebt
    $openingRun = $novRun
    $leaseAsset = $actualLeaseAsset+$novLease
    $leaseLiability = $actualLeaseLiab+$novLease
    $prevSales = 0d
    $prevEbit = 0d
    $cn28 = (Sum-Values $InputCase.C28[0..2])+$partialQ428*$InputCase.C28[3]
    $graphics28 = (Sum-Values $InputCase.G28[0..2])+$partialQ428*$InputCase.G28[3]
    $fy28Sales = $cn28+$graphics28
    $fy28Gross = $cn28*$InputCase.ComputeGM[0]+$graphics28*$fixedRatios.GraphicsGM

    for ($i=0;$i -lt 10;$i++) {
        $p = $i+1
        $interest = Get-AnnualCoupon $debt ($valuation.AddYears($i)) ($valuation.AddYears($p)) ($Fixes -ge 4)
        if ($p -eq 1) {
            $cn = $q4.CN*$newPart+$cn28
            $graphics = $q4.Graphics*$newPart+$graphics28
            $sales = $cn+$graphics
            $gross = $sales27Q4*$q4.GM*$newPart+$fy28Gross
            $rd = $q4.RD*$newPart+$fy28Sales*$InputCase.RD[0]
            $sga = $q4.SGA*$newPart+$fy28Sales*$InputCase.SGA[0]
            $cap = $q4.Cap*$newPart+$fy28Sales*$InputCase.Cap[0]
            $da = $q4.DA*$newPart+$fy28Sales*$InputCase.Dep[0]
            $organicOther = $q4.Other*$newPart+$fy28Sales*$InputCase.Other
            $run = ($InputCase.C28[3]+$InputCase.G28[3])*4d
            $runGM = ($InputCase.C28[3]*$InputCase.ComputeGM[0]+$InputCase.G28[3]*$fixedRatios.GraphicsGM)*4d/$run
            $growth = 0d
            $taxRate = ($q4.Tax*$sales27Q4*$newPart+$InputCase.Tax[0]*$fy28Sales)/$sales
        } else {
            $cn = $cn*(1d+$InputCase.Deploy[$i-1])*(1d+$InputCase.Content[$i-1])
            $graphics *= 1d+$graphicsGrowthIndependent[$i-1]
            $sales = $cn+$graphics
            $growth = ($sales-$prevSales)/$prevSales
            $gross = $cn*$InputCase.ComputeGM[$i]+$graphics*$fixedRatios.GraphicsGM
            $rd = $sales*$InputCase.RD[$i]
            $sga = $sales*$InputCase.SGA[$i]
            $cap = $sales*$InputCase.Cap[$i]
            $da = $sales*$InputCase.Dep[$i]
            $organicOther = $sales*$InputCase.Other
            $run = $sales*(1d+$fixedRatios.Run*$growth)
            $runGM = $gross/$sales
            $taxRate = $InputCase.Tax[$i]
        }

        $ar = $InputCase.AR[$i]
        $invDays = $InputCase.Inv[$i]
        $ap = $InputCase.AP[$i]
        if ($null -ne $PreFade -and $p -gt 5) {
            $anchor = $PreFade[4]
            $gross = $sales*$anchor.GM
            $rd = $sales*$anchor.ResearchRatio
            $sga = $sales*$anchor.SellRatio
            $cap = $sales*$anchor.CapRatio
            $da = $sales*$anchor.DepRatio
            $runGM = $anchor.GM
            $ar = $anchor.AR
            $invDays = $anchor.InvDays
            $ap = $anchor.AP
        }

        $newRetention = 0d
        if ($Fixes -ge 2) {
            if ($p -eq 1) { $organicOther += $hfPrice }
            $newRetention = $hfExpectedRetention*$hfRetentionMonths[$i]/$hfTermMonths
            $sga += $newRetention
        }
        $ebit = $gross-$rd-$sga
        $pretax = $ebit-$interest
        $tax = $taxRate*$pretax
        if ($Fixes -ge 3 -and $p -eq 1) {
            $daysBeforeJan = [decimal]($fy27End-$valuation).Days
            $stubInterest = $interest*$daysBeforeJan/[decimal]($valuation.AddYears(1)-$valuation).Days
            $fy27Pretax = ($sales27Q4*$q4.GM-$q4.RD-$q4.SGA)*$newPart-$stubInterest
            $fy28Pretax = $pretax-$fy27Pretax
            $tax = $fy27Pretax*$q4.Tax+$fy28Pretax*$InputCase.Tax[0]
            $taxRate = $tax/$pretax
        }
        $common = $pretax-$tax-$InputCase.Loss[$i]
        $nextWorking = Get-ClosingWorking $run $runGM $ar $invDays $ap
        $newTaxAsset = $taxAsset-$taxRealization[$i]
        $wcInvestment = (Get-NetWorking $nextWorking)-(Get-NetWorking $working)+$newTaxAsset-$taxAsset
        $nopat = $ebit*(1d-$taxRate)
        $return = $InputCase.R
        if (!$return) { $return = $discount }
        $organicNet = $cap+$organicOther+$wcInvestment-$da
        $fadeAdd = 0d
        if ($p -gt 5) {
            if ($null -eq $PreFade) {
                $gap = $nopat*$InputCase.G/$return-$organicNet
                if ($gap -gt 0) { $fadeAdd = $gap*($p-5)/5d }
            } else {
                $fadeAdd = $sales*$PreFade[$i].FadeRatio
            }
        }
        $netInvest = $organicNet+$fadeAdd
        $grossDebtChange = $debtFraction*$netInvest
        if ($NoNew) { $grossDebtChange = 0d }

        # Independent asset roll. Cash to common is solved from the changes
        # in operating equity, then cross-checked against the cash-flow identity.
        $oldDebt = $debt
        $debt += $grossDebtChange
        $plant += $cap+$organicOther+$fadeAdd-$da
        $leaseDelta = ($run-$openingRun)*$fixedRatios.Lease
        $leaseAsset += $leaseDelta
        $leaseLiability += $leaseDelta
        $ledger = Get-OperatingLedger $nextWorking $plant $newTaxAsset $leaseAsset $leaseLiability $debt
        Assert-Close ($ledger.OpClaim+$debt+$ledger.Equity) $ledger.Asset 'Asset funding equality'
        Assert-Close ($ledger.Invested-$balance.Invested) $netInvest 'Net capital roll'
        Assert-Close ($debt-$oldDebt) $grossDebtChange 'Net debt roll'
        $ownerCash = $common-($ledger.Equity-$balance.Equity)
        Assert-Close $ownerCash ($common+$da-$cap-$wcInvestment-$organicOther-$fadeAdd+$grossDebtChange) 'Owner cash'
        $incrementalMargin = 0d
        if ($p -gt 1 -and $sales -ne $prevSales) { $incrementalMargin = ($ebit-$prevEbit)/($sales-$prevSales) }
        $records.Add([pscustomobject]@{
            Period=$p; CN=$cn; Graphics=$graphics; Revenue=$sales; Growth=$growth; EBIT=$ebit; GM=$gross/$sales
            RD=$rd; SGA=$sga; SpecifiedLoss=$InputCase.Loss[$i]; Capex=$cap; DA=$da
            ResearchRatio=$rd/$sales;SellRatio=$sga/$sales;CapRatio=$cap/$sales;DepRatio=$da/$sales
            Working=$nextWorking;WCInvestment=$wcInvestment;AR=$ar;InvDays=$invDays;AP=$ap;FadeRatio=$fadeAdd/$sales
            Interest=$interest;Tax=$tax;TaxRate=$taxRate;NI=$common;Other=$organicOther+$fadeAdd;NetInvestment=$netInvest
            Debt=$debt;Borrow=$grossDebtChange;Owner=$ownerCash;Asset=$ledger.Asset;OperatingClaims=$ledger.OpClaim
            OperatingEquity=$ledger.Equity;IncrementalMargin=$incrementalMargin
        })
        $balance=$ledger; $working=$nextWorking; $taxAsset=$newTaxAsset; $openingRun=$run; $prevSales=$sales; $prevEbit=$ebit
    }
    return $records.ToArray()
}

function Independently-Price($InputCase,$Rows,[decimal]$Rate,[decimal]$Excess,[bool]$NoNew,[int]$Fixes) {
    $last = $Rows[9]
    $return = $InputCase.R
    if (!$return) { $return = $Rate }
    if ([math]::Abs($last.Growth-$InputCase.G) -gt 0.02d) { throw 'Terminal growth gap too large.' }
    $ebit11 = $last.EBIT*(1d+$InputCase.G)
    $pretax11 = $ebit11-(Get-AnnualCoupon $last.Debt ($valuation.AddYears(10)) ($valuation.AddYears(11)) ($Fixes -ge 4))
    $ni11 = $pretax11*(1d-$last.TaxRate)
    $nopat11 = $ebit11*(1d-$last.TaxRate)
    $terminalUse = $nopat11*$InputCase.G/$return
    Assert-Close ($terminalUse*$return) ($nopat11*$InputCase.G) 'Terminal marginal reinvestment'
    $terminalFunding = $debtFraction*$terminalUse
    if ($NoNew) { $terminalFunding = 0d }
    $terminalOwner = $ni11-$terminalUse+$terminalFunding
    $terminal = $terminalOwner/($Rate-$InputCase.G)
    $discountFactor = 1d
    $pvAnnual = 0d
    foreach ($row in $Rows) {
        $discountFactor *= (1d+$Rate)
        $pvAnnual += $row.Owner/$discountFactor
    }
    $terminalPV = $terminal/$discountFactor
    $raw = ($pvAnnual+$terminalPV+$Excess)/$diluted
    return @{Raw=$raw;Value=[math]::Max(0d,$raw);Annual=$pvAnnual;TerminalPV=$terminalPV;FV=$terminal
             NOPAT=$nopat11;Reinvest=$terminalUse;Owner=$terminalOwner}
}

'VALUATION DATE {0:yyyy-MM-dd}  R {1:P2}  L {2:P6}  Opening IC {3:F6}' -f $valuation,$discount,$debtFraction,$octLedger.Invested
'BASELINE TTM USD MILLIONS'
foreach ($entry in $trailing.GetEnumerator()) { '{0}: {1}' -f $entry.Key,$entry.Value }
'Fiscal-day bridge October to November {0} elapsed, Q4 {1}, next FY slice {2}; modeled Q4 as-of remainder sales {3:F6}' -f $pastDays,$fy27Q4Days,$earlyFY28Days,($sales27Q4*$newPart)
'Actual Q3 revenue per week {0:F6}; Q4 guide per week {1:F6}; step up {2:P4}; Q3 operating margin {3:P4}' -f (115.844d/13d),($sales27Q4/14d),(($sales27Q4/14d)/(115.844d/13d)-1d),(77.520d/115.844d)
'Excess October adjusted {0:F6}; elapsed owner cash {1:F6}; repurchases {2:F6}; original valuation excess {3:F6}' -f $realizableAtOctober,$elapsedCash,$estimatedRepurchases,$baseExcess
'Anthropic cost {0:F9}; valuation haircut {1:F9}; post-placement excess {2:F6}' -f $placementPaid,($placementPaid*$nonmarketHaircut),($baseExcess-$placementPaid*$nonmarketHaircut)
'Opening November operating assets {0:F6}, op liabilities {1:F6}, debt {2:F6}, op equity {3:F6}' -f $novLedger.Asset,$novLedger.OpClaim,$originalDebt,$novLedger.Equity
$allRuns = [ordered]@{}
foreach ($runName in $hypothesisOrder.Keys) {
    $level = $hypothesisOrder[$runName]
    $excess = $baseExcess
    if ($level -ge 1) { $excess -= $placementPaid*$nonmarketHaircut }
    $computed = [ordered]@{}
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $base = Rebuild-Annual $case $level $false $null
        $zeroDebt = Rebuild-Annual $case $level $true $null
        $frozen = Rebuild-Annual $case $level $false $base
        $priced = Independently-Price $case $base $discount $excess $false $level
        $minus = Independently-Price $case $base ($discount-0.01d) $excess $false $level
        $plus = Independently-Price $case $base ($discount+0.01d) $excess $false $level
        $noNew = Independently-Price $case $zeroDebt $discount $excess $true $level
        $freeze = Independently-Price $case $frozen $discount $excess $false $level
        $computed[$id] = [pscustomobject]@{
            Value=$priced.Value; Minus=$minus.Value; Plus=$plus.Value; NoNew=$noNew.Value; Freeze=$freeze.Value
            Detail=$priced; Rows=$base
        }
    }
    $fFactor = 1d
    for ($p=1;$p -le 4;$p++) { $fFactor *= 1d+$discount }
    $fDeficit = (30d+35d+27d+12d+31d)-(32.5d+62d+65d+5d)
    $fRaw = $fDeficit/$diluted/$fFactor
    $computed.F = [pscustomobject]@{Value=[math]::Max(0d,$fRaw);Raw=$fRaw;Minus=0d;Plus=0d;NoNew=0d;Freeze=0d}
    $allRuns[$runName] = $computed
    [decimal]$weighted = 0d
    foreach ($id in $odds.Keys) { $weighted += $odds[$id]*$computed[$id].Value }
    '{0} weighted {1:F9}' -f $runName,$weighted
}
'ID | Before | After | minus 100 | plus 100 | No New | Freeze | P1 owner after | P10 owner after | PV explicit | PV terminal | Terminal owner | Terminal NOPAT | Terminal reinvestment'
foreach ($id in $cases.Keys) {
    $before=$allRuns.Base[$id]
    $after=$allRuns.R4[$id]
    '{0} | {1:F7} | {2:F7} | {3:F7} | {4:F7} | {5:F7} | {6:F7} | {7:F6} | {8:F6} | {9:F6} | {10:F6} | {11:F6} | {12:F6} | {13:F6}' -f $id,$before.Value,$after.Value,$after.Minus,$after.Plus,$after.NoNew,$after.Freeze,$after.Rows[0].Owner,$after.Rows[9].Owner,$after.Detail.Annual,$after.Detail.TerminalPV,$after.Detail.Owner,$after.Detail.NOPAT,$after.Detail.Reinvest
    $earlyFY28 = (Sum-Values $cases[$id].C28)+(Sum-Values $cases[$id].G28)
    '   Base P1 sales {0:F6}, EBIT {1:F6}, cash {2:F6}, FY28 growth {3:P4}, incremental margins P2 {4:P4} / P10 {5:P4}, P5 anchor margin {6:P4}' -f $before.Rows[0].Revenue,$before.Rows[0].EBIT,$before.Rows[0].Owner,($earlyFY28/423.681d-1d),$before.Rows[1].IncrementalMargin,$before.Rows[9].IncrementalMargin,($before.Rows[4].EBIT/$before.Rows[4].Revenue)
    '   P10 C&N revenue share {0:P4}; corrected P1 net investment {1:F6}, debt raised {2:F6}, net income {3:F6}' -f ($after.Rows[9].CN/$after.Rows[9].Revenue),$after.Rows[0].NetInvestment,$after.Rows[0].Borrow,$after.Rows[0].NI
    if ($ShowAnnual) {
        $after.Rows | ForEach-Object {
            '   P{0}  sales {1:F5}  EBIT {2:F5}  interest {3:F5}  tax {4:F5}  NI {5:F5}  NInv {6:F5}  net debt {7:F5}  cash {8:F5}  Assets {9:F5}  op liab {10:F5}  debt {11:F5}  equity {12:F5}' -f $_.Period,$_.Revenue,$_.EBIT,$_.Interest,$_.Tax,$_.NI,$_.NetInvestment,$_.Borrow,$_.Owner,$_.Asset,$_.OperatingClaims,$_.Debt,$_.OperatingEquity
        }
    }
}
'F raw {0:F9}, floor {1:F2}' -f $allRuns.R4.F.Raw,$allRuns.R4.F.Value
'EDITS | ID | before | after | exact effect'
$lastName = 'Base'
foreach ($name in $hypothesisOrder.Keys) {
    if ($name -eq 'Base') { continue }
    $step = 0d
    foreach ($id in $odds.Keys) {
        $a = $allRuns[$lastName][$id].Value
        $b = $allRuns[$name][$id].Value
        if ($a -eq $b) { continue }
        $step += $odds[$id]*($b-$a)
        '{0} | {1} | {2:F8} | {3:F8} | {4:F8}' -f $name,$id,$a,$b,($b-$a)
    }
    '   {0} weighted effect {1:F9}' -f $name,$step
    $lastName = $name
}
'P1 E old tax {0:F8}; component-based {1:F8}; P2 A coupon by year {2:F8}; by date {3:F8}' -f $allRuns.R2.E.Rows[0].Tax,$allRuns.R3.E.Rows[0].Tax,$allRuns.R3.A.Rows[1].Interest,$allRuns.R4.A.Rows[1].Interest
foreach ($version in @('Base','R4')) {
    $r = $allRuns[$version]
    foreach ($key in @('Value','Minus','Plus','NoNew','Freeze')) {
        $total = Sum-Values ($odds.Keys | ForEach-Object { $odds[$_] * $r[$_].$key })
        '{0} weighted {1} {2:F9}' -f $version,$key,$total
    }
}
'Validated annual balance and cash-flow identities for 5 outcomes x 10 years x 3 cash paths x 5 builds.'

if ($CompareModel) {
    # Cross-check the separate reimplementation against the original Model's
    # printed annual schedules only after calculating all independent results.
    $originalOutput = & $sourceScript
    $publishedRows = @($originalOutput | Where-Object {$_ -match '^\| [0-9]+ \|'})
    if ($publishedRows.Count -ne 150) { throw 'Original Model row count differs.' }
    $differences = [System.Collections.Generic.List[string]]::new()
    $offset = 0
    foreach ($id in $cases.Keys) {
        foreach ($row in $allRuns.Base[$id].Rows) {
            $incomeExpected = @( $row.Period,$row.CN,$row.Graphics,$row.Revenue,($row.Growth*100d),($row.GM*100d),
                $row.RD,$row.SGA,$row.EBIT,($row.EBIT/$row.Revenue*100d),$row.Interest,$row.Tax,$row.SpecifiedLoss,$row.NI )
            $cashExpected = @( $row.Period,$row.DA,$row.Capex,$row.WCInvestment,$row.Other,$row.NetInvestment,$row.Borrow,
                $row.Owner,$row.Asset,$row.OperatingClaims,$row.Debt,$row.OperatingEquity )
            $incomePublished = ($publishedRows[$offset+$row.Period-1].Trim('|')).Split('|')
            $cashPublished = ($publishedRows[$offset+10+$row.Period-1].Trim('|')).Split('|')
            for ($j=0;$j -lt $incomeExpected.Length;$j++) {
                if ([math]::Abs([decimal]$incomePublished[$j]-$incomeExpected[$j]) -gt 0.05000000001d) {
                    $differences.Add("${id} P$($row.Period) income field $j")
                }
            }
            for ($j=0;$j -lt $cashExpected.Length;$j++) {
                if ([math]::Abs([decimal]$cashPublished[$j]-$cashExpected[$j]) -gt 0.05000000001d) {
                    $differences.Add("${id} P$($row.Period) cash field $j")
                }
            }
        }
        $offset += 30
    }
    if ($differences.Count -gt 0) { throw ('Original schedules differ: '+($differences -join ', ')) }
    'Independent income, cash-flow and operating balance totals match all 100 original schedule rows within display rounding.'
}

