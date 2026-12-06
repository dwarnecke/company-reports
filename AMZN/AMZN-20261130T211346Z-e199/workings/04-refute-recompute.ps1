$ErrorActionPreference = 'Stop'

# Source inputs in USD billions. Columns are FY23, FY24, FY25, 9M25, 9M26.
# Amazon FY2025 10-K and Sep 2026 10-Q, operations, cash flows and segment tables.
$filing = [ordered]@{
    Sales            = @(574.785d,637.959d,716.924d,503.538d,584.069d)
    EBIT             = @(36.852d,68.593d,79.975d,54.998d,79.389d)
    Income           = @(30.425d,59.248d,77.670d,56.478d,113.587d)
    BroadDA          = @(48.663d,52.795d,65.756d,46.285d,59.882d)
    PropertyDA       = @(30.225d,32.067d,41.860d,29.747d,41.845d)
    SBC              = @(24.023d,22.011d,19.467d,15.070d,15.476d)
    PropertyPurchase = @(52.729d,82.999d,131.819d,92.297d,175.670d)
    PropertyProceeds = @(4.596d,5.341d,3.499d,2.446d,3.482d)
    InventoryCF      = @(1.449d,-1.884d,-3.002d,-6.103d,-4.712d)
    ReceivablesCF    = @(-8.348d,-3.249d,-7.333d,-1.855d,-16.081d)
    TradePayablesCF  = @(5.473d,2.972d,11.231d,0.166d,2.207d)
    AccrualsCF       = @(-2.428d,-2.904d,-5.019d,-11.012d,-13.911d)
    DefRevenueCF     = @(4.578d,4.007d,-0.214d,-0.023d,3.355d)
    OtherAssetsCF    = @(-12.265d,-14.483d,-15.632d,-10.412d,-13.165d)
    AcqInvestments   = @(5.839d,7.082d,3.841d,2.438d,63.753d)
    CFO              = @(84.946d,115.877d,139.514d,85.055d,113.841d)
    NA               = @(352.828d,387.497d,426.305d,299.222d,333.172d)
    International    = @(131.200d,142.906d,161.894d,111.170d,125.094d)
    AWS              = @(90.757d,107.556d,128.725d,93.146d,125.803d)
    NAEBIT           = @(14.877d,24.967d,29.619d,18.147d,26.113d)
    IntEBIT          = @(-2.656d,3.792d,4.750d,3.710d,4.721d)
    AWSEBIT          = @(24.631d,39.834d,45.606d,33.141d,48.555d)
}
[decimal]$treasuryAudit = 0.0493d
[decimal]$premiumAudit = 0.0441d
[decimal]$adGuidePoint = 0.18d
[decimal]$amzn24MarketableEquity = 3.318d
[decimal]$amzn24InvestmentDTL = 2.133d
[decimal]$amzn25InvestmentDTL = 13.149d
[decimal]$ms26CashAndST = 76.843d
# September 2025 10-Q, balance sheet, Notes 2-5 and investment risk.
[decimal]$sep25BookEquity = 369.631d
[decimal]$sep25FinancingDebt = 50.742d+3.997d+0.220d+11.765d+0.281d+7.2d
[decimal]$sep25Liquid = 94.197d
[decimal]$sep25Portfolio = 46.9d
[decimal]$sep25MarketableOverlap = 3.220d
[decimal]$sep25AnthropicBook = 14.8d+23.7d
[decimal]$sep25AnthropicPaid = 5.3d+1.3d
[decimal]$sep25TTMSales = 691.330d
[decimal]$sep25PrimeCharge = 2.5d

# Import assumption declarations only. No forecast, discount, or valuation code
# from stage 03 runs here. Historical baselines above are separately transcribed.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$sourceText = [IO.File]::ReadAllText($modelPath)
$declarationsEnd = $sourceText.IndexOf('function Sum-Decimal', [StringComparison]::Ordinal)
if ($declarationsEnd -lt 0) { throw 'Cannot find the end of the assumption declarations.' }
. ([scriptblock]::Create($sourceText.Substring(0,$declarationsEnd)))

function Add-Values([decimal[]]$values) {
    [decimal]$total=0d
    foreach ($value in $values) { $total += $value }
    $total
}
function Assert-Near([decimal]$actual,[decimal]$expected,[string]$label,[decimal]$tolerance=0.0000001d) {
    if ([math]::Abs([decimal]($actual-$expected)) -gt $tolerance) {
        throw "$label expected $expected, got $actual."
    }
}

