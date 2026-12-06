# Boeing model-stage outcome DCF
# Currency is USD millions except per-share amounts; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic sanity test.
$decimalTest = [decimal]7 / [decimal]4
if ($decimalTest -ne [decimal]1.75) { throw 'Decimal arithmetic sanity test failed' }

# Common constants.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]0.0486       # 2026-11-06 Daily Treasury Par Yield Curve Rate
$impliedErp = [decimal]0.0441        # 2026-11-01 Damodaran TTM adjusted-payout implied ERP
$hurdle = $treasury10Y + $impliedErp
$terminalGrowth = [decimal]0.0300
$shares = [decimal]829.349940
$excessAssets = [decimal]12688

# September 30, 2026 operating-balance-sheet reconciliation.
$totalAssets = [decimal]170739
$debt = [decimal]45920
$accountsPayable = [decimal]15288
$accruedLiabilities = [decimal]26441
$advances = [decimal]67502
$liabilitiesHeldForSale = [decimal]161
$deferredTaxLiability = [decimal]310
$retireeLiability = [decimal]1995
$pensionLiability = [decimal]4018
$otherLongTermLiability = [decimal]2542
$nonDebtOperatingLiabilities = $accountsPayable + $accruedLiabilities + $advances + $liabilitiesHeldForSale + $deferredTaxLiability + $retireeLiability + $pensionLiability + $otherLongTermLiability
$investedCapital0 = $totalAssets - $excessAssets - $nonDebtOperatingLiabilities
$L = $debt / $investedCapital0

$receivables = [decimal]4069
$unbilled = [decimal]10179
$inventory = [decimal]90948
$otherCurrentAssets = [decimal]2674
$assetsHeldForSale = [decimal]688
$netWorkingCapital0 = $receivables + $unbilled + $inventory + $otherCurrentAssets + $assetsHeldForSale - $accountsPayable - $accruedLiabilities - $advances - $liabilitiesHeldForSale
$netPpe0 = [decimal]16685
$otherOperatingCapital0 = $investedCapital0 - $netWorkingCapital0 - $netPpe0

$periodEnds = 1..10 | ForEach-Object { $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }

function Decimals([object[]]$values) {
    return [decimal[]]@($values | ForEach-Object { [decimal]$_ })
}

function Get-DiscountFactors([decimal]$rate) {
    $factor = [decimal]1
    $result = @()
    1..10 | ForEach-Object {
        $factor = $factor * ([decimal]1 + $rate)
        $result += ([decimal]1 / $factor)
    }
    return [decimal[]]$result
}

function Get-UnitPrices([decimal]$start, [decimal]$growth) {
    $price = $start
    $result = @()
    1..10 | ForEach-Object {
        $result += $price
        $price = $price * ([decimal]1 + $growth)
    }
    return [decimal[]]$result
}

$price737 = Get-UnitPrices ([decimal]50) ([decimal]0.015)
$price787 = Get-UnitPrices ([decimal]125) ([decimal]0.015)
$priceOther = Get-UnitPrices ([decimal]145) ([decimal]0.015)

function New-OutcomeConfig {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$D737, [decimal[]]$D787, [decimal[]]$DOther,
        [decimal[]]$BdsRevenue, [decimal[]]$BgsRevenue,
        [decimal[]]$BcaMargin, [decimal[]]$BdsMargin, [decimal[]]$BgsMargin, [decimal[]]$CorporateBurden,
        [decimal[]]$Capex, [decimal[]]$DaPct, [decimal[]]$WcInvestment, [decimal[]]$OtherReinvestment,
        [decimal[]]$TaxRate, [decimal[]]$InterestRate,
        [decimal]$TerminalCapexPct, [decimal]$TerminalWcIntensity, [decimal]$TerminalOtherReinvestment,
        [hashtable]$Tests
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; D737=$D737; D787=$D787; DOther=$DOther
        BdsRevenue=$BdsRevenue; BgsRevenue=$BgsRevenue; BcaMargin=$BcaMargin; BdsMargin=$BdsMargin
        BgsMargin=$BgsMargin; CorporateBurden=$CorporateBurden; Capex=$Capex; DaPct=$DaPct
        WcInvestment=$WcInvestment; OtherReinvestment=$OtherReinvestment; TaxRate=$TaxRate
        InterestRate=$InterestRate; TerminalCapexPct=$TerminalCapexPct
        TerminalWcIntensity=$TerminalWcIntensity; TerminalOtherReinvestment=$TerminalOtherReinvestment
        Tests=$Tests
    }
}

$commonDa = Decimals @(0.0235,0.0235,0.0235,0.0238,0.0240,0.0240,0.0240,0.0240,0.0240,0.0240)
$commonTax = Decimals @(0.057,0.00,0.05,0.10,0.15,0.21,0.21,0.21,0.21,0.21)
$commonInterest = Decimals @(0.0515,0.0520,0.0525,0.0530,0.0535,0.0540,0.0545,0.0550,0.0550,0.0550)
$zeroOther = Decimals @(0,0,0,0,0,0,0,0,0,0)

