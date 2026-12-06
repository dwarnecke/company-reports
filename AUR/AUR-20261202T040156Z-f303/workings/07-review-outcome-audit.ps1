$ErrorActionPreference = 'Stop'
$asOf = [datetime]'2026-12-01'
$baseRate = .0506D + .0462D
$g = .03D
$shares = (1730329427D + 290118430D)/1000000D + 109D + 77D
$cashAtSeptember = 141D + 893D
$reserves = 100D
$restrictedCurrent = 4D
$restrictedOther = 13D
$openingOther = 55D - $restrictedOther
$openingLeaseAsset = 81D
$fixedLiabilities = 10D + 70D + 8D
$openingIntangible = 617D
$openingWorking = 31D - $restrictedCurrent - 100D
$septemberPlant = 189D
$fundedDebt = 0D
$q4 = @{ Sales=3D; CostOfRevenue=9D; Rd=212D; Sga=48D; Dep=7D; Capex=58D; CashUse=250D; AwardWithholding=23D }
$distressInputs = @{ Id='D'; Name='Financial Distress'; Probability=.25D; CashUse=785D; AssetReceipts=65D+25D+12D; Claims=100D+55D+8D+25D; Years=1 }
$oldFactoryReturn = .12D
$refutePrecision = .000005D
$requiredProbabilityTolerance = .000000001D

# Reported values are independent assertions, not forecast inputs.
$previousValues = @{ A=6.893095074D; B=-.652660632D; C=-.219574118D; D=-.008669D }
$refuteValues = @{ A=6.437327783D; B=-.652655438D; C=-.219568924D; D=-.008669D }
$refuteFrozen = @{ A=7.86045D; B=-.442898810D; C=-.240398143D }
$refuteTerminal = @{ A=26419.014793D; B=2639.523967D; C=106.341116D }
$refuteLowRate = @{ A=7.66434D; B=0D; C=0D }
$refuteHighRate = @{ A=5.46190D; B=0D; C=0D }
# Compare's MarketScreener calendar inputs for testing the reported gap rounding.
$streetRevenue = @(150D,803.5D)
$streetEbit = @(-1024D,-771.1D)
$streetIncome = @(-1018D,-772.9D)
$streetQ4Revenue = @(3.161D,70.6D,(803.5D-100D-122D-197.9D))
$streetQ4Ebit = @(-251.5D,-276.2D,(-771.1D+232D+215D+170D))
$streetQ4Income = @(-253.8D,-272.2D,(-772.9D+217D+200D+155D))

function Assert-Near([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $Tolerance) {
        throw "$Label mismatch. Rebuilt $Actual, expected $Expected, tolerance $Tolerance."
    }
}

function Get-DiscountDenominator([decimal]$Rate,[int]$Years) {
    $factor = 1D
    for ($year=0; $year -lt $Years; $year++) { $factor *= 1D+$Rate }
    return $factor
}

Assert-Near (121D/(Get-DiscountDenominator .10D 2)) 100D 0D 'Known decimal PV'

# Read only the original Model driver literal. Refute functions and outputs are not executed here.
$driverText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-owner-dcf.ps1') -Raw
$from = $driverText.IndexOf('$scenarios = @(')
$to = $driverText.IndexOf('$baseRate =', $from)
if ($from -lt 0 -or $to -le $from) { throw 'Cannot locate the Model raw scenarios.' }
. ([scriptblock]::Create($driverText.Substring($from,$to-$from)))
foreach ($period in 5..10) { $scenarios[0].DTrucks[$period-1] -= 8000D*($period-4)/6D }
Assert-Near $scenarios[0].DTrucks[9] 64000D 0D 'Reinforce P10 active A fleet'

$fiscalEnd = [datetime]'2026-12-31'
$septemberClose = [datetime]'2026-09-30'
$q4Days = ($fiscalEnd-$septemberClose).Days
$remainingQ4 = [decimal]($fiscalEnd-$asOf).Days/$q4Days
$portion2027 = [decimal]($asOf.AddYears(1)-$fiscalEnd).Days/365D
$beforeValuation = 1D-$remainingQ4
$openingUnrestricted = $cashAtSeptember - ($q4.CashUse+$q4.AwardWithholding)*$beforeValuation
$excess = $openingUnrestricted-$reserves
$openingPlant = $septemberPlant+($q4.Capex-$q4.Dep)*$beforeValuation
$septemberInvested = $reserves + $openingLeaseAsset + $septemberPlant + $openingIntangible + $openingOther + $openingWorking - $fixedLiabilities
$lendingShare = $fundedDebt/$septemberInvested
$startingOperatingEquity = $septemberInvested+$openingPlant-$septemberPlant-$fundedDebt
Assert-Near $startingOperatingEquity 902.369565217391D .000000001D 'Opening operating equity'

