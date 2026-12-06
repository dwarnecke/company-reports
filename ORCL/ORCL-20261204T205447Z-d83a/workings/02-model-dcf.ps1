param([switch]$PreResearch, [switch]$WriteTables)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$discountRate = $treasury + $erp
$shares = [decimal]3.1798225035
$probabilities = [ordered]@{ A = [decimal]0.25; B = [decimal]0.45; C = [decimal]0.20; D = [decimal]0.07; E = [decimal]0.03 }
$researchSize = @{ A = 260,425; B = 205,280; C = 115,160; D = 175,210 }

# USD billions. Op leases stay as operating rent. Financing advances are debt.
$aug = @{
    Cash = [decimal]37.077; Assets = [decimal]303.259; Equity = [decimal]67.196
    Borrowing = [decimal]125.337; FinanceLease = [decimal]9.185; Advance = [decimal]15.955
    Pension = [decimal]0.256; NetPpe = [decimal]127.845; Cip = [decimal]48.546
    Receivables = [decimal]11.394; Prepaids = [decimal]7.159; Restricted = [decimal]2.565
    Payables = [decimal]11.063; Compensation = [decimal]1.760; Deferred = [decimal]14.686
    Intangibles = [decimal]3.027; Nonmarketable = [decimal]2.4; OpRuo = [decimal]33.967
    OpLease = [decimal]34.621; Minority = [decimal]0.424
}
$bridge = @{
    BondFace = [decimal]10; NetBond = [decimal]9.95; NetEquity = [decimal]9.9
    OperatingCash = [decimal]13; AdvanceCash = [decimal]5; CashCapex = [decimal]30
    Dividends = [decimal]1.6; DandA = [decimal]3.6; CipGrowth = [decimal]8
    MinCash = [decimal]8; TrappedReserve = [decimal]3; SeparateInvestments = [decimal]0
}
$lastRevenue = [decimal]71.776
$lastOci = [decimal]22.142
$ttmPreferredDividend = [decimal]0.325
$remainingPreferredYears = [decimal][int](([datetime]'2029-01-15' - $valuationDate).Days) / [decimal]365
$fundedDebtAugust = $aug.Borrowing + $aug.FinanceLease + $aug.Advance + $aug.Pension
$investedAugust = $fundedDebtAugust + $aug.Equity - ($aug.Cash - $bridge.MinCash - $bridge.TrappedReserve)
$debtShare = $fundedDebtAugust / $investedAugust
$openingDebt = $fundedDebtAugust + $bridge.BondFace + $bridge.AdvanceCash
$openingCash = $aug.Cash + $bridge.NetBond + $bridge.NetEquity + $bridge.OperatingCash + $bridge.AdvanceCash - $bridge.CashCapex - $bridge.Dividends
$excess = $openingCash - $bridge.MinCash - $bridge.TrappedReserve + $bridge.SeparateInvestments
$openingPpe = $aug.NetPpe + $bridge.CashCapex - ($bridge.DandA - [decimal]0.2)
$openingCip = $aug.Cip + $bridge.CipGrowth
# Adjust the current deferred balance for an estimated $5B current financing component.
$openingNwc = $aug.Receivables + $aug.Prepaids - $aug.Restricted - $aug.Payables - $aug.Compensation - ($aug.Deferred - [decimal]5)
$openingIntangibles = $aug.Intangibles - [decimal]0.2
$fixedOpAssets = $investedAugust - ($aug.NetPpe + $openingNwc + $aug.Intangibles + $bridge.MinCash)
$openingIc = $openingPpe + $openingNwc + $openingIntangibles + $bridge.MinCash + $fixedOpAssets