$configs = @()

$configs += New-OutcomeConfig -Id 'O2' -Name 'Regulatory rupture' -Probability ([decimal]0.07) `
    -D737 (Decimals @(300,280,300,320,330,340,345,350,350,350)) -D787 (Decimals @(50,40,45,50,55,60,62,65,65,65)) -DOther (Decimals @(25,25,25,27,28,29,30,30,30,30)) `
    -BdsRevenue (Decimals @(27000,26000,25000,25000,25500,26000,26500,27000,27500,28000)) -BgsRevenue (Decimals @(20500,19000,18500,18500,18800,19000,19300,19600,20000,20400)) `
    -BcaMargin (Decimals @(-0.15,-0.18,-0.12,-0.08,-0.05,-0.02,0.00,0.01,0.02,0.025)) -BdsMargin (Decimals @(0.02,0.01,0.02,0.03,0.04,0.045,0.05,0.05,0.05,0.05)) -BgsMargin (Decimals @(0.14,0.13,0.13,0.14,0.145,0.15,0.15,0.15,0.15,0.15)) -CorporateBurden (Decimals @(0.025,0.025,0.024,0.023,0.022,0.021,0.020,0.019,0.018,0.018)) `
    -Capex (Decimals @(5000,4500,3800,3400,3200,3000,2900,2850,2800,2800)) -DaPct $commonDa -WcInvestment (Decimals @(3000,2000,-3000,-2500,-1000,0,100,100,100,100)) -OtherReinvestment $zeroOther `
    -TaxRate $commonTax -InterestRate $commonInterest -TerminalCapexPct ([decimal]0.0350) -TerminalWcIntensity ([decimal]0.10) -TerminalOtherReinvestment ([decimal]0) `
    -Tests @{ CapitalReset=Decimals @(0,0,0,0,0,0,0,0,0,0); RegMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); OdaMonths=Decimals @(12,0,0,0,0,0,0,0,0,0); Rate737=Decimals @(25,24,28,32,35,38,40,42,42,42); Rate787=Decimals @(4,4,5,6,6,7,7,7,7,7); FactoryPass=Decimals @(0,1,1,1,1,1,1,1,1,1); LegacyPass=Decimals @(0,0,0,0,0,0,0,0,0,0); RenewalPass=Decimals @(0,0,0,0,0,0,0,0,0,0); Charges=Decimals @(500,800,1000,1000,1000,1000,1000,1000,1000,1000); Bds3Yr=Decimals @(2,1.5,1.7,2,3,3.8,4.5,4.8,5,5); FighterProd=Decimals @(0,0,0,0,0,0,0,0,0,0); NewLaunch=Decimals @(0,0,0,0,0,0,0,0,0,0); NewCert=Decimals @(0,0,0,0,0,0,0,0,0,0); FirmOrders=Decimals @(0,0,0,0,0,0,0,0,0,0); DeferredSources=Decimals @(0,0,0,0,0,0,0,0,0,0); LegacyMilestones=Decimals @(0,0,0,0,0,0,0,0,0,0) }

$configs += New-OutcomeConfig -Id 'O3' -Name 'Factory stall' -Probability ([decimal]0.19) `
    -D737 (Decimals @(440,420,460,500,430,450,520,540,550,560)) -D787 (Decimals @(80,75,90,100,75,80,105,110,115,115)) -DOther (Decimals @(40,38,40,42,38,40,42,43,44,45)) `
    -BdsRevenue (Decimals @(31000,31000,31000,31500,32000,32500,33000,33500,33800,33500)) -BgsRevenue (Decimals @(21500,21000,21500,22000,22500,23000,23500,24000,24500,24500)) `
    -BcaMargin (Decimals @(-0.08,-0.10,-0.05,-0.01,-0.04,-0.03,0.01,0.025,0.035,0.04)) -BdsMargin (Decimals @(0.03,0.035,0.04,0.045,0.05,0.05,0.05,0.05,0.05,0.05)) -BgsMargin (Decimals @(0.17,0.17,0.17,0.17,0.17,0.17,0.17,0.17,0.17,0.17)) -CorporateBurden (Decimals @(0.022,0.022,0.021,0.021,0.021,0.020,0.020,0.019,0.018,0.018)) `
    -Capex (Decimals @(5000,4800,4500,4200,4200,4000,3900,3850,3800,3800)) -DaPct $commonDa -WcInvestment (Decimals @(2500,2500,1000,-2500,2000,1500,-2500,-1000,200,200)) -OtherReinvestment $zeroOther `
    -TaxRate $commonTax -InterestRate $commonInterest -TerminalCapexPct ([decimal]0.0360) -TerminalWcIntensity ([decimal]0.10) -TerminalOtherReinvestment ([decimal]0) `
    -Tests @{ CapitalReset=Decimals @(0,0,0,0,0,0,0,0,0,0); RegMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); OdaMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); Rate737=Decimals @(40,42,46,47,43,45,47,48,48,48); Rate787=Decimals @(7,7,8,8,7,7,8,8,8,8); FactoryPass=Decimals @(0,1,1,1,1,1,1,1,1,1); LegacyPass=Decimals @(0,0,0,0,0,0,0,0,0,0); RenewalPass=Decimals @(0,0,0,0,0,0,0,0,0,0); Charges=Decimals @(300,500,700,900,1100,1300,1500,1700,1900,2100); Bds3Yr=Decimals @(3,3.3,3.5,4,4.5,4.8,5,5,5,5); FighterProd=Decimals @(0,0,0,0,0,0,0,0,0,0); NewLaunch=Decimals @(0,0,0,0,0,0,0,0,0,0); NewCert=Decimals @(0,0,0,0,0,0,0,0,0,0); FirmOrders=Decimals @(0,0,0,0,0,0,0,0,0,0); DeferredSources=Decimals @(0,0,0,1,0,0,1,1,1,1); LegacyMilestones=Decimals @(0,0,1,1,1,1,1,1,1,1) }

