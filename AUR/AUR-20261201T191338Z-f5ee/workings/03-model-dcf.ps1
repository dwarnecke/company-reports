$ErrorActionPreference = 'Stop'

# Amounts in USD millions, share count in millions, prices in USD per mile.
$valuationDate = [datetime]'2026-12-01'
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0462
$shares = [decimal]2172.45957575
$septemberCash = [decimal]1034
$q4CashUse = [decimal]250
$minimumCash = [decimal]100
$septemberPpe = [decimal]189
$fy26CapexGuide = [decimal]150
$nineMonthCapex = [decimal]92
$nineMonthDa = [decimal]18
$openingWcAssets = [decimal]27
$openingWcLiabilities = [decimal]100
$leaseRouOpening = [decimal]81
$leaseLiabilityOpening = [decimal]80
$otherOpAssets = [decimal]42
$otherOpLiabilities = [decimal]8
$legacyOpening = [decimal]617
$septemberDebt = [decimal]0
$interestRate = [decimal]0
$fy25FederalNol = [decimal]2688
$nineMonthPretaxLoss = [decimal]727
$q3PretaxLoss = [decimal]234
$federalCredits = [decimal]248
$federalRate = [decimal]0.21
$stateNetRate = [decimal]0.04
$federalNolLimit = [decimal]0.80
$creditOffsetLimit = [decimal]0.75
$creditThresholdM = [decimal]0.025
$decRevenue = [decimal]1
$decGrossCashCost = [decimal]8 / [decimal]3
$decRd = [decimal]54
$decSga = [decimal]12.5
$decSbc = [decimal]18
$legacyFinalYearFraction = [decimal]7 / [decimal]12

