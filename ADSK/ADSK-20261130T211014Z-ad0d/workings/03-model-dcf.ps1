$ErrorActionPreference = 'Stop'

# November 30, 2026. Dollars and shares are in millions. Array rates are basis points.
$asOf = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$rate = $treasury + $erp
$shares = [decimal]209
$moatReturn = [decimal]0.145
$preFadePeriod = 5
$operatingCash = [decimal]300
$trappedCash = [decimal]0
$privateRealization = [decimal]0.75
$latestRevenue = [decimal]8097

# Q3 FY27 10-Q, statement of financial position, note 4 and note 11.
$oct = @{ Cash = 1677; Securities = 224; Private = 392; AR = 939; Prepaid = 899; PPE = 127;
    ROU = 152; Intangible = 957; Goodwill = 7445; DTA = 852; OtherAssets = 1267;
    AP = 512; AccruedComp = 416; AccruedTax = 87; DeferredRevenue = 4231; Lease = 234;
    OtherAccrued = 188; TaxPayable = 196; DTL = 63; OtherLiabilities = 324;
    DebtCarrying = 4469; DebtFace = 4500; Equity = 3819; Assets = 14539 }
$debtTranches = @(
    @{ End = [datetime]'2027-10-31'; Face = 1000; Coupon = [decimal]0.0430 } # CP maturity proxy
    @{ End = [datetime]'2027-06-15'; Face = 500; Coupon = [decimal]0.0350 }
    @{ End = [datetime]'2029-09-15'; Face = 500; Coupon = [decimal]0.0505 }
    @{ End = [datetime]'2030-01-15'; Face = 500; Coupon = [decimal]0.0285 }
    @{ End = [datetime]'2031-12-15'; Face = 1000; Coupon = [decimal]0.0240 }
    @{ End = [datetime]'2033-09-15'; Face = 500; Coupon = [decimal]0.0565 }
    @{ End = [datetime]'2035-06-15'; Face = 500; Coupon = [decimal]0.0530 }
)

# AEC, AutoCAD/LT, manufacturing, other excluding MaintainX, MaintainX.
$families = 'AEC','AutoCAD','Mfg','Other','MaintainX'
$ytdFY27 = 3104,1533,1163,307,33
$q4Family = 1140,535,414,111.5,27
$q4Guide = 2220,2235
$fy27SalesGuide = 8360,8375
$fy27OMGuide = [decimal]0.27
$ytdEBIT = [decimal]1691
$fy27FcfGuide = 2725,2750
$fy27CapexGuide = [decimal]70
$ytdOCF = [decimal]1986
$ytdCapex = [decimal]44
$q4Gross = [decimal]0.908
$q4SalesCost = [decimal]0.319
$q4Research = [decimal]0.230
$q4DApct = [decimal]0.035
$q4SBCpct = [decimal]0.087
$q4TaxRate = [decimal]0.22
$q4OtherInvestment = [decimal]24
$novShareOfQ4Fcf = [decimal]0.20
$novBuybacks = [decimal]83
$novAwardWithholding = [decimal]21
$novSharePlanProceeds = [decimal]14
$physicalDepreciationPct = [decimal]0.0055
$leverageLimit = [decimal]3.50 # May 2025 credit agreement, section 5.03 ordinary maximum

