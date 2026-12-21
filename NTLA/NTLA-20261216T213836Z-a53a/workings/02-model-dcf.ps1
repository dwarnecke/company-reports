param(
    [ValidateSet('Base','Rank','Tables')][string]$Mode = 'Base',
    [string]$SetName,
    [decimal]$SetValue
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function MinD([decimal]$Left, [decimal]$Right) { if ($Left -lt $Right) { return $Left }; return $Right }
function MaxD([decimal]$Left, [decimal]$Right) { if ($Left -gt $Right) { return $Left }; return $Right }
function AbsD([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }
function Discount([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($step=0; $step -lt $Period; $step++) { $factor *= [decimal]1 + $Rate }
    return $factor
}
if (([decimal]121 / (Discount 0.1 2)) -ne [decimal]100) { throw 'PV self-check failed' }
if (([decimal]60 + 5 - 8 - 4 - 1 + 3) -ne [decimal]55) { throw 'Cash flow self-check failed' }
$probSum = [decimal]0
foreach ($part in $Prob.Values) { $probSum += [decimal]$part }
if ($probSum -ne 1) { throw 'Probability check failed' }
$rf = [decimal]$Treasury + [decimal]$Premium
$clip = [decimal]15 / [decimal]92
$next = [decimal]350 / [decimal]365
$elapsed = [decimal]77 / [decimal]92
$icSep = [decimal]$Initial.MinCash + [decimal]$Initial.WCSept + [decimal]$Initial.PPESept +
    [decimal]$Initial.ROUSept - [decimal]$Initial.LeaseSept + [decimal]$Initial.OtherSept + [decimal]$Initial.CashRestricted
$L = [decimal]$Initial.DebtBook / $icSep

function Opening($a) {
    $quarterCashBeforeDelta = [decimal]$Initial.CompCashQ4 - [decimal]$Initial.RDQ4 -
        [decimal]$Initial.SGAQ4 + [decimal]$Initial.DAQ4 + [decimal]$Initial.SBCQ4 - [decimal]$Initial.DebtCashQ4 +
        [decimal]$Initial.SecuritiesIncomeQ4 - [decimal]$Initial.CapexQ4
    $wcChange = [decimal]$Initial.WCDec - [decimal]$Initial.WCSept
    $leaseChange = ([decimal]$Initial.ROUDec - [decimal]$Initial.LeaseDec) -
        ([decimal]$Initial.ROUSept - [decimal]$Initial.LeaseSept)
    $otherChange = [decimal]$Initial.OtherDec - [decimal]$Initial.OtherSept
    $bridge = ($quarterCashBeforeDelta * $elapsed - $wcChange - $leaseChange - $otherChange) * [decimal]$a.RunwayBurn
    $liquid = [decimal]$Initial.CashSept + $bridge
    return @{
        Bridge=$bridge; Liquid=$liquid; Excess=$liquid - [decimal]$a.CashFloor + [decimal]$Initial.Kyverna
        WC=[decimal]$Initial.WCDec; PPE=[decimal]$Initial.PPEDec
        ROU=[decimal]$Initial.ROUDec; Lease=[decimal]$Initial.LeaseDec
        Other=[decimal]$Initial.OtherDec; Restricted=[decimal]$Initial.CashRestricted
        Debt=[decimal]$Initial.DebtFace; Cash=[decimal]$a.CashFloor
    }
}

function Clone-Assumptions {
    $copy = @{}
    foreach ($name in $Core.Keys) { $copy[$name] = [decimal]$Core[$name] }
    return $copy
}

function Process-Tax([decimal]$PreTax, $Tax, [bool]$Terminal, [int]$Period) {
    if (-not $Terminal -and $Period -gt $Initial.CreditLastYear) { $Tax.Credits = [decimal]0 }
    if (-not $Terminal -and $Period -gt $Initial.StateLastYear) { $Tax.State = [decimal]0 }
    if ($PreTax -le 0) {
        if (-not $Terminal) {
            $Tax.Federal += -$PreTax * [decimal]$Initial.NewLossCredit
            $Tax.State += -$PreTax * [decimal]$Initial.NewLossCredit
        }
        return [decimal]0
    }
    if ($Terminal) { return $PreTax * ([decimal]$Initial.Fed + [decimal]$Initial.State) }
    $useFed = MinD $Tax.Federal ($PreTax * [decimal]$Initial.NOLCap)
    $useState = MinD $Tax.State ($PreTax * [decimal]$Initial.StateNOLCap)
    $fedBeforeCredits = ($PreTax - $useFed) * [decimal]$Initial.Fed
    $useCredits = MinD $Tax.Credits ($fedBeforeCredits * [decimal]0.70)
    $Tax.Federal -= $useFed
    $Tax.State -= $useState
    $Tax.Credits -= $useCredits
    return ($fedBeforeCredits - $useCredits + ($PreTax - $useState) * [decimal]$Initial.State)
}

function Get-Outcome([string]$ID, $a, [decimal]$Rate, [bool]$NoBorrow, [bool]$Freeze) {
    $opening = Opening $a
    if ($ID -in @('F','H')) {
        $rec = $Recovery[$ID]
        $gross = $opening.Liquid - [decimal]$rec.Burn + [decimal]$rec.Asset + [decimal]$rec.Restricted
        $claims = $opening.Debt + [decimal]$rec.Fees + [decimal]$rec.Closeout + [decimal]$rec.General + [decimal]$rec.Lease
        $cash = $gross - $claims
        $unfloored = $cash / (Discount $Rate $rec.Year) / [decimal]$a.Dilution
        return [pscustomobject]@{ ID=$ID; Rows=@(); Recovery=$cash; Gross=$gross; Claims=$claims
            Unfloored=$unfloored; Value=(MaxD 0 $unfloored) }
    }
    $plan = $Plans[$ID]
    $g = [decimal]$a.RateG
    $last = $opening
    $equity = $opening.Cash + $opening.WC + $opening.PPE + $opening.ROU + $opening.Other +
        $opening.Restricted - $opening.Lease - $opening.Debt
    $tax = @{
        Federal=[decimal]$Initial.FederalNOL * [decimal]$a.TaxShield
        State=[decimal]$Initial.StateNOL * [decimal]$a.TaxShield
        Credits=[decimal]$Initial.Credits * [decimal]$a.TaxShield
    }
    $score = [System.Collections.Generic.List[object]]::new()
    $pv = [decimal]0
    $pvTaxTail = [decimal]0
    $preFade = $null
    $isLean = $ID -in @('D','G')
    $newDebtFraction = if ($NoBorrow -or $ID -eq 'D') { [decimal]0 } else { $L }
    # A and C have material HAE protected by M1. The ATTR claim scope gives no excess return on marginal market-wide investment.
    $R = if ($ID -in @('A','C')) { MaxD $Rate ([decimal]$a.ReturnMoat) } else { $Rate }

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $cmIndex = [int](MaxD 0 (MinD 9 ($i - [decimal]$a.DelayCM)))
        $haeDoses = [decimal]0
        $cmDoses = [decimal]0
        if ($plan.H) {
            $haeDoses = [decimal]$HaePrevalent[$i] * [decimal]$a.HaeStarts +
                [decimal]$HaeNew[$i] * [decimal]$a.HaeRefill
        }
        $cmShiftWeight = MinD 1 (([decimal]9 - $i) / [decimal]3)
        $cmDoses = ([decimal]$plan.C[$i] + $cmShiftWeight * ([decimal]$plan.C[$cmIndex] - [decimal]$plan.C[$i])) *
            [decimal]$a.CmStarts
        $pnDoses = [decimal]$plan.P[$i] * [decimal]$a.PnStarts
        $hc = $haeDoses * [decimal]$HaePrices[$i] * [decimal]$a.HaePrice / [decimal]0.800
        $cc = $cmDoses * [decimal]$CmPrices[$i] * [decimal]$a.CmPrice / [decimal]0.475
        $pc = $pnDoses * [decimal]$PnPrices[$i] * [decimal]$a.PnPrice / [decimal]0.450
        $license = [decimal]0
        $oneTime = [decimal]0
        if ($ID -eq 'D') {
            $license = [decimal]$plan.Partner[$i] * [decimal]0.650 * [decimal]$a.Royalty
            if ($p -eq 1) { $haeDoses = [decimal]46; $hc = $haeDoses * [decimal]0.650 }
            if ($p -eq 2) { $oneTime = [decimal]$a.LicenseCash }
        }

        $RDH = [decimal]$plan.RDH[$i]
        $RDC = [decimal]$plan.RDC[$i]
        $RDP = [decimal]$plan.RDP[$i]
        $RDX = [decimal]$plan.RDX[$i]
        if ($p -ge 5) {
            $RDH *= [decimal]$a.SustainRD
            $RDC *= [decimal]$a.SustainRD
            $RDP *= [decimal]$a.SustainRD
            $RDX *= [decimal]$a.SustainRD
        }
        $eligible = [decimal]0
        if ($cmDoses -eq 0) { $eligible += $RDC }
        if ($pnDoses -eq 0) { $eligible += $RDP }
        $reimbursement = $eligible * [decimal]0.72 * [decimal]0.25
        $sga = [decimal]$plan.SGA[$i] * [decimal]$a.Commercial
        $sgaAttr = [decimal]$plan.SX[$i] * [decimal]$a.Commercial
        $sbc = MinD 85 ([decimal]14 + [decimal]0.12 * ($RDH + $RDC + $RDP + $RDX + $sga))
        if ($p -eq 1) {
            $haeDoses *= $next
            $cmDoses *= $next
            $pnDoses *= $next
            $hc *= $next
            $cc *= $next
            $pc *= $next
            $license *= $next
            $reimbursement = $reimbursement * $next + [decimal]$Initial.CompCashQ4 * $clip
            $RDH *= $next
            $RDC *= $next
            $RDP *= $next
            $RDX = $RDX * $next + [decimal]$Initial.RDQ4 * $clip
            $sga = $sga * $next + [decimal]$Initial.SGAQ4 * $clip
            $sgaAttr *= $next
            $sbc = $sbc * $next + [decimal]$Initial.SBCQ4 * $clip
        }

        $haeCost = $haeDoses * [decimal]$HaeUnitCost[$i] * [decimal]$a.DoseCost + [decimal]0.035 * $hc
        $attrCost = ($cmDoses + $pnDoses) * [decimal]$AttrUnitCost[$i] * [decimal]$a.DoseCost + [decimal]0.035 * ($cc + $pc)
        if ($hc -gt 0) { $haeCost += [decimal]8 + [decimal]0.012 * $hc }
        if ($cc + $pc -gt 0) { $attrCost += (MinD 22 ([decimal]5 + [decimal]0.016 * ($cc + $pc))) }
        $commercialRD = [decimal]0
        if ($cc -gt 0) { $commercialRD += $RDC }
        if ($pc -gt 0) { $commercialRD += $RDP }
        $partner = [decimal]0.25 * (MaxD 0 ($cc + $pc - $attrCost - $commercialRD - $sgaAttr))
        $rd = $RDH + $RDC + $RDP + $RDX
        $sales = $hc + $cc + $pc + $license + $reimbursement + $oneTime
        $ebit = $sales - $haeCost - $attrCost - $partner - $rd - $sga
        $wcRate = [decimal]$WCIncomeRatio[$i]
        if ($isLean) { $wcRate = if ($ID -eq 'D') { [decimal]0.10 } else { [decimal]0.12 } }
        $wc = $wcRate * ($hc + $cc + $pc + $license) * [decimal]$a.WC
        if ($p -eq 1) {
            $wc -= [decimal]16
            if ($ID -in @('E','G')) { $wc -= [decimal]6 }
        }
        $capex = ([decimal]$CapRate[$i] * ($hc + $cc + $pc + $license) + [decimal]2.5) * [decimal]$a.Capex
        if ($p -eq 1) { $capex += [decimal]$Initial.CapexQ4 * $clip }
        $da = [decimal]0.22 * [decimal]$last.PPE + [decimal]0.10 * $capex
        $other = [decimal]$DepositFull[$i]
        if ($isLean) { $other = [decimal]$DepositLean[$i] }
        if ($ID -eq 'A') { $other *= [decimal]0.63 }
        $restricted = [decimal]$Initial.CashRestricted
        $lease = [decimal]$LeaseLiab[$i]
        $rou = $lease + [decimal]$LeaseNet[$i]
        if ($isLean) {
            $lease = [decimal]$LeaseLiabLean[$i]
            $rou = $lease + [decimal]$LeaseNetLean[$i]
            if ($p -ge 3) { $restricted = [decimal]7 }
        }
        if ($p -eq 6) {
            $preFade = @{
                Margin=$ebit / $sales; Capex=$capex / $sales
                DA=$da / $sales; WC=[decimal]$wc / $sales
            }
        }
        if ($Freeze -and $p -gt 6) {
            $ebit = $sales * $preFade.Margin
            $capex = $sales * $preFade.Capex
            $da = $sales * $preFade.DA
            $wc = $sales * $preFade.WC
        }

        $ppe = [decimal]$last.PPE + $capex - $da
        $wcInvest = $wc - [decimal]$last.WC
        $otherInvest = ($other + $rou + $restricted - $lease) -
            ([decimal]$last.Other + [decimal]$last.ROU + [decimal]$last.Restricted - [decimal]$last.Lease)
        $invest = $capex - $da + $wcInvest + $otherInvest
        $borrow = [decimal]0
        $fee = [decimal]0
        if ($p -eq 1) {
            $fee = [decimal]$Initial.FacilityFee
            if ($plan.H -and -not $NoBorrow) { $borrow = [decimal]$Initial.PreApprovalDraw }
        }
        if ($ID -eq 'D' -and $p -eq 2) { $borrow = -[decimal]$last.Debt; $fee = [decimal]5 }
        if ($p -eq 5 -and [decimal]$last.Debt -gt 0) { $fee = [decimal]0.0475 * [decimal]$last.Debt }
        # Incremental borrowing under a refinanced facility follows L once the original covenant horizon has passed.
        if ($p -gt 5) { $borrow = MaxD (-[decimal]$last.Debt) ($newDebtFraction * $invest) }
        $interest = [decimal]$last.Debt * [decimal]$a.Debtrate + $fee
        $pretax = $ebit - $interest
        $cashTax = Process-Tax $pretax $tax $false $p
        $ni = $pretax - $cashTax
        $fcf = $ni - $invest + $borrow
        $debt = [decimal]$last.Debt + $borrow
        $cash = [decimal]$last.Cash
        $equity += $ni - $fcf
        $assetsNet = $cash + $wc + $ppe + $rou + $other + $restricted - $lease
        if ((AbsD ($assetsNet - $debt - $equity)) -gt [decimal]0.000001) { throw "Balance sheet failed: $ID P$p" }
        $pv += $fcf / (Discount $Rate $p)
        $last = [pscustomobject]@{
            P=$p; HAE=$hc; CM=$cc; PN=$pc; Royalty=$license; Reimb=$reimbursement; Upfront=$oneTime; Sales=$sales
            HDoses=$haeDoses; CDoses=$cmDoses; PDoses=$pnDoses; RnD=$rd; RDH=$RDH; RDC=$RDC; RDP=$RDP; RDX=$RDX
            SGA=$sga; HCost=$haeCost; ACost=$attrCost; Partner=$partner; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$cashTax; NI=$ni; DA=$da; Capex=$capex; WCInv=$wcInvest; OtherInv=$otherInvest
            Borrow=$borrow; CF=$fcf; Cash=$cash; WC=$wc; PPE=$ppe; Other=$other; Restricted=$restricted
            ROU=$rou; Lease=$lease; Debt=$debt; Equity=$equity; FedNOL=$tax.Federal; StateNOL=$tax.State; Credits=$tax.Credits
        }
        $score.Add($last)
    }

    $termSales = $last.Sales * (1 + $g)
    $termEbit = $termSales * $last.Margin
    $termNopat = $termEbit * (1 - [decimal]$Initial.Fed - [decimal]$Initial.State)
    $termInterest = $last.Debt * [decimal]$a.Debtrate
    $termPretax = $termEbit - $termInterest
    $termTax = Process-Tax $termPretax $tax $true 11
    $termNI = $termPretax - $termTax
    $termInvest = $termNopat * $g / $R
    $termBorrow = $newDebtFraction * $termInvest
    $termCF = $termNI - $termInvest + $termBorrow
    $tv = $termCF / ($Rate - $g)

    # Finite tax attributes still available after P10 add only their subsequent cash savings.
    # Compute their exhaustion under the same steady state and never capitalize them in perpetuity.
    $extraPretax = $termPretax
    for ($period=11; $period -le 80; $period++) {
        if ($tax.Federal + $tax.State + $tax.Credits -le 0 -or $extraPretax -le 0) { break }
        $normalized = Process-Tax $extraPretax $tax $true $period
        $actual = Process-Tax $extraPretax $tax $false $period
        $pvTaxTail += ($normalized - $actual) / (Discount $Rate $period)
        $extraPretax *= 1 + $g
    }
    $pvTerminal = $tv / (Discount $Rate 10)
    $unfloored = ($pv + $pvTerminal + $opening.Excess + $pvTaxTail) / [decimal]$a.Dilution
    return [pscustomobject]@{
        ID=$ID; Rows=$score; R=$R; ReinvestRate=$g/$R; TermSales=$termSales; TermEBIT=$termEbit; TermNOPAT=$termNopat
        TermTax=$termTax; TermInterest=$termInterest; TermNI=$termNI; TermInv=$termInvest; TermDebt=$termBorrow
        TermCF=$termCF; TV=$tv; PVTerminal=$pvTerminal; PVPeriods=$pv; PVTailTax=$pvTaxTail; Excess=$opening.Excess
        Unfloored=$unfloored; Value=(MaxD 0 $unfloored)
    }
}

function Get-Portfolio($a, [decimal]$Rate, [bool]$NoBorrow=$false, [bool]$Freeze=$false) {
    $outs = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $Prob.Keys) {
        $row = Get-Outcome $id $a $Rate $NoBorrow $Freeze
        $outs.Add($id, $row)
        $weighted += [decimal]$Prob[$id] * $row.Value
    }
    return @{ Weighted=$weighted; Outcomes=$outs }
}

function Format-N([decimal]$Number) { return $Number.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture) }
function Output-Numbers($Row, $Keys) {
    return (($Keys | ForEach-Object { Format-N $Row.$_ }) -join ' | ')
}

