param([switch]$NoFiles)
$ErrorActionPreference = 'Stop'

# All money inputs are USD billions. All rate inputs are decimals.
$valuationDate = [datetime]'2026-12-19'
$riskFree = [decimal]0.0498
$equityPremium = [decimal]0.0462
$terminalGrowth = 0.030
$moatReturn = 0.105
$shares = 0.792127571

# FY26 Note 14 and Q4 results deck. FY27 Q1 is management guidance.
$priorAnniversary = @{
    Q1Sales=7.012; Q2Sales=7.910; Q3Sales=9.115; Q4Sales=10.409
    Q1Start=[datetime]'2025-10-26'; Q1End=[datetime]'2026-01-25'
}
$quarters = @(
    @{Name='FY27 Q1'; Start=[datetime]'2026-10-25'; End=[datetime]'2027-01-31'; Sales=@(8.7,2.0,0.4)}
    @{Name='FY27 Q2'; Start=[datetime]'2027-01-31'; End=[datetime]'2027-05-02'; Sales=@(9.0,2.0,0.40)}
    @{Name='FY27 Q3'; Start=[datetime]'2027-05-02'; End=[datetime]'2027-08-01'; Sales=@(9.9,2.20,0.42)}
    @{Name='FY27 Q4'; Start=[datetime]'2027-08-01'; End=[datetime]'2027-10-31'; Sales=@(10.7,2.35,0.43)}
    @{Name='FY28 Q1'; Start=[datetime]'2027-10-31'; End=[datetime]'2028-01-30'; Sales=@(11.2,2.39,0.43)}
)
$book = @{
    Assets=45.400; Liabilities=19.294; Equity=26.106; Debt=6.532
    Cash=7.239; ShortInvestments=2.100; LongInvestments=4.756; PrivateInvestments=0.538
    NetDta=1.383; Receivables=8.998; Inventory=6.889; ApAccrual=6.696
    CurrentOperatingLease=0.126; Deposits=3.585; Plant=5.854; Goodwill=3.875; Intangibles=0.339
}
$minimumCash = 2.500
$stub = @{
    GrossMargin=0.507; OperatingExpense=1.780; CashTaxRate=0.138
    GrossInterestRate=0.042; Capex=0.420; DA=0.130; NoncashPayroll=0.110
    Receivables=0.780; Inventory=0.420; ApAccrual=0.350; Deposits=0.200
    DividendPerBasicShare=0.53; BasicAtDividendRecordProxy=0.790
    Fy26Basic=0.790; Dec4Basic=0.787127571; EstimatedNetEquityIssuanceShares=0.00025
    RepurchaseCostPerShare=420.72
}
# Current trends by end market are blended in scenario 'Demand', a tool-equivalent
# activity index covering wafer additions and separately measured conversion intensity.
# Mix is processes per wafer from node and packaging migration. Wins captures local,
# qualification, sanction and delivery share. Price is annual net system ASP change.
# Fleet = (old fleet less retirements) + placements from physical tool equivalents.
$startMix = @(0.37,0.20,0.30,0.07,0.06) # leading logic, mature logic, DRAM, NAND, packaging
$waferDemandSensitivity = @(1.02,0.65,1.14,1.04,1.33)
$nodeActivityShift = @(0.000,-0.009,0.004,-0.012,0.025)
$normalizedFabCost = @(0,0,0,0.004,0.009,0.016,0.024,0.032,0.039,0.044)
$services = @{
    SubShare=0.58; TransactionShare=0.36; SoftwareShare=0.06; Retention=0.90
    InitialAddedFleet=0.125; Retirement=0.065; ServiceRealizedPrice=0.018; SparesPrice=0.015
}
# Each series starts in period 2, unless a period 1 entry is listed.
# Demand is a percentage growth in eligible tool equivalents, mix and wins are annual
# multipliers in percentage points. Use is the level of wafer-start utilization, P1=1.
# Fabrication cost shock is points of the affected segment's revenue. It pools temporary
# underabsorption, installation/restart and net competitive cost pressure.
# Access is a level applied to AGS billing for sanctions, physical access or displacement.
# R&D spend and corporate capex are explicit dollars in the rows.
$forecasts = @'
ID,Name,Probability,M1,P5Anchor,P10Anchor,Demand,Mix,Wins,Price,Attach,Use,Access,CostShock,WCShock,OtherSales,CorporateCapex,Research,Financing
A,Broad Adoption,0.40,1,58,79,13/-17/13/8/8/7/6/4/3,1/1/1/1/1/1/1/1/0,1/0/0/0/0/0/0/0/0,1/-2/1/1/1/1/1/1/1,2/-1/1/2/1.5/1/0.7/0.3/0,1.01/.94/.98/1/1/1/1/1/1,1/1/1/1/1/1/1/1/1,-.5/3.8/1/0/0/0/.4/.6/.8,0/3/1/0/0/0/0/0/0,1.8/1.7/1.8/1.9/1.9/2/2/2/2,2.45/1.7/2.1/2.05/2.15/2.25/2.35/2.45/2.55,6.4/6.15/6.45/6.75/7.2/7.6/8.0/8.4/8.75,1/1/1/1/1/1/1/1/1
B,Integration Capture,0.20,1,72,105,19/-14/19/12/9/7/6/4/3,3/2/4/3/2/1.5/1.5/1/0,2/-1/2/1/1/.5/0/0/0,1/-2/1/1/1/1/1/1/1,3/-1/2/2/2/1.5/1/.5/0,1.02/.96/1/1.02/1.03/1.02/1.01/1/1,1/1/1/1/1/1/1/1/1,-1/3/-1/-1.5/-1.5/-1.5/-1.2/-1/-.8,1/3/1/1/0/0/0/0/0,1.9/1.8/1.9/2/2/2/2/2/2,2.7/2/2.5/2.7/2.85/3/3.2/3.4/3.6,6.8/6.6/7.6/8.3/9.0/9.8/10.5/11.1/11.7,1/1/1/1/1/1/1/1/1
C,Compute Retrenchment,0.15,1,42,57,5/-31/6/8/8/7/5/4/3,1/0/1/1/1/1/1/0/0,0/0/0/0/0/0/0/0/0,0/-4/-1/1/1/1/1/1/1,0/-3/-1/0/.5/.5/.5/.5/0,.98/.79/.86/.92/.95/.98/1/1/1,1/1/1/1/1/1/1/1/1,1/7/4/1.8/1.5/1.4/1.5/1.5/1.6,1/8/4/2/1/0/0/0/0,1.7/1.3/1.4/1.6/1.75/1.8/1.9/2/2,1.8/1/1.1/1.15/1.2/1.25/1.35/1.45/1.55,5.85/5.3/5.0/5.15/5.4/5.7/6.05/6.3/6.55,1/1/1/1/1/1/1/1/1
D,China Displacement,0.10,1,49,64,13/-17/12/8/8/6/5/4/3,1/1/1/1/1/1/.5/.5/0,-4/-8/-1/0/0/0/0/0/0,0/-2/0/1/1/1/1/1/1,1/-1/0/1/1/1/.5/.5/0,1/.93/.97/1/1/1/1/1/1,.98/.91/.89/.90/.91/.92/.93/.93/.93,.5/5/3/2/1.5/1.5/1.7/1.8/2,1/5/3/1/0/0/0/0/0,1.7/1.5/1.6/1.8/1.9/2/2/2/2,2.25/1.45/1.55/1.65/1.75/1.85/1.95/2.05/2.15,6.1/5.85/5.75/5.95/6.25/6.55/6.8/7.05/7.25,1/1/1/1/1/1/1/1/1
E,Qualification Erosion,0.10,0,52,65,13/-16/13/8/8/7/6/4/3,1/1/1/1/1/1/1/1/0,-2/-3/-3/-3/-2/-1/-1/0/0,0/-3/-1/0/0/0/0/0/0,0/-3/-3/-2/-1/-.5/0/0/0,1/.94/.97/1/1/1/1/1/1,1/1/1/.99/.98/.98/.98/.98/.98,1/5/3/3/3.5/3.5/3.8/4/4,0/4/2/1/1/1/0/0/0,1.8/1.65/1.75/1.85/1.9/2/2/2/2,2.25/1.65/1.7/1.75/1.85/1.9/2/2.1/2.15,6.25/6.05/5.95/6.15/6.4/6.65/6.9/7.15/7.35,1/1/1/1/1/1/1/1/1
F,Taiwan Disruption,0.02,1,38,61,-11/-9/12/10/13/10/7/5/3,0/0/1/1/1/1/1/1/0,-20/-5/1/2/2/1/0/0/0,-1/-3/0/1/1/1/1/1/1,-3/-2/1/1/1/1/1/.5/0,.83/.77/.86/.91/.95/.98/1/1/1,.80/.76/.84/.9/.95/.98/1/1/1,10/12/7/4/2/1.5/1.5/1.5/1.5,15/16/9/5/2/1/0/0/0,1.3/1.1/1.25/1.5/1.75/1.9/2/2/2,1.3/.8/1/1.2/1.4/1.6/1.8/1.9/2,5.4/4.8/4.7/4.9/5.3/5.7/6.1/6.45/6.75,1/1/1/1/1/1/1/1/1
G,Export Suspension,0.02,1,46,70,-12/-4/17/15/12/9/6/5/3,0/0/1/1/1/1/1/1/0,-32/-3/5/3/2/0/0/0/0,-1/-2/0/1/1/1/1/1/1,-4/-2/1/1/1/1/1/.5/0,.86/.83/.90/.95/.98/1/1/1/1,.72/.69/.82/.92/.98/1/1/1/1,14/15/7/4/2/1.5/1.2/1/1,17/17/9/4/1/0/0/0/0,1.2/1.1/1.35/1.6/1.8/1.9/2/2/2,1.1/.75/1.05/1.3/1.5/1.7/1.85/2/2.1,5.25/4.8/4.9/5.25/5.75/6.2/6.65/7.05/7.4,0/0/1/1/1/1/1/1/1
'@ | ConvertFrom-Csv