# Columns are OCI, SaaS, software support, licenses, hardware and services.
# Estimates for Dec 2026 quarter through Dec 2027 quarter. FY27 Q1 is filed.
$stubQuarters = @(
    @{ Name='FY27 Q3'; Days=90; Included=86; Sales=[decimal[]](10.75,4.45,4.8,.8,.82,1.45) }
    @{ Name='FY27 Q4'; Days=92; Included=92; Sales=[decimal[]](13.9,4.65,4.9,1.6,.95,1.64) }
    @{ Name='FY28 Q1'; Days=92; Included=92; Sales=[decimal[]](16.3,4.8,4.8,.67,.82,1.47) }
    @{ Name='FY28 Q2'; Days=91; Included=91; Sales=[decimal[]](21.3,5,4.8,.76,.87,1.53) }
    @{ Name='FY28 Q3'; Days=91; Included=4; Sales=[decimal[]](25,5.2,4.75,.85,.93,1.55) }
)
$fy27Q1 = [decimal]19.345
$fy27Q2 = [decimal]21.2
$stubSales = [decimal[]](0,0,0,0,0,0)
foreach ($q in $stubQuarters) {
    for ($j=0; $j -lt $stubSales.Count; $j++) {
        $stubSales[$j] += $q.Sales[$j] * $q.Included / $q.Days
    }
}

