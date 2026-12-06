# BBW refute-stage independent recomputation
# Monetary inputs and outputs are USD millions except per-share values.
# Percentages are decimals. Period t ends t years after 2026-11-14.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---- Common inputs stated in the model ----
$valuationDate = [datetime]'2026-11-14'
$treasury10Y = [decimal]0.0515
$impliedERP = [decimal]0.0441
$hurdle = $treasury10Y + $impliedERP
$shares = [decimal]12.330489
$taxRate = [decimal]0.24
$reportedExcessAssets = [decimal]0

# Latest reported balance sheet, 2026-08-01
$operatingCash = [decimal]13.601
$openingOWCAtAugust = [decimal]71.686
$netPPEAtAugust = [decimal]79.058
$netLeasePosition = [decimal]-5.751
$debt = [decimal]0
$guidedFY26Capex = [decimal]25
$guidedFY26DA = [decimal]17
$reportedH1Capex = [decimal]15.421
$reportedH1DA = [decimal]8.114
$stubDays = [decimal]105
$halfYearDays = [decimal]182
$openingNetPPE = $netPPEAtAugust +
    ($guidedFY26Capex - $reportedH1Capex) * $stubDays / $halfYearDays -
    ($guidedFY26DA - $reportedH1DA) * $stubDays / $halfYearDays
$openingIC = $operatingCash + $openingOWCAtAugust + $openingNetPPE + $netLeasePosition
$financingShare = $debt / $openingIC

# Period-one seasonal bridge inputs
$remainingCurrentQ4 = [decimal]78 / [decimal]91
$modelDTCQ4Share = [decimal]0.30
$modelThirdQ4Share = [decimal]0.20
$fy25ThirdRevenue = [decimal]43.876

# Reported segment seasonality that the model did not use. FY2024 and FY2025
# Q4 are annual segment revenue less the reported first 39 weeks.
$fy24DTCQ4Share = ([decimal]460.325 - [decimal]320.826) / [decimal]460.325
$fy25DTCQ4Share = ([decimal]485.956 - [decimal]346.492) / [decimal]485.956
$fy24ThirdQ4Share = (([decimal]31.387 + [decimal]4.692) - ([decimal]21.858 + [decimal]3.274)) / ([decimal]31.387 + [decimal]4.692)
$fy25ThirdQ4Share = (([decimal]38.750 + [decimal]5.126) - ([decimal]25.192 + [decimal]3.637)) / ([decimal]38.750 + [decimal]5.126)
$reportedDTCQ4Share = ($fy24DTCQ4Share + $fy25DTCQ4Share) / [decimal]2
$reportedThirdQ4Share = ($fy24ThirdQ4Share + $fy25ThirdQ4Share) / [decimal]2

# Prior-year same-quarter broad OWC, used only as an unresolved opening-WC test.
$aug2025OWC = [decimal]81.758 + [decimal]13.526 + [decimal]10.026 + [decimal]8.045 + [decimal]6.021 -
    [decimal]16.659 - [decimal]19.110 - [decimal]14.343 - [decimal]3.964 - [decimal]1.406
$nov2025OWC = [decimal]83.275 + [decimal]15.566 + [decimal]11.568 + [decimal]7.916 + [decimal]6.428 -
    [decimal]17.442 - [decimal]19.853 - [decimal]14.163 - [decimal]4.792 - [decimal]1.418
$priorYearQ3OWCChange = $nov2025OWC - $aug2025OWC
$seasonalOpeningOWCTest = $openingOWCAtAugust + $priorYearQ3OWCChange

# ---- TTM bridge re-derivation from the annual and interim filings ----
$fyRevenue = [decimal]529.832; $cytdRevenue = [decimal]240.561; $pytdRevenue = [decimal]252.642
$fyNI = [decimal]52.203; $cytdNI = [decimal]27.059; $pytdNI = [decimal]27.686
$fyDA = [decimal]14.952; $cytdDA = [decimal]8.114; $pytdDA = [decimal]7.368
$fyCapex = [decimal]25.545; $cytdCapex = [decimal]15.421; $pytdCapex = [decimal]6.328
$fySelectedWCInvestment = [decimal]4.828
$cytdSelectedWCInvestment = [decimal]8.477
$pytdSelectedWCInvestment = [decimal]3.301