# Short known calculation before operating or DCF calculations.
[decimal]$testFactor=1d
for($i=0;$i -lt 2;$i++){ $testFactor *= (1d/1.10d) }
Assert-Near (121d*$testFactor) 100d 'Discount smoke test'
[decimal]$discount=$treasuryAudit+$premiumAudit
Assert-Near $discount 0.0934d 'As-of rate' 0d
Assert-Near ($w6Probability+(Add-Values @($scenarios.Values | ForEach-Object {$_.Probability}))) 1d 'Probability sum' 0d

$ttm=[ordered]@{}
foreach($key in $filing.Keys){
    $three=$filing[$key]
    $ttm[$key]=($three[2]-$three[3])+$three[4]
}
$ttmCashCapex=$ttm.PropertyPurchase-$ttm.PropertyProceeds
$ttmWC=-($ttm.InventoryCF+$ttm.ReceivablesCF+$ttm.TradePayablesCF+$ttm.AccrualsCF+$ttm.DefRevenueCF)
$ttmWide=$ttmWC-$ttm.OtherAssetsCF
Assert-Near ($ttm.NA+$ttm.International+$ttm.AWS) $ttm.Sales 'TTM segment sales'
Assert-Near ($ttm.NAEBIT+$ttm.IntEBIT+$ttm.AWSEBIT) $ttm.EBIT 'TTM segment EBIT'
Assert-Near ($ttm.CFO-$ttmCashCapex) (-42.357d) 'Filed TTM free cash flow'
Assert-Near $ttm.Income 134.779d 'Filed TTM net income'

function At([hashtable]$case,[string]$key,[int]$year) {
    $rates=$case.Drivers[$key]
    if ($null -eq $rates) { $rates=$common[$key] }
    $upper=0
    while ($years[$upper] -lt $year) { $upper++ }
    if ($years[$upper] -eq $year) { return [decimal]$rates[$upper]/100d }
    $lower=$upper-1
    $steps=$years[$upper]-$years[$lower]
    ((($years[$upper]-$year)*[decimal]$rates[$lower]+($year-$years[$lower])*[decimal]$rates[$upper])/$steps)/100d
}

function Store-Line([decimal[]]$prior,[int]$year,[hashtable]$case,[bool]$intl) {
    $u=At $case StoreUnits $year
    if ($intl){ $u+=At $case IntlPremium $year }
    $p=1d+(At $case StorePrice $year)
    $quantities=@(1d+$u;1d+0.6d*$u;1d+$u;1d+$u;1d+(At $case MemberGrowth $year);1d+$u+0.015d)
    $prices=@($p;$p;(1d+(At $case SellerAttach $year))*(1d+(At $case SellerYield $year));
        (1d+(At $case AdsLoad $year))*(1d+(At $case AdsYield $year));1d+(At $case MemberYield $year);1d)
    for ($j=0;$j -lt 6;$j++){ $prior[$j]*$quantities[$j]*$prices[$j] }
}

function Store-Profit([decimal[]]$sales,[int]$year,[hashtable]$case,[bool]$intl) {
    $revenue=Add-Values $sales
    $directRates=@((At $case MerchandiseDirect $year);(At $case MerchandiseDirect $year);
        $storeServiceDirect[2];$storeServiceDirect[3];$storeServiceDirect[4];$storeServiceDirect[5])
    [decimal]$direct=0
    for ($j=0;$j -lt 6;$j++){ $direct += $sales[$j]*$directRates[$j] }
    $da=$revenue*(At $case StoreDA $year)
    $burden=(At $case StoreCashFulfillment $year)+(At $case StoreTech $year)+
        (At $case StoreSalesCost $year)+(At $case StoreOverhead $year)
    $remedy=At $case StoreRemedyCosts $year
    if($intl){
        $burden+=(At $case IntlFulfillGap $year)+(At $case IntlTechGap $year)+
            (At $case IntlSalesGap $year)+(At $case IntlOverheadGap $year)
        $remedy*=0.65d
    }
    @{ EBIT=$revenue-$direct-$da-$revenue*($burden+$remedy); DA=$da }
}

# September reclassification and stub from the filed starting positions.
$minOpening=$ttm.Sales*$minimumCashRatio
$financialTax=$disposalTax*($historyAnthropic-$anthropicBasis)
$financeDebt=Add-Values @($historyDebtCurrent,$historyDebtLong,$historyShortDebt,$historyFinanceLease,$historyFacilityCurrent,$historyFacilityLong)
$opAccrual=$historyCurrentLiability-$historyCurrentOperatingLease-$historyDebtCurrent-$historyShortDebt-
    $historyCurrentFinanceLease-$historyFacilityCurrent-$historyEquipmentPayable
