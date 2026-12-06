param([switch]$Save, [switch]$BeforeResearch)

# USD billions and millions of members/shares. Integer unit prices are USD per year.
[decimal]$treasury = 0.0508
[decimal]$erp = 0.0462
[decimal]$baseRate = $treasury + $erp
[decimal]$shares = 0.12183725
[decimal]$septDebt = 12.504
[decimal]$septEquity = 18.888
[decimal]$septSecurities = 25.715
[decimal]$septReceivablesAndOtherCurrent = 14.500
[decimal]$septClaims = 13.127
[decimal]$septOtherCurrentOperatingLiabilities = 9.976
[decimal]$septProperty = 2.070
[decimal]$septOtherAssetsNetOfLongLiabilities = 12.210
[decimal]$oldPut = 1.200
[decimal]$newJVOption = 0.261
[decimal]$tenderCash = 1.500
[decimal]$tenderDebt = 1.566482
[decimal]$stub = 27 / [decimal]92
[decimal]$decWeight = $stub / [decimal]4
[decimal]$preDateOrdinaryDividend = 0.107
[decimal]$preDateCapex = 0.096
[decimal]$preDateDA = 0.142
[decimal]$partialQuarterIncome = -0.652
[decimal]$excess = 0
[decimal]$debtShare = $septDebt / ($septDebt + $septEquity)
[decimal]$priorDebt2024 = 11.721
[decimal]$priorDebt2025 = 12.369
[decimal]$priorEquity2024 = 16.445
[decimal]$priorEquity2025 = 17.737
[decimal]$noncontrollingOpening = 0.063
[decimal]$recoveryGoodwill = 10.547
[decimal]$recoveryServiceAndOtherHaircuts = 2.8
[decimal]$recoveryIncrementalClaimsAndAudit = 5.5
[decimal]$recoveryCostsAndLeakage = 2.0
[int]$recoveryPeriod = 3
[decimal]$benchmarkEBIT = 32.287
[decimal]$benchmarkEquity = 98.268 + 94.421
[decimal]$benchmarkDebt = 76.904 + 62.537

# Q4 2026 run rate, tied to 9M results and normalized EPS guidance. Claims are gross
# segment costs. Internal CenterWell income is included in segment EBIT, not external revenue.
$q4 = @{ Individual=28.700; GroupMA=2.940; PDP=3.050; Medicaid=3.350; OtherPremium=0.650; Service=0.275;
    PExt=0.995; RxExt=0.615; HExt=0.365; PInt=1.220; RxInt=3.625; HInt=0.540;
    MABenefits=29.750; OtherBenefits=7.220; InsAdmin=2.980; CWCosts=7.130;
    Corporate=0.320; DA=0.200; InvestYield=0.325; SBC=0.065 }

