[CmdletBinding()]
param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Operating drivers, no modeled financial outputs.

# Filed inputs in USD billions unless a count, rate, or USD per option.
$filed = @{
    Treasury = [decimal]0.0484; Premium = [decimal]0.0462; Growth = [decimal]0.04
    ShareCounts = [decimal[]]@(7583103996,4789697318,147000000,561963,848882,27991850,
        1774342693,1026660010,47041287,1590190,1547676309,553441297,964565)
    CashBase = [decimal]232.351; Shoe = [decimal]12.201; Strike = [decimal]2.91
    AR = [decimal]7.892; Prepaids = [decimal]1.283; PrepaidCollateral = [decimal]0.050
    AP = [decimal]9.426; APExcluded = [decimal[]]@(0.349,0.450,1.960,0.071)
    Deferred = [decimal]1.971; PPE = [decimal]3.061; FinanceDebt = [decimal]1.674
    LeaseAsset = [decimal]2.839; LeaseLiability = [decimal]2.810; OtherAssets = [decimal]4.265
    Derivative = [decimal]0.894; Goodwill = [decimal]0.595; Restricted = [decimal]2.590
    OtherLiability = [decimal]1.974; NonOperatingLiability = [decimal]1.325
    MinimumCash = [decimal]70.7 / 4; Settlement = [decimal]0.450; SalesYTD = [decimal]33.242
    FinanceRent = [decimal[]]@(0.121,0.438,0.422,0.406,0.390,0.173)
}
function Lower([decimal]$a,[decimal]$b) { [math]::Min($a,$b) }
function Upper([decimal]$a,[decimal]$b) { [math]::Max($a,$b) }
function Near([decimal]$a,[decimal]$b,[string]$label) {
    if ([math]::Abs($a-$b) -gt [decimal]0.000000001) { throw "$label ($a, $b)" }
}
function Sum-Decimal($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}
function Remaining-December([int]$year) {
    $days = if ([datetime]::IsLeapYear($year)) { 366 } else { 365 }
    [decimal]15 / $days
}
function Contract-ForPeriod([decimal[]]$calendar,[int]$index,[decimal]$fractionBefore,[decimal]$fractionAfter) {
    $cash = [decimal]0
    if ($index -lt $calendar.Count) { $cash += $calendar[$index]*$fractionBefore }
    if ($index+1 -lt $calendar.Count) { $cash += $calendar[$index+1]*$fractionAfter }
    $cash
}

$test = [decimal]1
for ($j=0; $j -lt 2; $j++) { $test *= [decimal]1.1 }
Near ([decimal]121/$test) 100 'Known discount calculation'
$r = $filed.Treasury+$filed.Premium
$g = $filed.Growth
$shares = (Sum-Decimal $filed.ShareCounts) / [decimal]1000000000
$optionCash = $filed.ShareCounts[6]*$filed.Strike/[decimal]1000000000
$settledFraction = [decimal]77/92
$remainingQuarter = 1-$settledFraction
$decRemaining = $cfg.Q4RevenueDec*([decimal]15/31)
$forecastCY26 = $filed.SalesYTD+$cfg.Q4RevenueOct+$cfg.Q4RevenueNov+$cfg.Q4RevenueDec
$openingCash = $filed.CashBase+$filed.Shoe+$forecastCY26-$filed.SalesYTD-$decRemaining+$cfg.StubTreasuryInterest
$openingCash -= $settledFraction*(Sum-Decimal @($cfg.Q4ComputeCash,$cfg.Q4PersonnelCash,$cfg.Q4PartnerSales,
    $cfg.Q4Admin,$cfg.Q4Capex,$cfg.Q4Other,$cfg.Q4Working,$cfg.Q4Tax,$cfg.Q4IntOnDebt))