$nonopLT=$historyInvestments-$historyListedOverlap
$sepWC=$minOpening+$historyReceivables+$historyInventory-$opAccrual-$historyEquipmentPayable
$sepOther=$historyROU+$historyGoodwill+($historyOtherAssets-$nonopLT)-$historyOperatingLease-
    ($historyOtherLongLiability-$historyFacilityLong-$financialTax)
$sepCapital=$historyPPE+$sepWC+$sepOther
$financialMethod=$historyBookEquity+$financeDebt-
    ($historyLiquidAssets-$minOpening+$nonopLT-$financialTax)
Assert-Near $sepCapital $financialMethod 'September operating capital'
$lev=$financeDebt/$sepCapital

$q4Sum=($q426GuideHigh+$q426GuideLow)/2d
$q4Op=($q426EbitHigh+$q426EbitLow)/2d
$q4Cap=$fy26CashCapexGuide-$nine26CashCapex
$q4PrevAWS=$filing.AWS[2]-$filing.AWS[3]
$q4PrevNA=$filing.NA[2]-$filing.NA[3]
$q4PrevSales=$filing.Sales[2]-$filing.Sales[3]
$awsQ=$q4PrevAWS*(1d+$q426AWSGrowth)
$naQ=$q4PrevNA*(1d+$q426NAGrowth)
$inQ=$q4Sum-$naQ-$awsQ
$awsE=$awsQ*$q426AWSMargin
$inE=$inQ*$q426IntlMargin
$naE=$q4Op-$awsE-$inE
$salesOctNov=$q4Sum-(($naQ+$inQ)*$decemberStores+$awsQ*$decemberAWS)
$ebitOctNov=$q4Op-(($naE+$inE)*$decemberStores+$awsE*$decemberAWS)
$stubCapitalSpend=$q4Cap*2d/3d
$priorQ4CFO=$filing.CFO[2]-$filing.CFO[3]
$stubCFO=$priorQ4CFO/$q4PrevSales*$q4Sum*$octNovOperatingCashShare
$stubPropertyDA=(($q326StoreDA+$q326AWSDA)*(1d+$q4DAIncrease))*2d/3d
$stubProfit=($ebitOctNov-$financeDebt*0.049d/6d)*(1d-$octNovTax)
$stubWC=$stubProfit+$stubPropertyDA-$octNovOtherInvestment-$stubCFO+$q326SBC*2d/3d
$freeCash=$historyLiquidAssets-$historyListedOverlap-$minOpening-$foreignCashReserve+
    $stubCFO-$stubCapitalSpend
$openingPPE=$historyPPE+$stubCapitalSpend-$stubPropertyDA
$openingWC=$sepWC+$stubWC
$openingOther=$sepOther+$octNovOtherInvestment
$openingCapital=$openingPPE+$openingWC+$openingOther

$grossAnt=$anthropicIPOPrice*($anthropicClassN*$anthropicClassNRealization+
    $anthropicRemaining*$anthropicRolloverRealization)
$grossSmall=($historyInvestments-$historyAnthropic-$openAIBasis)*$otherInvestmentsRealization

