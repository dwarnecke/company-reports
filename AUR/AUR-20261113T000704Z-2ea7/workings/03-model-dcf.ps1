$ErrorActionPreference = 'Stop'

# Aurora Innovation (AUR) model-stage DCF.
# All monetary values are USD millions; per-share values are USD/share.
# Inputs are stated here so a later stage can change an assumption and rerun.

# Calculation-engine check and common constants.
$KnownTest = [decimal]1.25 + [decimal]2.75
if ($KnownTest -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

$Treasury10Y = [decimal]0.0510       # U.S. Treasury, 2026-11-12
$ImpliedERP = [decimal]0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
$Hurdle = $Treasury10Y + $ImpliedERP
$TerminalGrowth = [decimal]0.0350    # Judgment; below 1.8% real + 2.0% inflation
$NormalizedTaxRate = [decimal]0.25   # 21% federal + 4% state judgment
$OpeningFederalNOL = [decimal]2688   # 2025 Form 10-K; no unsourced 2026 tax-loss add-on
$NOLIncomeOffsetLimit = [decimal]0.80
$Shares = [decimal]2211.447857
$ExcessAssets = [decimal]234
$OpeningBookEquity = [decimal]1796
$OpeningDebt = [decimal]0
$OpeningInvestedCapital = $OpeningBookEquity - $ExcessAssets
$LeverageShare = if ($OpeningInvestedCapital -eq 0) { [decimal]0 } else { $OpeningDebt / $OpeningInvestedCapital }
$OperatingLiquidity = [decimal]800
$OpeningNWC = [decimal]-73
$OpeningProductiveAssets = $OpeningInvestedCapital - $OperatingLiquidity - $OpeningNWC
$TaaSRevenuePerTruck = [decimal]0.4000
$DaaSRevenuePerTruck = [decimal]0.2125
$PeriodEnds = @('2027-11-12','2028-11-12','2029-11-12','2030-11-12','2031-11-12','2032-11-12','2033-11-12','2034-11-12','2035-11-12','2036-11-12')

$Probabilities = [ordered]@{
    O1 = [decimal]0.22
    O2 = [decimal]0.36
    O3 = [decimal]0.27
    O4 = [decimal]0.15
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    $factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $factor = $factor * ([decimal]1 + $Rate) }
    return [decimal]1 / $factor
}

function Get-TaxResult {
    param([decimal]$PretaxIncome, [decimal]$OpeningNol)
    $tax = [decimal]0
    $nolUsed = [decimal]0
    $endingNol = $OpeningNol
    if ($PretaxIncome -lt 0) {
        $endingNol = $OpeningNol - $PretaxIncome
    }
    elseif ($PretaxIncome -gt 0) {
        $maxOffset = $PretaxIncome * $NOLIncomeOffsetLimit
        $nolUsed = if ($OpeningNol -lt $maxOffset) { $OpeningNol } else { $maxOffset }
        $taxableIncome = $PretaxIncome - $nolUsed
        $tax = $taxableIncome * $NormalizedTaxRate
        $endingNol = $OpeningNol - $nolUsed
    }
    return [pscustomobject]@{ Tax = $tax; NolUsed = $nolUsed; EndingNol = $endingNol }
}