function Get-CreditRoom([decimal]$FederalRegularTax,[bool]$Exact) {
    # Conventional branch, with no higher tentative minimum tax in this model.
    $threshold = 0D
    if ($Exact) { $threshold = .025D }
    return $FederalRegularTax - [math]::Max(0D,$FederalRegularTax-$threshold)/4D
}

Assert-Near (Get-CreditRoom 100D $true) 75.00625D 0D 'Section 38 threshold above USD 25,000'
Assert-Near (Get-CreditRoom .020D $true) .020D 0D 'Section 38 threshold below USD 25,000'

function Build-AnnualCashFlows {
    param([hashtable]$Case,[decimal]$Rate,[bool]$EarlierPremium,[bool]$ExactCredit,[string]$Fade='Base',[switch]$NoBorrowing)
    $explicitReturn = $baseRate
    $terminalReturn = $Rate
    if ($Case.Id -eq 'A' -and $EarlierPremium) { $explicitReturn=$oldFactoryReturn; $terminalReturn=$oldFactoryReturn }
    $debtShare = $lendingShare
    if ($NoBorrowing) { $debtShare=0D }
    $oldNol = 2688D*.80D
    $newNol = 0D
    $credits = 248D*.65D
    $wc = $openingWorking
    $ppe = $openingPlant
    $ip = $openingIntangible
    $other = $openingOther
    $debt = $fundedDebt
    $ownerEquity = $startingOperatingEquity
    $discountDenominator=1D
    $periodPv=0D
    $anchor=$null
    $now=$null
    $firstTwo=[System.Collections.Generic.List[object]]::new()
    foreach ($p in 1..10) {
        $i=$p-1
        $transportMiles=$Case.TTrucks[$i]*$Case.TMiles[$i]/1000D
        $licenseMiles=$Case.DTrucks[$i]*$Case.DMiles[$i]/1000D
        $sales=$transportMiles*$Case.TFee[$i]+$licenseMiles*$Case.DFee[$i]
        $cashCost=$transportMiles*$Case.TCost[$i]+$licenseMiles*$Case.DCost[$i]+$Case.RandD[$i]+$Case.Sga[$i]
        $tangible=$Case.TangibleDa[$i]
        $legacy=$Case.IntangibleDa[$i]
        $capex=$Case.Capex[$i]
        $nonCashWriteOff=0D
        if ($p -eq 1) {
            $sales=$sales*$portion2027 + $q4.Sales*$remainingQ4
            $cashCost=$cashCost*$portion2027+($q4.CostOfRevenue+$q4.Rd+$q4.Sga-$q4.Dep)*$remainingQ4
            $tangible=$tangible*$portion2027+$q4.Dep*$remainingQ4
            $capex=$capex*$portion2027+$q4.Capex*$remainingQ4
            $ip-=$Case.Impairment
            $ppe-=$Case.PlantImpairment
            $nonCashWriteOff=$Case.Impairment+$Case.PlantImpairment
        }
        $endWc=$sales*$Case.NwcRatio[$i]-$Case.AccrualOffset[$i]
        $ebit=$sales-$cashCost-$tangible-$legacy
        if ($p -gt 8 -and $Fade -ne 'Base') {
            $salesScale=$sales/$anchor.Sales
            $capex=$anchor.Capex*$salesScale
            $endWc=$anchor.Wc*$salesScale
            if ($Fade -eq 'Exact') {
                $tangible=$anchor.Da*$salesScale-$legacy
                $ebit=$anchor.Ebit*$salesScale
                Assert-Near (($tangible+$legacy)/$sales) ($anchor.Da/$anchor.Sales) .000000001D 'P8 total D&A ratio held'
                Assert-Near ($ebit/$sales) ($anchor.Ebit/$anchor.Sales) .000000001D 'P8 EBIT ratio held'
            } else {
                $tangible=($anchor.Da-$anchor.Legacy)*$salesScale
                $ebit=($anchor.Ebit+$anchor.Legacy)*$salesScale-$legacy
            }
            Assert-Near ($capex/$sales) ($anchor.Capex/$anchor.Sales) .000000001D 'P8 capex ratio held'
            Assert-Near ($endWc/$sales) ($anchor.Wc/$anchor.Sales) .000000001D 'P8 working-capital ratio held'
        }
        $initialDebt=$debt
        $interest=$initialDebt*.0506D
        $taxable=$ebit+$legacy-$interest
        $tax=0D
        if ($taxable -le 0D) { $newNol -= $taxable }
        else {
            $upperNol=[math]::Min(.80D*$taxable,$oldNol+$newNol)
            $oldClaim=[math]::Min($oldNol,$upperNol)
            $oldNol-=$oldClaim
            $newNol-=($upperNol-$oldClaim)
            $federal=(($taxable-$upperNol)*.21D)
            $creditUsed=[math]::Min($credits,(Get-CreditRoom $federal $ExactCredit))
            $credits-=$creditUsed
            $tax=.03D*$taxable+$federal-$creditUsed
        }
        $net=$ebit-$interest-$tax
        $netPlantSpending=$capex-$tangible
        $extra=0D
        if ($p -gt 8) {
            $sustainableNopat=($ebit+$legacy)*.76D
            $steadyWcSpending=$endWc-$endWc/(1D+$g)
            $extra=($sustainableNopat*$g/$explicitReturn-$netPlantSpending-$steadyWcSpending)*($p-8)/2D
        }
        $netInvest=$capex-($tangible+$legacy)+($endWc-$wc)+$extra
        $borrowed=$netInvest*$debtShare
        $cf=$net-$netInvest+$borrowed
        $debt+=$borrowed
        $ppe+=$netPlantSpending
        $ip-=$legacy
        $other+=$extra
        $arAndMisc=15D+.12D*$sales
        $assetTotal=$reserves+$openingLeaseAsset+$ppe+$ip+$other+$arAndMisc
        $liabilityTotal=$fixedLiabilities+($arAndMisc-$endWc)+$debt
        $closingEquity=$assetTotal-$liabilityTotal
        Assert-Near $cf ($net-($closingEquity-$ownerEquity)-$nonCashWriteOff) .000000001D "$($Case.Id) P$p equity and cash flow"
        $ownerEquity=$closingEquity
        $wc=$endWc
        $discountDenominator*=1D+$Rate
        $periodPv+=$cf/$discountDenominator
        $now=@{ Sales=$sales; Ebit=$ebit; Da=$tangible+$legacy; Legacy=$legacy; Capex=$capex; Wc=$endWc; Cf=$cf; Extra=$extra }
        if ($p -le 2) { $firstTwo.Add([pscustomobject]@{ Sales=$sales; Ebit=$ebit; Net=$net }) }
        if ($p -eq 8) { $anchor=$now }
    }
    $terminalEbit=$now.Ebit*(1D+$g)
    $nopat=.76D*$terminalEbit
    $terminalInvestment=$nopat*$g/$terminalReturn
    $terminalIncome=$nopat-.76D*$debt*.0506D
    $terminalCf=$terminalIncome-$terminalInvestment*(1D-$debtShare)
    $terminal=$terminalCf/($Rate-$g)
    if ($Rate -eq $baseRate) {
        $build=(1D+$g)*($now.Capex-$now.Da+$now.Extra)+$now.Wc*$g
        Assert-Near $terminalInvestment $build .000000001D "$($Case.Id) terminal operating reinvestment"
    }
    $shieldPv=0D
    $taxable=$terminalEbit-$debt*.0506D
    $shieldDenominator=$discountDenominator
    for ($n=0; $newNol -gt 0D -and $n -lt 200; $n++) {
        $shieldDenominator*=1D+$Rate
        $claim=[math]::Min(.80D*$taxable,$newNol)
        $shieldPv+=.21D*$claim/$shieldDenominator
        $newNol-=$claim
        $taxable=($taxable+$debt*.0506D)*(1D+$g)-$debt*.0506D
    }
    if ($newNol -gt 0D) { throw 'Finite tax-shield check did not converge.' }
    $unfloored=($periodPv+$terminal/$discountDenominator+$shieldPv+$excess)/$shares
    return [pscustomobject]@{ Unfloored=$unfloored; Value=[math]::Max($unfloored,0D); Terminal=$terminal; TerminalInvestment=$terminalInvestment;
        Nopat=$nopat; PeriodPv=$periodPv; TerminalPv=$terminal/$discountDenominator; TaxPv=$shieldPv; TerminalCf=$terminalCf; ClosingEquity=$ownerEquity;
        FirstTwo=$firstTwo }
}