function Get-Forecast([string]$id,[decimal]$rate,[string]$mode,[bool]$guide,[int]$freezeAt=3) {
    $case=$scenarios[$id]
    $n=$filing.NA[4]+$naQ
    $intl=$filing.International[4]+$inQ
    $aws=$filing.AWS[4]+$awsQ
    $raw=[decimal[]]@(0,0,0,0,0,0)
    for($j=0;$j -lt 6;$j++){ $raw[$j]=($fy25Category[$j]-$nine25Category[$j])*(1d+$q4CategoryGrowth[$j]) }
    $quarterScale=($naQ+$inQ)/(Add-Values $raw)
    $ads=$raw[3]*$quarterScale
    if ($guide) { $ads=($fy25Category[3]-$nine25Category[3])*(1d+$adGuidePoint) }
    $nonAdScale=($naQ+$inQ-$ads)/((Add-Values $raw)-$raw[3])
    [decimal[]]$allQ=for($j=0;$j -lt 6;$j++){
        if($j -eq 3){ $ads } else { $raw[$j]*$nonAdScale }
    }
    Assert-Near (Add-Values $allQ) ($naQ+$inQ) "$id Q4 revenue mix"
    $qNA=@($allQ | ForEach-Object { $_*$naQ/($naQ+$inQ) })
    $qIN=@($allQ | ForEach-Object { $_*$inQ/($naQ+$inQ) })
    $retail9=$filing.NA[4]+$filing.International[4]
    [decimal[]]$prevNA=for($j=0;$j -lt 6;$j++){ $qNA[$j]+$nine26Category[$j]*$filing.NA[4]/$retail9 }
    [decimal[]]$prevIN=for($j=0;$j -lt 6;$j++){ $qIN[$j]+$nine26Category[$j]*$filing.International[4]/$retail9 }
    Assert-Near (Add-Values $prevNA) $n "$id FY26 North America"
    Assert-Near (Add-Values $prevIN) $intl "$id FY26 International"

    $prevAI=$aws*$fy26AIMix
    $prevCore=$aws-$prevAI
    $priorPeriodSales=$ttm.Sales+$salesOctNov-(($q4PrevSales-$q4PrevAWS)*(1d-$decemberStores)+$q4PrevAWS*(1d-$decemberAWS))
    $assetPPE=$openingPPE
    $working=$openingWC
    $prevOther=$openingOther
    $debt=$financeDebt
    $equity=$openingCapital-$debt
    [decimal]$dtl=0d
    [decimal]$factor=1d
    $invFactor=1d/(1d+$rate)
    [decimal]$pv=0d

    $forecast=for($p=1;$p -le 10;$p++){
        $salesNA=[decimal[]]@(Store-Line $prevNA $p $case $false)
        $salesIN=[decimal[]]@(Store-Line $prevIN $p $case $true)
        $salesC=$prevCore*(1d+(At $case AWSCoreUnits $p))*(1d+(At $case AWSCorePrice $p))
        $salesAI=$prevAI*(1d+(At $case AWSAIUnits $p))*(1d+(At $case AWSAIPrice $p))
        $salesAWS=$salesC+$salesAI
        $beforeAWS=$salesAWS
        $beforeNA=Add-Values $salesNA
        $beforeIN=Add-Values $salesIN
        $storeSpend=($beforeNA+$beforeIN)*(At $case StoreCapex $p)
        $cloudSpend=$salesAWS*(At $case AWSCapex $p)
        $profNA=Store-Profit $salesNA $p $case $false
        $profIN=Store-Profit $salesIN $p $case $true
        $depAWS=$salesAWS*(At $case AWSDA $p)
        $grossCloud=$salesAWS*(1d-(At $case AWSDirectCash $p))-$depAWS
        $cloudOpex=$salesAWS*((At $case AWSTech $p)+(At $case AWSSalesCost $p)+(At $case AWSOverhead $p))
        $cloudEbit=$grossCloud-$cloudOpex
        [decimal]$fy27Cloud=0
        if($p -eq 1){
            $fy27Cloud=$salesAWS
            $retainNA=1d-($naQ*(1d-$decemberStores)/$n)
            $retainIN=1d-($inQ*(1d-$decemberStores)/$intl)
            $retainAWS=1d-($awsQ*(1d-$decemberAWS)/$aws)
            for($j=0;$j -lt 6;$j++){
                $salesNA[$j]=$salesNA[$j]*$retainNA+$qNA[$j]*$decemberStores
                $salesIN[$j]=$salesIN[$j]*$retainIN+$qIN[$j]*$decemberStores
            }
            $salesAI=$salesAI*$retainAWS+$awsQ*$fy26AIMix*$decemberAWS
            $salesC=$salesC*$retainAWS+$awsQ*(1d-$fy26AIMix)*$decemberAWS
            $salesAWS=$salesAI+$salesC
            # Set December's segment EBITDA via guidance EBIT + estimated December depreciation.
            # That directly reconstructs the EBIT and D&A without the model's expense adjustment.
            $profNA.EBIT=$profNA.EBIT*$retainNA+$naE*$decemberStores
            $profIN.EBIT=$profIN.EBIT*$retainIN+$inE*$decemberStores
            $cloudEbit=$cloudEbit*$retainAWS+$awsE*$decemberAWS
            $decStoreDA=$q326StoreDA*(1d+$q4DAIncrease)*$decemberStores
            $profNA.DA=$profNA.DA*$retainNA+$decStoreDA*$naQ/($naQ+$inQ)
            $profIN.DA=$profIN.DA*$retainIN+$decStoreDA*$inQ/($naQ+$inQ)
            $depAWS=$depAWS*$retainAWS+$q326AWSDA*(1d+$q4DAIncrease)*$decemberAWS
            $storeSpend=$storeSpend*11d/12d+$q4Cap/3d*0.23d
            $cloudSpend=$cloudSpend*11d/12d+$q4Cap/3d*0.77d
        }

        $revNA=Add-Values $salesNA
        $revIN=Add-Values $salesIN
        $retail=$revNA+$revIN
        $sales=$retail+$salesAWS
        $ebit=$profNA.EBIT+$profIN.EBIT+$cloudEbit
        $dep=$profNA.DA+$profIN.DA+$depAWS
        $baseCapex=$storeSpend+$cloudSpend
        $cashReserve=$sales*$minimumCashRatio
        $claimsAR=$retail*$storeReceivablesRatio+$salesAWS*(At $case ARCloud $p)
        $stock=($salesNA[0]+$salesNA[1]+$salesIN[0]+$salesIN[1])*(At $case InventoryRatio $p)
        $vendors=$retail*(At $case StoreTradeCredit $p)+$salesAWS*$cloudTradeCreditRatio
        $equipmentCredit=At $case SupplierCapexCredit $p
        $assetLease=$historyROU*$sales/$ttm.Sales
        $leaseLiab=$historyOperatingLease*$sales/$ttm.Sales
        $otherGross=$historyGoodwill+$fullOtherAssetRatio*$sales
        if($p -ge 2){$otherGross+=$globalstarConsideration}
        $othLiab=9.26d+$retail*$retailOtherAccruedPayable+$salesAWS*$cloudOtherAccruedPayable
        $taxRate=At $case TaxRate $p
        $interest=$debt*(At $case BorrowRate $p)
        if($mode -eq 'freeze' -and $p -gt $freezeAt){
            $ebit=$sales*$held.EBIT
            $dep=$sales*$held.DA
            $baseCapex=$sales*$held.Capex
            $cashReserve=$sales*$held.Cash
            $claimsAR=$sales*$held.AR
            $stock=$sales*$held.Inventory
            $vendors=$sales*$held.Trade
            $equipmentCredit=$sales*$held.Equipment/$baseCapex
        }
        $preTax=$ebit-$interest
        $tax=$taxRate*$preTax
        $timing=$preTax*(At $case TaxTiming $p)
        if($timing -lt -$dtl){$timing=-$dtl}
        $dtl+=$timing
        $otherNet=$assetLease+$otherGross-$leaseLiab-$othLiab-$dtl
        $otherUse=$otherNet-$prevOther
        $cashBeforeEquipment=$cashReserve+$claimsAR+$stock-$vendors
        $capex=$baseCapex
        $opAfterTax=$ebit*(1d-$taxRate)
        if($p -gt 5 -and $mode -ne 'freeze'){
            $fraction=[decimal]($p-5)/5d
            $steadyInv=$opAfterTax*$case.Growth/$case.Return
            $unadjustedInvestment=$baseCapex*(1d-$equipmentCredit)-$dep+$cashBeforeEquipment-$working+$otherUse
            # Adjust capex by the gap in net investment, grossed up for supplier funding.
            $capex += $fraction*($steadyInv-$unadjustedInvestment)/(1d-$equipmentCredit)
        }
        $capitalPayables=$capex*$equipmentCredit
        $workingClose=$cashBeforeEquipment-$capitalPayables
        $cashUseWC=$workingClose-$working
        $openingYearPPE=$assetPPE
        $assetPPE+=$capex-$dep
        $assetTotal=$cashReserve+$claimsAR+$stock+$assetPPE+$assetLease+$otherGross
        $opLiabTotal=$vendors+$capitalPayables+$leaseLiab+$othLiab+$dtl
        $newCapital=$assetTotal-$opLiabTotal
        $netInv=$newCapital-($openingYearPPE+$working+$prevOther)
        Assert-Near $netInv ($capex-$dep+$cashUseWC+$otherUse) "$id-$p owner investment" 
        $netDebt=$lev*$netInv
        if($mode -eq 'no debt' -or ($id -eq 'W5' -and $p -ge 2 -and $p -le 4)){ $netDebt=0d }
        $netIncome=$preTax-$tax
        if($id -eq 'W4' -and $p -eq 3){ $netIncome-=$commerceCashCharge }
        $fcfe=$netIncome+$netDebt-$netInv
        $debt+=$netDebt
        $equity+=$netIncome-$fcfe
        Assert-Near $assetTotal ($opLiabTotal+$debt+$equity) "$id-$p balance sheet"
        $factor*=$invFactor
        $pv+=$fcfe*$factor

        if($p -eq $freezeAt){
            $held=@{EBIT=$ebit/$sales;DA=$dep/$sales;Capex=$capex/$sales;Cash=$cashReserve/$sales;
                AR=$claimsAR/$sales;Inventory=$stock/$sales;Trade=$vendors/$sales;Equipment=$capitalPayables/$sales}
        }
        [pscustomobject]@{
            Year=$p; Ends=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$sales
            NorthAmerica=$revNA; International=$revIN; AWS=$salesAWS; AWSFY27PreStub=$fy27Cloud
            NorthAmericaEBIT=$profNA.EBIT; InternationalEBIT=$profIN.EBIT; AWSEBIT=$cloudEbit
            EBIT=$ebit; Margin=$ebit/$sales; Growth=$sales/$priorPeriodSales-1d
            Interest=$interest; Tax=$tax; CashTax=$tax-$timing; NetIncomeToCommon=$netIncome
            DA=$dep; Capex=$capex; WCInvestment=$cashUseWC; OtherInvestment=$otherUse
            NetInvestment=$netInv; NetBorrowing=$netDebt; OwnerCF=$fcfe; DiscountFactor=$factor
            DiscountedOwnerCF=$fcfe*$factor; NOPAT=$opAfterTax; WorkingCapital=$workingClose
            PPE=$assetPPE; OperatingAssets=$assetTotal; OperatingLiabilities=$opLiabTotal
            OtherOperatingNet=$otherNet; Debt=$debt; OperatingEquity=$equity; OperatingCash=$cashReserve
            AR=$claimsAR; Inventory=$stock; OtherOperatingAssets=$otherGross; TradePayables=$vendors
            EquipmentPayables=$capitalPayables; OperatingLeases=$leaseLiab; OtherOperatingLiab=$othLiab
            AdditionalOperatingDTL=$dtl; Ads=$salesNA[3]+$salesIN[3]
        }
        $prevNA=$salesNA; $prevIN=$salesIN; $prevCore=$salesC; $prevAI=$salesAI
        $priorPeriodSales=$sales; $working=$workingClose; $prevOther=$otherNet
    }

    $last=$forecast[-1]
    $g=$case.Growth
    $R=$case.Return
    $tailTax=At $case TaxRate 10
    $nopat11=($last.EBIT*(1d+$g))*(1d-$tailTax)
    $earnings11=$nopat11-$last.Debt*(At $case BorrowRate 10)*(1d-$tailTax)
    $invest11=($g/$R)*$nopat11
    $debt11=$lev*$invest11
    if($mode -eq 'no debt'){ $debt11=0d }
    $cf11=$earnings11-$invest11+$debt11
    $pvTerminal=$cf11*$factor/($rate-$g)
    $ant=$grossAnt*$case.Anthropic
    $oi=$openAIBasis*$openAIRealization*$case.OpenAI
    [decimal]$taxable=0d
    if($ant -gt $anthropicBasis){$taxable+=$ant-$anthropicBasis}
    if($oi -gt $openAIBasis){$taxable+=$oi-$openAIBasis}
    $strategic=$ant+$oi+$grossSmall-$taxable*$disposalTax
    $excess=$freeCash+$strategic
    $facility=-$anthropicFacility[$id][0]*$forecast[1].DiscountFactor+$anthropicFacility[$id][1]*$forecast[3].DiscountFactor
    $rawValue=($pv+$pvTerminal+$excess+$facility)/$shares
    $value=$rawValue
    if($value -lt 0d){ $value=0d }
    if($mode -ne 'freeze'){
        Assert-Near $last.NetInvestment ($last.NOPAT*$g/$R) "$id P10 capital convergence"
        if([math]::Abs([decimal]($last.Growth-$g)) -gt 0.02d){ throw "$id P10 growth outside terminal band." }
    }
    [pscustomobject]@{
        Rows=$forecast; Value=$value; Unfloored=$rawValue; AdQ4=$ads; AdQ4Growth=$ads/($fy25Category[3]-$nine25Category[3])-1d
        PV=$pv; PVTerminal=$pvTerminal; Excess=$excess; Strategic=$strategic; Facility=$facility
        NOPAT11=$nopat11; Investment11=$invest11; Debt11=$debt11; Owner11=$cf11
        PeakNetBorrowing=($forecast.NetBorrowing | Sort-Object -Descending | Select-Object -First 1)
    }
}