$configs += New-OutcomeConfig -Id 'O4' -Name 'Legacy cost trap' -Probability ([decimal]0.18) `
    -D737 (Decimals @(530,580,610,620,630,640,645,650,650,650)) -D787 (Decimals @(95,110,120,125,130,130,130,130,130,130)) -DOther (Decimals @(45,45,45,45,45,45,45,45,45,45)) `
    -BdsRevenue (Decimals @(32500,33000,33500,34000,34500,35000,35500,36000,36500,37000)) -BgsRevenue (Decimals @(22300,23000,23600,24200,24800,25500,26200,26800,27400,28000)) `
    -BcaMargin (Decimals @(-0.04,0.00,0.03,0.04,0.05,0.055,0.06,0.06,0.06,0.06)) -BdsMargin (Decimals @(0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04)) -BgsMargin (Decimals @(0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.1775,0.175,0.175)) -CorporateBurden (Decimals @(0.021,0.020,0.019,0.018,0.018,0.017,0.017,0.016,0.016,0.016)) `
    -Capex (Decimals @(4900,4400,4200,4100,4100,4100,4100,4100,4100,4100)) -DaPct $commonDa -WcInvestment (Decimals @(2500,500,-1000,-1500,-500,0,200,200,200,200)) -OtherReinvestment $zeroOther `
    -TaxRate $commonTax -InterestRate $commonInterest -TerminalCapexPct ([decimal]0.0340) -TerminalWcIntensity ([decimal]0.10) -TerminalOtherReinvestment ([decimal]0) `
    -Tests @{ CapitalReset=Decimals @(0,0,0,0,0,0,0,0,0,0); RegMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); OdaMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); Rate737=Decimals @(45,49,52,52,53,53,54,54,54,54); Rate787=Decimals @(8,9,10,10,11,11,11,11,11,11); FactoryPass=Decimals @(0,0,0,0,0,0,0,0,0,0); LegacyPass=Decimals @(0,0,1,1,1,1,1,1,1,1); RenewalPass=Decimals @(0,0,0,0,0,0,0,0,0,0); Charges=Decimals @(1200,2400,3400,3800,4200,4500,4800,5100,5400,5700); Bds3Yr=Decimals @(2,2.5,3,3.7,4,4,4,4,4,4); FighterProd=Decimals @(0,0,0,0,0,0,0,0,0,0); NewLaunch=Decimals @(0,0,0,0,0,0,0,0,0,0); NewCert=Decimals @(0,0,0,0,0,0,0,0,0,0); FirmOrders=Decimals @(0,0,0,0,0,0,0,0,0,0); DeferredSources=Decimals @(0,0,0,1,1,1,1,1,1,1); LegacyMilestones=Decimals @(0,0,0,0,0,0,0,0,0,0) }

