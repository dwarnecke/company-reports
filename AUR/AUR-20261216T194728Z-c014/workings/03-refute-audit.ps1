param(
    [decimal]$ParYield = .0484d,
    [switch]$CleanWorkingCapital,
    [switch]$Export
)

$ErrorActionPreference = 'Stop'
# This file imports driver vectors, not the valuation engine or its schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$quoteRate = $ParYield + .0462d
$quarterStart = [datetime]'2026-10-01'
$yearStart = [datetime]'2027-01-01'
$endP1 = [datetime]'2027-12-16'
$qDays = [decimal]($yearStart - $quarterStart).Days
$stubDays = [decimal]($yearStart - $valuation.AddDays(1)).Days
$stubFraction = $stubDays / $qDays
$forwardFraction = [decimal]($endP1.AddDays(1)-$yearStart).Days / 365d
$interimCashUse = 250d * (1 - $stubFraction)
$unrestricted = 141d + 893d - $interimCashUse
$cashReserve = 150d
$available = $unrestricted - $cashReserve
$shareCount = (1730329427d + 290118430d) / 1000000d + 109d + 77d
$openPPE = 189d + (60d-8d) * (1-$stubFraction)
$openAcquiredTech = 617d
$openTradeAssets = 31d
$extraLeaseCollateral = 0d
if ($CleanWorkingCapital) {
    $openTradeAssets -= 4d
    # Keep the current balance tied up as operating lease collateral.
    # The separately classified long-term restricted balance stays excluded.
    $extraLeaseCollateral = 4d
}
$openTradeLiabilities = 100d
$leaseAssets = 81d
$leaseLiabilities = 80d
$openNetCapital = $cashReserve + $openPPE + $openAcquiredTech + $openTradeAssets + $extraLeaseCollateral + $leaseAssets - $openTradeLiabilities - $leaseLiabilities
$L = 0d
$allowance = 0.00000001d

function Assert-Near([decimal]$Actual,[decimal]$Expected,[string]$Item) {
    if ([math]::Abs($Actual-$Expected) -gt $allowance) { throw "$Item actual $Actual expected $Expected" }
}

Assert-Near (121d / (1.1d * 1.1d)) 100d 'Known PV'
Assert-Near ((20d-4d)+2d-3d-1d) 14d 'Known owner cash flow'
Assert-Near $stubDays 15d 'Fiscal-year stub'
Assert-Near $shareCount $shareMillions 'Economic share count bridge'

