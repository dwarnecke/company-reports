$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Rocket Lab model-stage DCF. Monetary amounts are USD millions except per-share data.
# Valuation date: 2026-11-15. Period t ends on 11-15 in 2027 through 2036.
# Primary evidence inputs are stated in the accompanying model-stage report.

$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }

# Required common equity hurdle, with no intermediate rounding.
$treasury10y = [decimal]0.0515 # U.S. Treasury, 2026-11-13 nominal 10-year par yield
$impliedErp = [decimal]0.0441  # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
$r = $treasury10y + $impliedErp
$g = [decimal]0.025

$shares = [decimal]691.848784
$mergerShares = [decimal]41.259372
$currentOwnerShare = $shares / ($shares + $mergerShares)

# Research-stage excess assets, adjusted for an estimated $12m cash use between
# the 2026-09-30 balance sheet and 2026-11-15 valuation date. The estimate is
# one-half of Q3 operating cash flow less capex: (7.2 - 31.073) / 2 = -11.9365.
$postBalanceSheetBurn = [decimal]12.000
$excessStandalone = [decimal]3953.849 - $postBalanceSheetBurn
$excessDeal = [decimal]953.849 - $postBalanceSheetBurn

# Latest Rocket Lab operating invested capital and debt, 2026-09-30.
$rklbOperatingAssets = [decimal]118.311 + [decimal]124.361 + [decimal]280.885 + [decimal]121.413 +
    [decimal]410.083 + [decimal]307.849 + [decimal]301.420 + [decimal]112.449 +
    [decimal]12.155 + [decimal]65.509
$rklbOperatingLiabilities = [decimal]85.150 + [decimal]19.285 + [decimal]45.068 + [decimal]423.580 +
    [decimal]41.035 + [decimal]102.905 + [decimal]10.399 + [decimal]21.336
$rklbOpeningIC = $rklbOperatingAssets - $rklbOperatingLiabilities
$rklbDebt = [decimal]1.289 + [decimal]1.716 + [decimal]14.374
$baseL = $rklbDebt / $rklbOpeningIC

# Pro-forma combined operating invested capital from the S-4/A purchase-accounting
# balance sheet. Cash, securities, restricted cash and funded debt are excluded.
# The S-4/A balance sheet predates Iridium's July 2026 consolidation of Aireon, so
# add Aireon's acquired operating assets and liabilities and remove Iridium's
# former $36.3m Aireon equity-method investment. The acquisition values are from
# Iridium's Q3 2026 10-Q, Note 5.
$s4CombinedOperatingAssets = [decimal]217.404 + [decimal]97.331 + [decimal]330.401 + [decimal]128.690 +
    [decimal]2330.173 + [decimal]4649.753 + [decimal]2500.856 + [decimal]138.786 +
    [decimal]12.349 + [decimal]102.076
$s4CombinedOperatingLiabilities = [decimal]91.680 + [decimal]25.836 + [decimal]61.803 + [decimal]430.374 +
    [decimal]53.512 + [decimal]129.667 + [decimal]821.778 + [decimal]25.221
$aireonOperatingAssets = [decimal]25.212 + [decimal]8.507 + [decimal]161.935 + [decimal]285.100 +
    [decimal]43.665 + [decimal]167.172
$aireonOperatingLiabilities = [decimal]3.709 + [decimal]11.295 + [decimal]1.717 + [decimal]11.238
$formerAireonInvestment = [decimal]36.300
$combinedOperatingAssets = $s4CombinedOperatingAssets + $aireonOperatingAssets - $formerAireonInvestment
$combinedOperatingLiabilities = $s4CombinedOperatingLiabilities + $aireonOperatingLiabilities
$combinedOpeningIC = $combinedOperatingAssets - $combinedOperatingLiabilities
$combinedDebt = $rklbDebt + [decimal]2109.500
$dealL = $combinedDebt / $combinedOpeningIC

function D([double]$x) { return [decimal]$x }
function DA([double[]]$xs) { return @($xs | ForEach-Object { [decimal]$_ }) }

$periodEnds = @(1..10 | ForEach-Object { (Get-Date '2026-11-15').AddYears($_).ToString('yyyy-MM-dd') })

