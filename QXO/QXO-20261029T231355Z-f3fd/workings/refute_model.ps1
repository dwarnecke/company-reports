$ErrorActionPreference = 'Stop'

# Load only the stated driver/configuration inputs from the completed model.  The
# calculations below are an independent second implementation and do not read the
# model's exported schedules.
. .\build_model.ps1 | Out-Null

$fixedInterest = [decimal]496.3
$refuteShares = [decimal]1701.970085
$nonDeductibleAmort = [decimal]0.95

# Straight-line acquisition-amortization cohorts derived from the filed PPA values
# and lives: Beacon $3,900.6m/10y customers + $230m/3y trade names; Kodiak
# $800m/10y + $70m/5y; TopBuild $6,100m/10y + $230m/5y.  Partial final periods
# are prorated to the October 29 period ends.
$beaconCustomer = [decimal]3900.6/[decimal]10
$beaconTrade = [decimal]230/[decimal]3
$kodiakCustomer = [decimal]800/[decimal]10
$kodiakTrade = [decimal]70/[decimal]5
$topBuildCustomer = [decimal]6100/[decimal]10
$topBuildTrade = [decimal]230/[decimal]5
$allCustomers = $beaconCustomer+$kodiakCustomer+$topBuildCustomer
$cohortAmortization = @(
    ($allCustomers+$beaconTrade+$kodiakTrade+$topBuildTrade),
    ($allCustomers+($beaconTrade*[decimal]0.5)+$kodiakTrade+$topBuildTrade),
    ($allCustomers+$kodiakTrade+$topBuildTrade),
    ($allCustomers+$kodiakTrade+$topBuildTrade),
    ($allCustomers+($kodiakTrade*[decimal]154/[decimal]365)+($topBuildTrade*[decimal]245/[decimal]365)),
    $allCustomers,$allCustomers,$allCustomers,
    ($kodiakCustomer+$topBuildCustomer+($beaconCustomer*[decimal]182/[decimal]365)),
    (($kodiakCustomer*[decimal]155/[decimal]366)+($topBuildCustomer*[decimal]246/[decimal]366))
)

function Get-RefuteTax([decimal]$ebit, [decimal]$amort, [decimal]$interest, [string]$taxMode) {
    if ($taxMode -eq 'Cash') {
        # The acquisition-created book/tax basis differences mean purchase-accounting
        # amortization is not a cash-tax deduction.  Depreciation remains deductible.
        $taxBase = $ebit + ($amort * $nonDeductibleAmort) - $interest
    } else {
        $taxBase = $ebit - $interest
    }
    $tax = [decimal]0
    if ($taxBase -gt 0) { $tax = $taxBase * $taxRate }
    return [pscustomobject]@{ Base=$taxBase; Tax=$tax }
}

