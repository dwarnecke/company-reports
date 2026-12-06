# Tesla outcome DCF model as of 2026-11-09.
# Units: USD millions except per-share values, ratios, vehicle deliveries (millions),
# storage deployments (GWh), and automotive revenue per delivery (USD thousands).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function DA([string]$Text) {
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $culture) })
}
function F([decimal]$x, [int]$n = 1) { return $x.ToString("N$n", [System.Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$x, [int]$n = 1) { return ($x * 100).ToString("N$n", [System.Globalization.CultureInfo]::InvariantCulture) + '%' }
function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function MaxD([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }

# Calculation check required by policy.
$known = [decimal]1 / [decimal]4
if ($known -ne [decimal]0.25) { throw 'Decimal arithmetic check failed.' }

# Common inputs.
$Treasury10Y = [decimal]0.0488
$ImpliedERP = [decimal]0.0441
$R = $Treasury10Y + $ImpliedERP
$Shares = [decimal]3969.757946
$ExcessAssets = [decimal]34043       # 30,216 excess liquid + 962 digital + 2,865 SpaceX stake
$OpeningAssets = [decimal]157517
$OpeningTotalLiabilities = [decimal]67628
$AssetBackedNotes = [decimal]3299   # carrying amount: automotive 2,655 + energy 644
$ReportedDebtAndLeases = [decimal]9523
$OpeningDebt = $ReportedDebtAndLeases - $AssetBackedNotes
$OpeningInvestedCapital = ($OpeningAssets - $ExcessAssets) - ($OpeningTotalLiabilities - $OpeningDebt)
$L = $OpeningDebt / $OpeningInvestedCapital
$OpeningNWC = [decimal]-14150        # AR + inventory + prepaids - AP - accrued - current deferred revenue
$BaseRevenue = [decimal]103570
$WCFactor = [decimal]0.10
$FinanceBookShareOfDeltaRevenue = [decimal]0.0525
$ABSFundedShare = $AssetBackedNotes / ([decimal]4047 + [decimal]238 + [decimal]438 + [decimal]42 + [decimal]675)
$OtherReinvestmentFactor = $FinanceBookShareOfDeltaRevenue * ([decimal]1 - $ABSFundedShare)
$NCIRatio = [decimal]0.0005
$TaxRate = [decimal]0.25
$Dates = @('2027-11-09','2028-11-09','2029-11-09','2030-11-09','2031-11-09','2032-11-09','2033-11-09','2034-11-09','2035-11-09','2036-11-09')

function New-Path {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$Deliveries, [decimal[]]$AutoK, [decimal[]]$ServicesB,
        [decimal[]]$EnergyGWh, [decimal[]]$EnergyPriceM, [decimal[]]$AIRevenueB,
        [decimal[]]$AutoGM, [decimal[]]$ServicesGM, [decimal[]]$EnergyGM, [decimal[]]$AIGM,
        [decimal[]]$OpexRatio, [decimal[]]$DAB, [decimal[]]$CapexB,
        [decimal[]]$SBCRatio, [decimal[]]$DebtRate,
        [decimal[]]$RobotaxisM, [decimal[]]$BotsM,
        [decimal]$G, [int]$CombinationPeriod = 0
    )
    foreach ($a in @($Deliveries,$AutoK,$ServicesB,$EnergyGWh,$EnergyPriceM,$AIRevenueB,$AutoGM,$ServicesGM,$EnergyGM,$AIGM,$OpexRatio,$DAB,$CapexB,$SBCRatio,$DebtRate,$RobotaxisM,$BotsM)) {
        if ($a.Count -ne 10) { throw "$Id has an array that is not ten periods long." }
    }
    $rows = @()
    $prevRevenue = $BaseRevenue
    $debt = $OpeningDebt
    $ic = $OpeningInvestedCapital
    $nwc = $OpeningNWC
    $cumOwner = [decimal]0
    $df = [decimal]1
    $pvForecast = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $auto = $Deliveries[$i] * $AutoK[$i] * [decimal]1000
        $services = $ServicesB[$i] * [decimal]1000
        $energy = $EnergyGWh[$i] * $EnergyPriceM[$i]
        $ai = $AIRevenueB[$i] * [decimal]1000
        $revenue = $auto + $services + $energy + $ai
        $autoGP = $auto * $AutoGM[$i]
        $servicesGP = $services * $ServicesGM[$i]
        $energyGP = $energy * $EnergyGM[$i]
        $aiGP = $ai * $AIGM[$i]
        $gp = $autoGP + $servicesGP + $energyGP + $aiGP
        $opex = $revenue * $OpexRatio[$i]
        $opIncome = $gp - $opex
        $openingDebtForPeriod = $debt
        $interest = $openingDebtForPeriod * $DebtRate[$i]
        $preTax = $opIncome - $interest
        $tax = if ($preTax -gt 0) { $preTax * $TaxRate } else { [decimal]0 }
        $nci = MaxD ([decimal]0) ($revenue * $NCIRatio)
        $commonNI = $preTax - $tax - $nci
        $da = $DAB[$i] * [decimal]1000
        $capex = $CapexB[$i] * [decimal]1000
        $wc = ($revenue - $prevRevenue) * $WCFactor
        $other = ($revenue - $prevRevenue) * $OtherReinvestmentFactor
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = $L * $netInvestment
        $ownerCash = $commonNI + $da - $capex - $wc - $other + $netBorrowing
        $cumOwner += $ownerCash
        $ic += $netInvestment
        $debt += $netBorrowing
        $nwc += $wc
        $longAssets = $ic - $nwc
        $ownerCapital = $ic - $debt
        $df *= ([decimal]1 + $R)
        $pv = $ownerCash / $df
        $pvForecast += $pv
        $sbc = $revenue * $SBCRatio[$i]
        $energyShare = if ($gp -ne 0) { $energyGP / $gp } else { [decimal]0 }
        $aiRevShare = if ($revenue -ne 0) { $ai / $revenue } else { [decimal]0 }
        $aiGPShare = if ($gp -ne 0) { $aiGP / $gp } else { [decimal]0 }
        $aiSharePass = (($aiRevShare -ge [decimal]0.20) -or ($aiGPShare -ge [decimal]0.30))
        $scalePass = (($RobotaxisM[$i] -ge [decimal]1) -or ($BotsM[$i] -ge [decimal]1))
        $rows += [pscustomobject]@{
            Period=$i+1; Date=$Dates[$i]; Deliveries=$Deliveries[$i]; AutoK=$AutoK[$i]; EnergyGWh=$EnergyGWh[$i]
            AutoRevenue=$auto; ServicesRevenue=$services; EnergyRevenue=$energy; AIRevenue=$ai; Revenue=$revenue
            AutoGP=$autoGP; ServicesGP=$servicesGP; EnergyGP=$energyGP; AIGP=$aiGP; GrossProfit=$gp
            GrossMargin=$gp/$revenue; Opex=$opex; OperatingIncome=$opIncome; OperatingMargin=$opIncome/$revenue
            Interest=$interest; PreTax=$preTax; Tax=$tax; NCI=$nci; CommonNI=$commonNI; SBC=$sbc
            DA=$da; Capex=$capex; WCInvestment=$wc; OtherReinvestment=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerMargin=$ownerCash/$revenue; CumOwnerCash=$cumOwner
            NWC=$nwc; LongOperatingAssets=$longAssets; InvestedCapital=$ic; Debt=$debt; OwnerCapital=$ownerCapital
            PV=$pv; EnergyGPShare=$energyShare; AIRevenueShare=$aiRevShare; AIGPShare=$aiGPShare
            RobotaxisM=$RobotaxisM[$i]; BotsM=$BotsM[$i]; AISharePass=[int]$aiSharePass; ScalePass=[int]$scalePass
            PositiveOwnerPass=[int]($ownerCash -gt 0); NegativeOwnerPass=[int]($ownerCash -lt 0)
            CombinationPass=[int](($CombinationPeriod -gt 0) -and (($i+1) -ge $CombinationPeriod))
            CorporateBorrowPass=[int]($netBorrowing -gt 0)
        }
        $prevRevenue = $revenue
    }
    $last = $rows[9]
    $termRevenue = $last.Revenue * ([decimal]1 + $G)
    $termOpMargin = $last.OperatingMargin
    $termOpIncome = $termRevenue * $termOpMargin
    $termInterest = $last.Debt * $DebtRate[9]
    $termPreTax = $termOpIncome - $termInterest
    $termTax = if ($termPreTax -gt 0) { $termPreTax * $TaxRate } else { [decimal]0 }
    $termNCI = $termRevenue * $NCIRatio
    $termNI = $termPreTax - $termTax - $termNCI
    $termDA = $last.DA * ([decimal]1 + $G)
    $termCapex = $last.Capex * ([decimal]1 + $G)
    $termWC = ($termRevenue - $last.Revenue) * $WCFactor
    $termOther = ($termRevenue - $last.Revenue) * $OtherReinvestmentFactor
    $termNetInvestment = $termCapex - $termDA + $termWC + $termOther
    $termNetBorrowing = $L * $termNetInvestment
    $termOwnerCash = $termNI + $termDA - $termCapex - $termWC - $termOther + $termNetBorrowing
    $tv = $termOwnerCash / ($R - $G)
    $pvTV = $tv / $df
    $equityValue = $pvForecast + $pvTV + $ExcessAssets
    $unflooredPerShare = $equityValue / $Shares
    $perShare = MaxD ([decimal]0) $unflooredPerShare

    # Net borrowing set to zero: debt stays at opening debt, so interest reflects refinancing of that balance only.
    $pvNoBorrow = [decimal]0
    $dfNB = [decimal]1
    foreach ($row in $rows) {
        $intNB = $OpeningDebt * $DebtRate[$row.Period-1]
        $ptNB = $row.OperatingIncome - $intNB
        $taxNB = if ($ptNB -gt 0) { $ptNB * $TaxRate } else { [decimal]0 }
        $niNB = $ptNB - $taxNB - $row.NCI
        $ocfNB = $niNB + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment
        $dfNB *= ([decimal]1 + $R)
        $pvNoBorrow += $ocfNB / $dfNB
    }
    $termIntNB = $OpeningDebt * $DebtRate[9]
    $termPTNB = $termOpIncome - $termIntNB
    $termTaxNB = if ($termPTNB -gt 0) { $termPTNB * $TaxRate } else { [decimal]0 }
    $termNINB = $termPTNB - $termTaxNB - $termNCI
    $termOCFNB = $termNINB + $termDA - $termCapex - $termWC - $termOther
    $tvNB = $termOCFNB / ($R - $G)
    $valueNoBorrow = $pvNoBorrow + ($tvNB / $dfNB) + $ExcessAssets

    # Rate sensitivities, holding cash flows fixed.
    $rateValues = @{}
    foreach ($sensRate in @(($R-[decimal]0.01),$R,($R+[decimal]0.01))) {
        $sensDF = [decimal]1
        $sensPV = [decimal]0
        foreach ($row in $rows) { $sensDF *= ([decimal]1+$sensRate); $sensPV += $row.OwnerCash/$sensDF }
        $sensTV = $termOwnerCash / ($sensRate-$G)
        $rateValues[$sensRate.ToString()] = MaxD ([decimal]0) (($sensPV + $sensTV/$sensDF + $ExcessAssets) / $Shares)
    }

    # Pre-fade terminal sensitivity: hold P6 operating, D&A and capex ratios in the terminal year.
    $pf = $rows[5]
    $pfOpIncome = $termRevenue * $pf.OperatingMargin
    $pfPreTax = $pfOpIncome - $termInterest
    $pfTax = if ($pfPreTax -gt 0) { $pfPreTax*$TaxRate } else { [decimal]0 }
    $pfNI = $pfPreTax-$pfTax-$termNCI
    $pfDA = $termRevenue*($pf.DA/$pf.Revenue)
    $pfCapex = $termRevenue*($pf.Capex/$pf.Revenue)
    $pfNetInv = $pfCapex-$pfDA+$termWC+$termOther
    $pfNB = $L*$pfNetInv
    $pfOCF = $pfNI+$pfDA-$pfCapex-$termWC-$termOther+$pfNB
    $pfTV = $pfOCF/($R-$G)
    $pfValue = MaxD ([decimal]0) (($pvForecast + $pfTV/$df + $ExcessAssets)/$Shares)

    $nopat = $termOpIncome * ([decimal]1-$TaxRate)
    $reinvestmentRate = if ($nopat -ne 0) { $termNetInvestment/$nopat } else { [decimal]0 }
    $newCapitalReturn = if ($reinvestmentRate -ne 0) { $G/$reinvestmentRate } else { [decimal]0 }
    $balanceSheetROIC = if ($last.InvestedCapital -ne 0) { $nopat/$last.InvestedCapital } else { [decimal]0 }
    $growth10 = ($rows[9].Revenue/$rows[8].Revenue)-[decimal]1
    $late = $rows[7..9]
    $aiShareCount = @($late | Where-Object {$_.AISharePass -eq 1}).Count
    $aiScaleBy10 = (($last.RobotaxisM -ge 1) -or ($last.BotsM -ge 1))
    $positiveLate = @($late | Where-Object {$_.PositiveOwnerPass -eq 1}).Count
    $energyQualCount = @($late | Where-Object {($_.EnergyGPShare -ge [decimal]0.50) -and ($_.PositiveOwnerPass -eq 1)}).Count
    $negativeLate = @($late | Where-Object {$_.NegativeOwnerPass -eq 1}).Count
    $borrowLate = @($late | Where-Object {$_.CorporateBorrowPass -eq 1}).Count
    $aFinal = (($aiScaleBy10 -or ($aiShareCount -ge 2)) -and ($positiveLate -ge 2))
    $eFinal = ($energyQualCount -ge 2)
    $oFinal = (($last.CumOwnerCash -lt 0) -and (($negativeLate -ge 2) -or ($borrowLate -ge 1)))
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Rows=$rows; G=$G; TermRevenue=$termRevenue
        TermOpMargin=$termOpMargin; TermDA=$termDA; TermCapex=$termCapex; TermWC=$termWC; TermOther=$termOther
        TermNetInvestment=$termNetInvestment; TermNetBorrowing=$termNetBorrowing; TermOwnerCash=$termOwnerCash
        TV=$tv; PVForecast=$pvForecast; PVTV=$pvTV; EquityValue=$equityValue; PerShare=$perShare
        Unfloored=$unflooredPerShare; ValueNoBorrow=(MaxD ([decimal]0) ($valueNoBorrow/$Shares)); RateValues=$rateValues; PreFadeValue=$pfValue
        ReinvestmentRate=$reinvestmentRate; NewCapitalReturn=$newCapitalReturn; BalanceSheetROIC=$balanceSheetROIC
        Growth10=$growth10; AFinal=[int]$aFinal; EFinal=[int]$eFinal; OFinal=[int]$oFinal
        AIShares=$aiShareCount; PositiveLate=$positiveLate; EnergyQual=$energyQualCount; NegativeLate=$negativeLate; BorrowLate=$borrowLate
    }
}