function New-Outcome {
    param(
        [string]$ID,[string]$Name,[decimal]$Probability,[bool]$Deal,
        [decimal[]]$EHCount,[decimal[]]$EHPrice,[decimal[]]$NCount,[decimal[]]$NPrice,
        [decimal[]]$SpaceRevenue,[decimal[]]$NetworkRevenue,[decimal[]]$EbitMargin,
        [decimal[]]$DA,[decimal[]]$Capex,[decimal[]]$WC,[decimal[]]$SbcRatio,
        [decimal[]]$TaxRate,[decimal[]]$MinimumTax,[decimal[]]$DebtRate,[decimal[]]$LPath,
        [decimal]$OpeningIC,[decimal]$OpeningDebt,[decimal]$ExcessAssets,
        [int]$RestructureYear = 0
    )
    return [pscustomobject]@{
        ID=$ID;Name=$Name;Probability=$Probability;Deal=$Deal;EHCount=$EHCount;EHPrice=$EHPrice;
        NCount=$NCount;NPrice=$NPrice;SpaceRevenue=$SpaceRevenue;NetworkRevenue=$NetworkRevenue;
        EbitMargin=$EbitMargin;DA=$DA;Capex=$Capex;WC=$WC;SbcRatio=$SbcRatio;
        TaxRate=$TaxRate;MinimumTax=$MinimumTax;DebtRate=$DebtRate;LPath=$LPath;
        OpeningIC=$OpeningIC;OpeningDebt=$OpeningDebt;ExcessAssets=$ExcessAssets;
        RestructureYear=$RestructureYear
    }
}

$ehPriceBase = DA @(10.8333333333,11.0,11.1,11.2,11.25,11.3,11.35,11.4,11.45,11.5)
$nPrice = DA @(0,70,70,70,70,70,71,71,72,72)
$combinedTax = DA @(0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324)
$standaloneTax = DA @(0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25)
$combinedMinTax = DA @(15,15,15,15,15,15,15,15,15,15)
$standaloneMinTax = DA @(5,5,5,5,5,5,5,5,5,5)
$combinedRates = DA @(0.0725,0.0700,0.0680,0.0650,0.0625,0.0625,0.0625,0.0625,0.0625,0.0625)
$combinedLPath = @($dealL,$dealL,$dealL,$dealL,$dealL,$dealL,$dealL,$dealL,$dealL,$dealL)
$baseLPath = @($baseL,$baseL,$baseL,$baseL,$baseL,$baseL,$baseL,$baseL,$baseL,$baseL)

$outcomes = @()

$outcomes += New-Outcome -ID 'I1' -Name 'Integrated Network' -Probability (D 0.32) -Deal $true `
    -EHCount (DA @(24,25,26,27,28,29,30,31,32,33)) -EHPrice $ehPriceBase `
    -NCount (DA @(0,1,3,5,7,9,10,11,12,12)) -NPrice $nPrice `
    -SpaceRevenue (DA @(940,1100,1270,1430,1580,1720,1830,1920,1980,2020)) `
    -NetworkRevenue (DA @(390,1070,1135,1205,1275,1355,1430,1500,1594,1634)) `
    -EbitMargin (DA @(-0.08,-0.02,0.04,0.09,0.14,0.17,0.19,0.205,0.21,0.21)) `
    -DA (DA @(113,400,410,420,430,440,450,460,455,450)) `
    -Capex (DA @(260,450,550,650,1000,900,800,750,700,650)) `
    -WC (DA @(90,80,60,50,50,40,30,20,15,10)) `
    -SbcRatio (DA @(0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.038,0.036,0.035)) `
    -TaxRate $combinedTax -MinimumTax $combinedMinTax -DebtRate $combinedRates -LPath $combinedLPath `
    -OpeningIC $combinedOpeningIC -OpeningDebt $combinedDebt -ExcessAssets $excessDeal

$outcomes += New-Outcome -ID 'I2' -Name 'Network Anchor' -Probability (D 0.28) -Deal $true `
    -EHCount (DA @(24,25,26,27,28,29,29,30,30,30)) -EHPrice $ehPriceBase `
    -NCount (DA @(0,0,1,1,0,0,0,0,0,0)) -NPrice $nPrice `
    -SpaceRevenue (DA @(940,1030,1100,1160,1210,1250,1280,1310,1330,1350)) `
    -NetworkRevenue (DA @(390,1070,1135,1205,1275,1355,1430,1500,1594,1634)) `
    -EbitMargin (DA @(-0.07,0.01,0.06,0.10,0.13,0.15,0.16,0.17,0.17,0.17)) `
    -DA (DA @(113,390,395,400,405,410,415,420,420,420)) `
    -Capex (DA @(240,400,420,450,900,800,700,620,570,540)) `
    -WC (DA @(80,60,40,30,25,20,15,10,8,5)) `
    -SbcRatio (DA @(0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.038,0.036,0.035)) `
    -TaxRate $combinedTax -MinimumTax $combinedMinTax -DebtRate $combinedRates -LPath $combinedLPath `
    -OpeningIC $combinedOpeningIC -OpeningDebt $combinedDebt -ExcessAssets $excessDeal

