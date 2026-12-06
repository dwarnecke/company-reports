$ErrorActionPreference = 'Stop'

# Independently transcribed from the FY26 10-K and Q3 FY27 10-Q. USD millions.
# Order is FY24, FY25, FY26, nine months to Oct 2025, nine months to Oct 2026.
$financials = [ordered]@{
    Revenue = 5497,6131,7206,5249,6140
    Gross = 4986,5553,6556,4765,5585
    EBIT = 1128,1354,1578,1147,1691
    NetIncome = 906,1112,1124,808,1546
    DA = 139,180,195,145,190
    SBC = 703,683,788,607,525
    CommissionAmort = 140,212,536,364,520
    Receivables = 86,-132,-431,202,520
    Prepaids = -256,-488,-1051,-819,-454
    Payables = 27,238,455,95,-342
    DeferredRevenue = -316,-134,555,-286,-517
    AccruedTax = 8,58,-29,50,48
    CFO = 1313,1607,2452,1463,1986
    Capex = 31,40,43,26,44
    IntangiblePurchases = 30,62,33,27,96
    Acquisitions = 70,825,0,0,3584
    StrategicPurchases = 27,22,216,9,14
}
$october = [ordered]@{ Cash=1677; CurrentSecurities=36; LongSecurities=188; Private=392; Receivables=939; Prepaids=899;
    PPE=127; ROU=152; Intangibles=957; Goodwill=7445; DTA=852; LongAssets=1267;
    AP=512; Payroll=416; CurrentTax=87; CurrentDeferred=4009; LongDeferred=222; CurrentLease=53; LongLease=181;
    CurrentOther=188; LongTax=196; DTL=63; LongOther=324; ShortDebt=993; CurrentNotes=499; LongNotes=2977; Equity=3819 }
# Revolver and CP note, November earnings release and slide 8, Damodaran and Treasury.
$rates = [decimal]0.0493,[decimal]0.0441
$valuationYear = 2026
$shares = [decimal]209
$guidance = @{ Q4Low=2220; Q4High=2235; YearLow=8360; YearHigh=8375; Margin=[decimal]0.27; FcfLow=2725; FcfHigh=2750; Capex=70 }
$recentQuarter = @{ Revenue=2160; EBIT=551 }
$nineMonthRestructuring = 116,30
$priorNineMonthESPPAdjustment = [decimal]54
$familyNames = 'AEC','AutoCAD','Mfg','Other','MaintainX'
$currentNineMonths = 3104,1533,1163,307,33
$priorQ4Families = 969,494,383,111,0
$guidedQ4Allocation = 1140,535,414,111.5,27
# Independently read rates and arrays from the Model input declarations below.
# These shared November split and balance assumptions are taken from the Model handoff.
$policy = @{ OperatingCash=300; PrivateCredit=[decimal]0.75; Gross=[decimal]0.908; Sales=[decimal]0.319;
    RD=[decimal]0.23; SBCRate=[decimal]0.087; DA=[decimal]0.035; Tax=[decimal]0.22; OtherQ4=24;
    NovFcfShare=[decimal]0.20; NovBuyback=83; NovWithholding=21; NovProceeds=14; AssetDep=[decimal]0.0055;
    PreFade=5; MoatR=[decimal]0.145; Covenant=[decimal]3.5 }
$legacy = @(
    @{ Repriced=2027; Principal=1000; Rate=[decimal]0.043 }
    @{ Repriced=2027; Principal=500; Rate=[decimal]0.035 }
    @{ Repriced=2029; Principal=500; Rate=[decimal]0.0505 }
    @{ Repriced=2030; Principal=500; Rate=[decimal]0.0285 }
    @{ Repriced=2032; Principal=1000; Rate=[decimal]0.024 }
    @{ Repriced=2033; Principal=500; Rate=[decimal]0.0565 }
    @{ Repriced=2035; Principal=500; Rate=[decimal]0.053 }
)
$odds = [ordered]@{ A=[decimal]0.55; B=[decimal]0.25; C=[decimal]0.10; D=[decimal]0.09; E=[decimal]0.01 }
$reportedValues = @{ A=[decimal]197.39; B=[decimal]263.75; C=[decimal]107.54; D=[decimal]57.21; E=[decimal]0 }
$reportedSens = @{ A=233.95,170.83,177.75,194.05; B=323.06,222.07,227.01,217.66; C=123.76,95.34,99.67,96.56; D=63.22,52.54,52.44,44.16 }
$distress = @{ Franchise=2750; Liquid=[decimal]0.80; AR=[decimal]0.75; Prepaid=[decimal]0.15; PPE=[decimal]0.50;
    Private=[decimal]0.40; Lease=[decimal]0.50; Customer=[decimal]0.15; LongOther=[decimal]0.40; Admin=230; Year=2 }