$commonDebtRate = DA '0.030,0.040,0.050,0.055,0.055,0.055,0.055,0.055,0.055,0.055'
$zero = DA '0,0,0,0,0,0,0,0,0,0'

$A = New-Path -Id 'A' -Name 'Physical AI' -Probability 0.22 `
 -Deliveries (DA '1.85,2.10,2.45,2.85,3.25,3.65,4.00,4.25,4.45,4.58') -AutoK (DA '43,42.5,42,41.5,41,40.8,40.5,40.3,40.2,40.1') `
 -ServicesB (DA '18,21,25,30,36,43,50,57,63,66') -EnergyGWh (DA '60,75,92,110,130,150,170,190,207,215') -EnergyPriceM (DA '245,240,235,230,228,225,223,221,220,219') -AIRevenueB (DA '0.5,2,6,15,30,50,75,100,125,137') `
 -AutoGM (DA '0.17,0.175,0.18,0.185,0.19,0.195,0.20,0.20,0.20,0.20') -ServicesGM (DA '0.18,0.19,0.20,0.21,0.22,0.23,0.24,0.245,0.25,0.25') -EnergyGM (DA '0.28,0.28,0.28,0.28,0.275,0.275,0.27,0.27,0.27,0.27') -AIGM (DA '0.20,0.25,0.35,0.45,0.52,0.56,0.58,0.59,0.60,0.60') `
 -OpexRatio (DA '0.15,0.15,0.15,0.145,0.14,0.13,0.12,0.115,0.11,0.105') -DAB (DA '8,10,12.5,15,18,21,23,24,25,25') -CapexB (DA '24,28,32,36,40,44,47,48,47,46') -SBCRatio (DA '0.045,0.043,0.040,0.037,0.034,0.031,0.028,0.026,0.025,0.024') -DebtRate $commonDebtRate `
 -RobotaxisM (DA '0,0.02,0.08,0.20,0.45,0.80,1.20,1.70,2.30,3.00') -BotsM (DA '0.01,0.05,0.15,0.35,0.70,1.20,2.00,3.00,4.20,5.50') -G 0.035

$E = New-Path -Id 'E' -Name 'Energy Leader' -Probability 0.18 `
 -Deliveries (DA '1.75,1.75,1.72,1.70,1.68,1.66,1.65,1.64,1.63,1.62') -AutoK (DA '42.5,42,41.5,41,40.8,40.6,40.4,40.3,40.2,40') `
 -ServicesB (DA '18,19,20,21,22,23,24,25,26,27') -EnergyGWh (DA '65,85,110,140,175,210,245,275,295,307') -EnergyPriceM (DA '245,240,235,230,226,223,220,218,216,214') -AIRevenueB (DA '0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1,1.1') `
 -AutoGM (DA '0.17,0.165,0.16,0.155,0.15,0.145,0.14,0.135,0.13,0.13') -ServicesGM (DA '0.18,0.18,0.185,0.19,0.195,0.20,0.20,0.20,0.20,0.20') -EnergyGM (DA '0.28,0.285,0.29,0.295,0.30,0.305,0.31,0.315,0.32,0.32') -AIGM (DA '0.20,0.25,0.30,0.35,0.40,0.40,0.40,0.40,0.40,0.40') `
 -OpexRatio (DA '0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.108,0.106,0.105') -DAB (DA '7.8,8.8,9.8,10.8,11.8,12.8,13.8,14.8,15.8,16.8') -CapexB (DA '20,20,19,18,18,18.5,19,19.5,20,20.5') -SBCRatio (DA '0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.025,0.024,0.023') -DebtRate $commonDebtRate `
 -RobotaxisM $zero -BotsM (DA '0,0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09') -G 0.0275