$ttmRevenue = $fyRevenue + $cytdRevenue - $pytdRevenue
$ttmNI = $fyNI + $cytdNI - $pytdNI
$ttmDA = $fyDA + $cytdDA - $pytdDA
$ttmCapex = $fyCapex + $cytdCapex - $pytdCapex
$ttmSelectedWCInvestment = $fySelectedWCInvestment + $cytdSelectedWCInvestment - $pytdSelectedWCInvestment
$reportedTTMOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmSelectedWCInvestment

# Disclosed cash-flow adjustments omitted from the research bridge.
$ttmLeaseCashAdjustment = [decimal]-0.698 + [decimal]-0.399 - [decimal]-0.481
$ttmFilmCashAdjustment = [decimal]-0.272 + [decimal]-0.066 - [decimal]0
$ttmDeferredTaxAdjustment = [decimal]0.339 + [decimal]0.165 - [decimal]-0.383
$ttmAllowanceAdjustment = [decimal]0.427 + [decimal]-0.044 - [decimal]-0.027
$ttmDisposalAdjustment = [decimal]-0.001 + [decimal]-0.017 - [decimal]-0.017
$ttmAdditionalCashAdjustment = $ttmLeaseCashAdjustment + $ttmFilmCashAdjustment +
    $ttmDeferredTaxAdjustment + $ttmAllowanceAdjustment + $ttmDisposalAdjustment
$correctedOtherReinvestment = -$ttmAdditionalCashAdjustment
$correctedTTMOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmSelectedWCInvestment - $correctedOtherReinvestment
$tariffNormalizationAfterTax = [decimal]7 * ([decimal]1 - [decimal]0.238)
$correctedNormalizedTTMOwnerCash = $correctedTTMOwnerCash - $tariffNormalizationAfterTax

# Latest-quarter comparator: replace the unusual net SBC credit with the
# five-year median normal SBC/revenue ratio, rather than merely setting SBC to zero.
$q2Revenue = [decimal]115.291
$q2ReportedPretax = [decimal]11.631
$q2InterestIncome = [decimal]0.552
$q2UnusualSBCCredit = [decimal]0.800
$medianHistoricalSBCRatio = [decimal]0.0055
$normalQ2SBC = $q2Revenue * $medianHistoricalSBCRatio
$modelQ2NormalizedPretax = $q2ReportedPretax - $q2InterestIncome - $q2UnusualSBCCredit
$correctedQ2NormalizedPretax = $modelQ2NormalizedPretax - $normalQ2SBC

# Five-year reported history used to re-test the model's capex, D&A, WC and SBC
# ranges. Dollar inputs below are converted from the filings' USD thousands.
$history = @(
    [pscustomobject]@{FY='FY2021';Revenue=[decimal]411.522;Pretax=[decimal]50.710;DA=[decimal]12.276;Capex=[decimal]8.130;SBC=[decimal]2.631;WCInvestment=[decimal]18.089},
    [pscustomobject]@{FY='FY2022';Revenue=[decimal]467.937;Pretax=[decimal]61.924;DA=[decimal]12.482;Capex=[decimal]13.634;SBC=[decimal]2.559;WCInvestment=[decimal]7.680},
    [pscustomobject]@{FY='FY2023';Revenue=[decimal]486.114;Pretax=[decimal]66.329;DA=[decimal]13.657;Capex=[decimal]18.295;SBC=[decimal]2.089;WCInvestment=[decimal]-4.368},
    [pscustomobject]@{FY='FY2024';Revenue=[decimal]496.404;Pretax=[decimal]67.141;DA=[decimal]14.772;Capex=[decimal]19.317;SBC=[decimal]2.175;WCInvestment=[decimal]20.393},
    [pscustomobject]@{FY='FY2025';Revenue=[decimal]529.832;Pretax=[decimal]67.227;DA=[decimal]14.952;Capex=[decimal]25.545;SBC=[decimal]2.930;WCInvestment=[decimal]4.828}
)