$excess = $openingCash-$filed.Settlement-$filed.MinimumCash+$optionCash
$openingTrade = $filed.AR+$filed.Prepaids-$filed.PrepaidCollateral-$filed.AP+(Sum-Decimal $filed.APExcluded)-$filed.Deferred
$netLease = $filed.LeaseAsset-$filed.LeaseLiability
$septOther = $filed.OtherAssets-$filed.Derivative+$filed.Goodwill+$filed.Restricted-$filed.OtherLiability+$filed.NonOperatingLiability
$investedCapital = $filed.MinimumCash+$filed.PPE+$openingTrade+$netLease+$septOther
$loanShare = $filed.FinanceDebt/$investedCapital

function Invoke-Operating([string]$id,[decimal]$rate,[bool]$repair,[bool]$noBorrow,[bool]$freeze,[bool]$terminalShields) {
    $driver = $paths[$id]
    $years = $driver.Accounts.Count
    $funding = if ($noBorrow) { [decimal]0 } else { $loanShare }
    $ppe = $filed.PPE+$settledFraction*($cfg.Q4Capex-$cfg.Q4Dep)
    $other = $septOther+$settledFraction*$cfg.Q4Other
    $nwc = $openingTrade+$settledFraction*$cfg.Q4Working
    $debt = $filed.FinanceDebt
    $book = $filed.MinimumCash+$ppe+$other+$nwc+$netLease-$debt
    $fedNol = $cfg.FedNOL*$cfg.InitialNOLUse
    $stateNol = $cfg.StateNOL*$cfg.InitialNOLUse
    $initialStateNol = $stateNol
    $fedCredit = $cfg.FedCredit*$cfg.InitialNOLUse
    $stateCredit = $cfg.StateCredit*$cfg.InitialNOLUse
    $discount = [decimal]1
    $pvFlows = [decimal]0
    $schedule = [System.Collections.Generic.List[object]]::new()
    for ($j=0; $j -lt $years; $j++) {
        $period = $j+1
        $year = 2026+$period
        $phase = Lower 1 ([decimal]$j/5)
        $cloudShare = $driver.CloudStart+($driver.CloudEnd-$driver.CloudStart)*([decimal]$j/($years-1))
        $grossUsage = $driver.Accounts[$j]*$driver.Jobs[$j]*$driver.Prices[$j]
        $cloudSales = $grossUsage*$cloudShare*$cfg.MeterRelativeCloudPrice
        $usageSales = $grossUsage*(1-$cloudShare)+$cloudSales
        $seatSales = $driver.Seats[$j]*$driver.SeatPrice[$j]*[decimal]0.012
        $income = $usageSales+$seatSales
        $paidCompute = $grossUsage*$driver.Inference[$j]+$seatSales*$driver.SeatServe[$j]
        # The split from paid serving to training/free capacity leaves total workloads unchanged.
        $computeUsage = $paidCompute+$income*($driver.Training[$j]+$driver.Idle[$j])
        $cap = $income*$driver.Capex[$j]
        $incremental = $income*$driver.Other[$j]
        $pay = $income*$driver.Personnel[$j]
        $stock = $income*$driver.SBC[$j]*(1+($cfg.OwnerSBC-1)*$phase)
        $channelEnd = if ($id -in @('B','S','R')) { $cfg.PartnerTake+[decimal]0.02 } else { $cfg.PartnerTake }
        $selling = $income*$driver.Sales[$j]+$cloudSales*($cfg.InitialPartnerTake+($channelEnd-$cfg.InitialPartnerTake)*$phase)
        $admin = $income*$driver.Admin[$j]
        $withinYear = 1-(Remaining-December $year)
        $previous = Remaining-December ($year-1)
        if ($period -eq 1) {
            $previous = $remainingQuarter
            $usageSales = $usageSales*$withinYear+$decRemaining*$cfg.Q4UsageMix
            $seatSales = $seatSales*$withinYear+$decRemaining*(1-$cfg.Q4UsageMix)
            $income = $usageSales+$seatSales
            $computeUsage = $computeUsage*$withinYear+$cfg.Q4ComputeCash*$previous
            $cap = $cap*$withinYear+$cfg.Q4Capex*$previous
            $incremental = $incremental*$withinYear+$cfg.Q4Other*$previous
            $pay = $pay*$withinYear+$cfg.Q4PersonnelCash*$previous
            $stock = $stock*$withinYear+$cfg.Q4SBC*$previous
            $selling = $selling*$withinYear+$cfg.Q4PartnerSales*$previous
            $admin = $admin*$withinYear+$cfg.Q4Admin*$previous
        }
        $grossContract = (Contract-ForPeriod $cfg.Contract $j $previous $withinYear)*$driver.Honor[$j]
        $assetOverlap = Lower ([decimal]0.65*($cap+$incremental)) ([decimal]0.35*$grossContract)
        $financeRent = Contract-ForPeriod $filed.FinanceRent $j $previous $withinYear
        $cashCompute = Upper $computeUsage ($grossContract-$assetOverlap-$financeRent)
        $cashOperating = $cashCompute+$pay+$selling+$admin
        $da = Lower ($ppe+$cap) ($cfg.DepRate*$ppe+$cfg.HalfDepRate*$cap)
        $ar = $income*$driver.DSO[$j]/365
        $prepaid = $income*[decimal]0.017
        $ap = $cashOperating*$driver.PayablesDays/365
        $deferred = $seatSales*[decimal]0.12+$usageSales*[decimal]0.013
        if ($freeze -and $period -gt $driver.Fade) {
            $reference = $schedule[$driver.Fade-1]
            $scale = $income/$reference.Revenue
            $cashOperating = $reference.CashOpex*$scale
            $stock = $reference.SBC*$scale
            $cap = $reference.Capex*$scale
            $da = Lower ($ppe+$cap) ($reference.DA*$scale)
            $ar = $reference.AR*$scale
            $prepaid = $reference.Prepaid*$scale
            $ap = $reference.AP*$scale
            $deferred = $reference.Deferred*$scale
        }
        $ebit = $income-($cashOperating+$da+$stock)
        $interest = $debt*$cfg.DebtCoupon
        $pretax = $ebit-$interest
        $positiveIncome = Upper $pretax 0
        $newLoss = Upper (-$pretax) 0
        $fedNol += $newLoss*[decimal]0.75
        $stateNol += $newLoss*[decimal]0.45
        $federalOffset = Lower (Lower $fedNol ($positiveIncome*$cfg.NOLOffset)) ($cfg.AnnualTaxShield/$cfg.Federal)
        $fedNol -= $federalOffset
        $federalLiability = ($positiveIncome-$federalOffset)*$cfg.Federal
        $fedCreditUsed = Lower (Lower $fedCredit $federalLiability) ($cfg.AnnualTaxShield-$federalOffset*$cfg.Federal)
        $fedCredit -= $fedCreditUsed
        if ($year -eq 2033) {
            $stateNol -= $initialStateNol/2
            $initialStateNol /= 2
        }
        $foreignFloor = $income*$cfg.ForeignFloor
        $localOffset = Lower $stateNol ($positiveIncome*[decimal]0.50)
        if ($repair) {
            $localOffset = Lower $localOffset (Upper 0 ($positiveIncome-$foreignFloor/$cfg.OtherTax))
        }
        $stateNol -= $localOffset
        $initialStateNol = Upper 0 ($initialStateNol-$localOffset)
        $localLiability = ($positiveIncome-$localOffset)*$cfg.OtherTax
        $localCreditUsed = Lower $stateCredit ($localLiability*[decimal]0.50)
        if ($repair) { $localCreditUsed = Lower $localCreditUsed (Upper 0 ($localLiability-$foreignFloor)) }
        $stateCredit -= $localCreditUsed
        $tax = $federalLiability-$fedCreditUsed+(Upper $foreignFloor ($localLiability-$localCreditUsed))
        $ni = $pretax-$tax
        $newNwc = ($ar+$prepaid)-($ap+$deferred)
        $wcChange = $newNwc-$nwc
        $netInvestment = $cap+$incremental+$wcChange-$da
        $draw = Upper (-$debt) ($funding*$netInvestment)
        $ownerFlow = $ni+$da-$cap-$wcChange-$incremental+$draw
        $nwc = $newNwc
        $ppe += $cap-$da
        $other += $incremental
        $debt += $draw
        $book += $ni-$ownerFlow
        $leaseAsset = $filed.LeaseAsset+[decimal]0.02*($income-$forecastCY26)
        $assets = $filed.MinimumCash+$ar+$prepaid+$ppe+$other+$leaseAsset
        $liabilities = $ap+$deferred+$leaseAsset-$netLease
        $balance = $assets-$liabilities-$debt-$book
        Near $balance 0 "$id $period balance"
        $discount *= 1+$rate
        $pv = $ownerFlow/$discount
        $pvFlows += $pv
        $schedule.Add([pscustomobject]@{
            ID=$id; P=$period; Revenue=$income; EBIT=$ebit; Margin=$ebit/$income; CashOpex=$cashOperating
            SBC=$stock; Capex=$cap; DA=$da; AR=$ar; Prepaid=$prepaid; AP=$ap; Deferred=$deferred; NWC=$nwc
            WCChange=$wcChange; OtherInvest=$incremental; NetInvestment=$netInvestment; NetBorrow=$draw
            Interest=$interest; Tax=$tax; NetIncome=$ni; FCFE=$ownerFlow; PV=$pv; Debt=$debt
            Assets=$assets; OpLiabilities=$liabilities; BookEquity=$book; BalanceError=$balance
            StateNOLUsed=$localOffset; StateNOLEnd=$stateNol; StateCreditUsed=$localCreditUsed; StateCreditEnd=$stateCredit
            ForeignFloor=$foreignFloor; LocalBeforeCredit=$localLiability
        })
    }
    $final = $schedule[$years-1]
    $endEbit = $final.EBIT*(1+$g)
    $netOfTax = 1-$cfg.Federal-$cfg.OtherTax
    $nopat = $endEbit*$netOfTax
    $matureInvestment = $g/$rate*$nopat
    $matureOwnerFlow = ($endEbit-$debt*$cfg.DebtCoupon)*$netOfTax-(1-$funding)*$matureInvestment
    $terminal = $matureOwnerFlow/($rate-$g)
    $pvShields = [decimal]0
    $taxTail = [System.Collections.Generic.List[object]]::new()
    if ($terminalShields) {
        $tailSales = $final.Revenue*(1+$g)
        $tailPretax = Upper 0 ($endEbit-$debt*$cfg.DebtCoupon)
        $tailFactor = $discount
        # Mature revenue and taxable profit grow at g. The finite shield is outside the perpetuity.
        for ($yearOffset=1; $yearOffset -le 50; $yearOffset++) {
            $foreign = $tailSales*$cfg.ForeignFloor
            $offsetFed = Lower (Lower $fedNol ($tailPretax*$cfg.NOLOffset)) ($cfg.AnnualTaxShield/$cfg.Federal)
            $creditFedUsed = Lower $fedCredit (Lower (($tailPretax-$offsetFed)*$cfg.Federal) (Upper 0 ($cfg.AnnualTaxShield-$offsetFed*$cfg.Federal)))
            $offsetState = Lower (Lower $stateNol ($tailPretax*[decimal]0.5)) (Upper 0 ($tailPretax-$foreign/$cfg.OtherTax))
            $beforeCredit = ($tailPretax-$offsetState)*$cfg.OtherTax
            $creditStateUsed = Lower (Lower $stateCredit ($beforeCredit*[decimal]0.5)) (Upper 0 ($beforeCredit-$foreign))
            $shield = $offsetFed*$cfg.Federal+$creditFedUsed+(Upper ($tailPretax*$cfg.OtherTax) $foreign)-
                (Upper ($beforeCredit-$creditStateUsed) $foreign)
            if ($shield -lt [decimal]0.000000001) { break }
            $fedNol -= $offsetFed
            $fedCredit -= $creditFedUsed
            $stateNol -= $offsetState
            $stateCredit -= $creditStateUsed
            $tailFactor *= 1+$rate
            $pvShields += $shield/$tailFactor
            $taxTail.Add([pscustomobject]@{ ID=$id; P=$years+$yearOffset; Federal=$offsetFed*$cfg.Federal+$creditFedUsed;
                State=$shield-($offsetFed*$cfg.Federal+$creditFedUsed); CashTaxSaved=$shield; PV=$shield/$tailFactor })
            $tailSales *= 1+$g
            $tailPretax *= 1+$g
        }
    }
    $equity = $excess+$pvFlows+$terminal/$discount+$pvShields
    if ($freeze) {
        Near $final.Margin $schedule[$driver.Fade-1].Margin "$id freeze margin"
        Near ($final.NWC/$final.Revenue) ($schedule[$driver.Fade-1].NWC/$schedule[$driver.Fade-1].Revenue) "$id freeze WC"
    }
    [pscustomobject]@{
        ID=$id; Name=$driver.Name; Probability=$driver.Prob; Rows=$schedule; Years=$years; Raw=$equity/$shares
        Value=(Upper 0 $equity)/$shares; TerminalNOPAT=$nopat; TerminalInvest=$matureInvestment
        TerminalFCFE=$matureOwnerFlow; Terminal=$terminal; PVTerminal=$terminal/$discount; PVFlows=$pvFlows
        PVTaxShields=$pvShields; TaxTail=$taxTail
    }
}