$CArgs = @{
 Deliveries=(DA '1.80,1.90,2.02,2.15,2.28,2.40,2.50,2.58,2.64,2.68'); AutoK=(DA '43,42.5,42,41.5,41.2,41,40.8,40.6,40.5,40.4')
 ServicesB=(DA '18,19.5,21,22.5,24,25.5,27,28.5,29.5,30.2'); EnergyGWh=(DA '58,68,79,90,102,114,125,136,146,151'); EnergyPriceM=(DA '245,240,236,233,231,229,227,226,225,224'); AIRevenueB=(DA '0.1,0.2,0.3,0.5,0.7,1,1.3,1.7,2.2,2.6')
 AutoGM=(DA '0.17,0.17,0.172,0.174,0.176,0.178,0.18,0.182,0.184,0.185'); ServicesGM=(DA '0.18,0.185,0.19,0.195,0.20,0.205,0.21,0.215,0.22,0.22'); EnergyGM=(DA '0.28,0.275,0.27,0.265,0.26,0.255,0.25,0.25,0.25,0.25'); AIGM=(DA '0.20,0.25,0.30,0.35,0.40,0.40,0.40,0.40,0.40,0.40')
 OpexRatio=(DA '0.145,0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.107,0.105'); DAB=(DA '7.5,8,8.5,9,9.5,10,10.5,11,11.5,12'); CapexB=(DA '17,16,15,14,13.5,13.5,13.5,13.8,14.2,14.6'); SBCRatio=(DA '0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.025,0.024,0.023'); DebtRate=$commonDebtRate
 RobotaxisM=(DA '0,0,0.01,0.02,0.04,0.06,0.08,0.10,0.12,0.15'); BotsM=(DA '0,0.01,0.02,0.04,0.06,0.08,0.10,0.12,0.15,0.18'); G=[decimal]0.0225
}
$C = New-Path -Id 'C' -Name 'Core Electrification' -Probability 0.36 @CArgs
$X = New-Path -Id 'X' -Name 'SpaceX Combination' -Probability 0.06 -CombinationPeriod 4 @CArgs