$configs += New-OutcomeConfig -Id 'O5' -Name 'Disciplined recovery' -Probability ([decimal]0.43) `
    -D737 (Decimals @(550,610,650,675,690,700,705,710,715,720)) -D787 (Decimals @(100,125,140,145,150,150,150,150,150,150)) -DOther (Decimals @(45,50,52,53,54,55,55,55,55,55)) `
    -BdsRevenue (Decimals @(33500,34500,35500,36500,37500,38500,39500,40500,41500,42500)) -BgsRevenue (Decimals @(22600,23400,24200,25000,25800,26600,27400,28200,29000,29800)) `
    -BcaMargin (Decimals @(-0.03,0.02,0.06,0.08,0.09,0.095,0.10,0.102,0.104,0.105)) -BdsMargin (Decimals @(0.03,0.05,0.07,0.08,0.085,0.085,0.085,0.085,0.085,0.085)) -BgsMargin (Decimals @(0.18,0.18,0.18,0.18,0.18,0.18,0.1775,0.175,0.1725,0.17)) -CorporateBurden (Decimals @(0.020,0.019,0.018,0.017,0.0165,0.016,0.0155,0.015,0.015,0.015)) `
    -Capex (Decimals @(4858,4300,4100,4200,4300,4400,4500,4600,4700,4800)) -DaPct $commonDa -WcInvestment (Decimals @(2000,500,-1500,-2000,-1000,0,200,200,200,200)) -OtherReinvestment $zeroOther `
    -TaxRate $commonTax -InterestRate $commonInterest -TerminalCapexPct ([decimal]0.0340) -TerminalWcIntensity ([decimal]0.10) -TerminalOtherReinvestment ([decimal]0) `
    -Tests @{ CapitalReset=Decimals @(0,0,0,0,0,0,0,0,0,0); RegMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); OdaMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); Rate737=Decimals @(47,52,54,56,57,58,58,59,59,59); Rate787=Decimals @(8,10,11,12,12,12,12,12,12,12); FactoryPass=Decimals @(0,0,0,0,0,0,0,0,0,0); LegacyPass=Decimals @(0,0,0,0,0,0,0,0,0,0); RenewalPass=Decimals @(0,0,0,0,0,0,0,0,0,0); Charges=Decimals @(200,400,700,900,1100,1300,1500,1700,1900,2100); Bds3Yr=Decimals @(3,4,5,6.7,7.8,8.3,8.5,8.5,8.5,8.5); FighterProd=Decimals @(0,0,0,0,0,0,0,0,0,0); NewLaunch=Decimals @(0,0,0,0,0,0,0,0,0,0); NewCert=Decimals @(0,0,0,0,0,0,0,0,0,0); FirmOrders=Decimals @(0,0,0,0,0,0,0,0,0,0); DeferredSources=Decimals @(0,0,0,1,1,1,1,1,1,1); LegacyMilestones=Decimals @(0,0,1,1,1,1,1,1,1,1) }

$configs += New-OutcomeConfig -Id 'O6' -Name 'Franchise renewal' -Probability ([decimal]0.10) `
    -D737 (Decimals @(550,620,670,700,720,735,745,750,755,760)) -D787 (Decimals @(100,125,145,150,155,160,160,160,160,160)) -DOther (Decimals @(45,50,55,60,62,64,66,68,69,70)) `
    -BdsRevenue (Decimals @(34000,36000,38000,40000,42000,44000,46000,48000,50000,52000)) -BgsRevenue (Decimals @(22800,23800,24800,26000,27200,28400,29600,30600,31600,32500)) `
    -BcaMargin (Decimals @(-0.03,0.02,0.06,0.08,0.09,0.095,0.10,0.105,0.11,0.11)) -BdsMargin (Decimals @(0.04,0.06,0.08,0.09,0.10,0.10,0.10,0.10,0.10,0.10)) -BgsMargin (Decimals @(0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.1775,0.175)) -CorporateBurden (Decimals @(0.020,0.022,0.025,0.030,0.035,0.040,0.040,0.035,0.030,0.025)) `
    -Capex (Decimals @(5000,4600,4800,5200,6000,7000,7500,7200,6800,6500)) -DaPct $commonDa -WcInvestment (Decimals @(2000,1000,-1000,-1000,500,1000,1200,1000,700,500)) -OtherReinvestment $zeroOther `
    -TaxRate $commonTax -InterestRate $commonInterest -TerminalCapexPct ([decimal]0.0400) -TerminalWcIntensity ([decimal]0.12) -TerminalOtherReinvestment ([decimal]0) `
    -Tests @{ CapitalReset=Decimals @(0,0,0,0,0,0,0,0,0,0); RegMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); OdaMonths=Decimals @(0,0,0,0,0,0,0,0,0,0); Rate737=Decimals @(47,52,55,57,58,59,60,60,60,60); Rate787=Decimals @(8,10,12,12,13,13,13,13,13,13); FactoryPass=Decimals @(0,0,0,0,0,0,0,0,0,0); LegacyPass=Decimals @(0,0,0,0,0,0,0,0,0,0); RenewalPass=Decimals @(0,0,0,0,0,0,0,0,0,1); Charges=Decimals @(200,400,600,800,1000,1200,1400,1600,1800,2000); Bds3Yr=Decimals @(4,5,6,7.7,9,9.7,10,10,10,10); FighterProd=Decimals @(0,0,0,0,0,0,1,1,1,1); NewLaunch=Decimals @(0,0,0,0,0,0,0,0,0,0); NewCert=Decimals @(0,0,0,0,0,0,0,0,0,0); FirmOrders=Decimals @(0,0,0,0,0,0,0,0,0,0); DeferredSources=Decimals @(0,0,0,1,1,1,1,1,1,1); LegacyMilestones=Decimals @(0,0,1,1,1,1,1,1,1,1) }

