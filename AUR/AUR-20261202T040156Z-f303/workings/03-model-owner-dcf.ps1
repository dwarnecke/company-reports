$ErrorActionPreference = 'Stop'

# Nominal USD millions except prices per mile, miles per truck (thousands), and shares (millions).
$valuationDate = [datetime]'2026-12-01'
$treasury10 = [decimal]'0.0506'
$equityRiskPremium = [decimal]'0.0462'
$terminalGrowth = [decimal]'0.03'
$factoryReturn = [decimal]'0.12'
$shares = [decimal]'2206.447857'
$minimumCash = [decimal]100
$federalRate = [decimal]'.21'
$effectiveStateRate = [decimal]'.03'
$annualFederalNolLimit = [decimal]'.80'
$federalCreditLimit = [decimal]'.75'
$historicalFederalNol = [decimal]2688
$historicalFederalCredit = [decimal]248
$usableOpeningNolFraction = [decimal]'.80'
$usableOpeningCreditFraction = [decimal]'.65'
$periodBeforeFade = 8
$physicalDaInCostOfRevenue = [decimal]'.60'
$grossOperatingReceivableRatio = [decimal]'.12'

# Filed September 2026 balance sheet. Restricted cash is included in the two other-asset lines.
$september = @{ Cash = 141D; Investments = 893D; CurrentAssets = 31D; CurrentRestricted = 4D; CurrentLiability = 100D; Plant = 189D; LeaseAsset = 81D; LeaseLiability = 80D; Intangible = 617D; OtherAssets = 55D; LongRestricted = 13D; OtherLiability = 8D; Debt = 0D }
$priorSeptember = @{ Assets = 2510D; Cash = 87D; Investments = 1517D; Restricted = 15D; Liabilities = 219D; Derivative = 36D }
$trailingEbit = -1005D

# Q4 bridge. Management targets $9m FY26 revenue, $250m Q4 operating and investing cash use.
# Cash withholding mirrors Q3; capex anchors to the July FY26 plan less actual nine-month capex.
$q4 = @{ Revenue = 3D; Cost = 9D; RandD = 212D; Sga = 48D; TangibleDa = 7D; Capex = 58D; Sbc = 55D; CashUse = 250D; AwardWithholding = 23D; Atm = 0D; Days = 92D; DaysBeforeValuation = 62D; NextCalendarDaysInP1 = 335D; NextCalendarTotalDays = 365D }

# Distress cash use is from the valuation date to the assumed December 2027 resolution.
$distress = @{ Probability = .25D; Years = 1; OperatingAndCapexUse = 785D; PlantRealization = 65D; TechnologyRealization = 25D; OtherCollections = 12D; WorkingClaims = 100D; LeaseSettlement = 55D; OtherClaims = 8D; WindDown = 25D }