# A billable equivalent GW is a model capacity unit, not a disclosed count.
# Rates reflect mix, acceptance and utilization for available merchant capacity.
$anchorPrice = [decimal[]](12.5,12.2,12,11.8,11.6,11.45,11.3,11.15,11,10.9)
$merchantPrice = [decimal[]](8.2,8,7.85,7.65,7.5,7.4,7.3,7.2,7.1,7.05)
$unitPriceGrowth = [decimal[]](.028,.025,0,.02,.025)
$origin = @{
    A = @{ Anchor=[decimal[]](0,5.8,8.4,10,10.6,11.6,12.3,13.3,14.4,15.2); Merch=[decimal[]](0,3.8,4.9,6.2,7.4,9.1,10.5,12.9,14.15,15); Db=[decimal[]](0,12,15,20,24,31,39,49,56,61); Other1=1; Oci1=1.02; Mix=.68
      SaaS=[decimal[]](0,.14,.16,.16,.145,.10,.085,.07,.058,.049); Support=[decimal[]](0,.005,-.005,-.01,0,.012,.018,.021,.025,.03); Other=[decimal[]](.03,.065,.055)
      OciCash=[decimal[]](.198,.213,.223,.229,.24,.232,.227,.224,.222,.222); Rent=[decimal[]](7.8,13.8,19.2,23,25,25,26,28,29.2,30.2)
      Cap=[decimal[]](118,110,91,77,0,0,0,0,0,0); Funds=[decimal[]](25,24,19,15,16,16,17,18,19,20); Spread=[decimal[]](.051,.055,.059,.063,.064,.064,.064,.063,.062,.062); Cycle=.447; GrowthCapital=1.35; RNote=.14
    }
    B = @{ Anchor=[decimal[]](0,5.5,7.8,9.3,10,10.6,10.9,11.4,11.8,12.15); Merch=[decimal[]](0,2.8,3.15,3.75,4.1,4.8,5.8,6.55,7.2,7.7); Db=[decimal[]](0,8,9.5,10.5,12,14,15,17,18.8,20); Other1=1; Oci1=1; Mix=.68
      SaaS=[decimal[]](0,.13,.13,.125,.113,.086,.077,.065,.056,.047); Support=[decimal[]](0,-.008,-.01,-.011,-.008,0,.008,.011,.017,.024); Other=[decimal[]](.012,.045,.035)
      OciCash=[decimal[]](.205,.227,.237,.247,.261,.258,.255,.254,.253,.253); Rent=[decimal[]](7.8,13.8,19,21.5,22.4,22.3,22.7,23.3,24.0,24.6)
      Cap=[decimal[]](113,100,78,64,0,0,0,0,0,0); Funds=[decimal[]](23,20,15,12,13,13,14,15,16,17); Spread=[decimal[]](.051,.057,.062,.066,.069,.069,.069,.068,.068,.068); Cycle=.533; GrowthCapital=1.18; RNote=.14
    }
    C = @{ Anchor=[decimal[]](0,3.15,2.95,3.22,3.45,3.76,4.0,4.35,4.68,4.9); Merch=[decimal[]](0,1.95,2.1,2.32,2.6,2.86,3.13,3.39,3.67,3.85); Db=[decimal[]](0,6,6.5,7,7,7.7,8.4,9,9.7,10.2); Other1=.99; Oci1=.88; Mix=.68
      SaaS=[decimal[]](0,.085,.08,.075,.077,.074,.067,.06,.052,.048); Support=[decimal[]](0,-.015,-.01,-.005,0,.004,.008,.011,.015,.02); Other=[decimal[]](0,.027,.022)
      OciCash=[decimal[]](.24,.29,.316,.323,.325,.304,.29,.283,.279,.278); Rent=[decimal[]](8.0,12.5,14.9,15.3,15.4,15.3,15.6,16.1,16.6,17)
      Cap=[decimal[]](86,49,30,32,0,0,0,0,0,0); Funds=[decimal[]](14,7,2,3,5,7,8,9,10,11); Spread=[decimal[]](.052,.063,.073,.081,.083,.081,.078,.076,.074,.073); Cycle=.74; GrowthCapital=.94; RNote=.14
    }
    D = @{ Anchor=[decimal[]](0,5.5,7.8,9.3,10,10.3,10.6,10.8,11,11.23); Merch=[decimal[]](0,2.8,3.13,3.66,4.1,4.75,5.51,6.15,6.77,7.22); Db=[decimal[]](0,7.8,8,8,8,8.3,8.7,9,9.35,9.7); Other1=.975; Oci1=.994; Mix=.68
      SaaS=[decimal[]](0,.021,.009,-.01,-.012,.008,.019,.025,.032,.038); Support=[decimal[]](0,-.095,-.12,-.15,-.15,-.126,-.10,-.077,-.063,-.04); Other=[decimal[]](-.07,-.027,-.017)
      OciCash=[decimal[]](.211,.234,.25,.256,.271,.265,.26,.257,.256,.256); Rent=[decimal[]](7.8,13.8,19,21.5,22.4,22.3,22.7,23.1,23.7,24.1)
      Cap=[decimal[]](108,94,73,57,0,0,0,0,0,0); Funds=[decimal[]](21,17,12,8,9,10,11,12,13,14); Spread=[decimal[]](.052,.06,.066,.072,.075,.076,.075,.074,.073,.073); Cycle=.533; GrowthCapital=1.04; RNote=0
    }
}
$settings = @{
    MarketPrice=[decimal]1; VariableCost=[decimal]0; BuildCost=[decimal]1
    AnchorVolume=[decimal]1; NominalGrowth=[decimal]0.035; MoatR=[decimal]0.14
    Life=[decimal]5; RentFactor=[decimal]1; SaaSDelta=[decimal]0; Tax=[decimal]0.21
    Funding=[decimal]1; WorkingCapital=[decimal]0; CycleDepth=[decimal]0.12
    Maintenance=[decimal]1; DebtRateDelta=[decimal]0; LegacyCostDelta=[decimal]0
    OpeningExcessChange=[decimal]0; RecoveryFranchise=[decimal]89
}
$ranges = [ordered]@{
    MarketPrice=[decimal[]](.86,1.12); VariableCost=[decimal[]](-.045,.06)
    BuildCost=[decimal[]](.82,1.19); AnchorVolume=[decimal[]](.82,1.08)
    NominalGrowth=[decimal[]](.025,.042); MoatR=[decimal[]](.115,.18)
    Life=[decimal[]](4,6); RentFactor=[decimal[]](.87,1.16)
    SaaSDelta=[decimal[]](-.035,.025); Tax=[decimal[]](.17,.24)
    Funding=[decimal[]](.65,1.18); WorkingCapital=[decimal[]](-.03,.05)
    CycleDepth=[decimal[]](.07,.18); Maintenance=[decimal[]](.90,1.09)
    DebtRateDelta=[decimal[]](-.009,.016); LegacyCostDelta=[decimal[]](-.025,.04)
    OpeningExcessChange=[decimal[]](-8,6); RecoveryFranchise=[decimal[]](65,145)
}
$preFadeIndex = 6 # period 7, before the final three years of convergence
$recovery = @{ Domain=[decimal]89; OtherAssets=[decimal]30; Costs=[decimal]15; LeaseClaims=[decimal]18; Preference=[decimal]5 }