function Invoke-RefuteOutcome($cfg, [string]$taxMode, [string]$terminalMode, [string]$interestMode, [string]$terminalAmortMode, [string]$sbcMode, [decimal]$shareCount) {
    $segmentValues = @{
        Roof=$startSegments.Roof; Lbm=$startSegments.Lbm;
        Install=$startSegments.Install; Specialty=$startSegments.Specialty
    }
    $prevRevenue = $startSegments.Roof + $startSegments.Lbm + $startSegments.Install + $startSegments.Specialty
    $prevNwc = $startNwc
    $prevPpe = $startPpe
    $prevOtherAssets = $startOtherAssets
    $ownerFunding = [decimal]0
    $rows = @()

    0..9 | ForEach-Object {
        $i = $_
        $newAcquiredRevenue = [decimal]0
        $newSegmentValues = @{}
        foreach ($segment in @('Roof','Lbm','Install','Specialty')) {
            $old = [decimal]$segmentValues[$segment]
            $drv = $cfg.Drivers[$segment][$i]
            $newAcquiredRevenue += $old * $drv.Acq
            $newSegmentValues[$segment] = $old * ([decimal]1 + $drv.Price + $drv.Volume + $drv.Acq)
        }
        $segmentValues = $newSegmentValues
        $revenue = [decimal]0
        foreach ($segment in @('Roof','Lbm','Install','Specialty')) { $revenue += [decimal]$segmentValues[$segment] }
        $growth = ($revenue / $prevRevenue) - [decimal]1
        $ebitda = $revenue * $cfg.EbitdaMargin[$i]
        $sbc = $revenue * $cfg.SbcRatio[$i]
        if ($sbcMode -eq 'Expense') { $sbcExpense=$sbc } else { $sbcExpense=[decimal]0 }
        $depreciation = $revenue * [decimal]0.0125
        if ($terminalAmortMode -eq 'Cohort') { $amort=$cohortAmortization[$i] } else { $amort=$amortization[$i] }
        $da = $depreciation + $amort
        $ebit = $ebitda - $sbcExpense - $da
        if ($interestMode -eq 'Fixed') { $interest = $fixedInterest } else { $interest = $revenue * $interestRatio }
        $taxResult = Get-RefuteTax $ebit $amort $interest $taxMode
        $netIncome = $ebit - $interest - $taxResult.Tax
        $capex = $revenue * $cfg.CapexRatio[$i]
        $nwc = $revenue * $cfg.NwcRatio[$i]
        $wcInvestment = $nwc - $prevNwc
        $otherReinvestment = $newAcquiredRevenue * $cfg.AcquisitionSalesMultiple + ($revenue * $cfg.RemediationRatio[$i])
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerFunding = $ownerFunding * ([decimal]1 + $r) - $ownerCash
        if ($ownerFunding -lt 0) { $ownerFunding = [decimal]0 }
        $netPpe = $prevPpe + $capex - $depreciation
        $otherAssets = $prevOtherAssets + $otherReinvestment - $amort - $cfg.Impairment[$i]
        if ($otherAssets -lt 0) { $otherAssets = [decimal]0 }
        $investedCapital = $nwc + $netPpe + $otherAssets + $minimumCash
        $commonOperatingEquity = $investedCapital - $debtClaims
        $balanceDifference = $investedCapital - ($debtClaims + $commonOperatingEquity)
        $discountFactor = Get-DiscountFactor $r ($i+1)
        $rows += [pscustomobject]@{
            ID=$cfg.ID; Period=$i+1; End=$periodEnds[$i]; Revenue=$revenue; Growth=$growth;
            EBITDA=$ebitda; EbitdaMargin=$cfg.EbitdaMargin[$i]; SBC=$sbc; SBCExpense=$sbcExpense; Depreciation=$depreciation;
            Amortization=$amort; DA=$da; EBIT=$ebit; Interest=$interest; TaxBase=$taxResult.Base;
            Tax=$taxResult.Tax; NetIncome=$netIncome; Capex=$capex; NWC=$nwc;
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; OwnerCash=$ownerCash;
            OwnerMargin=$ownerCash/$revenue; NetPPE=$netPpe; OtherAssets=$otherAssets;
            InvestedCapital=$investedCapital; DebtClaims=$debtClaims; CommonOperatingEquity=$commonOperatingEquity;
            BalanceDifference=$balanceDifference; OwnerFundingMemo=$ownerFunding; DiscountFactor=$discountFactor;
            PV=$ownerCash/$discountFactor
        }
        $prevRevenue=$revenue; $prevNwc=$nwc; $prevPpe=$netPpe; $prevOtherAssets=$otherAssets
    }

    $pvExplicit = [decimal]0
    if ($cfg.Restructuring) {
        foreach ($row in $rows | Where-Object { $_.Period -le 4 }) { $pvExplicit += $row.PV }
        $pvTerminal = [decimal]0
        $terminal = [pscustomobject]@{ EventPeriod=5; Recovery=[decimal]0; RecoveryPV=[decimal]0 }
    } else {
        foreach ($row in $rows) { $pvExplicit += $row.PV }
        $last = $rows[9]
        $revenue11 = $last.Revenue * ([decimal]1 + $g)
        $ebitda11 = $revenue11 * $cfg.EbitdaMargin[9]
        $sbc11 = $revenue11 * $cfg.SbcRatio[9]
        if ($sbcMode -eq 'Expense') { $sbcExpense11=$sbc11 } else { $sbcExpense11=[decimal]0 }
        $depreciation11 = $revenue11 * [decimal]0.0125
        if ($terminalAmortMode -eq 'Zero' -or $terminalAmortMode -eq 'Cohort') {
            $amort11 = [decimal]0
        } else {
            $amortRatio10 = $last.Amortization / $last.Revenue
            $amort11 = $revenue11 * $amortRatio10
        }
        $da11 = $depreciation11 + $amort11
        $ebit11 = $ebitda11 - $sbcExpense11 - $da11
        if ($interestMode -eq 'Fixed') { $interest11 = $fixedInterest } else { $interest11 = $revenue11 * $interestRatio }
        $taxResult11 = Get-RefuteTax $ebit11 $amort11 $interest11 $taxMode
        $netIncome11 = $ebit11 - $interest11 - $taxResult11.Tax
        # Acquisition amortization is a purchase-accounting charge, not a tax
        # deduction or a use of new operating capital.  For RONIC, use NOPAT after
        # depreciation but before acquisition amortization.
        $nopat11 = ($ebit11 + $amort11) * ([decimal]1 - $taxRate)
        $capex11 = $revenue11 * $cfg.CapexRatio[9]
        $nwc11 = $revenue11 * $cfg.NwcRatio[9]
        $wcInvestment11 = $nwc11 - $last.NWC
        if ($terminalMode -eq 'NOPAT') {
            $netReinvestment11 = $nopat11 * $g / $r
            $ownerCash11 = $netIncome11 + $amort11 - $netReinvestment11
            $otherReinvestment11 = $netReinvestment11 - ($capex11 - $depreciation11) - $wcInvestment11
        } else {
            $netReinvestment11 = $netIncome11 * $g / $r
            $ownerCash11 = $netIncome11 - $netReinvestment11
            $otherReinvestment11 = $netReinvestment11 - ($capex11 - $da11) - $wcInvestment11
        }
        if ($interestMode -eq 'Fixed' -and $taxMode -eq 'Cash') {
            # With zero net borrowing, operating cash grows at g but the after-tax
            # interest annuity is fixed.  Discount the two streams separately.
            $operatingTax11 = ($ebit11 + $amort11) * $taxRate
            $preInterestOwnerCash11 = $ebit11 + $amort11 - $operatingTax11 - $netReinvestment11
            $afterTaxInterest = $interest11 * ([decimal]1 - $taxRate)
            $terminalValue = $preInterestOwnerCash11 / ($r - $g) - $afterTaxInterest / $r
        } else {
            $preInterestOwnerCash11 = [decimal]0
            $afterTaxInterest = [decimal]0
            $terminalValue = $ownerCash11 / ($r - $g)
        }
        $pvTerminal = $terminalValue / (Get-DiscountFactor $r 10)
        $terminalInvestedCapital = $last.InvestedCapital + $netReinvestment11
        $nopat12 = $nopat11 * ([decimal]1 + $g)
        $balanceSheetRonic = ($nopat12 - $nopat11) / ($terminalInvestedCapital - $last.InvestedCapital)
        $terminal = [pscustomobject]@{
            Revenue=$revenue11; EBITDA=$ebitda11; SBC=$sbc11; SBCExpense=$sbcExpense11;
            Depreciation=$depreciation11; Amortization=$amort11;
            DA=$da11; EBIT=$ebit11; Interest=$interest11; TaxBase=$taxResult11.Base; Tax=$taxResult11.Tax;
            NetIncome=$netIncome11; NOPAT=$nopat11; Capex=$capex11; NWC=$nwc11;
            WCInvestment=$wcInvestment11; NetReinvestment=$netReinvestment11;
            OtherReinvestment=$otherReinvestment11; OwnerCash=$ownerCash11;
            PreInterestOwnerCash=$preInterestOwnerCash11; AfterTaxInterest=$afterTaxInterest;
            ReinvestmentRate=$netReinvestment11/$nopat11; ImpliedRONIC=$g/($netReinvestment11/$nopat11);
            BalanceSheetRONIC=$balanceSheetRonic; InvestedCapital=$terminalInvestedCapital;
            TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        }
    }

    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $equity = $unflooredEquity
    if ($equity -lt 0) { $equity = [decimal]0 }
    return [pscustomobject]@{
        ID=$cfg.ID; Name=$cfg.Name; Probability=$cfg.Probability; Rows=$rows; Terminal=$terminal;
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity;
        PerShare=$equity/$shareCount; UnflooredPerShare=$unflooredEquity/$shareCount
    }
}

