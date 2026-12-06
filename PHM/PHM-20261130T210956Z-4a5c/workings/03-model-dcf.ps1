param([ValidateSet('All','Summary','A','B','C','D')][string]$View = 'All')
$ErrorActionPreference = 'Stop'

# USD millions except counts, $000s per closing in the presentation, and rates as decimals.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$shares = [decimal]185.291754
$tax = [decimal]0.245
$coupon = [decimal]0.058
$openingCash = [decimal]1369.902
$minimumCash = [decimal]500
$restricted = [decimal]38.125
$inventory = [decimal]14090.509
$mortgageLoans = [decimal]433.947
$warehouse = [decimal]383.245
$otherAssets = [decimal]2303.038
$goodwill = [decimal]40.377
$intangibles = [decimal]21.973
$dta = [decimal]45.294
$jv = [decimal]141.741
$ppe = [decimal]238.600
$ap = [decimal]747.157
$customerDeposits = [decimal]515.886
$deferredTaxLiabilities = [decimal]469.179
$accrued = [decimal]1464.582
$corporateDebt = [decimal]1783.504
$principal = [decimal]1800
$landNotes = [decimal]25.392
$filedEquity = [decimal]13095.961
$octoberDividend = [decimal]48.632
$priorFyRepurchaseCash = [decimal]1199.996
$priorNineMonthRepurchaseCash = [decimal]900
$stubRepurchaseMonths = [decimal]1
$q4Cfo = [decimal]1000 - [decimal]636.966
$stubOctNov = [decimal]0.60
$nextJanNov = [decimal]0.89
$priorQ4OtherWc = [decimal]169.478
$stubJv = [decimal]3
$otherRevenueRatio = [decimal]0.010
$otherGrossMargin = [decimal]0.10
$jvYield = [decimal]0.025
$cashRatio = [decimal]0.032
$restrictedRatio = [decimal]0.0025
$netMortgageRatio = [decimal]0.008
$mortgagePrincipalToAsp = [decimal]0.77
$sbcRatio = [decimal]0.0035
$standardJvRatio = [decimal]0.009
$stateCredit = [decimal[]]@(4,4,4,4,2,2,2,2,0,0)
$taper = [decimal[]]@(1,1,.9,.8,.65,.5,.35,.2,0)
$q4Closings = [decimal]7250
$q4Asp = [decimal]0.555
$q4ReportedHomeGross = [decimal]0.2425
$q4HomeInterest = [decimal]0.0075
$q4Sga = [decimal]0.103
$q4Fs = [decimal[]]@(.79,.85,.034,.0063,.37)
$q4OptionLoss = [decimal]0.003
$q4Capex = [decimal]0.0070
$q4DA = [decimal]0.0071