if ([decimal]3 * [decimal]1.1 * [decimal]1.1 -ne [decimal]3.63) { throw 'Decimal discount arithmetic check failed' }
if (([decimal]$probabilities.A + $probabilities.B + $probabilities.C + $probabilities.D + $probabilities.E) -ne 1) { throw 'Scenario weights do not sum to 1' }

function Get-Path($id, $inputs, [decimal]$rate, [bool]$noDebt, [bool]$freeze) {
    $path = $origin[$id]
    $debt = $openingDebt
    $ppe = $openingPpe
    $oldIntangible = $openingIntangibles
    $otherAssets = [decimal]0
    $nwc = $openingNwc
    $operatingCash = $bridge.MinCash
    $ic = $openingIc
    $operatingEquity = $openingIc - $openingDebt
    $discount = [decimal]1
    $pv = [decimal]0
    $priorRevenue = $lastRevenue
    $priorOci = $lastOci
    $revenues = [decimal[]]$stubSales.Clone()
    $vintages = [System.Collections.Generic.List[object]]::new()
    # Existing productive assets and completed opening CIP by remaining life.
    $productive = $openingPpe - $openingCip
    $vintages.Add(@{ Value=$productive*[decimal]0.55; Start=0; Life=3 })
    $vintages.Add(@{ Value=$productive*[decimal]0.22; Start=0; Life=5 })
    $vintages.Add(@{ Value=$productive*[decimal]0.23; Start=0; Life=20 })
    $vintages.Add(@{ Value=$openingCip*[decimal]0.55; Start=0; Life=$inputs.Life })
    $vintages.Add(@{ Value=$openingCip*[decimal]0.25; Start=1; Life=$inputs.Life })
    $vintages.Add(@{ Value=$openingCip*[decimal]0.15; Start=0; Life=20 })
    $vintages.Add(@{ Value=$openingCip*[decimal]0.05; Start=1; Life=20 })
    $rows = [System.Collections.Generic.List[object]]::new()
    $effectiveTax = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $unsplit = $revenues[0] * $path.Oci1
            $anchor = $unsplit * $path.Mix
            $merchant = $unsplit * [decimal]0.24
            $database = $unsplit - $anchor - $merchant
            for ($j=1; $j -lt $revenues.Count; $j++) { $revenues[$j] *= [decimal]$path.Other1 }
        } else {
            $planningMultiplier = 1 + ($inputs.MarketPrice - 1) * [decimal]$i / 9
            $anchor = $path.Anchor[$i] * $anchorPrice[$i] * $inputs.AnchorVolume * (1 + ($planningMultiplier-1)*[decimal]0.55)
            $merchant = $path.Merch[$i] * $merchantPrice[$i] * $planningMultiplier
            $database = $path.Db[$i]
            $growth = ($path.SaaS[$i]+$inputs.SaaSDelta),$path.Support[$i],$path.Other[0],$path.Other[1],$path.Other[2]
            for ($j=1; $j -lt $revenues.Count; $j++) {
                $priceChange = $unitPriceGrowth[$j-1]
                $unitGrowth = (1 + [decimal]$growth[$j-1])/(1+$priceChange)-1
                $revenues[$j] *= (1+$unitGrowth) * (1+$priceChange)
            }
        }
        $ociPreCycle = $anchor + $merchant + $database
        $cycleLoss = [decimal]0
        if ($i -eq 4) { $cycleLoss = $ociPreCycle * [decimal]$path.Cycle * $inputs.CycleDepth }
        $oci = $ociPreCycle - $cycleLoss
        $s = $revenues[1]; $support = $revenues[2]; $lic = $revenues[3]; $hw = $revenues[4]; $svc = $revenues[5]
        $rest = $s+$support+$lic+$hw+$svc
        $revenue = $oci+$rest
        $depreciation = [decimal]0
        foreach ($v in $vintages) {
            if ($i -ge $v.Start -and $i -lt ($v.Start + $v.Life)) { $depreciation += $v.Value / $v.Life }
        }
        $amort = [decimal]0
        if ($i -lt 5) {
            $amort = $openingIntangibles * ([decimal[]](.39,.25,.16,.12,.08))[$i]
        }
        $da = $depreciation+$amort
        # Staff comp (including SBC) sits in cash-like direct costs and overhead.
        $fixedRun = if ($id -eq 'C') { [decimal]10.3 } else { [decimal]10.85 }
        $ociVariable = $ociPreCycle * ($path.OciCash[$i] + $inputs.VariableCost) - $cycleLoss * [decimal]0.20
        $rent = $path.Rent[$i] * $inputs.RentFactor
        $legacyDirect = $s*[decimal]0.22 + $support*[decimal]0.11 + $lic*[decimal]0.08 + $hw*[decimal]0.30 + $svc*[decimal]0.75 + $rest*$inputs.LegacyCostDelta
        $sbc = [decimal]4.3 + $oci*[decimal]0.016 + $rest*[decimal]0.02
        $overhead = $fixedRun + $oci*[decimal]0.088 + $rest*[decimal]0.183 - $sbc
        $reset = if ($id -eq 'C' -and $i -lt 4) { ([decimal[]](1,4,5,2))[$i] } else { [decimal]0.35 }
        if ($id -eq 'D' -and $i -gt 0 -and $i -lt 7) { $reset += [decimal]1.1 }
        $ebit = $revenue - $ociVariable - $rent - $legacyDirect - $overhead - $sbc - $reset - $da
        $targetCash = [decimal]8
        if ($revenue*[decimal]0.025 -gt $targetCash) { $targetCash = $revenue*[decimal]0.025 }
        # Normal working capital excluding significant-financing receipts.
        $ar = $oci*[decimal]0.105 + $rest*[decimal]0.14
        $prepaid = $revenue*[decimal]0.03
        $supplier = $revenue*[decimal]0.081
        $deferred = $oci*[decimal]0.021 + ($s+$support)*[decimal]0.19
        $targetNwc = $ar+$prepaid-$supplier-$deferred+$revenue*$inputs.WorkingCapital
        $otherReinvestment = $revenue*[decimal]0.003
        if ($i -lt 4) {
            $capex = $path.Cap[$i] * $inputs.BuildCost
        } else {
            # Fund underlying growth through the cycle; replace serviceable assets over cohorts.
            $growthOci = $ociPreCycle - $priorOci
            if ($growthOci -lt 0) { $growthOci = [decimal]0 }
            $capex = $depreciation*$inputs.Maintenance + $growthOci*[decimal]$path.GrowthCapital * $inputs.BuildCost
        }
        if ($freeze -and $i -gt $preFadeIndex) {
            $pre = $rows[$preFadeIndex]
            $ebit = $revenue*$pre.Margin
            $depreciation = $revenue*$pre.Depreciation/$pre.Revenue
            $amort = $revenue*$pre.Amort/$pre.Revenue
            $da = $depreciation+$amort
            $capex = $revenue*$pre.Capex/$pre.Revenue
            $targetNwc = $revenue*$pre.Nwc/$pre.Revenue
            $targetCash = $revenue*$pre.Cash/$pre.Revenue
        }
        $wcInvestment = $targetNwc-$nwc+$targetCash-$operatingCash
        $netInvest = $capex-$da+$wcInvestment+$otherReinvestment
        # Net cash funding includes draws and amortization of all financing liabilities.
        $newDebt = [decimal]0
        if (-not $noDebt) {
            $newDebt = [math]::Min($netInvest*$debtShare,$path.Funds[$i]*$inputs.Funding)
        }
        $interest = $debt * ($path.Spread[$i]+$inputs.DebtRateDelta)
        $taxRate = $inputs.Tax - ([decimal[]](.028,.022,.015,.008,.003,0,0,0,0,0))[$i]
        $preTax = $ebit - $interest
        # Temporary cash/GAAP alignment proxy and loss tax shields only on taxable income.
        $tax = [math]::Max([decimal]0,$preTax)*$taxRate
        $annualPref = [math]::Min([decimal]1,[math]::Max([decimal]0,$remainingPreferredYears-$i))*$ttmPreferredDividend
        $minority = $rest*[decimal]0.004
        $net = $preTax - $tax - $annualPref - $minority
        $owner = $net - $netInvest + $newDebt
        $discount *= 1+$rate
        $pv += $owner/$discount
        $debt += $newDebt
        $ppe += $capex-$depreciation
        $oldIntangible -= $amort
        $otherAssets += $otherReinvestment
        $nwc = $targetNwc
        $operatingCash = $targetCash
        $ic = $ppe+$oldIntangible+$otherAssets+$nwc+$operatingCash+$fixedOpAssets
        $operatingEquity += $net - $owner
        if ([math]::Abs($ic-$debt-$operatingEquity) -gt [decimal]0.000001) { throw "$id P$($i+1) does not balance" }
        $rows.Add([pscustomobject][ordered]@{
            P=$i+1; Revenue=$revenue; Anchor=$anchor; Merchant=$merchant; Database=$database; Cycle=$cycleLoss; OCI=$oci
            SaaS=$s; Support=$support; License=$lic; Hardware=$hw; Services=$svc; Growth=$revenue/$priorRevenue-1
            VariableCost=$ociVariable; Rent=$rent; LegacyCost=$legacyDirect; OverheadExSBC=$overhead; SBC=$sbc; Reset=$reset
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; Net=$net; DA=$da
            Depreciation=$depreciation; Amort=$amort; Capex=$capex; WC=$wcInvestment; Other=$otherReinvestment
            DebtFlow=$newDebt; Owner=$owner; PV=$owner/$discount; Debt=$debt; PPE=$ppe; Intangibles=$oldIntangible
            OtherAssets=$otherAssets; Nwc=$nwc; Cash=$operatingCash; IC=$ic; Equity=$operatingEquity
        })
        $vintages.Add(@{ Value=$capex*[decimal]0.76; Start=$i+1; Life=$inputs.Life })
        $vintages.Add(@{ Value=$capex*[decimal]0.24; Start=$i+1; Life=20 })
        $priorRevenue = $revenue
        $priorOci = $ociPreCycle
        $effectiveTax = $taxRate
    }
    $last = $rows[9]
    $g = $inputs.NominalGrowth
    $terminalR = if ($path.RNote -eq 0) { $rate } else { $inputs.MoatR }
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEbit = $last.Margin*$terminalRevenue
    $nopat = $terminalEbit*(1-$effectiveTax)
    $terminalInvestment = ($g/$terminalR)*$nopat
    $terminalDA = $last.DA*(1+$g)
    $terminalWC = ($last.Nwc+$last.Cash)*$g
    $terminalOther = $last.Other*(1+$g)
    if ($freeze) {
        $terminalCapex = $last.Capex*(1+$g)
        $terminalInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
    } else {
        $terminalCapex = $terminalInvestment+$terminalDA-$terminalWC-$terminalOther
    }
    $terminalInterest = $debt*($path.Spread[9]+$inputs.DebtRateDelta)
    $terminalPreTax = $terminalEbit-$terminalInterest
    $terminalNet = $terminalPreTax-[math]::Max([decimal]0,$terminalPreTax)*$effectiveTax-($last.Revenue-$last.OCI)*(1+$g)*[decimal]0.004
    # A refinanced steady debt stock can expand with sales. The actual lending cap
    # is the smaller of the historical financing share and pro-rata debt growth.
    $terminalBorrow = if ($noDebt) { [decimal]0 } else { [math]::Min($debtShare*$terminalInvestment,$debt*$g) }
    $terminalOwner = $terminalNet-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($rate-$g)
    $pvTerminal = $terminalValue/$discount
    $unfloored = ($pv+$pvTerminal+$excess+$inputs.OpeningExcessChange)/$shares
    if ([math]::Abs($last.Growth-$g) -gt [decimal]0.02001 -and $rate -eq $discountRate -and $inputs.MarketPrice -eq 1 -and $inputs.NominalGrowth -eq $settings.NominalGrowth -and $inputs.AnchorVolume -eq 1 -and $inputs.SaaSDelta -eq 0) {
        throw "$id final sales growth is too far from g: $($last.Growth)"
    }
    [pscustomobject]@{
        ID=$id; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Rows=$rows
        PV=$pv; TV=$terminalValue; PVTV=$pvTerminal; TermRev=$terminalRevenue; TermNopat=$nopat
        TermR=$terminalR; Reinvest=$terminalInvestment; TermInterest=$terminalInterest; TermNet=$terminalNet
        TermDebt=$terminalBorrow; TermOwner=$terminalOwner; Discount=$discount
        TermDA=$terminalDA; TermWC=$terminalWC; TermOther=$terminalOther; TermCapex=$terminalCapex
    }
}