# Each array runs from 2027 through 2036. In P1 only, the 2027 inputs describe a full calendar
# year and are prorated before adding the remaining December 2026 cash and income flows.
# Per-mile cost excludes D&A but includes all cash-equivalent fleet/support costs in that stream.
# Fixed opex includes forecast SBC. The SBC amounts are memo disclosures and never added back.
$scenarios = @(
    @{
        Id = 'A'; Name = 'Factory Standard'; Probability = .20D; Durable = $true; Impairment = 0D; PlantImpairment = 0D
        TTrucks = [decimal[]]@(375,500,500,500,500,450,400,350,300,300)
        TMiles = [decimal[]]@(177,190,200,210,215,218,220,220,220,220)
        TFee = [decimal[]]@(2D,2.02D,2.06D,2.10D,2.13D,2.16D,2.19D,2.22D,2.25D,2.28D)
        TCost = [decimal[]]@(2.55D,1.96D,1.77D,1.67D,1.66D,1.68D,1.71D,1.74D,1.76D,1.79D)
        DTrucks = [decimal[]]@(225,2100,6100,14000,24000,39000,55000,64000,69000,72000)
        DMiles = [decimal[]]@(175,190,205,215,220,225,230,233,234,235)
        DFee = [decimal[]]@(.85D,.85D,.85D,.85D,.85D,.85D,.85D,.85D,.85D,.85D)
        DCost = [decimal[]]@(.70D,.54D,.44D,.38D,.35D,.34D,.337D,.337D,.353D,.36D)
        RandD = [decimal[]]@(850,880,935,980,1060,1420,1800,2060,2340,2600)
        Sga = [decimal[]]@(195,215,250,300,360,550,760,930,1130,1350)
        Sbc = [decimal[]]@(220,230,255,280,330,420,520,620,700,775)
        TangibleDa = [decimal[]]@(25,47,75,95,115,135,150,165,175,185)
        IntangibleDa = [decimal[]]@(2,8,22,48,85,105,116,116,115,0)
        Capex = [decimal[]]@(210,224,255,260,240,235,238,240,240,240)
        NwcRatio = [decimal[]]@(.10D,.08D,.07D,.06D,.055D,.05D,.05D,.05D,.05D,.05D)
        AccrualOffset = [decimal[]]@(80,65,50,40,25,12,0,0,0,0)
    }
    @{
        Id = 'B'; Name = 'Competitive Licensing'; Probability = .35D; Durable = $false; Impairment = 0D; PlantImpairment = 0D
        TTrucks = [decimal[]]@(270,375,440,460,450,400,350,350,300,300)
        TMiles = [decimal[]]@(161,170,180,190,195,195,200,200,200,200)
        TFee = [decimal[]]@(2D,2.02D,2.06D,2.10D,2.13D,2.16D,2.19D,2.22D,2.25D,2.28D)
        TCost = [decimal[]]@(2.65D,2.15D,1.95D,1.87D,1.84D,1.87D,1.92D,1.96D,2D,2.04D)
        DTrucks = [decimal[]]@(110,400,1800,4100,8000,12800,19100,25100,28700,30000)
        DMiles = [decimal[]]@(155,164,174,180,185,190,195,200,204,205)
        DFee = [decimal[]]@(.75D,.74D,.73D,.715D,.70D,.69D,.675D,.66D,.65D,.65D)
        DCost = [decimal[]]@(.73D,.61D,.52D,.46D,.41D,.39D,.36D,.34D,.355D,.37D)
        RandD = [decimal[]]@(835,820,790,700,575,635,735,760,820,850)
        Sga = [decimal[]]@(185,178,165,155,150,200,300,300,440,470)
        Sbc = [decimal[]]@(210,205,195,165,145,165,185,210,225,240)
        TangibleDa = [decimal[]]@(22,36,49,60,68,73,78,83,87,90)
        IntangibleDa = [decimal[]]@(2,8,22,55,85,100,115,115,115,0)
        Capex = [decimal[]]@(155,143,130,125,122,119,118,111,110,110)
        NwcRatio = [decimal[]]@(.11D,.09D,.08D,.07D,.065D,.060D,.055D,.055D,.055D,.055D)
        AccrualOffset = [decimal[]]@(85,70,50,34,20,8,0,0,0,0)
    }
    @{
        Id = 'C'; Name = 'Regional Carrier'; Probability = .20D; Durable = $false; Impairment = 500D; PlantImpairment = 70D
        TTrucks = [decimal[]]@(130,225,300,365,400,430,455,475,495,500)
        TMiles = [decimal[]]@(150,158,165,171,175,176,179,181,184,185)
        TFee = [decimal[]]@(2.10D,2.13D,2.17D,2.21D,2.25D,2.30D,2.35D,2.40D,2.45D,2.50D)
        TCost = [decimal[]]@(2.80D,2.10D,1.73D,1.55D,1.53D,1.54D,1.56D,1.51D,1.62D,1.72D)
        DTrucks = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        DMiles = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        DFee = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        DCost = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        RandD = [decimal[]]@(625,240,54,21,16,14,12,12,12,12)
        Sga = [decimal[]]@(160,70,32,21,17,15,14,14,14,14)
        Sbc = [decimal[]]@(155,75,22,8,5,4,4,4,4,4)
        TangibleDa = [decimal[]]@(17,23,26,27,28,29,30,31,32,33)
        IntangibleDa = [decimal[]]@(5,8,11,13,15,16,17,17,15,0)
        Capex = [decimal[]]@(60,44,45,42,40,38,37,36,35,35)
        NwcRatio = [decimal[]]@(.12D,.11D,.10D,.09D,.08D,.08D,.075D,.075D,.075D,.075D)
        AccrualOffset = [decimal[]]@(68,42,22,10,3,0,0,0,0,0)
    }
)