function Format-Cent([decimal]$Amount) { return $Amount.ToString('0.00',[cultureinfo]::InvariantCulture) }
function Round-Cent([decimal]$Amount) { return [decimal]::Round($Amount,2,[MidpointRounding]::AwayFromZero) }

$df=Get-DiscountDenominator $baseRate 10
'As of {0:yyyy-MM-dd}; r {1:P2}; g {2:P2}; shares {3:F6}; excess {4:F6}; opening debt share {5:P2}; P10 discount denominator {6:F9}' -f $asOf,$baseRate,$g,$shares,$excess,$lendingShare,$df
'Q4 before valuation {0}/{1}; Q4 after valuation {2}/{1}; forecast calendar stub {3}/365' -f ($asOf-$septemberClose).Days,$q4Days,($fiscalEnd-$asOf).Days,($asOf.AddYears(1)-$fiscalEnd).Days
$results=[System.Collections.Generic.List[object]]::new()
$refuteLogChecks=[System.Collections.Generic.List[object]]::new()
$effectR1=0D
$effectR3=0D
foreach ($case in $scenarios) {
    $entry=Build-AnnualCashFlows $case $baseRate $true $false
    $r1=Build-AnnualCashFlows $case $baseRate $false $false
    $r2Old=Build-AnnualCashFlows $case $baseRate $false $false 'Recurring'
    $r2New=Build-AnnualCashFlows $case $baseRate $false $false 'Exact'
    $now=Build-AnnualCashFlows $case $baseRate $false $true
    $frozen=Build-AnnualCashFlows $case $baseRate $false $true 'Exact'
    $low=Build-AnnualCashFlows $case ($baseRate-.01D) $false $true
    $high=Build-AnnualCashFlows $case ($baseRate+.01D) $false $true
    $noBorrow=Build-AnnualCashFlows $case $baseRate $false $true -NoBorrowing
    Assert-Near $entry.Unfloored $previousValues[$case.Id] $refutePrecision "$($case.Id) before Refute"
    Assert-Near $now.Unfloored $refuteValues[$case.Id] $refutePrecision "$($case.Id) after Refute"
    Assert-Near $now.Terminal $refuteTerminal[$case.Id] .000001D "$($case.Id) terminal value"
    Assert-Near $frozen.Unfloored $refuteFrozen[$case.Id] $refutePrecision "$($case.Id) exact pre-fade sensitivity"
    Assert-Near $low.Value $refuteLowRate[$case.Id] $refutePrecision "$($case.Id) rate minus 100 bp sensitivity"
    Assert-Near $high.Value $refuteHighRate[$case.Id] $refutePrecision "$($case.Id) rate plus 100 bp sensitivity"
    Assert-Near $noBorrow.Value $now.Value .000000001D "$($case.Id) no-new-borrowing sensitivity"
    $effectR1 += $case.Probability*($r1.Value-$entry.Value)
    $effectR3 += $case.Probability*($now.Value-$r1.Value)
    $results.Add([pscustomobject]@{ Id=$case.Id; Name=$case.Name; Probability=$case.Probability; Value=$now.Value; Unfloored=$now.Unfloored })
    if ($case.Id -eq 'A') {
        $refuteLogChecks.Add([pscustomobject]@{ ID='R1'; Case=$case; Before=$entry.Value; After=$r1.Value; AddUnfloored=$false })
    }
    $refuteLogChecks.Add([pscustomobject]@{ ID='R2'; Case=$case; Before=$r2Old.Value; After=$r2New.Value;
        AddUnfloored=$case.Id -ne 'A'; UnflooredBefore=$r2Old.Unfloored; UnflooredAfter=$r2New.Unfloored })
    $refuteLogChecks.Add([pscustomobject]@{ ID='R3'; Case=$case; Before=$r1.Value; After=$now.Value; AddUnfloored=$false })
    if ($case.Id -eq 'B') { $modalCase=$now.FirstTwo }
    '{0} pre-Refute {1:F9}; after R1 {2:F9}; corrected unfloored {3:F9}; exact fade before/after R2 {4:F9}/{5:F9}; R3 unfloored delta {6:F9}' -f $case.Id,$entry.Unfloored,$r1.Unfloored,$now.Unfloored,$r2Old.Unfloored,$r2New.Unfloored,($now.Unfloored-$r1.Unfloored)
    '{0} explicit PV {1:F8}; terminal NOPAT {2:F8}; terminal investment {3:F8}; terminal CF {4:F8}; terminal value {5:F8}; terminal PV {6:F8}; tax shield PV {7:F8}' -f $case.Id,$now.PeriodPv,$now.Nopat,$now.TerminalInvestment,$now.TerminalCf,$now.Terminal,$now.TerminalPv,$now.TaxPv
    '{0} sensitivities {1:F8} | {2:F8} | {3:F8} | {4:F8}' -f $case.Id,$low.Value,$high.Value,$noBorrow.Value,$frozen.Value
}
$liquid=[math]::Max(0D,$openingUnrestricted-$distressInputs.CashUse)
$liquidationPv=($liquid+$distressInputs.AssetReceipts-$distressInputs.Claims)/(Get-DiscountDenominator $baseRate $distressInputs.Years)
$distressUnfloored=$liquidationPv/$shares
Assert-Near $distressUnfloored $refuteValues.D $refutePrecision 'D liquidation per share'
$results.Add([pscustomobject]@{ Id=$distressInputs.Id; Name=$distressInputs.Name; Probability=$distressInputs.Probability; Value=[math]::Max(0D,$distressUnfloored); Unfloored=$distressUnfloored })
'D cash at resolution {0:F8}; liquidation PV {1:F8}; unfloored per share {2:F9}' -f $liquid,$liquidationPv,$distressUnfloored
Assert-Near $effectR1 (-.0911536421D) .000000001D 'R1 weighted effect'
Assert-Near $effectR3 .0000001837D .000000001D 'R3 weighted effect'
'Weighted effects R1 {0:F10}; R2 zero (only sensitivity); R3 {1:F10}' -f $effectR1,$effectR3

