param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Use Part 2's primitive capacity, utilization, pricing, spending and timing inputs only.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '03-refute-debt.ps1')
$asOf = [datetime]'2026-12-16'
$quarterStart = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$remaining = [decimal]($yearEnd - $asOf).Days / ($yearEnd - $quarterStart).Days
$calendarFraction = [decimal]($asOf.AddYears(1) - $yearEnd).Days / 365
$rate = [decimal]0.0484 + [decimal]0.0462
$g = [decimal]0.03
$taxRate = [decimal]0.245
$shareCount = ([decimal]259597352 + 33305053 + 21065936 + 5493478 + 6735333) / 1000000000
$leaseNet = [decimal]2.1343 - [decimal]1.8815
$workingAssets = [decimal]13.1604 - [decimal]7.4256 + [decimal]1.7765 + $leaseNet
$dayToDayLiabilities = [decimal]0.1463 + [decimal]0.0574 + [decimal]0.0547 + [decimal]0.0684 + [decimal]0.0089 + [decimal]0.0055
$septFixed = [decimal]19.3419 + [decimal]0.0819 + [decimal]0.6057 - [decimal]0.3836
$septWorking = $workingAssets + [decimal]2.50 - $dayToDayLiabilities - [decimal]9.4092
$debtShare = ([decimal]0.1875 + [decimal]14.0033) / ($septFixed + $septWorking)
$q4Sales = [decimal]3.05 - [decimal]1.9621
$q4Capex = [decimal]27 - [decimal]15.4307
$openingCash = [decimal]7.4256 + [decimal]0.10 + [decimal]5.10 + [decimal]2.50 - $q4Capex * (1 - $remaining) - [decimal]0.350 - [decimal]0.2306 - [decimal]0.045 - [decimal]0.050
$excess = $openingCash - [decimal]2.50 + [decimal]1.25 - [decimal]0.1771 - [decimal]0.0498
$fixedStart = $septFixed + $q4Capex * (1 - $remaining) - [decimal]0.48 + [decimal]0.05
$workingStart = $septWorking + [decimal]0.350 + [decimal]0.2306 - [decimal]5.10
$legacyAtStart = (Get-LegacyDebt $asOf $asOf 0).Opening
$otherOpeningDebt = [decimal]0.7518 + [decimal]0.028 + [decimal]2.5 - [decimal]0.045
$correctDebt = $legacyAtStart + $otherOpeningDebt
$priorDebt = [decimal]16.506 + [decimal]2.50 - [decimal]0.045 + [decimal]0.04
$bridgeStart = [datetime]'2026-10-17'
$bridgeMaturity = [datetime]'2027-10-16'
$bridgeDraw = [decimal]2.50
$baseSofrProxy = [decimal]0.0420 # New York Fed overnight SOFR, December 15, as a term reset proxy
$termRate = [decimal]0.064 # Note 6 swap fixed at 3.9% plus Note 12 margin of 2.5%
$termMaturity = [datetime]'2030-10-15'
$termStartBalance = [decimal]0.7518 - [decimal]0.045
$termAnnualAmortization = [decimal]0.160 # Rounded proxy from Note 12 current carrying portion
$recovery = [decimal]1.7 + [decimal]1.8 + [decimal]9.2 + [decimal]2.3 + [decimal]1.1
$nonDebtClaims = [decimal]2.4 + [decimal]2.8 + [decimal]1 + [decimal]0.1771 + [decimal]0.0498

function Bound([decimal]$x) { return [math]::Min([decimal]1,[math]::Max([decimal]0,$x)) }
function Close-Enough([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt [decimal]0.00000001) { throw "$label`: $actual versus $expected" }
}