function Invoke-Variant([string]$name, [string]$taxMode, [string]$terminalMode, [string]$interestMode, [string]$terminalAmortMode, [string]$sbcMode, [decimal]$shareCount) {
    $variantResults = @()
    foreach ($cfg in @($o1,$o2,$o3,$o4)) {
        $variantResults += Invoke-RefuteOutcome $cfg $taxMode $terminalMode $interestMode $terminalAmortMode $sbcMode $shareCount
    }
    $weighted = [decimal]0
    foreach ($result in $variantResults) { $weighted += $result.Probability * $result.PerShare }
    return [pscustomobject]@{ Name=$name; Results=$variantResults; Weighted=$weighted }
}

$variants = @(
    (Invoke-Variant 'V0-reproduced' 'Book' 'NI' 'Revenue' 'Ratio' 'Omit' $shares),
    (Invoke-Variant 'V1-SBC-expense' 'Book' 'NI' 'Revenue' 'Ratio' 'Expense' $shares),
    (Invoke-Variant 'V2-cash-tax' 'Cash' 'NI' 'Revenue' 'Ratio' 'Expense' $shares),
    (Invoke-Variant 'V3-NOPAT-reinvestment' 'Cash' 'NOPAT' 'Revenue' 'Ratio' 'Expense' $shares),
    (Invoke-Variant 'V4-amortization-cohorts' 'Cash' 'NOPAT' 'Revenue' 'Cohort' 'Expense' $shares),
    (Invoke-Variant 'V5-fixed-interest' 'Cash' 'NOPAT' 'Fixed' 'Cohort' 'Expense' $shares),
    (Invoke-Variant 'V6-share-count' 'Cash' 'NOPAT' 'Fixed' 'Cohort' 'Expense' $refuteShares)
)

