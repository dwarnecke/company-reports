# PHM model-stage outcome DCFs
# All monetary inputs and outputs are USD millions unless stated otherwise.
# Volumes are homes; ASP is USD millions per home; ratios are decimals.
# Primary-source baselines: PulteGroup 2025 Form 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]$x }
function F([decimal]$x) { return $x.ToString('N3') }
function P([decimal]$x) { return ($x * [decimal]100).ToString('N2') + '%' }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a } else { return $b } }

# Reproducibility test required by policy.
[decimal]$test = [decimal]10 / [decimal]4
if ($test -ne [decimal]2.5) { throw 'Decimal arithmetic test failed' }
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

# Common constants.
[decimal]$treasury = D '0.0515'
[decimal]$erp = D '0.0441'
[decimal]$r = $treasury + $erp
[decimal]$shares = D '185.291754'
[decimal]$excessAssets = D '369.902'
[decimal]$openingHomebuildingDebt = D '1808.896'
[decimal]$openingEquity = D '13095.961'
[decimal]$openingInvestedCapital = $openingEquity + $openingHomebuildingDebt - $excessAssets
[decimal]$L = $openingHomebuildingDebt / $openingInvestedCapital
[decimal]$openingMortgageLoans = D '433.947'
[decimal]$openingMortgageWarehouse = D '383.245'
[decimal]$openingNetMortgageAsset = $openingMortgageLoans - $openingMortgageWarehouse
[decimal]$mortgageNetAssetToFsRevenue = $openingNetMortgageAsset / ((D '388.667') + (D '275.712') - (D '295.241'))
[decimal]$mortgageWarehouseFundedShare = $openingMortgageWarehouse / $openingMortgageLoans
[decimal]$interestInReportedGrossMargin = D '0.0075'
[decimal]$landOtherGrossMargin = D '0.10'
[decimal]$sbcMargin = D '0.0032'
[datetime]$valuationDate = [datetime]'2026-11-15'

Write-Output ("Constants: r={0}; shares={1}; excess assets={2}; invested capital={3}; L={4}; mortgage funded share={5}" -f (P $r),(F $shares),(F $excessAssets),(F $openingInvestedCapital),(P $L),(P $mortgageWarehouseFundedShare))

# TTM regional baselines = FY2025 + YTD2026 - YTD2025.
# Region revenue is the reportable-segment revenue; Other reconciles to total Homebuilding.
$segments = [ordered]@{
    Northeast = [pscustomobject]@{ Units=D '1406'; Revenue=D '1008.224' }
    Southeast = [pscustomobject]@{ Units=D '5462'; Revenue=D '2805.110' }
    Florida   = [pscustomobject]@{ Units=D '7446'; Revenue=D '4218.466' }
    Midwest   = [pscustomobject]@{ Units=D '4698'; Revenue=D '2562.411' }
    Texas     = [pscustomobject]@{ Units=D '3998'; Revenue=D '1477.518' }
    West      = [pscustomobject]@{ Units=D '4786'; Revenue=D '3377.764' }
}
foreach ($name in @($segments.Keys)) {
    $segments[$name] | Add-Member -NotePropertyName ASP -NotePropertyValue ($segments[$name].Revenue / $segments[$name].Units)
}
[decimal]$ttmHomeSaleRevenue = D '15451.541'
[decimal]$ttmOtherRevenue = ((D '16923.286') + (D '11089.663') - (D '12405.964')) - $ttmHomeSaleRevenue
[decimal]$ttmFsRevenue = (D '388.667') + (D '275.712') - (D '295.241')
[decimal]$ttmClosings = D '27796'
[decimal]$ttmFsRevenuePerClosing = $ttmFsRevenue / $ttmClosings
[decimal]$ttmRevenue = $ttmHomeSaleRevenue + $ttmOtherRevenue + $ttmFsRevenue

Write-Output "`nTTM segment starting point"
Write-Output 'Segment | Closings | Revenue | ASP ($000)'
foreach ($name in $segments.Keys) {
    $s = $segments[$name]
    Write-Output ("{0} | {1:N0} | {2} | {3:N1}" -f $name,$s.Units,(F $s.Revenue),($s.ASP * [decimal]1000))
}
Write-Output ("Other homebuilding/reconciliation | n/a | {0} | n/a" -f (F $ttmOtherRevenue))
Write-Output ("Financial Services | n/a | {0} | {1:N3} revenue per closing" -f (F $ttmFsRevenue),($ttmFsRevenuePerClosing * [decimal]1000))
Write-Output ("Total | {0:N0} | {1} | n/a" -f $ttmClosings,(F $ttmRevenue))