# Forecast side inputs. g is perpetual growth; R is assigned by durable moat.
# First ratios below are for Feb-Nov FY28, with a separate Dec-Jan bridge in P1.
# Growth arrays describe P2-P10; FY28 is full fiscal year growth vs FY27.
$cases = [ordered]@{
    A = @{
        Name='Design Franchise'; Probability=[decimal]0.55; Moat=$true; g=[decimal]0.030; Tax=[decimal]0.22; Refi=[decimal]0.055
        FY28=1100,700,1100,500,13500
        AEC=1000,900,800,700,600,500,450,400,360; AutoCAD=700,600,500,450,400,380,350,320,310
        Mfg=1100,1000,900,800,700,600,500,450,400; Other=500,500,450,450,400,380,350,320,300; MaintainX=2500,2300,2000,1700,1400,1100,900,700,500
        Gross=9100,9100,9100,9080,9070,9060,9050,9050,9050,9050; Sales=3150,3100,3030,2960,2910,2870,2840,2820,2800,2800
        RD=2250,2220,2200,2190,2180,2180,2180,2190,2200,2200; Overhead=920,910,890,880,860,860,850,850,850,850
        DA=340,315,270,230,200,185,170,160,155,150; Capex=85,85,85,90,90,90,90,90,90,90
        WC=400,55,53,50,45,42,40,40,40,40; OtherCap=110,120,135,150,175; SBC=860,835,810,790,770,750,730,720,710,700
        TaxUse=45,45,35,30,20,0,0,0,0,0
    }
    B = @{
        Name='Lifecycle Platform'; Probability=[decimal]0.25; Moat=$true; g=[decimal]0.035; Tax=[decimal]0.22; Refi=[decimal]0.058
        FY28=1500,950,1400,900,16000
        AEC=1500,1600,1600,1500,1300,1100,900,700,520; AutoCAD=900,900,850,800,700,600,500,450,400
        Mfg=1400,1500,1500,1400,1200,1000,800,650,500; Other=1000,1100,1100,1000,900,800,700,600,500; MaintainX=4400,4300,3900,3400,2800,2200,1700,1300,900
        Gross=9040,9010,8960,8930,8900,8900,8920,8930,8940,8950; Sales=3200,3230,3220,3160,3070,2990,2930,2890,2850,2820
        RD=2330,2400,2480,2490,2470,2420,2380,2330,2300,2280; Overhead=940,980,1030,1000,950,890,840,830,820,810
        DA=360,340,305,275,250,225,210,205,200,200; Capex=100,110,120,130,135,130,125,125,120,120
        WC=460,110,120,115,100,90,80,70,65,60; OtherCap=150,200,240,275,300; SBC=880,880,870,860,850,840,820,800,790,780
        TaxUse=45,45,35,30,20,0,0,0,0,0
    }
    C = @{
        Name='Seat Compression'; Probability=[decimal]0.10; Moat=$true; g=[decimal]0.0225; Tax=[decimal]0.23; Refi=[decimal]0.063
        FY28=900,400,800,300,12500
        AEC=600,400,200,100,100,200,250,280,280; AutoCAD=100,-200,-300,-300,-200,-100,0,100,150
        Mfg=700,500,400,300,300,320,350,350,340; Other=300,200,200,200,200,250,250,250,250; MaintainX=2300,2000,1700,1400,1200,900,700,600,500
        Gross=9030,8960,8870,8790,8750,8720,8700,8710,8720,8730; Sales=3180,3210,3250,3250,3200,3160,3110,3080,3050,3030
        RD=2330,2380,2400,2410,2400,2330,2290,2270,2260,2260; Overhead=950,980,990,990,970,940,920,910,900,890
        DA=340,315,275,240,205,185,170,155,145,140; Capex=90,95,100,105,105,100,100,95,90,90
        WC=450,100,110,120,110,85,70,55,45,40; OtherCap=120,140,165,185,190; SBC=880,875,870,860,850,830,810,790,780,770
        TaxUse=40,35,30,25,15,5,0,0,0,0
    }
    D = @{
        Name='Workflow Displacement'; Probability=[decimal]0.09; Moat=$false; g=[decimal]0.0175; Tax=[decimal]0.24; Refi=[decimal]0.0725
        FY28=800,300,700,200,12000
        AEC=300,-100,-500,-600,-500,-300,-100,100,200; AutoCAD=-100,-500,-800,-900,-800,-500,-300,-50,50
        Mfg=400,100,-200,-300,-300,-200,0,100,200; Other=200,200,100,100,100,150,200,200,200; MaintainX=2000,1700,1400,1100,900,700,600,500,400
        Gross=9020,8950,8850,8700,8540,8450,8420,8430,8450,8460; Sales=3170,3270,3450,3590,3730,3710,3630,3550,3480,3450
        RD=2330,2400,2480,2500,2510,2420,2350,2290,2240,2200; Overhead=950,980,1020,1070,1080,1050,1000,950,920,900
        DA=330,300,260,225,190,165,145,135,125,120; Capex=85,85,90,90,90,85,85,80,80,80
        WC=480,120,170,205,210,185,140,105,75,60; OtherCap=100,110,120,135,140; SBC=880,890,900,910,900,875,850,825,800,780
        TaxUse=30,25,20,15,10,0,0,0,0,0
    }
}
$distress = @{ Probability=[decimal]0.01; Period=2; IP=2750; Cash=[decimal]0.80; AR=[decimal]0.75;
    Prepaid=[decimal]0.15; PPE=[decimal]0.50; Private=[decimal]0.40; Lease=[decimal]0.50;
    CustomerClaims=[decimal]0.15; LongOperatingClaims=[decimal]0.40; Admin=230 }

