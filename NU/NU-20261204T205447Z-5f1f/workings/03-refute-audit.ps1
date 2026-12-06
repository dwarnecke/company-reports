param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Load only reviewed source inputs. No original forecast function or output is used as an input.
$sourcePath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$source = Get-Content -Raw -LiteralPath $sourcePath
$begin = $source.IndexOf('$Date =')
$end = $source.IndexOf('function Blend')
if ($begin -lt 0 -or $end -le $begin) { throw 'Driver declarations unavailable.' }
. ([scriptblock]::Create($source.Substring($begin,$end-$begin)))

if ([decimal]100*[decimal]1.10*[decimal]1.10 -ne [decimal]121) { throw 'Decimal preflight failed.' }
function Mix([decimal]$from,[decimal]$to,[decimal]$fraction) {
    $from - $from*$fraction + $to*$fraction
}
function Scale-Point($points,[int]$p,[int]$j,[bool]$bend) {
    $keys = @($points.Keys | Sort-Object)
    foreach($right in $keys) {
        if($right -eq $p) { return [decimal]$points[$right][$j] }
        if($right -gt $p) {
            $t = ([decimal]$p-[decimal]$left)/([decimal]$right-[decimal]$left)
            if($left -ge 5 -and $bend) { $t += [decimal]0.4*$t*([decimal]1-$t) }
            return (Mix $points[$left][$j] $points[$right][$j] $t)
        }
        $left = $right
    }
    throw 'No interpolation endpoints.'
}
function Average([decimal]$first,[decimal]$last) { ($first+$last)/[decimal]2 }
function Total($items) {
    $amount = [decimal]0
    foreach($item in $items) { $amount += [decimal]$item }
    $amount
}
function Calc-Risk($book) {
    $book.Card*$RwaWeights[0]+($book.Loan-$book.Secured)*$RwaWeights[1]+$book.Secured*$RwaWeights[2]+$book.Deposits*$RwaWeights[3]
}
function Other-Liabilities($book) {
    $book.Deposits+$book.Network+$book.Covered+$book.OtherLiab
}
function Nonliquid-Assets($book) {
    $book.Card+$book.Loan-$book.Allowance+$book.DTA+$book.OtherAsset+$Goodwill
}
function Calc-Liquid($book) {
    $book.NWC+(Other-Liabilities $book)-(Nonliquid-Assets $book)
}
# Independent source totals, Q3 IFRS financial position and notes. USD billions.
$commonIssuedAtSep=[decimal]4.838534315
$ordinaryDilutive=[decimal]0.044299+[decimal]0.002108
$ceoRestricted=[decimal]0.013577733
$sharesAudit=$commonIssuedAtSep+$ordinaryDilutive+$ceoRestricted
$sepLiquid = [decimal]13.772277 + [decimal]21.151515 + [decimal]10.220487
$sepNetCredit = [decimal]22.361493 + [decimal]12.209458
$cashSepExcess = [decimal]3.6-[decimal]1.0
$financingSep = [decimal]3.081238
$investedSep = [decimal]87.428575-[decimal]73.083638+$financingSep-$cashSepExcess
$debtFraction = $financingSep/$investedSep
$sep = @{
    Card=$Quarter.Card; Loan=$Quarter.Loan; Secured=$Quarter.Secured; Deposits=$Quarter.Deposits
    Network=$Quarter.Network; Covered=$Quarter.SecuredFunding; Allowance=$Quarter.Card+$Quarter.Loan-$sepNetCredit
    DTA=$Quarter.DTA; OperatingCash=$Quarter.Cash-$cashSepExcess; Reserves=$Quarter.Reserves
    OtherAsset=$Quarter.Assets-$sepLiquid-$sepNetCredit-$Quarter.DTA-$Goodwill-$Quarter.PlantSoftwareROU
    OtherLiab=$Quarter.Liabilities-$Quarter.Deposits-$Quarter.Network-$Quarter.SecuredFunding-$financingSep
    NWC=$investedSep-$Quarter.PlantSoftwareROU
}
$capitalStart = ($sep.NWC-$sep.DTA-$Goodwill)/(Calc-Risk $sep)
$fy = @{
    Card=$sep.Card*$Q4Scale.Card; Loan=$sep.Loan*$Q4Scale.Loan; Secured=$sep.Secured*[decimal]1.12
    Deposits=$sep.Deposits*$Q4Scale.Deposits; Network=$sep.Network*$Q4Scale.Card
    Covered=$sep.Covered*$Q4Scale.Deposits; OperatingCash=$sep.OperatingCash*$Q4Scale.Deposits
    Reserves=$sep.Reserves*$Q4Scale.Deposits; OtherAsset=$sep.OtherAsset*$Q4Scale.Other
    OtherLiab=$sep.OtherLiab*$Q4Scale.Other; DTA=$sep.DTA*$Q4Scale.Other
}
$fy.Allowance=$fy.Card*$CreditAllowanceCard+$fy.Loan*$CreditAllowanceLoan
$fy.NWC=$capitalStart*(Calc-Risk $fy)+$fy.DTA+$Goodwill
$elapsedDays=($Date-[datetime]'2026-09-30').Days
$quarterDays=([datetime]'2026-12-31'-[datetime]'2026-09-30').Days
$quarterYears=[decimal]$quarterDays/[decimal]365
$elapsed=[decimal]$elapsedDays/[decimal]$quarterDays
$stub=[decimal]1-$elapsed
$nextCalendarStub=[decimal]($Date.AddYears(1)-[datetime]'2026-12-31').Days/[decimal]365
$qCard=Average $sep.Card $fy.Card
$qUnsecured=Average ($sep.Loan-$sep.Secured) ($fy.Loan-$fy.Secured)
$qSecure=Average $sep.Secured $fy.Secured
$qDeposit=Average $sep.Deposits $fy.Deposits
$qCovered=Average $sep.Covered $fy.Covered
$qCash=Average (Calc-Liquid $sep) (Calc-Liquid $fy)
$q4 = [ordered]@{
    CardRev=$qCard*$Q4Rates.Card*$quarterYears
    UnsecuredRev=$qUnsecured*$Q4Rates.Unsecured*$quarterYears
    SecuredRev=$qSecure*$Q4Rates.Secured*$quarterYears
    FloatRev=$qCash*$Q4Rates.Liquidity*$quarterYears
    Fees=($Q4Rates.Volume*$Q4Rates.Take+$Q4Rates.FeesOther)*$quarterYears
    OtherRev=$Q4Rates.RevenueOther*$quarterYears
    DepCost=$qDeposit*$Q4Rates.Deposit*$quarterYears
    ECL=($qCard*$Q4Rates.CardLoss+$qUnsecured*$Q4Rates.UnsecuredLoss+$qSecure*$Q4Rates.SecuredLoss)*$quarterYears+[decimal]0.012
    Txn=$Q4Rates.Volume*[decimal]0.00265*$quarterYears
    Service=[decimal]0.252; SBC=[decimal]0.109; DA=[decimal]0.046; Capex=[decimal]0.116
}
$q4.Revenue = Total @($q4.CardRev,$q4.UnsecuredRev,$q4.SecuredRev,$q4.FloatRev,$q4.Fees,$q4.OtherRev)
$q4.OtherFunding = $qCovered*$Q4Rates.Collateral*$quarterYears+$q4.Revenue*[decimal]0.021
$q4.Marketing = $q4.Revenue*$Q4Rates.Marketing
$q4.Overhead = $q4.Revenue*$Q4Rates.GACash
$q4.Op = $q4.Revenue-(Total @($q4.DepCost,$q4.ECL,$q4.Txn,$q4.Service,$q4.SBC,$q4.DA,$q4.OtherFunding,$q4.Marketing,$q4.Overhead))
$q4.Interest = $financingSep*$Q4Rates.Bills*$quarterYears
$q4Taxable = $q4.Op-$q4.Interest
$q4.Tax = $q4Taxable*$Q4Rates.Taxes
$q4.NI = $q4Taxable-$q4.Tax-[decimal]0.001
$q4Investment = $fy.NWC-$sep.NWC+$q4.Capex-$q4.DA
$openingExcess = $cashSepExcess+$elapsed*($q4.NI-$q4Investment*([decimal]1-$debtFraction))
$valDateBook = @{}
foreach($k in $sep.Keys) { $valDateBook[$k] = Mix $sep[$k] $fy[$k] $elapsed }

