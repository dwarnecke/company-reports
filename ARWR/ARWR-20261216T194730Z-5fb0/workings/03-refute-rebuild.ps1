param([switch] $Export)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Add-Amounts($Amounts) {
    [decimal] $sum = 0
    foreach ($amount in $Amounts) { $sum += [decimal] $amount }
    $sum
}

function Interpolate($Anchors, [int] $Year) {
    if ($Anchors.ContainsKey($Year)) { return [decimal] $Anchors[$Year] }
    $years = @($Anchors.Keys | Sort-Object)
    $lower = @($years | Where-Object { $_ -lt $Year })[-1]
    $upper = @($years | Where-Object { $_ -gt $Year })[0]
    [decimal]$Anchors[$lower] + ([decimal]($Year - $lower) * ($Anchors[$upper] - $Anchors[$lower]) / ($upper - $lower))
}

function Discount-Cash([decimal] $Rate, [int] $Year) {
    [decimal] $divisor = 1
    for ($n = 0; $n -lt $Year; $n++) { $divisor *= 1d + $Rate }
    1d / $divisor
}

if ([decimal]::Round(121d * (Discount-Cash 0.1d 2), 12) -ne 100d) { throw 'Known case must discount to 100.' }

# Primary-source opening items. Other current assets include the Sarepta contract asset.
$excessAssets = 29.278d + 1130.248d + 400d - 404.4d - 8d - 145d - 125d - 4.2d
$withheldShares = 0.337188d
$bisirnaParentBookProxy = 7.5d * 0.5638d
$filedNetWC = 9.933d + 9.075d + 31.576d + 45.651d - 30.149d - 104.021d - 33.016d - (7.007d - 6.8d) - 112.985d
$capitalSeptember = $filedNetWC + 371.311d + 5.161d + 58.341d - 121.313d + 129.2d
$bookLeverage = (40d + 155.4d + 683.484d) / $capitalSeptember
$annualRate = 0.0484d + 0.0462d
$ids = @('A','B','C','D','E','F','G','H')
$profiles.I = @{Name='Partner Withdrawal';Probability=0.05d;Horizon=20;Fade=16}

# Withdrawal removes FY28-30 fees and DM1 royalties. Other deal cash and replacement
# royalties are retained only to the extent supported by unaffected programs and relicensing.
$cessation = @{
    UnfundedCashShare=@{1=0d;2=0.25d;3=0.40d;5=0.30d;10=0.15d;19=0d}
    ExtraResearch=@{1=0d;2=45d;3=30d;5=10d;8=0d;19=0d}
    ReversionCash=@{1=0d;4=0d;5=30d;6=25d;7=12d;8=0d;19=0d}
    ReplacementShare=@{1=1d;10=1d;11=0.75d;15=0.82d;19=0.90d}
}