# ---- Outcome drivers, copied as assumptions rather than schedule results ----
$cases = @(
    [pscustomobject]@{
        ID='O1'; Name='Destination revival'; Probability=[decimal]0.28; FY26Revenue=[decimal]525; P1DTCGrowth=[decimal]0.05; P1ThirdGrowth=[decimal]0.08
        DTCGrowthHigh=[decimal]0.05; ThirdGrowthHigh=[decimal]0.08; DTCGrowth6=[decimal]0.03; DTCGrowth10=[decimal]0.03; ThirdGrowth6=[decimal]0.05; ThirdGrowth10=[decimal]0.05; G=[decimal]0.03
        DTCCM1=[decimal]0.25; DTCCM5=[decimal]0.255; DTCCM10=[decimal]0.255; ThirdCM1=[decimal]0.50; ThirdCM5=[decimal]0.50; ThirdCM10=[decimal]0.49
        OH1=[decimal]0.15; OH5=[decimal]0.152; OH10=[decimal]0.153; DA5=[decimal]0.030; DA10=[decimal]0.030
        Capex1=[decimal]0.050; Capex5=[decimal]0.045; Capex10=[decimal]0.040; OWC1=[decimal]0.140; OWC5=[decimal]0.140; OWC10=[decimal]0.135
    },
    [pscustomobject]@{
        ID='O2'; Name='Partner platform'; Probability=[decimal]0.24; FY26Revenue=[decimal]512.5; P1DTCGrowth=[decimal]0.01; P1ThirdGrowth=[decimal]0.12
        DTCGrowthHigh=[decimal]0.01; ThirdGrowthHigh=[decimal]0.12; DTCGrowth6=[decimal]0.005; DTCGrowth10=[decimal]0.005; ThirdGrowth6=[decimal]0.08; ThirdGrowth10=[decimal]0.045; G=[decimal]0.025
        DTCCM1=[decimal]0.24; DTCCM5=[decimal]0.24; DTCCM10=[decimal]0.24; ThirdCM1=[decimal]0.50; ThirdCM5=[decimal]0.52; ThirdCM10=[decimal]0.51
        OH1=[decimal]0.15; OH5=[decimal]0.145; OH10=[decimal]0.143; DA5=[decimal]0.028; DA10=[decimal]0.026
        Capex1=[decimal]0.040; Capex5=[decimal]0.034; Capex10=[decimal]0.031; OWC1=[decimal]0.145; OWC5=[decimal]0.150; OWC10=[decimal]0.155
    },
    [pscustomobject]@{
        ID='O3'; Name='Mature plateau'; Probability=[decimal]0.36; FY26Revenue=[decimal]505; P1DTCGrowth=[decimal]0.00; P1ThirdGrowth=[decimal]0.04
        DTCGrowthHigh=[decimal]0.00; ThirdGrowthHigh=[decimal]0.04; DTCGrowth6=[decimal]0.01; DTCGrowth10=[decimal]0.01; ThirdGrowth6=[decimal]0.03; ThirdGrowth10=[decimal]0.03; G=[decimal]0.02
        DTCCM1=[decimal]0.235; DTCCM5=[decimal]0.235; DTCCM10=[decimal]0.225; ThirdCM1=[decimal]0.48; ThirdCM5=[decimal]0.48; ThirdCM10=[decimal]0.47
        OH1=[decimal]0.15; OH5=[decimal]0.153; OH10=[decimal]0.162; DA5=[decimal]0.030; DA10=[decimal]0.030
        Capex1=[decimal]0.040; Capex5=[decimal]0.040; Capex10=[decimal]0.040; OWC1=[decimal]0.140; OWC5=[decimal]0.140; OWC10=[decimal]0.138
    },
    [pscustomobject]@{
        ID='O4'; Name='Brand erosion'; Probability=[decimal]0.12; FY26Revenue=[decimal]500; P1DTCGrowth=[decimal]-0.04; P1ThirdGrowth=[decimal]-0.02
        DTCGrowthHigh=[decimal]-0.04; ThirdGrowthHigh=[decimal]-0.02; DTCGrowth6=[decimal]-0.01; DTCGrowth10=[decimal]-0.01; ThirdGrowth6=[decimal]0; ThirdGrowth10=[decimal]0; G=[decimal]0.01
        DTCCM1=[decimal]0.16; DTCCM5=[decimal]0.165; DTCCM10=[decimal]0.165; ThirdCM1=[decimal]0.35; ThirdCM5=[decimal]0.36; ThirdCM10=[decimal]0.35
        OH1=[decimal]0.152; OH5=[decimal]0.153; OH10=[decimal]0.152; DA5=[decimal]0.030; DA10=[decimal]0.027
        Capex1=[decimal]0; Capex5=[decimal]0.035; Capex10=[decimal]0.030; OWC1=[decimal]0.145; OWC5=[decimal]0.125; OWC10=[decimal]0.115
    }
)