function New-OperatingOutcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal[]]$TaaSTrucks,
        [decimal[]]$DaaSTrucks,
        [decimal[]]$GrossMargin,
        [decimal[]]$ResearchDevelopment,
        [decimal[]]$SellingGeneralAdministrative,
        [decimal[]]$StockCompensation,
        [decimal[]]$DepreciationAmortization,
        [decimal[]]$CapitalExpenditures,
        [decimal[]]$NetWorkingCapital,
        [decimal[]]$OtherReinvestment
    )
    $arrays = @($TaaSTrucks,$DaaSTrucks,$GrossMargin,$ResearchDevelopment,
        $SellingGeneralAdministrative,$StockCompensation,$DepreciationAmortization,
        $CapitalExpenditures,$NetWorkingCapital,$OtherReinvestment)
    foreach ($array in $arrays) { if ($array.Count -ne 10) { throw "$Id input array must have 10 periods." } }

    $rows = @()
    $nol = $OpeningFederalNOL
    $priorNwc = $OpeningNWC
    $productiveAssets = $OpeningProductiveAssets
    for ($i = 0; $i -lt 10; $i++) {
        $taasRevenue = $TaaSTrucks[$i] * $TaaSRevenuePerTruck
        $daasRevenue = $DaaSTrucks[$i] * $DaaSRevenuePerTruck
        $revenue = $taasRevenue + $daasRevenue
        $grossProfit = $revenue * $GrossMargin[$i]
        $costOfRevenue = $revenue - $grossProfit
        $operatingIncome = $grossProfit - $ResearchDevelopment[$i] - $SellingGeneralAdministrative[$i]
        $interestExpense = $OpeningDebt * [decimal]0
        $otherIncome = [decimal]0
        $pretaxIncome = $operatingIncome - $interestExpense + $otherIncome
        $taxResult = Get-TaxResult -PretaxIncome $pretaxIncome -OpeningNol $nol
        $tax = $taxResult.Tax
        $netIncome = $pretaxIncome - $tax
        $wcInvestment = $NetWorkingCapital[$i] - $priorNwc
        $netInvestment = $CapitalExpenditures[$i] - $DepreciationAmortization[$i] + $wcInvestment + $OtherReinvestment[$i]
        $netBorrowing = $LeverageShare * $netInvestment
        $ownerCashFlow = $netIncome + $DepreciationAmortization[$i] - $CapitalExpenditures[$i] - $wcInvestment - $OtherReinvestment[$i] + $netBorrowing
        $productiveAssets = $productiveAssets + $CapitalExpenditures[$i] - $DepreciationAmortization[$i] + $OtherReinvestment[$i]
        $investedCapital = $OperatingLiquidity + $NetWorkingCapital[$i] + $productiveAssets
        $discountFactor = Get-DiscountFactor -Rate $Hurdle -Period ($i + 1)
        $pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $growth = if ($i -eq 0) { $null } else { ($revenue / $rows[$i-1].Revenue) - [decimal]1 }
        $rows += [pscustomobject]@{
            Period = $i + 1; EndDate = $PeriodEnds[$i]; TaaSTrucks = $TaaSTrucks[$i]; DaaSTrucks = $DaaSTrucks[$i]
            TaaSRevenue = $taasRevenue; DaaSRevenue = $daasRevenue; Revenue = $revenue; Growth = $growth
            GrossMargin = $GrossMargin[$i]; GrossProfit = $grossProfit; CostOfRevenue = $costOfRevenue
            ResearchDevelopment = $ResearchDevelopment[$i]; SellingGeneralAdministrative = $SellingGeneralAdministrative[$i]
            StockCompensation = $StockCompensation[$i]; OperatingIncome = $operatingIncome
            InterestExpense = $interestExpense; OtherIncome = $otherIncome; PretaxIncome = $pretaxIncome
            Tax = $tax; NetIncome = $netIncome; NolUsed = $taxResult.NolUsed; NolEnd = $taxResult.EndingNol
            DepreciationAmortization = $DepreciationAmortization[$i]; CapitalExpenditures = $CapitalExpenditures[$i]
            NetWorkingCapital = $NetWorkingCapital[$i]; WorkingCapitalInvestment = $wcInvestment
            OtherReinvestment = $OtherReinvestment[$i]; NetInvestment = $netInvestment; NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow; OwnerFunding = $(if ($ownerCashFlow -lt 0) { -$ownerCashFlow } else { [decimal]0 })
            OperatingLiquidity = $OperatingLiquidity; ProductiveAssets = $productiveAssets; InvestedCapital = $investedCapital
            Debt = $OpeningDebt; OwnerCapital = $investedCapital - $OpeningDebt
            DiscountFactor = $discountFactor; PVOwnerCashFlow = $pvOwnerCashFlow
        }
        $nol = $taxResult.EndingNol
        $priorNwc = $NetWorkingCapital[$i]
    }

    $p10 = $rows[9]
    $terminalRevenue = $p10.Revenue * ([decimal]1 + $TerminalGrowth)
    $terminalGrossProfit = $terminalRevenue * $p10.GrossMargin
    $terminalRAndD = $terminalRevenue * ($p10.ResearchDevelopment / $p10.Revenue)
    $terminalSGAndA = $terminalRevenue * ($p10.SellingGeneralAdministrative / $p10.Revenue)
    $terminalOperatingIncome = $terminalGrossProfit - $terminalRAndD - $terminalSGAndA
    $terminalTax = if ($terminalOperatingIncome -gt 0) { $terminalOperatingIncome * $NormalizedTaxRate } else { [decimal]0 }
    $terminalNetIncome = $terminalOperatingIncome - $terminalTax
    $terminalDA = $terminalRevenue * ($p10.DepreciationAmortization / $p10.Revenue)
    $terminalCapex = $terminalRevenue * ($p10.CapitalExpenditures / $p10.Revenue)
    $terminalNWC = $terminalRevenue * ($p10.NetWorkingCapital / $p10.Revenue)
    $terminalWCInvestment = $terminalNWC - $p10.NetWorkingCapital
    $terminalOtherReinvestment = $terminalRevenue * $(if ($p10.Revenue -eq 0) { [decimal]0 } else { $p10.OtherReinvestment / $p10.Revenue })
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = $LeverageShare * $terminalNetInvestment
    $terminalOwnerCashFlow = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCashFlow / ($Hurdle - $TerminalGrowth)
    $pvForecast = ($rows | Measure-Object -Property PVOwnerCashFlow -Sum).Sum
    $pvTerminal = $terminalValue * $p10.DiscountFactor
    $unflooredEquityValue = $pvForecast + $pvTerminal + $ExcessAssets
    $unflooredPerShare = $unflooredEquityValue / $Shares
    $perShare = if ($unflooredPerShare -lt 0) { [decimal]0 } else { $unflooredPerShare }
    $terminalReinvestmentRate = if ($terminalNetIncome -eq 0) { $null } else { $terminalNetInvestment / $terminalNetIncome }
    $impliedReturnNewCapital = if (($null -eq $terminalReinvestmentRate) -or ($terminalReinvestmentRate -eq 0)) { $null } else { $TerminalGrowth / $terminalReinvestmentRate }
    $terminalInvestedCapital = $p10.InvestedCapital + $terminalNetInvestment
    $p10NormalizedNopat = if ($p10.OperatingIncome -gt 0) { $p10.OperatingIncome * ([decimal]1 - $NormalizedTaxRate) } else { $p10.OperatingIncome }
    $balanceSheetIncrementalReturn = if ($terminalNetInvestment -eq 0) { $null } else { ($terminalNetIncome - $p10NormalizedNopat) / $terminalNetInvestment }

    return [pscustomobject]@{
        Id = $Id; Name = $Name; Rows = $rows; Probability = $Probabilities[$Id]
        Terminal = [pscustomobject]@{
            Growth = $TerminalGrowth; Revenue = $terminalRevenue; GrossMargin = $p10.GrossMargin
            OperatingMargin = $terminalOperatingIncome / $terminalRevenue; NetIncome = $terminalNetIncome
            DepreciationAmortization = $terminalDA; CapitalExpenditures = $terminalCapex
            NetWorkingCapital = $terminalNWC; WorkingCapitalInvestment = $terminalWCInvestment
            OtherReinvestment = $terminalOtherReinvestment; NetInvestment = $terminalNetInvestment
            NetBorrowing = $terminalNetBorrowing; OwnerCashFlow = $terminalOwnerCashFlow
            ReinvestmentRate = $terminalReinvestmentRate; ImpliedReturnNewCapital = $impliedReturnNewCapital
            InvestedCapital = $terminalInvestedCapital; BalanceSheetIncrementalReturn = $balanceSheetIncrementalReturn
            TerminalValue = $terminalValue; PVTerminalValue = $pvTerminal
        }
        PVForecast = $pvForecast; UnflooredEquityValue = $unflooredEquityValue
        UnflooredPerShare = $unflooredPerShare; PerShare = $perShare; NetBorrowingZeroPerShare = $perShare
    }
}