function Get-AuditCase([string]$CaseID,[decimal]$Rate,[bool]$HoldYears = $false) {
    if ($CaseID -eq 'D') {
        $exit = [math]::Max(0d, $unrestricted - $distress.PreExitBurn)
        $residual = $exit + (10d+8d+45d+10d) - (86d+50d+22d+32d+10d)
        $raw = $residual / ((1+$Rate)*(1+$Rate)) / $shareCount
        return [pscustomobject]@{
            ID=$CaseID; Probability=$distress.Probability; Name=$distress.Name
            Raw=$raw; Value=[math]::Max(0d,$raw); ExitResidual=$residual
        }
    }

    $d = $profiles[$CaseID]
    $grossSales = @{}
    $amortWeights = 0d
    $drivers = for ($k=0; $k -lt 20; $k++) {
        $p = $k + 1
        $i = [math]::Min($k,18)
        $normalGrowth = 1d
        if ($p -eq 20) { $normalGrowth += $gBase }
        $taasActive = $d.TT[$i] * $normalGrowth
        $daasActive = $d.DT[$i] * $normalGrowth
        $trimMiles = $basePaidMilesShift * [math]::Min(1d,$p/5d)
        $hauls = $taasActive * $d.TM[$i] * $cycleMiles[$k] / 1000d
        $licensed = $daasActive * ($d.DM[$i]+$trimMiles) * $cycleMiles[$k] / 1000d
        $t = $hauls * (.45d + 1.55d*$cycleFreight[$k])
        $s = $licensed * $d.Fee[$i]
        $directT = $hauls*(1.64d+.003d*$i)
        $directD = $licensed*$d.DC[$i]
        $overhead = ($d.Fixed[$i]+$d.RD[$i]+$d.GA[$i]+$d.SBC[$i])*$normalGrowth
        $inPeriodTAAS = $t
        $inPeriodDAAS = $s
        if ($p -eq 1) {
            $inPeriodTAAS = $t*$forwardFraction + $q4.TRev*$stubFraction
            $inPeriodDAAS *= $forwardFraction
            $directT = $directT*$forwardFraction + $q4.TCash*$stubFraction
            $directD *= $forwardFraction
            $overhead = $overhead*$forwardFraction + ($q4.RD+$q4.GA+$q4.SBC)*$stubFraction
        }
        $rev = $inPeriodTAAS + $inPeriodDAAS
        $grossSales[$p] = $rev
        if ($p -le 8) { $amortWeights += $rev }
        if ($p -eq 9) { $amortWeights += .54d*$rev }
        [pscustomobject]@{
            P=$p; TAAS=$inPeriodTAAS; DAAS=$inPeriodDAAS; Owned=$taasActive; Licensed=$daasActive
            DirectT=$directT; DirectD=$directD; Overhead=$overhead; Combined=$rev
        }
    }

    $ppe = $openPPE
    $ip = $openAcquiredTech
    $tradeNet = $openTradeAssets-$openTradeLiabilities
    $retainedOperatingEquity = $openNetCapital
    $oldTrucks = 70d
    $oldContracts = 0d
    $discountMultiplier = 1d
    $pvYears = 0d
    $balanceResidual = 0d
    $annualLossF = 2688d+910d*(1-$stubFraction)
    $annualLossS = (3142d+910d*(1-$stubFraction))*.60d
    $federalUnused = 248d
    $stateUnused = 63d
    $allFederalCreditsOffBooks = 0d
    $freezeProfile = $null

    $schedule = foreach ($driver in $drivers) {
        $p = $driver.P
        $rev = $driver.Combined
        $grossPPECharge = $ppe * .16d
        $oldAccountsLive = [math]::Max(0d,1d-$p/5d)
        $tradeAssets = .155d*$rev+$oldAccountsLive*$openTradeAssets
        $tradePayables = (.155d-$d.WC)*$rev+$oldAccountsLive*$openTradeLiabilities
        $wc = $tradeAssets-$tradePayables
        $wcUse = $wc-$tradeNet
        $growthTractors = [math]::Max(0d,$driver.Owned-$oldTrucks)
        $growthSubscriptions = [math]::Max(0d,$driver.Licensed-$oldContracts)
        $siteCost = $earlyFacilityCapex[$p-1]
        if ($CaseID -eq 'C') { $siteCost *= .6d }
        $outlay = .25d*($growthTractors+$driver.Owned/6d)+.023d*$growthSubscriptions+$siteCost+.45d*$grossPPECharge
        $depreciation = $grossPPECharge
        if ($p -eq 1) {
            $depreciation = 8d*$stubFraction + $depreciation*$forwardFraction
            $outlay = 60d*$stubFraction + $outlay*$forwardFraction
        }
        $amortization = 0d
        if ($p -le 8) { $amortization = [math]::Min($ip,$openAcquiredTech*$rev/$amortWeights) }
        if ($p -eq 9) { $amortization = [math]::Min($ip,.54d*$openAcquiredTech*$rev/$amortWeights) }
        $da = $depreciation + $amortization
        $ebit = $rev - ($driver.DirectT+$driver.DirectD+$driver.Overhead+$da)
        if ($p -eq 10) {
            $freezeProfile = @{ Margin=$ebit/$rev; DandA=$da/$rev; Capex=$outlay/$rev; WC=$wc/$rev }
        }
        if ($HoldYears -and $p -gt 10) {
            $da = $freezeProfile.DandA*$rev
            $depreciation = $da-$amortization
            $outlay = $freezeProfile.Capex*$rev
            $wc = $freezeProfile.WC*$rev
            $tradePayables = $tradeAssets-$wc
            $wcUse = $wc-$tradeNet
            $ebit = $freezeProfile.Margin*$rev
        } elseif ($p -ge 16) {
            $requiredCapital = [math]::Max(0d,$gBase/$quoteRate * .75d*$ebit)
            $impliedGrossPPE = $requiredCapital + $da - $wcUse
            $blend = ($p-15d)/5d
            $outlay = $blend*$impliedGrossPPE + (1-$blend)*$outlay
        }

        if ($p -eq 10) { $annualLossF = [math]::Max(0d,$annualLossF-100d) }
        if ($p -eq 3) { $annualLossS *= .90d }
        if ($p -eq 6) { $annualLossS *= .85d; $stateUnused *= .75d }
        if ($p -eq 20) { $stateUnused = 0d }
        if ($federalCreditCumulativeExpiry.ContainsKey($p)) {
            $expire = [math]::Min($federalUnused,[math]::Max(0d,$federalCreditCumulativeExpiry[$p]-$allFederalCreditsOffBooks))
            $federalUnused -= $expire
            $allFederalCreditsOffBooks += $expire
        }
        $taxProfit = $ebit + $amortization
        $cashTax = 0d
        if ($taxProfit -lt 0) {
            $annualLossF -= $taxProfit
            $annualLossS -= .60d*$taxProfit
        } else {
            $federalDeduction = [math]::Min(.80d*$taxProfit,$annualLossF)
            $stateDeduction = [math]::Min(.60d*$taxProfit,$annualLossS)
            $annualLossF -= $federalDeduction
            $annualLossS -= $stateDeduction
            $federalGrossTax = .21d*($taxProfit-$federalDeduction)
            $stateGrossTax = .04d*($taxProfit-$stateDeduction)
            $federalUse = [math]::Min($federalUnused,.50d*$federalGrossTax)
            $stateUse = [math]::Min($stateUnused,.25d*$stateGrossTax)
            $federalUnused -= $federalUse
            $stateUnused -= $stateUse
            $allFederalCreditsOffBooks += $federalUse
            $cashTax = $federalGrossTax+$stateGrossTax-$federalUse-$stateUse
        }
        $afterTax = $ebit-$cashTax
        $netReinvestment = $outlay+$wcUse-$da
        $ownerFlow = $afterTax-$netReinvestment
        $discountMultiplier *= 1+$Rate
        $pv = $ownerFlow/$discountMultiplier
        $pvYears += $pv
        $ppe += $outlay-$depreciation
        $ip -= $amortization
        $retainedOperatingEquity += $afterTax-$ownerFlow
        $independentCapital = $cashReserve+$ppe+$ip+$tradeAssets+$extraLeaseCollateral+$leaseAssets-$tradePayables-$leaseLiabilities
        $balanceResidual = [math]::Max($balanceResidual,[math]::Abs($independentCapital-$retainedOperatingEquity))
        Assert-Near $retainedOperatingEquity $independentCapital "$CaseID period $p balance sheet"
        $tradeNet = $wc
        $oldTrucks = $driver.Owned
        $oldContracts = $driver.Licensed

        [pscustomobject]@{
            ID=$CaseID; P=$p; End=$valuation.AddYears($p).ToString('yyyy-MM-dd')
            TRev=$driver.TAAS; DRev=$driver.DAAS; Rev=$rev; EBIT=$ebit; NI=$afterTax; Tax=$cashTax
            DA=$da; Capex=$outlay; WCUse=$wcUse; Owner=$ownerFlow; PV=$pv
            PPE=$ppe; IP=$ip; TradeAssets=$tradeAssets; TradeLiabilities=$tradePayables
            Collateral=$extraLeaseCollateral; Equity=$retainedOperatingEquity; InvestedCapital=$independentCapital
            Invest=$netReinvestment; DiscountDivisor=$discountMultiplier
        }
    }

    $last = $schedule[-1]
    $year21EBIT = $last.EBIT*(1+$gBase)
    $year21NOPAT = .75d*$year21EBIT
    $year21Investment = $gBase*$year21NOPAT/$Rate
    $year21Owner = $year21NOPAT-$year21Investment
    $pvTV = $year21Owner / (($Rate-$gBase)*$discountMultiplier)
    $laterTax = 0d
    $nextEarnings = $year21EBIT
    $nextDiscount = $discountMultiplier
    for ($x=1; $x -le 20 -and $nextEarnings -gt 0; $x++) {
        $nextDiscount *= 1+$Rate
        $takeF = [math]::Min($annualLossF,.80d*$nextEarnings)
        $takeS = [math]::Min($annualLossS,.60d*$nextEarnings)
        $laterTax += (.21d*$takeF+.04d*$takeS)/$nextDiscount
        $annualLossF -= $takeF
        $annualLossS -= $takeS
        $nextEarnings *= 1+$gBase
    }
    $value = ($pvYears+$pvTV+$laterTax+$available)/$shareCount
    if (-not $HoldYears -and $Rate -eq $quoteRate) {
        Assert-Near ($last.Invest*(1+$gBase)) $year21Investment "$CaseID terminal reinvestment transition"
    }
    return [pscustomobject]@{
        ID=$CaseID; Name=$d.Name; Probability=$d.Probability; Raw=$value; Value=[math]::Max(0d,$value)
        PVYears=$pvYears; PVTV=$pvTV; TaxPV=$laterTax; TerminalNOPAT=$year21NOPAT; TerminalInvestment=$year21Investment
        TerminalOwner=$year21Owner; P1=$schedule[0].Rev; P5=$schedule[4].Rev; P10=$schedule[9].Rev
        MaxBSResidual=$balanceResidual; Schedule=$schedule
    }
}