function Invoke-Case([string]$id,[decimal]$rate,[bool]$repair,[bool]$noBorrow=$false,[bool]$freeze=$false,[bool]$terminalShields=$repair) {
    if ($id -ne 'X') { return (Invoke-Operating $id $rate $repair $noBorrow $freeze $terminalShields) }
    $draw = if ($noBorrow) { [decimal]0 } else { $distress.Secured }
    $cash = $openingCash-$filed.Settlement+$draw
    $factor = [decimal]1
    $track = foreach ($j in 0..($distress.Years-1)) {
        $factor *= 1+$rate
        $cash += $distress.CashCollections[$j]-$distress.CashUses[$j]
        $cash
    }
    $realized = $distress.CashRealized+$distress.GrossAR*$distress.ARRecover+
        $distress.GrossEquipment*$distress.EquipmentRecover+$distress.IPAndBusiness
    $claims = $draw+$distress.FinanceLeaseAndPriority+$distress.Administrative+$distress.Trade+
        $distress.AmazonUnconvertedCash+$distress.RejectionClaims
    $raw = ($realized-$claims)/$factor/$shares
    [pscustomobject]@{
        ID=$id; Name='Contract Restructuring'; Probability=$distress.Prob; Rows=@(); Years=$distress.Years
        Value=(Upper $raw 0); Raw=$raw; Proceeds=$realized; Claims=$claims; CashTrack=$track; TaxTail=@()
    }
}