function Arr([string[]]$values) {
    $out = @()
    foreach ($v in $values) { $out += (D $v) }
    return ,$out
}

# Representative paths. Growth arrays are changes from the prior period.
$cases = [ordered]@{}
$cases.O1 = [pscustomobject]@{
    ID='O1'; Name='Mix-led compounding'; Probability=D '0.20'; G=D '0.025'
    CloseGrowth=Arr @('0.040','0.050','0.050','0.050','0.045','0.040','0.035','0.030','0.025','0.020')
    AspGrowth=Arr @('0.017','0.020','0.020','0.020','0.018','0.016','0.014','0.012','0.012','0.015')
    FsPerCloseGrowth=Arr @('0.020','0.020','0.020','0.020','0.018','0.016','0.014','0.012','0.012','0.015')
    Gross=Arr @('0.258','0.270','0.280','0.285','0.285','0.270','0.255','0.240','0.220','0.195')
    Sga=Arr @('0.102','0.098','0.094','0.090','0.088','0.090','0.095','0.100','0.103','0.107')
    FsMargin=Arr @('0.350','0.360','0.370','0.380','0.380','0.375','0.370','0.365','0.360','0.350')
    Capex=Arr @('0.0078','0.0078','0.0075','0.0072','0.0068','0.0065','0.0063','0.0062','0.0061','0.0060')
    DA=Arr @('0.0070','0.0070','0.0068','0.0066','0.0064','0.0063','0.0062','0.0061','0.0060','0.0060')
    Tax=Arr @('0.245','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250')
    ICRatio=Arr @('0.900','0.890','0.870','0.850','0.830','0.820','0.820','0.820','0.830','0.840')
    InventoryRatio=Arr @('0.900','0.880','0.850','0.820','0.800','0.790','0.790','0.800','0.810','0.820')
    T1UnitAdj=@{Northeast=D '-0.010'; Southeast=D '0.000'; Florida=D '0.020'; Midwest=D '0.000'; Texas=D '-0.005'; West=D '0.000'}
    T1AspAdj=@{Northeast=D '0.003'; Southeast=D '0.000'; Florida=D '0.003'; Midwest=D '0.000'; Texas=D '-0.003'; West=D '0.003'}
}
$cases.O2 = [pscustomobject]@{
    ID='O2'; Name='Price discipline'; Probability=D '0.48'; G=D '0.025'
    CloseGrowth=Arr @('0.005','0.015','0.020','0.025','0.025','0.020','0.015','0.010','0.010','0.005')
    AspGrowth=Arr @('0.003','0.005','0.007','0.010','0.010','0.010','0.012','0.015','0.015','0.020')
    FsPerCloseGrowth=Arr @('0.010','0.010','0.010','0.012','0.012','0.012','0.012','0.015','0.015','0.020')
    Gross=Arr @('0.245','0.248','0.250','0.252','0.250','0.240','0.230','0.220','0.210','0.200')
    Sga=Arr @('0.104','0.102','0.100','0.098','0.096','0.100','0.1025','0.105','0.1075','0.110')
    FsMargin=Arr @('0.340','0.345','0.350','0.350','0.350','0.350','0.345','0.340','0.335','0.330')
    Capex=Arr @('0.0070','0.0068','0.0066','0.0065','0.0064','0.0063','0.0062','0.0061','0.0060','0.0060')
    DA=Arr @('0.0067','0.0066','0.0065','0.0064','0.0063','0.0062','0.0061','0.0060','0.0060','0.0060')
    Tax=Arr @('0.245','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250')
    ICRatio=Arr @('0.910','0.910','0.900','0.890','0.880','0.870','0.860','0.850','0.850','0.850')
    InventoryRatio=Arr @('0.910','0.910','0.900','0.890','0.880','0.870','0.860','0.850','0.850','0.850')
    T1UnitAdj=@{Northeast=D '-0.025'; Southeast=D '-0.005'; Florida=D '0.015'; Midwest=D '0.005'; Texas=D '-0.005'; West=D '-0.015'}
    T1AspAdj=@{Northeast=D '0.000'; Southeast=D '0.000'; Florida=D '0.002'; Midwest=D '0.000'; Texas=D '-0.002'; West=D '0.001'}
}
$cases.O3 = [pscustomobject]@{
    ID='O3'; Name='Volume-first reset'; Probability=D '0.18'; G=D '0.025'
    CloseGrowth=Arr @('0.080','0.060','0.050','0.040','0.035','0.030','0.020','0.015','0.010','0.005')
    AspGrowth=Arr @('-0.075','-0.030','-0.010','0.000','0.005','0.010','0.015','0.015','0.015','0.020')
    FsPerCloseGrowth=Arr @('-0.040','-0.010','0.000','0.005','0.010','0.010','0.015','0.015','0.015','0.020')
    Gross=Arr @('0.220','0.205','0.200','0.205','0.210','0.210','0.205','0.200','0.195','0.190')
    Sga=Arr @('0.106','0.100','0.095','0.090','0.087','0.090','0.095','0.100','0.105','0.110')
    FsMargin=Arr @('0.300','0.300','0.305','0.310','0.315','0.320','0.320','0.320','0.320','0.320')
    Capex=Arr @('0.0060','0.0058','0.0058','0.0058','0.0059','0.0060','0.0060','0.0060','0.0060','0.0060')
    DA=Arr @('0.0065','0.0064','0.0063','0.0062','0.0061','0.0060','0.0060','0.0060','0.0060','0.0060')
    Tax=Arr @('0.245','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250')
    ICRatio=Arr @('0.920','0.915','0.900','0.880','0.860','0.850','0.840','0.830','0.820','0.810')
    InventoryRatio=Arr @('0.900','0.880','0.850','0.820','0.800','0.790','0.780','0.770','0.760','0.750')
    T1UnitAdj=@{Northeast=D '-0.010'; Southeast=D '0.000'; Florida=D '0.020'; Midwest=D '0.010'; Texas=D '0.000'; West=D '-0.010'}
    T1AspAdj=@{Northeast=D '-0.005'; Southeast=D '0.000'; Florida=D '0.005'; Midwest=D '0.000'; Texas=D '-0.005'; West=D '0.000'}
}
$cases.O4 = [pscustomobject]@{
    ID='O4'; Name='Land-cycle retrenchment'; Probability=D '0.13'; G=D '0.020'
    CloseGrowth=Arr @('-0.100','-0.080','-0.030','0.000','0.020','0.030','0.030','0.020','0.010','0.000')
    AspGrowth=Arr @('-0.020','-0.010','0.000','0.010','0.010','0.010','0.010','0.010','0.010','0.020')
    FsPerCloseGrowth=Arr @('-0.020','-0.010','0.000','0.010','0.010','0.010','0.010','0.010','0.010','0.020')
    Gross=Arr @('0.180','0.160','0.155','0.170','0.190','0.200','0.205','0.210','0.210','0.210')
    Sga=Arr @('0.125','0.130','0.130','0.130','0.125','0.125','0.125','0.125','0.126','0.126')
    FsMargin=Arr @('0.200','0.200','0.220','0.240','0.260','0.270','0.280','0.280','0.280','0.280')
    Capex=Arr @('0.0045','0.0045','0.0050','0.0052','0.0055','0.0057','0.0058','0.0059','0.0060','0.0060')
    DA=Arr @('0.0075','0.0072','0.0069','0.0066','0.0064','0.0062','0.0061','0.0060','0.0060','0.0060')
    Tax=Arr @('0.245','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250','0.250')
    ICRatio=Arr @('0.979','1.020','1.015','1.000','0.990','0.990','0.990','0.985','0.985','0.985')
    InventoryRatio=Arr @('0.900','0.920','0.920','0.910','0.900','0.890','0.880','0.870','0.870','0.870')
    T1UnitAdj=@{Northeast=D '-0.020'; Southeast=D '0.000'; Florida=D '0.020'; Midwest=D '0.000'; Texas=D '-0.010'; West=D '-0.020'}
    T1AspAdj=@{Northeast=D '-0.005'; Southeast=D '0.000'; Florida=D '0.005'; Midwest=D '0.000'; Texas=D '-0.005'; West=D '0.000'}
}