$baseRate = $treasury10 + $equityRiskPremium
$structuralTax = $federalRate + $effectiveStateRate
$preDateFraction = $q4.DaysBeforeValuation / $q4.Days
$decemberStub = 1D - $preDateFraction
$nextYearFraction = $q4.NextCalendarDaysInP1 / $q4.NextCalendarTotalDays
$unrestrictedCash = $september.Cash + $september.Investments - ($q4.CashUse + $q4.AwardWithholding - $q4.Atm) * $preDateFraction
$excessAssets = $unrestrictedCash - $minimumCash
$openingNwc = $september.CurrentAssets - $september.CurrentRestricted - $september.CurrentLiability
$openingOther = $september.OtherAssets - $september.LongRestricted
$openingPlant = $september.Plant + ($q4.Capex - $q4.TangibleDa) * $preDateFraction
$fixedAssets = $minimumCash + $september.LeaseAsset + $openingOther
$fixedLiabilities = $september.LeaseLiability + $september.OtherLiability
$septemberCapital = $fixedAssets + $openingNwc + $september.Plant + $september.Intangible - $fixedLiabilities
$priorCapital = $priorSeptember.Assets - $priorSeptember.Cash - $priorSeptember.Investments - $priorSeptember.Restricted - ($priorSeptember.Liabilities - $priorSeptember.Derivative) + $minimumCash
$historicalRoic = $trailingEbit / (($septemberCapital + $priorCapital) / 2D)
$leverage = $september.Debt / $septemberCapital
$openingEquity = $fixedAssets + $openingNwc + $openingPlant + $september.Intangible - $fixedLiabilities - $september.Debt

function Get-CashTax {
    param([decimal]$Taxable, [hashtable]$Pools)
    if ($Taxable -le 0D) {
        $Pools.NewNol -= $Taxable
        return 0D
    }
    $limit = $Taxable * $annualFederalNolLimit
    $oldUsed = [math]::Min([decimal]$Pools.InitialNol, [decimal]$limit)
    $newUsed = [math]::Min([decimal]$Pools.NewNol, [decimal]($limit - $oldUsed))
    $Pools.InitialNol -= $oldUsed
    $Pools.NewNol -= $newUsed
    $federalTax = ($Taxable - $oldUsed - $newUsed) * $federalRate
    $usedCredit = [math]::Min([decimal]($federalTax * $federalCreditLimit), [decimal]$Pools.Credit)
    $Pools.Credit -= $usedCredit
    return ($federalTax - $usedCredit + $effectiveStateRate * $Taxable)
}