function Recover-Common($stress) {
    $row=$stress.Rows[2]
    $estate=$row.OperatingCash+$row.PPE*$distressedPPE+($row.AR+$row.Inventory)*$distressedReceivablesInventory+
        ($row.OtherOperatingAssets-$historyGoodwill)*$distressedOther+$stress.Strategic*$distressedStrategic
    $claims=$row.Debt+$row.TradePayables+$row.EquipmentPayables+$row.OperatingLeases*$leaseClaimFraction+
        $row.OtherOperatingLiab+$row.AdditionalOperatingDTL+$winddownCost
    $unfloored=($estate-$claims)*$row.DiscountFactor/$shares
    $value=$unfloored
    if($value -lt 0d){ $value=0d }
    [pscustomobject]@{Value=$value;Unfloored=$unfloored;Estate=$estate;Claims=$claims}
}

# The original calculation sheet is read only after independently rebuilding
# the forecasts. It is used to check the published rows and results.
$orig=@{}
$correct=@{}
foreach($id in $scenarios.Keys){
    $orig[$id]=Get-Forecast $id $discount 'base' $false
    $correct[$id]=Get-Forecast $id $discount 'base' $true
}
$proof=@('Revenue','NorthAmerica','International','AWS','EBIT','Interest','Tax','CashTax',
    'NetIncomeToCommon','DA','Capex','WCInvestment','OtherInvestment','NetInvestment','NetBorrowing','OwnerCF',
    'DiscountFactor','DiscountedOwnerCF','PPE','WorkingCapital','OtherOperatingNet','OperatingAssets','OperatingLiabilities','Debt','OperatingEquity')
