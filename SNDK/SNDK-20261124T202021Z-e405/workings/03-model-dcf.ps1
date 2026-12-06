# SNDK model-stage scenario DCF
# Units: USD millions except per-share values and percentages.
# Valuation date: 2026-11-24. Cash flows occur at each annual period end.
# All calculations use [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal check required by the run policy.
[decimal]$known = [decimal]'1.1' + [decimal]'2.2'
if ($known -ne [decimal]'3.3') { throw 'Decimal arithmetic check failed.' }

# -----------------------------
# Global inputs
# -----------------------------
[decimal]$treasury10Y = [decimal]'0.0492'       # 2026-11-23 Treasury nominal 10-year par yield
[decimal]$equityRiskPremium = [decimal]'0.0441' # 2026-11-01 Damodaran TTM adjusted-payout ERP
[decimal]$discountRate = $treasury10Y + $equityRiskPremium
[decimal]$terminalGrowth = [decimal]'0.0300'
[decimal]$shares = [decimal]'1208'              # post-split diluted shares, millions
[decimal]$debtShare = [decimal]'0'              # no funded debt at 2026-10-02
[decimal]$interestRate = $discountRate

# Latest operating balance sheet, 2026-10-02.
[decimal]$openingOperatingCurrentAssets = [decimal]'10216' # AR + inventory + tax receivable + other current assets
[decimal]$openingOperatingCurrentLiabilities = [decimal]'6703' # all current liabilities + noncurrent contract liabilities
[decimal]$openingNWC = $openingOperatingCurrentAssets - $openingOperatingCurrentLiabilities
[decimal]$openingNetPPE = [decimal]'705'
[decimal]$openingOtherOperatingAssets = [decimal]'2452' # FV notes/investment + tax assets/receivables + other noncurrent assets
[decimal]$openingGoodwill = [decimal]'4995'
[decimal]$openingNoncurrentOperatingLiabilities = [decimal]'525' # DTL + other liabilities; held constant
[decimal]$openingDebt = [decimal]'0'

# Excess assets. Minimum operating cash is 5% of Q2 FY27 midpoint annualized revenue.
[decimal]$cash = [decimal]'5136'
[decimal]$minimumOperatingCash = [decimal]'2480' # 5% x (12,400 midpoint x 4)
[decimal]$marketableSecurityFairValue = [decimal]'2289'
[decimal]$marketableSecurityCost = [decimal]'970'
[decimal]$securityTaxRate = [decimal]'0.21'
[decimal]$securityAfterTax = $marketableSecurityCost + (($marketableSecurityFairValue - $marketableSecurityCost) * ([decimal]'1' - $securityTaxRate))

# Nanya shares are locked until April 2029. Conservatively discount the after-tax value three full periods.
[decimal]$securityDiscountFactor = [decimal]'1'
for ($i = 1; $i -le 3; $i++) { $securityDiscountFactor = $securityDiscountFactor / ([decimal]'1' + $discountRate) }
[decimal]$securityPresentValue = $securityAfterTax * $securityDiscountFactor
[decimal]$excessAssets = ($cash - $minimumOperatingCash) + $securityPresentValue

# Historical ROIC: TTM NOPAT divided by average financing-based invested capital.
[decimal]$ttmOperatingIncome = [decimal]'20993'
[decimal]$ttmTaxRate = [decimal]'0.13'
[decimal]$latestInvestedCapital = [decimal]'18134' - [decimal]'5136' - [decimal]'2289' # equity + debt - cash - investments
[decimal]$openingInvestedCapital = [decimal]'9216' + [decimal]'1849' - [decimal]'1481' # FY2025
[decimal]$averageInvestedCapital = ($latestInvestedCapital + $openingInvestedCapital) / [decimal]'2'
[decimal]$pastROIC = ($ttmOperatingIncome * ([decimal]'1' - $ttmTaxRate)) / $averageInvestedCapital