$countryRaw=@()
for($j=0;$j -lt 4;$j++){
    $n=[decimal]$Start.Active[$j]
    $countryRaw+=@{Card=$n*[decimal]$Start.Card[$j]/1000; Loan=$n*[decimal]$Start.Loan[$j]/1000
        Deposits=$n*[decimal]$Start.Deposits[$j]/1000; Spend=$n*[decimal]$Start.Purchase[$j]/1000; Active=$n*[decimal]1.018}
}
$inputSums = @{}
foreach($column in @('Card','Loan','Deposits')){
    $inputSums[$column] = Total @($countryRaw | ForEach-Object { $_[$column] })
}

function Run-Audit([string]$id,[bool]$closeWeights,[bool]$correctFreeze,[bool]$dropPremium,[bool]$correctDta,[decimal]$rateChange=0,[bool]$noNewDebt=$false,[bool]$freeze=$false) {
    $p=$Inputs
    $case=$Scenarios[$id]
    $years=[int]$case.Horizon
    $required=[decimal]0.0508+[decimal]0.0462+$rateChange
    $growth=[decimal]$p.Growth
    $prev=$valDateBook
    $plant = $Quarter.PlantSoftwareROU+$elapsed*($q4.Capex-$q4.DA)
    $debt = $financingSep+$elapsed*$q4Investment*$debtFraction
    $openingDebt = $debt
    $pvFlows = [decimal]0
    $discountBase = [decimal]1
    $result = [System.Collections.Generic.List[object]]::new()
    $oldGeo=@()
    $split = if($closeWeights){$inputSums}else{@{Card=[decimal]27.25;Loan=[decimal]14.39;Deposits=[decimal]47.39}}
    foreach($geo in $countryRaw){
        $oldGeo+=@{
            Card=$fy.Card*$geo.Card/$split.Card; Loan=$fy.Loan*$geo.Loan/$split.Loan
            Secured=$fy.Secured*$geo.Loan/$split.Loan; Deposits=$fy.Deposits*$geo.Deposits/$split.Deposits
            Spend=$geo.Spend; Active=$geo.Active
        }
    }
    for($year=1;$year -le $years;$year++){
        $weight=[decimal]$year/[decimal]$years
        $season=[math]::Min([decimal]1,[decimal]$year/[decimal]5)
        $priceFade=if($id -eq 'G'){if($year -le 10){[decimal]0.058*$year}else{[decimal]0.58+[decimal]0.042*($year-10)}}elseif($id -eq 'C'){[math]::Min([decimal]1,[decimal]$year/[decimal]8)}else{$weight}
        $shock=if($year -eq 2){[decimal]1}elseif($year -eq 3){[decimal]0.30}else{[decimal]0}
        $capitalExtra=if($year -eq 2){[decimal]0.012}elseif($year -eq 3){[decimal]0.005}else{[decimal]0}
        $securedShare=if($year -le 5){Mix ([decimal]0.236) $case.Secured5 $season}else{
            $secFade=if($id -eq 'C'){[math]::Min([decimal]1,([decimal]$year-5)/[decimal]3)}else{([decimal]$year-5)/([decimal]$years-5)}
            Mix $case.Secured5 $case.SecuredEnd $secFade
        }
        $stockFactor=[decimal]1-$StressP2Volume*[decimal]0.45*$shock
        $country=@()
        $endBook=@{Card=[decimal]0;Loan=[decimal]0;Secured=[decimal]0;Deposits=[decimal]0;Network=[decimal]0}
        $beginLiquid=if($year -eq 1){Calc-Liquid $fy}else{$priorFloatBalance}
        $coverOpen = if($year -eq 1 -and $closeWeights){$fy.Covered}else{$prev.Covered}
        $income=[ordered]@{CardRev=[decimal]0;UnsecuredRev=[decimal]0;SecuredRev=[decimal]0;Fees=[decimal]0;DepCost=[decimal]0;ECL=[decimal]0}
        $avgCustomers=[decimal]0
        $allSpend=[decimal]0
        $geoCreditFees=@([decimal]0,[decimal]0,[decimal]0,[decimal]0)
        $fadeSec=Mix ([decimal]0.249) ([decimal]0.206) $weight
        $cardCarry=Mix ([decimal]0.403) $(if($id -eq 'C'){[decimal]0.414}else{[decimal]0.455}) $season
        $cardPrice=Mix ([decimal]0.685) $case.CardYieldEnd $priceFade
        $loanPrice=Mix ([decimal]0.615) $case.LoanYieldEnd $priceFade
        $depositPrice=Mix ([decimal]0.108) $case.DepositYieldEnd $priceFade
        $take=Mix ([decimal]0.01145) $case.CardTakeEnd $priceFade
        $creditShock=$shock*$StressP2AdditionalLoss*$(if($id -eq 'C'){[decimal]0.83}else{[decimal]1})
        $cardLoss=(Mix ([decimal]0.134) $case.LossEnd $weight)+$creditShock
        $loanLoss=(Mix ([decimal]0.216) ([decimal]$case.LossEnd+[decimal]0.06) $weight)+$creditShock
        $securedLoss=(Mix ([decimal]0.043) ([decimal]0.037) $weight)+$creditShock/[decimal]3
        for($j=0;$j -lt 4;$j++){
            $growGeo=$id -ne 'C'
            $act=Scale-Point $case.Active $year $j $growGeo
            $cd=$act*(Scale-Point $case.Card $year $j $growGeo)*$stockFactor/[decimal]1000
            $ln=$act*(Scale-Point $case.Loan $year $j $growGeo)*$stockFactor/[decimal]1000
            $dp=$act*(Scale-Point $case.Deposits $year $j $growGeo)/[decimal]1000
            $pv=$act*(Scale-Point $case.Purchase $year $j $growGeo)*([decimal]1-[decimal]0.02*$shock)/[decimal]1000
            $sc=$ln*$(if($j -eq 0){$securedShare}elseif($j -eq 3){[decimal]0.22}else{[decimal]0.55*$securedShare})
            $country+=@{Card=$cd;Loan=$ln;Secured=$sc;Deposits=$dp;Spend=$pv;Active=$act}
            $endBook.Card+=$cd; $endBook.Loan+=$ln; $endBook.Secured+=$sc; $endBook.Deposits+=$dp; $endBook.Network+=$cd*$NetworkRatio[$j]
            $prior=$oldGeo[$j]
            $cards=Average $prior.Card $cd
            $secured=Average $prior.Secured $sc
            $unsecured=Average ($prior.Loan-$prior.Secured) ($ln-$sc)
            $dpAvg=Average $prior.Deposits $dp
            $spendAvg=Average $prior.Spend $pv
            $userAvg=Average $prior.Active $act
            $avgCustomers+=$userAvg
            $allSpend+=$spendAvg
            $priceFactor=@([decimal]1.022,[decimal]0.89,[decimal]0.95,[decimal]0.42)[$j]
            $securedFactor=@([decimal]1,[decimal]0.89,[decimal]0.93,[decimal]0.62)[$j]
            $depositFactor=@([decimal]1,[decimal]0.95,[decimal]0.78,[decimal]0.50)[$j]
            $riskFactor=@([decimal]1,[decimal]1.08,[decimal]1.06,[decimal]0.60)[$j]
            $cardEarn=$cards*$cardCarry*$cardPrice*$priceFactor
            $loanEarn=$unsecured*$loanPrice*$priceFactor
            $securedEarn=$secured*$fadeSec*$securedFactor
            $fees=$spendAvg*$take+$userAvg*([decimal]7.6+[decimal]4*$weight)/[decimal]1000
            $geoCreditFees[$j]=$cardEarn+$loanEarn+$securedEarn+$fees
            $income.CardRev+=$cardEarn; $income.UnsecuredRev+=$loanEarn; $income.SecuredRev+=$securedEarn; $income.Fees+=$fees
            $income.DepCost+=$dpAvg*$depositPrice*$depositFactor
            $income.ECL+=($cards*$cardLoss+$unsecured*$loanLoss+$secured*$securedLoss)*$riskFactor
        }
        $endBook.Covered = $endBook.Deposits*$AssetLinkedFunding
        $endBook.OtherAsset = Mix $prev.OtherAsset ($endBook.Deposits*[decimal]0.0575) ([decimal]0.32)
        $endBook.OtherLiab = $valDateBook.OtherLiab*$endBook.Deposits/$valDateBook.Deposits
        $endBook.OperatingCash = $endBook.Deposits*(Mix ([decimal]0.23) ([decimal]0.175) $weight)
        $endBook.Reserves = $endBook.Deposits*$ReserveRatio
        $grossBook=$endBook.Card+$endBook.Loan
        $dtaShock=if($correctDta){$shock*[decimal]0.006}else{[decimal]0}
        $endBook.DTA = $grossBook*((Mix ([decimal]0.077) ([decimal]0.045) $weight)+$dtaShock)
        $endBook.Allowance=$endBook.Card*$CreditAllowanceCard+$endBook.Loan*$CreditAllowanceLoan+$grossBook*$shock*[decimal]0.012
        $risk=Calc-Risk $endBook
        $endBook.NWC=$risk*((Mix $capitalStart $p.EndCapitalRatio $weight)+$capitalExtra)+$endBook.DTA+$Goodwill
        $income.OtherRev=(Mix ([decimal]0.12) ([decimal]0.08) $season)+$avgCustomers*[decimal]0.00035
        $floatRate=Mix ([decimal]0.116) $case.MarketYieldEnd $priceFade
        $beforeFloat=Total @($income.CardRev,$income.UnsecuredRev,$income.SecuredRev,$income.Fees,$income.OtherRev)
        $income.FloatRev=$floatRate*(Average $beginLiquid (Calc-Liquid $endBook))
        if($freeze -and $correctFreeze -and $year -gt $case.PreFade){
            # End liquidity = frozen NWC ratio * revenue + operating liabilities - nonliquid assets.
            $endLiquidityWithoutCapital=(Other-Liabilities $endBook)-(Nonliquid-Assets $endBook)
            $closedRev=($beforeFloat+$floatRate*($beginLiquid+$endLiquidityWithoutCapital)/[decimal]2)/
                ([decimal]1-$floatRate*$frozen.Working/[decimal]2)
            $income.FloatRev=$closedRev-$beforeFloat
        }
        $income.Revenue=$beforeFloat+$income.FloatRev
        $income.OtherFunding=(Average $coverOpen $endBook.Covered)*(Mix ([decimal]0.068) ([decimal]0.056) $weight)+$income.Revenue*[decimal]0.022
        $income.ECL+=$income.Revenue*$LossDragFastMix
        $income.Txn=$allSpend*(Mix ([decimal]0.00264) ([decimal]0.00252) $weight)
        $income.Service=$avgCustomers*(Mix ([decimal]8) $(if($id -eq 'C'){[decimal]12.2}else{[decimal]10}) $weight)/[decimal]1000
        $income.Marketing=$income.Revenue*(Mix ([decimal]0.017) ([decimal]0.013) $weight)
        $income.Overhead=$income.Revenue*(Mix ([decimal]0.095) $case.ExpenseEnd $weight)
        $income.SBC=$income.Revenue*(Mix ([decimal]0.0185) ([decimal]0.0155) $weight)
        $income.DA=$plant*[decimal]0.19+$income.Revenue*[decimal]0.002
        $income.Capex=$income.Revenue*(Mix ([decimal]0.019) ([decimal]0.016) $weight)
        $income.Op=$income.Revenue-(Total @($income.DepCost,$income.OtherFunding,$income.ECL,$income.Txn,$income.Service,
            $income.Marketing,$income.Overhead,$income.SBC,$income.DA))
        $localPeriod=[decimal]1
        if($year -eq 1) {
            $localPeriod=$nextCalendarStub
            foreach($k in @($income.Keys)) { $income[$k]=$income[$k]*$localPeriod+$q4[$k]*$stub }
        }
        if($year -eq $case.PreFade){
            $frozen=@{Working=$endBook.NWC/$income.Revenue; Cap=$income.Capex/$income.Revenue
                DA=$income.DA/$income.Revenue; Margin=$income.Op/$income.Revenue}
        }
        if($freeze -and $year -gt $case.PreFade) {
            $income.Op=$frozen.Margin*$income.Revenue
            $income.DA=$frozen.DA*$income.Revenue
            $income.Capex=$frozen.Cap*$income.Revenue
            $endBook.NWC=$frozen.Working*$income.Revenue
        }
        $wc=$endBook.NWC-$prev.NWC
        $invest=$wc+$income.Capex-$income.DA
        $newDebt=if($noNewDebt){[decimal]0}else{$invest*$debtFraction}
        $billsRate=Mix ([decimal]0.136) ([decimal]0.101) $weight
        $p1BillInterest=$openingDebt*$Q4Rates.Bills*$stub*$quarterYears
        $interest=if($year -eq 1){$p1BillInterest+$openingDebt*$billsRate*$nextCalendarStub}else{$debt*$billsRate}
        $lawWeight=if($year -eq 1){[decimal]0}elseif($year -eq 2){[decimal]0.93}else{[decimal]1}
        $taxRate=(Mix ([decimal]0.239) $case.TaxEnd $weight)+$p.EndTaxShift*$lawWeight
        $pretax=$income.Op-$interest
        $tax=$pretax*$taxRate
        if($year -eq 1){
            $stubPretax=$q4.Op*$stub-$p1BillInterest
            $tax=$stubPretax*$Q4Rates.Taxes+($pretax-$stubPretax)*$taxRate
        }
        $ni=$pretax-$tax-$income.Revenue*[decimal]0.00015
        $owner=$ni-$invest+$newDebt
        $openingEquity=$prev.NWC+$plant-$debt
        $plant+=$income.Capex-$income.DA
        $debt+=$newDebt
        $endEquity=$endBook.NWC+$plant-$debt
        $liquid=Calc-Liquid $endBook
        $assets=(Nonliquid-Assets $endBook)+$liquid+$plant
        $liabs=(Other-Liabilities $endBook)+$debt
        $discountBase *= [decimal]1+$required
        $discounted=$owner/$discountBase
        $pvFlows+=$discounted
        $allocation=@()
        for($j=0;$j -lt 4;$j++){
            $share=$country[$j].Deposits/$endBook.Deposits
            $extra=$income.FloatRev+$income.OtherRev
            if($year -eq 1){$extra+=($q4.Revenue-$q4.FloatRev-$q4.OtherRev)*$stub}
            $allocation+=($geoCreditFees[$j]*$localPeriod+$extra*$share)
        }
        $result.Add([pscustomobject]@{
            ID=$id; Period=$year; Revenue=$income.Revenue; NetIncome=$ni; Op=$income.Op; Margin=$income.Op/$income.Revenue
            Float=$income.FloatRev; Card=$income.CardRev; Unsecured=$income.UnsecuredRev; Secured=$income.SecuredRev; Fees=$income.Fees; OtherRevenue=$income.OtherRev
            Brazil=$allocation[0]; Mexico=$allocation[1]; Colombia=$allocation[2]; Global=$allocation[3]
            DepCost=$income.DepCost; OtherFunding=$income.OtherFunding; ECL=$income.ECL; Txn=$income.Txn; Service=$income.Service
            Marketing=$income.Marketing; Overhead=$income.Overhead; SBC=$income.SBC
            Tax=$tax; BillsInterest=$interest; DA=$income.DA; Capex=$income.Capex; WC=$wc; Borrow=$newDebt; CF=$owner; PV=$discounted
            Assets=$assets; Liabilities=$liabs; Equity=$endEquity; OperatingLiquidity=$liquid; NetCredit=$grossBook-$endBook.Allowance
            Deposits=$endBook.Deposits; NetWork=$endBook.Network; OtherDebt=$endBook.Covered+$endBook.OtherLiab; Bills=$debt
            RWA=$risk; NWC=$endBook.NWC; DTA=$endBook.DTA; Fixed=$plant; TaxRate=$taxRate
            BSError=$assets-$liabs-$endEquity; BridgeError=$endEquity-$openingEquity-$ni+$owner
            RevenueCheck=$income.Revenue-(Total $allocation)
            FreezeFloatError=$income.FloatRev-$floatRate*(Average $beginLiquid $liquid)
        })
        $prev=$endBook
        $priorFloatBalance=$liquid
        $oldGeo=$country
    }
    $terminalReturn=$required
    if($case.CarryMoat -and -not $dropPremium){$terminalReturn+=$p.TerminalMoatSpread}
    $last=$result[$result.Count-1]
    $terminalOp=$last.Op*([decimal]1+$growth)
    $tTax=([decimal]1-$last.TaxRate)
    $tNopat=$terminalOp*$tTax
    $tNi=($terminalOp-$last.Bills*[decimal]0.101)*$tTax-$last.Revenue*([decimal]1+$growth)*[decimal]0.00015
    $tInvest=$growth*$tNopat/$terminalReturn
    $tBills=if($noNewDebt){[decimal]0}else{$tInvest*$debtFraction}
    $tCash=$tNi-$tInvest+$tBills
    $tv=$tCash/($required-$growth)
    $pvTV=$tv/$discountBase
    $rawValue=($pvFlows+$pvTV+$openingExcess)/$sharesAudit
    return [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Revenue5=$result[4].Revenue; Revenue10=$result[9].Revenue
        Value=[math]::Max([decimal]0,$rawValue); RawValue=$rawValue; ExplicitPV=$pvFlows; TerminalPV=$pvTV
        NOPAT=$tNopat; TerminalNI=$tNi; TerminalInvestment=$tInvest; TerminalBorrow=$tBills; TerminalCash=$tCash
        TerminalValue=$tv; Return=$terminalReturn; Discount=$required; Rows=$result
    }
}