[decimal[]]$debtRatePath = Arr @('0.0575','0.0575','0.0575','0.0575','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')

function Get-DiscountFactors([decimal]$rate) {
    $out = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * (1 + $rate)
        $out += ([decimal]1 / $factor)
    }
    return ,$out
}

function Build-Outcome([object]$case,[decimal]$leverage,[decimal]$discountRate,[bool]$preFade) {
    $rows = @()
    $unit = [ordered]@{}
    $asp = [ordered]@{}
    foreach ($name in $segments.Keys) { $unit[$name]=$segments[$name].Units; $asp[$name]=$segments[$name].ASP }
    [decimal]$fsPerClose = $ttmFsRevenuePerClosing
    [decimal]$priorIC = $openingInvestedCapital
    [decimal]$priorDebt = $openingHomebuildingDebt
    [decimal]$priorMortgage = $openingNetMortgageAsset
    [decimal]$priorNopat = 0
    $dfs = Get-DiscountFactors $discountRate
    [decimal]$pvOwnerCash = 0

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$homeRev = 0
        [decimal]$totalUnits = 0
        $segmentRevenue = [ordered]@{}
        foreach ($name in $segments.Keys) {
            [decimal]$ug = $case.CloseGrowth[$i]
            [decimal]$ag = $case.AspGrowth[$i]
            if ($i -eq 0) { $ug += $case.T1UnitAdj[$name]; $ag += $case.T1AspAdj[$name] }
            $unit[$name] = $unit[$name] * (1 + $ug)
            $asp[$name] = $asp[$name] * (1 + $ag)
            [decimal]$rev = $unit[$name] * $asp[$name]
            $segmentRevenue[$name] = $rev
            $homeRev += $rev
            $totalUnits += $unit[$name]
        }
        [decimal]$otherRatio = if ($i -lt 5) { D '0.0100' } else { D '0.0090' }
        [decimal]$otherRev = $homeRev * $otherRatio
        $fsPerClose = $fsPerClose * (1 + $case.FsPerCloseGrowth[$i])
        [decimal]$fsRev = $totalUnits * $fsPerClose
        [decimal]$revenue = $homeRev + $otherRev + $fsRev

        [int]$ratioIndex = $i
        if ($preFade -and $i -ge 5) { $ratioIndex = 4 }
        [decimal]$reportedGross = $case.Gross[$ratioIndex]
        [decimal]$sgaRatio = $case.Sga[$ratioIndex]
        [decimal]$fsMargin = $case.FsMargin[$ratioIndex]
        [decimal]$capexRatio = $case.Capex[$ratioIndex]
        [decimal]$daRatio = $case.DA[$ratioIndex]
        [decimal]$taxRate = $case.Tax[$ratioIndex]
        [decimal]$icRatio = $case.ICRatio[$ratioIndex]
        [decimal]$inventoryRatio = $case.InventoryRatio[$ratioIndex]

        [decimal]$interest = $priorDebt * $debtRatePath[$i]
        [decimal]$operatingHomeGross = $homeRev * ($reportedGross + $interestInReportedGrossMargin)
        [decimal]$landOtherGross = $otherRev * $landOtherGrossMargin
        [decimal]$fsPretax = $fsRev * $fsMargin
        [decimal]$sga = $homeRev * $sgaRatio
        [decimal]$preInterestPretax = $operatingHomeGross + $landOtherGross + $fsPretax - $sga
        [decimal]$pretax = $preInterestPretax - $interest
        [decimal]$tax = $pretax * $taxRate
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $preInterestPretax * (1 - $taxRate)
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$sbc = $revenue * $sbcMargin

        [decimal]$endingIC = $revenue * $icRatio
        [decimal]$endingMortgage = $fsRev * $mortgageNetAssetToFsRevenue
        [decimal]$otherReinvestment = $endingMortgage - $priorMortgage
        [decimal]$netInvestment = $endingIC - $priorIC
        [decimal]$workingCapitalInvestment = $netInvestment - ($capex - $da) - $otherReinvestment
        [decimal]$netBorrowing = $leverage * $netInvestment
        [decimal]$endingDebt = MaxD 0 ($priorDebt + $netBorrowing)
        # If debt would otherwise go below zero, actual net borrowing is capped at repayment of opening debt.
        $netBorrowing = $endingDebt - $priorDebt
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$inventory = $homeRev * $inventoryRatio
        [decimal]$otherNetOperatingAssets = $endingIC - $inventory - $endingMortgage
        [decimal]$operatingCommonCapital = $endingIC - $endingDebt

        $row = [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            SegmentRevenue=$segmentRevenue; Closings=$totalUnits; HomeRevenue=$homeRev; OtherRevenue=$otherRev; FSRevenue=$fsRev; Revenue=$revenue
            ReportedGrossMargin=$reportedGross; OperatingHomeGross=$operatingHomeGross; LandOtherGross=$landOtherGross; SGA=$sga; FSPretax=$fsPretax; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; NOPAT=$nopat
            DA=$da; Capex=$capex; SBC=$sbc; WCInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            Inventory=$inventory; NetMortgageAsset=$endingMortgage; OtherNetOperatingAssets=$otherNetOperatingAssets; InvestedCapital=$endingIC; Debt=$endingDebt; OperatingCommonCapital=$operatingCommonCapital
            ICRatio=$icRatio; InventoryRatio=$inventoryRatio; CapexRatio=$capexRatio; DARatio=$daRatio; TaxRate=$taxRate; PreInterestPretax=$preInterestPretax
        }
        $rows += $row
        $pvOwnerCash += $ownerCash * $dfs[$i]
        $priorIC=$endingIC; $priorDebt=$endingDebt; $priorMortgage=$endingMortgage; $priorNopat=$nopat
    }

    $last = $rows[9]
    [decimal]$g = $case.G
    [decimal]$termHomeRev = $last.HomeRevenue * (1 + $g)
    [decimal]$termOtherRev = $last.OtherRevenue * (1 + $g)
    [decimal]$termFsRev = $last.FSRevenue * (1 + $g)
    [decimal]$termRevenue = $termHomeRev + $termOtherRev + $termFsRev
    [int]$termIndex = if ($preFade) { 4 } else { 9 }
    [decimal]$termGross = $case.Gross[$termIndex]
    [decimal]$termSgaRatio = $case.Sga[$termIndex]
    [decimal]$termFsMargin = $case.FsMargin[$termIndex]
    [decimal]$termTaxRate = $case.Tax[$termIndex]
    [decimal]$termDA = $termRevenue * $case.DA[$termIndex]
    [decimal]$termCapex = $termRevenue * $case.Capex[$termIndex]
    [decimal]$termInterest = $last.Debt * $debtRatePath[9]
    [decimal]$termPreInterestPretax = $termHomeRev * ($termGross + $interestInReportedGrossMargin) + $termOtherRev * $landOtherGrossMargin + $termFsRev * $termFsMargin - $termHomeRev * $termSgaRatio
    [decimal]$termPretax = $termPreInterestPretax - $termInterest
    [decimal]$termTax = $termPretax * $termTaxRate
    [decimal]$termNI = $termPretax - $termTax
    [decimal]$termNOPAT = $termPreInterestPretax * (1 - $termTaxRate)
    [decimal]$termIC = $last.InvestedCapital * (1 + $g)
    [decimal]$termMortgage = $last.NetMortgageAsset * (1 + $g)
    [decimal]$termOtherReinvestment = $termMortgage - $last.NetMortgageAsset
    [decimal]$termNetInvestment = $termIC - $last.InvestedCapital
    [decimal]$termWC = $termNetInvestment - ($termCapex - $termDA) - $termOtherReinvestment
    [decimal]$termNetBorrowing = $leverage * $termNetInvestment
    [decimal]$termOwnerCash = $termNI + $termDA - $termCapex - $termWC - $termOtherReinvestment + $termNetBorrowing
    [decimal]$terminalValue = $termOwnerCash / ($discountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $dfs[9]
    [decimal]$equityValue = $pvOwnerCash + $pvTerminal + $excessAssets
    [decimal]$perShareUnfloored = $equityValue / $shares
    [decimal]$perShare = MaxD 0 $perShareUnfloored
    [decimal]$reinvestmentRate = $termNetInvestment / $termNOPAT
    [decimal]$impliedRonic = $g / $reinvestmentRate
    [decimal]$balanceSheetRonic = ($termNOPAT - $last.NOPAT) / ($termIC - $last.InvestedCapital)

    return [pscustomobject]@{
        Case=$case; Rows=$rows; PVOwnerCash=$pvOwnerCash; TerminalRevenue=$termRevenue; TerminalNI=$termNI; TerminalDA=$termDA; TerminalCapex=$termCapex; TerminalWC=$termWC; TerminalOtherReinvestment=$termOtherReinvestment; TerminalNetInvestment=$termNetInvestment; TerminalNetBorrowing=$termNetBorrowing; TerminalOwnerCash=$termOwnerCash; TerminalNOPAT=$termNOPAT; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShareUnfloored=$perShareUnfloored; PerShare=$perShare; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; BalanceSheetRONIC=$balanceSheetRonic; DiscountRate=$discountRate; Leverage=$leverage; PreFade=$preFade
    }
}