function Build-Plan([string]$Id) {
    $case = $Cases[$Id]
    for ($n=0; $n -lt $case.Dedicated.Count; $n++) {
        $p = $n + 1
        [decimal]$weight = 1
        [decimal]$stubRevenue = 0
        if ($n -eq 0) { $weight = $calendarFraction; $stubRevenue = $q4Sales * $remaining }
        [decimal]$dedMW = $case.Dedicated[$n]
        [decimal]$merchMW = $case.Merchant[$n]
        $mw = $dedMW + $merchMW
        [decimal]$partnerMW = $case.Partners[$n]
        [decimal]$previousPartner = 30
        if ($n -gt 0) { $previousPartner = $case.Partners[$n-1] }
        [decimal]$priceLevel = 1
        if ($Id -eq 'F') { $priceLevel = $SecularPriceFactors[$n] }
        [decimal]$used = $case.Util
        if ($n -eq 0) { $used = [math]::Min($used,[decimal]0.74) }
        if ($Id -eq 'D' -and $p -le 3) { $used -= [decimal]0.04 }
        $ded = $weight * $dedMW * $DedicatedRates[$n] * $priceLevel / 1000 + $stubRevenue * [decimal]0.79
        $merchant = $weight * $merchMW * 520 * 8760 * $used * $MerchantRates[$n] * $priceLevel / 1000000000 + $stubRevenue * [decimal]0.172
        $managed = $weight * $mw * [decimal]$case.TokenIntensity * (Bound ([decimal]$p / 5)) * [decimal]0.00076 + $stubRevenue * [decimal]0.019
        $partner = $weight * ($partnerMW * [decimal]1.75 * $priceLevel + [math]::Max([decimal]0,($partnerMW-$previousPartner)) * [decimal]1.5) / 1000 + $stubRevenue * [decimal]0.006
        $car = $weight * (([decimal]0.80 + [decimal]0.42 * $p) * [decimal]3.70 + ([decimal]2.8 + [decimal]1.6 * $p) * [decimal]0.95) / 1000 + $stubRevenue * [decimal]0.003
        $training = $weight * ((11400 + 360 * $p) * [decimal]0.0000033 + [decimal]0.0035) + $stubRevenue * [decimal]0.010
        $cloud = $ded + $merchant + $managed + $partner
        $sales = $cloud + $car + $training
        $site = $weight * $mw * ([decimal]4 + [decimal]$case.FacilityPenalty + [decimal]0.4 * $merchMW / $mw) / 1000 + $stubRevenue * [decimal]0.23
        $reuse = [decimal]0
        if ($Id -eq 'F') { $reuse = Bound (([decimal]$p - 4) / 5); $site -= $weight * $mw * [decimal]0.00055 * $reuse }
        $idleDA = [decimal]0
        if ($n -eq 0) {
            $site += [decimal]0.65; $idleDA += [decimal]1.60
            if ($Id -eq 'D') { $site -= [decimal]0.35; $idleDA -= [decimal]0.55 }
        }
        $overhead = [decimal]0.154 - [decimal]0.032 * (Bound ([decimal]$n / 6))
        $sharePay = [decimal]0.035 - [decimal]0.012 * (Bound ([decimal]$n / 8))
        if ($Id -eq 'B') { $overhead += [decimal]0.021; $sharePay += [decimal]0.006 }
        if ($Id -in @('D','F')) { $overhead += [decimal]0.009 }
        $sbc = $cloud * $sharePay + [decimal]0.004
        [decimal]$exit = 0
        if ($n -lt $case.ExitCost.Count) { $exit = $case.ExitCost[$n] }
        $idleDA += $exit * [decimal]0.75
        $cost = $weight * $mw * 8760 * [decimal]0.93 * 78 / 1000000000 + $stubRevenue * [decimal]0.04 + $site + $managed * [decimal]0.30 + $partner * [decimal]0.27 + $cloud * $overhead + $car * [decimal]0.70 + $training * [decimal]0.76 + [decimal]0.135 - [math]::Min([decimal]0.13,[decimal]0.012*$n) + $exit
        [decimal]$vintage = 0
        foreach ($lag in 0..4) { $vintage += (5-$lag) * $VintageCostFactors[[math]::Max(0,$n-$lag)] }
        $amortization = [decimal[]](.0321,.0196,.0091,.0020,.0006)
        $da = $weight * $mw * ([decimal]0.006 * ($vintage / 15) * (1 - [decimal]0.20 * $reuse) + [decimal]0.00062) + $stubRevenue * [decimal]0.40 + $managed * [decimal]0.018 + $idleDA
        if ($n -lt $amortization.Count) { $da += $amortization[$n] }
        $other = [decimal]0.13 * (1 - (Bound ([decimal]$n / 5))) + $managed * [decimal]0.012 + $car * [decimal]0.06
        if ($n -eq 0) { $other += [decimal]0.34 }
        $fade = Bound (([decimal]$p - $case.Dedicated.Count + 3) / 3)
        $advances = (1-$fade)*[decimal]$case.Advances[$n] + $fade*[decimal]0.25*$sales
        $working = [math]::Max([decimal]1.2,([decimal]2.5+($sales-12)*[decimal]0.028)) + $sales*[math]::Max([decimal]0.145,([decimal]0.4-[decimal]0.0425*$n)) + $sales*[decimal]0.13 + [decimal]0.90*(1-(Bound ([decimal]$n/5))) - $advances
        $repl = $da*[decimal]0.96-$exit*[decimal]0.85
        if ($Id -eq 'F' -and $p -in 3..7) { $repl *= [decimal]0.67 }
        $capex = $repl
        if ($n -lt $case.SupplementalCapex.Count) { $capex += [decimal]$case.SupplementalCapex[$n] }
        if ($p -lt $case.Dedicated.Count) { $capex += [math]::Max([decimal]0,([decimal]$case.Dedicated[$p]+$case.Merchant[$p]-$mw))*[decimal]0.034*[decimal]$case.CapacityCost*$VintageCostFactors[$n] }
        $capex = [math]::Max([decimal]0.15,$capex)
        if ($n -eq 0) { $capex = [decimal]$case.Fiscal2027Capex*$calendarFraction+$q4Capex*$remaining }
        $requestedSale = 0
        if ($case.ContainsKey('BookSales')) { $requestedSale = $case.BookSales[$n] }
        [pscustomobject]@{ P=$p; Revenue=$sales; DA=$da; CashOpex=$cost; SBC=$sbc; Capex=$capex; Other=$other; WC=$working; Fade=$fade; MW=$mw; Sale=$requestedSale; Dedicated=$ded; Merchant=$merchant; Managed=$managed; Partner=$partner; Avride=$car; TripleTen=$training }
    }
}