$checked=0
foreach($id in $scenarios.Keys){
    $published=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-model-$id-schedule.csv")
    for($i=0;$i -lt $published.Count;$i++){
        if($published[$i].Ends -ne $orig[$id].Rows[$i].Ends){throw "Period timing discrepancy $id / $i."}
        foreach($field in $proof){
            Assert-Near $orig[$id].Rows[$i].$field ([decimal]$published[$i].$field) "$id-$i published $field"
            $checked++
        }
    }
}

$beforeW6=Recover-Common $orig.W5
$afterW6=Recover-Common $correct.W5
[decimal]$beforeWeighted=$beforeW6.Value*$w6Probability
[decimal]$afterWeighted=$afterW6.Value*$w6Probability
$display=foreach($id in $scenarios.Keys){
    $case=$scenarios[$id]
    $before=$orig[$id]
    $after=$correct[$id]
    $beforeWeighted+=$case.Probability*$before.Value
    $afterWeighted+=$case.Probability*$after.Value
    $lower=Get-Forecast $id ($discount-0.01d) 'base' $true
    $higher=Get-Forecast $id ($discount+0.01d) 'base' $true
    $noDebt=Get-Forecast $id $discount 'no debt' $true
    $frozen=Get-Forecast $id $discount 'freeze' $true 5
    $correctedFreezeP3=Get-Forecast $id $discount 'freeze' $true 3
    $beforeFreeze=Get-Forecast $id $discount 'freeze' $false
    [pscustomobject][ordered]@{
        ID=$id; Odds=$case.Probability; Original=$before.Value; Corrected=$after.Value
        WeightedDelta=$case.Probability*($after.Value-$before.Value)
        RMinus100=$lower.Value; RPlus100=$higher.Value; NoNewDebt=$noDebt.Value; FrozenP5=$frozen.Value
        CorrectedFreezeP3=$correctedFreezeP3.Value
        RecomputedOriginalFreeze=$beforeFreeze.Value
        OwnerP1=$after.Rows[0].OwnerCF; OwnerP10=$after.Rows[-1].OwnerCF; P10Growth=$after.Rows[-1].Growth
        P10Margin=$after.Rows[-1].Margin; P3Margin=$after.Rows[2].Margin
        P1AWS=$after.Rows[0].AWS; FY27AWS=$after.Rows[0].AWSFY27PreStub
        R11NOPAT=$after.NOPAT11; R11Net=$after.Investment11; R11Owner=$after.Owner11
        P1to10PV=$after.PV; TerminalPV=$after.PVTerminal; Excess=$after.Excess; Facility=$after.Facility
        PeakBorrowing=$after.PeakNetBorrowing
        EBITPerAddedDollarP1P5=($after.Rows[4].EBIT-$after.Rows[0].EBIT)/($after.Rows[4].Revenue-$after.Rows[0].Revenue)
        EBITPerAddedDollarP5P10=($after.Rows[9].EBIT-$after.Rows[4].EBIT)/($after.Rows[9].Revenue-$after.Rows[4].Revenue)
        MinCoverage=($after.Rows | ForEach-Object {$_.EBIT/$_.Interest} | Sort-Object | Select-Object -First 1)
        P5Margin=$after.Rows[4].Margin; P5CapexRatio=$after.Rows[4].Capex/$after.Rows[4].Revenue
        P5DARatio=$after.Rows[4].DA/$after.Rows[4].Revenue
        P5WCRatio=$after.Rows[4].WorkingCapital/$after.Rows[4].Revenue
    }
}
$zero=[pscustomobject][ordered]@{ ID='W6'; Original=$beforeW6.Value; Corrected=$afterW6.Value
    UnflooredOriginal=$beforeW6.Unfloored; UnflooredCorrected=$afterW6.Unfloored
    Estate=$afterW6.Estate; Claims=$afterW6.Claims }