# Historical effective/cash tax and book ROIC inputs and peer reference data.
$history = @{ FY25Equity=2621; FY25Debt=2287; FY25Liquid=2153; FY25Private=168;
    FY26Equity=3045; FY26Debt=2483; FY26Liquid=2973; FY26Private=346; FY26EBIT=1578;
    LtmEBIT=2122; FY24Pretax=1136; FY25Pretax=1384; FY26Pretax=1603;
    FY24Tax=230; FY25Tax=272; FY26Tax=479; FY24CashTax=321; FY25CashTax=281; FY26CashTax=258 }
$peerStatTax=[decimal]0.21
$bentley = @{ Ebit=[decimal]362.621; EqNew=[decimal]1189.413; EqOld=[decimal]1040.987; DebtNew=[decimal]1248.912;
    DebtOld=[decimal]1388.088; CashNew=[decimal]123.278; CashOld=[decimal]64.009 }
$ptc = @{ Ebit=[decimal]896.062; EqNew=[decimal]3412.182; EqOld=[decimal]3826.229; DebtNew=[decimal]1609.763;
    DebtOld=[decimal]1197.434; CashNew=[decimal]232.852; CashOld=[decimal]184.415 }

function Sum-Decimal($Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += [decimal]$value }
    $sum
}
function Assert-Near([decimal]$Actual, [decimal]$Expected, [string]$Message) {
    if ([math]::Abs([decimal]($Actual - $Expected)) -gt [decimal]0.000001) { throw "$Message ($Actual vs $Expected)" }
}
function Get-Ratio($Case, [string]$Name, [int]$Index) { [decimal]$Case[$Name][$Index] / 10000 }

$checkFactor = [decimal]1
for ($i=0; $i -lt 2; $i++) { $checkFactor *= [decimal]1.10 }
Assert-Near ([decimal]::Round(100 / $checkFactor,6)) ([decimal]82.644628) 'Decimal arithmetic check failed'
$octLiquid = [decimal]$oct.Cash + $oct.Securities
$octExcessLiquid = $octLiquid - $operatingCash - $trappedCash
$octIC = [decimal]$oct.DebtCarrying + $oct.Equity - $octExcessLiquid - $oct.Private - $trappedCash
$L = [decimal]$oct.DebtFace / $octIC
$q4Revenue = (Sum-Decimal $q4Guide) / 2
$fy27Revenue = (Sum-Decimal $fy27SalesGuide) / 2
$q4EBIT = $fy27Revenue * $fy27OMGuide - $ytdEBIT
$q4Overhead = $q4Gross - $q4SalesCost - $q4Research - $q4EBIT / $q4Revenue
$q4FCF = (Sum-Decimal $fy27FcfGuide) / 2 - ($ytdOCF - $ytdCapex)
$q4Capex = $fy27CapexGuide - $ytdCapex
Assert-Near (Sum-Decimal $q4Family) $q4Revenue 'Q4 product families do not match guidance midpoint'
Assert-Near ((Sum-Decimal $ytdFY27) + $q4Revenue) $fy27Revenue 'FY27 revenue bridge does not tie'

