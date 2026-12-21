param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# USD millions and millions of Class A equivalents.
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$r = $treasury + $erp
$g = [decimal]0.03
$shares = [decimal]271.713028
$septemberCash = [decimal]1936.114
$quarterCashUse = [decimal]110
$quarterDays = [decimal]92
$preDateDays = [decimal]77
$licensePayment = [decimal]10
$septemberPpe = [decimal]162.598
$septemberIntangible = [decimal]101.027
$goodwill = [decimal]771.506
$rou = [decimal]30.171
$operatingLease = [decimal]31.995
$septemberOperatingAssets = [decimal]83.460
$septemberOperatingLiabilities = [decimal]69.119
$septemberDebt = [decimal]63.926
$refinancedCoupon = [decimal]0.09
$openingDebt = [decimal]55.345
$openingUknol = [decimal]200
$usTax = [decimal]0.24
$ukTax = [decimal]0.25
$foreignShare = [decimal]0.25
$minCashTax = [decimal]0.5
$operatingCashRatio = [decimal]0.015
$ppeDepRate = [decimal]0.135
$newCapexDepRate = [decimal]0.06
$legacyAmort = [decimal]16.7
$softwareDep = [decimal]0.25
$displacementRetirementYear = 5
$displacementRetirementBook = [decimal]85
$septemberSoftware = [decimal]1.262
$septemberLeaseReceivable = [decimal]11.546
$priorYtdRevenue = [decimal]22.285
$fy26Revenue = [decimal]32.5
$fy27Fraction = [decimal]350 / 365
$postDateQ4Fraction = ($quarterDays - $preDateDays) / $quarterDays
$q4Revenue = $fy26Revenue - $priorYtdRevenue
$probabilities = [ordered]@{A=[decimal]0.20;B=[decimal]0.25;C=[decimal]0.30;D=[decimal]0.20;E=[decimal]0.05}
$liquidationYear = 4
$liquidationBurn = @([decimal]420,[decimal]425,[decimal]325,[decimal]150)
$liquidationAssetProceeds = [decimal]80
$liquidationCloseCosts = [decimal]129

# P1 row is FY2027, blended with the remaining FY2026 stub.
# Direct cost ratios exclude D&A and company SBC. Prices in USDm.
$seed = @'
ID,Year,Units,UnitPrice,Access,AccessPrice,Projects,ProjectPrice,HardwareCost,AccessCost,ProjectCost,RD,Selling,Admin,SBC,Capex
X,1,2,18,20,1.4,16,1.25,.72,.44,.64,302,39,65,88,94
A,2,3,19,30,1.4,20,1.5,.71,.43,.63,335,46,74,91,125
A,3,6,20,50,1.6,24,1.6,.69,.41,.61,375,57,85,101,180
A,4,12,21,80,1.8,32,1.7,.65,.39,.60,398,69,96,115,240
A,5,23,22,100,1.9,30,1.8,.61,.36,.58,418,86,109,134,320
A,6,31,22,170,2,40,1.8,.57,.34,.57,434,108,123,151,450
A,7,39,23,260,2,45,1.9,.55,.32,.55,467,138,139,180,560
A,8,48,24,390,2.1,50,2,.52,.31,.54,518,174,159,210,700
A,9,60,24,630,2.15,60,2,.50,.30,.53,578,226,184,248,870
A,10,70,25,960,2.2,69,2,.49,.29,.52,640,289,215,285,1100
B,2,2,18,28,1.35,18,1.25,.73,.46,.65,210,36,54,58,77
B,3,4,19,46,1.4,20,1.4,.71,.45,.64,155,36,43,45,79
B,4,7,19,65,1.45,24,1.5,.69,.43,.63,125,38,40,42,85
B,5,10,20,80,1.5,20,1.5,.66,.41,.61,105,40,41,40,96
B,6,14,20,122,1.5,27,1.5,.64,.40,.60,108,43,44,43,116
B,7,18,20,172,1.5,34,1.5,.62,.39,.59,120,54,48,51,149
B,8,21,20,250,1.5,40,1.5,.60,.38,.58,137,65,54,60,180
B,9,25,20,350,1.5,45,1.6,.59,.37,.57,150,76,59,69,208
B,10,30,20,480,1.5,50,1.6,.58,.36,.56,168,90,64,80,258
C,2,3,18,22,1.3,16,1.25,.73,.46,.64,176,27,39,47,75
C,3,4,19,30,1.3,18,1.3,.72,.44,.62,94,19,25,24,45
C,4,5,19,36,1.3,21,1.3,.69,.42,.61,61,16,20,15,35
C,5,6,20,40,1.3,20,1.4,.65,.41,.60,51,16,19,13,34
C,6,7,20,52,1.31,21,1.42,.63,.40,.59,49,16,19,13,34
C,7,8,20,62,1.32,23,1.45,.62,.39,.58,48,17,19,14,36
C,8,9,20,72,1.33,24,1.5,.61,.39,.58,48,18,20,15,38
C,9,10,20,94,1.34,24,1.55,.60,.38,.57,49,19,21,17,40
C,10,10,20,100,1.35,25,1.6,.60,.38,.57,51,20,22,18,41
D,2,2,17,24,1.25,18,1.3,.74,.52,.66,115,23,31,34,55
D,3,2,16,32,1.2,18,1.4,.74,.51,.65,54,15,22,17,30
D,4,2,15,36,1.2,15,1.45,.73,.49,.63,25,11,14,9,20
D,5,2,15,40,1.25,10,2,.72,.47,.61,17,10,12,7,16
D,6,1,15,56,1.35,15,1.75,.71,.45,.60,15,10,11,6,15
D,7,1,15,62,1.38,17,1.8,.70,.44,.59,14,10,11,6,15
D,8,1,15,66,1.4,18,1.85,.69,.43,.58,14,11,11,6,15
D,9,0,15,77,1.42,19,1.9,.69,.42,.57,14,11,12,6,17
D,10,0,15,80,1.4,20,1.9,.69,.42,.57,14,11,12,6,20
'@ | ConvertFrom-Csv