# All numerical arrays index CY 2027 through CY 2036. Risk-bonus $/member is separate.
$maRate = @(17950,18580,18950,19550,20100,20700,21300,21900,22500,23150)
$plan = [ordered]@{
 A=@{Name='Disciplined Repair'; P=0.50; M=@(6.02,6.31,6.45,6.62,6.72,7.02,7.32,7.60,7.84,8.00); Group=0.75; GroupEnd=0.78;
     MB=@(0.916,0.908,0.940,0.922,0.907,0.909,0.910,0.911,0.912,0.913); Star=@(0,285,230,230,240,240,250,250,255,260);
     Price=1; Exp=@(1,1.08,1.15,1.22,1.28,1.35,1.42,1.48,1.53,1.58); MedicaidEnd=2.25; PDPEnd=4.10;
     Admin=0.0650; AdminEnd=0.0625; Capex=0.0039; CapexEnd=0.0051; Clinic=0.055; ClinicEnd=0.060; DebtRate=0.056; RegAdd=0; JV=0.180; NOL=0.005; R=0; Anchor5=175; Anchor10=240 }
 B=@{Name='Franchise Erosion'; P=0.25; M=@(5.92,5.91,5.64,5.45,5.34,5.40,5.49,5.57,5.66,5.73); Group=0.71; GroupEnd=0.69;
     MB=@(0.918,0.922,0.950,0.934,0.922,0.923,0.924,0.925,0.926,0.927); Star=@(0,285,130,95,82,81,80,79,78,78);
     Price=1; Exp=@(0.98,1.02,1.04,1.05,1.06,1.08,1.10,1.12,1.14,1.16); MedicaidEnd=1.97; PDPEnd=3.60;
     Admin=0.0655; AdminEnd=0.0635; Capex=0.0038; CapexEnd=0.0050; Clinic=0.042; ClinicEnd=0.043; DebtRate=0.061; RegAdd=0.006; JV=0.090; NOL=0.004; R=0; Anchor5=145; Anchor10=180 }
 C=@{Name='Integrated Expansion'; P=0.15; M=@(6.12,6.68,7.07,7.34,7.61,8.14,8.72,9.25,9.55,9.73); Group=0.76; GroupEnd=0.82;
     MB=@(0.914,0.901,0.936,0.916,0.895,0.897,0.899,0.901,0.903,0.904); Star=@(0,285,260,270,280,280,290,290,300,305);
     Price=1; Exp=@(1.04,1.18,1.35,1.52,1.68,1.87,2.07,2.26,2.40,2.49); MedicaidEnd=2.58; PDPEnd=4.50;
     Admin=0.0650; AdminEnd=0.0618; Capex=0.0055; CapexEnd=0.0052; Clinic=0.065; ClinicEnd=0.084; DebtRate=0.054; RegAdd=0.002; JV=0.320; NOL=0.005; R=0.115; Anchor5=200; Anchor10=295 }
 D=@{Name='Payment Reset'; P=0.08; M=@(6.01,6.21,5.70,5.13,4.72,4.60,4.52,4.45,4.41,4.42); Group=0.74; GroupEnd=0.58;
     MB=@(0.916,0.911,0.940,0.939,0.922,0.918,0.918,0.919,0.920,0.920); Star=@(0,285,80,0,0,0,0,0,0,0);
     Price=0.895; Exp=@(0.99,1.06,1.06,1.05,1.06,1.09,1.12,1.15,1.18,1.21); MedicaidEnd=2.08; PDPEnd=4.35;
     Admin=0.0660; AdminEnd=0.0655; Capex=0.0038; CapexEnd=0.0050; Clinic=0.044; ClinicEnd=0.045; DebtRate=0.064; RegAdd=0.008; JV=0.08; NOL=0.004; R=0; Anchor5=120; Anchor10=130 }
}
[decimal]$probabilityE = 0.02

# Ranges refer to the variable in the driver name. Differences in the paths above stay in place.
# Offset parameters are additive unless labelled Scale. End = mature adjustment phased in 2030-32.
$ranges = @(
 [pscustomobject]@{Key='ClaimsEnd'; Base=0; Low=-0.006; High=0.004; Final=0}
 [pscustomobject]@{Key='G'; Base=0.035; Low=0.027; High=0.042; Final=0.035}
 [pscustomobject]@{Key='AdminEnd'; Base=0; Low=-0.004; High=0.005; Final=0.001}
 [pscustomobject]@{Key='StarScale'; Base=1; Low=0.47; High=1.40; Final=1}
 [pscustomobject]@{Key='MembershipEnd'; Base=0; Low=-0.85; High=0.95; Final=0}
 [pscustomobject]@{Key='Yield'; Base=0.040; Low=0.033; High=0.046; Final=0.040}
 [pscustomobject]@{Key='Capital'; Base=0.085; Low=0.060; High=0.110; Final=0.085}
 [pscustomobject]@{Key='Tax'; Base=0.245; Low=0.225; High=0.268; Final=0.245}
 [pscustomobject]@{Key='MAFunding'; Base=1; Low=0.955; High=1.062; Final=1}
 [pscustomobject]@{Key='CenterWellMargin'; Base=0; Low=-0.030; High=0.025; Final=-0.005}
 [pscustomobject]@{Key='DebtCoupon'; Base=0; Low=-0.007; High=0.010; Final=0}
 [pscustomobject]@{Key='Capex'; Base=1; Low=0.75; High=1.35; Final=1}
 [pscustomobject]@{Key='Cmoat'; Base=0.115; Low=0.105; High=0.135; Final=0.115}
 [pscustomobject]@{Key='Gentiva'; Base=0.750; Low=0; High=0.900; Final=0.750}
 [pscustomobject]@{Key='MedOtherCosts'; Base=0; Low=-0.008; High=0.012; Final=0}
 [pscustomobject]@{Key='CWVolume'; Base=1; Low=0.85; High=1.16; Final=1}
 [pscustomobject]@{Key='CycleClaims'; Base=0; Low=-0.006; High=0.009; Final=0}
 [pscustomobject]@{Key='DA'; Base=1; Low=0.87; High=1.15; Final=1}
 [pscustomobject]@{Key='ReserveMatch'; Base=0.85; Low=0.70; High=1; Final=0.85}
)