$bothFixes=@()
$fullAudit=@()
$openingP1=@()
$allSteps=[ordered]@{Original=[decimal]0; CloseCorrect=[decimal]0; DtaCorrect=[decimal]0; Final=[decimal]0}
foreach($id in $Scenarios.Keys){
    $old=Run-Audit $id $false $false $false $false
    $newOpen=Run-Audit $id $true $false $false $false
    $newDta=Run-Audit $id $true $false $false $true
    $corrected=Run-Audit $id $true $true $true $true
    $legacyFrozen=Run-Audit $id $false $false $false $false 0 $false $true
    $pairedFrozen=Run-Audit $id $false $true $false $false 0 $false $true
    $frozen=Run-Audit $id $true $true $true $true 0 $false $true
    $minus=Run-Audit $id $true $true $true $true ([decimal]-0.01)
    $plus=Run-Audit $id $true $true $true $true ([decimal]0.01)
    $none=Run-Audit $id $true $true $true $true 0 $true
    foreach($review in @($old,$newOpen,$newDta,$corrected,$legacyFrozen,$pairedFrozen,$frozen,$minus,$plus,$none)){
        foreach($row in $review.Rows){
            if([math]::Abs([decimal]$row.BSError) -gt [decimal]0.0000001 -or
                [math]::Abs([decimal]$row.BridgeError) -gt [decimal]0.0000001 -or
                [math]::Abs([decimal]$row.RevenueCheck) -gt [decimal]0.0000001){throw 'An independent annual schedule failed to reconcile.'}
        }
    }
    foreach($row in $frozen.Rows){
        if($row.Period -gt $Scenarios[$id].PreFade -and
            [math]::Abs([decimal]$row.FreezeFloatError) -gt [decimal]0.000000001){throw 'Frozen float reconciliation failed.'}
    }
    if([math]::Abs($corrected.TerminalInvestment-$Inputs.Growth*$corrected.NOPAT/$corrected.Return) -gt [decimal]0.000000001){
        throw 'Terminal investment reconciliation failed.'
    }
    $allSteps.Original+=$old.Value*$corrected.Probability
    $allSteps.CloseCorrect+=$newOpen.Value*$corrected.Probability
    $allSteps.DtaCorrect+=$newDta.Value*$corrected.Probability
    $allSteps.Final+=$corrected.Value*$corrected.Probability
    $fullAudit += [pscustomobject]@{
        ID=$id; Name=$corrected.Name; Probability=$corrected.Probability; Original=$old.Value; P1Fix=$newOpen.Value; DtaFix=$newDta.Value; Final=$corrected.Value
        OriginalFreeze=$legacyFrozen.Value; PairedFreeze=$pairedFrozen.Value; Freeze=$frozen.Value
        RateMinus=$minus.Value; RatePlus=$plus.Value; NoNewDebt=$none.Value
        OldNwcFloatError=$legacyFrozen.Rows[-1].FreezeFloatError; NewNwcFloatError=$frozen.Rows[-1].FreezeFloatError
        NOPAT=$corrected.NOPAT; Return=$corrected.Return; NetInvestment=$corrected.TerminalInvestment; Raw=$corrected.RawValue
        TerminalNI=$corrected.TerminalNI; TerminalBorrow=$corrected.TerminalBorrow; TerminalCash=$corrected.TerminalCash
        ExpPV=$corrected.ExplicitPV; TV=$corrected.TerminalValue; TVPV=$corrected.TerminalPV
        P1Rev=$corrected.Rows[0].Revenue; P1NI=$corrected.Rows[0].NetIncome
        P2Rev=$corrected.Rows[1].Revenue; P2NI=$corrected.Rows[1].NetIncome
        P5Rev=$corrected.Revenue5; P10Rev=$corrected.Revenue10; G10=$corrected.Rows[9].Global
        FirstGOverTenPct=($corrected.Rows | Where-Object {$_.Global/$_.Revenue -gt [decimal]0.10} | Select-Object -First 1 -ExpandProperty Period)
    }
    if($Export){
        $corrected.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$id.csv")
    }
}
$dRaw=[decimal]87.428575-[decimal]73.083638-[decimal]0.002313-[decimal]0.30*$sepNetCredit-
    [decimal]3.345530-[decimal]1.221478-[decimal]0.90-[decimal]0.45