function Sum-Amounts($Amounts) {
    $total = [decimal]0
    foreach ($amount in $Amounts) { $total += [decimal]$amount }
    $total
}
function Check-Equal([decimal]$Actual,[decimal]$Expected,[string]$Name) {
    if ([math]::Abs([decimal]($Actual-$Expected)) -gt [decimal]0.000001) { throw "$Name failed: $Actual vs $Expected" }
}
function Get-PVFactor([decimal]$Discount,[int]$Period) {
    $factor=[decimal]1
    for ($i=0; $i -lt $Period; $i++) { $factor *= 1+$Discount }
    1/$factor
}
function Read-DriverLiterals([string]$Text) {
    # Only numeric literals are read. The earlier valuation script is never invoked.
    $found = @{}
    foreach ($caseMatch in [regex]::Matches($Text,'(?ms)^    ([ABCD]) = @\{\r?\n(.*?)^    \}')) {
        $values = @{}
        foreach ($match in [regex]::Matches($caseMatch.Groups[2].Value,'(?m)\b(\w+)=(?:\[decimal\])?(-?\d+(?:\.\d+)?(?:,-?\d+)*)')) {
            $parsed = @($match.Groups[2].Value.Split(',') | ForEach-Object { [decimal]::Parse($_,[cultureinfo]::InvariantCulture) })
            if ($parsed.Count -eq 1) { $values[$match.Groups[1].Value]=$parsed[0] } else { $values[$match.Groups[1].Value]=$parsed }
        }
        $found[$caseMatch.Groups[1].Value]=$values
    }
    if ($found.Count -ne 4) { throw 'Missing Model driver literals.' }
    $found
}
function Round-Cents([decimal]$Amount) { [decimal]::Round($Amount,2) }

Check-Equal ([decimal]::Round(100*(Get-PVFactor ([decimal]0.10) 2),6)) ([decimal]82.644628) 'Decimal test'
Check-Equal (Sum-Amounts $odds.Values) 1 'Outcome probabilities'
$r = Sum-Amounts $rates
$modelText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$drivers = Read-DriverLiterals $modelText

$ttm = [ordered]@{}
foreach ($line in $financials.Keys) {
    $f = $financials[$line]
    $ttm[$line] = [decimal]$f[2]-$f[3]+$f[4]
}
$ttm.WC = - (Sum-Amounts @($ttm.Receivables,$ttm.Prepaids,$ttm.Payables,$ttm.DeferredRevenue))
$ttm.WCWithTax = $ttm.WC-$ttm.AccruedTax
$ttm.WCLessCommissionAmort = $ttm.WC-$ttm.CommissionAmort
$ttm.FCF = $ttm.CFO-$ttm.Capex
$trailingNetBorrowing = [decimal](2024-1044+998)
$ttm.OwnerCashIllustration = $ttm.NetIncome - 105 + $ttm.DA - $ttm.Capex - $ttm.WCLessCommissionAmort - $ttm.IntangiblePurchases - $ttm.Acquisitions + $trailingNetBorrowing
[pscustomobject]$ttm | Format-List | Out-String | Write-Output