$distressRates = DA @(0.080,0.085,0.090,0.095,0.095,0.090,0.085,0.080,0.075,0.070)
$outcomes += New-Outcome -ID 'I3' -Name 'Merger Overreach' -Probability (D 0.15) -Deal $true `
    -EHCount (DA @(24,24,24,23,23,22,22,21,21,20)) -EHPrice $ehPriceBase `
    -NCount (DA @(0,0,1,1,0,0,0,0,0,0)) -NPrice $nPrice `
    -SpaceRevenue (DA @(900,940,950,950,950,960,970,980,990,1000)) `
    -NetworkRevenue (DA @(390,1000,1050,1100,1150,1200,1250,1300,1350,1400)) `
    -EbitMargin (DA @(-0.12,-0.08,-0.03,0.02,0.05,0.07,0.09,0.10,0.105,0.11)) `
    -DA (DA @(115,390,400,410,420,430,440,450,440,430)) `
    -Capex (DA @(280,450,500,550,950,850,750,650,580,540)) `
    -WC (DA @(100,80,50,30,20,10,5,5,5,5)) `
    -SbcRatio (DA @(0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.038,0.035)) `
    -TaxRate $combinedTax -MinimumTax $combinedMinTax -DebtRate $distressRates -LPath $combinedLPath `
    -OpeningIC $combinedOpeningIC -OpeningDebt $combinedDebt -ExcessAssets $excessDeal

$restructureRates = DA @(0.09,0.11,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14)
$outcomes += New-Outcome -ID 'I4' -Name 'Capital Restructuring' -Probability (D 0.03) -Deal $true `
    -EHCount (DA @(22,20,18,0,0,0,0,0,0,0)) -EHPrice $ehPriceBase `
    -NCount (DA @(0,0,0,0,0,0,0,0,0,0)) -NPrice $nPrice `
    -SpaceRevenue (DA @(860,1030,1050,0,0,0,0,0,0,0)) `
    -NetworkRevenue (DA @(390,950,850,0,0,0,0,0,0,0)) `
    -EbitMargin (DA @(-0.15,-0.20,-0.25,0,0,0,0,0,0,0)) `
    -DA (DA @(120,400,420,0,0,0,0,0,0,0)) `
    -Capex (DA @(350,900,1000,0,0,0,0,0,0,0)) `
    -WC (DA @(150,120,50,0,0,0,0,0,0,0)) `
    -SbcRatio (DA @(0.08,0.07,0.06,0,0,0,0,0,0,0)) `
    -TaxRate $combinedTax -MinimumTax $combinedMinTax -DebtRate $restructureRates -LPath $combinedLPath `
    -OpeningIC $combinedOpeningIC -OpeningDebt $combinedDebt -ExcessAssets $excessDeal -RestructureYear 3