$results = [ordered]@{}
foreach ($id in $cases.Keys) {
    $base = Build-Outcome $cases[$id] $L $r $false
    $zero = Build-Outcome $cases[$id] (D '0') $r $false
    $lowRate = Build-Outcome $cases[$id] $L ($r - (D '0.01')) $false
    $highRate = Build-Outcome $cases[$id] $L ($r + (D '0.01')) $false
    $prefade = Build-Outcome $cases[$id] $L $r $true
    $results[$id] = [pscustomobject]@{Base=$base; ZeroBorrow=$zero; LowRate=$lowRate; HighRate=$highRate; PreFade=$prefade}
}

foreach ($id in $results.Keys) {
    $bundle=$results[$id]; $res=$bundle.Base
    Write-Output ("`n{0} {1}: annual schedule (USDm except closings and margins)" -f $id,$res.Case.Name)
    Write-Output 'P | End date | Closings | Revenue | Reported gross | Operating home gross | SG&A | FS PBT | Interest | Pretax | Tax | NI | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash'
    foreach ($x in $res.Rows) {
        Write-Output ("{0} | {1} | {2:N0} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17}" -f $x.Period,$x.EndDate,$x.Closings,(F $x.Revenue),(P $x.ReportedGrossMargin),(F $x.OperatingHomeGross),(F $x.SGA),(F $x.FSPretax),(F $x.Interest),(F $x.Pretax),(F $x.Tax),(F $x.NetIncome),(F $x.DA),(F $x.Capex),(F $x.WCInvestment),(F $x.OtherReinvestment),(F $x.NetBorrowing),(F $x.OwnerCash))
    }
    Write-Output 'P | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services'
    foreach ($x in $res.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8}" -f $x.Period,(F $x.SegmentRevenue.Northeast),(F $x.SegmentRevenue.Southeast),(F $x.SegmentRevenue.Florida),(F $x.SegmentRevenue.Midwest),(F $x.SegmentRevenue.Texas),(F $x.SegmentRevenue.West),(F $x.OtherRevenue),(F $x.FSRevenue))
    }
    Write-Output 'P | Inventory | Net mortgage asset | Other net op. assets | Invested capital | Debt | Operating common capital'
    foreach ($x in $res.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $x.Period,(F $x.Inventory),(F $x.NetMortgageAsset),(F $x.OtherNetOperatingAssets),(F $x.InvestedCapital),(F $x.Debt),(F $x.OperatingCommonCapital))
    }
    Write-Output ("Terminal: revenue={0}; NI={1}; D&A={2}; capex={3}; WC inv={4}; other inv={5}; net investment={6}; net borrowing={7}; owner cash={8}; reinvestment rate={9}; g/reinvestment={10}; balance-sheet RONIC={11}" -f (F $res.TerminalRevenue),(F $res.TerminalNI),(F $res.TerminalDA),(F $res.TerminalCapex),(F $res.TerminalWC),(F $res.TerminalOtherReinvestment),(F $res.TerminalNetInvestment),(F $res.TerminalNetBorrowing),(F $res.TerminalOwnerCash),(P $res.ReinvestmentRate),(P $res.ImpliedRONIC),(P $res.BalanceSheetRONIC))
    Write-Output ("Valuation: PV explicit={0}; PV terminal={1}; excess assets={2}; equity={3}; per share={4}; zero-net-borrowing={5}; r-100bp={6}; r+100bp={7}; pre-fade-ratios={8}" -f (F $res.PVOwnerCash),(F $res.PVTerminal),(F $excessAssets),(F $res.EquityValue),$res.PerShare.ToString('N2'),$bundle.ZeroBorrow.PerShare.ToString('N2'),$bundle.LowRate.PerShare.ToString('N2'),$bundle.HighRate.PerShare.ToString('N2'),$bundle.PreFade.PerShare.ToString('N2'))
}