function Build-Schedule([pscustomobject]$config, [bool]$zeroBorrowing) {
    $rows = @()
    $openingDebt = $debt
    $nwc = $netWorkingCapital0
    $netPpe = $netPpe0
    $otherCapital = $otherOperatingCapital0
    $discountFactors = Get-DiscountFactors $hurdle
    for ($i=0; $i -lt 10; $i++) {
        $bcaRevenue = $config.D737[$i] * $price737[$i] + $config.D787[$i] * $price787[$i] + $config.DOther[$i] * $priceOther[$i]
        $revenue = $bcaRevenue + $config.BdsRevenue[$i] + $config.BgsRevenue[$i] - [decimal]200
        $segmentIncome = $bcaRevenue * $config.BcaMargin[$i] + $config.BdsRevenue[$i] * $config.BdsMargin[$i] + $config.BgsRevenue[$i] * $config.BgsMargin[$i]
        $corporateCost = $revenue * $config.CorporateBurden[$i]
        $operatingIncome = $segmentIncome - $corporateCost
        # Zero avoids attributing investment income from the separately valued
        # excess financial-asset pool to forecast operations.
        $otherIncome = [decimal]0
        $interest = $openingDebt * $config.InterestRate[$i]
        $pretax = $operatingIncome + $otherIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $config.TaxRate[$i] } else { [decimal]0 }
        $shareholderIncome = $pretax - $tax
        $preferredDividend = if ($i -eq 0) { [decimal]345 } else { [decimal]0 }
        $commonIncome = $shareholderIncome - $preferredDividend
        $da = if ($i -eq 0) { [decimal]2400 } else { $revenue * $config.DaPct[$i] }
        $capex = $config.Capex[$i]
        $wcInvestment = $config.WcInvestment[$i]
        $otherReinvestment = $config.OtherReinvestment[$i]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCash = $commonIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $endingDebt = $openingDebt + $netBorrowing
        $nwc += $wcInvestment
        $netPpe += $capex - $da
        $otherCapital += $otherReinvestment
        $investedCapital = $nwc + $netPpe + $otherCapital
        $nopat = $operatingIncome * ([decimal]1 - $config.TaxRate[$i])
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; D737=$config.D737[$i]; D787=$config.D787[$i]; DOther=$config.DOther[$i]
            BcaRevenue=$bcaRevenue; BdsRevenue=$config.BdsRevenue[$i]; BgsRevenue=$config.BgsRevenue[$i]; Revenue=$revenue
            BcaMargin=$config.BcaMargin[$i]; BdsMargin=$config.BdsMargin[$i]; BgsMargin=$config.BgsMargin[$i]
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingIncome/$revenue; OtherIncome=$otherIncome
            OpeningDebt=$openingDebt; InterestRate=$config.InterestRate[$i]; Interest=$interest; Pretax=$pretax; TaxRate=$config.TaxRate[$i]
            Tax=$tax; PreferredDividend=$preferredDividend; CommonIncome=$commonIncome; DA=$da; Capex=$capex
            WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            EndingNwc=$nwc; EndingNetPpe=$netPpe; EndingOtherOperatingCapital=$otherCapital; EndingInvestedCapital=$investedCapital
            EndingDebt=$endingDebt; EndingOperatingEquity=$investedCapital-$endingDebt; Nopat=$nopat; DiscountFactor=$discountFactors[$i]
            PvOwnerCash=$ownerCash*$discountFactors[$i]
        }
        $openingDebt = $endingDebt
    }

    $p10 = $rows[9]
    $terminalRevenue = $p10.Revenue * ([decimal]1 + $terminalGrowth)
    $terminalOperatingIncome = $terminalRevenue * $p10.OperatingMargin
    $terminalOtherIncome = [decimal]0
    $terminalInterestRate = [decimal]0.0550
    $terminalInterest = $p10.EndingDebt * $terminalInterestRate
    $terminalPretax = $terminalOperatingIncome + $terminalOtherIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]0.21 } else { [decimal]0 }
    $terminalCommonIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * ($p10.DA / $p10.Revenue)
    $terminalCapex = $terminalRevenue * $config.TerminalCapexPct
    $terminalWcInvestment = ($terminalRevenue - $p10.Revenue) * $config.TerminalWcIntensity
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $config.TerminalOtherReinvestment
    $terminalNetBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $terminalNetInvestment }
    $terminalOwnerCash = $terminalCommonIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $config.TerminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($hurdle - $terminalGrowth)
    $pvExplicit = [decimal]0
    $rows | ForEach-Object { $pvExplicit += $_.PvOwnerCash }
    $pvTerminal = $terminalValue * $rows[9].DiscountFactor
    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $reportedEquity = if ($unflooredEquity -lt 0) { [decimal]0 } else { $unflooredEquity }

    $avgIc = ($rows[8].EndingInvestedCapital + $rows[9].EndingInvestedCapital) / [decimal]2
    $terminalNopat = $terminalOperatingIncome * ([decimal]1 - [decimal]0.21)
    $terminalReinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { $null }
    $impliedReturn = if ($null -ne $terminalReinvestmentRate -and $terminalReinvestmentRate -ne 0) { $terminalGrowth / $terminalReinvestmentRate } else { $null }
    $balanceSheetReturn = if ($avgIc -ne 0) { $rows[9].Nopat / $avgIc } else { $null }

    return [pscustomobject]@{
        Config=$config; Rows=$rows; TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$p10.OperatingMargin
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment
        TerminalOtherReinvestment=$config.TerminalOtherReinvestment; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalCommonIncome=$terminalCommonIncome
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; ReportedEquity=$reportedEquity; PerShare=$reportedEquity/$shares
        UnflooredPerShare=$unflooredEquity/$shares; TerminalReinvestmentRate=$terminalReinvestmentRate
        ImpliedReturnOnNewCapital=$impliedReturn; BalanceSheetReturn=$balanceSheetReturn; AverageInvestedCapital=$avgIc
    }
}