$plans = @{}
foreach ($id in $Cases.Keys) { $plans[$id] = @(Build-Plan $id) }

function Value-Plan([string]$Id,[decimal]$Discount,[string]$Mode,[bool]$DebtFix,[bool]$SaleFix,[bool]$FacilityRates) {
    [decimal]$debt = $priorDebt
    if ($DebtFix) { $debt = $correctDebt }
    if ($Id -eq 'E') {
        if ($DebtFix) { $debt += (Get-LegacyDebt $asOf ($asOf.AddYears(2)) 0).Accretion }
        $raw = ($recovery-$debt-$nonDebtClaims)/(1+$Discount)/(1+$Discount)/$shareCount
        return [pscustomobject]@{ Raw=$raw; Value=[math]::Max([decimal]0,$raw); Claims=$debt+$nonDebtClaims }
    }
    $case = $Cases[$Id]
    $yearPlan = $plans[$Id]
    $rows = [System.Collections.Generic.List[object]]::new()
    $fixed = $fixedStart; $wc = $workingStart; $eq = $fixed + $wc - $debt
    $nol = [decimal]0.45; $df = [decimal]1; $pv = [decimal]0
    $refi = [decimal]0
    foreach ($line in $yearPlan) {
        $p = $line.P; $n = $p-1; $v = $line.Revenue
        [decimal]$ebit = $v-$line.CashOpex-$line.SBC-$line.DA
        $da = $line.DA; $capex = $line.Capex; $endingWC = $line.WC
        $growth = [decimal]0
        if ($p -gt 1) { $growth = $v/$yearPlan[$n-1].Revenue-1 }
        if ($line.Fade -gt 0) {
            $investmentTarget = [math]::Max($g,$growth)/$Discount * [math]::Max([decimal]0,$ebit) * (1-$taxRate)
            $steadyCapex = [math]::Max([decimal]0,($da+$investmentTarget-($endingWC-$wc)-$line.Other))
            $capex = (1-$line.Fade)*$capex+$line.Fade*$steadyCapex
        }
        $saleBasis = $fixed+$capex-$da+$line.Other-$line.MW*[decimal]0.012
        if ($Mode -eq 'Frozen' -and $p -gt $case.Prefade) {
            $anchor = $rows[$case.Prefade-1]
            $scale = $v/$anchor.Revenue
            $da = $scale*$anchor.DA; $capex = $scale*$anchor.Capex; $endingWC = $scale*$anchor.WC; $ebit = $scale*$anchor.EBIT
            if ($SaleFix) { $saleBasis = $fixed+$capex-$da+$line.Other-$line.MW*[decimal]0.012 }
        }
        $sold = [math]::Min([decimal]$line.Sale,[math]::Max([decimal]0,$saleBasis))
        $proceeds = $sold*[decimal]$case.SaleRecovery
        $deltaWC = $endingWC-$wc
        $investmentGross = $capex-$da+$deltaWC+$line.Other
        $cashBorrow = $debtShare*$investmentGross-$proceeds
        if ($Mode -eq 'NoBorrow') { $cashBorrow = [math]::Min([decimal]0,$cashBorrow) }
        $refi = [decimal]0.047+([decimal]0.065-[decimal]0.047)*(Bound ([decimal]$n/4))
        $cashInterest = $debt*$refi
        [decimal]$accretion = 0; [decimal]$refinanced = 0; [decimal]$floor = 0
        if ($DebtFix) {
            $legacy = Get-LegacyDebt ($asOf.AddYears($n)) ($asOf.AddYears($p)) $refi
            $cashInterest = ($debt-$legacy.Opening)*$refi+$legacy.Coupons+$legacy.RolloverInterest
            $accretion = $legacy.Accretion; $floor = $legacy.Ending; $refinanced = $legacy.Refinanced
            if ($FacilityRates) {
                $start = $asOf.AddYears($n); $end = $asOf.AddYears($p)
                if ($start -lt $termMaturity) {
                    $termNotional = [math]::Min(($debt-$legacy.Opening),[math]::Max([decimal]0,($termStartBalance-$termAnnualAmortization*$n)))
                    $termTime = Bound ([decimal]($termMaturity-$start).Days/($end-$start).Days)
                    $cashInterest += $termNotional*($termRate-$refi)*$termTime
                }
                if ($p -eq 1) {
                    for ($step=0; $step -le 3; $step++) {
                        $startStep = $bridgeStart.AddDays(90*$step); $endStep = $bridgeStart.AddDays(90*($step+1))
                        if ($step -eq 3) { $endStep = $bridgeMaturity }
                        if ($startStep -lt $start) { $startStep = $start }
                        if ($endStep -le $startStep) { continue }
                        $cashInterest += $bridgeDraw*($baseSofrProxy+[decimal]0.0275+[decimal]0.0025*$step-$refi)*[decimal]($endStep-$startStep).Days/($end-$start).Days
                    }
                }
            }
        }
        $cashBorrow = [math]::Max($cashBorrow,($floor-$debt-$accretion))
        $interest = $cashInterest+$accretion
        $pretax = $ebit-$interest
        $available = [math]::Max([decimal]0,$pretax)
        $use = [math]::Min($nol,($available*[decimal]0.5))
        $nol = $nol-$use+[math]::Max([decimal]0,(-$pretax))*[decimal]0.5
        $tax = [math]::Max(($v*[decimal]0.0018),(($available-$use)*$taxRate))
        $ni = $pretax-$tax
        $ocf = $ni-$investmentGross+$proceeds+$cashBorrow+$accretion
        $df *= 1+$Discount
        $pv += $ocf/$df
        $debt += $cashBorrow+$accretion
        $fixed += $capex-$da+$line.Other-$sold
        $wc = $endingWC
        $eq += $ni-$ocf-($sold-$proceeds)
        Close-Enough ($fixed+$wc) ($debt+$eq) "$Id P$p operating balance sheet"
        if ($fixed -lt 0 -or $debt -lt 0) { throw "$Id P$p negative fixed assets or debt" }
        $rows.Add([pscustomobject]@{ ID=$Id; P=$p; Revenue=$v; Growth=$growth; EBIT=$ebit; SBC=$line.SBC; Interest=$interest; CashInterest=$cashInterest; Accretion=$accretion; RolledPrincipal=$refinanced; Tax=$tax; NI=$ni; DA=$da; Capex=$capex; WC=$wc; DeltaWC=$deltaWC; Other=$line.Other-$proceeds; Sold=$sold; Proceeds=$proceeds; Borrow=$cashBorrow; OwnerCF=$ocf; Fixed=$fixed; Debt=$debt; Equity=$eq; Factor=$df; PVOwner=$ocf/$df })
    }
    $last = $rows[-1]; $factor = 1+$g
    $terminalEbit = $last.EBIT*$factor
    $nopat = $terminalEbit*(1-$taxRate)
    $terminalInterest = $debt*$refi
    $termTax = [math]::Max([decimal]0,($terminalEbit-$terminalInterest))*$taxRate
    $termNI = $terminalEbit-$terminalInterest-$termTax
    $terminalDA = $last.DA*$factor; $termWC = $last.WC*$g; $termOther = $last.Other*$factor
    $requiredCapital = ($g/$Discount)*$nopat
    $termCapex = $requiredCapital+$terminalDA-$termWC-$termOther
    if ($Mode -eq 'Frozen') { $termCapex = $last.Capex*$factor }
    $termNet = $termCapex-$terminalDA+$termWC+$termOther
    if ($Mode -ne 'Frozen') { Close-Enough $termNet $requiredCapital "$Id growth / R" }
    $termBorrow = $termNet*$debtShare
    if ($Mode -eq 'NoBorrow') { $termBorrow = 0 }
    $termOCF = $termNI-$termNet+$termBorrow
    $tv = $termOCF/($Discount-$g)
    $raw = ($pv+$tv/$df+$excess)/$shareCount
    return [pscustomobject]@{ Raw=$raw; Value=[math]::Max([decimal]0,$raw); PV=$pv; TV=$tv; PVTV=$tv/$df; TerminalInterest=$terminalInterest; NOPAT=$nopat; TerminalNI=$termNI; TerminalInvest=$termNet; TerminalBorrow=$termBorrow; TerminalOCF=$termOCF; Rows=$rows }
}