$O = New-Path -Id 'O' -Name 'Strategic Overreach' -Probability 0.16 `
 -Deliveries (DA '1.65,1.50,1.35,1.25,1.20,1.18,1.17,1.17,1.18,1.19') -AutoK (DA '41,40,39,38,37.5,37,36.5,36.2,36,35.8') `
 -ServicesB (DA '17,16.5,16,15.5,15,14.7,14.5,14.4,14.4,14.5') -EnergyGWh (DA '58,62,65,68,70,72,74,76,78,80') -EnergyPriceM (DA '240,235,230,225,220,216,212,208,204,200') -AIRevenueB (DA '0.2,0.5,1,1.5,2,2.5,3,3.5,4,4.5') `
 -AutoGM (DA '0.15,0.14,0.13,0.12,0.115,0.11,0.105,0.102,0.10,0.10') -ServicesGM (DA '0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15') -EnergyGM (DA '0.25,0.24,0.23,0.22,0.21,0.20,0.19,0.19,0.18,0.18') -AIGM (DA '-0.50,-0.30,-0.10,0,0.05,0.10,0.12,0.15,0.18,0.20') `
 -OpexRatio (DA '0.16,0.165,0.17,0.175,0.175,0.17,0.16,0.15,0.135,0.11') -DAB (DA '8,9,10.5,12,13.5,14.5,15,15,14.5,14') -CapexB (DA '25,27,28,28,26,24,22,20,18,14.1') -SBCRatio (DA '0.050,0.052,0.054,0.055,0.055,0.052,0.050,0.048,0.045,0.040') -DebtRate (DA '0.04,0.05,0.06,0.065,0.07,0.075,0.08,0.085,0.09,0.09') `
 -RobotaxisM $zero -BotsM (DA '0,0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09') -G 0.005

# Distress mechanism: two pre-event cash shortfalls, P2 common impairment, no common recovery.
function New-Distress {
    $revenues = DA '80000,50000,0,0,0,0,0,0,0,0'
    $opIncome = DA '-8000,-10000,0,0,0,0,0,0,0,0'
    $da = DA '7000,5000,0,0,0,0,0,0,0,0'
    $capex = DA '12000,4000,0,0,0,0,0,0,0,0'
    $wc = DA '-4000,-3000,0,0,0,0,0,0,0,0'
    $rows=@(); $df=[decimal]1; $pv=[decimal]0; $cum=[decimal]0; $ic=$OpeningInvestedCapital; $nwc=$OpeningNWC
    for($i=0;$i -lt 10;$i++){
        $interest=if($i -lt 2){$OpeningDebt*[decimal]0.08}else{[decimal]0}
        $pt=$opIncome[$i]-$interest; $tax=[decimal]0; $nci=[decimal]0; $ni=$pt
        $netInv=$capex[$i]-$da[$i]+$wc[$i]; $owner=$ni+$da[$i]-$capex[$i]-$wc[$i]
        $cum+=$owner; $ic+=$netInv; $nwc+=$wc[$i]; $df*=([decimal]1+$R); $rowPV=$owner/$df; $pv+=$rowPV
        $rows += [pscustomobject]@{Period=$i+1;Date=$Dates[$i];Revenue=$revenues[$i];OperatingIncome=$opIncome[$i];OperatingMargin=if($revenues[$i]){$opIncome[$i]/$revenues[$i]}else{0};Interest=$interest;PreTax=$pt;Tax=$tax;NCI=$nci;CommonNI=$ni;DA=$da[$i];Capex=$capex[$i];WCInvestment=$wc[$i];OtherReinvestment=0;NetInvestment=$netInv;NetBorrowing=0;OwnerCash=$owner;OwnerMargin=if($revenues[$i]){$owner/$revenues[$i]}else{0};CumOwnerCash=$cum;NWC=$nwc;LongOperatingAssets=$ic-$nwc;InvestedCapital=$ic;Debt=if($i -lt 1){$OpeningDebt}else{0};OwnerCapital=$ic;PV=$rowPV;EnergyGPShare=0;AIRevenueShare=0;AIGPShare=0;RobotaxisM=0;BotsM=0;AISharePass=0;ScalePass=0;PositiveOwnerPass=0;NegativeOwnerPass=[int]($owner-lt0);CombinationPass=0;CorporateBorrowPass=0;DistressPass=[int]($i-ge1)}
    }
    $unfloored=$pv/$Shares
    return [pscustomobject]@{Id='D';Name='Financial Distress';Probability=[decimal]0.02;Rows=$rows;PerShare=[decimal]0;Unfloored=$unfloored;ValueNoBorrow=[decimal]0;EquityValue=$pv;PVForecast=$pv;PVTV=0;G=0}
}
$D=New-Distress

$Outcomes=@($D,$X,$A,$E,$O,$C)
$probSum=($Outcomes|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum
if([decimal]$probSum-ne[decimal]1){throw "Probabilities sum to $probSum"}
$weighted=[decimal]0
foreach($outcome in $Outcomes){$weighted += $outcome.Probability*$outcome.PerShare}

"CALCULATION CHECK: 1 / 4 = $(F $known 2)"
"RATE: Treasury $(P $Treasury10Y 2) + ERP $(P $ImpliedERP 2) = $(P $R 2)"
"OPENING: true debt $(F $OpeningDebt 0); invested capital $(F $OpeningInvestedCapital 0); L $(P $L 4); ABS funded share $(P $ABSFundedShare 2); other reinvestment factor $(P $OtherReinvestmentFactor 3)"
"PROBABILITY SUM: $(F ([decimal]$probSum) 10)"
""
"OUTCOME VALUES"
"ID | Probability | Per share | Unfloored per share | No-borrow per share | PV explicit | PV terminal | Equity value"
foreach($outcome in $Outcomes){
    $pvterm=if($outcome.PSObject.Properties.Name-contains'PVTV'){$outcome.PVTV}else{0}
    "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7}" -f $outcome.Id,(P $outcome.Probability 1),(F $outcome.PerShare 2),(F $outcome.Unfloored 2),(F $outcome.ValueNoBorrow 2),(F $outcome.PVForecast 0),(F $pvterm 0),(F $outcome.EquityValue 0)
}
"Weighted | 100.0% | $(F $weighted 2)"
""
foreach($outcome in @($X,$A,$E,$O,$C)){
    "=== $($outcome.Id) $($outcome.Name) ==="
    "P | Date | Deliveriesm | AutoRev | ServicesRev | EnergyGWh | EnergyRev | AIRev | Revenue | GP margin | Op margin"
    foreach($scheduleRow in $outcome.Rows){"{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}"-f $scheduleRow.Period,$scheduleRow.Date,(F $scheduleRow.Deliveries 2),(F $scheduleRow.AutoRevenue 0),(F $scheduleRow.ServicesRevenue 0),(F $scheduleRow.EnergyGWh 1),(F $scheduleRow.EnergyRevenue 0),(F $scheduleRow.AIRevenue 0),(F $scheduleRow.Revenue 0),(P $scheduleRow.GrossMargin 1),(P $scheduleRow.OperatingMargin 1)}
    "P | CommonNI | D&A | Capex | WC inv | Other reinv | Net borrow | Owner cash | Owner margin | SBC"
    foreach($scheduleRow in $outcome.Rows){"{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}"-f $scheduleRow.Period,(F $scheduleRow.CommonNI 0),(F $scheduleRow.DA 0),(F $scheduleRow.Capex 0),(F $scheduleRow.WCInvestment 0),(F $scheduleRow.OtherReinvestment 0),(F $scheduleRow.NetBorrowing 0),(F $scheduleRow.OwnerCash 0),(P $scheduleRow.OwnerMargin 1),(F $scheduleRow.SBC 0)}
    "P | NWC | Long op assets | Invested capital | Debt | Owner capital"
    foreach($scheduleRow in $outcome.Rows){"{0}|{1}|{2}|{3}|{4}|{5}"-f $scheduleRow.Period,(F $scheduleRow.NWC 0),(F $scheduleRow.LongOperatingAssets 0),(F $scheduleRow.InvestedCapital 0),(F $scheduleRow.Debt 0),(F $scheduleRow.OwnerCapital 0)}
    "P | Distress | Combination | Robotaxis m | Bots m | AI rev share | AI GP share | AI share pass | Energy GP share | OCF margin | OCF+ pass | Cum OCF | Corp borrow pass"
    foreach($scheduleRow in $outcome.Rows){"{0}|0|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}"-f $scheduleRow.Period,$scheduleRow.CombinationPass,(F $scheduleRow.RobotaxisM 2),(F $scheduleRow.BotsM 2),(P $scheduleRow.AIRevenueShare 1),(P $scheduleRow.AIGPShare 1),$scheduleRow.AISharePass,(P $scheduleRow.EnergyGPShare 1),(P $scheduleRow.OwnerMargin 1),$scheduleRow.PositiveOwnerPass,(F $scheduleRow.CumOwnerCash 0),$scheduleRow.CorporateBorrowPass}
    "Terminal: g $(P $outcome.G 2); P10 growth $(P $outcome.Growth10 2); revenue $(F $outcome.TermRevenue 0); op margin $(P $outcome.TermOpMargin 1); D&A $(F $outcome.TermDA 0); capex $(F $outcome.TermCapex 0); WC $(F $outcome.TermWC 0); other $(F $outcome.TermOther 0); net investment $(F $outcome.TermNetInvestment 0); reinvestment rate $(P $outcome.ReinvestmentRate 1); return new capital $(P $outcome.NewCapitalReturn 1); BS ROIC $(P $outcome.BalanceSheetROIC 1); owner cash $(F $outcome.TermOwnerCash 0)."
    "Value: $(F $outcome.PerShare 2); no borrowing $(F $outcome.ValueNoBorrow 2); pre-fade P6 ratios $(F $outcome.PreFadeValue 2); r-100bp $(F $outcome.RateValues[([decimal]($R-0.01)).ToString()] 2); r $(F $outcome.RateValues[$R.ToString()] 2); r+100bp $(F $outcome.RateValues[([decimal]($R+0.01)).ToString()] 2)."
    "Final partition diagnostics: A=$($outcome.AFinal), E=$($outcome.EFinal), O=$($outcome.OFinal); AI share qualifying years=$($outcome.AIShares), positive late years=$($outcome.PositiveLate), energy+OCF qualifying years=$($outcome.EnergyQual), negative late years=$($outcome.NegativeLate), late borrowing years=$($outcome.BorrowLate)."
    ""
}
"=== D Financial Distress ==="
"P | Date | Revenue | Op income | Common NI | D&A | Capex | WC inv | Net borrow | Owner cash | Cum owner cash | Distress pass"
foreach($scheduleRow in $D.Rows){"{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}"-f $scheduleRow.Period,$scheduleRow.Date,(F $scheduleRow.Revenue 0),(F $scheduleRow.OperatingIncome 0),(F $scheduleRow.CommonNI 0),(F $scheduleRow.DA 0),(F $scheduleRow.Capex 0),(F $scheduleRow.WCInvestment 0),(F $scheduleRow.NetBorrowing 0),(F $scheduleRow.OwnerCash 0),(F $scheduleRow.CumOwnerCash 0),$scheduleRow.DistressPass}
"Distress unfloored per share $(F $D.Unfloored 2); reported value $(F $D.PerShare 2)."
"WEIGHTED PER SHARE: $(F $weighted 2)"