$standaloneRates = DA @(0.05,0.0525,0.055,0.0575,0.06,0.06,0.06,0.06,0.06,0.06)
$i5LPath = @($baseL,(D 0.12),(D 0.10),(D 0.05),$baseL,$baseL,$baseL,$baseL,$baseL,$baseL)
$outcomes += New-Outcome -ID 'I5' -Name 'Launch Prime' -Probability (D 0.12) -Deal $false `
    -EHCount (DA @(24,25,26,27,28,29,30,31,32,33)) -EHPrice $ehPriceBase `
    -NCount (DA @(0,1,3,5,7,9,10,11,12,12)) -NPrice $nPrice `
    -SpaceRevenue (DA @(940,1030,1160,1300,1440,1570,1670,1750,1810,1850)) `
    -NetworkRevenue (DA @(0,0,0,0,0,0,0,0,0,0)) `
    -EbitMargin (DA @(-0.12,-0.05,0.02,0.08,0.13,0.16,0.18,0.185,0.18,0.18)) `
    -DA (DA @(90,110,130,150,160,170,175,180,180,180)) `
    -Capex (DA @(300,530,660,690,610,430,345,310,285,280)) `
    -WC (DA @(90,80,70,60,50,40,30,20,15,10)) `
    -SbcRatio (DA @(0.08,0.075,0.07,0.06,0.055,0.05,0.045,0.042,0.04,0.04)) `
    -TaxRate $standaloneTax -MinimumTax $standaloneMinTax -DebtRate $standaloneRates -LPath $i5LPath `
    -OpeningIC $rklbOpeningIC -OpeningDebt $rklbDebt -ExcessAssets $excessStandalone

$outcomes += New-Outcome -ID 'I6' -Name 'Standalone Platform' -Probability (D 0.08) -Deal $false `
    -EHCount (DA @(24,24,25,25,26,26,27,27,28,28)) -EHPrice $ehPriceBase `
    -NCount (DA @(0,0,0,0,0,0,0,0,0,0)) -NPrice $nPrice `
    -SpaceRevenue (DA @(940,1010,1080,1160,1240,1320,1390,1450,1500,1550)) `
    -NetworkRevenue (DA @(0,0,0,0,0,0,0,0,0,0)) `
    -EbitMargin (DA @(-0.10,-0.04,0.02,0.07,0.11,0.14,0.15,0.15,0.15,0.15)) `
    -DA (DA @(90,95,100,105,110,110,105,108,110,120)) `
    -Capex (DA @(220,220,210,205,210,195,175,170,173,175)) `
    -WC (DA @(70,55,40,30,20,15,10,8,5,4)) `
    -SbcRatio (DA @(0.08,0.075,0.07,0.06,0.055,0.05,0.045,0.042,0.04,0.04)) `
    -TaxRate $standaloneTax -MinimumTax $standaloneMinTax -DebtRate $standaloneRates -LPath $baseLPath `
    -OpeningIC $rklbOpeningIC -OpeningDebt $rklbDebt -ExcessAssets $excessStandalone