$compare = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../06-compare.md') -Encoding UTF8 -Raw
$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../05-refute.md') -Encoding UTF8 -Raw
$tablePattern='(?ms)^## Outcome table\r?\n(.*?)(?=^## Change log)'
$compareTable = [regex]::Match($compare,$tablePattern).Groups[1].Value
$refuteLog = ($refute -split '(?m)^## Change log')[1]
$compareLog = ($compare -split '(?m)^## Change log')[1]
if ($compareLog -notmatch 'No discrepancies adopted') { throw 'Compare changes require audit.' }
foreach ($check in $refuteLogChecks) {
    $row=[regex]::Match($refuteLog,"(?m)^\| $($check.ID) \| $($check.Case.Id) \| (\d+)%\s+\S\s+(\d+)%\s*\|\s*([^|]+)\|")
    if (!$row.Success) { throw "Change log is missing $($check.ID) $($check.Case.Id)." }
    $probabilityPercent=$check.Case.Probability*100D
    Assert-Near ([decimal]$row.Groups[1].Value) $probabilityPercent 0D 'Refute change log probability before'
    Assert-Near ([decimal]$row.Groups[2].Value) $probabilityPercent 0D 'Refute change log probability after'
    $quotedAmounts=[regex]::Matches($row.Groups[3].Value,'(\p{Sm}?)\$(\d+\.\d+)')
    Assert-Near ([decimal]$quotedAmounts[0].Groups[2].Value) (Round-Cent $check.Before) 0D 'Refute change log value before'
    Assert-Near ([decimal]$quotedAmounts[1].Groups[2].Value) (Round-Cent $check.After) 0D 'Refute change log value after'
    if ($check.AddUnfloored) {
        Assert-Near (-[decimal]$quotedAmounts[2].Groups[2].Value) (Round-Cent $check.UnflooredBefore) 0D 'Refute change log unfloored value before'
        Assert-Near (-[decimal]$quotedAmounts[3].Groups[2].Value) (Round-Cent $check.UnflooredAfter) 0D 'Refute change log unfloored value after'
    }
}