# PulteGroup FY2025 10-K and Q3 2026 10-Q, Item 7/Item 2 segment tables.
$homeInputs = @'
Name,Units9M26,Revenue9M26,UnitsQ326,RevenueQ326,UnitsFY25,Units9M25
Northeast,955,666.061,363,254.573,1649,1198
Southeast,3903,2002.088,1305,681.534,5598,4039
Florida,5468,3070.529,1904,1102.778,7442,5464
Midwest,3347,1827.794,1197,664.353,5026,3675
Texas,2976,1089.470,989,361.579,4352,3330
West,3326,2316.177,1118,794.213,5505,4045
'@ | ConvertFrom-Csv
$cases = [ordered]@{
    A = @{
        Name='Del Webb Premium'; Probability=[decimal]0.35; Growth=[decimal]0.025; Return=[decimal]0.12
        FY27Vol=[decimal[]]@(0,.025,.05,.02,-.015,-.04)
        FY27Asp=[decimal[]]@(.012,.008,.018,.010,-.015,-.012)
        VolumeTilt=[decimal[]]@(0,.006,.012,.002,-.005,-.006)
        PriceTilt=[decimal[]]@(0,.001,.004,0,-.002,-.002)
        Volume=[decimal[]]@(.027,.035,.032,.027,.023,.018,.015,.012,.010)
        Price=[decimal[]]@(.018,.020,.021,.021,.020,.019,.018,.017,.016)
        PriceSpread=[decimal[]]@(.002,.008,.015,.020,.021,.020,.018,.017,.016,.015)
        BuildSpread=[decimal[]]@(.002,.004,.007,.008,.009,.009,.008,.008,.008,.008)
        LandSpread=[decimal[]]@(-.001,.001,0,0,-.002,-.003,-.002,-.002,-.002,-.002)
        Sga=[decimal[]]@(.105,.103,.100,.098,.096,.0955,.0955,.0955,.096,.0965)
        OptionLoss=[decimal[]]@(.0028,.0027,.0026,.0025,.0025,.0025,.0025,.0025,.0025,.0025)
        Capex=[decimal[]]@(.0073,.0073,.0074,.0075,.0076,.0075,.0074,.0073,.0072,.0072)
        DA=[decimal[]]@(.0071,.0071,.0071,.0072,.0072,.0072,.0071,.0071,.0070,.0070)
        Inventory=[decimal[]]@(.890,.875,.865,.855,.850,.850,.855,.860,.865,.870)
        Other=[decimal[]]@(-.067,-.067,-.068,-.068,-.069,-.069,-.069,-.069,-.069,-.069)
        Jv=[decimal[]]@(.009,.009,.009,.009,.009,.009,.009,.009,.009,.009)
        Fs=[decimal[]]@(.76,.85,.0345,.0063,.39)
    }
    B = @{
        Name='Competitive Builder'; Probability=[decimal]0.55; Growth=[decimal]0.0225; Return=$null
        FY27Vol=[decimal[]]@(-.030,-.010,.015,.005,-.040,-.055)
        FY27Asp=[decimal[]]@(-.005,-.008,0,0,-.020,-.020)
        VolumeTilt=[decimal[]]@(0,.002,.003,.003,-.003,-.004)
        PriceTilt=[decimal[]]@(0,0,.001,.001,-.001,-.001)
        Volume=[decimal[]]@(.005,.012,.018,.017,.014,.010,.008,.007,.006)
        Price=[decimal[]]@(.010,.013,.015,.017,.017,.017,.017,.017,.016)
        PriceSpread=[decimal[]]@(-.006,-.008,-.005,-.002,0,.001,.001,.001,0,0)
        BuildSpread=[decimal[]]@(.002,.002,.003,.004,.004,.004,.004,.004,.004,.004)
        LandSpread=[decimal[]]@(-.002,-.002,-.003,-.002,-.002,-.002,-.001,-.002,-.002,-.002)
        Sga=[decimal[]]@(.107,.108,.106,.104,.102,.101,.101,.102,.102,.102)
        OptionLoss=[decimal[]]@(.0032,.0035,.0035,.0033,.0031,.0030,.0030,.0030,.0030,.0030)
        Capex=[decimal[]]@(.0070,.0068,.0068,.0069,.0070,.0069,.0069,.0068,.0068,.0068)
        DA=[decimal[]]@(.0071,.0070,.0069,.0069,.0068,.0068,.0068,.0067,.0067,.0067)
        Inventory=[decimal[]]@(.910,.920,.910,.895,.885,.880,.880,.885,.885,.885)
        Other=[decimal[]]@(-.067,-.066,-.066,-.067,-.067,-.067,-.067,-.067,-.067,-.067)
        Jv=[decimal[]]@(.009,.009,.009,.009,.009,.009,.009,.009,.009,.009)
        Fs=[decimal[]]@(.79,.84,.0330,.0062,.35)
    }
    C = @{
        Name='Contracted Lot Model'; Probability=[decimal]0.08; Growth=[decimal]0.025; Return=$null
        FY27Vol=[decimal[]]@(-.040,-.010,0,0,-.035,-.050)
        FY27Asp=[decimal[]]@(-.004,-.008,0,0,-.018,-.018)
        VolumeTilt=[decimal[]]@(-.004,.007,.004,.002,.010,-.008)
        PriceTilt=[decimal[]]@(0,0,0,0,0,0)
        Volume=[decimal[]]@(-.015,.005,.020,.028,.028,.023,.018,.013,.010)
        Price=[decimal[]]@(.008,.012,.013,.015,.016,.017,.017,.016,.016)
        PriceSpread=[decimal[]]@(-.004,-.004,-.004,-.004,-.004,-.004,-.004,-.004,-.004,-.004)
        BuildSpread=[decimal[]]@(.002,.002,.004,.005,.005,.006,.007,.008,.008,.008)
        LandSpread=[decimal[]]@(-.0025,-.007,-.013,-.018,-.019,-.019,-.019,-.019,-.019,-.019)
        Sga=[decimal[]]@(.106,.106,.104,.102,.100,.098,.097,.097,.097,.097)
        OptionLoss=[decimal[]]@(.0032,.0040,.0050,.0050,.0045,.0040,.0037,.0035,.0035,.0035)
        Capex=[decimal[]]@(.0072,.0072,.0071,.0069,.0068,.0067,.0067,.0066,.0066,.0066)
        DA=[decimal[]]@(.0071,.0071,.0070,.0069,.0068,.0068,.0067,.0066,.0065,.0065)
        Inventory=[decimal[]]@(.900,.865,.820,.765,.700,.655,.620,.600,.590,.590)
        Other=[decimal[]]@(-.067,-.066,-.064,-.060,-.056,-.053,-.050,-.049,-.049,-.049)
        Jv=[decimal[]]@(.009,.009,.0085,.008,.0075,.007,.007,.007,.007,.007)
        Fs=[decimal[]]@(.79,.84,.0335,.0062,.36)
    }
}