function D([string]$value) { return [decimal]$value }

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$DatacenterP1,
        [decimal]$EdgeP1,
        [decimal]$ConsumerP1,
        [decimal[]]$DatacenterGrowth,
        [decimal[]]$EdgeGrowth,
        [decimal[]]$ConsumerGrowth,
        [decimal[]]$GrossMargin,
        [decimal[]]$CoreOpExRatio,
        [decimal[]]$SBCRatio,
        [decimal[]]$TaxRate,
        [decimal[]]$DARatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$NWCRatio,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$OperatingCurrentAssetRatio,
        [bool]$HasTerminalMoat,
        [decimal]$TerminalReturnOnCapital
    )

    foreach ($series in @($DatacenterGrowth,$EdgeGrowth,$ConsumerGrowth,$GrossMargin,$CoreOpExRatio,$SBCRatio,$TaxRate,$DARatio,$CapexRatio,$NWCRatio,$OtherReinvestmentRatio,$OperatingCurrentAssetRatio)) {
        if ($series.Count -ne 10) { throw "$Id input series must have ten entries." }
    }

    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        DatacenterP1=$DatacenterP1; EdgeP1=$EdgeP1; ConsumerP1=$ConsumerP1
        DatacenterGrowth=$DatacenterGrowth; EdgeGrowth=$EdgeGrowth; ConsumerGrowth=$ConsumerGrowth
        GrossMargin=$GrossMargin; CoreOpExRatio=$CoreOpExRatio; SBCRatio=$SBCRatio
        TaxRate=$TaxRate; DARatio=$DARatio; CapexRatio=$CapexRatio; NWCRatio=$NWCRatio
        OtherReinvestmentRatio=$OtherReinvestmentRatio; OperatingCurrentAssetRatio=$OperatingCurrentAssetRatio
        HasTerminalMoat=$HasTerminalMoat; TerminalReturnOnCapital=$TerminalReturnOnCapital
    }
}

$taxPath = @((D '.143'),(D '.150'),(D '.165'),(D '.180'),(D '.190'),(D '.200'),(D '.200'),(D '.200'),(D '.200'),(D '.200'))