function Get-Forecast {
    param([hashtable]$Case, [decimal]$Rate, [switch]$Freeze, [switch]$NoBorrowing)

    $pools = @{ InitialNol = $historicalFederalNol * $usableOpeningNolFraction; NewNol = 0D; Credit = $historicalFederalCredit * $usableOpeningCreditFraction }
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = 0D
    $priorNwc = $openingNwc
    $plant = $openingPlant
    $intangibles = $september.Intangible
    $equity = $openingEquity
    $otherAssets = $openingOther
    $debt = $september.Debt
    $factor = 1D
    $periodPv = 0D
    $caseLeverage = $leverage
    if ($NoBorrowing) { $caseLeverage = 0D }
    $returnOnNewCapital = $Rate
    $explicitReturn = $baseRate
    if ($Case.Durable) { $returnOnNewCapital = $factoryReturn; $explicitReturn = $factoryReturn }

    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $taaMiles = $Case.TTrucks[$i] * $Case.TMiles[$i] / 1000D
        $daaMiles = $Case.DTrucks[$i] * $Case.DMiles[$i] / 1000D
        $taaRevenue = $taaMiles * $Case.TFee[$i]
        $daaRevenue = $daaMiles * $Case.DFee[$i]
        $directCost = $taaMiles * $Case.TCost[$i] + $daaMiles * $Case.DCost[$i]
        $tangibleDa = $Case.TangibleDa[$i]
        $legacyDa = $Case.IntangibleDa[$i]
        $rndBeforeDa = $Case.RandD[$i]
        $sga = $Case.Sga[$i]
        $sbc = $Case.Sbc[$i]
        $capex = $Case.Capex[$i]
        $impairment = 0D
        $plantImpairment = 0D

        if ($p -eq 1) {
            $taaRevenue = $taaRevenue * $nextYearFraction + $q4.Revenue * $decemberStub
            $daaRevenue *= $nextYearFraction
            $directCost = $directCost * $nextYearFraction + ($q4.Cost - $q4.TangibleDa * $physicalDaInCostOfRevenue) * $decemberStub
            $tangibleDa = $tangibleDa * $nextYearFraction + $q4.TangibleDa * $decemberStub
            $rndBeforeDa = $rndBeforeDa * $nextYearFraction + ($q4.RandD - $q4.TangibleDa * (1D - $physicalDaInCostOfRevenue)) * $decemberStub
            $sga = $sga * $nextYearFraction + $q4.Sga * $decemberStub
            $sbc = $sbc * $nextYearFraction + $q4.Sbc * $decemberStub
            $capex = $capex * $nextYearFraction + $q4.Capex * $decemberStub
            $impairment = $Case.Impairment
            $plantImpairment = $Case.PlantImpairment
        }
        $revenue = $taaRevenue + $daaRevenue
        $nwc = $revenue * $Case.NwcRatio[$i] - $Case.AccrualOffset[$i]
        if ($Freeze -and $p -gt $periodBeforeFade) {
            $anchor = $rows[$periodBeforeFade - 1]
            $directCost = $revenue * $anchor.DirectCost / $anchor.Revenue
            $rndBeforeDa = $revenue * $anchor.RndBeforeDa / $anchor.Revenue
            $sga = $revenue * $anchor.Sga / $anchor.Revenue
            $tangibleDa = $revenue * $anchor.TangibleDa / $anchor.Revenue
            $capex = $revenue * $anchor.Capex / $anchor.Revenue
            $nwc = $revenue * $anchor.Nwc / $anchor.Revenue
        }
        $costOfRevenue = $directCost + $physicalDaInCostOfRevenue * $tangibleDa + $legacyDa
        $gross = $revenue - $costOfRevenue
        $rnd = $rndBeforeDa + (1D - $physicalDaInCostOfRevenue) * $tangibleDa
        $ebit = $gross - $rnd - $sga
        $interest = $debt * $treasury10
        $taxable = $ebit - $interest + $legacyDa
        $tax = Get-CashTax $taxable $pools
        $ni = $ebit - $interest - $tax
        $da = $tangibleDa + $legacyDa
        $deltaNwc = $nwc - $priorNwc

        # Phase in the growth investment required by the terminal incremental return convention.
        # Existing hardware spend and major recurring R&D are already charged above.
        $otherInvestment = 0D
        if ($p -gt $periodBeforeFade) {
            $totalGrowthInvestmentAtRunRate = ($ebit + $legacyDa) * (1D - $structuralTax) * $terminalGrowth / $explicitReturn
            $runRateNwcInvestment = $nwc * $terminalGrowth / (1D + $terminalGrowth)
            $runRateResidual = $totalGrowthInvestmentAtRunRate - ($capex - $tangibleDa + $runRateNwcInvestment)
            $otherInvestment = ($p - $periodBeforeFade) / (10D - $periodBeforeFade) * $runRateResidual
        }
        $netInvestment = $capex - $da + $deltaNwc + $otherInvestment
        $borrowed = $caseLeverage * $netInvestment
        $ownerCf = $ni - $netInvestment + $borrowed
        $ownerTransfer = -$ownerCf
        $plant += $capex - $tangibleDa - $plantImpairment
        $intangibles -= $legacyDa + $impairment
        $otherAssets += $otherInvestment
        $debt += $borrowed
        $equity += $ni - $impairment - $plantImpairment + $ownerTransfer
        $currentAssets = $revenue * $grossOperatingReceivableRatio + 15D
        $currentLiabilities = $currentAssets - $nwc
        $assets = $minimumCash + $september.LeaseAsset + $otherAssets + $currentAssets + $plant + $intangibles
        $liabilities = $fixedLiabilities + $currentLiabilities + $debt
        $balanceCheck = $assets - $liabilities - $equity
        if ([math]::Abs([decimal]$balanceCheck) -gt .00000001D) { throw "Unbalanced $($Case.Id) period $p ($balanceCheck)." }
        if ($intangibles -lt 0D -or $plant -lt 0D -or $currentLiabilities -lt 0D -or $equity -lt 0D) { throw "Invalid balances $($Case.Id) period $p." }
        $growth = 0D
        if ($p -gt 1) { $growth = $revenue / $priorRevenue - 1D }
        $factor *= 1D + $Rate
        $pv = $ownerCf / $factor
        $periodPv += $pv
        $rows.Add([pscustomobject]@{
            Period=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); TaaS=$taaRevenue; DaaS=$daaRevenue; Revenue=$revenue; Growth=$growth; DirectCost=$directCost; Cogs=$costOfRevenue; Gross=$gross; RndBeforeDa=$rndBeforeDa; RandD=$rnd; Sga=$sga; Sbc=$sbc; Ebit=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; Ni=$ni; Impairment=$impairment+$plantImpairment; TangibleDa=$tangibleDa; LegacyDa=$legacyDa; Da=$da; Capex=$capex; Nwc=$nwc; DeltaNwc=$deltaNwc; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrowed=$borrowed; OwnerCf=$ownerCf; Pv=$pv; FundOrDistribution=$ownerTransfer; Plant=$plant; Intangible=$intangibles; CurrentAssets=$currentAssets; CurrentLiabilities=$currentLiabilities; OtherAssets=$otherAssets; Assets=$assets; Liabilities=$liabilities; Debt=$debt; Equity=$equity; Check=$balanceCheck; HistoricalNol=$pools.InitialNol; NewNol=$pools.NewNol; Credits=$pools.Credit
        })
        $priorRevenue = $revenue
        $priorNwc = $nwc
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * (1D + $terminalGrowth)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalNopat = $terminalEbit * (1D - $structuralTax)
    $terminalInterest = $debt * $treasury10
    $terminalNi = $terminalNopat - $terminalInterest * (1D - $structuralTax)
    $terminalReinvestment = $terminalGrowth / $returnOnNewCapital * $terminalNopat
    $terminalBorrowing = $caseLeverage * $terminalReinvestment
    $terminalOwnerCf = $terminalNi - $terminalReinvestment + $terminalBorrowing
    $terminal = $terminalOwnerCf / ($Rate - $terminalGrowth)
    $terminalCapex = $last.Capex * (1D + $terminalGrowth)
    $terminalDa = $last.TangibleDa * (1D + $terminalGrowth)
    $terminalNwcInvestment = $last.Nwc * $terminalGrowth
    $terminalOtherInvestment = $terminalReinvestment - ($terminalCapex - $terminalDa + $terminalNwcInvestment)
    if ($Rate -eq $baseRate -and [math]::Abs([decimal]($terminalOtherInvestment - $last.OtherInvestment * (1D + $terminalGrowth))) -gt .00000001D) {
        throw "The terminal operating investment ratios do not tie for $($Case.Id)."
    }

    # A finite tax carryforward adds only the PV of taxes saved before exhaustion. For the legacy
    # opening pool and old credits, undisclosed vintages mean we stop crediting them at P10.
    $terminalPools = @{ InitialNol = 0D; NewNol = $pools.NewNol; Credit = 0D }
    $taxShieldAtP10 = 0D
    $shieldFactor = 1D
    $growingEbit = $terminalEbit
    for ($n = 0; $n -lt 200 -and $terminalPools.NewNol -gt 0D; $n++) {
        $shieldFactor *= 1D + $Rate
        $taxableAfterInterest = $growingEbit - $terminalInterest
        $cashTax = Get-CashTax $taxableAfterInterest $terminalPools
        $taxShieldAtP10 += ($taxableAfterInterest * $structuralTax - $cashTax) / $shieldFactor
        $growingEbit *= 1D + $terminalGrowth
    }
    if ($terminalPools.NewNol -gt 0D) { throw 'New NOL runoff exceeded computation horizon.' }
    $terminalPv = $terminal / $factor
    $taxPv = $taxShieldAtP10 / $factor
    $equityValue = $periodPv + $terminalPv + $taxPv + $excessAssets
    return [pscustomobject]@{
        Rows=$rows; Rate=$Rate; Return=$returnOnNewCapital; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNi=$terminalNi; TerminalReinvestment=$terminalReinvestment; TerminalCapex=$terminalCapex; TerminalDa=$terminalDa; TerminalNwcInvestment=$terminalNwcInvestment; TerminalOtherInvestment=$terminalOtherInvestment; TerminalOwnerCf=$terminalOwnerCf; TerminalBorrowing=$terminalBorrowing; Terminal=$terminal; TerminalPv=$terminalPv; PeriodPv=$periodPv; TaxShieldPv=$taxPv; Equity=$equityValue; Unfloored=$equityValue/$shares; Floored=[math]::Max(0D,[decimal]$equityValue)/$shares; FinalFactor=$factor
    }
}