# PHM annual 10-Ks 2023-2025 and September 2025/2026 10-Qs.
$historicalCapital = @'
Date,Equity,SeniorNotes,Cash,DividendPayable
Dec22,8914.098,1990.299,1053.104,0
Dec23,10383.257,1891.252,1806.583,0
Dec24,12121.964,1582.820,1613.327,0
Dec25,12985.442,1583.913,1980.869,0
Sep25,12826.037,1583.640,1451.532,43.451
'@ | ConvertFrom-Csv
$historicalIncome = @'
Period,Start,End,OperatingProxy,ReserveRelease,OptionLoss,ReleasedInterest,OrdinaryJV,OrdinaryAmortization
FY23,Dec22,Dec23,3406.843,130.841,23.512,124.224,4.561,10.538
FY24,Dec23,Dec24,3899.929,333.853,18.266,111.534,4.701,10.034
FY25,Dec24,Dec25,2998.676,42.298,48.442,122.112,4.147,9.293
TTM,Sep25,Sep26,2417.643,47.146,45.059,117.335,2.883,6.562
'@ | ConvertFrom-Csv

$distressProbability = [decimal]0.02
$distressCash = [decimal]250
$distressInventoryRecovery = [decimal]0.30
$distressMortgageRecovery = [decimal]0.93
$distressJvRecovery = [decimal]0.20
$distressOtherRecovery = [decimal]0.15
$distressAdministration = [decimal]600
$fadeIndex = 4
$hundredBp = [decimal]0.01
$r = $treasury + $erp

# Check end-period discounting and the owner cash-flow formula before using either.
$knownFactor = [decimal]1
foreach ($period in 1..2) { $knownFactor *= [decimal]1.10 }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Discount check failed.' }
if ([decimal]30 + [decimal]5 - [decimal]8 - [decimal]4 - [decimal]2 + [decimal]1 -ne [decimal]22) { throw 'Cash flow check failed.' }

function Get-FinancialServices([decimal]$units, [decimal]$homeSales, [decimal[]]$assumptions) {
    $loans = $units * $assumptions[0] * $assumptions[1]
    $loanPrincipal = $loans * ($homeSales / $units) * $mortgagePrincipalToAsp
    $revenue = $loanPrincipal * $assumptions[2] + $homeSales * $assumptions[3]
    [pscustomobject]@{ Principal=$loanPrincipal; Loans=$loans; Revenue=$revenue; Cost=$revenue * (1 - $assumptions[4]) }
}