$ErrorActionPreference = 'Stop'
[decimal]$known = 1
foreach ($period in 1..2) { $known /= [decimal]'1.25' }
if ($known -ne [decimal]'0.64') { throw 'Decimal checkpoint failed.' }
if (($septSecurities + $septReceivablesAndOtherCurrent + $septProperty + $septOtherAssetsNetOfLongLiabilities - $septClaims - $septOtherCurrentOperatingLiabilities) -ne ($septDebt + $septEquity)) { throw 'Opening filed balance sheet does not reconcile.' }

function Get-FiscalOperations($caseSpec, [int]$index, $inputs) {
    [decimal]$phase = $index / [decimal]9
    [decimal]$fadeOverride = [Math]::Min([decimal]1, [Math]::Max([decimal]0, ([decimal]$index - 2) / [decimal]4))
    [decimal]$pricePhase = [Math]::Min([decimal]1, [decimal]$index / [decimal]4)
    [decimal]$individualPeople = [decimal]$caseSpec.M[$index] + $phase * [decimal]$inputs.MembershipEnd
    [decimal]$groupPeople = [decimal]$caseSpec.Group + $phase * ([decimal]$caseSpec.GroupEnd - [decimal]$caseSpec.Group)
    [decimal]$quality = [decimal]$caseSpec.Star[$index] * [decimal]$inputs.StarScale
    [decimal]$standardPrice = [decimal]$maRate[$index] * (1 + $pricePhase * ([decimal]$caseSpec.Price - 1))
    [decimal]$fundingChange = 1 + $phase * ([decimal]$inputs.MAFunding - 1)
    [decimal]$individualCore = $individualPeople * $standardPrice / 1000
    [decimal]$groupCore = $groupPeople * $standardPrice * [decimal]0.878 / 1000
    [decimal]$servicePriceIndex = [decimal]$maRate[$index] / [decimal]$maRate[0]
    [decimal]$externalScale = [decimal]$caseSpec.Exp[$index] * (1 + $phase * ([decimal]$inputs.CWVolume - 1))
    [decimal]$payerScale = ($individualPeople + $groupPeople) / [decimal]6.77
    [decimal]$pharmacyVolumeScale = $payerScale * ([decimal]0.96 + [decimal]0.06 * $phase)
    [decimal]$pdpMembers = [decimal]3.80 + $phase * ([decimal]$caseSpec.PDPEnd - [decimal]3.80)
    [decimal]$stateMembers = [decimal]1.70 + $phase * ([decimal]$caseSpec.MedicaidEnd - [decimal]1.70)
    [decimal]$clinicMargin = [decimal]$caseSpec.Clinic + $phase * ([decimal]$caseSpec.ClinicEnd - [decimal]$caseSpec.Clinic)
    [decimal]$adminRate = [decimal]$caseSpec.Admin + $phase * ([decimal]$caseSpec.AdminEnd - [decimal]$caseSpec.Admin) + $fadeOverride * [decimal]$inputs.AdminEnd
    [decimal]$claimsChange = $fadeOverride * [decimal]$inputs.ClaimsEnd
    if ($index -eq 2) { $claimsChange += [decimal]$inputs.CycleClaims }
    if ($index -eq 3) { $claimsChange += [decimal]$inputs.CycleClaims / 2 }

    $o = [ordered]@{
        Individual=($individualCore * $fundingChange + $individualPeople * $quality / 1000)
        GroupMA=($groupCore * $fundingChange + $groupPeople * $quality * [decimal]0.70 / 1000)
        PDP=($pdpMembers * [decimal]2.78 * $servicePriceIndex)
        Medicaid=($stateMembers * [decimal]8.05 * $servicePriceIndex)
        OtherPremium=([decimal]2.43 * $servicePriceIndex)
        Service=([decimal]1.06 * $servicePriceIndex)
        PExt=([decimal]0.315 * $externalScale * [decimal]12.6 * $servicePriceIndex)
        RxExt=([decimal]17.5 * $externalScale * [decimal]0.110 * $servicePriceIndex)
        HExt=([decimal]0.175 * $externalScale * [decimal]8.00 * $servicePriceIndex)
        PInt=([decimal]0.380 * $payerScale * [decimal]13.0 * $servicePriceIndex)
        RxInt=([decimal]103 * $pharmacyVolumeScale * [decimal]0.128 * $servicePriceIndex)
        HInt=([decimal]0.270 * $payerScale * [decimal]8.10 * $servicePriceIndex)
        MABenefits=($individualCore * ([decimal]$caseSpec.MB[$index] + $claimsChange) + $groupCore * ([decimal]$caseSpec.MB[$index] - [decimal]0.006 + $claimsChange) + ($individualCore + $groupCore) * ($fundingChange - 1) * [decimal]0.75)
        OtherBenefits=0; InsAdmin=0; CWCosts=0
        Corporate=([decimal]0.91 * $servicePriceIndex)
        DA=0; SBC=0; InvestYield=0
    }
    $premium = $o.Individual + $o.GroupMA + $o.PDP + $o.Medicaid + $o.OtherPremium
    $o.OtherBenefits = $o.PDP * ([decimal]0.947 + [decimal]$inputs.MedOtherCosts) + $o.Medicaid * ([decimal]0.919 + [decimal]$inputs.MedOtherCosts) + $o.OtherPremium * [decimal]0.78
    $o.InsAdmin = $premium * $adminRate + [decimal]1.14 * $servicePriceIndex + $o.Service * [decimal]0.95
    # All cost rates exclude the separate consolidated D&A expense. Typical clinic rates
    # combine risk claims, clinicians and sites. Pharmacy and home include procurement/labor.
    $cwChange = $fadeOverride * [decimal]$inputs.CenterWellMargin
    $cwGross = $o.PExt + $o.PInt + $o.RxExt + $o.RxInt + $o.HExt + $o.HInt
    $o.CWCosts = ($o.PExt + $o.PInt) * (1 - $clinicMargin) + ($o.RxExt + $o.RxInt) * [decimal]0.919 + ($o.HExt + $o.HInt) * [decimal]0.924 - $cwGross * $cwChange
    $nonInterestRevenue = $premium + $o.Service + $o.PExt + $o.RxExt + $o.HExt
    $o.DA = ([decimal]0.0048 + $phase * [decimal]0.0002) * $nonInterestRevenue * [decimal]$inputs.DA
    $o.SBC = [decimal]0.00155 * $nonInterestRevenue
    return $o
}