$liquidOctober = Sum-Amounts @($october.Cash,$october.CurrentSecurities,$october.LongSecurities)
$reportedDebt = Sum-Amounts @($october.ShortDebt,$october.CurrentNotes,$october.LongNotes)
$faceDebt = Sum-Amounts ($legacy | ForEach-Object { $_.Principal })
$faceInterest = Sum-Amounts ($legacy | ForEach-Object { $_.Principal*$_.Rate })
$tradeReceivables = Sum-Amounts @($october.Receivables,$october.Prepaids)
$tradePayables = Sum-Amounts @($october.AP,$october.Payroll,$october.CurrentOther)
$filedDeferred = Sum-Amounts @($october.CurrentDeferred,$october.LongDeferred)
$fixedAssets = Sum-Amounts @($october.Goodwill,$october.ROU,($october.LongAssets-$october.Private),$policy.OperatingCash)
$fixedLiabilities = Sum-Amounts @($october.CurrentTax,$october.LongTax,$october.DTL,$october.LongOther,$october.CurrentLease,$october.LongLease)
$invested = $fixedAssets+$tradeReceivables+$october.PPE+$october.Intangibles+$october.DTA-$fixedLiabilities-$tradePayables-$filedDeferred
Check-Equal $invested ($reportedDebt+$october.Equity-$liquidOctober-$october.Private+$policy.OperatingCash) 'Two October invested-capital methods'
Check-Equal ($fixedAssets+$tradeReceivables+$october.PPE+$october.Intangibles+$october.DTA+$liquidOctober+$october.Private-$policy.OperatingCash) 14539 'October reported assets'
$leverageShare = $faceDebt/$invested

$quarterSales = ([decimal]$guidance.Q4Low+$guidance.Q4High)/2
$quarterEBIT = ([decimal]$guidance.YearLow+$guidance.YearHigh)/2*$guidance.Margin-$financials.EBIT[4]
$quarterFcf = ([decimal]$guidance.FcfLow+$guidance.FcfHigh)/2-$financials.CFO[4]+$financials.Capex[4]
$quarterCapex = [decimal]$guidance.Capex-$financials.Capex[4]
$quarterDA = $quarterSales*$policy.DA
$quarterNI = ($quarterEBIT-$faceInterest/4)*(1-$policy.Tax)
$quarterSBC = $quarterSales*$policy.SBCRate
$quarterCashBeforeWC = $quarterNI+$quarterSBC+$quarterDA-$quarterCapex
$novFcf = $quarterFcf*$policy.NovFcfShare
$novWC = $quarterCashBeforeWC/3-$novFcf
$stubWC = $quarterCashBeforeWC-$quarterFcf-$novWC
$openingLiquid = $liquidOctober+$novFcf-$policy.OtherQ4/3-$policy.NovBuyback-$policy.NovWithholding+$policy.NovProceeds
$excess = $openingLiquid-$policy.OperatingCash+$october.Private*$policy.PrivateCredit
$openPPE = [decimal]$october.PPE+($quarterCapex-$quarterSales*$policy.AssetDep)/3
$openIntang = [decimal]$october.Intangibles+($policy.OtherQ4-$quarterDA+$quarterSales*$policy.AssetDep)/3
$openDeferred = $filedDeferred-$novWC
$openTradeWC = $tradeReceivables-$tradePayables-$openDeferred
$openEquity = $fixedAssets+$openPPE+$openIntang+$october.DTA+$openTradeWC-$fixedLiabilities-$faceDebt
Check-Equal (Sum-Amounts $guidedQ4Allocation) $quarterSales 'Guided Q4 families'
Check-Equal ((Sum-Amounts $currentNineMonths)+$quarterSales) (([decimal]$guidance.YearLow+$guidance.YearHigh)/2) 'Full-year guidance bridge'
[pscustomobject]@{ Rate=$r; OctoberCapital=$invested; L=$leverageShare; OpeningLiquid=$openingLiquid; Excess=$excess;
    QuarterlyRevenue=$quarterSales; QuarterlyEBIT=$quarterEBIT; QuarterlyMargin=$quarterEBIT/$quarterSales;
    LatestFiledQuarterMargin=[decimal]$recentQuarter.EBIT/$recentQuarter.Revenue;
    RecentAdjustedIncrementalEBIT=([decimal]$financials.EBIT[4]+$nineMonthRestructuring[1]-$financials.EBIT[3]-$nineMonthRestructuring[0]-$priorNineMonthESPPAdjustment)/($financials.Revenue[4]-$financials.Revenue[3]);
    ImpliedQ4ReportedFCF=$quarterFcf; NovTradeWC=$novWC; StubWC=$stubWC; OpeningOperatingEquity=$openEquity;
    BentleyROIC=[decimal]362.621*[decimal]0.79/(([decimal]1189.413+1040.987+1248.912+1388.088-123.278-64.009)/2);
    PtcROIC=[decimal]896.062*[decimal]0.79/(([decimal]3412.182+3826.229+1609.763+1197.434-232.852-184.415)/2) } | Format-List | Out-String | Write-Output