$quarterHomes = for ($i = 0; $i -lt $homeInputs.Count; $i++) {
    $region = $homeInputs[$i]
    $priorQuarterUnits = [decimal]$region.UnitsFY25 - [decimal]$region.Units9M25
    [pscustomobject]@{
        Units=$q4Closings * (([decimal]$region.Units9M26 / [decimal]19975 + $priorQuarterUnits / [decimal]7821) / [decimal]2)
        Price=[decimal]$region.RevenueQ326 / [decimal]$region.UnitsQ326
    }
}
$unscaledQuarter = [decimal]0
foreach ($region in $quarterHomes) { $unscaledQuarter += $region.Units * $region.Price }
$quarterHomeRevenue = $q4Closings * $q4Asp
foreach ($region in $quarterHomes) { $region.Price *= $quarterHomeRevenue / $unscaledQuarter }
$quarterGross = $q4ReportedHomeGross + $q4HomeInterest
$quarterFs = Get-FinancialServices $q4Closings $quarterHomeRevenue $q4Fs
$quarterRevenue = $quarterHomeRevenue * (1 + $otherRevenueRatio) + $quarterFs.Revenue
$quarterOperating = $quarterHomeRevenue * ($quarterGross - $q4Sga - $q4OptionLoss + $otherRevenueRatio * $otherGrossMargin) + $quarterFs.Revenue - $quarterFs.Cost + $jv * $jvYield / [decimal]4
$stubRevenue = $quarterRevenue * $stubOctNov
$stubNiar = ($quarterOperating * $stubOctNov - $corporateDebt * $coupon / [decimal]6) * (1 - $tax)
$stubDa = $stubRevenue * $q4DA
$stubCapex = $stubRevenue * $q4Capex
$stubSbc = $stubRevenue * $sbcRatio
$stubCfo = $q4Cfo * $stubOctNov
$stubWcInvestment = $stubNiar + $stubDa + $stubSbc - $stubCfo
$stubOtherInvestment = $priorQ4OtherWc * $stubOctNov
$stubInventoryInvestment = $stubWcInvestment - $stubOtherInvestment
$stubBuybacks = ($priorFyRepurchaseCash - $priorNineMonthRepurchaseCash) / [decimal]3 * $stubRepurchaseMonths
$openingOther = $otherAssets - $ppe + $goodwill + $intangibles - $ap - $customerDeposits - $deferredTaxLiabilities - ($accrued - $octoberDividend)
$openingNetInventory = $inventory - $landNotes
$openingNetMortgage = $mortgageLoans - $warehouse
$openingWc = $minimumCash + $restricted + $openingNetInventory + $openingNetMortgage + $openingOther + $dta
$openingIc = $openingWc + $ppe + $jv
$L = $corporateDebt / $openingIc
$excess = $openingCash + $stubCfo - $stubCapex - $stubJv - $octoberDividend - $stubBuybacks - $minimumCash
$novWc = $openingWc + $stubWcInvestment
$novPpe = $ppe + $stubCapex - $stubDa
$novJv = $jv + $stubJv
$novIc = $novWc + $novPpe + $novJv
$novEquity = $novIc - $corporateDebt
if ([math]::Abs($openingIc - ($filedEquity + $corporateDebt + $octoberDividend - ($openingCash - $minimumCash))) -gt [decimal]0.00001) { throw 'September balance failed.' }
if ([math]::Abs(($novEquity + $excess) - ($filedEquity + $stubNiar + $stubSbc - $stubBuybacks)) -gt [decimal]0.00001) { throw 'November bridge failed.' }