$cases = 'A','B','C','D'
$audit = @($cases | ForEach-Object { Get-AuditCase $_ $quoteRate })
$sen = foreach ($entry in $audit) {
    $lo = Get-AuditCase $entry.ID ($quoteRate - .01d)
    $hi = Get-AuditCase $entry.ID ($quoteRate + .01d)
    $held = Get-AuditCase $entry.ID $quoteRate $true
    [pscustomobject]@{ ID=$entry.ID; Lower=$lo.Value; Higher=$hi.Value; NoNewBorrowing=$entry.Value; Held=$held.Value }
}
$weightedRaw = 0d
$weightedPrinted = 0d
$probTotal = 0d
$table = foreach ($entry in $audit) {
    $weightedRaw += $entry.Probability*$entry.Value
    $display = [decimal]::Round($entry.Value,2)
    $weightedPrinted += $entry.Probability*$display
    $probTotal += $entry.Probability
    if ([decimal]::Remainder($entry.Probability,.05d) -ne 0) { throw 'Probability step mismatch.' }
    [pscustomobject][ordered]@{ name=$entry.Name; probability=$entry.Probability; fair_value=$display }
}
Assert-Near $probTotal 1d 'Probability sum'
$tableJSON = ConvertTo-Json -InputObject @($table)
$roundTrip = $tableJSON | ConvertFrom-Json
if ($roundTrip.Count -ne 4) { throw 'Outcome count in JSON is incorrect.' }
for ($j=0; $j -lt $table.Count; $j++) {
    if (($roundTrip[$j].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema mismatch.' }
    if ($roundTrip[$j].name -cne $table[$j].name) { throw 'JSON outcome name mismatch.' }
    Assert-Near $roundTrip[$j].probability $table[$j].probability 'JSON probability'
    Assert-Near $roundTrip[$j].fair_value $table[$j].fair_value 'JSON outcome value'
}
Assert-Near ([decimal]::Round($weightedRaw,2)) ([decimal]::Round($weightedPrinted,2)) 'Printed weighted value'

"Quote rate $quoteRate; unrestricted $unrestricted; excess $available; shares $shareCount; P1 fiscal stub $stubDays days; L $L"
$audit | Select-Object ID,Raw,PVYears,PVTV,TaxPV,TerminalNOPAT,TerminalInvestment,P1,P5,P10,MaxBSResidual | Format-Table -AutoSize
$sen | Format-Table -AutoSize
"Weighted unrounded $weightedRaw; from printed rows $weightedPrinted; probability sum $probTotal"
$tableJSON

if ($Export) {
    $suffix = 'baseline'
    if ($CleanWorkingCapital) { $suffix='corrected' }
    foreach ($entry in $audit | Where-Object ID -ne 'D') {
        $entry.Schedule | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$suffix-$($entry.ID).csv") -NoTypeInformation -Encoding UTF8
    }
    $audit | Select-Object * -ExcludeProperty Schedule | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $PSScriptRoot "03-refute-$suffix-values.json") -Encoding UTF8
    $sen | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$suffix-sensitivities.csv") -NoTypeInformation -Encoding UTF8
    $tableJSON | Set-Content -LiteralPath (Join-Path $PSScriptRoot "03-refute-$suffix-outcomes.json") -Encoding UTF8
}