$outcomes += New-Outcome -ID 'I7' -Name 'Standalone Retrenchment' -Probability (D 0.02) -Deal $false `
    -EHCount (DA @(22,21,20,19,18,18,18,18,18,18)) -EHPrice (DA @(10.8333333333,10.8,10.7,10.6,10.5,10.5,10.5,10.5,10.5,10.5)) `
    -NCount (DA @(0,0,0,0,0,0,0,0,0,0)) -NPrice $nPrice `
    -SpaceRevenue (DA @(860,820,780,760,750,755,765,775,790,800)) `
    -NetworkRevenue (DA @(0,0,0,0,0,0,0,0,0,0)) `
    -EbitMargin (DA @(-0.18,-0.15,-0.12,-0.09,-0.06,-0.02,0.01,0.025,0.035,0.04)) `
    -DA (DA @(85,85,82,80,78,76,75,76,78,80)) `
    -Capex (DA @(180,150,130,115,105,100,100,102,105,108)) `
    -WC (DA @(50,20,-10,-10,-5,-5,-3,-2,-1,2)) `
    -SbcRatio (DA @(0.08,0.075,0.07,0.06,0.055,0.05,0.045,0.042,0.04,0.04)) `
    -TaxRate $standaloneTax -MinimumTax $standaloneMinTax -DebtRate $standaloneRates -LPath $baseLPath `
    -OpeningIC $rklbOpeningIC -OpeningDebt $rklbDebt -ExcessAssets $excessStandalone

function Run-Model {
    param([object]$Outcome,[decimal]$DiscountRate,[bool]$ZeroNetBorrowing=$false,[bool]$PreFade=$false)
    $rows = @()
    $debt = $Outcome.OpeningDebt
    $ic = $Outcome.OpeningIC
    $discountFactor = [decimal]1
    $pvFlows = [decimal]0
    $preFadeGrowth = [decimal]0
    if ($PreFade) {
        $rev4 = $Outcome.EHCount[3]*$Outcome.EHPrice[3]+$Outcome.NCount[3]*$Outcome.NPrice[3]+$Outcome.SpaceRevenue[3]+$Outcome.NetworkRevenue[3]
        $rev5 = $Outcome.EHCount[4]*$Outcome.EHPrice[4]+$Outcome.NCount[4]*$Outcome.NPrice[4]+$Outcome.SpaceRevenue[4]+$Outcome.NetworkRevenue[4]
        if ($rev4 -ne 0) { $preFadeGrowth = $rev5/$rev4-[decimal]1 }
    }
    $priorRev = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $ehRevenue = $Outcome.EHCount[$i] * $Outcome.EHPrice[$i]
        $nRevenue = $Outcome.NCount[$i] * $Outcome.NPrice[$i]
        $revenue = $ehRevenue + $nRevenue + $Outcome.SpaceRevenue[$i] + $Outcome.NetworkRevenue[$i]
        $margin = $Outcome.EbitMargin[$i]
        $da = $Outcome.DA[$i]
        $capex = $Outcome.Capex[$i]
        $wc = $Outcome.WC[$i]
        $sbcRatio = $Outcome.SbcRatio[$i]
        if ($PreFade -and $i -ge 5 -and $Outcome.RestructureYear -eq 0) {
            $revenue = $rows[$i-1].Revenue * ([decimal]1 + $preFadeGrowth)
            $ratioRev5 = $rows[4].Revenue
            $margin = $Outcome.EbitMargin[4]
            $da = $revenue * $Outcome.DA[4] / $ratioRev5
            $capex = $revenue * $Outcome.Capex[4] / $ratioRev5
            if ($rows[4].Revenue -ne $rows[3].Revenue) {
                $wc = ($revenue-$rows[$i-1].Revenue) * $Outcome.WC[4] / ($rows[4].Revenue-$rows[3].Revenue)
            }
            $sbcRatio = $Outcome.SbcRatio[4]
        }
        $ebit = $revenue * $margin
        $interest = $debt * $Outcome.DebtRate[$i]
        if ($Outcome.Deal -and $i -eq 0) {
            # Central closing date is 2027-06-30: acquired debt is charged for 4.5/12 year.
            $interest = $Outcome.OpeningDebt * $Outcome.DebtRate[$i] * [decimal]0.375
        }
        $pretax = $ebit - $interest
        $tax = $Outcome.MinimumTax[$i]
        if ($pretax -gt 0) {
            $calculatedTax = $pretax * $Outcome.TaxRate[$i]
            if ($calculatedTax -gt $tax) { $tax = $calculatedTax }
        }
        $netIncome = $pretax - $tax
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wc + $otherReinvestment
        $netBorrowing = [decimal]0
        if (-not $ZeroNetBorrowing) { $netBorrowing = $Outcome.LPath[$i] * $netInvestment }
        $ownerCash = $netIncome + $da - $capex - $wc - $otherReinvestment + $netBorrowing
        $sbc = $revenue * $sbcRatio
        $openingDebt = $debt
        $openingIC = $ic
        $debt = $debt + $netBorrowing
        $ic = $ic + $netInvestment
        $discountFactor = $discountFactor * ([decimal]1 + $DiscountRate)
        $pv = $ownerCash / $discountFactor
        if ($Outcome.RestructureYear -gt 0 -and ($i+1) -gt $Outcome.RestructureYear) {
            $revenue=[decimal]0;$ehRevenue=[decimal]0;$nRevenue=[decimal]0;$ebit=[decimal]0;$interest=[decimal]0
            $pretax=[decimal]0;$tax=[decimal]0;$netIncome=[decimal]0;$da=[decimal]0;$capex=[decimal]0
            $wc=[decimal]0;$netInvestment=[decimal]0;$netBorrowing=[decimal]0;$ownerCash=[decimal]0;$sbc=[decimal]0;$pv=[decimal]0
        }
        $pvFlows += $pv
        $rows += [pscustomobject]@{
            T=$i+1;EndDate=$periodEnds[$i];EHCount=$Outcome.EHCount[$i];EHPrice=$Outcome.EHPrice[$i];
            EHRevenue=$ehRevenue;NeutronCount=$Outcome.NCount[$i];NeutronPrice=$Outcome.NPrice[$i];
            NeutronRevenue=$nRevenue;SpaceRevenue=if($revenue -eq 0){[decimal]0}else{$Outcome.SpaceRevenue[$i]};
            NetworkRevenue=if($revenue -eq 0){[decimal]0}else{$Outcome.NetworkRevenue[$i]};Revenue=$revenue;
            EbitMargin=$margin;EBIT=$ebit;OpeningDebt=$openingDebt;Interest=$interest;Pretax=$pretax;
            Tax=$tax;NetIncome=$netIncome;SBC=$sbc;DA=$da;Capex=$capex;WC=$wc;
            OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment;L=$Outcome.LPath[$i];
            NetBorrowing=$netBorrowing;ClosingDebt=$debt;OwnerCash=$ownerCash;OpeningIC=$openingIC;ClosingIC=$ic;
            DiscountFactor=$discountFactor;PV=$pv
        }
        $priorRev=$revenue
    }
    $terminalValue=[decimal]0
    if ($Outcome.RestructureYear -eq 0 -and $rows[9].OwnerCash -gt 0) {
        $terminalValue = $rows[9].OwnerCash * ([decimal]1+$g) / ($DiscountRate-$g)
    }
    $pvTerminal = $terminalValue / $rows[9].DiscountFactor
    $enterpriseOwnerValue = $pvFlows + $pvTerminal
    $equityValue = $enterpriseOwnerValue + $Outcome.ExcessAssets
    if ($Outcome.Deal) { $equityValue = $equityValue * $currentOwnerShare }
    $unflooredPerShare = $equityValue / $shares
    $perShare = $unflooredPerShare
    if ($perShare -lt 0) { $perShare=[decimal]0 }
    $terminalNopat = $rows[9].EBIT * ([decimal]1-$Outcome.TaxRate[9])
    $terminalReinvestmentRate=[decimal]0
    $impliedRonic=[decimal]0
    $balanceSheetRoic=[decimal]0
    if ($terminalNopat -ne 0) {
        $terminalReinvestmentRate=$rows[9].NetInvestment/$terminalNopat
        if ($terminalReinvestmentRate -ne 0) { $impliedRonic=$g/$terminalReinvestmentRate }
    }
    if ($rows[9].OpeningIC -ne 0) { $balanceSheetRoic=$terminalNopat/$rows[9].OpeningIC }
    return [pscustomobject]@{
        Rows=$rows;PVFlows=$pvFlows;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;
        EnterpriseOwnerValue=$enterpriseOwnerValue;EquityValue=$equityValue;
        UnflooredPerShare=$unflooredPerShare;PerShare=$perShare;
        TerminalNopat=$terminalNopat;TerminalReinvestmentRate=$terminalReinvestmentRate;
        ImpliedRonic=$impliedRonic;BalanceSheetRoic=$balanceSheetRoic
    }
}

Write-Output 'CONSTANTS'
Write-Output ("Decimal test 1+2={0}; Treasury={1:P4}; ERP={2:P4}; r={3:P4}; g={4:P4}" -f $known,$treasury10y,$impliedErp,$r,$g)
Write-Output ("Shares={0:N6}m; merger shares={1:N6}m; existing-owner share={2:P6}" -f $shares,$mergerShares,$currentOwnerShare)
Write-Output ("Rocket Lab operating assets={0:N3}; operating liabilities={1:N3}; opening IC={2:N3}; debt={3:N3}; base L={4:P6}" -f $rklbOperatingAssets,$rklbOperatingLiabilities,$rklbOpeningIC,$rklbDebt,$baseL)
Write-Output ("Combined pro-forma operating assets={0:N3}; operating liabilities={1:N3}; opening IC={2:N3}; debt={3:N3}; deal L={4:P6}" -f $combinedOperatingAssets,$combinedOperatingLiabilities,$combinedOpeningIC,$combinedDebt,$dealL)
Write-Output ("Excess standalone={0:N3}; excess acquisition path={1:N3}; post-balance-sheet burn adjustment={2:N3}" -f $excessStandalone,$excessDeal,$postBalanceSheetBurn)

# Period-one comparison inputs. Rocket Lab Q3 capex and D&A are 9M less 6M;
# Iridium's Q3 values use the same filing construction where necessary.
$rklbQ3Revenue=[decimal]267.834
$rklbQ3Ebit=[decimal]-79.189
$rklbQ3DA=[decimal]57.651-[decimal]35.933
$rklbQ3Capex=[decimal]84.185-[decimal]53.112
$rklbQ3Tax=[decimal]3.503
$irdmQ3Revenue=[decimal]245.733
$irdmQ3Ebit=[decimal]31.618
$irdmQ3DA=[decimal]62.094
$irdmQ3Capex=[decimal]79.238-[decimal]51.791
$irdmQ3Tax=[decimal]2.186
$rklbAnnualRevenue=$rklbQ3Revenue*[decimal]4
$rklbAnnualEbit=$rklbQ3Ebit*[decimal]4
$combinedAnnualRevenue=($rklbQ3Revenue+$irdmQ3Revenue)*[decimal]4
$combinedAnnualEbit=($rklbQ3Ebit+$irdmQ3Ebit)*[decimal]4
$q4GuidanceMid=[decimal]280
$q4GuidanceEbit=$q4GuidanceMid*[decimal]0.35-[decimal]165
$backlogTwelveMonth=[decimal]3572.965*[decimal]0.33
$iridium2027Partial=[decimal]1039*[decimal]4.5/[decimal]12
Write-Output "`nPERIOD 1 BENCHMARKS (USDm except margins)"
Write-Output ("Rocket annualized: revenue={0:N3}; EBIT margin={1:P3}; capex={2:N3}; D&A={3:N3}; tax={4:N3}" -f $rklbAnnualRevenue,($rklbAnnualEbit/$rklbAnnualRevenue),($rklbQ3Capex*4),($rklbQ3DA*4),($rklbQ3Tax*4))
Write-Output ("Combined annualized: revenue={0:N3}; EBIT margin={1:P3}; capex={2:N3}; D&A={3:N3}; tax={4:N3}" -f $combinedAnnualRevenue,($combinedAnnualEbit/$combinedAnnualRevenue),(($rklbQ3Capex+$irdmQ3Capex)*4),(($rklbQ3DA+$irdmQ3DA)*4),(($rklbQ3Tax+$irdmQ3Tax)*4))
Write-Output ("Q4 guidance midpoint: revenue={0:N3}; implied EBIT={1:N3}; implied margin={2:P3}; 12m backlog recognition={3:N3}; 4.5m of Iridium 2027 target={4:N3}" -f $q4GuidanceMid,$q4GuidanceEbit,($q4GuidanceEbit/$q4GuidanceMid),$backlogTwelveMonth,$iridium2027Partial)