foreach ($period in 1..2) {
    $i=$period-1
    $comparisonRevenue=$streetRevenue[$i]+($streetQ4Revenue[$i]-$streetQ4Revenue[$period])*$remainingQ4
    $comparisonEbit=$streetEbit[$i]+($streetQ4Ebit[$i]-$streetQ4Ebit[$period])*$remainingQ4
    $comparisonIncome=$streetIncome[$i]+($streetQ4Income[$i]-$streetQ4Income[$period])*$remainingQ4
    $model=$modalCase[$i]
    $gap=$comparisonIncome-$model.Net
    $basis=($comparisonIncome-$comparisonEbit)-($model.Net-$model.Ebit)
    $scale=($comparisonRevenue-$model.Sales)*$model.Net/$model.Sales
    $margin=$gap-$basis-$scale
    $oldDisplayDiff=[decimal]::Round($basis,3)+[decimal]::Round($scale,3)+[decimal]::Round($margin,3)-[decimal]::Round($gap,3)
    $correctedDisplayDiff=[decimal]::Round($basis,6)+[decimal]::Round($scale,6)+[decimal]::Round($margin,6)-[decimal]::Round($gap,6)
    Assert-Near $correctedDisplayDiff 0D 0D 'Six-decimal Compare earnings gap display'
    'P{0} earnings gap {1:F6}; basis {2:F6}; scale {3:F6}; margin {4:F6}; three-decimal components less displayed total {5:F6}' -f $period,$gap,$basis,$scale,$margin,$oldDisplayDiff
}