function Build-Activity([string] $Id, [int] $Period) {
    $case = $profiles[$Id]
    $core = $case
    $researchId = $Id
    if ($Id -in @('C','H','I') -or ($Id -in @('E','G') -and $Period -le 5)) {
        $core = $profiles.A
        $researchId = 'A'
    }
    $t = [math]::Min(19,$Period)
    $step = 1d
    if ($Period -eq 20) { $step += $g }
    $basis = @{}
    foreach ($line in @('US','Price','Foreign','ForeignPrice','Fcs','Contract','Program','Field','Capex','Debt')) {
        $basis[$line] = Interpolate $core[$line] $t
    }
    $researchCurve = if ($transferResearch.ContainsKey($researchId)) { $transferResearch[$researchId] } else { $core.Research }
    $cashTrials = (Interpolate $researchCurve $t) * $step
    $runoff = 0d
    if ($t -le 3) { $runoff = @(70d,25d,3d)[$t-1] }
    if ($t -eq 1) {
        $first = if ($Id -in @('B','D')) { $periodOne2027[$Id] } else { $periodOne2027.A }
        foreach ($line in @('US','Foreign','Fcs','Contract','Field','Capex')) { $basis[$line] = $first[$line] + $periodOneStub[$line] }
        $runoff = $first.Novartis + $periodOneStub.Novartis
        $cashTrials = $first.Research + $periodOneStub.Research
    }
    $paidUs = $basis.US * $step
    $paidForeign = $basis.Foreign * $step
    $directUs = $paidUs * $basis.Price
    $directForeign = $paidForeign * $basis.ForeignPrice
    $fcsRevenue = $basis.Fcs * $step
    $programShare = $basis.Program * $step
    $zoda = (Interpolate $programs.Zodasiran $t) * $programShare
    $cashDeal = $basis.Contract * $step
    $licenseFee = if ($t -le 4) { 50d } else { 0d }
    $dm = (Interpolate $programs.DM1 $t) * $programShare * 0.12d
    $takedaUs = (Interpolate $programs.TakedaUS $t) * $programShare * 0.26d
    $takedaForeign = (Interpolate $programs.TakedaForeign $t) * $programShare * 0.225d
    $china = (Interpolate $programs.China $t) * $programShare * 0.12d
    $newPrograms = (Interpolate $programs.Replacement $t) * $programShare
    $rescue = 0d
    if ($Id -eq 'D') { $rescue = Interpolate $case.Rescue $t }
    if ($Id -eq 'I' -and $t -ge 2) {
        $licenseFee = 0d
        $dm = 0d
        $cashDeal = $cashDeal * (1d - (Interpolate $cessation.UnfundedCashShare $t)) + (Interpolate $cessation.ReversionCash $t)
        $cashTrials += Interpolate $cessation.ExtraResearch $t
        $newPrograms *= Interpolate $cessation.ReplacementShare $t
    }
    $cashDeal += $licenseFee + $rescue
    $weightRx = 0d
    $weightDirect = 0d
    $weightRights = 0d
    $weightLicense = 0d
    $field = $basis.Field * $step
    $capex = $basis.Capex * $step
    if ($Id -eq 'C') {
        $weightRx = (Interpolate $obesity.US $t) * 0.8d * $step
        $weightDirect = $weightRx * 9d * (Interpolate $obesity.PriceFactor $t)
        $weightRights = (Interpolate $obesity.ExUS $t) * 0.8d * $step
        $weightLicense = Interpolate $obesity.License $t
        $cashTrials += (Interpolate $obesity.Research $t) * $step
        $field += (Interpolate $obesity.Field $t) * $step
        $capex += (Interpolate $obesity.Capex $t) * $step
    }
    $netProduct = $directUs + $directForeign + $fcsRevenue + $zoda + $weightDirect
    $runRatePartner = $dm + $takedaUs + $takedaForeign + $china + $newPrograms + $weightRights
    $netPartner = $runRatePartner + $cashDeal + $runoff + $weightLicense
    $revenue = $netProduct + $netPartner
    $unitUs = Interpolate @{1=8.5d;3=7.6d;5=6.9d;10=6.3d;19=6.5d} $t
    $unitForeign = Interpolate @{1=6d;5=4.8d;10=4.5d;19=4.5d} $t
    $unitWeight = Interpolate @{1=2.5d;7=2.5d;10=2.05d;19=2.15d} $t
    $fixedPlant = if ($Id -eq 'D') { 3d } else { 8d + [math]::Min(16d,0.012d*$netProduct) }
    $cogs = $unitUs*$paidUs + $unitForeign*$paidForeign + 6.5d*$fcsRevenue/28d + 0.24d*$zoda + $unitWeight*$weightRx + $fixedPlant
    $dealCost = 0.06d*$runRatePartner + 0.10d*($cashDeal+$runoff) + 0.04d*$weightLicense - 0.08d*$rescue
    $field += 0.075d*$netProduct + 0.025d*$netPartner
    $sbcCharge = if ($t -eq 1) { 73d } else { [math]::Max(8d,0.046d*$revenue+0.085d*$cashTrials) }
    $legalRoyalty = 0d
    if ($Id -eq 'H' -and $t -ge 3 -and $t -le 8) {
        $legalRoyalty = 0.12d*(0.58d*$fcsRevenue + 0.015d*$directUs)
        if ($t -eq 8) { $legalRoyalty *= 0.14d }
    }
    $exception = 0d
    if ($Id -eq 'H' -and $t -eq 2) { $exception = 100d }
    if ($Id -eq 'D' -and $t -eq 1) { $exception = 40d }
    @{
        Revenue=$revenue; Product=$netProduct; Partner=$netPartner; US=$directUs; Foreign=$directForeign
        China=$china; TaxForeign=$directForeign+$china+$takedaForeign; Runoff=$runoff; CashDeal=$cashDeal
        Cogs=$cogs; DealCost=$dealCost; CashTrials=$cashTrials; Field=$field; SBC=$sbcCharge; Legal=$legalRoyalty
        Capex=$capex; Debt=$basis.Debt; Exceptional=$exception
    }
}