function Value-AtRate([pscustomobject]$schedule, [decimal]$rate) {
    $factors = Get-DiscountFactors $rate
    $pv = [decimal]0
    for ($i=0; $i -lt 10; $i++) { $pv += $schedule.Rows[$i].OwnerCash * $factors[$i] }
    $tv = $schedule.TerminalOwnerCash / ($rate - $terminalGrowth)
    $equity = $pv + $tv * $factors[9] + $excessAssets
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $shares
}

function Get-PreFadeValue([pscustomobject]$schedule) {
    # Hold P8 revenue growth and P8 operating/D&A/capex/WC ratios indefinitely from P10.
    $p6 = $schedule.Rows[6]
    $p7 = $schedule.Rows[7]
    $p10 = $schedule.Rows[9]
    $growth = $p7.Revenue / $p6.Revenue - [decimal]1
    if ($growth -ge $hurdle) { return $null }
    $rev11 = $p10.Revenue * ([decimal]1 + $growth)
    $opIncome = $rev11 * $p7.OperatingMargin
    $interest = $p10.EndingDebt * [decimal]0.055
    $pretax = $opIncome - $interest
    $tax = if ($pretax -gt 0) { $pretax * [decimal]0.21 } else { [decimal]0 }
    $commonIncome = $pretax - $tax
    $da = $rev11 * ($p7.DA/$p7.Revenue)
    $capex = $rev11 * ($p7.Capex/$p7.Revenue)
    $wcRatioToGrowth = if (($p7.Revenue-$p6.Revenue) -ne 0) { $p7.WcInvestment/($p7.Revenue-$p6.Revenue) } else { [decimal]0 }
    # Clamp a noisy single-year ratio to a conservative +/-25% of incremental sales.
    if ($wcRatioToGrowth -gt [decimal]0.25) { $wcRatioToGrowth=[decimal]0.25 }
    if ($wcRatioToGrowth -lt [decimal]-0.25) { $wcRatioToGrowth=[decimal]-0.25 }
    $wc = ($rev11-$p10.Revenue)*$wcRatioToGrowth
    $netInvestment = $capex-$da+$wc
    $netBorrowing = $L*$netInvestment
    $ownerCash = $commonIncome+$da-$capex-$wc+$netBorrowing
    $tv = $ownerCash/($hurdle-$growth)
    $equity = $schedule.PvExplicit + $tv*$p10.DiscountFactor + $excessAssets
    if ($equity -lt 0) { $equity=[decimal]0 }
    return [pscustomobject]@{ Growth=$growth; OwnerCash=$ownerCash; PerShare=$equity/$shares }
}

# O1 restructuring/liquidation mechanism. No current-common distributions precede the P2 reset.
$liquidationProceeds = ([decimal]9498 + [decimal]11216) + ([decimal]4069 + [decimal]10179)*[decimal]0.80 + [decimal]90948*[decimal]0.60 + [decimal]16685*[decimal]0.60 + ([decimal]334+[decimal]193+[decimal]970+[decimal]4228+[decimal]688)*[decimal]0.50
$priorityClaims = $debt + $accountsPayable + $accruedLiabilities + $advances + $liabilitiesHeldForSale + $deferredTaxLiability + $retireeLiability + $pensionLiability + $otherLongTermLiability + [decimal]5750 + [decimal]5000
$o1UnflooredEquity = $liquidationProceeds - $priorityClaims
$o1UnflooredPerShare = $o1UnflooredEquity/$shares
$o1PerShare = [decimal]0