$invariant=[cultureinfo]::InvariantCulture
$weight=0D
$roundedWeighted=0D
$fullWeighted=0D
$jsonRows=foreach ($result in $results) {
    $line=[regex]::Match($compareTable,('(?m)^\| {0} \| ([^|]+) \| (\d+)% \| \$(\d+\.\d+)' -f $result.Id))
    if (!$line.Success -or $line.Groups[1].Value.Trim() -cne $result.Name) { throw 'Outcome table ID and name mismatch.' }
    Assert-Near ([decimal]::Parse($line.Groups[2].Value,$invariant)/100D) $result.Probability 0D "$($result.Id) printed probability"
    Assert-Near ([decimal]::Parse($line.Groups[3].Value,$invariant)) $result.Value .000005D "$($result.Id) Compare printed value"
    if ($result.Probability % .05D -ne 0D) { throw 'Probability step mismatch.' }
    $weight+=$result.Probability
    $fullWeighted+=$result.Probability*$result.Value
    $cent=Round-Cent $result.Value
    $roundedWeighted+=$result.Probability*$cent
    [pscustomobject]@{ name=$result.Name; probability=$result.Probability; fair_value=$cent }
}
Assert-Near $weight 1D $requiredProbabilityTolerance 'Probability sum'
Assert-Near (Round-Cent $roundedWeighted) (Round-Cent $fullWeighted) 0D 'Weighted value from printed cents'
Assert-Near $fullWeighted 1.2874655565D .000000001D 'Full-precision weighted outcome'
'Weights {0:F9}; full weighted {1:F10}; weighted from reported cents {2:F6}; printed fair value {3}' -f $weight,$fullWeighted,$roundedWeighted,(Format-Cent (Round-Cent $fullWeighted))

# Print the exact JSON syntax for the final response. Check its schema and its table values.
$lines = foreach ($entry in $jsonRows) {
    $escapedName=ConvertTo-Json -InputObject $entry.name -Compress
    '{{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $escapedName,($entry.probability.ToString($invariant)),(Format-Cent $entry.fair_value)
}
$json="[`n"+($lines -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
if ($json[0] -ne '[' -or $parsed.Count -ne 4) { throw 'JSON array shape mismatch.' }
for ($index=0; $index -lt $parsed.Count; $index++) {
    $entry=$parsed[$index]
    if (($entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $entry.name -cne $jsonRows[$index].name) { throw 'JSON key or name mismatch.' }
    Assert-Near ([decimal]$entry.probability) $jsonRows[$index].probability 0D 'JSON probability'
    Assert-Near ([decimal]$entry.fair_value) $jsonRows[$index].fair_value 0D 'JSON per-share value'
}
$json