function Get-ValueAtRate {
    param($Outcome, [decimal]$Rate)
    $pvForecast = [decimal]0
    foreach ($row in $Outcome.Rows) {
        $pvForecast += $row.OwnerCashFlow * (Get-DiscountFactor -Rate $Rate -Period $row.Period)
    }
    $tv = $Outcome.Terminal.OwnerCashFlow / ($Rate - $Outcome.Terminal.Growth)
    $pvTv = $tv * (Get-DiscountFactor -Rate $Rate -Period 10)
    $unfloored = ($pvForecast + $pvTv + $ExcessAssets) / $Shares
    return $(if ($unfloored -lt 0) { [decimal]0 } else { $unfloored })
}

function Get-PreFadeValue {
    param($Outcome)
    # Period 7 is the last pre-fade year. Periods 8-10 hold its growth and operating/capital ratios.
    $base = $Outcome.Rows
    $rows = @()
    for ($i=0; $i -lt 7; $i++) { $rows += $base[$i] }
    $anchor = $base[6]
    $growth = ($anchor.Revenue / $base[5].Revenue) - [decimal]1
    $gm = $anchor.GrossMargin
    $rndRatio = $anchor.ResearchDevelopment / $anchor.Revenue
    $sgaRatio = $anchor.SellingGeneralAdministrative / $anchor.Revenue
    $daRatio = $anchor.DepreciationAmortization / $anchor.Revenue
    $capexRatio = $anchor.CapitalExpenditures / $anchor.Revenue
    $nwcRatio = $anchor.NetWorkingCapital / $anchor.Revenue
    $otherRatio = $anchor.OtherReinvestment / $anchor.Revenue
    $nol = $anchor.NolEnd
    $priorRevenue = $anchor.Revenue
    $priorNwc = $anchor.NetWorkingCapital
    for ($period=8; $period -le 10; $period++) {
        $revenue = $priorRevenue * ([decimal]1 + $growth)
        $grossProfit = $revenue * $gm
        $rnd = $revenue * $rndRatio
        $sga = $revenue * $sgaRatio
        $opIncome = $grossProfit - $rnd - $sga
        $taxResult = Get-TaxResult -PretaxIncome $opIncome -OpeningNol $nol
        $netIncome = $opIncome - $taxResult.Tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $nwc = $revenue * $nwcRatio
        $wcInvestment = $nwc - $priorNwc
        $other = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $other
        $netBorrowing = $LeverageShare * $netInvestment
        $ocf = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $rows += [pscustomobject]@{ Period=$period; Revenue=$revenue; GrossMargin=$gm; ResearchDevelopment=$rnd;
            SellingGeneralAdministrative=$sga; OperatingIncome=$opIncome; NetIncome=$netIncome; Tax=$taxResult.Tax;
            DepreciationAmortization=$da; CapitalExpenditures=$capex; NetWorkingCapital=$nwc;
            WorkingCapitalInvestment=$wcInvestment; OtherReinvestment=$other; NetBorrowing=$netBorrowing;
            OwnerCashFlow=$ocf; PVOwnerCashFlow=$ocf*(Get-DiscountFactor -Rate $Hurdle -Period $period); NolEnd=$taxResult.EndingNol }
        $nol = $taxResult.EndingNol
        $priorRevenue = $revenue
        $priorNwc = $nwc
    }
    $p10 = $rows[9]
    $termRevenue = $p10.Revenue * ([decimal]1 + $TerminalGrowth)
    $termOpIncome = $termRevenue * ($gm - $rndRatio - $sgaRatio)
    $termNetIncome = if ($termOpIncome -gt 0) { $termOpIncome * ([decimal]1-$NormalizedTaxRate) } else { $termOpIncome }
    $termDa = $termRevenue * $daRatio
    $termCapex = $termRevenue * $capexRatio
    $termNwc = $termRevenue * $nwcRatio
    $termWcInv = $termNwc - $p10.NetWorkingCapital
    $termOther = $termRevenue * $otherRatio
    $termNetInvestment = $termCapex - $termDa + $termWcInv + $termOther
    $termOcf = $termNetIncome + $termDa - $termCapex - $termWcInv - $termOther + $LeverageShare*$termNetInvestment
    $pvForecast = ($rows | Measure-Object -Property PVOwnerCashFlow -Sum).Sum
    $pvTv = ($termOcf / ($Hurdle-$TerminalGrowth)) * (Get-DiscountFactor -Rate $Hurdle -Period 10)
    $unfloored = ($pvForecast + $pvTv + $ExcessAssets) / $Shares
    return $(if ($unfloored -lt 0) { [decimal]0 } else { $unfloored })
}