$tailGrowth = @{ A=@(.30,.24,.20,.16,.13,.10,.08,.06,.048,.038); B=@(.23,.18,.145,.115,.09,.075,.06,.05,.044,.037) }
# End rates are direct cost rates followed by cash R&D, selling, G&A and SBC as shares of revenue.
$endRates = @{ A=@(.49,.32,.53,.105,.072,.044,.046); B=@(.57,.39,.56,.105,.075,.048,.048) }
$tailPpeIntensity = @{A=[decimal]0.92;B=[decimal]0.52}
$hardwareRealization = @{A=[decimal]1;B=[decimal]0.93;C=[decimal]0.95;D=[decimal]1}
$preFadeYear = @{A=10;B=10;C=6;D=6}
$default = [ordered]@{
    AdvancedVolume=[decimal]1
    AccessPrice=[decimal]1
    HardwarePrice=[decimal]1
    DirectCost=[decimal]1
    ResearchCost=[decimal]1
    Capital=[decimal]1
    WorkCapital=[decimal]1
    OperatingCash=[decimal]100
    Recovery=[decimal]1
    StableGrowth=$g
    UsCashTax=$usTax
    RefinanceCoupon=$refinancedCoupon
}
# Endpoint ranges specified before follow-up evidence search.
$ranges = [ordered]@{
    AdvancedVolume=@([decimal]0.65,[decimal]1.30)
    AccessPrice=@([decimal]0.72,[decimal]1.13)
    HardwarePrice=@([decimal]0.80,[decimal]1.18)
    DirectCost=@([decimal]0.88,[decimal]1.18)
    ResearchCost=@([decimal]0.83,[decimal]1.25)
    Capital=@([decimal]0.75,[decimal]1.28)
    WorkCapital=@([decimal]0.60,[decimal]1.60)
    OperatingCash=@([decimal]65,[decimal]160)
    Recovery=@([decimal]0.75,[decimal]1.20)
    StableGrowth=@([decimal]0.02,[decimal]0.04)
    UsCashTax=@([decimal]0.23,[decimal]0.26)
    RefinanceCoupon=@([decimal]0.075,[decimal]0.12)
}
$openingCash = $septemberCash - $quarterCashUse * $preDateDays / $quarterDays - $licensePayment
$septemberNwc = $septemberOperatingAssets - $septemberOperatingLiabilities
$investedCapital = $septemberNwc + $septemberPpe + $septemberIntangible + $goodwill + $rou - $operatingLease
$L = $septemberDebt / $investedCapital