$originalInterest = [decimal]0
foreach ($tranche in $debtTranches) { $originalInterest += [decimal]$tranche.Face * $tranche.Coupon }
$q4NI = ($q4EBIT - $originalInterest / 4) * (1 - $q4TaxRate)
$q4DA = $q4Revenue * $q4DApct
$q4SBC = $q4Revenue * $q4SBCpct
$q4TradeInvestment = $q4NI + $q4DA + $q4SBC - $q4Capex - $q4FCF
$novFCF = $q4FCF * $novShareOfQ4Fcf
$novTradeInvestment = ($q4NI + $q4DA + $q4SBC - $q4Capex) / 3 - $novFCF
$novLiquidChange = $novFCF - $q4OtherInvestment / 3 - $novBuybacks - $novAwardWithholding + $novSharePlanProceeds
$liquid = $octLiquid + $novLiquidChange
$excessAssets = $liquid - $operatingCash - $trappedCash + [decimal]$oct.Private * $privateRealization
$fixedOtherAssets = [decimal]$oct.Goodwill + $oct.ROU + $oct.OtherAssets - $oct.Private + $operatingCash
$fixedOperatingLiabilities = [decimal]$oct.AccruedTax + $oct.TaxPayable + $oct.DTL + $oct.OtherLiabilities + $oct.Lease
$baseTradeAssets = [decimal]$oct.AR + $oct.Prepaid
$baseNonDeferredTradeLiabilities = [decimal]$oct.AP + $oct.AccruedComp + $oct.OtherAccrued
$baseTradeLiabilities = $baseNonDeferredTradeLiabilities + $oct.DeferredRevenue
$baseDTA = [decimal]$oct.DTA
Assert-Near ($fixedOtherAssets + $baseTradeAssets + $baseDTA + $oct.PPE + $oct.Intangible + $octExcessLiquid + $oct.Private + $trappedCash) $oct.Assets 'Filed assets reconciliation'
Assert-Near ($fixedOperatingLiabilities + $baseTradeLiabilities + $oct.DebtCarrying + $oct.Equity) $oct.Assets 'Filed liabilities and equity reconciliation'
$basePPE = [decimal]$oct.PPE + $q4Capex / 3 - $q4Revenue / 3 * $physicalDepreciationPct
$baseIntangibles = [decimal]$oct.Intangible + $q4OtherInvestment / 3 - ($q4DA - $q4Revenue * $physicalDepreciationPct) / 3
$baseTradeWC = $baseTradeAssets - $baseTradeLiabilities + $novTradeInvestment
$baseDebt = [decimal]$oct.DebtFace
$baseIC = $octIC + $novTradeInvestment + ($q4Capex + $q4OtherInvestment - $q4DA) / 3
$baseOperatingEquity = $baseIC - $baseDebt
Assert-Near ($fixedOtherAssets + $baseTradeAssets + $baseDTA + $basePPE + $baseIntangibles - $fixedOperatingLiabilities - ($baseTradeAssets - $baseTradeWC)) $baseIC 'Opening operating balance sheet does not tie'

function Get-Interest([decimal]$Debt, [datetime]$OpeningDate, [decimal]$RefiRate) {
    $survivingFace = [decimal]0
    $survivingInterest = [decimal]0
    foreach ($tranche in $debtTranches) {
        if ($tranche.End -gt $OpeningDate) {
            $survivingFace += [decimal]$tranche.Face
            $survivingInterest += [decimal]$tranche.Face * $tranche.Coupon
        }
    }
    if ($Debt -lt $survivingFace) { return $Debt * $survivingInterest / $survivingFace }
    $survivingInterest + ($Debt - $survivingFace) * $RefiRate
}