# Values are forecast judgments. P1 trucks and unit operating costs cover Jan-Nov 2027.
# P1 R&D, SG&A and SBC also cover Jan-Nov; Capex and recurring D&A are full-period.
# All periods use service miles per active truck-year and effective realized prices.
$cases = [ordered]@{
    A = @{
        Name='Protected Platform'; Probability=[decimal]0.20; Growth=[decimal]0.030; MoatReturn=[decimal]0.150; FadeYear=8
        TTrucks=270,460,500,500,475,425,400,375,350,350
        TMiles=160000,185000,195000,200000,205000,205000,205000,205000,205000,205000
        TPrice=2.00,2.04,2.08,2.12,2.16,2.20,2.24,2.28,2.32,2.36
        DTrucks=170,900,3300,7100,13200,19500,25400,30400,34000,34700
        DMiles=195000,205000,215000,220000,225000,228000,230000,230000,230000,230000
        DPrice=0.84,0.86,0.88,0.89,0.91,0.94,0.97,0.98,0.98,1.00
        TCost=2.70,1.90,1.68,1.55,1.53,1.54,1.57,1.61,1.64,1.67
        DCost=1.22,0.62,0.44,0.38,0.35,0.343,0.343,0.355,0.377,0.39
        Support=36,47,63,97,125,150,170,185,198,212
        RD=655,680,720,750,768,804,850,960,1090,1200
        SGA=152,175,200,230,275,345,430,495,570,630
        SBC=210,230,250,265,280,300,315,350,390,420
        Capex=145,155,180,210,270,330,390,445,490,510
        RecDa=30,42,56,75,100,128,152,175,196,210
        GrossDaShare=0.45,0.50,0.52,0.55,0.57,0.60,0.61,0.62,0.63,0.64
        WcAssetRatio=0.10,0.10,0.11,0.12,0.13,0.14,0.14,0.14,0.14,0.14
        WcLiabilityRatio=0.07,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08
        WcAssetFloor=26,25,18,10,0,0,0,0,0,0
        WcLiabilityFloor=82,58,30,12,0,0,0,0,0,0
        Weigh5=2500; Weigh10=8000
    }
    B = @{
        Name='Competitive Supplier'; Probability=[decimal]0.35; Growth=[decimal]0.025; FadeYear=8
        TTrucks=215,380,440,445,400,330,275,230,180,150
        TMiles=155000,172000,180000,183000,185000,188000,190000,190000,190000,190000
        TPrice=1.98,2.02,2.06,2.10,2.14,2.18,2.20,2.23,2.26,2.29
        DTrucks=105,650,1900,3900,6800,10100,14100,17600,18800,19250
        DMiles=175000,186000,195000,201000,206000,211000,216000,220000,222000,222000
        DPrice=0.84,0.80,0.74,0.69,0.66,0.62,0.60,0.59,0.59,0.595
        TCost=2.75,2.00,1.85,1.74,1.69,1.68,1.68,1.74,1.77,1.80
        DCost=1.30,0.62,0.46,0.38,0.34,0.31,0.295,0.305,0.313,0.318
        Support=38,42,50,58,65,72,77,85,91,96
        RD=640,650,630,575,500,425,335,375,395,413
        SGA=145,155,160,165,165,164,162,173,177,185
        SBC=205,210,200,180,155,133,115,115,114,114
        Capex=135,145,150,152,155,160,165,170,175,178
        RecDa=29,38,46,58,71,83,94,100,105,109
        GrossDaShare=0.45,0.50,0.52,0.55,0.57,0.60,0.61,0.62,0.63,0.64
        WcAssetRatio=0.10,0.11,0.12,0.13,0.14,0.15,0.15,0.16,0.16,0.16
        WcLiabilityRatio=0.07,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08
        WcAssetFloor=26,25,18,10,0,0,0,0,0,0
        WcLiabilityFloor=80,60,40,18,0,0,0,0,0,0
        Weigh5=900; Weigh10=2400
    }
    C = @{
        Name='Corridor Operator'; Probability=[decimal]0.20; Growth=[decimal]0.025; FadeYear=7
        TTrucks=170,320,470,635,780,904,1010,1110,1160,1190
        TMiles=145000,156000,163000,168000,172000,178000,185000,190000,190000,190000
        TPrice=1.98,2.02,2.05,2.08,2.12,2.15,2.18,2.21,2.23,2.26
        DTrucks=0,0,0,0,0,0,0,0,0,0
        DMiles=0,0,0,0,0,0,0,0,0,0
        DPrice=0,0,0,0,0,0,0,0,0,0
        TCost=2.82,2.05,1.65,1.46,1.40,1.33,1.29,1.36,1.40,1.46
        DCost=0,0,0,0,0,0,0,0,0,0
        Support=30,24,19,16,14,13,13,14,15,16
        RD=480,300,140,72,40,29,25,27,29,31
        SGA=105,65,36,24,22,23,24,26,28,29
        SBC=155,100,55,30,20,16,13,12,12,12
        Capex=98,66,51,46,50,54,58,60,61,62
        RecDa=28,32,36,41,44,48,50,51,52,53
        GrossDaShare=0.60,0.65,0.70,0.75,0.80,0.80,0.80,0.80,0.80,0.80
        WcAssetRatio=0.10,0.11,0.12,0.13,0.14,0.14,0.14,0.14,0.14,0.14
        WcLiabilityRatio=0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07
        WcAssetFloor=24,19,13,6,0,0,0,0,0,0
        WcLiabilityFloor=65,40,22,10,0,0,0,0,0,0
        Weigh5=250; Weigh10=500
    }
}

# Distress event at end of P2. September liquidity is consumed before the waterfall.
$distressProbability = [decimal]0.25
$distressPeriod = 2
$distressCash = [decimal]75
$distressFleetRecovery = [decimal]55
$distressIpRecovery = [decimal]35
$distressLeaseClaims = [decimal]50
$distressStaffVendorClaims = [decimal]95
$distressWindDownCosts = [decimal]35