function Get-ContractualInterest([decimal]$OpeningDebt,[int]$CalendarYear,[decimal]$RefinanceRate) {
    $unexpired = @($legacy | Where-Object { $_.Repriced -gt $CalendarYear })
    $legacyFace = Sum-Amounts ($unexpired | ForEach-Object { $_.Principal })
    $legacyCost = Sum-Amounts ($unexpired | ForEach-Object { $_.Principal*$_.Rate })
    if ($legacyFace -gt $OpeningDebt) { return $legacyCost*$OpeningDebt/$legacyFace }
    $legacyCost+($OpeningDebt-$legacyFace)*$RefinanceRate
}

function Compute-Case([string]$ID,[decimal]$Discount,[switch]$ZeroDebtFlow,[switch]$Freeze) {
    $assumption = $drivers[$ID]
    $growthForever = $assumption.g
    $requiredReturn = $Discount
    $baseReturn = $r
    if ($ID -ne 'D') { $requiredReturn=$policy.MoatR; $baseReturn=$policy.MoatR }
    $terminalMargin = ($assumption.Gross[9]-$assumption.Sales[9]-$assumption.RD[9]-$assumption.Overhead[9])/10000
    $capWeight = $growthForever/$baseReturn*$terminalMargin*(1-$assumption.Tax)+($assumption.DA[9]-$assumption.Capex[9]-$assumption.WC[9])/10000
    $familySeries = @{}
    foreach ($name in $familyNames) {
        $idx = [array]::IndexOf($familyNames,$name)
        $fiscal27 = [decimal]$currentNineMonths[$idx]+[decimal]$guidedQ4Allocation[$idx]
        $calendarAnnualized = $fiscal27*(1+$assumption.FY28[$idx]/10000)
        $fraction = 1-([decimal]$guidedQ4Allocation[$idx]*2/3)/$fiscal27
        if ($name -eq 'MaintainX') { $fraction=[decimal]10/12 }
        $first = $calendarAnnualized*$fraction+[decimal]$guidedQ4Allocation[$idx]*2/3
        $chain = [decimal]1
        $familySeries[$name] = @( $first; foreach ($change in $assumption[$name]) { $chain *= 1+$change/10000; $first*$chain } )
    }
    $debt = $faceDebt
    $equity = $openEquity
    $deferred = $openDeferred
    $wcBalance = $openTradeWC
    $fixed = $openPPE
    $products = $openIntang
    $taxAsset = [decimal]$october.DTA
    $previousRevenue = [decimal]0
    $forecast = for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $j = $i
        if ($Freeze -and $p -gt $policy.PreFade) { $j=$policy.PreFade-1 }
        $familyValues = @($familyNames | ForEach-Object { $familySeries[$_][$i] })
        $salesTotal = Sum-Amounts $familyValues
        $decJan = [decimal]0
        if ($p -eq 1) { $decJan=$quarterSales/3*2 }
        $mainPart = $salesTotal-$decJan
        $gross = $mainPart*$assumption.Gross[$j]/10000+$decJan*$policy.Gross
        $sell = $mainPart*$assumption.Sales[$j]/10000+$decJan*$policy.Sales
        $research = $mainPart*$assumption.RD[$j]/10000+$decJan*$policy.RD
        $overhead = $mainPart*$assumption.Overhead[$j]/10000+$decJan*($policy.Gross-$policy.Sales-$policy.RD-$quarterEBIT/$quarterSales)
        $operatingProfit = $gross-$sell-$research-$overhead
        $interest = Get-ContractualInterest $debt ($valuationYear+$i) $assumption.Refi
        $pretax = $operatingProfit-$interest
        $tax = $pretax*$assumption.Tax
        if ($p -eq 1) { $tax += ($quarterEBIT*2/3-$interest/6)*($policy.Tax-$assumption.Tax) }
        $tax = [math]::Max([decimal]0,$tax)
        $draw = [math]::Min($assumption.TaxUse[$i],$tax)
        $netIncome = $pretax-$tax
        $depreciation = $mainPart*$assumption.DA[$j]/10000+$decJan*$policy.DA
        $capex = $mainPart*$assumption.Capex[$j]/10000+($decJan/$quarterSales)*$quarterCapex
        $tradeInvestment = $mainPart*$assumption.WC[$j]/10000+($decJan/$quarterSales)*($stubWC*3/2)
        $sbc = $mainPart*$assumption.SBC[$i]/10000+$decJan*$policy.SBCRate
        $capRate = $assumption.OtherCap[4]/10000
        if ($p -le $policy.PreFade) { $capRate=$assumption.OtherCap[$i]/10000 }
        else { $capRate=($capRate*(10-$p)+$capWeight*($p-$policy.PreFade))/(10-$policy.PreFade) }
        $other = $mainPart*$capRate+$decJan/$quarterSales*$policy.OtherQ4
        $netCap = $capex+$other-$depreciation+$tradeInvestment-$draw
        $wcBalance += $tradeInvestment
        $shortAssets = $tradeReceivables*$salesTotal/$ttm.Revenue
        $shortLiabilities = $tradePayables*$salesTotal/$ttm.Revenue
        $priorDeferred = $deferred
        $deferred = $shortAssets-$shortLiabilities-$wcBalance
        $creditEbitda = $operatingProfit+$depreciation+$sbc
        if ($deferred -lt $priorDeferred) { $creditEbitda -= $priorDeferred-$deferred }
        $creditFlow = $netCap*$leverageShare
        if ($creditFlow -gt 0) { $creditFlow=[math]::Min($creditFlow,[math]::Max([decimal]0,$policy.Covenant*$creditEbitda-$debt)) }
        if ($ZeroDebtFlow) { $creditFlow=[decimal]0 }
        $flow = $netIncome+$depreciation-$capex-($tradeInvestment-$draw)-$other+$creditFlow
        $taxAsset -= $draw
        $fixed += $capex-$salesTotal*$policy.AssetDep
        $products += $other-$depreciation+$salesTotal*$policy.AssetDep
        $debt += $creditFlow
        $equity += $netIncome-$flow
        $grossAssets = $fixedAssets+$shortAssets+$taxAsset+$fixed+$products
        $opLiabilities = $fixedLiabilities+$shortLiabilities+$deferred
        Check-Equal $grossAssets ($opLiabilities+$debt+$equity) "$ID period $p balance sheet"
        $currentGrowth = $null
        if ($i -gt 0) { $currentGrowth=$salesTotal/$previousRevenue-1 }
        $previousRevenue=$salesTotal
        [pscustomobject]@{ P=$p; Family=$familyValues; Revenue=$salesTotal; Growth=$currentGrowth; Gross=$gross; Sell=$sell;
            RD=$research; Overhead=$overhead; SBC=$sbc; EBIT=$operatingProfit; Margin=$operatingProfit/$salesTotal;
            Interest=$interest; Tax=$tax; CashTax=$tax-$draw; NI=$netIncome; DA=$depreciation; Capex=$capex;
            WC=$tradeInvestment-$draw; Other=$other; NetCap=$netCap; NetDebt=$creditFlow; CF=$flow;
            PV=$flow*(Get-PVFactor $Discount $p); WCBalance=$wcBalance; PPE=$fixed; Intangibles=$products;
            DTA=$taxAsset; Assets=$grossAssets; OpLiab=$opLiabilities; Debt=$debt; Equity=$equity;
            CreditLeverage=$debt/$creditEbitda; BookLeverage=$debt/($operatingProfit+$depreciation) }
    }
    $last = $forecast[9]
    $nextEBIT = $last.EBIT*(1+$growthForever)
    $nextNOPAT = $nextEBIT*(1-$assumption.Tax)
    $nextCAP = $growthForever*$nextNOPAT/$requiredReturn
    if ($Discount -eq $r -and -not $Freeze) { Check-Equal $nextCAP ($last.NetCap*(1+$growthForever)) "$ID terminal fade" }
    $nextInterest = Get-ContractualInterest $last.Debt ($valuationYear+10) $assumption.Refi
    $nextNI = $nextNOPAT-$nextInterest*(1-$assumption.Tax)
    $nextFlow = $nextNI-$nextCAP
    if (-not $ZeroDebtFlow) { $nextFlow += $nextCAP*$leverageShare }
    $terminalPV = $nextFlow/($Discount-$growthForever)*(Get-PVFactor $Discount 10)
    $yearsPV = Sum-Amounts ($forecast | ForEach-Object { $_.PV })
    $value = ($terminalPV+$yearsPV+$excess)/$shares
    $nextYearGrowth = ((1+$growthForever)*$nextFlow-(1-$assumption.Tax)*$assumption.Refi*($leverageShare*$nextCAP-$growthForever*$last.Debt))/$nextFlow-1
    [pscustomobject]@{ Annual=$forecast; R=$requiredReturn; NOPAT=$nextNOPAT; NextCAP=$nextCAP; NextNI=$nextNI;
        NextCF=$nextFlow; YearsPV=$yearsPV; TerminalPV=$terminalPV; Raw=$value; Value=[math]::Max([decimal]0,$value);
        LiteralNextGrowth=$nextYearGrowth; TerminalTargetDebt=$leverageShare*$nextCAP/$growthForever }
}