function Get-Scenario($Case, [decimal]$DiscountRate, [bool]$NoBorrowing=$false, [bool]$HoldRatios=$false) {
    $baseR = $rate
    $R = $DiscountRate
    if ($Case.Moat) { $baseR = $moatReturn; $R = $moatReturn }
    $tax = [decimal]$Case.Tax
    $g = [decimal]$Case.g
    $endMargin = (Get-Ratio $Case Gross 9) - (Get-Ratio $Case Sales 9) - (Get-Ratio $Case RD 9) - (Get-Ratio $Case Overhead 9)
    $endOtherRate = $g / $baseR * $endMargin * (1 - $tax) - (Get-Ratio $Case Capex 9) + (Get-Ratio $Case DA 9) - (Get-Ratio $Case WC 9)
    $factor = [decimal]1
    $pvFlows = [decimal]0
    $debt = $baseDebt
    $equity = $baseOperatingEquity
    $tradeWC = $baseTradeWC
    $previousDeferred = [decimal]$oct.DeferredRevenue - $novTradeInvestment
    $DTA = $baseDTA
    $ppe = $basePPE
    $intangibles = $baseIntangibles
    $previousRevenue = [decimal]0
    $byFamily = [ordered]@{}
    $rows = for ($year=1; $year -le 10; $year++) {
        $i = $year - 1
        foreach ($family in $families) {
            if ($year -eq 1) {
                $j = [array]::IndexOf($families,$family)
                $febNovBase = [decimal]$ytdFY27[$j] + [decimal]$q4Family[$j] / 3
                if ($family -eq 'MaintainX') { $febNovBase = ([decimal]$ytdFY27[$j] + [decimal]$q4Family[$j]) * 10 / 12 }
                $byFamily[$family] = [decimal]$q4Family[$j] * 2 / 3 + $febNovBase * (1 + (Get-Ratio $Case FY28 $j))
            } else {
                $byFamily[$family] *= 1 + (Get-Ratio $Case $family ($year-2))
            }
        }
        $revenue = Sum-Decimal $byFamily.Values
        $idx = $i
        if ($HoldRatios -and $year -gt $preFadePeriod) { $idx = $preFadePeriod - 1 }
        $grossRate = Get-Ratio $Case Gross $idx
        $salesRate = Get-Ratio $Case Sales $idx
        $rdRate = Get-Ratio $Case RD $idx
        $overRate = Get-Ratio $Case Overhead $idx
        $daRate = Get-Ratio $Case DA $idx
        $capRate = Get-Ratio $Case Capex $idx
        $wcRate = Get-Ratio $Case WC $idx
        if ($year -le $preFadePeriod) {
            $otherRate = Get-Ratio $Case OtherCap $i
        } else {
            $weight = [decimal]($year - $preFadePeriod) / (10 - $preFadePeriod)
            $preFadeOtherRate = Get-Ratio $Case OtherCap ($preFadePeriod - 1)
            $otherRate = $preFadeOtherRate + $weight * ($endOtherRate - $preFadeOtherRate)
        }
        $gross = $revenue * $grossRate
        $sales = $revenue * $salesRate
        $rd = $revenue * $rdRate
        $over = $revenue * $overRate
        $da = $revenue * $daRate
        $capex = $revenue * $capRate
        $tradeInvest = $revenue * $wcRate
        $other = $revenue * $otherRate
        $sbc = $revenue * (Get-Ratio $Case SBC $i)
        if ($year -eq 1) {
            $stubRevenue = $q4Revenue * 2 / 3
            $newRevenue = $revenue - $stubRevenue
            $gross = $newRevenue * $grossRate + $stubRevenue * $q4Gross
            $sales = $newRevenue * $salesRate + $stubRevenue * $q4SalesCost
            $rd = $newRevenue * $rdRate + $stubRevenue * $q4Research
            $over = $newRevenue * $overRate + $stubRevenue * $q4Overhead
            $da = $newRevenue * $daRate + $q4DA * 2 / 3
            $capex = $newRevenue * $capRate + $q4Capex * 2 / 3
            $tradeInvest = $newRevenue * $wcRate + $q4TradeInvestment - $novTradeInvestment
            $other = $newRevenue * $otherRate + $q4OtherInvestment * 2 / 3
            $sbc = $newRevenue * (Get-Ratio $Case SBC $i) + $q4SBC * 2 / 3
        }
        $ebit = $gross - $sales - $rd - $over
        $openingDebt = $debt
        $interest = Get-Interest $openingDebt ($asOf.AddYears($year-1)) $Case.Refi
        $pretax = $ebit - $interest
        $taxCharge = [math]::Max([decimal]0,$pretax * $tax)
        if ($year -eq 1) {
            $q4StubPretax = $q4EBIT * 2 / 3 - $interest / 6
            $taxCharge = [math]::Max([decimal]0,($pretax-$q4StubPretax)*$tax+$q4StubPretax*$q4TaxRate)
        }
        $taxUse = [math]::Min([decimal]$Case.TaxUse[$i],$taxCharge)
        $cashTax = $taxCharge - $taxUse
        $ni = $pretax - $taxCharge
        $wcInvestment = $tradeInvest - $taxUse
        $netInvestment = $capex - $da + $wcInvestment + $other
        $tradeWC += $tradeInvest
        $tradeAssets = $baseTradeAssets * $revenue / $latestRevenue
        $tradeLiabilities = $tradeAssets - $tradeWC
        $deferred = $tradeLiabilities - $baseNonDeferredTradeLiabilities * $revenue / $latestRevenue
        # Section 1.01 permits SBC and a deferred-revenue adjustment. Count gross decreases
        # and omit increases and other discretionary addbacks for a cautious capacity check.
        $covenantEbitda = $ebit + $da + $sbc + [math]::Min([decimal]0,$deferred-$previousDeferred)
        $previousDeferred = $deferred
        $borrow = $L * $netInvestment
        if ($borrow -gt 0) {
            $capacity = [math]::Max([decimal]0,$leverageLimit*$covenantEbitda-$debt)
            $borrow = [math]::Min($borrow,$capacity)
        }
        if ($NoBorrowing) { $borrow = [decimal]0 }
        $ownerCF = $ni - $netInvestment + $borrow
        $debt += $borrow
        $equity += $ni - $ownerCF
        $DTA -= $taxUse
        $physicalDA = $revenue * $physicalDepreciationPct
        $ppe += $capex - $physicalDA
        $intangibles += $other - ($da - $physicalDA)
        $assets = $fixedOtherAssets + $tradeAssets + $DTA + $ppe + $intangibles
        $opLiab = $tradeLiabilities + $fixedOperatingLiabilities
        Assert-Near $assets ($opLiab + $debt + $equity) "$($Case.Name) period $year balance sheet"
        if ($debt -lt 0 -or $ppe -lt 0 -or $intangibles -lt 0 -or $tradeLiabilities -lt 0 -or $DTA -lt 0) { throw "$($Case.Name) invalid balance in period $year" }
        $factor *= 1 + $DiscountRate
        $pv = $ownerCF / $factor
        $pvFlows += $pv
        $growth = $null
        if ($year -gt 1) { $growth = $revenue/$previousRevenue-1 }
        $previousRevenue = $revenue
        [pscustomobject]@{
            Year=$year; Date=$asOf.AddYears($year).ToString('yyyy-MM-dd'); AEC=$byFamily.AEC; AutoCAD=$byFamily.AutoCAD;
            Mfg=$byFamily.Mfg; Other=$byFamily.Other; MaintainX=$byFamily.MaintainX; Revenue=$revenue; Growth=$growth;
            Gross=$gross; Sales=$sales; RD=$rd; Overhead=$over; Margin=$ebit/$revenue; SBC=$sbc; EBIT=$ebit;
            OpeningDebt=$openingDebt; Interest=$interest; Pretax=$pretax; Tax=$taxCharge; CashTax=$cashTax; NI=$ni;
            DA=$da; Capex=$capex; CommercialInvestment=$tradeInvest; WC=$wcInvestment; OtherInvest=$other; OtherRate=$otherRate;
            NetInvest=$netInvestment; Borrow=$borrow; FCFE=$ownerCF; Factor=$factor; PV=$pv;
            Assets=$assets; OperatingLiabilities=$opLiab; TradeAssets=$tradeAssets; TradeLiabilities=$tradeLiabilities; TradeWC=$tradeWC;
            PPE=$ppe; Intangibles=$intangibles; DTA=$DTA; Debt=$debt; Equity=$equity; IC=$assets-$opLiab;
            Leverage=$debt/($ebit+$da); CreditProxy=$debt/$covenantEbitda
        }
    }
    $last = $rows[-1]
    $termRev = $last.Revenue * (1 + $g)
    $termEBIT = $termRev * $last.Margin
    $nopat = $termEBIT * (1 - $tax)
    $termInterest = Get-Interest $last.Debt ($asOf.AddYears(10)) $Case.Refi
    $termNI = ($termEBIT - $termInterest) * (1 - $tax)
    $reinvest = $g / $R
    $termInvest = $reinvest * $nopat
    if ($DiscountRate -eq $rate -and -not $HoldRatios) { Assert-Near $termInvest ($last.NetInvest*(1+$g)) 'Terminal reinvestment bridge' }
    $termBorrow = $L * $termInvest
    if ($NoBorrowing) { $termBorrow = [decimal]0 }
    $termCF = $termNI - $termInvest + $termBorrow
    $terminal = $termCF / ($DiscountRate - $g)
    $pvTerminal = $terminal / $factor
    $rawEquity = $pvFlows + $pvTerminal + $excessAssets
    [pscustomobject]@{ Rows=$rows; Rate=$DiscountRate; R=$R; g=$g; Reinvest=$reinvest; TermRevenue=$termRev; TermEBIT=$termEBIT;
        NOPAT=$nopat; TermInterest=$termInterest; TermNI=$termNI; TermInvest=$termInvest; TermBorrow=$termBorrow;
        TermCF=$termCF; TV=$terminal; PVTV=$pvTerminal; PVFlows=$pvFlows; RawEquity=$rawEquity; RawPerShare=$rawEquity/$shares;
        PerShare=[math]::Max([decimal]0,$rawEquity)/$shares }
}