# FY2024 / September 2025 / FY2025 / September 2026 book invested-capital bridges.
$hist2024Capital = [decimal](2138 - 211 - 1012 - 16 - (263 - 48))
$histSep2025Capital = [decimal](2510 - 87 - 1160 - 357 - 15 - (219 - 36))
$hist2025Capital = [decimal](2343 - 1459 - 14 - (203 - 19))
$septemberCapital = [decimal](2007 - 1034 - 17 - (211 - 23))
$fy25Ebit = [decimal]-901
$ttmEbit = [decimal]-1005
$peerOpIncome = [decimal]1343.9
$peerAssets2024 = [decimal]4264.7
$peerAssets2025 = [decimal]6195.5

$knownFactor = [decimal]1
for ($i = 0; $i -lt 2; $i++) { $knownFactor *= [decimal]1.10 }
if ([decimal]::Round([decimal]100 / $knownFactor, 6) -ne [decimal]82.644628) { throw 'Present value check failed.' }

$baseRate = $treasuryYield + $equityRiskPremium
$valuationCash = $septemberCash - $q4CashUse * [decimal]2 / [decimal]3
$excessCash = $valuationCash - $minimumCash
$openingPpe = $septemberPpe + ($fy26CapexGuide - $nineMonthCapex) * [decimal]2 / [decimal]3 - $nineMonthDa * [decimal]2 / [decimal]9
$openingNol = $fy25FederalNol + $nineMonthPretaxLoss + $q3PretaxLoss * [decimal]2 / [decimal]3
$debtShare = $septemberDebt / $septemberCapital
$normalizedTaxRate = $federalRate + $stateNetRate

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($j = 0; $j -lt $Periods; $j++) { $factor *= ([decimal]1 + $Rate) }
    return $factor
}