$O1 = New-OperatingOutcome -Id 'O1' -Name 'DaaS Standard' `
    -TaaSTrucks ([decimal[]]@(300,450,500,500,500,500,500,500,500,500)) `
    -DaaSTrucks ([decimal[]]@(282,1506,4706,22588,27294,31506,35106,37915,40325,42391)) `
    -GrossMargin ([decimal[]]@(0.05,0.20,0.40,0.60,0.59,0.58,0.57,0.56,0.55,0.54)) `
    -ResearchDevelopment ([decimal[]]@(650,620,650,714.2857142857142857,800,880,950,1000,1050,1100)) `
    -SellingGeneralAdministrative ([decimal[]]@(190,210,260,350,420,470,520,580,630,680)) `
    -StockCompensation ([decimal[]]@(210,210,205,200,190,180,170,160,150,140)) `
    -DepreciationAmortization ([decimal[]]@(40,55,70,85,75,65,60,60,65,70)) `
    -CapitalExpenditures ([decimal[]]@(120,140,120,50,55,60,65,70,75,85)) `
    -NetWorkingCapital ([decimal[]]@(-50,-20,24,100,120,138,153.2,165.46,175.38,184.16)) `
    -OtherReinvestment ([decimal[]]@(0,0,0,0,0,0,0,0,0,0))