function Get-Case([string]$Id,[decimal]$Rate,[decimal]$LoanShare,[switch]$Freeze) {
    $case = $cases[$Id]
    $lastRevenue = [decimal]0
    $factor = [decimal]1
    $pv = [decimal]0
    $priorWc = $novWc
    $priorPpe = $novPpe
    $priorJv = $novJv
    $priorDta = $dta
    $priorDebt = $corporateDebt
    $priorEquity = $novEquity
    $rows = [System.Collections.Generic.List[object]]::new()
    $regions = [System.Collections.Generic.List[object]]::new()
    for ($p = 0; $p -lt 10; $p++) {
        $volume = [decimal]0
        $homeSales = [decimal]0
        $decVolume = [decimal]0
        $decHome = [decimal]0
        for ($i = 0; $i -lt $homeInputs.Count; $i++) {
            if ($p -eq 0) {
                $reg = $homeInputs[$i]
                $q = $quarterHomes[$i]
                $fullUnits = [decimal]$reg.Units9M26 + $q.Units
                $fullSales = [decimal]$reg.Revenue9M26 + $q.Units * $q.Price
                $decUnits = $q.Units * (1 - $stubOctNov)
                $decSales = $decUnits * $q.Price
                $janNovUnits = $fullUnits * (1 + $case.FY27Vol[$i]) * $nextJanNov
                $janNovPrice = ($fullSales / $fullUnits) * (1 + $case.FY27Asp[$i])
                $regionUnits = $decUnits + $janNovUnits
                $regionSales = $decSales + $janNovUnits * $janNovPrice
                $regions.Add([pscustomobject]@{ Units=$regionUnits; Price=$regionSales / $regionUnits })
                $decVolume += $decUnits
                $decHome += $decSales
            } else {
                $regPrior = $regions[$i]
                $regionUnits = $regPrior.Units * (1 + $case.Volume[$p-1] + $case.VolumeTilt[$i] * $taper[$p-1])
                $regionPrice = $regPrior.Price * (1 + $case.Price[$p-1] + $case.PriceTilt[$i] * $taper[$p-1])
                $regions[$i] = [pscustomobject]@{ Units=$regionUnits; Price=$regionPrice }
            }
            $volume += $regions[$i].Units
            $homeSales += $regions[$i].Units * $regions[$i].Price
        }
        $ratios = $p
        if ($Freeze -and $p -gt $fadeIndex) { $ratios = $fadeIndex }
        $baseGross = $quarterGross + $case.PriceSpread[$p] + $case.BuildSpread[$p] + $case.LandSpread[$p]
        $fs = Get-FinancialServices $volume $homeSales $case.Fs
        $gross = $homeSales * $baseGross
        $sga = $homeSales * $case.Sga[$p]
        $optionLoss = $homeSales * $case.OptionLoss[$p]
        if ($p -eq 0) {
            $decFs = Get-FinancialServices $decVolume $decHome $q4Fs
            $janNovFs = Get-FinancialServices ($volume - $decVolume) ($homeSales - $decHome) $case.Fs
            $fs = [pscustomobject]@{ Revenue=$decFs.Revenue+$janNovFs.Revenue; Cost=$decFs.Cost+$janNovFs.Cost; Principal=$decFs.Principal+$janNovFs.Principal; Loans=$decFs.Loans+$janNovFs.Loans }
            $gross = $decHome * $quarterGross + ($homeSales - $decHome) * $baseGross
            $sga = $decHome * $q4Sga + ($homeSales - $decHome) * $case.Sga[$p]
            $optionLoss = $decHome * $q4OptionLoss + ($homeSales - $decHome) * $case.OptionLoss[$p]
        }
        $otherSales = $homeSales * $otherRevenueRatio
        $revenue = $homeSales + $otherSales + $fs.Revenue
        $sbc = $revenue * $sbcRatio
        $operating = $gross + $otherSales * $otherGrossMargin + $fs.Revenue - $fs.Cost - $sga - $optionLoss + $priorJv * $jvYield
        if ($Freeze -and $p -gt $fadeIndex) { $operating = $rows[$fadeIndex].Margin * $revenue }
        $interest = $priorDebt * $coupon
        $pretax = $operating - $interest
        $taxExpense = $pretax * $tax
        $income = $pretax - $taxExpense
        $da = $revenue * $case.DA[$ratios]
        $capex = $revenue * $case.Capex[$ratios]
        $opCash = $revenue * $cashRatio
        $opRestricted = $homeSales * $restrictedRatio
        $opInv = $homeSales * $case.Inventory[$ratios]
        $opMortgage = $fs.Principal * $netMortgageRatio
        $opOther = $homeSales * $case.Other[$ratios]
        $closeDta = $priorDta - $stateCredit[$p]
        $closeWc = $opCash + $opRestricted + $opInv + $opMortgage + $opOther + $closeDta
        $wcInvestment = $closeWc - $priorWc
        $closePpe = $priorPpe + $capex - $da
        $closeJv = $homeSales * $case.Jv[$p]
        $jvInvestment = $closeJv - $priorJv
        $netInvestment = $capex - $da + $wcInvestment + $jvInvestment
        $borrowing = [math]::Max(-$priorDebt, $LoanShare * $netInvestment)
        $closeDebt = $priorDebt + $borrowing
        $ownerCash = $income - $netInvestment + $borrowing
        $closeEquity = $priorEquity + $income - $ownerCash
        $closeIc = $closeWc + $closePpe + $closeJv
        if ([math]::Abs($closeIc - $closeDebt - $closeEquity) -gt [decimal]0.00001) { throw "Balance failed in $Id period $($p+1)." }
        if ($closePpe -le 0 -or $closeDta -lt 0) { throw "Negative asset in $Id period $($p+1)." }
        $factor *= 1 + $Rate
        $pvCash = $ownerCash / $factor
        $pv += $pvCash
        $revenueGrowth = $null
        if ($p -gt 0) { $revenueGrowth = $revenue / $lastRevenue - 1 }
        $row = [ordered]@{
            Year=$p+1; Units=$volume; Asp=$homeSales/$volume; Revenue=$revenue; Growth=$revenueGrowth; Home=$homeSales; OtherSales=$otherSales; FsSales=$fs.Revenue; Loans=$fs.Loans
            Gross=$gross; Sga=$sga; Sbc=$sbc; OptionLoss=$optionLoss; FsCost=$fs.Cost; Ebit=$operating; Margin=$operating/$revenue
            Interest=$interest; Tax=$taxExpense; NetIncome=$income; DA=$da; Capex=$capex; WCInv=$wcInvestment; OtherInv=$jvInvestment; NetInv=$netInvestment; Borrow=$borrowing; FCFE=$ownerCash; PV=$pvCash
            OpCash=$opCash; Restricted=$opRestricted; NetInvAsset=$opInv; NetMortgage=$opMortgage; NetOther=$opOther; DTA=$closeDta; WC=$closeWc; PPE=$closePpe; JV=$closeJv; IC=$closeIc; Debt=$closeDebt; Equity=$closeEquity
        }
        for ($i = 0; $i -lt $homeInputs.Count; $i++) { $row[$homeInputs[$i].Name] = $regions[$i].Units * $regions[$i].Price }
        $rows.Add([pscustomobject]$row)
        $lastRevenue = $revenue
        $priorWc = $closeWc
        $priorPpe = $closePpe
        $priorJv = $closeJv
        $priorDta = $closeDta
        $priorDebt = $closeDebt
        $priorEquity = $closeEquity
    }
    $last = $rows[9]
    $terminalReturn = $Rate
    if ($null -ne $case.Return) { $terminalReturn = $case.Return }
    $g = $case.Growth
    if ($Rate -le $g -or $terminalReturn -le $g -or [math]::Abs($last.Growth - $g) -gt [decimal]0.02) { throw "Terminal conditions failed in $Id. r=$Rate R=$terminalReturn g=$g growth=$($last.Growth) P9=$($rows[8].Revenue) P10=$($last.Revenue) vol=$($last.Units) asp=$($last.Asp)." }
    $p11Operating = $last.Ebit * (1 + $g)
    $p11Interest = $last.Debt * $coupon
    $p11Nopat = $p11Operating * (1 - $tax)
    $p11Ni = ($p11Operating - $p11Interest) * (1 - $tax)
    $p11NetInvestment = $p11Nopat * $g / $terminalReturn
    $p11RatioInvestment = ($last.WC - $last.DTA + $last.JV) * $g + ($last.Capex - $last.DA) * (1 + $g)
    $p11Borrowing = $LoanShare * $p11NetInvestment
    $p11CashFlow = $p11Ni - $p11NetInvestment + $p11Borrowing
    $tv = $p11CashFlow / ($Rate - $g)
    $pvTv = $tv / $factor
    $equity = $pv + $pvTv + $excess
    [pscustomobject]@{
        Rows=$rows; G=$g; R=$terminalReturn; ReinvestmentRate=$g/$terminalReturn
        P11EBIT=$p11Operating; P11Interest=$p11Interest; P11NOPAT=$p11Nopat; P11NI=$p11Ni; P11NetInv=$p11NetInvestment; P11Borrow=$p11Borrowing; P11FCFE=$p11CashFlow; P11RatioInvestment=$p11RatioInvestment
        TV=$tv; PVTV=$pvTv; PV=$pv; Equity=$equity; Raw=$equity/$shares; PerShare=[math]::Max([decimal]0,$equity/$shares)
    }
}