function Get-Recovery($inputs,[decimal]$rate) {
    $recoverable = $inputs.RecoveryFranchise + $recovery.OtherAssets + $openingCash + $inputs.OpeningExcessChange
    $claim = $openingDebt + $recovery.LeaseClaims + $recovery.Preference + $recovery.Costs
    $residual = $recoverable-$claim
    $df = (1+$rate)*(1+$rate)
    [pscustomobject]@{ ID='E'; Value=[math]::Max([decimal]0,$residual/$df/$shares); Unfloored=$residual/$df/$shares; Gross=$recoverable; Claims=$claim; Residual=$residual }
}
function Get-Valuations($inputs, [decimal]$rate, [bool]$noDebt, [bool]$freeze) {
    $cases = [ordered]@{}
    foreach ($id in $origin.Keys) { $cases[$id] = Get-Path $id $inputs $rate $noDebt $freeze }
    $cases['E'] = Get-Recovery $inputs $rate
    $weighted = [decimal]0
    foreach ($id in $probabilities.Keys) { $weighted += $probabilities[$id]*$cases[$id].Value }
    [pscustomobject]@{ Cases=$cases; Weighted=$weighted }
}

if (-not $PreResearch) {
    $settings.MarketPrice = [decimal]0.97
}
$base = Get-Valuations $settings $discountRate $false $false
$lowerRate = Get-Valuations $settings ($discountRate-[decimal]0.01) $false $false
$higherRate = Get-Valuations $settings ($discountRate+[decimal]0.01) $false $false
$without = Get-Valuations $settings $discountRate $true $false
$constantRatios = Get-Valuations $settings $discountRate $false $true