$baseInputs = Clone-Assumptions
if ($SetName) {
    if (-not $baseInputs.ContainsKey($SetName)) { throw "Unknown assumption: $SetName" }
    $baseInputs[$SetName] = $SetValue
}
$base = Get-Portfolio $baseInputs $rf
if ($Mode -eq 'Rank') {
    $rank = foreach ($name in $Ranges.Keys) {
        $assumed = $baseInputs[$name]
        $baseInputs[$name] = [decimal]$Ranges[$name][0]
        $low = (Get-Portfolio $baseInputs $rf).Weighted
        $baseInputs[$name] = [decimal]$Ranges[$name][1]
        $high = (Get-Portfolio $baseInputs $rf).Weighted
        $baseInputs[$name] = $assumed
        [pscustomobject]@{Name=$name; Base=$assumed; Low=$Ranges[$name][0]; High=$Ranges[$name][1]
            VLow=[decimal]::Round($low, 5); VHigh=[decimal]::Round($high, 5); Spread=(AbsD ($high - $low))}
    }
    $rank | Sort-Object Spread -Descending | Format-Table -AutoSize
    "Weighted: $($base.Weighted)"
    return
}

$start = Opening $baseInputs
"r=$rf L=$L IC=$icSep | Dec cash = $($start.Liquid) | Q4 burn through Dec16 = $($start.Bridge) | Excess = $($start.Excess)"
"Weighted: $($base.Weighted)"
$lower = Get-Portfolio $baseInputs ($rf - [decimal]0.01)
$upper = Get-Portfolio $baseInputs ($rf + [decimal]0.01)
$unborrowed = Get-Portfolio $baseInputs $rf $true
$frozen = Get-Portfolio $baseInputs $rf $false $true
'| ID | P | Value | Unfloored | -100bp | +100bp | No borrow | P6 ratios |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $Prob.Keys) {
    "| $id | $($Prob[$id]) | $(Format-N $base.Outcomes[$id].Value) | $(Format-N $base.Outcomes[$id].Unfloored) | $(Format-N $lower.Outcomes[$id].Value) | $(Format-N $upper.Outcomes[$id].Value) | $(Format-N $unborrowed.Outcomes[$id].Value) | $(Format-N $frozen.Outcomes[$id].Value) |"
}
if ($Mode -eq 'Base') { return }
foreach ($id in $Prob.Keys) {
    $result = $base.Outcomes[$id]
    "## $id $($Names[$id])"
    if ($id -in @('F','H')) {
        "Distributable assets $(Format-N $result.Gross) less claims $(Format-N $result.Claims) = $(Format-N $result.Recovery)."
        continue
    }
    "PV periods / PV terminal / PV finite tax / excess / equity per share: $(Output-Numbers $result @('PVPeriods','PVTerminal','PVTailTax','Excess','Value'))"
    "Terminal: sales | EBIT | NOPAT | interest | tax | NI | reinvestment | debt | owner CF | TV"
    Output-Numbers $result @('TermSales','TermEBIT','TermNOPAT','TermInterest','TermTax','TermNI','TermInv','TermDebt','TermCF','TV')
    "R = $($result.R); g/R = $($result.ReinvestRate)"
    foreach ($keys in @(
        @('HAE','CM','PN','Royalty','Reimb','Upfront','Sales','HCost','ACost','Partner','RnD','SGA','SBC','EBIT','Margin'),
        @('Interest','Tax','NI','DA','Capex','WCInv','OtherInv','Borrow','CF'),
        @('Cash','WC','PPE','ROU','Lease','Other','Restricted','Debt','Equity','FedNOL','StateNOL','Credits')
    )) {
        ''
        '| P | ' + ($keys -join ' | ') + ' |'
        '|---|' + ('---:|' * $keys.Count)
        foreach ($row in $result.Rows) {
            "| $($row.P) | $(Output-Numbers $row $keys) |"
        }
    }
}