$recoveredMortgage = $mortgageLoans * $distressMortgageRecovery - $warehouse
$recoveredAssets = $distressCash + $restricted + $inventory * $distressInventoryRecovery + $recoveredMortgage + $jv * $distressJvRecovery + $otherAssets * $distressOtherRecovery
$distressClaims = $ap + $customerDeposits + ($accrued - $octoberDividend) + $landNotes + $principal + $distressAdministration
$distressRaw = $recoveredAssets - $distressClaims
$distressValue = [math]::Max([decimal]0,$distressRaw) / $shares

function Write-Table($Rows,[string[]]$Fields) {
    $Fields -join '|'
    foreach ($row in $Rows) {
        $values = foreach ($field in $Fields) {
            $value = $row.$field
            if ($null -eq $value) { '-' }
            elseif ($field -in 'Margin','Growth') { '{0:F2}%' -f ($value * 100) }
            elseif ($field -in 'Year','Units','Loans') { '{0:F0}' -f $value }
            elseif ($field -eq 'Asp') { '{0:F1}' -f ($value * 1000) }
            else { '{0:F1}' -f $value }
        }
        $values -join '|'
    }
}

if ($View -in 'All','Summary') {
    'r={0}; L={1}; shares={2}; excess={3:F3}; September IC={4:F3}; November IC={5:F3}' -f $r,$L,$shares,$excess,$openingIc,$novIc
    'Stub: Q4 revenue {0:F3}, EBIT {1:F3}, Oct-Nov NI {2:F3}, CFO {3:F3}, D&A {4:F3}, capex {5:F3}, SBC {6:F3}, WCI {7:F3}, other WC {8:F3}, inventory change {9:F3}, buybacks {10:F3}' -f $quarterRevenue,$quarterOperating,$stubNiar,$stubCfo,$stubDa,$stubCapex,$stubSbc,$stubWcInvestment,$stubOtherInvestment,$stubInventoryInvestment,$stubBuybacks
    'November: cash {0:F3}; operating WC {1:F3}; productive assets {2:F3}; JV {3:F3}; debt {4:F3}; operating equity {5:F3}; total equity {6:F3}' -f ($minimumCash+$excess),$novWc,$novPpe,$novJv,$corporateDebt,$novEquity,($novEquity+$excess)
    $capital = @{ Sep26=$openingIc }
    foreach ($item in $historicalCapital) {
        $capital[$item.Date] = [decimal]$item.Equity + [decimal]$item.SeniorNotes - ([decimal]$item.Cash - $minimumCash) + [decimal]$item.DividendPayable
    }
    foreach ($item in $historicalIncome) {
        $ebit = [decimal]$item.OperatingProxy - [decimal]$item.ReserveRelease - [decimal]$item.OptionLoss + [decimal]$item.ReleasedInterest + [decimal]$item.OrdinaryJV - [decimal]$item.OrdinaryAmortization
        $averageCapital = ($capital[$item.Start] + $capital[$item.End]) / [decimal]2
        '{0} normalized EBIT {1:F3}; opening/closing IC {2:F3}/{3:F3}; normalized ROIC {4:P2}' -f $item.Period,$ebit,$capital[$item.Start],$capital[$item.End],($ebit*(1-$tax)/$averageCapital)
    }
}