function Rebuild-Outcome([string] $Id,[decimal] $Rate,[int] $Stage,[switch] $Hold,[switch] $NoNewBorrowing) {
    $path = $profiles[$Id]
    $valueShares = $shares
    $valueExcess = $excessAssets
    if ($Stage -ge 2) { $valueShares -= $withheldShares }
    if ($Stage -ge 3) { $valueExcess += $bisirnaParentBookProxy }
    if ($Id -eq 'F') {
        $distress = (440d-132d-1100d) * (Discount-Cash $Rate 4) / $valueShares
        return [pscustomobject]@{ID=$Id;Value=0d;Raw=$distress;Rows=@();Terminal=$null}
    }
    $property = 371.311d
    $intangible = 5.161d
    $deferred = 98d
    $workingCapital = $filedNetWC + (112.985d-$deferred)
    $remainingLeaseLiability = 121.313d-58.341d
    $debt = 1100d
    $equity = $workingCapital + $property + $intangible + 210d + 129.2d - $remainingLeaseLiability - $debt
    $olderLoss = 20.6d
    $loss = 614.8d+125d
    $credit = 110.2d
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal] $cashPV = 0
    $loanMaturity = [datetime]'2031-11-02'
    $noteMaturity = [datetime]'2032-01-15'
    for ($year = 1; $year -le $path.Horizon; $year++) {
        $activity = Build-Activity $Id $year
        $fiscalYear = $valuationDate.Year + $year
        $close = $valuationDate.AddYears($year)
        $previous = $valuationDate.AddYears($year-1)
        $cashCost = $activity.CashTrials + $activity.Field + $activity.Cogs + $activity.DealCost
        $amortization = [math]::Min(1.7d,$intangible)
        $depreciation = 0.065d*$property + $amortization
        $capex = $activity.Capex
        $ebit = $activity.Revenue - ($cashCost + $activity.SBC + $activity.Legal + $depreciation)
        $deferred -= $activity.Runoff
        $operatingCurrentAssets = $activity.Product*55d/365d + 0.045d*($activity.Partner-$activity.Runoff) + $activity.Cogs*4.5d/12d + 0.041d*($activity.CashTrials+$activity.Field) + 0.13d*($activity.CashDeal+$activity.Runoff) + 0.021d*$cashCost
        $operatingCurrentLiabilities = 0.035d*$cashCost + 0.11d*$activity.CashTrials + 0.02d*$activity.Product + 0.028d*($activity.CashTrials+$activity.Field) + 0.207d + $deferred
        $endWC = $operatingCurrentAssets - $operatingCurrentLiabilities
        if ($Hold -and $year -gt $path.Fade) {
            $frozen = $rows[$path.Fade-1]
            $ratio = $activity.Revenue/$frozen.Revenue
            $endWC = $frozen.WC*$ratio
            $operatingCurrentAssets = $frozen.CurrentAssets*$ratio
            $operatingCurrentLiabilities = $frozen.CurrentLiabilities*$ratio
            $ebit = $frozen.EBIT*$ratio
            $capex = $frozen.Capex*$ratio
            $depreciation = $frozen.DA*$ratio
            $amortization = [math]::Min($intangible,$depreciation)
        }
        $sold = 0d
        $book = 0d
        if ($Id -eq 'D' -and $year -in @(2,3)) {
            $sold = @(110d,60d)[$year-2]
            $book = @(150d,80d)[$year-2]
        }
        $loanFee = 0d
        if ($year -eq 5) { $loanFee = 0.02d*[math]::Max(0d,$activity.Debt-700d) }
        if ($year -eq 6) { $loanFee = 0.02d*[math]::Min(700d,$activity.Debt) }
        $interest = $debt*0.08d
        if ($year -le 5) { $interest = ($debt-700d)*0.097d }
        if ($year -eq 6) { $interest = ($debt-700d+700d*335d/365d)*0.08d }
        if ($Stage -ge 1 -and $year -eq 5) {
            $days = [decimal]($close-$previous).Days
            $oldDays = [decimal]($loanMaturity-$previous).Days
            $remainingLoan = [math]::Max(0d,$activity.Debt-700d)
            $interest = (($debt-700d)*0.097d*$oldDays + $remainingLoan*0.08d*($days-$oldDays))/$days
        }
        if ($Stage -ge 1 -and $year -eq 6) {
            $days = [decimal]($close-$previous).Days
            $couponDays = [decimal]($close-$noteMaturity).Days
            $securedCarry = [math]::Max(0d,$debt-700d)
            $newNote = [math]::Max(0d,$activity.Debt-$securedCarry)
            $interest = ($securedCarry + $newNote*$couponDays/$days)*0.08d
            $loanFee = $newNote*0.02d
        }
        $pretax = $ebit - $interest - $activity.Exceptional + 0.15d*$activity.SBC
        if ($fiscalYear -ge 2031) { $olderLoss = 0d }
        if ($fiscalYear -ge 2042) { $credit *= 0.75d }
        $localTax = [math]::Max(0.01d*$activity.TaxForeign,0.035d*[math]::Max(0d,$pretax))
        $fedTax = 0d
        if ($pretax -le 0d) { $loss -= $pretax }
        else {
            $oldUse = [math]::Min($olderLoss,$pretax)
            $olderLoss -= $oldUse
            $taxBase = $pretax-$oldUse
            $lossUse = [math]::Min($loss,0.8d*$taxBase)
            $loss -= $lossUse
            $gross = 0.21d*($taxBase-$lossUse)
            $creditUse = [math]::Min($credit,$gross/2d)
            $credit -= $creditUse
            $fedTax = $gross-$creditUse
        }
        $tax = $localTax+$fedTax
        $minorityIncome = $activity.China*0.75d*0.4362d
        $net = $ebit-$interest-$tax-$minorityIncome
        $deltaWC = $endWC-$workingCapital
        $leaseRemaining = (121.313d-58.341d)*[math]::Max(0d,(12d-$year)/12d)
        $leaseCash = $remainingLeaseLiability-$leaseRemaining
        $leaseAsset = 30d+(58.341d-30d)*[math]::Max(0d,(12d-$year)/12d)
        $fade = [math]::Max(0d,[decimal]($year-$path.Fade)/($path.Horizon-$path.Fade))
        $brandRights = $fade*[math]::Max(0d,$g/$Rate*$ebit*0.755d-($capex-$depreciation+$deltaWC+$leaseCash))
        $voucherReceipt = if ($year -eq 1) { 210d } else { 0d }
        $other = $leaseCash+$brandRights-$voucherReceipt-$sold+$activity.Exceptional
        $borrowing = $activity.Debt-$debt-$loanFee
        $cash = $net-($capex-$depreciation+$deltaWC+$other)+$borrowing
        $factor = Discount-Cash $Rate $year
        $cashPV += $factor*$cash
        $property += $capex-($depreciation-$amortization)-$book
        $intangible += $brandRights-$amortization
        $assets = $operatingCurrentAssets+$property+$intangible+$leaseAsset+129.2d
        $liabilities = $operatingCurrentLiabilities+$leaseAsset+$leaseRemaining
        $equity += $net-$activity.Exceptional-$loanFee+$sold-$book-$cash
        $error = $assets-$liabilities-$activity.Debt-$equity
        if ([math]::Abs($error) -gt 0.0000001d) { throw ('Balance failed for {0}/{1}: {2}' -f $Id,$year,$error) }
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; P=$year; End=$close.ToString('yyyy-MM-dd'); Revenue=$activity.Revenue; Product=$activity.Product; Partner=$activity.Partner
            COGS=$activity.Cogs; DealCost=$activity.DealCost; RD=$activity.CashTrials; Field=$activity.Field; SBC=$activity.SBC
            EBIT=$ebit; Margin=$ebit/$activity.Revenue; Interest=$interest; Tax=$tax; Minority=$minorityIncome
            NI=$net; DA=$depreciation; Capex=$capex; DeltaWC=$deltaWC; Other=$other; Borrowing=$borrowing; FCFE=$cash
            Factor=$factor; PV=$factor*$cash; CurrentAssets=$operatingCurrentAssets; CurrentLiabilities=$operatingCurrentLiabilities
            WC=$endWC; Assets=$assets; Liabilities=$liabilities; Debt=$activity.Debt; Equity=$equity; BalanceError=$error; Fee=$loanFee
        })
        $workingCapital = $endWC
        $remainingLeaseLiability = $leaseRemaining
        $debt = $activity.Debt
    }
    $last = $rows[$rows.Count-1]
    $terminalEBIT = (1d+$g)*$last.EBIT
    $terminalNopat = $terminalEBIT*0.755d
    $terminalNet = ($terminalEBIT-0.08d*$last.Debt)*0.755d - (1d+$g)*$last.Minority
    $terminalInvestment = $terminalNopat*$g/$Rate
    $terminalCash = $terminalNet-$terminalInvestment
    $pvLast = $terminalCash/($Rate-$g)*$last.Factor
    $raw = ($cashPV+$pvLast+$valueExcess)/$valueShares
    [pscustomobject]@{ID=$Id;Value=[math]::Max(0d,$raw);Raw=$raw;Rows=$rows;
        Terminal=[pscustomobject]@{ID=$Id;Revenue=$last.Revenue*(1d+$g);EBIT=$terminalEBIT;NOPAT=$terminalNopat;NI=$terminalNet;Investment=$terminalInvestment;FCFE=$terminalCash;TerminalPV=$pvLast;ExplicitPV=$cashPV}}
}