function Get-P1Revenue {
    param([decimal]$FY26Revenue,[decimal]$Growth,[decimal]$Q4Share)
    $fy27Revenue = $FY26Revenue * ([decimal]1 + $Growth)
    return $fy27Revenue + $remainingCurrentQ4 * $Q4Share * ($FY26Revenue - $fy27Revenue)
}

function Get-ThreePoint {
    param([int]$Year,[decimal]$P1,[decimal]$P5,[decimal]$P10)
    if ($Year -le 5) { return $P1 + ($P5-$P1)*[decimal]($Year-1)/[decimal]4 }
    return $P5 + ($P10-$P5)*[decimal]($Year-5)/[decimal]5
}

function Get-TwoPoint {
    param([int]$Year,[decimal]$P6,[decimal]$P10)
    return $P6 + ($P10-$P6)*[decimal]($Year-6)/[decimal]4
}

function Invoke-Recheck {
    param(
        [pscustomobject]$Case,
        [decimal]$DiscountRate=$hurdle,
        [decimal]$DTCQ4Share=$modelDTCQ4Share,
        [decimal]$ThirdQ4Share=$modelThirdQ4Share,
        [decimal]$OpeningOWC=$openingOWCAtAugust,
        [decimal]$ExcessAssets=$reportedExcessAssets,
        [bool]$HoldPreFade=$false
    )

    $fy26DTC = [decimal]$Case.FY26Revenue - $fy25ThirdRevenue
    $p1DTC = Get-P1Revenue $fy26DTC ([decimal]$Case.P1DTCGrowth) $DTCQ4Share
    $p1Third = Get-P1Revenue $fy25ThirdRevenue ([decimal]$Case.P1ThirdGrowth) $ThirdQ4Share
    if ($Case.ID -eq 'O4') { $Case.Capex1 = [decimal]25 / ($p1DTC+$p1Third) }

    $rows = [System.Collections.Generic.List[object]]::new()
    $priorDTC=[decimal]0; $priorThird=[decimal]0; $priorOWC=$OpeningOWC
    $priorPPE=$openingNetPPE; $priorDebt=$debt; $priorOwnerCapital=$operatingCash+$OpeningOWC+$openingNetPPE+$netLeasePosition-$debt
    $pvExplicit=[decimal]0; $factor=[decimal]1

    foreach ($year in 1..10) {
        if ($year -eq 1) {
            $dtc=$p1DTC; $third=$p1Third
        } else {
            if ($year -le 5 -or $HoldPreFade) {
                $dtcGrowth=[decimal]$Case.DTCGrowthHigh; $thirdGrowth=[decimal]$Case.ThirdGrowthHigh
            } else {
                $dtcGrowth=Get-TwoPoint $year ([decimal]$Case.DTCGrowth6) ([decimal]$Case.DTCGrowth10)
                $thirdGrowth=Get-TwoPoint $year ([decimal]$Case.ThirdGrowth6) ([decimal]$Case.ThirdGrowth10)
            }
            $dtc=$priorDTC*([decimal]1+$dtcGrowth); $third=$priorThird*([decimal]1+$thirdGrowth)
        }
        $revenue=$dtc+$third

        if ($HoldPreFade -and $year -ge 6) {
            $dtcCM=[decimal]$Case.DTCCM5; $thirdCM=[decimal]$Case.ThirdCM5; $oh=[decimal]$Case.OH5
            $daRatio=[decimal]$Case.DA5; $capexRatio=[decimal]$Case.Capex5; $owcRatio=[decimal]$Case.OWC5
        } else {
            $dtcCM=Get-ThreePoint $year ([decimal]$Case.DTCCM1) ([decimal]$Case.DTCCM5) ([decimal]$Case.DTCCM10)
            $thirdCM=Get-ThreePoint $year ([decimal]$Case.ThirdCM1) ([decimal]$Case.ThirdCM5) ([decimal]$Case.ThirdCM10)
            $oh=Get-ThreePoint $year ([decimal]$Case.OH1) ([decimal]$Case.OH5) ([decimal]$Case.OH10)
            $da1=$guidedFY26DA/($p1DTC+$p1Third)
            $daRatio=Get-ThreePoint $year $da1 ([decimal]$Case.DA5) ([decimal]$Case.DA10)
            $capexRatio=Get-ThreePoint $year ([decimal]$Case.Capex1) ([decimal]$Case.Capex5) ([decimal]$Case.Capex10)
            $owcRatio=Get-ThreePoint $year ([decimal]$Case.OWC1) ([decimal]$Case.OWC5) ([decimal]$Case.OWC10)
        }

        $nopatPretax=$dtc*$dtcCM+$third*$thirdCM-$revenue*$oh
        $interest=$priorDebt*[decimal]0
        $pretax=$nopatPretax-$interest
        $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
        $ni=$pretax-$tax
        $da=$revenue*$daRatio; $capex=$revenue*$capexRatio; $owc=$revenue*$owcRatio
        $wcInvestment=$owc-$priorOWC; $otherReinvestment=[decimal]0
        $netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        $netBorrowing=$financingShare*$netInvestment
        $endingDebt=$priorDebt+$netBorrowing
        $ownerCash=$ni+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        $endingPPE=$priorPPE+$capex-$da
        $ic=$operatingCash+$owc+$endingPPE+$netLeasePosition
        $ownerCapital=$ic-$endingDebt

        $expectedOwnerCapital=$priorOwnerCapital+$ni-$ownerCash
        if ([math]::Abs([decimal]($ownerCapital-$expectedOwnerCapital)) -gt [decimal]0.000000001) { throw "$($Case.ID) owner-capital roll failed in P$year" }
        if ([math]::Abs([decimal]($ic-($endingDebt+$ownerCapital))) -gt [decimal]0.000000001) { throw "$($Case.ID) balance sheet failed in P$year" }
        if ([math]::Abs([decimal](($ic-($priorDebt+$priorOwnerCapital))-$netInvestment)) -gt [decimal]0.000000001) { throw "$($Case.ID) invested-capital roll failed in P$year" }

        $factor=$factor*([decimal]1+$DiscountRate)
        $pv=$ownerCash/$factor; $pvExplicit+=$pv
        $rows.Add([pscustomobject]@{Year=$year;EndDate=$valuationDate.AddYears($year).ToString('yyyy-MM-dd');DTC=$dtc;Third=$third;Revenue=$revenue;Pretax=$pretax;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;OWC=$owc;WCInvestment=$wcInvestment;OwnerCash=$ownerCash;PPE=$endingPPE;Debt=$endingDebt;OwnerCapital=$ownerCapital;IC=$ic;PV=$pv})
        $priorDTC=$dtc; $priorThird=$third; $priorOWC=$owc; $priorPPE=$endingPPE; $priorDebt=$endingDebt; $priorOwnerCapital=$ownerCapital
    }

    $p10=$rows[9]; $g=[decimal]$Case.G
    $dtc11=[decimal]$p10.DTC*([decimal]1+$g); $third11=[decimal]$p10.Third*([decimal]1+$g); $revenue11=$dtc11+$third11
    if ($HoldPreFade) {
        $dtcCM11=[decimal]$Case.DTCCM5; $thirdCM11=[decimal]$Case.ThirdCM5; $oh11=[decimal]$Case.OH5
        $daRatio11=[decimal]$Case.DA5; $capexRatio11=[decimal]$Case.Capex5; $owcRatio11=[decimal]$Case.OWC5
    } else {
        $dtcCM11=[decimal]$Case.DTCCM10; $thirdCM11=[decimal]$Case.ThirdCM10; $oh11=[decimal]$Case.OH10
        $daRatio11=[decimal]$Case.DA10; $capexRatio11=[decimal]$Case.Capex10; $owcRatio11=[decimal]$Case.OWC10
    }
    $pretax11=$dtc11*$dtcCM11+$third11*$thirdCM11-$revenue11*$oh11
    $tax11=if($pretax11 -gt 0){$pretax11*$taxRate}else{[decimal]0}; $ni11=$pretax11-$tax11
    $da11=$revenue11*$daRatio11; $capex11=$revenue11*$capexRatio11; $owc11=$revenue11*$owcRatio11
    $wcInvestment11=$owc11-[decimal]$p10.OWC; $netInvestment11=$capex11-$da11+$wcInvestment11
    $netBorrowing11=$financingShare*$netInvestment11
    $ownerCash11=$ni11+$da11-$capex11-$wcInvestment11+$netBorrowing11
    $terminalValue10=$ownerCash11/($DiscountRate-$g); $pvTerminal=$terminalValue10/$factor
    $equityValue=$pvExplicit+$pvTerminal+$ExcessAssets; $perShare=[math]::Max([decimal]0,$equityValue)/$shares
    $ic11=$operatingCash+$owc11+([decimal]$p10.PPE+$capex11-$da11)+$netLeasePosition
    $balanceSheetRONIC=($ni11-[decimal]$p10.NI)/($ic11-[decimal]$p10.IC)
    $reinvestmentRate=$netInvestment11/$ni11; $growthRONIC=$g/$reinvestmentRate

    return [pscustomobject]@{ID=$Case.ID;Name=$Case.Name;Probability=$Case.Probability;Rows=$rows.ToArray();PVExplicit=$pvExplicit;TerminalRevenue=$revenue11;TerminalNI=$ni11;TerminalDA=$da11;TerminalCapex=$capex11;TerminalOWC=$owc11;TerminalWCInvestment=$wcInvestment11;TerminalOwnerCash=$ownerCash11;TerminalValue10=$terminalValue10;PVTerminal=$pvTerminal;EquityValue=$equityValue;PerShare=$perShare;ReinvestmentRate=$reinvestmentRate;GrowthRONIC=$growthRONIC;BalanceSheetRONIC=$balanceSheetRONIC}
}