function Get-Outcome($id, $inputs, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
    $caseSpec = $plan[$id]
    [decimal]$g = $inputs.G
    if ($g -ge $rate) { throw 'Perpetuity growth exceeds its discount rate.' }
    [decimal]$returnNew = $rate
    if ($caseSpec.R -gt 0) { $returnNew = $inputs.Cmoat }
    [decimal]$finance = $debtShare
    if ($noBorrow) { $finance = 0 }
    [decimal]$tax = $inputs.Tax
    [decimal]$debt = $septDebt - $tenderDebt
    [decimal]$bookJV = $oldPut - $newJVOption
    [decimal]$cashAtOpen = $septSecurities - $tenderCash - $preDateOrdinaryDividend + $partialQuarterIncome + $preDateDA - $preDateCapex
    [decimal]$cashAssets = $cashAtOpen
    [decimal]$claims = $septClaims
    # Payment clears the dividend payable already recognized in the September equity statement.
    [decimal]$wc = $septReceivablesAndOtherCurrent - $septOtherCurrentOperatingLiabilities - $claims + $preDateOrdinaryDividend
    [decimal]$property = $septProperty + $preDateCapex - $preDateDA
    [decimal]$otherAssets = $septOtherAssetsNetOfLongLiabilities + $bookJV * (1 - $tax)
    [decimal]$equity = $septEquity + ($tenderDebt - $tenderCash) + $bookJV * (1 - $tax) + $partialQuarterIncome
    [decimal]$previousPremium = 115.244 + $q4.Individual + $q4.GroupMA + $q4.PDP + $q4.Medicaid + $q4.OtherPremium
    [decimal]$prevRevenue = 121.670
    foreach ($key in @('Individual','GroupMA','PDP','Medicaid','OtherPremium','Service','PExt','RxExt','HExt','InvestYield')) { $prevRevenue += [decimal]$q4[$key] }
    $opening = [pscustomobject]@{ CashAssets=$cashAssets; WC=$wc; Property=$property; OtherAssets=$otherAssets; Debt=$debt; Equity=$equity; Revenue=$prevRevenue }
    if ([Math]::Abs($cashAssets + $wc + $property + $otherAssets - $debt - $equity) -gt [decimal]0.00000001) { throw 'Tender and stub bridge does not reconcile.' }
    [decimal]$prevExternal = 4.880 + $q4.PExt + $q4.RxExt + $q4.HExt
    [decimal]$discount = 1
    [decimal]$pv = 0
    [decimal]$taxLosses = 0
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorFiscal = $null

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$phase = $i / [decimal]9
        $cy = Get-FiscalOperations $caseSpec $i $inputs
        $o = [ordered]@{}
        foreach ($key in $cy.Keys) {
            if ($i -eq 0) {
                [decimal]$q4OfCY = [decimal]$cy[$key] / 4
                if ($key -eq 'MABenefits') { $q4OfCY += [decimal]1.38 }
                $o[$key] = [decimal]$cy[$key] + $stub * ([decimal]$q4[$key] - $q4OfCY)
            } else {
                $o[$key] = [decimal]$cy[$key] * (1 - $decWeight) + [decimal]$priorFiscal[$key] * $decWeight
            }
        }
        $priorFiscal = $cy
        if ($i -gt 0) { $o.InvestYield = 0 }
        $o.InvestYield += $cashAssets * [decimal]$inputs.Yield * (1 - $(if ($i -eq 0) { $decWeight } else { [decimal]0 }))
        $premium = $o.Individual + $o.GroupMA + $o.PDP + $o.Medicaid + $o.OtherPremium
        $external = $o.PExt + $o.RxExt + $o.HExt
        $internal = $o.PInt + $o.RxInt + $o.HInt
        $revenue = $premium + $o.Service + $external + $o.InvestYield
        # SBC is already included in Insurance, CenterWell and corporate expense.
        $insurance = $premium + $o.Service - $o.MABenefits - $o.OtherBenefits - $o.InsAdmin
        $centerWell = $external + $internal - $o.CWCosts
        $ebit = $insurance + $centerWell + $o.InvestYield - $o.Corporate - $o.DA
        $capexRate = [decimal]$caseSpec.Capex + $phase * ([decimal]$caseSpec.CapexEnd - [decimal]$caseSpec.Capex)
        $capex = $capexRate * $revenue * [decimal]$inputs.Capex
        $endClaims = ($o.MABenefits + $o.OtherBenefits) * [decimal]0.090
        $endWC = $premium * [decimal]0.028 - $endClaims
        if ($freeze -and $i -ge 5) {
            $pre = $rows[4]
            $ebit = $revenue * $pre.Margin
            $capex = $revenue * $pre.Capex / $pre.Revenue
            $o.DA = $revenue * $pre.DA / $pre.Revenue
            $endWC = $revenue * $pre.WC / $pre.Revenue
        }
        $deltaWC = $endWC - $wc
        [decimal]$capitalIntensity = [decimal]$inputs.Capital + [decimal]$caseSpec.RegAdd
        # Claim growth is normally re-matched with 85% operating assets. A shrinking insurer
        # releases only half of calculated volume capital in the first year of shrinkage.
        $premiumDelta = $premium - $previousPremium
        $capitalChange = $capitalIntensity * $premiumDelta
        if ($premiumDelta -lt 0) { $capitalChange /= 2 }
        $portfolioChange = [decimal]$inputs.ReserveMatch * ($endClaims - $claims) + $capitalChange
        $expansionInvestment = [decimal]$caseSpec.JV * (1 - [decimal]0.35 * $phase) + [decimal]0.15 * [Math]::Max([decimal]0, $external - $prevExternal)
        [decimal]$gentiva = 0
        if ($i -eq 0) { $gentiva = $inputs.Gentiva }
        $otherReinvestment = $portfolioChange + $expansionInvestment - $gentiva
        $netInvestment = $capex - $o.DA + $deltaWC + $otherReinvestment
        # Recognize disposal cash once. Sources and uses at the forecast financing share.
        $borrow = $finance * $netInvestment
        $interest = $debt * ([decimal]$caseSpec.DebtRate + [decimal]$inputs.DebtCoupon)
        $nonOperating = [decimal]0.058 * (1 - [decimal]0.55 * $phase) + [Math]::Max([decimal]0, $centerWell) * [decimal]0.010
        $pretax = $ebit - $interest
        [decimal]$taxBenefit = 0
        if ($i -lt 3 -and $pretax -gt 0) { $taxBenefit = [decimal]$caseSpec.NOL }
        # A portion of new losses is held for use against future eligible income.
        # In a diversified legal-entity book, a consolidated loss is only an approximation.
        [decimal]$taxable = $pretax
        if ($pretax -lt 0) { $taxLosses -= $pretax * [decimal]0.60 }
        if ($pretax -gt 0 -and $taxLosses -gt 0) {
            $lossUsed = [Math]::Min($taxLosses, $pretax * [decimal]0.80)
            $taxLosses -= $lossUsed
            $taxable -= $lossUsed
        }
        $cashTax = [Math]::Max([decimal]0, $taxable * $tax - $taxBenefit)
        $netIncome = $pretax - $cashTax - $nonOperating
        $ownerCash = $netIncome - $netInvestment + $borrow
        $discount /= 1 + $rate
        $pv += $ownerCash * $discount

        $debt += $borrow
        $cashAssets += $portfolioChange
        $property += $capex - $o.DA
        $otherAssets += $expansionInvestment - $gentiva
        $equity += $netIncome - $ownerCash
        $claims = $endClaims
        $wc = $endWC
        $investedCapital = $cashAssets + $wc + $property + $otherAssets
        if ([Math]::Abs($investedCapital - $debt - $equity) -gt [decimal]0.00000001) { throw "Unbalanced model: $id $i" }
        $rows.Add([pscustomobject]@{
            ID=$id; Period=$i+1; EndYear=2027+$i; Revenue=$revenue; Growth=$revenue/$prevRevenue-1; Margin=$ebit/$revenue;
            MA=$o.Individual+$o.GroupMA; Individual=$o.Individual; Group=$o.GroupMA; PDP=$o.PDP; Medicaid=$o.Medicaid; OtherPremium=$o.OtherPremium; Service=$o.Service;
            PExt=$o.PExt; RxExt=$o.RxExt; HExt=$o.HExt; Internal=$internal; CWCosts=$o.CWCosts; CWContribution=$centerWell;
            InsuranceContribution=$insurance; MABenefits=$o.MABenefits; OtherBenefits=$o.OtherBenefits; InsAdmin=$o.InsAdmin;
            PortfolioIncome=$o.InvestYield; Corporate=$o.Corporate; EBIT=$ebit; Interest=$interest; Tax=$cashTax; OtherEarningsCharge=$nonOperating; NI=$netIncome; SBC=$o.SBC;
            DA=$o.DA; Capex=$capex; DeltaWC=$deltaWC; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; Borrow=$borrow; OCF=$ownerCash; PV=$ownerCash*$discount;
            Portfolio=$cashAssets; Claims=$claims; WC=$wc; Property=$property; OtherCapital=$otherAssets; IC=$investedCapital; Debt=$debt; Equity=$equity
        })
        $previousPremium = $premium
        $prevExternal = $external
        $prevRevenue = $revenue
    }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $nopat = $terminalEBIT * (1 - $tax)
    $terminalInvestment = $g / $returnNew * $nopat
    $terminalBorrow = $finance * $terminalInvestment
    $terminalInterest = $debt * ([decimal]$caseSpec.DebtRate + [decimal]$inputs.DebtCoupon)
    $terminalPreTax = $terminalEBIT - $terminalInterest
    $terminalNI = $terminalPreTax - [Math]::Max([decimal]0, $terminalPreTax * $tax) - $last.OtherEarningsCharge * (1 + $g)
    $terminalOCF = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOCF / ($rate - $g)
    $unfloored = ($pv + $terminalValue * $discount + $excess) / $shares
    return [pscustomobject]@{
        ID=$id; Probability=[decimal]$caseSpec.P; Opening=$opening; Rows=$rows; R=$returnNew; Rate=$rate; G=$g; ReinvestmentShare=$g/$returnNew;
        PVOperating=$pv; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; NOPAT=$nopat; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest;
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOCF; TerminalValue=$terminalValue; PVTerminal=$terminalValue*$discount;
        Raw=$unfloored; Value=[Math]::Max([decimal]0,$unfloored)
    }
}