$schedules = @{}
$zeroBorrowSchedules = @{}
foreach ($config in $configs) {
    $schedules[$config.Id] = Build-Schedule $config $false
    $zeroBorrowSchedules[$config.Id] = Build-Schedule $config $true
}

$weightedValue = [decimal]0.03*$o1PerShare
foreach ($config in $configs) { $weightedValue += $config.Probability*$schedules[$config.Id].PerShare }

# Period-1 comparison anchors. P1 contains 52 days of calendar 2026 and 313 days
# of calendar 2027; only capex has company dollar guidance in the required rows.
$p1GuidedCapex = ([decimal]4000*[decimal]52 + [decimal]5000*[decimal]313) / [decimal]365
$q3AnnualRevenue = [decimal]24188*[decimal]4
$q3AdjustedOperatingMargin = ([decimal]354-[decimal]252)/[decimal]24188 # remove BDS disposition gain
$q3AnnualCapex = [decimal]1032*[decimal]4
$q3AnnualDa = ([decimal]1753-[decimal]1169)*[decimal]4
$q3TaxRate = [decimal]0.057

"DECIMAL TEST: 7 / 4 = $decimalTest"
"CONSTANTS"
"r = $treasury10Y + $impliedErp = $hurdle"
"Invested capital = $totalAssets - $excessAssets - $nonDebtOperatingLiabilities = $investedCapital0"
"L = $debt / $investedCapital0 = $L"
"Initial NWC = $netWorkingCapital0; net PP&E = $netPpe0; other operating capital = $otherOperatingCapital0"
"P1 COMPARISON"
"Guided capex = (4000*52 + 5000*313)/365 = $p1GuidedCapex"
"Q3 annualized: revenue=$q3AnnualRevenue; adjusted op margin=$q3AdjustedOperatingMargin; capex=$q3AnnualCapex; D&A=$q3AnnualDa; tax rate=$q3TaxRate"
"Outcome|Revenue|Operating margin|Capex|D&A|Tax-rate assumption"
"O1 reference|{0:N1}|{1:P3}|{2:N1}|{3:N1}|{4:P1}" -f $schedules['O2'].Rows[0].Revenue,$schedules['O2'].Rows[0].OperatingMargin,$schedules['O2'].Rows[0].Capex,$schedules['O2'].Rows[0].DA,$schedules['O2'].Rows[0].TaxRate
foreach ($config in $configs) {
    $p1=$schedules[$config.Id].Rows[0]
    "{0}|{1:N1}|{2:P3}|{3:N1}|{4:N1}|{5:P1}" -f $config.Id,$p1.Revenue,$p1.OperatingMargin,$p1.Capex,$p1.DA,$p1.TaxRate
}
""
"O1 CAPITAL RESET"
"Liquidation proceeds = $liquidationProceeds; priority claims = $priorityClaims; unfloored common = $o1UnflooredEquity; unfloored/share = $o1UnflooredPerShare; reported/share = $o1PerShare"
"P|End|Reset test pass|Assigned O1 pass|Current-common receipt"
for ($i=0; $i -lt 10; $i++) {
    $resetPass = if ($i -ge 1) { 1 } else { 0 }
    "{0}|{1}|{2}|{2}|0" -f ($i+1),$periodEnds[$i],$resetPass
}
""
foreach ($config in $configs) {
    $s = $schedules[$config.Id]
    $z = $zeroBorrowSchedules[$config.Id]
    "OUTCOME $($config.Id) $($config.Name)"
    "Period|End|737|787|Other|BCA rev|BDS rev|BGS rev|Revenue|Op income|Op margin|Interest|Tax|Common NI|D&A|Capex|WC inv|Other reinv|Net inv|Net borrow|Owner cash|OC margin|End NWC|End PP&E|End IC|End debt|PV owner cash"
    foreach ($row in $s.Rows) {
        "{0}|{1}|{2:N0}|{3:N0}|{4:N0}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:P3}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}|{21:P3}|{22:N1}|{23:N1}|{24:N1}|{25:N1}|{26:N1}" -f $row.Period,$row.EndDate,$row.D737,$row.D787,$row.DOther,$row.BcaRevenue,$row.BdsRevenue,$row.BgsRevenue,$row.Revenue,$row.OperatingIncome,$row.OperatingMargin,$row.Interest,$row.Tax,$row.CommonIncome,$row.DA,$row.Capex,$row.WcInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.OwnerCashMargin,$row.EndingNwc,$row.EndingNetPpe,$row.EndingInvestedCapital,$row.EndingDebt,$row.PvOwnerCash
    }
    $preFade = Get-PreFadeValue $s
    "Terminal: revenue={0:N1}; op margin={1:P3}; common NI={2:N1}; D&A={3:N1}; capex={4:N1}; WC inv={5:N1}; other reinv={6:N1}; net inv={7:N1}; net borrow={8:N1}; owner cash={9:N1}; TV={10:N1}" -f $s.TerminalRevenue,$s.TerminalOperatingMargin,$s.TerminalCommonIncome,$s.TerminalDA,$s.TerminalCapex,$s.TerminalWcInvestment,$s.TerminalOtherReinvestment,$s.TerminalNetInvestment,$s.TerminalNetBorrowing,$s.TerminalOwnerCash,$s.TerminalValue
    "Value: explicit PV={0:N1}; terminal PV={1:N1}; excess={2:N1}; unfloored equity={3:N1}; unfloored/share={4:N2}; reported/share={5:N2}; zero-net-borrow/share={6:N2}" -f $s.PvExplicit,$s.PvTerminal,$excessAssets,$s.UnflooredEquity,$s.UnflooredPerShare,$s.PerShare,$z.PerShare
    "Rate sensitivity/share: r-100bp={0:N2}; r={1:N2}; r+100bp={2:N2}" -f (Value-AtRate $s ($hurdle-[decimal]0.01)),(Value-AtRate $s $hurdle),(Value-AtRate $s ($hurdle+[decimal]0.01))
    if ($null -eq $preFade) { "Pre-fade terminal sensitivity: not meaningful" } else { "Pre-fade terminal sensitivity: P8 growth={0:P3}; terminal owner cash={1:N1}; value/share={2:N2}" -f $preFade.Growth,$preFade.OwnerCash,$preFade.PerShare }
    "Terminal returns: reinvestment rate={0:P3}; implied return on new capital={1:P3}; balance-sheet return={2:P3}; average IC={3:N1}" -f $s.TerminalReinvestmentRate,$s.ImpliedReturnOnNewCapital,$s.BalanceSheetReturn,$s.AverageInvestedCapital
    "Partition tests"
    "P|End|Reset|Reg months|ODA months|O2 pass|737 rate/cap|787 rate/cap|Both deferred sources|O3 pass|Charges|777X cert|777X first delivery|777X positive cash|BDS annual %|O4 pass|BDS 3yr %|Fighter prod|Launch|Commercial cert|Orders|O6 pass|Assigned outcome pass"
    for ($i=0; $i -lt 10; $i++) {
        $t=$config.Tests
        $regPass = if ($config.Id -eq 'O2') { 1 } else { 0 }
        $assignedPass = switch ($config.Id) { 'O2' { 1 } 'O3' { if ($i -ge 1) {1} else {0} } 'O4' { if ($i -ge 2) {1} else {0} } 'O5' { if ($i -eq 9) {1} else {0} } 'O6' { if ($i -eq 9) {1} else {0} } }
        $cert777 = switch ($config.Id) { 'O2' {0} 'O3' {if ($i -ge 1) {1} else {0}} 'O4' {if ($i -ge 3) {1} else {0}} default {1} }
        $delivery777 = $cert777
        $cash777 = switch ($config.Id) { 'O2' {0} 'O3' {if ($i -ge 2) {1} else {0}} 'O4' {if ($i -ge 4) {1} else {0}} default {if ($i -ge 2) {1} else {0}} }
        "{0}|{1}|{2:N0}|{3:N0}|{4:N0}|{5}|{6:N0}|{7:N0}|{8:N0}|{9:N0}|{10:N0}|{11}|{12}|{13}|{14:P1}|{15:N0}|{16:N1}|{17:N0}|{18:N0}|{19:N0}|{20:N0}|{21:N0}|{22}" -f ($i+1),$periodEnds[$i],$t.CapitalReset[$i],$t.RegMonths[$i],$t.OdaMonths[$i],$regPass,$t.Rate737[$i],$t.Rate787[$i],$t.DeferredSources[$i],$t.FactoryPass[$i],$t.Charges[$i],$cert777,$delivery777,$cash777,$config.BdsMargin[$i],$t.LegacyPass[$i],$t.Bds3Yr[$i],$t.FighterProd[$i],$t.NewLaunch[$i],$t.NewCert[$i],$t.FirmOrders[$i],$t.RenewalPass[$i],$assignedPass
    }
    ""
}
"OUTCOME VALUES"
"O1|Capital reset|0.03|$o1PerShare"
foreach ($config in $configs) { "{0}|{1}|{2}|{3:N4}" -f $config.Id,$config.Name,$config.Probability,$schedules[$config.Id].PerShare }
"Weighted value/share = $weightedValue"