# Known-value tests and probability check
$decimalTest=[decimal]1/[decimal]8
if($decimalTest -ne [decimal]0.125){throw 'Decimal test failed'}
if($hurdle -ne [decimal]0.0956){throw 'Rate test failed'}
$probabilityTotal=[decimal](($cases|Measure-Object Probability -Sum).Sum)
if($probabilityTotal -ne [decimal]1){throw 'Probability total failed'}

"Decimal test: 1/8 = {0}; hurdle = {1:P4}; probability = {2:N9}" -f $decimalTest,$hurdle,$probabilityTotal
"TTM|Line|FY2025|CYTD|PYTD|TTM"
"TTM|Revenue|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $fyRevenue,$cytdRevenue,$pytdRevenue,$ttmRevenue
"TTM|Net income|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $fyNI,$cytdNI,$pytdNI,$ttmNI
"TTM|D&A|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $fyDA,$cytdDA,$pytdDA,$ttmDA
"TTM|Capex|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $fyCapex,$cytdCapex,$pytdCapex,$ttmCapex
"TTM|Selected WC investment|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $fySelectedWCInvestment,$cytdSelectedWCInvestment,$pytdSelectedWCInvestment,$ttmSelectedWCInvestment
"TTM omitted adjustments: lease {0:N3}; film {1:N3}; deferred tax {2:N3}; allowance {3:N3}; disposal {4:N3}; net cash adjustment {5:N3}" -f $ttmLeaseCashAdjustment,$ttmFilmCashAdjustment,$ttmDeferredTaxAdjustment,$ttmAllowanceAdjustment,$ttmDisposalAdjustment,$ttmAdditionalCashAdjustment
"TTM owner cash: reported bridge {0:N3}; corrected other reinvestment {1:N3}; corrected {2:N3}; corrected tariff-normalized {3:N3}" -f $reportedTTMOwnerCash,$correctedOtherReinvestment,$correctedTTMOwnerCash,$correctedNormalizedTTMOwnerCash
"Q2 comparator: model normalized pretax {0:N3} ({1:P3}); normal SBC {2:N3}; corrected {3:N3} ({4:P3})" -f $modelQ2NormalizedPretax,($modelQ2NormalizedPretax/$q2Revenue),$normalQ2SBC,$correctedQ2NormalizedPretax,($correctedQ2NormalizedPretax/$q2Revenue)
foreach($h in $history){
    "HISTORY|{0}|Pretax margin {1:P3}|D&A/revenue {2:P3}|Capex/revenue {3:P3}|WC/revenue {4:P3}|SBC/revenue {5:P3}" -f $h.FY,($h.Pretax/$h.Revenue),($h.DA/$h.Revenue),($h.Capex/$h.Revenue),($h.WCInvestment/$h.Revenue),($h.SBC/$h.Revenue)
}
"Reported Q4 shares: FY24 DTC {0:P3}, third {1:P3}; FY25 DTC {2:P3}, third {3:P3}; two-year averages {4:P3}, {5:P3}" -f $fy24DTCQ4Share,$fy24ThirdQ4Share,$fy25DTCQ4Share,$fy25ThirdQ4Share,$reportedDTCQ4Share,$reportedThirdQ4Share
"OWC test: Aug-2025 {0:N3}; Nov-2025 {1:N3}; change {2:N3}; current test opening {3:N3}" -f $aug2025OWC,$nov2025OWC,$priorYearQ3OWCChange,$seasonalOpeningOWCTest