$dValue=[math]::Max([decimal]0,$dRaw)/$sharesAudit
$fullAudit += [pscustomobject]@{ID='D';Name='Forced resolution';Probability=[decimal]0.03;Original=$dValue;P1Fix=$dValue;Final=$dValue
    OriginalFreeze=$dValue;PairedFreeze=$dValue;Freeze=$dValue;RateMinus=$dValue;RatePlus=$dValue;NoNewDebt=$dValue}
$calculate = foreach($item in $fullAudit){$item.Final*$item.Probability}
if((Total @($fullAudit.Probability)) -ne [decimal]1){throw 'Probability sum failed.'}
'Raw P1 allocation totals card={0:F6}, loan={1:F6}, deposit={2:F6}; excess {3:F9}; share count {4:F9}; L {5:F9}; D raw/sh {6:F9}' -f $inputSums.Card,$inputSums.Loan,$inputSums.Deposits,$openingExcess,$sharesAudit,$debtFraction,($dRaw/$sharesAudit)
'Q4 revenue {0:F6}; Q4 net income {1:F6}; original weighted {2:F9}; opening bridge fixed {3:F9}; DTA corrected {4:F9}; final weighted {5:F9}' -f $q4.Revenue,$q4.NI,$allSteps.Original,$allSteps.CloseCorrect,$allSteps.DtaCorrect,(Total $calculate)
$model = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
foreach($row in $fullAudit){
    $published = $model | Where-Object ID -eq $row.ID
    if([math]::Abs($row.Original-[decimal]$published.Value) -gt [decimal]0.000000001){throw ('Published base mismatch for '+$row.ID)}
    if([math]::Abs($row.OriginalFreeze-[decimal]$published.PreFade) -gt [decimal]0.000000001){throw ('Published frozen ratio mismatch for '+$row.ID)}
}
$fullAudit | Format-Table ID,Original,P1Fix,DtaFix,Final,OriginalFreeze,PairedFreeze,Freeze -AutoSize
if($Export){$fullAudit | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-audit.csv')}