$O2 = New-OperatingOutcome -Id 'O2' -Name 'Hybrid Network' `
    -TaaSTrucks ([decimal[]]@(250,450,500,500,500,500,500,500,500,500)) `
    -DaaSTrucks ([decimal[]]@(141,565,2118,6000,8471,10824,12941,14588,15671,16501)) `
    -GrossMargin ([decimal[]]@(-0.10,0.00,0.10,0.25,0.30,0.33,0.35,0.36,0.37,0.38)) `
    -ResearchDevelopment ([decimal[]]@(670,640,610,560,530,510,490,470,450,430)) `
    -SellingGeneralAdministrative ([decimal[]]@(200,215,240,270,300,320,330,330,325,320)) `
    -StockCompensation ([decimal[]]@(210,210,200,190,180,170,160,150,140,130)) `
    -DepreciationAmortization ([decimal[]]@(38,55,75,95,105,110,110,105,95,95)) `
    -CapitalExpenditures ([decimal[]]@(130,150,160,150,140,130,120,120,125,130)) `
    -NetWorkingCapital ([decimal[]]@(-50,-15,13,59,100,125,147.5,165,176.5,185.325)) `
    -OtherReinvestment ([decimal[]]@(0,0,0,0,0,0,0,0,0,0))

$O3 = New-OperatingOutcome -Id 'O3' -Name 'Route-Limited Niche' `
    -TaaSTrucks ([decimal[]]@(100,200,350,500,500,500,500,500,500,500)) `
    -DaaSTrucks ([decimal[]]@(24,47,94,500,847,1129,1365,1529,1653,1757)) `
    -GrossMargin ([decimal[]]@(-0.50,-0.20,0.00,0.15,0.22,0.27,0.30,0.32,0.33,0.34)) `
    -ResearchDevelopment ([decimal[]]@(650,500,400,300,230,190,160,140,125,115)) `
    -SellingGeneralAdministrative ([decimal[]]@(180,160,145,125,105,90,80,72,68,65)) `
    -StockCompensation ([decimal[]]@(210,190,170,150,130,115,100,90,80,75)) `
    -DepreciationAmortization ([decimal[]]@(32,35,38,42,42,40,38,36,34,32)) `
    -CapitalExpenditures ([decimal[]]@(60,55,50,45,45,44,43,42,41,40)) `
    -NetWorkingCapital ([decimal[]]@(-60,-45,-20,15.3125,19,22,24.5,26.25,27.5625,28.665)) `
    -OtherReinvestment ([decimal[]]@(0,0,0,0,0,0,0,0,0,0))