$results=@{}
foreach($o in $outcomes) {
    $base=Run-Model -Outcome $o -DiscountRate $r
    $zero=Run-Model -Outcome $o -DiscountRate $r -ZeroNetBorrowing $true
    $low=Run-Model -Outcome $o -DiscountRate ($r-[decimal]0.01)
    $high=Run-Model -Outcome $o -DiscountRate ($r+[decimal]0.01)
    $prefade=$null
    if($o.RestructureYear -eq 0){$prefade=Run-Model -Outcome $o -DiscountRate $r -PreFade $true}
    $results[$o.ID]=[pscustomobject]@{Base=$base;Zero=$zero;Low=$low;High=$high;PreFade=$prefade}
    Write-Output "`n$($o.ID) $($o.Name) SCHEDULE (USDm)"
    Write-Output 'T EndDate EHcnt EH$ Ncnt N$ LaunchRev SpaceRev NetworkRev Revenue EBITm EBIT Interest Tax NI SBCmemo D&A Capex WC NetInv L NetBorrow DebtEnd OwnerCash ICend PV'
    foreach($x in $base.Rows){
        '{0,2} {1} {2,5:N1} {3,5:N1} {4,4:N1} {5,4:N0} {6,9:N1} {7,8:N1} {8,10:N1} {9,8:N1} {10,6:P1} {11,8:N1} {12,8:N1} {13,7:N1} {14,8:N1} {15,8:N1} {16,7:N1} {17,7:N1} {18,6:N1} {19,7:N1} {20,6:P1} {21,9:N1} {22,9:N1} {23,9:N1} {24,9:N1} {25,9:N1}' -f $x.T,$x.EndDate,$x.EHCount,$x.EHPrice,$x.NeutronCount,$x.NeutronPrice,($x.EHRevenue+$x.NeutronRevenue),$x.SpaceRevenue,$x.NetworkRevenue,$x.Revenue,$x.EbitMargin,$x.EBIT,$x.Interest,$x.Tax,$x.NetIncome,$x.SBC,$x.DA,$x.Capex,$x.WC,$x.NetInvestment,$x.L,$x.NetBorrowing,$x.ClosingDebt,$x.OwnerCash,$x.ClosingIC,$x.PV
    }
    $ownership=[decimal]1
    if($o.Deal){$ownership=$currentOwnerShare}
    $prefadeText='NA'
    if($null -ne $prefade){$prefadeText="{0:N4}" -f $prefade.PerShare}
    Write-Output ("VALUATION PVflows={0:N3}; TV={1:N3}; PVTV={2:N3}; excess={3:N3}; ownership={4:P6}; unfloored/share={5:N4}; value/share={6:N4}; zero-NB/share={7:N4}; r-1%={8:N4}; r+1%={9:N4}; prefade={10}" -f $base.PVFlows,$base.TerminalValue,$base.PVTerminal,$o.ExcessAssets,$ownership,$base.UnflooredPerShare,$base.PerShare,$zero.PerShare,$low.PerShare,$high.PerShare,$prefadeText)
    $terminalGrowth=[decimal]0
    if($base.Rows[8].Revenue -ne 0){$terminalGrowth=$base.Rows[9].Revenue/$base.Rows[8].Revenue-[decimal]1}
    $terminalOwnerMargin=[decimal]0
    if($base.Rows[9].Revenue -ne 0){$terminalOwnerMargin=$base.Rows[9].OwnerCash/$base.Rows[9].Revenue}
    Write-Output ("TERMINAL growth={0:P3}; owner-cash-margin={1:P3}; NOPAT={2:N3}; reinvestment={3:N3}; reinvestment-rate={4:P3}; implied RONIC={5:P3}; balance-sheet ROIC={6:P3}" -f $terminalGrowth,$terminalOwnerMargin,$base.TerminalNopat,$base.Rows[9].NetInvestment,$base.TerminalReinvestmentRate,$base.ImpliedRonic,$base.BalanceSheetRoic)
}