function Get-DistressValue {
    param([decimal]$Rate)
    $cashAtSale = [math]::Max(0D, [decimal]($unrestrictedCash - $distress.OperatingAndCapexUse))
    $assetsAtSale = $cashAtSale + $distress.PlantRealization + $distress.TechnologyRealization + $distress.OtherCollections
    $claims = $distress.WorkingClaims + $distress.LeaseSettlement + $distress.OtherClaims + $distress.WindDown
    $disc = 1D
    for ($i = 0; $i -lt $distress.Years; $i++) { $disc *= 1D + $Rate }
    $residual = $assetsAtSale - $claims
    return [pscustomobject]@{ Cash=$cashAtSale; Assets=$assetsAtSale; Claims=$claims; Residual=$residual; Pv=$residual/$disc; Unfloored=$residual/$disc/$shares; Floored=[math]::Max(0D,[decimal]$residual)/$disc/$shares }
}

function Write-Table {
    param($Rows, [string[]]$Fields)
    $Fields -join ' | '
    foreach ($row in $Rows) {
        ($Fields | ForEach-Object {
            if ($_ -in @('Margin','Growth','Return')) { '{0:P2}' -f $row.$_ }
            elseif ($row.$_ -is [decimal]) { '{0:F2}' -f $row.$_ }
            else { $row.$_ }
        }) -join ' | '
    }
}

