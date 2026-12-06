$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$r = $treasury + $erp
$g = [decimal]0.025
$shares = [decimal]957.829919
$minimumCash = [decimal]450
$startingCash = [decimal]910
$restricted = [decimal]98
$homesAtSeptember = [decimal]2568
$warehouseAtSeptember = [decimal]2364
$warehouseFaceDifference = [decimal]3
$corporateBook = [decimal]698
$corporateFace = [decimal]712
$parentInterestPayable = [decimal]2
$bookEquity = [decimal]592
$privateInvestments = [decimal]73
$investmentRecovery = [decimal]0.60
$netOtherAtSeptember = [decimal]-31
$productAssetsAtSeptember = [decimal]30
$goodwillAndNetLease = [decimal]8
$warehouseLimit = [decimal]2450
$restrictedRatio = [decimal]0.04
$federalTax = [decimal]0.21
$stateTax = [decimal]0.04
$taxRate = $stateTax + (1 - $stateTax) * $federalTax
$annualMinTax = [decimal]1
$legacyNolOpening = [decimal]150
$legacyAnnualLimit = [decimal]35
$maxNolFraction = [decimal]0.80
$newNolFraction = [decimal]0.50
$fadeReference = 6
$probability = [ordered]@{ A=[decimal]0.40; B=[decimal]0.15; C=[decimal]0.20; D=[decimal]0.20; E=[decimal]0.05 }
$moatReturn = [decimal]0.13
$benchmarkPretax = [decimal]1525.725
$benchmarkAssets = ([decimal]5856.930 + [decimal]6380.988) / 2
$nonVIEInventory = [decimal]16
$nonVIERestricted = [decimal]5
$vieOtherAssets = [decimal]21
$vieAccruedClaims = [decimal]48
$parentOtherClaims = [decimal]38
$recovery = @{
    D = @{ HomeRealization=[decimal]0.84; OtherRealization=[decimal]0.50; PrivateRealization=[decimal]0.25
        VIEExitCost=90; ParentExitCost=130; ParentOtherAssetSales=10; Years=1 }
    E = @{ HomeRealization=[decimal]0.98; OtherRealization=[decimal]0.75; PrivateRealization=[decimal]0.60
        VIEExitCost=67; ParentExitCost=65; ParentOtherAssetSales=24; Years=2 }
}
$historical = [ordered]@{
    'FY2024' = @{ Debt=378; Equity=713; Cash=671; Investments=67; Ebit=-320; PropertyInterest=116 }
    'FY2025' = @{ Debt=193; Equity=1005; Cash=962; Investments=68; Ebit=-287; PropertyInterest=102 }
    'TTM Sep 2026' = @{ Debt=700; Equity=592; Cash=910; Investments=73; Ebit=-640; PropertyInterest=98 }
}

$q4 = @{
    HomeSales=2750; HomeRevenue=1035; FeeEvents=6000; FeeRevenue=15
    HomeGrossMargin=[decimal]0.044; FeeGrossMargin=[decimal]0.52
    Sales=92; Technology=17; Overhead=22; DandA=7; Sbc=90; Capex=4
    HomeInventory=2880; Warehouse=2450; RestrictedCash=110; OtherWC=-33
    PropertyRate=[decimal]0.071; CorporateRate=[decimal]0.012; InterestIncome=6
}

# Each row is one annual period. Row 1 is calendar 2027 input and is blended
# with December 2026 for the P1 flow. Balance sheet targets are November ends.
$columns = @('HomeSales','HomePrice','FeeEvents','FeeUnit','HomeGM','FeeGM','SalesRate',
    'FeeSalesRate','Tech','Admin','Sbc','DA','Capex','OtherReinvestment','Days','Advance',
    'OtherHomeRate','OtherFeeRate','MinCash','PropertyRate','CorporateRate')