$reportedRounded=@{O1=[decimal]57.55;O2=[decimal]53.51;O3=[decimal]31.68;O4=[decimal]7.36}
$baseResults=[System.Collections.Generic.List[object]]::new()
$weighted=[decimal]0
foreach($case in $cases){
    $base=Invoke-Recheck $case
    $seasonality=Invoke-Recheck $case -DTCQ4Share $reportedDTCQ4Share -ThirdQ4Share $reportedThirdQ4Share
    $openingWC=Invoke-Recheck $case -OpeningOWC $seasonalOpeningOWCTest
    $excessCash=Invoke-Recheck $case -ExcessAssets ([decimal]3.601)
    $preFade=Invoke-Recheck $case -HoldPreFade $true
    $lowRate=Invoke-Recheck $case -DiscountRate ($hurdle-[decimal]0.01)
    $highRate=Invoke-Recheck $case -DiscountRate ($hurdle+[decimal]0.01)
    $weighted += [decimal]$case.Probability*[decimal]$base.PerShare
    $baseResults.Add($base)
    "RECHECK|{0}|reported {1:C2}|recomputed {2:C4}|diff-to-reported {3:C4}|P1 revenue {4:N3}|P1 margin {5:P3}|terminal revenue {6:N3}|terminal owner cash {7:N3}|growth RONIC {8:P3}|BS RONIC {9:P3}" -f $case.ID,$reportedRounded[$case.ID],$base.PerShare,($base.PerShare-$reportedRounded[$case.ID]),$base.Rows[0].Revenue,($base.Rows[0].Pretax/$base.Rows[0].Revenue),$base.TerminalRevenue,$base.TerminalOwnerCash,$base.GrowthRONIC,$base.BalanceSheetRONIC
    "TESTS|{0}|reported-seasonality {1:C4} ({2:C4})|opening-WC {3:C4} ({4:C4})|3.601 excess {5:C4} ({6:C4})|pre-fade {7:C4}|r-100bp {8:C4}|r+100bp {9:C4}" -f $case.ID,$seasonality.PerShare,($seasonality.PerShare-$base.PerShare),$openingWC.PerShare,($openingWC.PerShare-$base.PerShare),$excessCash.PerShare,($excessCash.PerShare-$base.PerShare),$preFade.PerShare,$lowRate.PerShare,$highRate.PerShare
    foreach($row in $base.Rows){
        "ROW|{0}|{1}|Revenue {2:N3}|Pretax {3:N3}|NI {4:N3}|DA {5:N3}|Capex {6:N3}|WCInv {7:N3}|OwnerCash {8:N3}|Debt {9:N3}|OwnerCapital {10:N3}|IC {11:N3}|PV {12:N3}" -f $case.ID,$row.EndDate,$row.Revenue,$row.Pretax,$row.NI,$row.DA,$row.Capex,$row.WCInvestment,$row.OwnerCash,$row.Debt,$row.OwnerCapital,$row.IC,$row.PV
    }
}
"Weighted recomputed value: {0:C4}" -f $weighted
"Exact uniform per-share effects: 3.601 excess cash {0:C4}; prior-year Q3 OWC change at P1 {1:C4}" -f ([decimal]3.601/$shares),($priorYearQ3OWCChange/([decimal]1+$hurdle)/$shares)