$probSum=[decimal]0
$weighted=[decimal]0
$weightedZero=[decimal]0
$weightedLow=[decimal]0
$weightedHigh=[decimal]0
$weightedPrefade=[decimal]0
Write-Output "`nOUTCOME SUMMARY"
foreach($o in $outcomes){
    $probSum += $o.Probability
    $weighted += $o.Probability*$results[$o.ID].Base.PerShare
    $weightedZero += $o.Probability*$results[$o.ID].Zero.PerShare
    $weightedLow += $o.Probability*$results[$o.ID].Low.PerShare
    $weightedHigh += $o.Probability*$results[$o.ID].High.PerShare
    if($null -eq $results[$o.ID].PreFade){
        $weightedPrefade += $o.Probability*$results[$o.ID].Base.PerShare
    } else {
        $weightedPrefade += $o.Probability*$results[$o.ID].PreFade.PerShare
    }
    Write-Output ("{0} {1,-24} P={2:P2} Value={3:N4} ZeroNB={4:N4}" -f $o.ID,$o.Name,$o.Probability,$results[$o.ID].Base.PerShare,$results[$o.ID].Zero.PerShare)
}
if ([math]::Abs([double]($probSum-[decimal]1)) -gt 1e-9){throw "Probability sum $probSum"}
Write-Output ("Probability sum={0:N12}; weighted value/share={1:N4}; weighted zero-NB/share={2:N4}; weighted r-1%={3:N4}; weighted r+1%={4:N4}; weighted prefade={5:N4}" -f $probSum,$weighted,$weightedZero,$weightedLow,$weightedHigh,$weightedPrefade)