$variantRows = @()
foreach ($variant in $variants) {
    foreach ($result in $variant.Results) {
        $variantRows += [pscustomobject]@{
            Variant=$variant.Name; ID=$result.ID; Name=$result.Name; Probability=$result.Probability;
            PVExplicit=$result.PVExplicit; PVTerminal=$result.PVTerminal;
            UnflooredPerShare=$result.UnflooredPerShare; PerShare=$result.PerShare;
            WeightedScenario=$variant.Weighted
        }
    }
}
$variantRows | Export-Csv -NoTypeInformation -Path '.\refute_variants.csv'

$effectNames = @('SBC expense','Cash-tax basis','NOPAT reinvestment','Acquisition-amortization cohorts','Fixed-interest convention','Share-count sum')
$effectRows = @()
1..6 | ForEach-Object {
    $i = $_
    $before = $variants[$i-1]
    $after = $variants[$i]
    foreach ($id in @('O1','O2','O3','O4')) {
        $beforeResult = $before.Results | Where-Object { $_.ID -eq $id }
        $afterResult = $after.Results | Where-Object { $_.ID -eq $id }
        $effectRows += [pscustomobject]@{
            Finding=$effectNames[$i-1]; ID=$id; Before=$beforeResult.PerShare;
            After=$afterResult.PerShare; Effect=$afterResult.PerShare-$beforeResult.PerShare;
            UnflooredEffect=$afterResult.UnflooredPerShare-$beforeResult.UnflooredPerShare;
            WeightedEffect=$after.Weighted-$before.Weighted
        }
    }
}
$effectRows | Export-Csv -NoTypeInformation -Path '.\refute_effects.csv'