function Get-Distress([decimal]$DiscountRate) {
    $assets = [decimal]$distress.IP + $liquid*$distress.Cash + $oct.AR*$distress.AR + $oct.Prepaid*$distress.Prepaid + $oct.PPE*$distress.PPE + $oct.Private*$distress.Private
    $claims = $baseDebt + $oct.AP + $oct.AccruedComp + $oct.OtherAccrued + $oct.AccruedTax + $oct.TaxPayable +
        $oct.Lease*$distress.Lease + $oct.DeferredRevenue*$distress.CustomerClaims + $oct.OtherLiabilities*$distress.LongOperatingClaims + $distress.Admin
    $factor=[decimal]1
    for($i=0;$i -lt $distress.Period;$i++) { $factor *= 1+$DiscountRate }
    $residual = $assets - $claims
    [pscustomobject]@{ Assets=$assets; Claims=$claims; Residual=$residual; RawPerShare=$residual/$factor/$shares;
        PerShare=[math]::Max([decimal]0,$residual)/$factor/$shares }
}

$oldIC=[decimal]$history.FY25Equity+$history.FY25Debt-$history.FY25Liquid-$history.FY25Private+$operatingCash
$newIC=[decimal]$history.FY26Equity+$history.FY26Debt-$history.FY26Liquid-$history.FY26Private+$operatingCash
$historyROIC=$history.FY26EBIT*(1-[decimal]0.22)/(($oldIC+$newIC)/2)
$latestROIC=$history.LtmEBIT*(1-[decimal]0.22)/$octIC
$peerROIC = foreach($peer in @($bentley,$ptc)) {
    $capital = ($peer.EqNew+$peer.EqOld+$peer.DebtNew+$peer.DebtOld-$peer.CashNew-$peer.CashOld)/2
    $peer.Ebit*(1-$peerStatTax)/$capital
}
[pscustomobject]@{ Rate=$rate; Treasury=$treasury; ERP=$erp; Shares=$shares; OctIC=$octIC; DebtShare=$L;
    OctoberLiquid=$octLiquid; Q4Revenue=$q4Revenue; Q4EBIT=$q4EBIT; Q4FCF=$q4FCF; Q4Capex=$q4Capex;
    NovFCF=$novFCF; NovLiquidChange=$novLiquidChange; NovTradeInvest=$novTradeInvestment; Q4TradeInvest=$q4TradeInvestment;
    NovLiquid=$liquid; Excess=$excessAssets; NovIC=$baseIC; NovTradeWC=$baseTradeWC; NovPPE=$basePPE;
    NovIntangibles=$baseIntangibles; NovOperatingEquity=$baseOperatingEquity; FixedOperatingAssets=$fixedOtherAssets;
    FixedOperatingLiabilities=$fixedOperatingLiabilities; LegacyInterest=$originalInterest;
    FY25IC=$oldIC; FY26IC=$newIC; FY26ROIC=$historyROIC; LtmClosingROIC=$latestROIC;
    FY24EffectiveTax=[decimal]$history.FY24Tax/$history.FY24Pretax; FY24CashTax=[decimal]$history.FY24CashTax/$history.FY24Pretax;
    FY25EffectiveTax=[decimal]$history.FY25Tax/$history.FY25Pretax; FY25CashTax=[decimal]$history.FY25CashTax/$history.FY25Pretax;
    FY26EffectiveTax=[decimal]$history.FY26Tax/$history.FY26Pretax; FY26CashTax=[decimal]$history.FY26CashTax/$history.FY26Pretax;
    BentleyROIC=$peerROIC[0]; PtcROIC=$peerROIC[1] } | Format-List | Out-String | Write-Output