function Mix([decimal]$first,[decimal]$last,[decimal]$weight) { $first + ($last-$first)*$weight }
function Min([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Max([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Test-Near([decimal]$a,[decimal]$b,[string]$name) {
    if ([math]::Abs([decimal]($a-$b)) -gt [decimal]0.000001) { throw "$name imbalance ($a vs $b)" }
}
$check = [decimal]1
foreach ($i in 1..2) { $check /= (1+[decimal]0.10) }
Test-Near (121*$check) 100 'Known discount test'
Test-Near (10-2+3-4-1-2+1) 5 'Known owner cash flow test'
Test-Near $investedCapital ([decimal]2919.836+$septemberDebt-$septemberCash) 'Filed invested capital bridge'

function Get-Case([string]$id,[decimal]$rate,$inputSet,[bool]$zeroBorrow,[bool]$fixedRatios) {
    $excess = $openingCash - $inputSet.OperatingCash
    $perpetualGrowth = $inputSet.StableGrowth
    $caseUsTax = $inputSet.UsCashTax
    $coupon = $inputSet.RefinanceCoupon
    if ($id -eq 'E') {
        $remaining = $openingCash
        foreach ($burn in $liquidationBurn) { $remaining -= $burn }
        $recovery = ($remaining+$liquidationAssetProceeds-$openingDebt-$liquidationCloseCosts)*$inputSet.Recovery
        $factor = [decimal]1
        foreach ($i in 1..$liquidationYear) { $factor /= 1+$rate }
        $unfloored = $recovery*$factor/$shares
        return [pscustomobject]@{ID=$id;Value=(Max 0 $unfloored);Unfloored=$unfloored;EquityPV=($unfloored*$shares);Recovery=$recovery;CashAtSale=$remaining;Factor=$factor}
    }

    $borrowingShare = $L
    if ($zeroBorrow) { $borrowingShare = [decimal]0 }
    $years = 10
    if ($tailGrowth.ContainsKey($id)) { $years = 20 }
    $baseRows = @($seed | Where-Object { $_.ID -eq 'X' -or $_.ID -eq $id })
    $ppe = $septemberPpe + ([decimal]24-[decimal]7.1)*$preDateDays/$quarterDays
    $software = $septemberSoftware
    $intangible = $septemberIntangible - ([decimal]4.184*$preDateDays/$quarterDays)
    $sepOtherOperatingAssets = $septemberOperatingAssets-$septemberLeaseReceivable-$software
    $leaseReceivable = $septemberLeaseReceivable-[decimal]1.444*$preDateDays/$quarterDays
    $nwc = $sepOtherOperatingAssets+$leaseReceivable-$septemberOperatingLiabilities
    $debt = $openingDebt
    $operatingCash = $inputSet.OperatingCash
    $equity = $operatingCash+$nwc+$ppe+$software+$intangible+$goodwill+$rou-$operatingLease-$debt
    $usNol = [decimal]0
    $ukNol = $openingUknol
    $df = [decimal]1
    $pv = [decimal]0
    $priorSales = [decimal]0
    $priorUnitsRevenue = [decimal]0
    $volumeFactor = [decimal]1
    $baseVolumeRevenue = [decimal]0
    $rows = [Collections.Generic.List[object]]::new()
    for ($y=1; $y -le $years; $y++) {
        $base = $baseRows[[int](Min ($y-1) 9)]
        $weight = [decimal]0
        $extraVolume = [decimal]1
        if ($y -gt 10) {
            $weight = [decimal]($y-10)/10
            $volumeFactor *= 1+[decimal]$tailGrowth[$id][$y-11]
            $extraVolume = 1+($inputSet.AdvancedVolume-1)*$weight
        }
        $hardwareUnpriced = [decimal]$base.Units*[decimal]$base.UnitPrice*$volumeFactor*$extraVolume
        $accessUnpriced = [decimal]$base.Access*[decimal]$base.AccessPrice*$volumeFactor*$extraVolume
        $research = [decimal]$base.Projects*[decimal]$base.ProjectPrice*$volumeFactor*$extraVolume
        $priceExposure = Max 0 (Min 1 ([decimal]($y-2)/6))
        $hardware = $hardwareUnpriced*(Mix 1 ($hardwareRealization[$id]*$inputSet.HardwarePrice) $priceExposure)
        $access = $accessUnpriced*(Mix 1 $inputSet.AccessPrice $priceExposure)
        if ($y -eq 1) {
            $hardware *= $fy27Fraction
            $access = $access*$fy27Fraction+$q4Revenue*$postDateQ4Fraction*[decimal]0.55
            $research = $research*$fy27Fraction+$q4Revenue*$postDateQ4Fraction*[decimal]0.45
            $hardwareUnpriced = $hardware
            $accessUnpriced = $access
        }
        $sales = $hardware+$access+$research
        $hRatio = [decimal]$base.HardwareCost
        $aRatio = [decimal]$base.AccessCost
        $pRatio = [decimal]$base.ProjectCost
        $rd = [decimal]$base.RD
        $selling = [decimal]$base.Selling
        $admin = [decimal]$base.Admin
        $sbc = [decimal]$base.SBC
        if ($y -gt 10) {
            $end = $endRates[$id]
            $hRatio = Mix $hRatio $end[0] $weight
            $aRatio = Mix $aRatio $end[1] $weight
            $pRatio = Mix $pRatio $end[2] $weight
            $referenceSales = $baseVolumeRevenue*$volumeFactor*$extraVolume
            $rd = (Mix ($rd/$baseVolumeRevenue) $end[3] $weight)*$referenceSales
            $selling = (Mix ($selling/$baseVolumeRevenue) $end[4] $weight)*$referenceSales
            $admin = (Mix ($admin/$baseVolumeRevenue) $end[5] $weight)*$referenceSales
            $sbc = (Mix ($sbc/$baseVolumeRevenue) $end[6] $weight)*$referenceSales
        }
        $scaleExposure = Max 0 (Min 1 ([decimal]($y-1)/7))
        $directScale = Mix 1 $inputSet.DirectCost $scaleExposure
        $hardwareCost = $hardwareUnpriced*$hRatio*$directScale
        $accessCost = $accessUnpriced*$aRatio*$directScale
        $projectCost = $research*$pRatio*$directScale
        $rd *= Mix 1 $inputSet.ResearchCost $scaleExposure
        if ($y -eq 1) {
            $rd = $rd*$fy27Fraction+[decimal]70.5*$postDateQ4Fraction
            $selling = $selling*$fy27Fraction+[decimal]6.6*$postDateQ4Fraction
            $admin = $admin*$fy27Fraction+[decimal]16.6*$postDateQ4Fraction
            $sbc = $sbc*$fy27Fraction+[decimal]25*$postDateQ4Fraction
        }
        $capex = [decimal]$base.Capex
        if ($y -eq 1) { $capex = $capex*$fy27Fraction+24*$postDateQ4Fraction }
        if ($y -gt 10) {
            $increment = $hardwareUnpriced+$accessUnpriced+$research-$priorUnitsRevenue
            $capex = ($ppe*$ppeDepRate+$increment*$tailPpeIntensity[$id]*$inputSet.Capital)/(1-$newCapexDepRate)
        } else {
            $capex *= Mix 1 $inputSet.Capital $scaleExposure
        }
        if ($y -eq 1) {
            $leaseReceivable = Max 0 ($leaseReceivable-[decimal]1.444*$postDateQ4Fraction-[decimal]5.773*$fy27Fraction)
        }
        if ($y -eq 2) { $leaseReceivable = 0 }
        $termsScale = $inputSet.WorkCapital
        $receivables = ($hardware*[decimal]0.13+$access*[decimal]0.08+$research*[decimal]0.14)*$termsScale
        $inventoryPrepayments = ($hardwareCost*[decimal]0.34+$accessCost*[decimal]0.09)*$termsScale
        $operatingAssets = $receivables+$inventoryPrepayments+$sales*[decimal]0.027+$leaseReceivable
        $operatingLiabilities = ($hardwareCost+$accessCost+$projectCost)*[decimal]0.11+($hardware+$research)*[decimal]0.08+$sales*[decimal]0.02

        $softwareCapex = Max 1.6 ($sales*[decimal]0.008)
        $ppeDa = Min ($ppe+$capex) ($ppe*$ppeDepRate+$capex*$newCapexDepRate)
        $intangibleDa = Min $intangible $legacyAmort
        $softwareDa = $software*$softwareDep
        $otherCosts = $hardwareCost+$accessCost+$projectCost+$rd+$selling+$admin+$sbc
        if ($fixedRatios -and $y -gt $preFadeYear[$id]) {
            $frozen = $rows[$preFadeYear[$id]-1]
            $capex = $frozen.Capex/$frozen.Revenue*$sales
            $softwareCapex = $frozen.Other/$frozen.Revenue*$sales
            $ppeDa = Min ($ppe+$capex) (Max 0 ($frozen.DA/$frozen.Revenue*$sales-$intangibleDa-$softwareDa))
            $operatingAssets = $operatingLiabilities+$frozen.NWC/$frozen.Revenue*$sales
            $otherCosts = (1-$frozen.Margin)*$sales-($ppeDa+$intangibleDa+$softwareDa)
        }
        $da = $ppeDa+$intangibleDa+$softwareDa
        $op = $sales-$otherCosts-$da
        $interest = $debt*$coupon
        $pretax = $op-$interest
        $taxableProxy = $pretax+$sbc*[decimal]0.30
        $usProfit = $taxableProxy*(1-$foreignShare)
        $ukProfit = $taxableProxy*$foreignShare
        $usUsed = Min $usNol (Max 0 ($usProfit*[decimal]0.80))
        $ukUsed = Min $ukNol (Max 0 ($ukProfit*[decimal]0.50))
        $tax = Max $minCashTax ((Max 0 ($usProfit-$usUsed))*$caseUsTax+(Max 0 ($ukProfit-$ukUsed))*$ukTax)
        $usNol += (Max 0 (-$usProfit))-$usUsed
        $ukNol += (Max 0 (-$ukProfit))-$ukUsed
        $ni = $pretax-$tax

        $closingNwc = $operatingAssets-$operatingLiabilities
        $closingCash = Max $inputSet.OperatingCash ($sales*$operatingCashRatio)
        $wcInvestment = $closingNwc-$nwc+$closingCash-$operatingCash
        $netInvestment = $capex-$da+$wcInvestment+$softwareCapex
        $newDebt = Max (-$debt) ($borrowingShare*$netInvestment)
        $ocf = $ni+$da-$capex-$wcInvestment-$softwareCapex+$newDebt
        $df /= 1+$rate
        $pv += $ocf*$df

        $ppe += $capex-$ppeDa
        $noncashRetirement = [decimal]0
        if ($id -eq 'D' -and $y -eq $displacementRetirementYear) {
            $noncashRetirement = Min $ppe $displacementRetirementBook
            $ppe -= $noncashRetirement
        }
        $software += $softwareCapex-$softwareDa
        $intangible -= $intangibleDa
        $debt += $newDebt
        $nwc = $closingNwc
        $operatingCash = $closingCash
        $equity += $ni-$ocf-$noncashRetirement
        $assets = $operatingCash+$operatingAssets+$ppe+$software+$intangible+$goodwill+$rou
        $claims = $debt+$operatingLiabilities+$operatingLease
        Test-Near $assets ($claims+$equity) "$id period $y balance sheet"
        $growth = [decimal]0
        if ($y -gt 1) { $growth = $sales/$priorSales-1 }
        $rows.Add([pscustomobject]@{
            Period=$y;Date=$valuationDate.AddYears($y).ToString('yyyy-MM-dd')
            Hardware=$hardware;Access=$access;Projects=$research;Revenue=$sales;Growth=$growth
            HardwareCost=$hardwareCost;AccessCost=$accessCost;ProjectCost=$projectCost
            RD=$rd;Selling=$selling;Admin=$admin;SBC=$sbc;DA=$da;EBIT=$op;Margin=($op/$sales)
            Interest=$interest;Tax=$tax;NI=$ni;NoncashRetirement=$noncashRetirement
            IncomeAfterRetirement=($ni-$noncashRetirement);Capex=$capex;WCI=$wcInvestment;Other=$softwareCapex
            NetInvestment=$netInvestment;Borrowing=$newDebt;OwnerCF=$ocf;Factor=$df;PVCF=($ocf*$df)
            NWC=$nwc;AR=$receivables;InventoryVendor=$inventoryPrepayments;LeaseReceivable=$leaseReceivable
            OperatingAssets=$operatingAssets;OperatingLiabilities=$operatingLiabilities;PPE=$ppe
            Software=$software;Intangible=$intangible;Goodwill=$goodwill;ROU=$rou;OpLease=$operatingLease
            Cash=$operatingCash;Debt=$debt;NetOperatingEquity=$equity;Assets=$assets;Claims=$claims
            USNOL=$usNol;UKNOL=$ukNol
        })
        if ($y -eq 10) { $baseVolumeRevenue = $hardwareUnpriced+$accessUnpriced+$research }
        $priorUnitsRevenue = $hardwareUnpriced+$accessUnpriced+$research
        $priorSales = $sales
    }
    $last = $rows[$rows.Count-1]
    $terminalRevenue = $last.Revenue*(1+$perpetualGrowth)
    $terminalOp = $terminalRevenue*$last.Margin
    $terminalTax = $caseUsTax*(1-$foreignShare)+$ukTax*$foreignShare
    $terminalSbcAdjustment = $last.SBC*(1+$perpetualGrowth)*[decimal]0.30
    $terminalNopat = $terminalOp-(Max 0 ($terminalOp+$terminalSbcAdjustment))*$terminalTax
    $terminalInterest = $last.Debt*$coupon
    $terminalPretax = $terminalOp-$terminalInterest
    $terminalNi = $terminalPretax-(Max 0 ($terminalPretax+$terminalSbcAdjustment))*$terminalTax
    $returnOnNewCapital = $rate
    $terminalInvestment = $perpetualGrowth/$returnOnNewCapital*$terminalNopat
    $terminalDebt = $borrowingShare*$terminalInvestment
    $terminalCf = $terminalNi-$terminalInvestment+$terminalDebt
    $terminal = $terminalCf/($rate-$perpetualGrowth)
    $terminalPv = $terminal*$df
    $equityPv = $pv+$terminalPv+$excess
    $unfloored = $equityPv/$shares
    [pscustomobject]@{
        ID=$id;Value=(Max 0 $unfloored);Unfloored=$unfloored;EquityPV=$equityPv;Excess=$excess
        ExplicitPV=$pv;TerminalRevenue=$terminalRevenue;TerminalEBIT=$terminalOp;TerminalNopat=$terminalNopat
        TerminalNI=$terminalNi;TerminalInvestment=$terminalInvestment;TerminalBorrowing=$terminalDebt
        TerminalOwnerCF=$terminalCf;Terminal=$terminal;TerminalPV=$terminalPv;TerminalFactor=$df
        R=$returnOnNewCapital;ReinvestmentFraction=($perpetualGrowth/$returnOnNewCapital);Rows=$rows
    }
}

function Get-Portfolio([decimal]$rate,$settings,[bool]$zeroBorrow=$false,[bool]$fixedRatios=$false) {
    $portfolio = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $probabilities.Keys) {
        $case = Get-Case $id $rate $settings $zeroBorrow $fixedRatios
        $portfolio[$id] = $case
        $weighted += $case.Value*$probabilities[$id]
    }
    $portfolio['Weighted'] = $weighted
    $portfolio
}

$baseModel = Get-Portfolio $r $default
$probabilitySum = [decimal]0
foreach ($weight in $probabilities.Values) { $probabilitySum += $weight }
Test-Near $probabilitySum 1 'Probability sum'
$minus = Get-Portfolio ($r-[decimal]0.01) $default
$plus = Get-Portfolio ($r+[decimal]0.01) $default
$noDebt = Get-Portfolio $r $default $true
$noFade = Get-Portfolio $r $default $false $true
$valuationRows = foreach ($id in $probabilities.Keys) {
    $c = $baseModel[$id]
    [pscustomobject]@{
        ID=$id;Probability=$probabilities[$id];PerShare=$c.Value;Unfloored=$c.Unfloored
        EquityPV=$c.EquityPV;ExplicitPV=$c.ExplicitPV;TerminalPV=$c.TerminalPV;Excess=$c.Excess
        Minus=$minus[$id].Value;Plus=$plus[$id].Value;NoDebt=$noDebt[$id].Value;PreFade=$noFade[$id].Value
    }
}
$evidenceRows = foreach ($assumption in $ranges.Keys) {
    $low = [ordered]@{}
    $high = [ordered]@{}
    foreach ($key in $default.Keys) { $low[$key]=$default[$key]; $high[$key]=$default[$key] }
    $low[$assumption] = $ranges[$assumption][0]
    $high[$assumption] = $ranges[$assumption][1]
    $lowValue = (Get-Portfolio $r $low).Weighted
    $highValue = (Get-Portfolio $r $high).Weighted
    [pscustomobject]@{
        Assumption=$assumption;Low=$low[$assumption];High=$high[$assumption]
        WeightedLow=$lowValue;WeightedHigh=$highValue;Span=[math]::Abs([decimal]($highValue-$lowValue))
    }
}
$evidenceRows = $evidenceRows | Sort-Object Span -Descending
if ($WriteSchedules) {
    foreach ($id in @('A','B','C','D')) {
        $baseModel[$id].Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$id.csv")
    }
    $valuationRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-values.csv')
    $evidenceRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-evidence.csv')
}
"r=$r, g=$g, L=$L, invested capital=$investedCapital, opening cash=$openingCash, excess=$($openingCash-$default.OperatingCash), shares=$shares"
"FY2026=$fy26Revenue, Q4=$q4Revenue, December stub=$($q4Revenue*$postDateQ4Fraction), FY2027=84, P1=$($baseModel.A.Rows[0].Revenue)"
foreach ($row in $valuationRows) {
    '{0} {1:N4} unfloored {2:N4} equity {3:N2} explicit {4:N2} terminal PV {5:N2} sensitivities {6:N4} {7:N4} {8:N4} {9:N4}' -f $row.ID,$row.PerShare,$row.Unfloored,$row.EquityPV,$row.ExplicitPV,$row.TerminalPV,$row.Minus,$row.Plus,$row.NoDebt,$row.PreFade
}
'Weighted={0:N6}, sensitivities {1:N6} {2:N6} {3:N6} {4:N6}' -f $baseModel.Weighted,$minus.Weighted,$plus.Weighted,$noDebt.Weighted,$noFade.Weighted
foreach ($id in @('A','B','C','D')) {
    $c = $baseModel[$id]
    $last = $c.Rows[$c.Rows.Count-1]
    '{0} P5 {1:N2}, P10 {2:N2}, P{3} {4:N2} growth {5:P2} margin {6:P2}, terminal revenue/EBIT/NOPAT/NI/investment/borrowing/CF/TV {7:N2} {8:N2} {9:N2} {10:N2} {11:N2} {12:N2} {13:N2} {14:N2}' -f $id,$c.Rows[4].Revenue,$c.Rows[9].Revenue,$last.Period,$last.Revenue,$last.Growth,$last.Margin,$c.TerminalRevenue,$c.TerminalEBIT,$c.TerminalNopat,$c.TerminalNI,$c.TerminalInvestment,$c.TerminalBorrowing,$c.TerminalOwnerCF,$c.Terminal
}
'E cash at sale {0:N2}, common recovery {1:N2}, discount factor {2:N6}' -f $baseModel.E.CashAtSale,$baseModel.E.Recovery,$baseModel.E.Factor
$evidenceRows | ForEach-Object { '{0} [{1},{2}] {3:N6} to {4:N6}, span {5:N6}' -f $_.Assumption,$_.Low,$_.High,$_.WeightedLow,$_.WeightedHigh,$_.Span }