$corrected = $variants[6]
$corrected.Results | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Path '.\refute_schedule.csv'
$corrected.Results | Where-Object { $_.ID -ne 'O4' } | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID; Revenue=$_.Terminal.Revenue; EBITDA=$_.Terminal.EBITDA; SBC=$_.Terminal.SBC;
        Depreciation=$_.Terminal.Depreciation; Amortization=$_.Terminal.Amortization;
        DA=$_.Terminal.DA; EBIT=$_.Terminal.EBIT; Interest=$_.Terminal.Interest;
        TaxBase=$_.Terminal.TaxBase; Tax=$_.Terminal.Tax; NetIncome=$_.Terminal.NetIncome;
        NOPAT=$_.Terminal.NOPAT; Capex=$_.Terminal.Capex; NWC=$_.Terminal.NWC;
        WCInvestment=$_.Terminal.WCInvestment; NetReinvestment=$_.Terminal.NetReinvestment;
        OtherReinvestment=$_.Terminal.OtherReinvestment; OwnerCash=$_.Terminal.OwnerCash;
        ReinvestmentRate=$_.Terminal.ReinvestmentRate; ImpliedRONIC=$_.Terminal.ImpliedRONIC;
        BalanceSheetRONIC=$_.Terminal.BalanceSheetRONIC; TerminalValue=$_.Terminal.TerminalValue;
        PVTerminal=$_.Terminal.PVTerminal
    }
} | Export-Csv -NoTypeInformation -Path '.\refute_terminal.csv'

function Get-CorrectedRateSensitivity($result, [decimal]$rate) {
    $pv = [decimal]0
    if ($result.ID -eq 'O4') {
        foreach ($row in $result.Rows | Where-Object { $_.Period -le 4 }) {
            $pv += $row.OwnerCash / (Get-DiscountFactor $rate $row.Period)
        }
    } else {
        foreach ($row in $result.Rows) {
            $pv += $row.OwnerCash / (Get-DiscountFactor $rate $row.Period)
        }
        $tv = $result.Terminal.PreInterestOwnerCash / ($rate - $g) - $result.Terminal.AfterTaxInterest / $rate
        $pv += $tv / (Get-DiscountFactor $rate 10)
    }
    $unfloored = $pv / $refuteShares
    if ($pv -lt 0) { $perShare = [decimal]0 } else { $perShare = $unfloored }
    return [pscustomobject]@{ ID=$result.ID; Rate=$rate; PerShare=$perShare; UnflooredPerShare=$unfloored }
}

$rateSensitivity = @()
foreach ($result in $corrected.Results) {
    foreach ($rate in @(($r-[decimal]0.01),$r,($r+[decimal]0.01))) {
        $rateSensitivity += Get-CorrectedRateSensitivity $result $rate
    }
}
$rateSensitivity | Export-Csv -NoTypeInformation -Path '.\refute_rate_sensitivity.csv'