function Check-PublishedSchedule([string]$CaseText,$Forecast,[string]$ID) {
    $printed = @([regex]::Matches($CaseText,'(?m)^\|\s*(\d+)\s*\|([^\r\n]+)') | ForEach-Object { $_.Value })
    if ($printed.Count -ne 20) { throw "$ID does not have twenty published rows." }
    for ($p=0; $p -lt 20; $p++) {
        $a=$Forecast[$p%10]
        $tokens=@([regex]::Matches($printed[$p],'-?[0-9][0-9,]*(?:\.[0-9]+)?') | ForEach-Object { [decimal]$_.Value.Replace(',','') })
        $expected = if ($p -lt 10) {
            @($a.P)+$a.Family+@($a.Revenue,$a.Gross,$a.Sell,$a.RD,$a.Overhead,$a.SBC,$a.EBIT,($a.Margin*100),$a.Interest,$a.Tax,$a.CashTax,$a.NI)
        } else {
            @($a.P,$a.DA,$a.Capex,$a.WC,$a.Other,$a.NetCap,$a.NetDebt,$a.CF,$a.PV,$a.WCBalance,$a.PPE,$a.Intangibles,$a.DTA,$a.Assets,$a.OpLiab,$a.Debt,$a.Equity)
        }
        $names = if ($p -lt 10) {
            'P','AEC','AutoCAD','Manufacturing','Other','MaintainX','Revenue','Gross profit','Sales expense','R&D','Overhead','SBC','EBIT','Margin','Interest','Tax','Cash tax','Net income'
        } else {
            'P','D&A','Capex','WC investment','Other investment','Net investment','Net borrowing','Owner cash flow','PV','Trade WC','PP&E','Intangibles','DTA','Assets','Op liabilities','Debt','Equity'
        }
        if ($tokens.Count -ne $expected.Count) { throw "$ID row $p misparsed: $($tokens.Count) vs $($expected.Count)" }
        for ($j=0; $j -lt $tokens.Count; $j++) {
            $precision = 0
            if ($p -lt 10 -and $j -eq 13) { $precision=2 }
            $amount = [decimal]::Round([decimal]$expected[$j],12)
            $rounded = [decimal]::Round($amount,$precision,[MidpointRounding]::AwayFromZero)
            if ($rounded -ne $tokens[$j]) { "$ID P$($a.P) $($names[$j]): $($tokens[$j]) -> $rounded (unrounded $($expected[$j]))" }
        }
    }
}