$historical24=285.970d+(52.623d+5.017d+0.151d+10.602d+7.412d)-
    (101.202d-637.959d*$minimumCashRatio+22.1d-$amzn24MarketableEquity-$amzn24InvestmentDTL)
$historical25=411.065d+(65.648d+2.748d+0.455d+12.286d+8.158d)-
    (123.029d-716.924d*$minimumCashRatio+69.1d-3.687d-$amzn25InvestmentDTL)
$historicalROIC=79.975d*0.78d/(($historical24+$historical25)/2d)
$nearTTMReturn=$ttm.EBIT*0.78d/(($historical25+$sepCapital)/2d)
$sep25FinancialTax=($sep25AnthropicBook-$sep25AnthropicPaid)*$disposalTax
$matchedSep25Capital=$sep25BookEquity+$sep25FinancingDebt-
    ($sep25Liquid-$minimumCashRatio*$sep25TTMSales+$sep25Portfolio-$sep25MarketableOverlap-$sep25FinancialTax)
$matchedTTMReturn=$ttm.EBIT*0.78d/(($matchedSep25Capital+$sepCapital)/2d)
$incrementalYTD=($filing.EBIT[4]-$filing.EBIT[3]-$sep25PrimeCharge)/($filing.Sales[4]-$filing.Sales[3])
$msStart=343.479d+40.152d+2.999d+46.172d-94.565d-15.405d
$msEnd=442.387d+31.067d+9.227d+66.594d-$ms26CashAndST-36.348d
$msReturn=155.237d*0.79d/(($msStart+$msEnd)/2d)