$baseline = foreach ($id in $ids) { Rebuild-Outcome $id $annualRate 0 }
$debtCorrection = foreach ($id in $ids) { Rebuild-Outcome $id $annualRate 1 }
$shareCorrection = foreach ($id in $ids) { Rebuild-Outcome $id $annualRate 2 }
$assetCorrection = foreach ($id in $ids) { Rebuild-Outcome $id $annualRate 3 }
$newCase = Rebuild-Outcome I $annualRate 3
$finalCases = @($assetCorrection) + @($newCase)
$checker = foreach ($case in $finalCases) {
    $weight = $profiles[$case.ID].Probability
    if ($case.ID -eq 'A') { $weight -= 0.05d }
    [pscustomobject]@{ID=$case.ID;Name=$profiles[$case.ID].Name;Probability=$weight;FairValue=[decimal]::Round($case.Value,2);Unrounded=$case.Value;Raw=$case.Raw}
}
$probability = Add-Amounts ($checker.Probability)
if ([math]::Abs($probability-1d) -gt 0.000000001d) { throw 'Probabilities fail.' }
$printedValue = Add-Amounts ($checker | ForEach-Object { $_.Probability*$_.FairValue })
$unroundedValue = Add-Amounts ($checker | ForEach-Object { $_.Probability*$_.Unrounded })
$weightedFairValue = [decimal]::Round($printedValue,2)
$measure = foreach ($case in $debtCorrection) {
    $prior = $baseline | Where-Object ID -eq $case.ID
    $afterShares = $shareCorrection | Where-Object ID -eq $case.ID
    $afterAssets = $assetCorrection | Where-Object ID -eq $case.ID
    [pscustomobject]@{ID=$case.ID;ModelRebuilt=$prior.Value;AfterDebtCorrection=$case.Value;AfterShareCorrection=$afterShares.Value;AfterAssetCorrection=$afterAssets.Value;PriorRaw=$prior.Raw;AfterRaw=$afterAssets.Raw}
}
$baseSensitivities = foreach ($id in $ids) {
    [pscustomobject]@{ID=$id;Minus100=(Rebuild-Outcome $id ($annualRate-.01d) 0).Value;Plus100=(Rebuild-Outcome $id ($annualRate+.01d) 0).Value;WithoutNewBorrowing=(Rebuild-Outcome $id $annualRate 0 -NoNewBorrowing).Value;PreFade=(Rebuild-Outcome $id $annualRate 0 -Hold).Value}
}
$sensitivities = foreach ($case in $finalCases) {
    $id=$case.ID
    [pscustomobject]@{ID=$id;Minus100=(Rebuild-Outcome $id ($annualRate-.01d) 3).Value;Plus100=(Rebuild-Outcome $id ($annualRate+.01d) 3).Value;WithoutNewBorrowing=(Rebuild-Outcome $id $annualRate 3 -NoNewBorrowing).Value;PreFade=(Rebuild-Outcome $id $annualRate 3 -Hold).Value}
}
'Known discount test passed. r={0:P2}; cash excess={1:F3}; capital={2:F3}; L={3:P4}; weight={4:F2}; weighted using printed values={5:F6}; full precision={6:F9}; reported weighted fair value={7:F2}; updated shares={8:F6}; Bisirna proxy={9:F4}' -f $annualRate,$excessAssets,$capitalSeptember,$bookLeverage,$probability,$printedValue,$unroundedValue,$weightedFairValue,($shares-$withheldShares),$bisirnaParentBookProxy
$checker | Format-Table -AutoSize

if ($Export) {
    $measure | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-workings.csv')
    $checker | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
    $baseSensitivities | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-original-sensitivities.csv')
    $sensitivities | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $baseline | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-original-rebuilt-annual.csv')
    $finalCases | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
    $finalCases | Where-Object Terminal | ForEach-Object Terminal | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-terminal.csv')
}