function Get-CorrectedPreFadeSensitivity($result, [int]$preFadeYear) {
    $rowFade = $result.Rows[$preFadeYear-1]
    $growth = $rowFade.Growth
    $ebitdaMargin = $rowFade.EbitdaMargin
    $sbcRatio = $rowFade.SBC / $rowFade.Revenue
    $daRatio = $rowFade.DA / $rowFade.Revenue
    $capexRatio = $rowFade.Capex / $rowFade.Revenue
    $nwcRatio = $rowFade.NWC / $rowFade.Revenue
    $otherRatio = $rowFade.OtherReinvestment / $rowFade.Revenue
    $pv = [decimal]0
    $prevRevenue = [decimal]0
    $prevNwc = $startNwc
    $lastRevenue = [decimal]0
    $lastNwc = [decimal]0

    1..10 | ForEach-Object {
        $p = $_
        if ($p -le $preFadeYear) {
            $row = $result.Rows[$p-1]
            $revenue=$row.Revenue; $ownerCash=$row.OwnerCash; $nwc=$row.NWC
        } else {
            if ($p -eq ($preFadeYear+1)) { $prevRevenue=$rowFade.Revenue; $prevNwc=$rowFade.NWC }
            $revenue = $prevRevenue * ([decimal]1 + $growth)
            $ebitda = $revenue * $ebitdaMargin
            $sbc = $revenue * $sbcRatio
            $depreciation = $revenue * [decimal]0.0125
            $da = $revenue * $daRatio
            $amort = $da - $depreciation
            if ($amort -lt 0) { $amort=[decimal]0; $da=$depreciation }
            $ebit = $ebitda - $sbc - $da
            $taxResult = Get-RefuteTax $ebit $amort $fixedInterest 'Cash'
            $ni = $ebit - $fixedInterest - $taxResult.Tax
            $capex = $revenue * $capexRatio
            $nwc = $revenue * $nwcRatio
            $wcInvestment = $nwc - $prevNwc
            $other = $revenue * $otherRatio
            $ownerCash = $ni + $da - $capex - $wcInvestment - $other
        }
        $pv += $ownerCash / (Get-DiscountFactor $r $p)
        $prevRevenue=$revenue; $prevNwc=$nwc; $lastRevenue=$revenue; $lastNwc=$nwc
    }
    $revenue11 = $lastRevenue * ([decimal]1 + $g)
    $ebitda11 = $revenue11 * $ebitdaMargin
    $sbc11 = $revenue11 * $sbcRatio
    $depreciation11 = $revenue11 * [decimal]0.0125
    $da11 = $revenue11 * $daRatio
    $amort11 = $da11 - $depreciation11
    if ($amort11 -lt 0) { $amort11=[decimal]0; $da11=$depreciation11 }
    $ebit11 = $ebitda11 - $sbc11 - $da11
    $taxResult11 = Get-RefuteTax $ebit11 $amort11 $fixedInterest 'Cash'
    $ni11 = $ebit11 - $fixedInterest - $taxResult11.Tax
    $nopat11 = ($ebit11 + $amort11) * ([decimal]1 - $taxRate)
    $netReinvestment11 = $nopat11 * $g / $r
    $preInterestOwnerCash11 = $nopat11 - $netReinvestment11
    $afterTaxInterest = $fixedInterest * ([decimal]1 - $taxRate)
    $tv = $preInterestOwnerCash11 / ($r - $g) - $afterTaxInterest / $r
    $pv += $tv / (Get-DiscountFactor $r 10)
    if ($pv -lt 0) { return [decimal]0 }
    return $pv / $refuteShares
}

$preFadeSensitivity = @()
foreach ($result in $corrected.Results | Where-Object { $_.ID -ne 'O4' }) {
    if ($result.ID -eq 'O1') { $preFadeYear=5 }
    if ($result.ID -eq 'O2') { $preFadeYear=5 }
    if ($result.ID -eq 'O3') { $preFadeYear=8 }
    $preFadeSensitivity += [pscustomobject]@{
        ID=$result.ID; PreFadeYear=$preFadeYear; MainPerShare=$result.PerShare;
        HeldRatioPerShare=(Get-CorrectedPreFadeSensitivity $result $preFadeYear)
    }
}
$preFadeSensitivity | Export-Csv -NoTypeInformation -Path '.\refute_prefade_sensitivity.csv'