function Get-Recovery([decimal]$openingEquity, [decimal]$rate) {
    [decimal]$residual = $openingEquity - $noncontrollingOpening - $recoveryGoodwill - $recoveryServiceAndOtherHaircuts - $recoveryIncrementalClaimsAndAudit - $recoveryCostsAndLeakage
    [decimal]$discount = 1
    foreach ($period in 1..$recoveryPeriod) { $discount /= 1 + $rate }
    [decimal]$unfloored = $residual * $discount / $shares
    return [pscustomobject]@{ID='E'; Probability=$probabilityE; Residual=$residual; Raw=$unfloored; Value=[Math]::Max([decimal]0,$unfloored)}
}

function Get-Weighted($inputs) {
    [decimal]$total = 0
    [decimal]$openingEquity = 0
    foreach ($caseID in $plan.Keys) {
        $outcome = Get-Outcome $caseID $inputs $baseRate $false $false
        $openingEquity = $outcome.Opening.Equity
        $total += $outcome.Probability * $outcome.Value
    }
    return $total + $probabilityE * (Get-Recovery $openingEquity $baseRate).Value
}

$base = @{}
foreach ($range in $ranges) {
    $base[$range.Key] = [decimal]$range.Final
    if ($BeforeResearch) { $base[$range.Key] = [decimal]$range.Base }
}
[decimal]$probability = $probabilityE
foreach ($id in $plan.Keys) { $probability += [decimal]$plan[$id].P }
if ($probability -ne 1) { throw 'Outcome probabilities must sum to one.' }
$valuations = @(foreach ($id in $plan.Keys) { Get-Outcome $id $base $baseRate $false $false })
$weighted = Get-Weighted $base
[decimal]$historicalRoc = [decimal]2.704 * (1 - $base.Tax) / (($priorDebt2024 + $priorDebt2025 + $priorEquity2024 + $priorEquity2025) / [decimal]2)
[decimal]$benchmarkRoc = $benchmarkEBIT * (1 - $base.Tax) / (($benchmarkEquity + $benchmarkDebt) / [decimal]2)
$recovery = Get-Recovery $valuations[0].Opening.Equity $baseRate
$evidence = @(foreach ($range in $ranges) {
    $low = $base.Clone(); $low[$range.Key] = [decimal]$range.Low
    $high = $base.Clone(); $high[$range.Key] = [decimal]$range.High
    $lowValue = Get-Weighted $low; $highValue = Get-Weighted $high
    [pscustomobject]@{Key=$range.Key; Base=$base[$range.Key]; Low=$range.Low; High=$range.High; LowValue=$lowValue; HighValue=$highValue; Spread=[Math]::Abs($highValue-$lowValue)}
}) | Sort-Object -Property Spread -Descending
$sensitivities = @(foreach ($id in $plan.Keys) {
    [pscustomobject]@{ID=$id;
        Minus=(Get-Outcome $id $base ($baseRate-[decimal]0.01) $false $false).Value;
        Plus=(Get-Outcome $id $base ($baseRate+[decimal]0.01) $false $false).Value;
        NoBorrow=(Get-Outcome $id $base $baseRate $true $false).Value;
        PreFade=(Get-Outcome $id $base $baseRate $false $true).Value}
}) + [pscustomobject]@{ID='E'; Minus=(Get-Recovery $valuations[0].Opening.Equity ($baseRate-[decimal]0.01)).Value;
    Plus=(Get-Recovery $valuations[0].Opening.Equity ($baseRate+[decimal]0.01)).Value; NoBorrow=$recovery.Value; PreFade=$recovery.Value}