$assumptions = [ordered]@{
    A = @(
        @(12500,.372,11000,.00240,.076,.52,.063,.085,55,70,270,26,17,0,153,.84,-.009,0,450,.072,.012),
        @(14500,.377,13500,.00250,.085,.53,.057,.085,54,68,230,24,23,0,130,.82,-.009,0,450,.072,.012),
        @(16500,.384,15900,.00255,.090,.54,.052,.085,53,67,100,25,27,0,118,.81,-.009,0,450,.072,.012),
        @(18200,.392,17700,.00260,.094,.55,.048,.085,53,69,46,26,29,0,110,.80,-.009,0,450,.072,.033),
        @(19500,.400,19300,.00270,.097,.56,.045,.085,54,73,45,27,31,0,104,.79,-.0085,0,450,.072,.075),
        @(20750,.408,20600,.00280,.0985,.57,.0435,.085,55,77,46,28,34,0,96,.78,-.0085,0,450,.072,.075),
        @(21600,.417,21900,.00285,.097,.57,.044,.085,56,80,48,29,35,0,98,.78,-.008,0,450,.072,.075),
        @(22200,.426,22900,.00290,.0955,.57,.045,.085,56,83,50,30,36,0,101,.77,-.0077,0,450,.072,.075),
        @(22600,.435,23700,.00300,.094,.57,.0455,.085,57,86,52,31,37,0,104,.77,-.0073,0,450,.072,.075),
        @(22900,.444,24200,.00305,.093,.57,.046,.085,58,89,55,32,38,0,106,.77,-.007,0,450,.072,.075)
    )
    B = @(
        @(13300,.372,12000,.00240,.080,.52,.062,.085,57,72,270,26,20,0,145,.84,-.009,0,450,.070,.012),
        @(18000,.377,15800,.00250,.093,.54,.055,.085,59,74,235,25,26,0,116,.83,-.009,0,450,.070,.012),
        @(22300,.384,19900,.00255,.101,.55,.048,.085,65,80,105,28,34,0,100,.82,-.009,0,450,.070,.012),
        @(26000,.392,23700,.00265,.108,.56,.044,.085,72,88,52,33,41,0,89,.81,-.009,0,450,.070,.030),
        @(29200,.400,27000,.00275,.113,.57,.0405,.085,81,95,61,38,48,0,84,.81,-.0095,0,450,.070,.070),
        @(31500,.408,29500,.00285,.116,.58,.039,.085,88,103,68,44,55,0,80,.81,-.0095,0,450,.070,.070),
        @(33300,.417,31800,.00295,.115,.58,.0395,.085,95,111,75,48,59,0,81,.80,-.009,0,450,.070,.070),
        @(34500,.426,33400,.00300,.113,.58,.040,.085,100,121,82,51,62,0,82,.80,-.0085,0,450,.070,.070),
        @(35400,.435,34600,.00305,.112,.58,.041,.085,105,133,89,53,65,0,84,.80,-.008,0,450,.070,.070),
        @(36200,.444,35800,.00310,.110,.58,.042,.085,110,145,97,55,67,0,85,.80,-.0075,0,450,.070,.070)
    )
    C = @(
        @(8500,.369,27000,.00280,.045,.46,.065,.10,58,88,270,23,18,0,125,.81,-.009,.040,400,.075,.012),
        @(4500,.374,53000,.00290,.053,.48,.058,.10,62,85,235,19,17,0,110,.78,-.009,.045,320,.075,.012),
        @(2200,.380,78000,.00300,.066,.50,.053,.10,66,82,95,16,17,0,97,.76,-.009,.047,260,.075,.012),
        @(1200,.389,106000,.00310,.075,.52,.051,.10,73,84,37,15,17,0,94,.75,-.009,.049,220,.075,.038),
        @(950,.398,135000,.00320,.079,.54,.049,.10,81,88,38,15,18,0,92,.74,-.009,.051,190,.075,.085),
        @(850,.407,161000,.00328,.082,.56,.047,.10,84,91,40,16,20,0,90,.73,-.009,.052,175,.075,.085),
        @(825,.416,180000,.00334,.082,.55,.047,.10,88,94,42,17,21,0,90,.72,-.009,.053,175,.075,.085),
        @(800,.425,194000,.00339,.082,.54,.048,.10,91,97,45,17,21,0,90,.72,-.009,.054,175,.075,.085),
        @(775,.434,204000,.00344,.082,.535,.048,.10,93,100,48,18,22,0,90,.72,-.009,.055,175,.075,.085),
        @(750,.443,210000,.00349,.082,.53,.049,.10,95,103,51,18,22,0,90,.72,-.009,.055,175,.075,.085)
    )
}