$ids = @($paths.Keys)+@('X')
$computed = foreach ($id in $ids) {
    [pscustomobject]@{
        Original=(Invoke-Case $id $r $false); FiniteYearsOnly=(Invoke-Case $id $r $true $false $false $false)
        Final=(Invoke-Case $id $r $true)
        Minus=(Invoke-Case $id ($r-[decimal]0.01) $true); Plus=(Invoke-Case $id ($r+[decimal]0.01) $true)
        NoBorrow=(Invoke-Case $id $r $true $true); Fade=(Invoke-Case $id $r $true $false $true)
    }
}
# Compare saved outputs after the independent calculation.
$savedValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$savedRows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$changes = foreach ($pair in $computed) {
    $old = $pair.Original
    $final = $pair.Final
    $priorCase = $savedValues | Where-Object ID -eq $final.ID
    Near $old.Value ([decimal]$priorCase.Value) "$($final.ID) original valuation"
    Near $old.Raw ([decimal]$priorCase.Raw) "$($final.ID) original raw valuation"
    $priorRows = @($savedRows | Where-Object ID -eq $final.ID)
    for ($j=0; $j -lt $old.Rows.Count; $j++) {
        foreach ($key in @('Revenue','EBIT','Interest','Tax','NetIncome','DA','Capex','WCChange','OtherInvest','FCFE','Debt','BookEquity')) {
            Near $old.Rows[$j].$key ([decimal]$priorRows[$j].$key) "$($final.ID) period $($j+1) $key"
        }
        $before = $old.Rows[$j]
        $after = $final.Rows[$j]
        if ([math]::Abs($before.Tax-$after.Tax) -gt [decimal]0.000000001) {
            [pscustomobject]@{
                ID=$final.ID; P=$after.P; TaxBefore=$before.Tax; Tax=$after.Tax; NI=$after.NetIncome
                FCFE=$after.FCFE; PV=$after.PV; BeforeRemainingNOL=$before.StateNOLEnd; RemainingNOL=$after.StateNOLEnd
                BeforeCredit=$before.StateCreditEnd; Credit=$after.StateCreditEnd; ForeignFloor=$after.ForeignFloor
            }
        }
    }
}
$valueTable = foreach ($pair in $computed) {
    $c = $pair.Final
    [pscustomobject]@{
        ID=$c.ID; Name=$c.Name; Probability=$c.Probability; Original=$pair.Original.Value
        AfterF1=$pair.FiniteYearsOnly.Value; Value=$c.Value; Raw=$c.Raw
        Minus100=$pair.Minus.Value; Plus100=$pair.Plus.Value; NoBorrow=$pair.NoBorrow.Value; Fade=$pair.Fade.Value
    }
}
Near (Sum-Decimal $valueTable.Probability) 1 'Final probabilities'
$weightedOld = Sum-Decimal ($valueTable | ForEach-Object { $_.Probability*$_.Original })
$weightedF1 = Sum-Decimal ($valueTable | ForEach-Object { $_.Probability*$_.AfterF1 })
$weightedNew = Sum-Decimal ($valueTable | ForEach-Object { $_.Probability*$_.Value })
$weightedPrinted = Sum-Decimal ($valueTable | ForEach-Object { $_.Probability*[math]::Round($_.Value,2) })
$valueTable | Format-Table -AutoSize
$changes | Format-Table ID,P,TaxBefore,Tax,NI,FCFE,PV -AutoSize
[pscustomobject]@{
    Shares=$shares; OpeningCash=$openingCash; ExcessAssets=$excess; InvestedCapital=$investedCapital; L=$loanShare
    r=$r; g=$g; CY26Revenue=$forecastCY26; ContractTotal=(Sum-Decimal $cfg.Contract)
    WeightedBefore=$weightedOld; WeightedF1=$weightedF1; WeightedAfter=$weightedNew; WeightedPrinted=$weightedPrinted
} | Format-List
if ($WriteTables) {
    $valueTable | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $changes | Export-Csv (Join-Path $PSScriptRoot '03-refute-tax-rows.csv') -NoTypeInformation
    $computed | ForEach-Object { $_.Final.Rows } | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $computed | ForEach-Object { $_.Final } | Select-Object ID,Years,PVFlows,TerminalNOPAT,TerminalInvest,TerminalFCFE,Terminal,PVTerminal,PVTaxShields,Proceeds,Claims | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $computed | ForEach-Object { $_.Final.TaxTail } | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal-shields.csv') -NoTypeInformation
}