$scenarios = @(
    (New-Scenario -Id 'W1' -Name 'Contracted Platform' -Probability (D '.25') `
        -DatacenterP1 (D '27000') -EdgeP1 (D '23000') -ConsumerP1 (D '2000') `
        -DatacenterGrowth @((D '0'),(D '.18'),(D '.15'),(D '.12'),(D '.10'),(D '.08'),(D '.06'),(D '.05'),(D '.04'),(D '.035')) `
        -EdgeGrowth @((D '0'),(D '.08'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.0325'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.830'),(D '.790'),(D '.750'),(D '.680'),(D '.610'),(D '.550'),(D '.500'),(D '.470'),(D '.460'),(D '.450')) `
        -CoreOpExRatio @((D '.045'),(D '.050'),(D '.055'),(D '.060'),(D '.065'),(D '.070'),(D '.075'),(D '.080'),(D '.085'),(D '.090')) `
        -SBCRatio @((D '.012'),(D '.012'),(D '.0115'),(D '.011'),(D '.0105'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
        -TaxRate $taxPath `
        -DARatio @((D '.008'),(D '.009'),(D '.010'),(D '.012'),(D '.014'),(D '.016'),(D '.018'),(D '.019'),(D '.020'),(D '.020')) `
        -CapexRatio @((D '.012'),(D '.015'),(D '.018'),(D '.022'),(D '.025'),(D '.027'),(D '.027'),(D '.026'),(D '.025'),(D '.025')) `
        -NWCRatio @((D '.100'),(D '.100'),(D '.105'),(D '.110'),(D '.115'),(D '.120'),(D '.120'),(D '.120'),(D '.120'),(D '.120')) `
        -OtherReinvestmentRatio @((D '.040'),(D '.045'),(D '.045'),(D '.040'),(D '.035'),(D '.030'),(D '.025'),(D '.022'),(D '.020'),(D '.020')) `
        -OperatingCurrentAssetRatio @((D '.300'),(D '.300'),(D '.300'),(D '.300'),(D '.300'),(D '.300'),(D '.290'),(D '.290'),(D '.290'),(D '.290')) `
        -HasTerminalMoat $true -TerminalReturnOnCapital (D '.150')),

    (New-Scenario -Id 'W2' -Name 'Cycle Normalizes' -Probability (D '.45') `
        -DatacenterP1 (D '25000') -EdgeP1 (D '23000') -ConsumerP1 (D '2000') `
        -DatacenterGrowth @((D '0'),(D '.10'),(D '.05'),(D '0'),(D '.05'),(D '.06'),(D '.05'),(D '.04'),(D '.035'),(D '.03')) `
        -EdgeGrowth @((D '0'),(D '-.05'),(D '-.10'),(D '-.15'),(D '0'),(D '.03'),(D '.04'),(D '.04'),(D '.035'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '0'),(D '-.05'),(D '-.10'),(D '0'),(D '.02'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.825'),(D '.700'),(D '.500'),(D '.300'),(D '.250'),(D '.270'),(D '.280'),(D '.280'),(D '.280'),(D '.270')) `
        -CoreOpExRatio @((D '.045'),(D '.050'),(D '.060'),(D '.070'),(D '.080'),(D '.075'),(D '.070'),(D '.065'),(D '.062'),(D '.060')) `
        -SBCRatio @((D '.012'),(D '.012'),(D '.0115'),(D '.011'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
        -TaxRate $taxPath `
        -DARatio @((D '.008'),(D '.010'),(D '.012'),(D '.014'),(D '.016'),(D '.018'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
        -CapexRatio @((D '.012'),(D '.018'),(D '.022'),(D '.028'),(D '.030'),(D '.030'),(D '.028'),(D '.026'),(D '.025'),(D '.025')) `
        -NWCRatio @((D '.120'),(D '.125'),(D '.130'),(D '.140'),(D '.140'),(D '.135'),(D '.130'),(D '.125'),(D '.120'),(D '.120')) `
        -OtherReinvestmentRatio @((D '.040'),(D '.050'),(D '.050'),(D '.045'),(D '.040'),(D '.035'),(D '.030'),(D '.025'),(D '.022'),(D '.020')) `
        -OperatingCurrentAssetRatio @((D '.320'),(D '.325'),(D '.330'),(D '.340'),(D '.340'),(D '.330'),(D '.320'),(D '.310'),(D '.300'),(D '.300')) `
        -HasTerminalMoat $false -TerminalReturnOnCapital (D '0')),

    (New-Scenario -Id 'W3' -Name 'HBF Platform' -Probability (D '.10') `
        -DatacenterP1 (D '25000') -EdgeP1 (D '23000') -ConsumerP1 (D '2000') `
        -DatacenterGrowth @((D '0'),(D '.08'),(D '.18'),(D '.25'),(D '.22'),(D '.15'),(D '.10'),(D '.07'),(D '.05'),(D '.04')) `
        -EdgeGrowth @((D '0'),(D '-.03'),(D '0'),(D '.03'),(D '.04'),(D '.05'),(D '.05'),(D '.04'),(D '.035'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '0'),(D '0'),(D '.02'),(D '.02'),(D '.025'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.825'),(D '.700'),(D '.640'),(D '.600'),(D '.580'),(D '.560'),(D '.540'),(D '.530'),(D '.520'),(D '.510')) `
        -CoreOpExRatio @((D '.050'),(D '.060'),(D '.075'),(D '.085'),(D '.090'),(D '.095'),(D '.100'),(D '.100'),(D '.100'),(D '.100')) `
        -SBCRatio @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.014'),(D '.013'),(D '.012'),(D '.011'),(D '.010'),(D '.010')) `
        -TaxRate $taxPath `
        -DARatio @((D '.008'),(D '.010'),(D '.012'),(D '.015'),(D '.018'),(D '.020'),(D '.022'),(D '.023'),(D '.024'),(D '.025')) `
        -CapexRatio @((D '.015'),(D '.022'),(D '.030'),(D '.040'),(D '.050'),(D '.050'),(D '.045'),(D '.040'),(D '.035'),(D '.030')) `
        -NWCRatio @((D '.120'),(D '.125'),(D '.130'),(D '.130'),(D '.125'),(D '.120'),(D '.115'),(D '.110'),(D '.105'),(D '.100')) `
        -OtherReinvestmentRatio @((D '.050'),(D '.060'),(D '.070'),(D '.070'),(D '.060'),(D '.050'),(D '.040'),(D '.035'),(D '.030'),(D '.025')) `
        -OperatingCurrentAssetRatio @((D '.320'),(D '.320'),(D '.320'),(D '.310'),(D '.300'),(D '.300'),(D '.290'),(D '.290'),(D '.280'),(D '.280')) `
        -HasTerminalMoat $true -TerminalReturnOnCapital (D '.150')),

    (New-Scenario -Id 'W4' -Name 'Moat Erosion' -Probability (D '.15') `
        -DatacenterP1 (D '17000') -EdgeP1 (D '21000') -ConsumerP1 (D '2000') `
        -DatacenterGrowth @((D '0'),(D '-.25'),(D '-.20'),(D '-.05'),(D '.02'),(D '.04'),(D '.05'),(D '.04'),(D '.035'),(D '.03')) `
        -EdgeGrowth @((D '0'),(D '-.20'),(D '-.15'),(D '-.05'),(D '.02'),(D '.03'),(D '.04'),(D '.04'),(D '.035'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '-.10'),(D '-.10'),(D '-.05'),(D '0'),(D '.02'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.600'),(D '.350'),(D '.150'),(D '.120'),(D '.180'),(D '.200'),(D '.210'),(D '.200'),(D '.195'),(D '.190')) `
        -CoreOpExRatio @((D '.070'),(D '.100'),(D '.130'),(D '.120'),(D '.105'),(D '.100'),(D '.100'),(D '.105'),(D '.100'),(D '.100')) `
        -SBCRatio @((D '.014'),(D '.015'),(D '.015'),(D '.012'),(D '.011'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
        -TaxRate $taxPath `
        -DARatio @((D '.008'),(D '.012'),(D '.018'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
        -CapexRatio @((D '.010'),(D '.015'),(D '.020'),(D '.018'),(D '.020'),(D '.022'),(D '.023'),(D '.024'),(D '.025'),(D '.025')) `
        -NWCRatio @((D '.140'),(D '.200'),(D '.260'),(D '.280'),(D '.250'),(D '.220'),(D '.200'),(D '.180'),(D '.160'),(D '.150')) `
        -OtherReinvestmentRatio @((D '.040'),(D '.060'),(D '.060'),(D '.050'),(D '.040'),(D '.035'),(D '.030'),(D '.025'),(D '.020'),(D '.020')) `
        -OperatingCurrentAssetRatio @((D '.350'),(D '.370'),(D '.400'),(D '.420'),(D '.400'),(D '.380'),(D '.360'),(D '.350'),(D '.340'),(D '.340')) `
        -HasTerminalMoat $false -TerminalReturnOnCapital (D '0'))
)

function Get-ScenarioValue {
    param(
        $Scenario,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$datacenter = $Scenario.DatacenterP1
    [decimal]$edge = $Scenario.EdgeP1
    [decimal]$consumer = $Scenario.ConsumerP1
    [decimal]$priorNWC = $openingNWC
    [decimal]$netPPE = $openingNetPPE
    [decimal]$otherOperatingAssets = $openingOtherOperatingAssets
    [decimal]$debt = $openingDebt
    [decimal]$nol = [decimal]'0'
    [decimal]$discountFactor = [decimal]'1'
    [decimal]$pvCashFlows = [decimal]'0'
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [int]$index = $period - 1
        if ($period -gt 1) {
            $datacenter = $datacenter * ([decimal]'1' + $Scenario.DatacenterGrowth[$index])
            $edge = $edge * ([decimal]'1' + $Scenario.EdgeGrowth[$index])
            $consumer = $consumer * ([decimal]'1' + $Scenario.ConsumerGrowth[$index])
        }
        [decimal]$revenue = $datacenter + $edge + $consumer

        [decimal]$grossMargin = $Scenario.GrossMargin[$index]
        [decimal]$coreOpExRatio = $Scenario.CoreOpExRatio[$index]
        [decimal]$sbcRatio = $Scenario.SBCRatio[$index]
        [decimal]$operatingMargin = $grossMargin - $coreOpExRatio - $sbcRatio
        [decimal]$daRatio = $Scenario.DARatio[$index]
        [decimal]$capexRatio = $Scenario.CapexRatio[$index]
        [decimal]$nwcRatio = $Scenario.NWCRatio[$index]

        # Period 3 is the last pre-fade year for the requested ratio sensitivity.
        if ($HoldPreFadeRatios -and $period -gt 3) {
            [decimal]$preFadeOperatingMargin = $Scenario.GrossMargin[2] - $Scenario.CoreOpExRatio[2] - $Scenario.SBCRatio[2]
            $operatingMargin = $preFadeOperatingMargin
            $daRatio = $Scenario.DARatio[2]
            $capexRatio = $Scenario.CapexRatio[2]
            $nwcRatio = $Scenario.NWCRatio[2]
        }

        [decimal]$grossProfit = $revenue * $grossMargin
        [decimal]$coreOpEx = $revenue * $coreOpExRatio
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$openingDebtForInterest = $debt
        [decimal]$interestExpense = $openingDebtForInterest * $interestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense

        [decimal]$taxableIncome = [decimal]'0'
        [decimal]$nolUsed = [decimal]'0'
        [decimal]$taxExpense = [decimal]'0'
        if ($pretaxIncome -lt [decimal]'0') {
            $nol += -$pretaxIncome
        } else {
            $nolUsed = if ($nol -lt $pretaxIncome) { $nol } else { $pretaxIncome }
            $nol -= $nolUsed
            $taxableIncome = $pretaxIncome - $nolUsed
            $taxExpense = $taxableIncome * $Scenario.TaxRate[$index]
        }
        [decimal]$netIncome = $pretaxIncome - $taxExpense

        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $nwc - $priorNWC
        [decimal]$otherReinvestment = $revenue * $Scenario.OtherReinvestmentRatio[$index]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = [decimal]'0'
        if (-not $NoNewBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        # Operating balance sheet. Owner capital is the balancing financing account.
        [decimal]$operatingCurrentAssets = $revenue * $Scenario.OperatingCurrentAssetRatio[$index]
        [decimal]$operatingCurrentLiabilities = $operatingCurrentAssets - $nwc
        $netPPE += $capex - $da
        $otherOperatingAssets += $otherReinvestment
        [decimal]$operatingAssets = $operatingCurrentAssets + $netPPE + $otherOperatingAssets + $openingGoodwill
        [decimal]$operatingLiabilities = $operatingCurrentLiabilities + $openingNoncurrentOperatingLiabilities
        [decimal]$ownerCapital = $operatingAssets - $operatingLiabilities - $debt
        [decimal]$balanceCheck = $operatingAssets - ($operatingLiabilities + $debt + $ownerCapital)
        if ($balanceCheck -ne [decimal]'0') { throw "$($Scenario.Id) P$period balance sheet does not balance." }

        $discountFactor = $discountFactor / ([decimal]'1' + $Rate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period=$period; Date=(Get-Date '2026-11-24').AddYears($period).ToString('yyyy-MM-dd')
            Datacenter=$datacenter; Edge=$edge; Consumer=$consumer; Revenue=$revenue
            GrossProfit=$grossProfit; CoreOpEx=$coreOpEx; SBC=$sbc; OperatingIncome=$operatingIncome
            InterestExpense=$interestExpense; PretaxIncome=$pretaxIncome; TaxExpense=$taxExpense
            NOLUsed=$nolUsed; NOLCarryforward=$nol; NetIncome=$netIncome
            DA=$da; Capex=$capex; NWC=$nwc; WCInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PVOwnerCashFlow=$pvOwnerCashFlow
            OperatingCurrentAssets=$operatingCurrentAssets; OperatingCurrentLiabilities=$operatingCurrentLiabilities
            NetPPE=$netPPE; OtherOperatingAssets=$otherOperatingAssets; Goodwill=$openingGoodwill
            NoncurrentOperatingLiabilities=$openingNoncurrentOperatingLiabilities
            Debt=$debt; OwnerCapital=$ownerCapital; BalanceCheck=$balanceCheck
            OperatingMargin=$operatingMargin; GrossMargin=$grossMargin; DARatio=$daRatio
            CapexRatio=$capexRatio; NWCRatio=$nwcRatio
        }

        $priorNWC = $nwc
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]'1' + $terminalGrowth)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $last.OperatingMargin
    [decimal]$terminalNOPAT = $terminalOperatingIncome * ([decimal]'1' - $Scenario.TaxRate[9])
    [decimal]$terminalNetIncome = $terminalNOPAT # no debt and no excess-asset income
    [decimal]$returnOnNewCapital = if ($Scenario.HasTerminalMoat) { $Scenario.TerminalReturnOnCapital } else { $Rate }
    [decimal]$terminalReinvestmentShare = $terminalGrowth / $returnOnNewCapital
    [decimal]$terminalNetInvestment = $terminalReinvestmentShare * $terminalNOPAT
    [decimal]$terminalBorrowing = if ($NoNewBorrowing) { [decimal]'0' } else { $debtShare * $terminalNetInvestment }
    [decimal]$terminalOwnerCashFlow = $terminalNetIncome - $terminalNetInvestment + $terminalBorrowing
    if ($Rate -le $terminalGrowth) { throw 'Discount rate must exceed terminal growth.' }
    [decimal]$terminalValue = $terminalOwnerCashFlow / ($Rate - $terminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $rows[-1].DiscountFactor
    [decimal]$enterpriseOwnerValue = $pvCashFlows + $pvTerminalValue
    [decimal]$equityValue = $enterpriseOwnerValue + $excessAssets
    [decimal]$perShare = $equityValue / $shares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; Rate=$Rate; ReturnOnNewCapital=$returnOnNewCapital
        TerminalReinvestmentShare=$terminalReinvestmentShare; TerminalNOPAT=$terminalNOPAT
        TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCashFlow=$terminalOwnerCashFlow
        TerminalValue=$terminalValue; PVExplicit=$pvCashFlows; PVTerminal=$pvTerminalValue
        EnterpriseOwnerValue=$enterpriseOwnerValue; ExcessAssets=$excessAssets
        EquityValue=$equityValue; PerShare=$perShare
    }
}

$results = @()
foreach ($scenario in $scenarios) {
    $base = Get-ScenarioValue -Scenario $scenario -Rate $discountRate
    $minus = Get-ScenarioValue -Scenario $scenario -Rate ($discountRate - (D '.01'))
    $plus = Get-ScenarioValue -Scenario $scenario -Rate ($discountRate + (D '.01'))
    $noBorrowing = Get-ScenarioValue -Scenario $scenario -Rate $discountRate -NoNewBorrowing $true
    $preFade = Get-ScenarioValue -Scenario $scenario -Rate $discountRate -HoldPreFadeRatios $true
    $results += [pscustomobject]@{ Scenario=$scenario; Base=$base; Minus=$minus; Plus=$plus; NoBorrowing=$noBorrowing; PreFade=$preFade }
}

# Distress recovery waterfall (W5); all haircuts and incremental claims are explicit judgments.
[decimal]$w5Cash = $cash
[decimal]$w5Security = $securityPresentValue
[decimal]$w5ARRecovery = [decimal]'6585' * (D '.50')
[decimal]$w5InventoryRecovery = [decimal]'3016' * (D '.25')
[decimal]$w5OtherAssetRecovery = ([decimal]'705' + [decimal]'827' + [decimal]'1370' + [decimal]'296') * (D '.30')
[decimal]$w5RealizableAssets = $w5Cash + $w5Security + $w5ARRecovery + $w5InventoryRecovery + $w5OtherAssetRecovery
[decimal]$w5BookLiabilities = [decimal]'7659'
[decimal]$w5IncrementalClaims = [decimal]'13066' * (D '.50')
[decimal]$w5AdminCosts = $w5RealizableAssets * (D '.05')
[decimal]$w5UnflooredEquity = $w5RealizableAssets - $w5BookLiabilities - $w5IncrementalClaims - $w5AdminCosts
[decimal]$w5FlooredEquity = if ($w5UnflooredEquity -gt [decimal]'0') { $w5UnflooredEquity } else { [decimal]'0' }
[decimal]$w5UnflooredPerShare = $w5UnflooredEquity / $shares
[decimal]$w5PerShare = $w5FlooredEquity / $shares

[decimal]$probabilityTotal = [decimal]'0'
[decimal]$weightedPerShare = [decimal]'0'
foreach ($result in $results) {
    $probabilityTotal += $result.Scenario.Probability
    $weightedPerShare += $result.Scenario.Probability * $result.Base.PerShare
}
$probabilityTotal += (D '.05')
$weightedPerShare += (D '.05') * $w5PerShare
if ($probabilityTotal -ne [decimal]'1') { throw "Probabilities sum to $probabilityTotal, not 1." }

# -----------------------------
# Output
# -----------------------------
Write-Output 'Decimal test: 1.1 + 2.2 = 3.3 (passed)'
Write-Output ('CONSTANTS | Treasury={0:P2} | ERP={1:P2} | r={2:P2} | g={3:P2} | shares={4:N0} | L={5:P2} | excess assets={6:N1} | past ROIC={7:P1}' -f $treasury10Y,$equityRiskPremium,$discountRate,$terminalGrowth,$shares,$debtShare,$excessAssets,$pastROIC)
Write-Output ('EXCESS_ASSETS | excess cash={0:N1} | Nanya after-tax={1:N1} | Nanya PV after 3-period lock discount={2:N1} | total={3:N1}' -f ($cash-$minimumOperatingCash),$securityAfterTax,$securityPresentValue,$excessAssets)

foreach ($result in $results) {
    Write-Output ''
    Write-Output ("SCENARIO | {0} | {1}" -f $result.Scenario.Id,$result.Scenario.Name)
    Write-Output 'INCOME_AND_CASH_FLOW | P | Date | DC | Edge | Consumer | Revenue | Gross profit | Core OpEx | SBC | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | DF | PV OCF'
    foreach ($row in $result.Base.Rows) {
        Write-Output ('ROW | {0} | {1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1} | {19:N6} | {20:N1}' -f $row.Period,$row.Date,$row.Datacenter,$row.Edge,$row.Consumer,$row.Revenue,$row.GrossProfit,$row.CoreOpEx,$row.SBC,$row.OperatingIncome,$row.InterestExpense,$row.TaxExpense,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PVOwnerCashFlow)
    }
    Write-Output 'BALANCE_SHEET | P | Operating current assets | Operating current liabilities | NWC | Net PPE | Other operating assets | Goodwill | Noncurrent operating liabilities | Debt | Owner capital | Balance check'
    foreach ($row in $result.Base.Rows) {
        Write-Output ('BS | {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1}' -f $row.Period,$row.OperatingCurrentAssets,$row.OperatingCurrentLiabilities,$row.NWC,$row.NetPPE,$row.OtherOperatingAssets,$row.Goodwill,$row.NoncurrentOperatingLiabilities,$row.Debt,$row.OwnerCapital,$row.BalanceCheck)
    }
    Write-Output ('VALUE | PV explicit={0:N1} | PV terminal={1:N1} | excess assets={2:N1} | equity={3:N1} | per share={4:N2} | terminal R={5:P2} | terminal reinvestment/NOPAT={6:P2}' -f $result.Base.PVExplicit,$result.Base.PVTerminal,$result.Base.ExcessAssets,$result.Base.EquityValue,$result.Base.PerShare,$result.Base.ReturnOnNewCapital,$result.Base.TerminalReinvestmentShare)
    Write-Output ('TERMINAL | P11 NOPAT={0:N1} | net investment={1:N1} | owner cash flow={2:N1} | terminal value={3:N1}' -f $result.Base.TerminalNOPAT,$result.Base.TerminalNetInvestment,$result.Base.TerminalOwnerCashFlow,$result.Base.TerminalValue)
    Write-Output ('SENSITIVITY | r-100bp={0:N2} | r+100bp={1:N2} | no new borrowing={2:N2} | P3 ratios held={3:N2}' -f $result.Minus.PerShare,$result.Plus.PerShare,$result.NoBorrowing.PerShare,$result.PreFade.PerShare)
}

Write-Output ''
Write-Output ('W5_RECOVERY | cash={0:N1} | Nanya PV={1:N1} | AR recovery={2:N1} | inventory recovery={3:N1} | other recovery={4:N1} | realizable assets={5:N1} | book liabilities={6:N1} | incremental claims={7:N1} | admin={8:N1} | unfloored equity={9:N1} | unfloored/share={10:N2} | floored/share={11:N2}' -f $w5Cash,$w5Security,$w5ARRecovery,$w5InventoryRecovery,$w5OtherAssetRecovery,$w5RealizableAssets,$w5BookLiabilities,$w5IncrementalClaims,$w5AdminCosts,$w5UnflooredEquity,$w5UnflooredPerShare,$w5PerShare)
Write-Output ('WEIGHTED | probability total={0:P0} | probability-weighted per share={1:N2}' -f $probabilityTotal,$weightedPerShare)