$testFactor = [decimal]1
foreach ($testYear in 1..2) { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne 100) { throw 'Discount factor check failed.' }

function Get-Minimum([decimal]$a, [decimal]$b) {
    if ($a -lt $b) { return $a }
    return $b
}
function Get-Maximum([decimal]$a, [decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}

$investedCapital = $corporateBook + $parentInterestPayable + $bookEquity - ($startingCash - $minimumCash) - $privateInvestments
$L = $corporateBook / $investedCapital
$startOperatingCapital = $minimumCash + $homesAtSeptember - $warehouseAtSeptember + $restricted +
    $netOtherAtSeptember + $productAssetsAtSeptember + $goodwillAndNetLease
if ($startOperatingCapital -ne $investedCapital) { throw 'September balance reconciliation failed.' }

$q4Gross = $q4.HomeRevenue * $q4.HomeGrossMargin + $q4.FeeRevenue * $q4.FeeGrossMargin
$q4Ebit = $q4Gross - $q4.Sales - $q4.Technology - $q4.Overhead - $q4.DandA - $q4.Sbc
$q4PropertyInterest = $warehouseAtSeptember * $q4.PropertyRate / 4
$q4CorporateInterest = $corporateFace * $q4.CorporateRate / 4
$q4CashOperatingIncome = $q4Ebit + $q4.Sbc - $q4PropertyInterest - $q4CorporateInterest + $q4.InterestIncome - $annualMinTax / 4
$q4NetInvestment = $q4.Capex - $q4.DandA + ($q4.HomeInventory - $homesAtSeptember) -
    ($q4.Warehouse - $warehouseAtSeptember) + ($q4.RestrictedCash - $restricted) + ($q4.OtherWC - $netOtherAtSeptember)
$stub = [decimal]2 / 3
$openingCash = $startingCash + $stub * ($q4CashOperatingIncome - $q4NetInvestment)
$openingHomes = $homesAtSeptember + $stub * ($q4.HomeInventory - $homesAtSeptember)
$openingWarehouse = $warehouseAtSeptember + $stub * ($q4.Warehouse - $warehouseAtSeptember)
$openingRestricted = $restricted + $stub * ($q4.RestrictedCash - $restricted)
$openingOther = $netOtherAtSeptember + $stub * ($q4.OtherWC - $netOtherAtSeptember)
$openingFixed = $productAssetsAtSeptember + $stub * ($q4.Capex - $q4.DandA)
$openingNW = $openingHomes - $openingWarehouse + $openingRestricted + $openingOther + $minimumCash
$openingOperatingCapital = $openingNW + $openingFixed + $goodwillAndNetLease
$openingEquity = $openingOperatingCapital - $corporateFace - $parentInterestPayable
$excessCash = $openingCash - $minimumCash
$excessAssets = $excessCash + $privateInvestments * $investmentRecovery
'CONSTANTS'
[pscustomobject]@{
    R=$r; LTGrowth=$g; Shares=$shares; L=$L; SepInvestedCapital=$investedCapital
    ExcessCash=$excessCash; ExcessAssets=$excessAssets; OpeningCash=$openingCash
    OpeningRestricted=$openingRestricted; OpeningHomes=$openingHomes; OpeningWarehouse=$openingWarehouse
    OpeningOtherWC=$openingOther; OpeningFixed=$openingFixed; OpeningOperatingCapital=$openingOperatingCapital
    OpeningEquity=$openingEquity; CorporateFace=$corporateFace; Q4Gross=$q4Gross; Q4Ebit=$q4Ebit
    Q4CashEbitda=$q4Ebit+$q4.DandA+$q4.Sbc; Q4OperatingNetInvestment=$q4NetInvestment
    Q4NetCashChange=$q4CashOperatingIncome-$q4NetInvestment; Q4PropertyInterest=$q4PropertyInterest
} | Format-List


function Get-Flow($row, [int]$year) {
    $homeRevenue = $row.HomeSales * $row.HomePrice
    $feeRevenue = $row.FeeEvents * $row.FeeUnit
    $flow = [ordered]@{
        HomeSales=$row.HomeSales; HomeRevenue=$homeRevenue; FeeEvents=$row.FeeEvents; FeeRevenue=$feeRevenue
        HomeGross=$homeRevenue*$row.HomeGM; FeeGross=$feeRevenue*$row.FeeGM
        Sales=$homeRevenue*$row.SalesRate+$feeRevenue*$row.FeeSalesRate
        Tech=$row.Tech; Admin=$row.Admin; Sbc=$row.Sbc; DA=$row.DA; Capex=$row.Capex
        OtherReinvestment=$row.OtherReinvestment
    }
    if ($year -eq 1) {
        $december = @{
            HomeSales=$q4.HomeSales; HomeRevenue=$q4.HomeRevenue; FeeEvents=$q4.FeeEvents; FeeRevenue=$q4.FeeRevenue
            HomeGross=$q4.HomeRevenue*$q4.HomeGrossMargin; FeeGross=$q4.FeeRevenue*$q4.FeeGrossMargin
            Sales=$q4.Sales; Tech=$q4.Technology; Admin=$q4.Overhead; Sbc=$q4.Sbc
            DA=$q4.DandA; Capex=$q4.Capex; OtherReinvestment=0
        }
        foreach ($metric in @($flow.Keys)) {
            $flow[$metric] = [decimal]$december[$metric]/3 + [decimal]$flow[$metric]*11/12
        }
    }
    return $flow
}

function Get-Forecast([string]$id, [decimal]$discountRate, [bool]$withoutBorrowing, [bool]$freezeRatios) {
    $prevWC = $openingNW
    $prevFixed = $openingFixed
    $prevDebt = $corporateFace
    $prevWarehouse = $openingWarehouse
    $prevEquity = $openingEquity
    $oldNol = $legacyNolOpening
    $newNol = [decimal]0
    $factor = [decimal]1
    $pvFlows = [decimal]0
    $results = [System.Collections.Generic.List[object]]::new()
    foreach ($year in 1..10) {
        $row = [ordered]@{}
        $parameters = $assumptions[$id][$year-1]
        for ($i=0; $i -lt $columns.Count; $i++) {
            $row[$columns[$i]] = [decimal]$parameters[$i]
        }
        $flow = Get-Flow $row $year
        $rev = $flow.HomeRevenue + $flow.FeeRevenue
        $ebit = $flow.HomeGross + $flow.FeeGross - $flow.Sales - $flow.Tech - $flow.Admin - $flow.Sbc - $flow.DA
        $endHomes = $row.HomeSales * $row.HomePrice * (1-$row.HomeGM) * $row.Days / 365
        $endWarehouse = Get-Minimum ($endHomes * $row.Advance) $warehouseLimit
        $endRestricted = $endWarehouse * $restrictedRatio
        $endOther = ($row.HomeSales*$row.HomePrice*$row.OtherHomeRate) + ($row.FeeEvents*$row.FeeUnit*$row.OtherFeeRate)
        $endWC = $endHomes - $endWarehouse + $endRestricted + $endOther + $row.MinCash
        if ($freezeRatios -and $year -gt $fadeReference) {
            $ref = $results[$fadeReference-1]
            $scale = $rev / $ref.Revenue
            $ebit = $ref.Ebit * $scale
            $flow.Capex = $ref.Capex * $scale
            $flow.DA = $ref.DA * $scale
            $endHomes = $ref.Homes * $scale
            $endWarehouse = Get-Minimum ($ref.Warehouse * $scale) $warehouseLimit
            $endRestricted = $endWarehouse * $restrictedRatio
            $endWC = ($ref.WC - $ref.OperatingCash) * $scale + $row.MinCash
            $endOther = $endWC - $endHomes + $endWarehouse - $endRestricted - $row.MinCash
        }
        $wcInvestment = $endWC - $prevWC
        $netInvestment = $flow.Capex - $flow.DA + $wcInvestment + $flow.OtherReinvestment
        $netBorrowing = Get-Maximum (-$prevDebt) (Get-Minimum ($corporateFace-$prevDebt) ($L*$netInvestment))
        if ($withoutBorrowing) { $netBorrowing = Get-Minimum $netBorrowing 0 }
        $propertyInterest = $prevWarehouse * $row.PropertyRate
        $corporateInterest = $prevDebt * $row.CorporateRate
        $pretax = $ebit - $propertyInterest - $corporateInterest
        $tax = $annualMinTax
        if ($pretax -gt 0) {
            $stateDue = $pretax * $stateTax
            $federalBase = $pretax - $stateDue
            $annualAllowance = $federalBase * $maxNolFraction
            $oldUsed = Get-Minimum $annualAllowance (Get-Minimum $legacyAnnualLimit $oldNol)
            $newUsed = Get-Minimum ($annualAllowance - $oldUsed) $newNol
            $oldNol -= $oldUsed
            $newNol -= $newUsed
            $tax = Get-Maximum ($stateDue + ($federalBase - $oldUsed - $newUsed) * $federalTax) $annualMinTax
        } else {
            $newNol += -$pretax * $newNolFraction
        }
        $ni = $pretax - $tax
        $netFinancing = $netBorrowing
        if ($year -eq 1) { $netFinancing -= $parentInterestPayable }
        $cashFlow = $ni - $netInvestment + $netFinancing
        $endDebt = $prevDebt + $netBorrowing
        $endFixed = $prevFixed + $flow.Capex - $flow.DA + $flow.OtherReinvestment
        $endEquity = $prevEquity + $ni - $cashFlow
        $operatingAssetsNet = $endWC + $endFixed + $goodwillAndNetLease
        if (([math]::Abs([decimal]($operatingAssetsNet - $endDebt - $endEquity)) -gt [decimal]0.000001) -or $endFixed -lt 0) {
            throw "Operating balance failed in $id period $year."
        }
        $factor *= (1 + $discountRate)
        $presentFlow = $cashFlow / $factor
        $pvFlows += $presentFlow
        $results.Add([pscustomobject]@{
            Year=$year; Revenue=$rev; HomeSales=$flow.HomeSales; HomeRevenue=$flow.HomeRevenue
            FeeEvents=$flow.FeeEvents; FeeRevenue=$flow.FeeRevenue; HomeGross=$flow.HomeGross; FeeGross=$flow.FeeGross
            Sales=$flow.Sales; Tech=$flow.Tech; Admin=$flow.Admin; Sbc=$flow.Sbc
            Ebit=$ebit; Margin=$ebit/$rev; PropertyInterest=$propertyInterest; CorporateInterest=$corporateInterest
            Tax=$tax; NI=$ni; LegacyNOL=$oldNol; NewNOL=$newNol
            DA=$flow.DA; Capex=$flow.Capex; OtherInvestment=$flow.OtherReinvestment; WcInvestment=$wcInvestment
            NetInvestment=$netInvestment; Borrow=$netFinancing; OwnerFlow=$cashFlow; PV=$presentFlow
            Homes=$endHomes; Warehouse=$endWarehouse; Restricted=$endRestricted; OtherWC=$endOther
            OperatingCash=$row.MinCash; WC=$endWC; Fixed=$endFixed; NetOpAssets=$operatingAssetsNet
            Debt=$endDebt; Equity=$endEquity
        })
        $prevWC = $endWC
        $prevFixed = $endFixed
        $prevDebt = $endDebt
        $prevWarehouse = $endWarehouse
        $prevEquity = $endEquity
    }
    $last = $results[9]
    $endEbit = $last.Ebit * (1 + $g)
    $endPropertyInterest = $last.Warehouse * $row.PropertyRate
    $endCorporateInterest = $last.Debt * $row.CorporateRate
    $nopat = ($endEbit - $endPropertyInterest) * (1 - $taxRate)
    $endNi = ($endEbit - $endPropertyInterest - $endCorporateInterest) * (1 - $taxRate)
    $returnOnCapital = $discountRate
    if ($id -eq 'B') { $returnOnCapital = $moatReturn }
    $terminalInvestment = $g / $returnOnCapital * $nopat
    $terminalBorrow = $L * $terminalInvestment
    if ($withoutBorrowing) { $terminalBorrow = Get-Minimum $terminalBorrow 0 }
    $terminalFlow = $endNi - $terminalInvestment + $terminalBorrow
    $terminal = $terminalFlow / ($discountRate - $g)
    $pvTerminal = $terminal / $factor
    $unfloored = ($pvFlows + $pvTerminal + $excessAssets) / $shares
    return [pscustomobject]@{
        Periods=$results; PVFlows=$pvFlows; PVTerminal=$pvTerminal; TerminalValue=$terminal
        RawValue=$unfloored; Value=(Get-Maximum 0 $unfloored)
        Return=$returnOnCapital; ReinvestmentShare=$g/$returnOnCapital; TerminalEbit=$endEbit
        TerminalRevenue=$last.Revenue*(1+$g); TerminalPropertyInterest=$endPropertyInterest
        TerminalCorporateInterest=$endCorporateInterest; TerminalNopat=$nopat; TerminalNI=$endNi
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalFlow=$terminalFlow
        TerminalTax=($endEbit-$endPropertyInterest-$endCorporateInterest)*$taxRate
        DiscountDivisor=$factor; Growth10=$last.Revenue/$results[8].Revenue-1
    }
}

function Get-Recovery([string]$id, [decimal]$discountRate) {
    $terms = $recovery[$id]
    $restrictedVIE = $openingRestricted - $nonVIERestricted
    $vieAssetSales = ($openingHomes - $nonVIEInventory) * $terms.HomeRealization +
        $restrictedVIE + $vieOtherAssets * $terms.OtherRealization
    $vieClaims = $openingWarehouse + $warehouseFaceDifference + $vieAccruedClaims + $terms.VIEExitCost
    $vieRemaining = $vieAssetSales - $vieClaims
    $released = Get-Maximum 0 $vieRemaining
    $parentOther = $nonVIEInventory*$terms.HomeRealization + $terms.ParentOtherAssetSales +
        $privateInvestments*$terms.PrivateRealization + $nonVIERestricted
    $parentClaims = $corporateFace + $parentOtherClaims + $terms.ParentExitCost
    $rawRecovery = $openingCash + $released + $parentOther - $parentClaims
    $factor = [decimal]1
    foreach ($year in 1..$terms.Years) { $factor *= 1 + $discountRate }
    return [pscustomobject]@{
        VIESales=$vieAssetSales; VIEClaims=$vieClaims; VIESurplus=$vieRemaining; VIEReleased=$released
        ParentCash=$openingCash; ParentOther=$parentOther; ParentClaims=$parentClaims; RawRecovery=$rawRecovery
        RawValue=$rawRecovery/$factor/$shares; Value=(Get-Maximum 0 ($rawRecovery/$factor/$shares)); Year=$terms.Years
    }
}

$base = [ordered]@{}
foreach ($id in 'A','B','C') {
    $base[$id] = Get-Forecast $id $r $false $false
    $data = $base[$id]
    "OUTCOME $id INCOME"
    foreach ($t in $data.Periods) {
        '| {0} | {1:0} | {2:0.0} | {3:0} | {4:0.0} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.0} | {9:0.0} | {10:0.0} | {11:0.0} | {12:0.00%} | {13:0.0} | {14:0.0} | {15:0.0} | {16:0.0} |' -f
            $t.Year,$t.HomeSales,$t.HomeRevenue,$t.FeeEvents,$t.FeeRevenue,$t.HomeGross,$t.FeeGross,$t.Sales,$t.Tech,$t.Admin,$t.Sbc,$t.Ebit,$t.Margin,$t.PropertyInterest,$t.CorporateInterest,$t.Tax,$t.NI
    }
    "OUTCOME $id CASH"
    foreach ($t in $data.Periods) {
        '| {0} | {1:0.0} | {2:0.0} | {3:0.0} | {4:0.0} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.0} |' -f
            $t.Year,$t.DA,$t.Capex,$t.WcInvestment,$t.NetInvestment,$t.Borrow,$t.OwnerFlow,$t.PV,($t.LegacyNOL+$t.NewNOL)
    }
    "OUTCOME $id OPERATING BALANCE"
    foreach ($t in $data.Periods) {
        '| {0} | {1:0.0} | {2:0.0} | {3:0.0} | {4:0.0} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.0} | {9:0.0} | {10:0.0} |' -f
            $t.Year,$t.Homes,$t.Warehouse,$t.Restricted,$t.OtherWC,$t.OperatingCash,$t.WC,$t.Fixed,$t.NetOpAssets,$t.Debt,$t.Equity
    }
    "OUTCOME $id TERMINAL"
    $data | Select-Object -Property * -ExcludeProperty Periods | Format-List
    'PRE-FADE {0:0.0000%} {1:0.0000%} {2:0.0000%} {3:0.0000%}' -f $data.Periods[5].Margin,
        ($data.Periods[5].Capex/$data.Periods[5].Revenue),($data.Periods[5].DA/$data.Periods[5].Revenue),
        (($data.Periods[5].WC-$data.Periods[5].OperatingCash)/$data.Periods[5].Revenue)
}

foreach ($id in 'D','E') {
    $base[$id] = Get-Recovery $id $r
    "OUTCOME $id RECOVERY"
    $base[$id] | Format-List
}

'ROIC'
foreach ($period in $historical.Keys) {
    $p = $historical[$period]
    $capital = [decimal]$p.Debt + $p.Equity - (Get-Maximum 0 ($p.Cash-$minimumCash)) - $p.Investments
    $adjustedOperating = [decimal]$p.Ebit - $p.PropertyInterest
    '{0} IC {1:0.0} EBIT net property interest {2:0.0} ROIC {3:0.00%}' -f $period,$capital,$adjustedOperating,($adjustedOperating/$capital)
}
'NVR AFTER-TAX HOMEBUILDING RETURN ON AVERAGE CONSOLIDATED GROSS ASSETS {0:0.00%}' -f ($benchmarkPretax*(1-$taxRate)/$benchmarkAssets)

'SENSITIVITIES (values floored at zero; raw in parentheses)'
$weighted = [decimal]0
foreach ($id in $base.Keys) {
    if ($id -in 'A','B','C') {
        $lo = Get-Forecast $id ($r-[decimal]0.01) $false $false
        $hi = Get-Forecast $id ($r+[decimal]0.01) $false $false
        $no = Get-Forecast $id $r $true $false
        $fixed = Get-Forecast $id $r $false $true
    } else {
        $lo = Get-Recovery $id ($r-[decimal]0.01)
        $hi = Get-Recovery $id ($r+[decimal]0.01)
        $no = $base[$id]
        $fixed = $base[$id]
    }
    $val = $base[$id].Value
    $weighted += $probability[$id] * $val
    '| {0} | {1:0.0000} ({2:0.0000}) | {3:0.0000} ({4:0.0000}) | {5:0.0000} ({6:0.0000}) | {7:0.0000} ({8:0.0000}) | {9:0.0000} ({10:0.0000}) |' -f
        $id,$val,$base[$id].RawValue,$lo.Value,$lo.RawValue,$hi.Value,$hi.RawValue,$no.Value,$no.RawValue,$fixed.Value,$fixed.RawValue
}
'Probability-weighted value: {0:0.000000}' -f $weighted