[pscustomobject][ordered]@{
    Rate=$discount; TrailingRevenue=$ttm.Sales; TrailingEBIT=$ttm.EBIT; TrailingNI=$ttm.Income
    TrailingBroadDA=$ttm.BroadDA; TrailingPropertyDA=$ttm.PropertyDA; TrailingSBC=$ttm.SBC
    TrailingNetCapex=$ttmCashCapex; TrailingWorkingCapital=$ttmWC; TrailingWideInvestment=$ttmWide
    TrailingMixedInvestments=$ttm.AcqInvestments; TrailingCFO=$ttm.CFO; BorrowingShare=$lev
    SeptemberIC=$sepCapital; NovemberOpeningIC=$openingCapital; Q4Sales=$q4Sum; Q4EBIT=$q4Op
    Q4CashCapex=$q4Cap; OctNovSales=$salesOctNov; OctNovEBIT=$ebitOctNov
    OctNovCashMove=$stubCFO-$stubCapitalSpend; OriginalQ4AdGrowth=$orig.W1.AdQ4Growth
    CorrectedQ4AdGrowth=$correct.W1.AdQ4Growth
    OriginalQ4Ads=$orig.W1.AdQ4; CorrectedQ4Ads=$correct.W1.AdQ4; AnnualFieldsCrossChecked=$checked
    Amzn2024Capital=$historical24; Amzn2025Capital=$historical25
    Amzn2025ROIC=$historicalROIC; TTMComparableToPriorModel=$nearTTMReturn
    TTMOpeningCapitalSep25=$matchedSep25Capital; MatchedTTMROIC=$matchedTTMReturn
    IncrementalNormalizedYTD=$incrementalYTD
    Microsoft25Capital=$msStart; Microsoft26Capital=$msEnd; Microsoft26ROIC=$msReturn
    OriginalWeighted=$beforeWeighted; CorrectedWeighted=$afterWeighted; Change=$afterWeighted-$beforeWeighted
} | Format-List

$display | ConvertTo-Csv -NoTypeInformation
$display | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-refute-valuations.csv')
$zero | Format-List
foreach($id in $scenarios.Keys){
    $correct[$id].Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "04-refute-$id-schedule.csv")
}