function Write-Schedule($Rows, [string[]]$Columns) {
    Write-Output ($Columns -join '|')
    foreach ($row in $Rows) {
        $cells = foreach ($col in $Columns) {
            if ($null -eq $row.$col) { '-' }
            elseif ($col -in 'Growth','Margin') { ([decimal]100*$row.$col).ToString('0.00',[cultureinfo]::InvariantCulture) }
            elseif ($row.$col -is [decimal]) { $row.$col.ToString('0.00', [cultureinfo]::InvariantCulture) }
            else { $row.$col }
        }
        Write-Output ($cells -join '|')
    }
}

$weighted=[decimal]0
$probabilityTotal=[decimal]0
foreach ($id in $cases.Keys) {
    $case=$cases[$id]
    $value=Get-Scenario $case $rate
    $low=Get-Scenario $case ($rate-[decimal]0.01)
    $high=Get-Scenario $case ($rate+[decimal]0.01)
    $zero=Get-Scenario $case $rate $true
    $held=Get-Scenario $case $rate $false $true
    $weighted+=$value.PerShare*$case.Probability
    $probabilityTotal+=$case.Probability
    Write-Output "$id $($case.Name)"
    Write-Schedule $value.Rows @('Year','AEC','AutoCAD','Mfg','Other','MaintainX','Revenue','Growth','Gross','Sales','RD','Overhead','SBC','EBIT','Margin','Interest','Tax','CashTax','NI')
    Write-Schedule $value.Rows @('Year','DA','Capex','CommercialInvestment','WC','OtherInvest','NetInvest','Borrow','FCFE','PV')
    Write-Schedule $value.Rows @('Year','TradeWC','PPE','Intangibles','DTA','Assets','OperatingLiabilities','Debt','Equity','IC','Leverage','CreditProxy')
    $value | Select-Object Rate,R,g,Reinvest,TermRevenue,TermEBIT,NOPAT,TermInterest,TermNI,TermInvest,TermBorrow,TermCF,TV,PVTV,PVFlows,RawEquity,RawPerShare,PerShare | Format-List | Out-String | Write-Output
    [pscustomobject]@{ Minus100=$low.PerShare; Plus100=$high.PerShare; NoBorrowing=$zero.PerShare; PreFade=$held.PerShare } | Format-List | Out-String | Write-Output
}
$tail=Get-Distress $rate
$tailLow=Get-Distress ($rate-[decimal]0.01)
$tailHigh=Get-Distress ($rate+[decimal]0.01)
$weighted+=$tail.PerShare*$distress.Probability
$probabilityTotal+=$distress.Probability
Assert-Near $probabilityTotal 1 'Probabilities must sum to one'
Write-Output 'E Creditor Restructuring'
$tail | Format-List | Out-String | Write-Output
[pscustomobject]@{ Minus100=$tailLow.PerShare; Plus100=$tailHigh.PerShare;
    NoBorrowing=$tail.PerShare; PreFade=$tail.PerShare } | Format-List | Out-String | Write-Output
Write-Output ('Probability-weighted value per share: {0:F2}' -f $weighted)