Close-Enough ([decimal]1.10*[decimal]1.10) ([decimal]1.21) 'Discount-factor known check'
Close-Enough $shareCount ([decimal]0.326197152) 'Shares'
Close-Enough ($septFixed+$septWorking) ([decimal]20.1596) 'Filed opening operating invested capital'
Close-Enough (([decimal]0.35+[decimal]0.20+[decimal]0.20+[decimal]0.10+[decimal]0.05+[decimal]0.10)) 1 'Probabilities'
$research = @{ A=@(30,46); B=@(45,75); C=@(18,16); D=@(8,10); F=@(12,10) }
$values = @(foreach ($id in $Probabilities.Keys) {
    $original = Value-Plan $id $rate Base $false $false
    $notesOnly = Value-Plan $id $rate Base $true $true $false
    $base = Value-Plan $id $rate Base $true $true $true
    $down = Value-Plan $id ($rate-[decimal]0.01) Base $true $true $true
    $up = Value-Plan $id ($rate+[decimal]0.01) Base $true $true $true
    $zero = Value-Plan $id $rate NoBorrow $true $true $true
    $oldFrozen = Value-Plan $id $rate Frozen $false $false
    $preFixFrozen = Value-Plan $id $rate Frozen $true $false $true
    $frozen = Value-Plan $id $rate Frozen $true $true $true
    $p5 = $null; $p10 = $null; $fy27 = $null
    if ($id -ne 'E') {
        $p5 = $base.Rows[4].Revenue; $p10 = $base.Rows[9].Revenue
        $fy27 = ($base.Rows[0].Revenue-$q4Sales*$remaining)/$calendarFraction
        if ([math]::Abs($p5/$research[$id][0]-1) -gt 0.25 -or [math]::Abs($p10/$research[$id][1]-1) -gt 0.25) { throw "$id research sizing mismatch" }
        if ($Export) { $base.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv") -NoTypeInformation }
    }
    [pscustomobject]@{ ID=$id; Probability=$Probabilities[$id]; OldRaw=$original.Raw; Rebuilt=$original.Value; NotesOnly=$notesOnly.Value; NotesOnlyRaw=$notesOnly.Raw; Raw=$base.Raw; Value=$base.Value; Down=$down.Value; Up=$up.Value; NoBorrow=$zero.Value; Frozen=$frozen.Value; OriginalFrozen=$oldFrozen.Value; PreFixFrozen=$preFixFrozen.Value; PreFixFrozenRaw=$preFixFrozen.Raw; FrozenRaw=$frozen.Raw; FY27=$fy27; P5=$p5; P10=$p10; PVYears=$base.PV; PVTV=$base.PVTV; TV=$base.TV; TerminalInterest=$base.TerminalInterest; TerminalNI=$base.TerminalNI; NOPAT=$base.NOPAT; TerminalInvestment=$base.TerminalInvest; TerminalBorrow=$base.TerminalBorrow; TerminalOwnerCF=$base.TerminalOCF; RecoveryClaims=$base.Claims }
})
# The prior schedules are comparison outputs accessed after all runs finish.
$published = Import-Csv (Join-Path $PSScriptRoot '02-model-valuations.csv')
[decimal]$weightedOld = 0; [decimal]$weightedNotesOnly = 0; [decimal]$weightedNew = 0; [decimal]$weightedPrinted = 0
foreach ($item in $values) {
    $ref = $published | Where-Object ID -eq $item.ID
    Close-Enough $item.OldRaw ([decimal]$ref.Raw) ($item.ID + ' original raw model')
    Close-Enough $item.OriginalFrozen ([decimal]$ref.Frozen) ($item.ID + ' original frozen')
    $weightedOld += $item.Probability*$item.Rebuilt
    $weightedNotesOnly += $item.Probability*$item.NotesOnly
    $weightedNew += $item.Probability*$item.Value
    $weightedPrinted += $item.Probability*[decimal]::Round($item.Value,2)
}
if ([decimal]::Round($weightedNew,2) -ne [decimal]::Round($weightedPrinted,2)) { throw 'Rounded weighted value differs' }
$values | Select-Object ID,Probability,Rebuilt,Value,Raw,Down,Up,NoBorrow,Frozen | Format-Table -AutoSize
'Legacy start {0:N6}, other start {1:N6}, new total {2:N6}, old total {3:N6}, L {4:P6}, cash {5:N6}, excess {6:N6}' -f $legacyAtStart,$otherOpeningDebt,$correctDebt,$priorDebt,$debtShare,$openingCash,$excess
'Weighted original {0:N6}, corrected {1:N6}, from printed {2:N6}, difference {3:N6}' -f $weightedOld,$weightedNew,$weightedPrinted,($weightedNew-$weightedOld)
'Findings effects: notes {0:+0.000000;-0.000000;0}, facilities {1:+0.000000;-0.000000;0}' -f ($weightedNotesOnly-$weightedOld),($weightedNew-$weightedNotesOnly)
if ($Export) { $values | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv') -NoTypeInformation }