# Joint sensitivity for unapplied estimation uncertainty: the PPA evidence brackets
# nondeductible amortization at roughly 80%-100%, while QXO's filed TopBuild financing
# sensitivity makes a +/-100 bp rate move worth about +/-$59.6m of annual interest.
$centralNonDeductibleAmort = $nonDeductibleAmort
$centralFixedInterest = $fixedInterest
$nonDeductibleAmort = [decimal]0.80
$fixedInterest = [decimal]436.7
$jointUpside = Invoke-Variant 'Joint-upside' 'Cash' 'NOPAT' 'Fixed' 'Cohort' 'Expense' $refuteShares
# Upper-bound the disclosed $102.5m federal NOL at 21%, received in P1.  Actual
# timing is later and acquired attributes can be limited, so this is sensitivity only.
$nolBenefitPerShare = ([decimal]102.5 * [decimal]0.21) / (Get-DiscountFactor $r 1) / $refuteShares
foreach ($result in $jointUpside.Results | Where-Object { $_.ID -ne 'O4' }) {
    $result.PerShare += $nolBenefitPerShare
    $result.UnflooredPerShare += $nolBenefitPerShare
}
$jointUpside.Weighted = [decimal]0
foreach ($result in $jointUpside.Results) { $jointUpside.Weighted += $result.Probability * $result.PerShare }
$nonDeductibleAmort = [decimal]1.00
$fixedInterest = [decimal]555.9
$jointDownside = Invoke-Variant 'Joint-downside' 'Cash' 'NOPAT' 'Fixed' 'Cohort' 'Expense' $refuteShares
$nonDeductibleAmort = $centralNonDeductibleAmort
$fixedInterest = $centralFixedInterest
$jointSensitivity = @()
foreach ($joint in @($jointUpside,$jointDownside)) {
    foreach ($result in $joint.Results) {
        $jointSensitivity += [pscustomobject]@{
            Case=$joint.Name; ID=$result.ID; PerShare=$result.PerShare; WeightedScenario=$joint.Weighted
        }
    }
}
$jointSensitivity | Export-Csv -NoTypeInformation -Path '.\refute_joint_sensitivity.csv'

# Recheck the baseline arithmetic and probability/rate identities from source inputs.
$checks = [pscustomobject]@{
    KnownTenDivFour=([decimal]10/[decimal]4)
    TTMRevenue=([decimal]6842.2+[decimal]4976-[decimal]1920)
    TTMCommonNetIncome=([decimal]-388.3+[decimal]-366-[decimal]-98)
    TTMDandA=([decimal]423.1+[decimal]362-[decimal]107)
    TTMCapex=([decimal]78.2+[decimal]54-[decimal]20)
    TTMWCInvestment=([decimal]45.7+[decimal]242-[decimal]158)
    TTMOwnerCash=([decimal]-656.3+[decimal]678.1-[decimal]112.2-[decimal]129.7)
    Hurdle=([decimal]0.0498+[decimal]0.0420)
    ProbabilityTotal=([decimal]0.25+[decimal]0.45+[decimal]0.23+[decimal]0.07)
    DilutedShares=([decimal]1037.490709+[decimal]42+[decimal]219+[decimal]30.9+[decimal]129.032258+[decimal]219+[decimal]24.547118)
}
$checks | Export-Csv -NoTypeInformation -Path '.\refute_checks.csv'

foreach ($variant in $variants) {
    "VARIANT $($variant.Name) weighted=$($variant.Weighted)"
    foreach ($result in $variant.Results) {
        "  $($result.ID) per-share=$($result.PerShare) explicit=$($result.PVExplicit) terminal=$($result.PVTerminal) unfloored=$($result.UnflooredPerShare)"
    }
}
"CHECKS: " + (($checks.psobject.Properties | ForEach-Object { "$($_.Name)=$($_.Value)" }) -join '; ')
"MAX BALANCE DIFFERENCE: " + (($corrected.Results | ForEach-Object { $_.Rows } | ForEach-Object { if ($_.BalanceDifference -lt 0) { -$_.BalanceDifference } else { $_.BalanceDifference } } | Measure-Object -Maximum).Maximum)