function New-FundingExitOutcome {
    $taas = [decimal[]]@(50,25)
    $daas = [decimal[]]@(0,0)
    $gm = [decimal[]]@(-0.75,-1.00)
    $rnd = [decimal[]]@(600,300)
    $sga = [decimal[]]@(180,120)
    $sbc = [decimal[]]@(210,120)
    $da = [decimal[]]@(28,20)
    $capex = [decimal[]]@(30,10)
    $nwc = [decimal[]]@(-60,0)
    $rows = @()
    $nol = $OpeningFederalNOL
    $priorNwc = $OpeningNWC
    $productive = $OpeningProductiveAssets
    for ($i=0; $i -lt 2; $i++) {
        $taasRevenue = $taas[$i]*$TaaSRevenuePerTruck
        $daasRevenue = $daas[$i]*$DaaSRevenuePerTruck
        $revenue = $taasRevenue+$daasRevenue
        $gp = $revenue*$gm[$i]
        $opIncome = $gp-$rnd[$i]-$sga[$i]
        $taxResult = Get-TaxResult -PretaxIncome $opIncome -OpeningNol $nol
        $ni = $opIncome-$taxResult.Tax
        $wcInv = $nwc[$i]-$priorNwc
        $netInv = $capex[$i]-$da[$i]+$wcInv
        $nb = $LeverageShare*$netInv
        $ocf = $ni+$da[$i]-$capex[$i]-$wcInv+$nb
        $productive = $productive+$capex[$i]-$da[$i]
        $ic = $OperatingLiquidity+$nwc[$i]+$productive
        $df=Get-DiscountFactor -Rate $Hurdle -Period ($i+1)
        $rows += [pscustomobject]@{ Period=$i+1; EndDate=$PeriodEnds[$i]; TaaSTrucks=$taas[$i]; DaaSTrucks=$daas[$i];
            TaaSRevenue=$taasRevenue; DaaSRevenue=$daasRevenue; Revenue=$revenue; GrossMargin=$gm[$i]; GrossProfit=$gp;
            CostOfRevenue=$revenue-$gp; ResearchDevelopment=$rnd[$i]; SellingGeneralAdministrative=$sga[$i];
            StockCompensation=$sbc[$i]; OperatingIncome=$opIncome; InterestExpense=[decimal]0; OtherIncome=[decimal]0;
            PretaxIncome=$opIncome; Tax=$taxResult.Tax; NetIncome=$ni; NolEnd=$taxResult.EndingNol;
            DepreciationAmortization=$da[$i]; CapitalExpenditures=$capex[$i]; NetWorkingCapital=$nwc[$i];
            WorkingCapitalInvestment=$wcInv; OtherReinvestment=[decimal]0; NetInvestment=$netInv; NetBorrowing=$nb;
            OwnerCashFlow=$ocf; OwnerFunding=$(if($ocf-lt 0){-$ocf}else{[decimal]0}); OperatingLiquidity=$OperatingLiquidity;
            ProductiveAssets=$productive; InvestedCapital=$ic; Debt=[decimal]0; OwnerCapital=$ic; DiscountFactor=$df;
            PVOwnerCashFlow=$ocf*$df }
        $nol=$taxResult.EndingNol
        $priorNwc=$nwc[$i]
    }
    # Recovery judgment: 10% of $617m acquired technology + 40% of $218m other productive assets
    # + $17m restricted cash - $100m priority/wind-down claims.
    $ipRecovery=[decimal]61.7
    $otherAssetRecovery=[decimal]87.2
    $restrictedCashRecovery=[decimal]17
    $priorityAndWindDown=[decimal]100
    $commonRecovery=$ipRecovery+$otherAssetRecovery+$restrictedCashRecovery-$priorityAndWindDown
    $pvForecast=($rows|Measure-Object -Property PVOwnerCashFlow -Sum).Sum
    $pvRecovery=$commonRecovery*(Get-DiscountFactor -Rate $Hurdle -Period 2)
    $unflooredValue=$pvForecast+$pvRecovery+$ExcessAssets
    $unflooredPerShare=$unflooredValue/$Shares
    $perShare=if($unflooredPerShare-lt 0){[decimal]0}else{$unflooredPerShare}
    return [pscustomobject]@{Id='O4';Name='Funding Exit';Rows=$rows;Probability=$Probabilities.O4;
        Recovery=[pscustomobject]@{IP=$ipRecovery;OtherProductiveAssets=$otherAssetRecovery;RestrictedCash=$restrictedCashRecovery;
            PriorityAndWindDown=$priorityAndWindDown;CommonRecovery=$commonRecovery;PVRecovery=$pvRecovery};
        PVForecast=$pvForecast;UnflooredEquityValue=$unflooredValue;UnflooredPerShare=$unflooredPerShare;
        PerShare=$perShare;NetBorrowingZeroPerShare=$perShare}
}