$marked = (Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path (Split-Path $PSScriptRoot) '03-model.md')).Replace([string][char]0x2212,'-')
$weighted = [decimal]0
foreach ($id in 'A','B','C','D') {
    Check-Equal $drivers[$id].Probability $odds[$id] "$id Model probability"
    $verified = Compute-Case $id $r
    $minus = Compute-Case $id ($r-[decimal]0.01)
    $plus = Compute-Case $id ($r+[decimal]0.01)
    $cashOnly = Compute-Case $id $r -ZeroDebtFlow
    $preFade = Compute-Case $id $r -Freeze
    Check-Equal (Round-Cents $verified.Value) $reportedValues[$id] "$id base price"
    $checks = $minus,$plus,$cashOnly,$preFade
    for ($i=0; $i -lt 4; $i++) { Check-Equal (Round-Cents $checks[$i].Value) ([decimal]$reportedSens[$id][$i]) "$id sensitivity $i" }
    $weighted += $odds[$id]*$verified.Value
    $a = $verified.Annual
    Write-Output "Outcome $id"
    [pscustomobject]@{ Value=$verified.Value; Minus=$minus.Value; Plus=$plus.Value; NoDebt=$cashOnly.Value; Freeze=$preFade.Value;
        P1Revenue=$a[0].Revenue; P1RevenueExcludingStub=$a[0].Revenue-$quarterSales*2/3; P1NI=$a[0].NI; P1CF=$a[0].CF;
        P1DA=$a[0].DA; P1Capex=$a[0].Capex; P1WC=$a[0].WC; P1Other=$a[0].Other; P1NetBorrowing=$a[0].NetDebt;
        LastGrowth=$a[9].Growth; LastMargin=$a[9].Margin; PeakCredit=($a | Sort-Object CreditLeverage -Descending | Select-Object -First 1).CreditLeverage;
        P10CoreFamilyShare=($a[9].Family[0]+$a[9].Family[1])/$a[9].Revenue;
        IncrementalEBITAll=($a[9].EBIT-$a[0].EBIT)/($a[9].Revenue-$a[0].Revenue);
        IncrementalEBITLate=($a[9].EBIT-$a[4].EBIT)/($a[9].Revenue-$a[4].Revenue);
        IncrementalEBITRecovery=($a[9].EBIT-$a[7].EBIT)/($a[9].Revenue-$a[7].Revenue);
        R=$verified.R; NOPAT=$verified.NOPAT; P11Reinvest=$verified.NextCAP; P11CF=$verified.NextCF;
        YearsPV=$verified.YearsPV; TermPV=$verified.TerminalPV; P10Debt=$a[9].Debt;
        ImpliedConstantLeverageDebt=$verified.TerminalTargetDebt; P12GrowthIfDebtRolledLiterally=$verified.LiteralNextGrowth } | Format-List | Out-String | Write-Output
    if ($id -eq 'C') { Write-Output ('C declining AutoCAD periods: '+(($a | Where-Object { $_.P -gt 1 -and $_.Family[1] -lt $a[$_.P-2].Family[1] } | ForEach-Object { $_.P }) -join ', ')) }
    $section = [regex]::Match($marked,"(?ms)^### $id \|.*?(?=^### [A-E] \|)").Value
    Check-PublishedSchedule $section $a $id
}

$assetPool = $distress.Franchise+$openingLiquid*$distress.Liquid+$october.Receivables*$distress.AR+$october.Prepaids*$distress.Prepaid+$october.PPE*$distress.PPE+$october.Private*$distress.Private
$claimPool = $faceDebt+$tradePayables+$october.CurrentTax+$october.LongTax+($october.CurrentLease+$october.LongLease)*$distress.Lease+$filedDeferred*$distress.Customer+$october.LongOther*$distress.LongOther+$distress.Admin
$shortfall = $assetPool-$claimPool
$eRaw = $shortfall*(Get-PVFactor $r $distress.Year)/$shares
$eValue = [math]::Max([decimal]0,$eRaw)
Check-Equal $eValue $reportedValues.E 'E recovery floor'
foreach ($rateChange in [decimal]-0.01,[decimal]0.01) {
    Check-Equal ([math]::Max([decimal]0,$shortfall*(Get-PVFactor ($r+$rateChange) $distress.Year)/$shares)) 0 'E discount sensitivity floor'
}
$weighted += $odds.E*$eValue
Write-Output "E assets $assetPool claims $claimPool residual $shortfall unfloored per share $eRaw floored $eValue"
Write-Output "Weighted $weighted"