'OPEN r={0:P4}; g={1:P2}; shares={2}; unrestricted cash={3:F6}; excess={4:F6}; L={5:P2}; Sep25 IC={6}; Sep26 IC={7}; historic ROIC={8:P2}; opening operating equity={9:F6}' -f $baseRate,$terminalGrowth,$shares,$unrestrictedCash,$excessAssets,$leverage,$priorCapital,$septemberCapital,$historicalRoic,$openingEquity
$weighted = 0D
$totalProbability = $distress.Probability
foreach ($case in $scenarios) {
    $base = Get-Forecast $case $baseRate
    $minus = Get-Forecast $case ($baseRate - .01D)
    $plus = Get-Forecast $case ($baseRate + .01D)
    $noDebt = Get-Forecast $case $baseRate -NoBorrowing
    $frozen = Get-Forecast $case $baseRate -Freeze
    'OUTCOME {0} {1}' -f $case.Id,$case.Name
    Write-Table $base.Rows @('Period','TaaS','DaaS','Revenue','Growth','Cogs','Gross','RandD','Sga','Sbc','Ebit','Margin','Tax','Ni')
    Write-Table $base.Rows @('Period','TangibleDa','LegacyDa','Da','Capex','Nwc','DeltaNwc','OtherInvestment','NetInvestment','Borrowed','OwnerCf','Pv','HistoricalNol','NewNol','Credits')
    Write-Table $base.Rows @('Period','Plant','Intangible','CurrentAssets','OtherAssets','CurrentLiabilities','Assets','Liabilities','Equity','FundOrDistribution','Check')
    Write-Table @($base) @('Return','TerminalRevenue','TerminalEbit','TerminalNopat','TerminalNi','TerminalReinvestment','TerminalOwnerCf','Terminal','TerminalPv','PeriodPv','TaxShieldPv','Equity','Unfloored','Floored')
    Write-Table @($base) @('TerminalCapex','TerminalDa','TerminalNwcInvestment','TerminalOtherInvestment')
    'Sensitivity minus={0:F5} plus={1:F5} no debt={2:F5} frozen={3:F5}; full value={4:F8}' -f $minus.Floored,$plus.Floored,$noDebt.Floored,$frozen.Floored,$base.Floored
    'Sensitivity unfloored minus={0:F5} plus={1:F5} no debt={2:F5} frozen={3:F5}; full value={4:F8}' -f $minus.Unfloored,$plus.Unfloored,$noDebt.Unfloored,$frozen.Unfloored,$base.Unfloored
    $weighted += $case.Probability * $base.Floored
    $totalProbability += $case.Probability
}
$d = Get-DistressValue $baseRate
Write-Table @($d) @('Cash','Assets','Claims','Residual','Pv','Unfloored','Floored')
'D sensitivity minus={0:F5} plus={1:F5}; weighted value={2:F8}; total probability={3:F2}' -f (Get-DistressValue ($baseRate-.01D)).Floored,(Get-DistressValue ($baseRate+.01D)).Floored,($weighted + $distress.Probability * $d.Floored),$totalProbability
if ($totalProbability -ne 1D) { throw 'Probabilities must sum to 1.' }