function Get-Scenario($case, [decimal]$Rate, [decimal]$BorrowShare, [bool]$HoldRatios) {
    $fadeYear = $case.FadeYear
    $forecast = @()
    $amortizationWeights = [decimal]0
    for ($j = 0; $j -lt 10; $j++) {
        $time = [decimal]1
        if ($j -eq 0) { $time = [decimal]11 / [decimal]12 }
        $tMiles = [decimal]$case.TTrucks[$j] * [decimal]$case.TMiles[$j] * $time / [decimal]1000000
        $dMiles = [decimal]$case.DTrucks[$j] * [decimal]$case.DMiles[$j] * $time / [decimal]1000000
        $tRevenue = $tMiles * [decimal]$case.TPrice[$j]
        if ($j -eq 0) { $tRevenue += $decRevenue }
        $dRevenue = $dMiles * [decimal]$case.DPrice[$j]
        $revenue = $tRevenue + $dRevenue
        $weight = [decimal]0
        if ($j -lt 8) { $weight = $revenue }
        if ($j -eq 8) { $weight = $revenue * $legacyFinalYearFraction }
        $amortizationWeights += $weight
        $forecast += @{ TMiles=$tMiles; DMiles=$dMiles; TRevenue=$tRevenue; DRevenue=$dRevenue; Revenue=$revenue; LegacyWeight=$weight }
    }

    $ppe = $openingPpe
    $legacy = $legacyOpening
    $openingWc = $openingWcAssets - $openingWcLiabilities
    $workingCapital = $openingWc
    $leaseGap = $leaseRouOpening - $leaseLiabilityOpening
    $debt = $septemberDebt
    $opEq = $minimumCash + $ppe + $workingCapital + $leaseGap + $legacy + $otherOpAssets - $otherOpLiabilities - $debt
    $nol = $openingNol
    $credits = $federalCredits
    $afsi = @()
    $pv = [decimal]0
    $rows = @()
    $prevRevenue = [decimal]0
    $factor = [decimal]1
    $runningCash = [decimal]0
    $peakCashNeed = [decimal]0
    for ($j = 0; $j -lt 10; $j++) {
        $period = $j + 1
        $f = $forecast[$j]
        $revenue = $f.Revenue
        $rd = [decimal]$case.RD[$j]
        $sga = [decimal]$case.SGA[$j]
        $sbc = [decimal]$case.SBC[$j]
        $capex = [decimal]$case.Capex[$j]
        $recDa = [decimal]$case.RecDa[$j]
        $grossCashCost = $f.TMiles * [decimal]$case.TCost[$j] + $f.DMiles * [decimal]$case.DCost[$j] + [decimal]$case.Support[$j]
        if ($j -eq 0) {
            $rd += $decRd
            $sga += $decSga
            $sbc += $decSbc
            $grossCashCost += $decGrossCashCost
        }
        $wcAssets = $revenue * [decimal]$case.WcAssetRatio[$j] + [decimal]$case.WcAssetFloor[$j]
        $wcLiabilities = $revenue * [decimal]$case.WcLiabilityRatio[$j] + [decimal]$case.WcLiabilityFloor[$j]
        $grossDa = $recDa * [decimal]$case.GrossDaShare[$j]
        $grossProfit = $revenue - $grossCashCost - $grossDa
        $underlyingEbit = $grossProfit - $rd - $sga - $sbc - ($recDa - $grossDa)
        if ($HoldRatios -and $period -gt $fadeYear) {
            $reference = $rows[$fadeYear - 1]
            $scale = $revenue / $reference.Revenue
            $underlyingEbit = $reference.UnderlyingEbit * $scale
            $capex = $reference.Capex * $scale
            $recDa = $reference.RecDa * $scale
            $wcAssets = $reference.WcAssets * $scale
            $wcLiabilities = $reference.WcLiabilities * $scale
        }

        $legacyDa = $legacyOpening * $f.LegacyWeight / $amortizationWeights
        if ($period -eq 9) { $legacyDa = $legacy }
        $da = $recDa + $legacyDa
        $ebit = $underlyingEbit - $legacyDa
        $interest = $debt * $interestRate
        $pretax = $ebit - $interest
        $taxIncome = $pretax + $legacyDa
        $tax = [decimal]0
        $nolUsed = [decimal]0
        $creditUsed = [decimal]0
        if ($taxIncome -lt 0) {
            $nol -= $taxIncome
        } elseif ($taxIncome -gt 0) {
            $nolUsed = [math]::Min($nol, $taxIncome * $federalNolLimit)
            $nol -= $nolUsed
            $federalTax = ($taxIncome - $nolUsed) * $federalRate
            $creditLimit = $federalTax - [math]::Max([decimal]0, $federalTax - $creditThresholdM) * ([decimal]1 - $creditOffsetLimit)
            $creditUsed = [math]::Min($credits, $creditLimit)
            $credits -= $creditUsed
            $federalTax -= $creditUsed
            # Conservative CAMT check without an incremental CAMT-only loss benefit.
            if ($afsi.Count -ge 3) {
                $priorThree = ($afsi[$j - 1] + $afsi[$j - 2] + $afsi[$j - 3]) / [decimal]3
                if ($priorThree -gt [decimal]1000) {
                    $federalTax = [math]::Max($federalTax, [decimal]0.15 * [math]::Max([decimal]0, $pretax))
                }
            }
            $tax = $federalTax + $taxIncome * $stateNetRate
        }
        $afsi += $pretax

        $netIncome = $pretax - $tax
        $endingWc = $wcAssets - $wcLiabilities
        $deltaWc = $endingWc - $workingCapital
        $netInvest = $capex - $da + $deltaWc
        $netBorrow = $BorrowShare * $netInvest
        $ownerCash = $netIncome - $netInvest + $netBorrow
        $runningCash += $ownerCash
        $peakCashNeed = [math]::Max($peakCashNeed, -$runningCash)
        $ppe += $capex - $recDa
        $legacy -= $legacyDa
        $leaseRou = [math]::Max($leaseRouOpening, [decimal]0.02 * $revenue)
        $leaseLiability = $leaseRou - $leaseGap
        $debt += $netBorrow
        $opAssets = $minimumCash + $wcAssets + $ppe + $leaseRou + $legacy + $otherOpAssets
        $opLiabilities = $wcLiabilities + $leaseLiability + $otherOpLiabilities + $debt
        $opEq += $netIncome - $ownerCash
        if ([math]::Abs($opAssets - $opLiabilities - $opEq) -gt [decimal]0.000001) { throw "Operating balance sheet failed in period $period." }
        if ($ppe -lt 0 -or $debt -lt 0) { throw "Negative PPE or funded debt in period $period." }
        $factor *= [decimal]1 + $Rate
        $pvPeriod = $ownerCash / $factor
        $pv += $pvPeriod
        $revenueGrowth = [decimal]0
        if ($prevRevenue -gt 0) { $revenueGrowth = $revenue / $prevRevenue - 1 }
        $rows += [pscustomobject][ordered]@{
            P=$period; TMiles=$f.TMiles; DMiles=$f.DMiles; TRevenue=$f.TRevenue; DRevenue=$f.DRevenue; Revenue=$revenue; Growth=$revenueGrowth
            GrossCashCost=$grossCashCost; GrossProfit=$grossProfit; RD=$rd; SGA=$sga; SBC=$sbc; UnderlyingEbit=$underlyingEbit; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; NolUsed=$nolUsed; NolEnd=$nol; CreditUsed=$creditUsed; CreditEnd=$credits
            RecDa=$recDa; LegacyDa=$legacyDa; DA=$da; Capex=$capex; DeltaWc=$deltaWc; OtherReinvestment=[decimal]0; NetBorrow=$netBorrow; OwnerCash=$ownerCash; DiscountFactor=1/$factor; PV=$pvPeriod
            WcAssets=$wcAssets; WcLiabilities=$wcLiabilities; Cash=$minimumCash; PPE=$ppe; ROU=$leaseRou; AcqTech=$legacy; LeaseLiability=$leaseLiability; Debt=$debt; OpAssets=$opAssets; OpLiab=$opLiabilities; OpEquity=$opEq
        }
        $workingCapital = $endingWc
        $prevRevenue = $revenue
    }

    $last = $rows[-1]
    $g = $case.Growth
    $newReturn = $Rate
    if ($case.ContainsKey('MoatReturn')) { $newReturn = $case.MoatReturn }
    $revenue11 = $last.Revenue * ([decimal]1 + $g)
    $ebit11 = $last.UnderlyingEbit * ([decimal]1 + $g)
    $nopat11 = $ebit11 * ([decimal]1 - $normalizedTaxRate)
    $interest11 = $debt * $interestRate
    $netIncome11 = $nopat11 - $interest11 * ([decimal]1 - $normalizedTaxRate)
    $reinvestmentRate = $g / $newReturn
    $netInvest11 = $reinvestmentRate * $nopat11
    $netBorrow11 = $BorrowShare * $netInvest11
    $ownerCash11 = $netIncome11 - $netInvest11 + $netBorrow11
    $terminal = $ownerCash11 / ($Rate - $g)
    $pvTerminal = $terminal / $factor
    $equity = $pv + $pvTerminal + $excessCash
    $ratioCapex11 = $last.Capex * ([decimal]1 + $g)
    $recDa11 = $last.RecDa * ([decimal]1 + $g)
    $deltaWc11 = ($last.WcAssets - $last.WcLiabilities) * $g
    return [pscustomobject][ordered]@{
        Rows=$rows; Rate=$Rate; G=$g; R=$newReturn; FormulaReinvestPct=$reinvestmentRate; Revenue11=$revenue11; EBIT11=$ebit11; NOPAT11=$nopat11; NetIncome11=$netIncome11
        NetInvestment11=$netInvest11; RatioNetInvestment11=$ratioCapex11-$recDa11+$deltaWc11; ImpliedCapex11=$netInvest11+$recDa11-$deltaWc11; OwnerCash11=$ownerCash11
        PVForecast=$pv; TV=$terminal; PVTerminal=$pvTerminal; Equity=$equity; UnflooredPerShare=$equity/$shares; PerShare=[math]::Max([decimal]0,$equity/$shares)
        PeakCashNeed=$peakCashNeed; PeakCashNeedAfterExcessCash=[math]::Max([decimal]0,$peakCashNeed-$excessCash)
        Weigh5Difference=$rows[4].Revenue/[decimal]$case.Weigh5-1; Weigh10Difference=$last.Revenue/[decimal]$case.Weigh10-1
        PreFadeMargin=$rows[$fadeYear-1].UnderlyingEbit/$rows[$fadeYear-1].Revenue; PreFadeCapexRatio=$rows[$fadeYear-1].Capex/$rows[$fadeYear-1].Revenue
        PreFadeDaRatio=$rows[$fadeYear-1].RecDa/$rows[$fadeYear-1].Revenue; PreFadeNwcRatio=($rows[$fadeYear-1].WcAssets-$rows[$fadeYear-1].WcLiabilities)/$rows[$fadeYear-1].Revenue
    }
}

