param([decimal]$Treasury = .0484, [switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

# Primitive forecast drivers only. Neither model functions nor schedule output are imported.
$modelPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors) { throw 'Driver file did not parse.' }
$driverNames = 'valuationDate','fiscalYearEnd','shares','reported','stub','recovery','common','capacityTerms','outcomes','finalChanges'
foreach ($statement in $ast.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and $statement.Left.VariablePath.UserPath -in $driverNames) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}
foreach ($key in $finalChanges.Keys) { $common[$key] = $finalChanges[$key] }

# USD billions. September 10-Q, balance sheet and Notes 19 and 25.
$principal = [decimal]10.041
$erp = [decimal]0.0462
$rate = $Treasury + $erp
$growth = [decimal]$common.Growth
$cashReserve = [decimal]$common.MinCash
$bookDebt = [decimal]$reported.Debt + [decimal]$reported.Leases
$sepWorking = [decimal]$reported.OperatingAssets - [decimal]$reported.OperatingLiabs - [decimal]$reported.Deferred + [decimal]$reported.Restricted + $cashReserve
$sepCapital = [decimal]$reported.Fixed + $sepWorking
$grossCash = [decimal]$reported.Cash + [decimal]$stub.EquityProceeds + [decimal]$stub.DebtDraw + [decimal]$stub.EscrowRelease + [decimal]$stub.OperatingCashBeforePrepay + [decimal]$stub.NetPrepay - [decimal]$stub.CashCapex
# Item 2 identifies $6.1m cash ATM costs against $498m share proceeds in the prior quarter.
$atmFee = [decimal]$stub.EquityProceeds * [decimal]0.0061 / [decimal]0.498
$cash = $grossCash - $atmFee
$leverage = $bookDebt / $sepCapital
$grossExcess = $grossCash - $cashReserve
$excess = $cash - $cashReserve
$decNwc = $sepWorking - [decimal]$stub.EscrowRelease - [decimal]$stub.NetPrepay
$decFixed = [decimal]$reported.Fixed + [decimal]$stub.CashCapex - [decimal]$stub.DA
$decBookDebt = $bookDebt + [decimal]$stub.DebtDraw
$facePremium = $principal - [decimal]$reported.Debt
$decFaceDebt = $decBookDebt + $facePremium
$stubFraction = [decimal]($fiscalYearEnd - $valuationDate).Days / [decimal]($valuationDate.AddYears(1) - $valuationDate).Days
$fiscal2Fraction = [decimal]([datetime]'2028-06-30' - $valuationDate.AddYears(1)).Days / [decimal]($valuationDate.AddYears(2) - $valuationDate.AddYears(1)).Days
if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne [decimal]100) { throw 'PV unit test failed.' }
if ([decimal]$reported.Equity + $bookDebt - ([decimal]$reported.Cash - $cashReserve) - [decimal]$reported.Derivatives -ne $sepCapital) { throw 'September balance sheet failed.' }
function Max([decimal]$a, [decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function Min([decimal]$a, [decimal]$b) { if ($a -le $b) { $a } else { $b } }

function Rebuild($id, $s, [decimal]$discountRate, [decimal]$openingDebt, [bool]$noBorrow = $false, [bool]$freeze = $false, [bool]$freezeMaintenance = $true, [bool]$keepFiniteLosses = $true, [bool]$useGrossCash = $false) {
    $terms = $capacityTerms[$s.Name]
    $capex1 = [decimal]$s.P1CapexA + [decimal]$s.P1CapexB - [decimal]$terms.DeferralA - [decimal]$terms.DeferralB
    $siteCost = [decimal]$common.FacilityCost * [decimal]$s.CapitalLive
    $life = [decimal]$common.RefreshLife * [decimal]$s.Refresh
    $fundedCompute = ([decimal]$stub.HardwarePPandE + [decimal]0.60 * $capex1) / [decimal]26.5
    $fundedSite = ([decimal]$stub.SitePPandE + [decimal]0.40 * $capex1) / [decimal]$common.FacilityCost
    if ($id -eq 'D') { $fundedCompute *= [decimal]0.87; $fundedSite *= [decimal]0.80 }
    $debt = $openingDebt
    $pp = $decFixed
    $nwc = $decNwc
    $equity = $pp + $nwc - $debt
    $equitySupport = [decimal]0
    $discount = [decimal]1
    $explicit = [decimal]0
    $operatingPV = [decimal]0
    $priorRev = [decimal]0
    $nol = [decimal]$common.OpeningNol
    $maxResidual = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($year = 1; $year -le $s.Years; $year++) {
        $i = $year - 1
        $gw = [decimal]$s.Gpu[$i]
        $hall = [decimal]$s.Hall[$i]
        $unit = [decimal]$s.Rate[$i]
        $software = [decimal]$s.Software[$i]
        $mining = [decimal]0
        if ($year -eq 1) {
            $gw = [decimal]$s.Gpu1b + ([decimal]$s.Gpu1a - [decimal]$s.Gpu1b) * $stubFraction
            $mining = [decimal]$s.P1Mining
        }
        if ($year -eq $s.Years) { $gw = [decimal]$terms.EndGpu; $hall = [decimal]$terms.EndHall; $unit = [decimal]$terms.EndRate }
        $ramp = Min 1 ((Max 0 ($year - 2)) / [decimal]4)
        $unit *= 1 + $ramp * ([decimal]$common.LateGpuRate - 1)
        $vintageCost = [decimal]26.5 + $ramp * ([decimal]$common.HardwareCost - [decimal]26.5)
        $booked = [decimal]$s.Reserved[$i]
        $spot = Min .93 ([decimal]$common.SpotUtil * [decimal]$s.SpotFactor)
        $compute = $gw * $booked * $unit + $gw * (1 - $booked) * $spot * [decimal]$common.SpotDiscount * $unit
        if ($year -le 5) {
            $contractWeight = [decimal]1
            if ($year -eq 1) { $contractWeight = [decimal]0.55 }
            $compute += $contractWeight * [decimal]$terms.HighRateGpu * ([decimal]$common.AnchorPremiumRate - $unit)
        }
        $leaseCut = Max .43 ([decimal]0.64 - $i * [decimal]0.024)
        if ($id -eq 'C') { $leaseCut = Max .32 ([decimal]0.64 - $i * [decimal]0.041) }
        $shell = $hall * [decimal]$common.HallRent
        $lease = $shell + $compute * $leaseCut
        $services = $software + $compute * (1 - $leaseCut)
        $rev = $lease + $services + $mining
        $power = [decimal]$common.PowerCost * [decimal]$s.Direct * ($gw + $hall * [decimal]0.18)
        $support = $gw * [decimal]$s.Direct * [decimal]$common.SupportCost + $shell * [decimal]0.13 + $software * [decimal]0.31 + $mining * [decimal]0.72
        $overhead = [decimal]$common.RecurringFixed + $rev * [decimal]0.081 + [decimal]$s.Hire * (Max 0 (1 - $i * [decimal]0.14))
        if ($year -eq 1) { $overhead += [decimal]$s.P1Nonrepeat }
        $sbc = $rev * ([decimal]$common.SbcMature + (Max 0 ([decimal]0.058 - $i * [decimal]0.009)))
        $depHw = $gw * $vintageCost / $life
        $depSite = ($gw + $hall) * $siteCost / [decimal]$common.FacilityLife
        $dep = $depHw + $depSite + [decimal]$common.NonHardwareDA
        $ebit = $rev - ($power + $support + $overhead + $sbc + $dep)
        $maint = $depHw * [decimal]$common.BaseReplacement + $depSite
        $replacementRamp = Min 1 ([decimal]0.25 + [decimal]0.15 * ($year - 2))
        $capex = (Max 0 ($gw - $fundedCompute)) * $vintageCost + (Max 0 ($gw + $hall - $fundedSite)) * $siteCost + $depSite + $depHw * $replacementRamp * [decimal]$common.BaseReplacement
        if ($year -eq 1) { $capex = $capex1 }
        $fundedSite = Max $fundedSite ($gw + $hall)
        $fundedCompute = Max $fundedCompute $gw
        $supplier = $capex * [decimal]$common.NetSupplierCapexDays / [decimal]365
        $prepay = $rev * [decimal]$common.ContractPrepayRatio
        $restricted = $rev * [decimal]0.036
        if ($year -le 4) { $prepay = [decimal]$s.Prepay[$i]; $restricted = [decimal]$s.Restricted[$i] }
        elseif ($year -le 7) { $prepay += ([decimal]$s.Prepay[3] - $prepay) * (8 - $year) / [decimal]4 }
        $nextNwc = $rev * ([decimal]$common.BookedReceivablesDays / 365 - [decimal]$common.NetOperatingPayablesRatio) - $supplier - $prepay + $restricted - [decimal]0.043 + (Max $cashReserve ($rev * [decimal]$common.CashRevenueRatio))
        $other = [decimal]0.032 + $rev * [decimal]$common.LaterOther
        if ($year -eq 1) { $other += [decimal]0.070 - [decimal]$s.P1Disposal }
        if ($freeze -and $year -gt $s.Hold) {
            $anchor = $rows[$s.Hold - 1]
            $multiple = $rev / $anchor.Revenue
            $ebit = $anchor.EBIT * $multiple
            $dep = $anchor.DA * $multiple
            $capex = $anchor.Capex * $multiple
            $nextNwc = $anchor.NWC * $multiple
            if ($freezeMaintenance) { $maint = $anchor.Maintenance * $multiple }
        }
        $wcFlow = $nextNwc - $nwc
        $netInvest = $capex + $wcFlow + $other - $dep
        $netDebt = [decimal]0
        if (-not $noBorrow) {
            if ($year -eq 1) { $netDebt = Min ([decimal]$s.P1Debt) ($leverage * (Max 0 $netInvest)) }
            else {
                $advance = Min ($netInvest * $leverage) ((Max 0 $netInvest) * [decimal]$common.NewProjectAdvance)
                $creditLimit = (Max 0 ($ebit + $dep - $maint)) / ([decimal]$common.RefiCoverage * [decimal]$common.MatureInterest)
                $bridge = ($openingDebt + [decimal]$s.P1Debt) * (Max 0 (1 - [decimal]0.17 * ($year - 2)))
                $netDebt = Max (-$debt) (Min $advance ((Max $bridge $creditLimit) - $debt))
            }
        }
        $coupon = [decimal]$common.InitialInterest + ([decimal]$common.MatureInterest - [decimal]$common.InitialInterest) * (Min 1 ($i / [decimal]7))
        $interest = $debt * $coupon
        $pretax = $ebit - $interest
        $taxable = $pretax + [decimal]0.18 * $sbc
        $taxPaid = [decimal]0.002
        if ($taxable -gt 0) {
            $lossApplied = Min $nol ($taxable * [decimal]$common.NolAnnualLimit)
            $nol -= $lossApplied
            $taxPaid = Max .002 (($taxable - $lossApplied) * [decimal]$common.Tax)
        } else { $nol -= $taxable * [decimal]$common.TaxLossUsable }
        $ni = $pretax - $taxPaid
        $owner = $ni + $dep - $capex - $wcFlow - $other + $netDebt
        $discount = $discount / (1 + $discountRate)
        $pv = $discount * $owner
        $explicit += $pv
        $operatingPV += $discount * ($ebit - [decimal]$common.Tax * (Max 0 $ebit) - $netInvest)
        $equitySupport += Max 0 (-$owner)
        $equity += $ni - $owner
        $debt += $netDebt
        $pp += $capex - $dep + $other
        $nwc = $nextNwc
        $ic = $pp + $nwc
        $residual = Max ($ic - $equity - $debt) ($equity + $debt - $ic)
        $maxResidual = Max $maxResidual $residual
        $revGrowth = [decimal]0
        if ($year -gt 1) { $revGrowth = $rev / $priorRev - 1 }
        $priorRev = $rev
        $rows.Add([pscustomobject]@{Year=$year; GPU=$gw; Hall=$hall; Rate=$unit; Services=$services; Lease=$lease; Mining=$mining; Revenue=$rev; Growth=$revGrowth; Power=$power; Support=$support; Overhead=$overhead; SBC=$sbc; DA=$dep; EBIT=$ebit; Margin=$ebit/$rev; Capex=$capex; Other=$other; NWC=$nwc; Prepay=$prepay; Restricted=$restricted; Supplier=$supplier; Maintenance=$maint; Interest=$interest; Tax=$taxPaid; NI=$ni; WCInvestment=$wcFlow; NIvestment=$netInvest; Borrowing=$netDebt; FCFE=$owner; DF=$discount; PV=$pv; Fixed=$pp; Debt=$debt; Capital=$ic; Equity=$equity; NOL=$nol})
    }
    $final = $rows[$rows.Count-1]
    $terminalEbit = $final.EBIT * (1 + $growth)
    $nopat = $terminalEbit * (1 - [decimal]$common.Tax)
    $terminalInterest = $final.Debt * [decimal]$common.MatureInterest
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = [decimal]$common.Tax * (Max 0 ($terminalPretax + $final.SBC * (1 + $growth) * [decimal]0.18))
    $terminalNI = $terminalPretax - $terminalTax
    $terminalInvest = ($growth * $nopat) / $discountRate
    $terminalDraw = [decimal]0
    if (-not $noBorrow) { $terminalDraw = $terminalInvest * $leverage }
    $terminalOwner = $terminalNI + $terminalDraw - $terminalInvest
    $tv = $terminalOwner / ($discountRate - $growth)
    $tvPV = $discount * $tv
    $taxShieldPV = [decimal]0
    if ($keepFiniteLosses -and $nol -gt 0 -and $terminalTax -gt [decimal]0.002) {
        $remainingLoss = $nol
        $taxableMature = $terminalPretax + $final.SBC * (1 + $growth) * [decimal]0.18
        $taxDiscount = $discount
        while ($remainingLoss -gt 0) {
            $taxDiscount /= 1 + $discountRate
            $lossOffset = Min $remainingLoss ($taxableMature * [decimal]$common.NolAnnualLimit)
            $cashTaxNoLoss = $taxableMature * [decimal]$common.Tax
            $cashTaxWithLoss = Max 0.002 (($taxableMature - $lossOffset) * [decimal]$common.Tax)
            $taxShieldPV += ($cashTaxNoLoss - $cashTaxWithLoss) * $taxDiscount
            $remainingLoss -= $lossOffset
            $taxableMature *= 1 + $growth
        }
    }
    $excessForRun = $excess
    if ($useGrossCash) { $excessForRun = $grossExcess }
    $raw = ($explicit + $tvPV + $taxShieldPV + $excessForRun) / $shares
    $enterpriseDiagnostic = $operatingPV + $discount * ($nopat - $terminalInvest) / ($discountRate - $growth)
    if ($maxResidual -gt [decimal]0.000000001) { throw "Operating balance sheet failed for $id" }
    [pscustomobject]@{ Rows=$rows.ToArray(); Explicit=$explicit; TVPV=$tvPV; TaxShieldPV=$taxShieldPV; Raw=$raw; Value=(Max 0 $raw); TerminalRevenue=$final.Revenue*(1+$growth); TerminalEbit=$terminalEbit; NOPAT=$nopat; Interest=$terminalInterest; NI=$terminalNI; Invest=$terminalInvest; Borrow=$terminalDraw; Owner=$terminalOwner; TV=$tv; Reinvest=$growth/$discountRate; MaxResidual=$maxResidual; EquitySupport=$equitySupport; EnterpriseDiagnostic=$enterpriseDiagnostic }
}

$originalRate = [decimal]0.0484 + $erp
$probability = [decimal]0
$modelP = @{}
$weighted = [decimal]0
$originalWeighted = [decimal]0
$principalWeighted = [decimal]0
$outcomeRows = foreach ($entry in $outcomes.GetEnumerator()) {
    $id = $entry.Key
    $s = $entry.Value
    $p = [decimal]$s.P
    $probability += $p
    $step = [decimal]0.05
    if ($p -lt .10) { $step = [decimal]0.01 }
    if (($p / $step) -ne [decimal]::Truncate($p / $step)) { throw "Invalid p in $id" }
    if ($id -eq 'E') {
        $gross = [decimal]$recovery.Hardware * [decimal]$recovery.HardwareRecovery + [decimal]$recovery.SiteAssets * [decimal]$recovery.SiteRecovery + [decimal]$recovery.OtherRecoveries + $cash + [decimal]$reported.Restricted - [decimal]$stub.EscrowRelease
        $claims = $principal + [decimal]$stub.DebtDraw + [decimal]$reported.Leases + [decimal]$recovery.PriorityAndOther + [decimal]$recovery.PrepaymentClaims + [decimal]$recovery.WindDown
        $raw = ($gross - $claims) / $shares
        $value = Max 0 $raw
        Write-Host ('E | proceeds {0:F3}, claims {1:F3}, raw {2:F4}' -f $gross,$claims,$raw)
        [pscustomobject]@{ID=$id; Name=$s.Name; P=$p; Price=[decimal]::Round($value,2); Before=[decimal]::Round($value,2); PrincipalOnly=[decimal]::Round($value,2)}
        continue
    }
    $original = Rebuild $id $s $originalRate $decBookDebt $false $false $false $false $true
    $principalOnly = Rebuild $id $s $originalRate $decFaceDebt $false $false $false $false $true
    $final = Rebuild $id $s $rate $decFaceDebt
    $low = Rebuild $id $s ($rate - [decimal]0.01) $decFaceDebt
    $high = Rebuild $id $s ($rate + [decimal]0.01) $decFaceDebt
    $no = Rebuild $id $s $rate $decFaceDebt $true
    $held = Rebuild $id $s $rate $decFaceDebt $false $true
    $oldHeld = Rebuild $id $s $originalRate $decBookDebt $false $true $false $false $true
    $faceHeld = Rebuild $id $s $rate $decFaceDebt $false $true $false $false
    $legacyFile = Import-Csv (Join-Path $PSScriptRoot "02-model-$id.csv")
    $checkColumns = 'Revenue','EBIT','NI','WCInvestment','NIvestment','Borrowing','FCFE','DF','PV','Fixed','Debt','Equity','Capital'
    foreach ($row in $original.Rows) {
        foreach ($column in $checkColumns) {
            $published = [decimal]$legacyFile[$row.Year-1].$column
            if ((Max ($published - $row.$column) ($row.$column - $published)) -gt [decimal]0.000000001) { throw "Independent original mismatch $id $($row.Year) $column" }
        }
    }
    $modelP[$id] = $final.Rows[0..1]
    $printed = [decimal]::Round($final.Value,2)
    $prior = [decimal]::Round($original.Value,2)
    $mid = [decimal]::Round($principalOnly.Value,2)
    $weighted += $p * $printed
    $principalWeighted += $p * $mid
    $originalWeighted += $p * $prior
    Write-Host ('{0} | raw old {1:F6}, new {2:F6} | explicit {3:F6} TVPV {4:F6} | P5 {5:F3} ({6:P2}) P10 {7:F3} ({8:P2}) | hold old {9:F4} new {10:F4} | max residual {11}' -f $id,$original.Raw,$final.Raw,$final.Explicit,$final.TVPV,$final.Rows[4].Revenue,($final.Rows[4].Revenue/[decimal]$s.Size5-1),$final.Rows[9].Revenue,($final.Rows[9].Revenue/[decimal]$s.Size10-1),$oldHeld.Value,$held.Value,$final.MaxResidual)
    Write-Host ('{0} | sensitivity {1:F5} {2:F5} {3:F5} {4:F5} | raw {5:F5} {6:F5} {7:F5} {8:F5} | owner contributions {9:F4} | face only held raw {10:F5}' -f $id,$low.Value,$high.Value,$no.Value,$held.Value,$low.Raw,$high.Raw,$no.Raw,$held.Raw,$final.EquitySupport,$faceHeld.Raw)
    Write-Host ('{0} | terminal rev {1:F4} EBIT {2:F4} NOPAT {3:F4} interest {4:F4} NI {5:F4} inv {6:F4} debt {7:F4} FCFE {8:F4} TV {9:F4} | NOL last {10:F4} shield PV {11:F6} | principal-only raw {12:F6}' -f $id,$final.TerminalRevenue,$final.TerminalEbit,$final.NOPAT,$final.Interest,$final.NI,$final.Invest,$final.Borrow,$final.Owner,$final.TV,$final.Rows[-1].NOL,$final.TaxShieldPV,$principalOnly.Raw)
    Write-Host ('{0} | unlevered operating PV diagnostic {1:F4} | pre-fade margin {2:P2}, capex {3:P2}, D&A {4:P2}, NWC {5:P2}' -f $id,$final.EnterpriseDiagnostic,$final.Rows[$s.Hold-1].Margin,($final.Rows[$s.Hold-1].Capex/$final.Rows[$s.Hold-1].Revenue),($final.Rows[$s.Hold-1].DA/$final.Rows[$s.Hold-1].Revenue),($final.Rows[$s.Hold-1].NWC/$final.Rows[$s.Hold-1].Revenue))
    if ($WriteFiles) { $final.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv") -NoTypeInformation }
    [pscustomobject]@{ID=$id; Name=$s.Name; P=$p; Price=$printed; Before=$prior; PrincipalOnly=$mid}
}
if ($probability -ne 1) { throw 'Probabilities do not sum to one.' }
Write-Host ('Rate {0:P2} g {1:P2} L {2:P6} equity shares {3:F9} cash {4:F3} fixed {5:F3} NWC {6:F3} excess {7:F3} debt {8:F3} -> {9:F3} | weights {10:F4} -> {11:F4} -> {12:F4}' -f $rate,$growth,$leverage,$shares,$cash,$decFixed,$decNwc,$excess,$decBookDebt,$decFaceDebt,$originalWeighted,$principalWeighted,$weighted)
for ($i = 0; $i -lt 2; $i++) {
    $rev = [decimal]0; $ni = [decimal]0
    foreach ($id in 'A','B','C','D') { $rev += $modelP[$id][$i].Revenue * [decimal]$outcomes[$id].P; $ni += $modelP[$id][$i].NI * [decimal]$outcomes[$id].P }
    Write-Host ('P{0} | weighted {1:F6} {2:F6} {3:F6} | A {4:F6} {5:F6} {6:F6}' -f ($i+1),$rev,$ni,($ni/$shares),$modelP.A[$i].Revenue,$modelP.A[$i].NI,($modelP.A[$i].NI/$shares))
}
Write-Host ('Calendar weights {0:F9} {1:F9}' -f $stubFraction,$fiscal2Fraction)
Write-Host ('ATM fee {0:F9} | gross cash {1:F9} | net cash {2:F9}' -f $atmFee,$grossCash,$cash)
$outcomeRows | Format-Table -AutoSize
if ($WriteFiles) {
    $outcomeRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.csv') -NoTypeInformation
    $objects = $outcomeRows | ForEach-Object { '{"name":"'+$_.Name+'","probability":'+$_.P.ToString('0.00',[cultureinfo]::InvariantCulture)+',"fair_value":'+$_.Price.ToString('0.00',[cultureinfo]::InvariantCulture)+'}' }
    $json = '[' + ($objects -join ',') + ']'
    $decoded = ConvertFrom-Json -InputObject $json
    $recalc = [decimal]0
    for ($i=0; $i -lt $decoded.Count; $i++) {
        $item = $decoded[$i]
        $row = $outcomeRows[$i]
        if ($item.PSObject.Properties.Count -and @($item.PSObject.Properties).Count -ne 3) { throw 'Invalid JSON schema.' }
        if ($item.name -ne $row.Name -or [decimal]$item.probability -ne $row.P -or [decimal]$item.fair_value -ne $row.Price) { throw 'JSON table mismatch.' }
        $recalc += [decimal]$item.probability * [decimal]$item.fair_value
    }
    if ($recalc -ne $weighted) { throw 'JSON weighted-value mismatch.' }
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Value $json -Encoding ascii
}