# O5 is valued on a two-year restructuring/liquidation mechanism rather than statements.
[decimal]$o5Probability = D '0.01'
[decimal]$o5Burn = D '-1500.000'
[decimal]$restrictedCash = D '38.125'
[decimal]$minimumOperatingCash = D '1000.000'
[decimal]$inventory = D '14090.509'
[decimal]$unconsolidatedInvestments = D '141.741'
[decimal]$otherAssets = D '2303.038'
[decimal]$operatingLiabilities = (D '747.157') + (D '515.886') + (D '469.179') + (D '1464.582')
[decimal]$windDownCost = D '1500.000'

function O5-Value([decimal]$inventoryRecovery,[decimal]$rate) {
    [decimal]$grossRecovery = $inventory * $inventoryRecovery + $minimumOperatingCash + $restrictedCash + $openingNetMortgageAsset + $unconsolidatedInvestments * (D '0.50') + $otherAssets * (D '0.25')
    [decimal]$commonRecovery = MaxD 0 ($grossRecovery - $operatingLiabilities - $openingHomebuildingDebt - $windDownCost)
    [decimal]$factor1 = 1 + $rate
    [decimal]$factor2 = $factor1 * (1 + $rate)
    [decimal]$equity = $o5Burn / $factor1 + $commonRecovery / $factor2 + $excessAssets
    [decimal]$unfloored = $equity / $shares
    [decimal]$perShare = MaxD 0 $unfloored
    return [pscustomobject]@{GrossRecovery=$grossRecovery; CommonRecovery=$commonRecovery; Equity=$equity; Unfloored=$unfloored; PerShare=$perShare}
}
$o5=O5-Value (D '0.50') $r
$o5Low=O5-Value (D '0.40') $r
$o5High=O5-Value (D '0.60') $r
$o5RateLow=O5-Value (D '0.50') ($r-(D '0.01'))
$o5RateHigh=O5-Value (D '0.50') ($r+(D '0.01'))
Write-Output "`nO5 Financing break: restructuring mechanism"
Write-Output ("Period-1 owner funding={0}; gross liquidation proceeds at 50% inventory recovery={1}; senior/operating claims={2}; wind-down={3}; common recovery at end period 2={4}; excess assets at date={5}; unfloored/share={6}; floored/share={7}" -f (F $o5Burn),(F $o5.GrossRecovery),(F ($operatingLiabilities+$openingHomebuildingDebt)),(F $windDownCost),(F $o5.CommonRecovery),(F $excessAssets),$o5.Unfloored.ToString('N2'),$o5.PerShare.ToString('N2'))
Write-Output ("O5 sensitivity: 40% inventory recovery={0}/share; 60%={1}/share; r-100bp={2}; r+100bp={3}" -f $o5Low.PerShare.ToString('N2'),$o5High.PerShare.ToString('N2'),$o5RateLow.PerShare.ToString('N2'),$o5RateHigh.PerShare.ToString('N2'))

[decimal]$weighted = 0
foreach ($id in $cases.Keys) { $weighted += $cases[$id].Probability * $results[$id].Base.PerShare }
$weighted += $o5Probability * $o5.PerShare
[decimal]$probSum = $o5Probability
foreach ($id in $cases.Keys) { $probSum += $cases[$id].Probability }
if ([math]::Abs([double]($probSum - [decimal]1)) -gt 0.000000001) { throw "Probability sum failure: $probSum" }
Write-Output "`nOutcome table"
foreach ($id in $cases.Keys) { Write-Output ("{0} | {1} | {2} | {3}" -f $id,$cases[$id].Name,(P $cases[$id].Probability),$results[$id].Base.PerShare.ToString('N2')) }
Write-Output ("O5 | Financing break | {0} | {1}" -f (P $o5Probability),$o5.PerShare.ToString('N2'))
Write-Output ("Weighted scenario value | probability {0} | per share {1}" -f (P $probSum),$weighted.ToString('N2'))