$termDebtRate = 0.057
$debtCost = @(0.043,0.048,0.050,0.052,0.054,0.055,0.056,0.057,0.057,0.057)
$taxBeforeCredits = @(0.148,0.153,0.156,0.163,0.172,0.180,0.185,0.190,0.190,0.190)
$taxCreditBudget = 0.450
$taxCreditAnnualLimit = 0.075
$bookedInvestmentCredits = @(0.385,0.4465,0.4465,0,0,0,0,0,0,0)
$baseP1 = @{
    CorporateCapex=2.65; Research=5.75
    SystemsDirectRatio=0.414; SystemsFabRatio=0.041; SystemsSgaRatio=0.048
    AgsDirectRatio=0.624; AgsNetworkRatio=0.030; AgsSgaRatio=0.041
    OtherCostRatio=0.66; OtherSga=0.13; OtherResearch=0.64
}
$recovery = @{
    Probability=0.01; Year=3; Cash=0.55
    ArRecoveryRate=0.45; InventoryRecoveryRate=0.22; PlantRecoveryRate=0.32
    IPAndServiceRights=2.00; OtherRecoveries=0.30
    Principal=6.60; NewMoneyAndPriority=2.30; TradeLeaseTaxClaims=5.40
}

function Get-Series([object]$row, [string]$key, [int]$period) {
    return [double]($row.$key.Split('/')[$period - 2])
}
function Get-Table($rows, [string[]]$fields, [string]$format = '0.00') {
    '| ' + ($fields -join ' | ') + ' |'
    '| ' + (($fields | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($row in $rows) {
        $cells = foreach ($field in $fields) {
            $value = $row.$field
            if ($null -eq $value) { '-' }
            elseif ($value -is [ValueType]) { $value.ToString($format, [cultureinfo]::InvariantCulture) }
            else { $value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

$r = [double]($riskFree + $equityPremium)
$treasuryAssets = $book.Cash + $book.ShortInvestments + $book.LongInvestments
$coreAp = $book.ApAccrual - $book.CurrentOperatingLease
$bookWC = $book.Receivables + $book.Inventory - $coreAp - $book.Deposits
$bookCapital = $book.Equity + $book.Debt - $treasuryAssets + $minimumCash - $book.NetDta
$bookPlantAndIntangible = $book.Plant + $book.Goodwill + $book.Intangibles
$otherOperatingAssets = $bookCapital - $bookWC - $bookPlantAndIntangible - $minimumCash
$L = $book.Debt / $bookCapital
$stubDays = ($valuationDate - $quarters[0].Start).Days
$firstQuarterDays = ($quarters[0].End - $quarters[0].Start).Days
$stubShare = $stubDays / $firstQuarterDays
$stubSales = ($quarters[0].Sales | Measure-Object -Sum).Sum * $stubShare
$stubEBIT = $stubSales * $stub.GrossMargin - $stub.OperatingExpense * $stubShare
$stubNI = ($stubEBIT - $book.Debt * $stub.GrossInterestRate * $stubDays / 365) * (1 - $stub.CashTaxRate)
$stubWC = $stub.Receivables + $stub.Inventory - $stub.ApAccrual - $stub.Deposits
$stubInvestment = $stub.Capex - $stub.DA + $stubWC
$stubCF = $stubNI - $stubInvestment + $stub.NoncashPayroll
$stubBuyback = ($stub.Fy26Basic - $stub.Dec4Basic + $stub.EstimatedNetEquityIssuanceShares) * $stub.RepurchaseCostPerShare
$stubDividend = $stub.DividendPerBasicShare * $stub.BasicAtDividendRecordProxy
$excess = $treasuryAssets - $book.PrivateInvestments - $minimumCash + $stubCF - $stubBuyback - $stubDividend
$startingCapital = $bookCapital + $stubInvestment
$startingPlant = $bookPlantAndIntangible + $stub.Capex - $stub.DA
$startingWC = $bookWC + $stubWC
$startingDebt = $book.Debt

$p1Revenue = @(0.0,0.0,0.0)
foreach ($quarter in $quarters) {
    $start = if ($quarter.Start -lt $valuationDate) { $valuationDate } else { $quarter.Start }
    $end = if ($quarter.End -gt $valuationDate.AddYears(1)) { $valuationDate.AddYears(1) } else { $quarter.End }
    $weight = ($end-$start).Days / ($quarter.End-$quarter.Start).Days
    for ($segment=0; $segment -lt 3; $segment++) { $p1Revenue[$segment] += $quarter.Sales[$segment] * $weight }
}
$priorShare = ($priorAnniversary.Q1End-$valuationDate.AddYears(-1)).Days /
    ($priorAnniversary.Q1End-$priorAnniversary.Q1Start).Days
$priorAnniversarySales = $priorAnniversary.Q1Sales*$priorShare + $priorAnniversary.Q2Sales +
    $priorAnniversary.Q3Sales + $priorAnniversary.Q4Sales + $stubSales
$annualServiceRetention = [math]::Pow($services.Retention,1/2.5)
$conversionRate = (1-$annualServiceRetention)*$services.SubShare/(1-$services.SubShare)

function Get-Operations($scenario) {
    $toolVolume = 1.0
    $waferActivity = @(1.0,1.0,1.0,1.0,1.0)
    $mixIndex = 1.0
    $priceIndex = 1.0
    $fleet = 1.0
    $attach = 1.0
    $newAttach = $services.SubShare
    $physicalPlant = $startingPlant - $book.Goodwill
    $segmentPhysicalPlant = @(0.0,0.0,0.0)
    $reportedDa = @(0.401,0.065,0.105)
    for ($i=0; $i -lt 3; $i++) { $segmentPhysicalPlant[$i] = $physicalPlant*$reportedDa[$i]/0.571 }
    $previousSales = $priorAnniversarySales
    $previousWC = $startingWC
    $remainingCredits = $taxCreditBudget
    for ($period=1; $period -le 10; $period++) {
        $p = $period - 1
        $corporateCapex = $baseP1.CorporateCapex
        $rd = $baseP1.Research
        $shock = 0.0
        $wcShock = 0.0
        $use = 1.0
        $access = 1.0
        if ($period -eq 1) {
            $systems,$ags,$other = $p1Revenue
            $marketSales = @($startMix | ForEach-Object { $systems * $_ })
        } else {
            $demand = (Get-Series $scenario Demand $period)/100
            $wins = (Get-Series $scenario Wins $period)/100
            $decay = (10-$period)/8
            $toolVolume = 0.0
            $mixIndex *= 1+(Get-Series $scenario Mix $period)/100
            $priceIndex *= 1+(Get-Series $scenario Price $period)/100
            $marketSales = for ($market=0; $market -lt $startMix.Count; $market++) {
                $sensitivity = 1 + ($waferDemandSensitivity[$market]-1)*$decay
                $waferActivity[$market] *= (1+$demand*$sensitivity+$nodeActivityShift[$market]*$decay)*(1+$wins)
                $eligibleVolume = $startMix[$market]*$waferActivity[$market]
                $toolVolume += $eligibleVolume
                $p1Revenue[0]*$eligibleVolume*$mixIndex*$priceIndex
            }
            $systems = $p1Revenue[0] * $toolVolume * $mixIndex * $priceIndex
            $fleet = $fleet * (1-$services.Retirement) + $services.InitialAddedFleet * $toolVolume
            # The attached share evolves from renewals plus conversion of unattached places.
            $attachmentShift = (Get-Series $scenario Attach $period)/100
            $replacement = $conversionRate * (1-$newAttach) + $attachmentShift * $services.SubShare
            $newAttach = $newAttach * $annualServiceRetention + [math]::Max(0,$replacement)
            $attach = $newAttach / $services.SubShare
            $use = Get-Series $scenario Use $period
            $access = Get-Series $scenario Access $period
            $subscription = $services.SubShare * $fleet * $attach * [math]::Pow(1+$services.ServiceRealizedPrice,$p)
            $spares = $services.TransactionShare * $fleet * $use * [math]::Pow(1+$services.SparesPrice,$p)
            $software = $services.SoftwareShare * [math]::Pow(1.04,$p)
            $ags = $p1Revenue[1] * ($subscription+$spares+$software) * $access
            $other = Get-Series $scenario OtherSales $period
            $shock = (Get-Series $scenario CostShock $period)/100
            $wcShock = (Get-Series $scenario WCShock $period)/100
            $corporateCapex = Get-Series $scenario CorporateCapex $period
            $rd = Get-Series $scenario Research $period
        }
        $sales = $systems + $ags + $other
        $sysCost = $systems * ($baseP1.SystemsDirectRatio + $baseP1.SystemsFabRatio + $normalizedFabCost[$p] + $shock)
        $agsCost = $ags * ($baseP1.AgsDirectRatio + $baseP1.AgsNetworkRatio + 0.30*$shock + 0.06*(1-$access))
        $otherCost = $other * $baseP1.OtherCostRatio
        $cost = $sysCost+$agsCost+$otherCost
        $agsRD = 0.014*$ags
        $otherRD = $baseP1.OtherResearch * [math]::Pow(1.025,$p)
        $sysRD = $rd - $agsRD - $otherRD
        $sysSga = $baseP1.SystemsSgaRatio * $systems + 0.05*[math]::Max(0,$shock)*$p1Revenue[0]
        $agsSga = $baseP1.AgsSgaRatio * $ags
        $otherSga = $baseP1.OtherSga * [math]::Pow(1.025,$p)
        $sga = $sysSga+$agsSga+$otherSga
        $sysEBIT = $systems - $sysCost - $sysRD - $sysSga
        $agsEBIT = $ags - $agsCost - $agsRD - $agsSga
        $otherEBIT = $other - $otherCost - $otherRD - $otherSga
        $ebit = $sysEBIT+$agsEBIT+$otherEBIT
        $ar = $systems*(0.238 + $wcShock/2) + $ags*0.170 + $other*0.19
        $inv = $sysCost*0.435 + $agsCost*0.32 + $otherCost*0.25 + $sales*$wcShock/2
        $ap = ($cost+$rd+$sga)*0.255
        $deposits = $systems*0.083 + $ags*0.135 + $other*0.04
        $wc = $ar+$inv-$ap-$deposits
        $sysCap = $systems*0.021
        $agsCap = $ags*0.020
        $cap = $sysCap+$agsCap+$corporateCapex
        $sysDa = 0.100*$segmentPhysicalPlant[0] + 0.025*$sysCap
        $agsDa = 0.100*$segmentPhysicalPlant[1] + 0.025*$agsCap
        $corpDa = 0.100*$segmentPhysicalPlant[2] + 0.025*$corporateCapex
        $da = $sysDa+$agsDa+$corpDa
        $segmentPhysicalPlant[0] += $sysCap-$sysDa
        $segmentPhysicalPlant[1] += $agsCap-$agsDa
        $segmentPhysicalPlant[2] += $corporateCapex-$corpDa
        $sysWC = $systems*(.238+$wcShock) + $sysCost*.435 - .255*($sysCost+$sysRD+$sysSga) - $systems*.083
        $agsWC = $ags*(.170+$wcShock/2) + $agsCost*.32 - .255*($agsCost+$agsRD+$agsSga) - $ags*.135
        $otherWC = $other*(.190+$wcShock/2) + $otherCost*.25 - .255*($otherCost+$otherRD+$otherSga) - $other*.040
        if ([math]::Abs($wc-($sysWC+$agsWC+$otherWC)) -gt 0.00000001) { throw 'Segment working capital does not reconcile.' }
        $credit = [math]::Min($remainingCredits,[math]::Min($taxCreditAnnualLimit,0.006*[math]::Max(0,$ebit-3)))
        $remainingCredits -= $credit
        $support = if ($period -eq 1) { 1.0 } else { Get-Series $scenario Financing $period }
        $spread = if ($scenario.ID -eq 'G' -and $period -in 2,3) { .020 } elseif ($scenario.ID -eq 'F' -and $period -in 2,3) { .010 } else { 0.0 }
        [pscustomobject][ordered]@{
            Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Systems=$systems; AGS=$ags; Other=$other; Sales=$sales
            LeadingLogic=$marketSales[0]; MatureLogic=$marketSales[1]; DRAM=$marketSales[2]
            NAND=$marketSales[3]; Packaging=$marketSales[4]
            Growth=100*($sales/$previousSales-1); SystemsCOGS=$sysCost; AGSCOGS=$agsCost; OtherCOGS=$otherCost
            COGS=$cost; SystemsRD=$sysRD; AGSRD=$agsRD; OtherRD=$otherRD; RD=$rd
            SystemsSGA=$sysSga; AGSSGA=$agsSga; OtherSGA=$otherSga; SGA=$sga
            SystemsEBIT=$sysEBIT; AGSEBIT=$agsEBIT; OtherEBIT=$otherEBIT; EBIT=$ebit; Margin=100*$ebit/$sales
            SBCInCosts=$sales * (0.020 - 0.0003*$p); ToolEquivalents=$toolVolume; ProcessMix=$mixIndex
            ASPIndex=$priceIndex; Fleet=$fleet; AttachedShare=$newAttach; Utilization=$use; Access=$access
            Receivables=$ar; Inventory=$inv; AP=$ap; Deposits=$deposits; WC=$wc
            SystemsCapex=$sysCap; AGSCapex=$agsCap; CorporateCapex=$corporateCapex; Capex=$cap; DA=$da
            SystemsDA=$sysDa; AGSDA=$agsDa; CorporateDA=$corpDa
            SystemsWC=$sysWC; AGSWC=$agsWC; OtherWC=$otherWC
            WCInvestment=$wc-$previousWC; OtherReinvestment=-$bookedInvestmentCredits[$p]
            BeforeCreditsRate=$taxBeforeCredits[$p]; Credit=$credit
            DebtRate=$debtCost[$p]+$spread; FinancingSupport=$support
        }
        $previousSales = $sales
        $previousWC = $wc
    }
}

function Get-EquityValue($scenario, $operations, [double]$discountRate, [bool]$noBorrow, [bool]$holdPeak) {
    $returnOnNew = if ([int]$scenario.M1 -eq 1) { $moatReturn } else { $discountRate }
    $peak = $operations | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $debt = $startingDebt
    $capital = $startingCapital
    $plant = $startingPlant
    $otherNet = $otherOperatingAssets
    $wcLast = $startingWC
    $pv = 0.0
    $maxBalanceError = 0.0
    $rows = foreach ($row in $operations) {
        $period = $row.Period
        $sales = $row.Sales
        $usePeak = $holdPeak -and $period -ge $peak.Period
        $ebit = $row.EBIT
        $capex = $row.Capex
        $da = $row.DA
        $ar = $row.Receivables
        $inventory = $row.Inventory
        $ap = $row.AP
        $deposits = $row.Deposits
        if ($usePeak) {
            $scale = $sales/$peak.Sales
            $ebit = $peak.EBIT*$scale
            $capex = $peak.Capex*$scale
            $da = $peak.DA*$scale
            $ar = $peak.Receivables*$scale
            $inventory = $peak.Inventory*$scale
            $ap = $peak.AP*$scale
            $deposits = $peak.Deposits*$scale
        }
        $wc = $ar + $inventory - $ap - $deposits
        $deltaWC = $wc-$wcLast
        $investment = $capex-$da+$deltaWC+$row.OtherReinvestment
        $openingDebt = $debt
        $interest = $openingDebt*$row.DebtRate
        $taxable = $ebit-$interest
        $preCreditTax = [math]::Max(0,$taxable)*$row.BeforeCreditsRate
        $cashTax = $preCreditTax - [math]::Min($preCreditTax,$row.Credit)
        $netIncome = $taxable - $cashTax
        $borrow = if ($noBorrow) { 0.0 } else { [math]::Max(-$openingDebt,$L*$investment*$row.FinancingSupport) }
        $ownerCF = $netIncome-$investment+$borrow
        $pvCF = $ownerCF/[math]::Pow(1+$discountRate,$period)
        $pv += $pvCF
        $openingEquity = $capital-$openingDebt
        $earnedEquity = $openingEquity+$netIncome-$ownerCF
        $plant += $capex-$da
        $otherNet += $row.OtherReinvestment
        $capital = $minimumCash+$wc+$plant+$otherNet
        $debt += $borrow
        $balanceError = $capital-$debt-$earnedEquity
        $maxBalanceError = [math]::Max($maxBalanceError,[math]::Abs($balanceError))
        $wcLast = $wc
        $result = [ordered]@{}
        foreach ($property in $row.PSObject.Properties) { $result[$property.Name] = $property.Value }
        $result.EBIT = $ebit
        $result.Margin = 100*$ebit/$sales
        $result.Capex = $capex
        $result.DA = $da
        $result.WCInvestment = $deltaWC
        $result.Receivables = $ar
        $result.Inventory = $inventory
        $result.AP = $ap
        $result.Deposits = $deposits
        $result.WC = $wc
        if ($usePeak) {
            foreach ($field in @('SystemsDA','AGSDA','CorporateDA','SystemsWC','AGSWC','OtherWC','SystemsCapex','AGSCapex','CorporateCapex')) {
                $result[$field] = $peak.$field*$scale
            }
        }
        $result.OpenDebt = $openingDebt
        $result.Interest = $interest
        $result.PreCreditTax = $preCreditTax
        $result.CashTax = $cashTax
        $result.NetIncome = $netIncome
        $result.NetInvestment = $investment
        $result.NetBorrow = $borrow
        $result.OwnerCF = $ownerCF
        $result.PV = $pvCF
        $result.Cash = $minimumCash
        $result.OperatingPlant = $plant
        $result.OtherNetOp = $otherNet
        $result.InvestedCapital = $capital
        $result.EndDebt = $debt
        $result.OpEquity = $earnedEquity
        $result.BalanceCheck = $balanceError
        [pscustomobject]$result
    }
    if ($maxBalanceError -gt 0.00000001) { throw "Operating balance sheet does not balance: $($scenario.ID)" }
    if ($discountRate -le $terminalGrowth) { throw 'Discount rate must exceed terminal growth.' }
    $last = $rows[-1]
    $terminalSales = $last.Sales*(1+$terminalGrowth)
    $terminalEBIT = $last.EBIT*(1+$terminalGrowth)
    $terminalNOPAT = $terminalEBIT*(1-$taxBeforeCredits[-1])
    $terminalNI = ($terminalEBIT-$last.EndDebt*$termDebtRate)*(1-$taxBeforeCredits[-1])
    $terminalInvestment = $terminalGrowth/$returnOnNew*$terminalNOPAT
    $terminalBorrow = if ($noBorrow) { 0.0 } else { $L*$terminalInvestment }
    $terminalCashFlow = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCashFlow/($discountRate-$terminalGrowth)
    $termPV = $terminalValue/[math]::Pow(1+$discountRate,$last.Period)
    $equityValue = $pv+$termPV+$excess
    [pscustomobject]@{
        ID=$scenario.ID; Name=$scenario.Name; Probability=[decimal]$scenario.Probability
        Periods=$rows; Rate=$discountRate; R=$returnOnNew; Peak=$peak.Period
        TermSales=$terminalSales; TermEBIT=$terminalEBIT; TermNOPAT=$terminalNOPAT
        TermNI=$terminalNI; TermInvestment=$terminalInvestment; TermBorrow=$terminalBorrow
        TermCF=$terminalCashFlow; TermValue=$terminalValue; TermPV=$termPV; ExplicitPV=$pv
        EquityValue=$equityValue; ShareValue=$equityValue/$shares
        P5Sales=$rows[4].Sales; P10Sales=$last.Sales
        P10CapexPct=100*$last.Capex/$last.Sales; P10RDPct=100*$last.RD/$last.Sales
        P10NetInvestment=$last.NetInvestment; P10AGSRevenueShare=100*$last.AGS/$last.Sales
        Gap5=100*($rows[4].Sales/[double]$scenario.P5Anchor-1)
        Gap10=100*($last.Sales/[double]$scenario.P10Anchor-1)
        LastMargin=$last.Margin; LastGrowth=$last.Growth; LastAGSEBITShare=100*$last.AGSEBIT/$last.EBIT
    }
}

$results = foreach ($scenario in $forecasts) {
    $operations = @(Get-Operations $scenario)
    $value = Get-EquityValue $scenario $operations $r $false $false
    $lower = Get-EquityValue $scenario $operations ($r-.01) $false $false
    $higher = Get-EquityValue $scenario $operations ($r+.01) $false $false
    $noDebt = Get-EquityValue $scenario $operations $r $true $false
    $peakCase = Get-EquityValue $scenario $operations $r $false $true
    $noMoat = $scenario | Select-Object *
    $noMoat.M1 = 0
    $noMoatCase = Get-EquityValue $noMoat $operations $r $false $false
    $value | Add-Member -NotePropertyMembers @{
        Minus100=$lower.ShareValue; Plus100=$higher.ShareValue
        NoBorrow=$noDebt.ShareValue; HoldPeak=$peakCase.ShareValue; NoTerminalAdvantage=$noMoatCase.ShareValue
    }
    $value
}

$recoveredAr = $recovery.ArRecoveryRate*$book.Receivables
$recoveredInventory = $recovery.InventoryRecoveryRate*$book.Inventory
$recoveredPlant = $recovery.PlantRecoveryRate*$book.Plant
$assetRecovery = $recovery.Cash+$recoveredAr+$recoveredInventory+$recoveredPlant+$recovery.IPAndServiceRights+$recovery.OtherRecoveries
$claims = $recovery.Principal+$recovery.NewMoneyAndPriority+$recovery.TradeLeaseTaxClaims
$hResidual = $assetRecovery-$claims
$hPv = $hResidual/[math]::Pow(1+$r,$recovery.Year)
$h = [pscustomobject]@{
    ID='H'; Name='Creditor Restructuring'; Probability=[decimal]$recovery.Probability
    ShareValue=[math]::Max(0,$hPv/$shares); Minus100=0; Plus100=0; NoBorrow=0; HoldPeak=$null
}
$allResults = @($results) + $h
$weight = [decimal]0
$weightedValue = 0.0
foreach ($result in $allResults) {
    $weight += $result.Probability
    $weightedValue += [double]$result.Probability*$result.ShareValue
}
if ($weight -ne 1) { throw "Probabilities total $weight" }

$forecastOutput = foreach ($value in $results) {
    foreach ($row in $value.Periods) {
        $row | Add-Member -NotePropertyName 'ID' -NotePropertyValue $value.ID -PassThru
    }
}

$forecastMarkdown = foreach ($value in $results) {
    "### $($value.ID) - $($value.Name)"
    ''
    Get-Table $value.Periods @('End','Systems','AGS','Other','Sales','Growth','COGS','RD','SGA','EBIT','Margin','Interest','CashTax','NetIncome') '0.00'
    ''
    Get-Table $value.Periods @('End','Capex','DA','WCInvestment','OtherReinvestment','NetInvestment','NetBorrow','OwnerCF','PV') '0.00'
    ''
    Get-Table $value.Periods @('End','Receivables','Inventory','AP','Deposits','WC','OperatingPlant','OtherNetOp','Cash','InvestedCapital','EndDebt','OpEquity','BalanceCheck') '0.00'
    ''
}
$valuationMarkdown = @(
    '## Equity values'
    ''
    Get-Table $allResults @('ID','Name','Probability','ShareValue','Minus100','Plus100','NoBorrow','HoldPeak')
    ''
    '## Terminal values and comparison with research'
    ''
    Get-Table $results @('ID','P5Sales','Gap5','P10Sales','Gap10','LastGrowth','LastMargin','LastAGSEBITShare','R','TermSales','TermEBIT','TermNOPAT','TermNI','TermInvestment','TermBorrow','TermCF','TermValue','TermPV','ExplicitPV','EquityValue','Peak','NoTerminalAdvantage','P10CapexPct','P10RDPct','P10NetInvestment','P10AGSRevenueShare') '0.000'
)
if (-not $NoFiles) {
    $forecastOutput | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-periods.csv') -NoTypeInformation -Encoding UTF8
    $forecastMarkdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.md') -Encoding UTF8
    $valuationMarkdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.md') -Encoding UTF8
}

"r={0:P2}; L={1:P6}; Debt={2:F6}; IC={3:F6}; opening IC={4:F6}; equity excess={5:F6}; shares bn={6:F9}" -f $r,$L,$startingDebt,$bookCapital,$startingCapital,$excess,$shares
"Stub days={0}; revenue={1:F6}; NI={2:F6}; WC investment={3:F6}; net investment={4:F6}; cash generated={5:F6}; buybacks={6:F6}; dividend={7:F6}; operating WC={8:F6}; other net operating assets={9:F6}; plant and acquired intangibles={10:F6}" -f $stubDays,$stubSales,$stubNI,$stubWC,$stubInvestment,$stubCF,$stubBuyback,$stubDividend,$startingWC,$otherOperatingAssets,$startingPlant
"P1 revenue: {0:F6}/{1:F6}/{2:F6}; H assets={3:F6}; claims={4:F6}; undiscounted residual={5:F6}; unfloored present value/share={6:F6}; weighted/share={7:F6}; prior-year anniversary revenue={8:F6}" -f $p1Revenue[0],$p1Revenue[1],$p1Revenue[2],$assetRecovery,$claims,$hResidual,($hPv/$shares),$weightedValue,$priorAnniversarySales
$valuationMarkdown