# Historical ROIC uses rent-expensed capital and a common 21% tax rate.
$historical = @{
    FY24=[decimal[]](15.353,86.869,9.239,10.661,0,0)
    FY25=[decimal[]](17.678,92.568,20.969,11.203,2.934,0)
    FY26=[decimal[]](20.606,129.541,43.056,31.894,7.701,4.592)
}
$historyIc = @{}
foreach ($fy in $historical.Keys) {
    $h=$historical[$fy]
    $historyIc[$fy]=$h[1]+$h[2]+$h[4]+$h[5]-[math]::Max([decimal]0,$h[3]-$bridge.MinCash-$bridge.TrappedReserve)
}
$roic25=$historical.FY25[0]*[decimal]0.79/(($historyIc.FY24+$historyIc.FY25)/2)
$roic26=$historical.FY26[0]*[decimal]0.79/(($historyIc.FY25+$historyIc.FY26)/2)

'Date {0:yyyy-MM-dd} r {1:F4} g {2:F4}; shares {3:F9}B; excess {4:N3}; August debt {5:N3}; invested {6:N3}; L {7:P3}' -f $valuationDate,$discountRate,$settings.NominalGrowth,$shares,$excess,$fundedDebtAugust,$investedAugust,$debtShare
'Opening cash {0:N3}; debt {1:N3}; operating IC {2:N3}; working capital {3:N3}; PP&E {4:N3}; fixed op assets {5:N3}; FY25 and FY26 ROIC {6:P2} and {7:P2}' -f $openingCash,$openingDebt,$openingIc,$openingNwc,$openingPpe,$fixedOpAssets,$roic25,$roic26
'Unadjusted P1 bridge tags OCI/SaaS/support/license/hardware/services: {0}' -f (($stubSales | ForEach-Object { '{0:N3}' -f $_ }) -join ', ')
'| ID | Explicit PV | Terminal PV | Terminal R | P11 NOPAT | P11 net | P11 invest | P11 borrowing | P11 owner CF | Unfloored | Value | P5 | P10 |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $probabilities.Keys) {
    $v=$base.Cases[$id]
    if ($id -eq 'E') {
        'E recoverable {0:N2}; claims {1:N2}; residual {2:N2}; unfloored {3:N2}; value {4:N2}' -f $v.Gross,$v.Claims,$v.Residual,$v.Unfloored,$v.Value
        continue
    }
    '| {0} | {1:N2} | {2:N2} | {3:P2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} |' -f $id,$v.PV,$v.PVTV,$v.TermR,$v.TermNopat,$v.TermNet,$v.Reinvest,$v.TermDebt,$v.TermOwner,$v.Unfloored,$v.Value,$v.Rows[4].Revenue,$v.Rows[9].Revenue
}
'Weighted {0:N4}' -f $base.Weighted
'| ID | r-100bp | r+100bp | No new net borrowing | Pre-fade ratios |'
'|---|---:|---:|---:|---:|'
foreach ($id in $probabilities.Keys) {
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} |' -f $id,$lowerRate.Cases[$id].Value,$higherRate.Cases[$id].Value,$without.Cases[$id].Value,$constantRatios.Cases[$id].Value
}
$rank = foreach ($name in $ranges.Keys) {
    $lo=$settings.Clone(); $hi=$settings.Clone()
    $lo[$name]=$ranges[$name][0]; $hi[$name]=$ranges[$name][1]
    $lv=(Get-Valuations $lo $discountRate $false $false).Weighted
    $hv=(Get-Valuations $hi $discountRate $false $false).Weighted
    [pscustomobject]@{ Name=$name; Low=$lo[$name]; High=$hi[$name]; LowValue=$lv; HighValue=$hv; Span=[math]::Abs($hv-$lv) }
}
'| Assumption | Low | High | Weighted low | Weighted high | Swing |'
'|---|---:|---:|---:|---:|---:|'
foreach ($k in ($rank | Sort-Object Span -Descending)) {
    '| {0} | {1:F3} | {2:F3} | {3:N2} | {4:N2} | {5:N2} |' -f $k.Name,$k.Low,$k.High,$k.LowValue,$k.HighValue,$k.Span
}
if ($WriteTables) {
    $rank | Sort-Object Span -Descending | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
    foreach ($id in $origin.Keys) {
        $base.Cases[$id].Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    }
}