$probabilityTotal = $distressProbability
[pscustomobject][ordered]@{
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); DiscountRate=$baseRate; Shares=$shares; ValuationCash=$valuationCash; ExcessCash=$excessCash; MinimumCash=$minimumCash; L=$debtShare
    OpeningPPE=$openingPpe; OpeningFederalNOL=$openingNol; OpeningOpAssets=$minimumCash+$openingWcAssets+$openingPpe+$leaseRouOpening+$legacyOpening+$otherOpAssets
    OpeningOpLiabilities=$openingWcLiabilities+$leaseLiabilityOpening+$otherOpLiabilities; RecentInvestedCapital=$septemberCapital
    FY25ROIC=$fy25Ebit/(($hist2024Capital+$hist2025Capital)/[decimal]2); TTMROIC=$ttmEbit/(($histSep2025Capital+$septemberCapital)/[decimal]2)
    BenchmarkNOPATToAverageGrossAssets=($peerOpIncome*(1-$normalizedTaxRate))/(($peerAssets2024+$peerAssets2025)/[decimal]2)
} | Format-List | Out-String -Width 180

foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $probabilityTotal += $case.Probability
    $base = Get-Scenario $case $baseRate $debtShare $false
    $minus = Get-Scenario $case ($baseRate - [decimal]0.01) $debtShare $false
    $plus = Get-Scenario $case ($baseRate + [decimal]0.01) $debtShare $false
    $noBorrow = Get-Scenario $case $baseRate ([decimal]0) $false
    $held = Get-Scenario $case $baseRate $debtShare $true
    "Outcome $id $($case.Name)"
    $base.Rows | ConvertTo-Csv -NoTypeInformation
    $base | Select-Object -Property * -ExcludeProperty Rows | Format-List | Out-String -Width 180
    [pscustomobject][ordered]@{
        RateMinus100=$minus.PerShare; RateMinusUnfloored=$minus.UnflooredPerShare; RatePlus100=$plus.PerShare; RatePlusUnfloored=$plus.UnflooredPerShare
        NoBorrow=$noBorrow.PerShare; HoldPreFade=$held.PerShare; HeldUnfloored=$held.UnflooredPerShare
    } | Format-List | Out-String -Width 180
}

$distressResidual = $distressCash + $distressFleetRecovery + $distressIpRecovery - $distressLeaseClaims - $distressStaffVendorClaims - $distressWindDownCosts
[pscustomobject]@{
    Outcome='D'; EventResidual=$distressResidual; PVResidual=$distressResidual/(Get-DiscountFactor $baseRate $distressPeriod)
    UnflooredPerShare=$distressResidual/(Get-DiscountFactor $baseRate $distressPeriod)/$shares
    PerShare=[math]::Max([decimal]0,$distressResidual)/(Get-DiscountFactor $baseRate $distressPeriod)/$shares
    RateMinus100=[math]::Max([decimal]0,$distressResidual)/(Get-DiscountFactor ($baseRate-[decimal]0.01) $distressPeriod)/$shares
    RatePlus100=[math]::Max([decimal]0,$distressResidual)/(Get-DiscountFactor ($baseRate+[decimal]0.01) $distressPeriod)/$shares
    ProbabilitySum=$probabilityTotal
} | Format-List | Out-String -Width 180
if ($probabilityTotal -ne [decimal]1) { throw 'Probability total is not 1.' }