$O4 = New-FundingExitOutcome
$Outcomes = @($O1,$O2,$O3,$O4)

$O1 | Add-Member -NotePropertyName RateMinus100bp -NotePropertyValue (Get-ValueAtRate -Outcome $O1 -Rate ($Hurdle-[decimal]0.01))
$O1 | Add-Member -NotePropertyName RatePlus100bp -NotePropertyValue (Get-ValueAtRate -Outcome $O1 -Rate ($Hurdle+[decimal]0.01))
$O2 | Add-Member -NotePropertyName RateMinus100bp -NotePropertyValue (Get-ValueAtRate -Outcome $O2 -Rate ($Hurdle-[decimal]0.01))
$O2 | Add-Member -NotePropertyName RatePlus100bp -NotePropertyValue (Get-ValueAtRate -Outcome $O2 -Rate ($Hurdle+[decimal]0.01))
$O3 | Add-Member -NotePropertyName RateMinus100bp -NotePropertyValue (Get-ValueAtRate -Outcome $O3 -Rate ($Hurdle-[decimal]0.01))
$O3 | Add-Member -NotePropertyName RatePlus100bp -NotePropertyValue (Get-ValueAtRate -Outcome $O3 -Rate ($Hurdle+[decimal]0.01))
$O1 | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue (Get-PreFadeValue -Outcome $O1)
$O2 | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue (Get-PreFadeValue -Outcome $O2)
$O3 | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue (Get-PreFadeValue -Outcome $O3)

function Get-ExitValueAtRate {
    param($Outcome,[decimal]$Rate)
    $pv=[decimal]0
    foreach($row in $Outcome.Rows){$pv += $row.OwnerCashFlow*(Get-DiscountFactor -Rate $Rate -Period $row.Period)}
    $pv += $Outcome.Recovery.CommonRecovery*(Get-DiscountFactor -Rate $Rate -Period 2)
    $perShare=($pv+$ExcessAssets)/$Shares
    return $(if($perShare-lt 0){[decimal]0}else{$perShare})
}
$O4 | Add-Member -NotePropertyName RateMinus100bp -NotePropertyValue (Get-ExitValueAtRate -Outcome $O4 -Rate ($Hurdle-[decimal]0.01))
$O4 | Add-Member -NotePropertyName RatePlus100bp -NotePropertyValue (Get-ExitValueAtRate -Outcome $O4 -Rate ($Hurdle+[decimal]0.01))
$O4 | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue ([decimal]0)

$ProbabilitySum=($Probabilities.Values|Measure-Object -Sum).Sum
$ProbabilityDifference=$ProbabilitySum-[decimal]1
if($ProbabilityDifference-lt 0){$ProbabilityDifference=-$ProbabilityDifference}
if($ProbabilityDifference-gt [decimal]0.000000001){throw 'Probabilities do not sum to one.'}
$WeightedValue=[decimal]0
foreach($outcome in $Outcomes){$WeightedValue += $outcome.Probability*$outcome.PerShare}

$Q4RevenueGuidance=[decimal]9-[decimal]6
$RemainingQ4Days=[decimal]49
$Q4Days=[decimal]92
$Days2027ThroughValuationAnniversary=[decimal]316
$Days2027=[decimal]365
$Period1RevenueTargetBenchmark=$Q4RevenueGuidance*$RemainingQ4Days/$Q4Days+[decimal]200*$Days2027ThroughValuationAnniversary/$Days2027
$LatestQuarterAnnualized=[pscustomobject]@{Revenue=[decimal]12;GrossMargin=[decimal]-5/[decimal]3;
    CapitalExpenditures=[decimal]144;DepreciationAmortization=[decimal]24;Tax=[decimal]0}