'Decimal check 0.64. r={0:P2}, leverage={1:P5}, excess={2:N3}bn, weighted=${3:N2}' -f $baseRate, $debtShare, $excess, $weighted
'FY25 Humana after-tax ROIC {0:P2}. FY24 UnitedHealth comparison {1:P2}. E raw residual {2:N3}bn, discounted unfloored ${3:N2}, common value ${4:N2}.' -f $historicalRoc, $benchmarkRoc, $recovery.Residual, $recovery.Raw, $recovery.Value
$valuations[0].Opening | Format-List
$valuations | Select-Object ID,Probability,R,ReinvestmentShare,PVOperating,PVTerminal,TerminalRevenue,TerminalEBIT,NOPAT,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalOCF,Raw,Value | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize
$evidence | Format-Table -AutoSize
foreach ($valuation in $valuations) {
    $valuation.Rows | Select-Object Period,Revenue,Growth,Margin,EBIT,NI,NetInvestment,Borrow,OCF,IC,Debt,Equity | Format-Table -AutoSize
}
if ($Save) {
    $suffix = if ($BeforeResearch) { 'initial' } else { 'final' }
    $valuations | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedules-$suffix.csv") -Encoding UTF8 -NoTypeInformation
    ($valuations + $recovery) | Select-Object * -ExcludeProperty Rows,Opening | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-values-$suffix.csv") -Encoding UTF8 -NoTypeInformation
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-sensitivities-$suffix.csv") -Encoding UTF8 -NoTypeInformation
    $evidence | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-evidence-$suffix.csv") -Encoding UTF8 -NoTypeInformation
}