$probabilityTotal = $distressProbability
$weighted = $distressProbability * $distressValue
foreach ($id in $cases.Keys) {
    $model = Get-Case $id $r $L
    $probability = $cases[$id].Probability
    $probabilityTotal += $probability
    $weighted += $probability * $model.PerShare
    if ($View -ne 'All' -and $View -ne 'Summary' -and $View -ne $id) { continue }
    "{0} {1}: probability {2:F2}" -f $id,$cases[$id].Name,$probability
    if ($View -ne 'Summary') {
        Write-Table $model.Rows @('Year','Units','Asp','Northeast','Southeast','Florida','Midwest','Texas','West','OtherSales','FsSales','Revenue','Growth')
        Write-Table $model.Rows @('Year','Gross','Sga','Sbc','OptionLoss','FsCost','Ebit','Margin','Interest','Tax','NetIncome','DA','Capex','WCInv','OtherInv','Borrow','FCFE','PV')
        Write-Table $model.Rows @('Year','OpCash','Restricted','NetInvAsset','NetMortgage','NetOther','DTA','WC','PPE','JV','IC','Debt','Equity')
    }
    'R {0:P2}; g {1:P2}; g/R {2:P2}; P11 EBIT {3:F2}; interest {4:F2}; NOPAT {5:F2}; NI {6:F2}; net investment {7:F2}; new debt {8:F2}; FCFE {9:F2}' -f $model.R,$model.G,$model.ReinvestmentRate,$model.P11EBIT,$model.P11Interest,$model.P11NOPAT,$model.P11NI,$model.P11NetInv,$model.P11Borrow,$model.P11FCFE
    'TV {0:F2}; PV TV {1:F2}; PV years 1-10 {2:F2}; equity {3:F2}; unfloored/share {4:F4}; floored/share {5:F4}; margin P10 {6:P2}' -f $model.TV,$model.PVTV,$model.PV,$model.Equity,$model.Raw,$model.PerShare,$model.Rows[9].Margin
    'Period-11 net investment at period-10 operating ratios, before applying g/R: {0:F2}' -f $model.P11RatioInvestment
    $low = Get-Case $id ($r-$hundredBp) $L
    $high = Get-Case $id ($r+$hundredBp) $L
    $noBorrowing = Get-Case $id $r 0
    $frozen = Get-Case $id $r $L -Freeze
    'Sensitivities: -100 bp {0:F4}; +100 bp {1:F4}; no incremental borrowing {2:F4}; pre-fade ratios {3:F4}' -f $low.PerShare,$high.PerShare,$noBorrowing.PerShare,$frozen.PerShare
}
if ($probabilityTotal -ne [decimal]1) { throw 'Scenario probabilities must sum to 1.' }
if ($View -in 'All','Summary','D') {
    'D: recovery assets {0:F3}; creditor and proceeding claims {1:F3}; unfloored equity {2:F3}; unfloored/share {3:F4}; floored/share {4:F4}' -f $recoveredAssets,$distressClaims,$distressRaw,($distressRaw/$shares),$distressValue
    'Break-even house and land inventory realization, all else equal: {0:P2}' -f ($distressInventoryRecovery - $distressRaw / $inventory)
}
if ($View -in 'All','Summary') { 'Probability-weighted per share {0:F4}' -f $weighted }