Write-Output "KNOWN_TEST=$KnownTest"
Write-Output "RATE Treasury=$Treasury10Y ERP=$ImpliedERP Hurdle=$Hurdle"
Write-Output "CAPITAL Debt=$OpeningDebt InvestedCapital=$OpeningInvestedCapital L=$LeverageShare OpeningNWC=$OpeningNWC OpeningProductiveAssets=$OpeningProductiveAssets"
Write-Output "P1_GUIDANCE_REVENUE_BENCHMARK=$Period1RevenueTargetBenchmark Q3_ANNUALIZED_REVENUE=$($LatestQuarterAnnualized.Revenue) Q3_ANNUALIZED_GM=$($LatestQuarterAnnualized.GrossMargin) Q3_ANNUALIZED_CAPEX=$($LatestQuarterAnnualized.CapitalExpenditures) Q3_ANNUALIZED_DA=$($LatestQuarterAnnualized.DepreciationAmortization)"
Write-Output "PROBABILITY_SUM=$ProbabilitySum WEIGHTED_PER_SHARE=$WeightedValue"

foreach($outcome in $Outcomes){
    Write-Output "`nOUTCOME $($outcome.Id) $($outcome.Name)"
    $outcome.Rows | Select-Object Period,EndDate,TaaSTrucks,DaaSTrucks,TaaSRevenue,DaaSRevenue,Revenue,Growth,GrossMargin,GrossProfit,CostOfRevenue,ResearchDevelopment,SellingGeneralAdministrative,StockCompensation,OperatingIncome,InterestExpense,Tax,NetIncome,DepreciationAmortization,CapitalExpenditures,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,OwnerFunding,NetWorkingCapital,ProductiveAssets,InvestedCapital,Debt,DiscountFactor,PVOwnerCashFlow | Format-Table -AutoSize | Out-String -Width 500 | Write-Output
    if($outcome.Id-ne 'O4'){
        Write-Output ("TERMINAL Revenue={0} GM={1} OpMargin={2} NI={3} DA={4} Capex={5} NWC={6} WCInv={7} NetInv={8} NB={9} OCF={10} ReinvRate={11} RONIC={12} TerminalIC={13} BSIncrementalReturn={14} TV={15} PVTV={16}" -f $outcome.Terminal.Revenue,$outcome.Terminal.GrossMargin,$outcome.Terminal.OperatingMargin,$outcome.Terminal.NetIncome,$outcome.Terminal.DepreciationAmortization,$outcome.Terminal.CapitalExpenditures,$outcome.Terminal.NetWorkingCapital,$outcome.Terminal.WorkingCapitalInvestment,$outcome.Terminal.NetInvestment,$outcome.Terminal.NetBorrowing,$outcome.Terminal.OwnerCashFlow,$outcome.Terminal.ReinvestmentRate,$outcome.Terminal.ImpliedReturnNewCapital,$outcome.Terminal.InvestedCapital,$outcome.Terminal.BalanceSheetIncrementalReturn,$outcome.Terminal.TerminalValue,$outcome.Terminal.PVTerminalValue)
    }else{
        Write-Output ("RECOVERY IP={0} OtherAssets={1} RestrictedCash={2} PriorityWindDown={3} Common={4} PV={5}" -f $outcome.Recovery.IP,$outcome.Recovery.OtherProductiveAssets,$outcome.Recovery.RestrictedCash,$outcome.Recovery.PriorityAndWindDown,$outcome.Recovery.CommonRecovery,$outcome.Recovery.PVRecovery)
    }
    Write-Output ("VALUE PVForecast={0} UnflooredEquity={1} UnflooredPerShare={2} PerShare={3} NoBorrowing={4} Rate-100bp={5} Rate+100bp={6} PreFade={7}" -f $outcome.PVForecast,$outcome.UnflooredEquityValue,$outcome.UnflooredPerShare,$outcome.PerShare,$outcome.NetBorrowingZeroPerShare,$outcome.RateMinus100bp,$outcome.RatePlus100bp,$outcome.PreFadePerShare)
}
