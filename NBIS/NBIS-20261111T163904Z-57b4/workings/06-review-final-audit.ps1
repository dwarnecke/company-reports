Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NBIS Stage 6 final independent review. USD millions except per-share values.
# Stage 3 is loaded only for its disclosed driver arrays and baseline constants;
# every final schedule, terminal value and review comparison is rebuilt below.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Review-DiscountFactors([decimal]$rate) {
    $factor = [decimal]1
    $factors = @()
    foreach ($period in 1..10) {
        $factor *= ([decimal]1 + $rate)
        $factors += ([decimal]1 / $factor)
    }
    return $factors
}

function Review-Outcome(
    $driver,
    [decimal]$lenderShare,
    [decimal]$reviewOpeningDebt,
    [decimal]$reviewOpeningInvestedCapital
) {
    $discountFactors = Review-DiscountFactors $r
    $debt = $reviewOpeningDebt
    $investedCapital = $reviewOpeningInvestedCapital
    $nwc = $openingNWC
    $explicitPV = [decimal]0
    $rows = @()
    $maximumIdentityResidual = [decimal]0

    foreach ($i in 0..9) {
        $aiRevenue = $driver.OwnedMW[$i]*$driver.RevenuePerOwnedMW[$i] + $driver.PlatformRevenue[$i]
        $revenue = ($aiRevenue + $avrideRevenue[$i] + $tripleTenRevenue[$i])*([decimal]1-$eliminationRate)
        $ebit = $revenue*$driver.EBITMargin[$i]
        $interest = $debt*$driver.InterestRate[$i]
        $pretax = $ebit-$interest
        $tax = if ($pretax -gt 0) { $pretax*$taxRate } else { [decimal]0 }
        $netIncome = $pretax-$tax
        $workingCapitalInvestment = $driver.EndNWC[$i]-$nwc
        $netInvestment = $driver.Capex[$i]-$driver.DA[$i]+$workingCapitalInvestment
        $netBorrowing = $lenderShare*$netInvestment
        $ownerCash = $netIncome+$driver.DA[$i]-$driver.Capex[$i]-$workingCapitalInvestment+$netBorrowing
        $endDebt = $debt+$netBorrowing
        $endInvestedCapital = $investedCapital+$netInvestment
        $presentValue = $ownerCash*$discountFactors[$i]
        $explicitPV += $presentValue

        $residuals = @(
            ($ownerCash-($netIncome-$netInvestment+$netBorrowing))
            ($endDebt-($debt+$netBorrowing))
            ($endInvestedCapital-($investedCapital+$netInvestment))
        )
        foreach ($residual in $residuals) {
            $absolute = [decimal][math]::Abs([double]$residual)
            if ($absolute -gt $maximumIdentityResidual) { $maximumIdentityResidual=$absolute }
        }

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodDates[$i]; Revenue=$revenue; EBIT=$ebit
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$driver.DA[$i]
            Capex=$driver.Capex[$i]; WCInvestment=$workingCapitalInvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; PV=$presentValue; BeginDebt=$debt; EndDebt=$endDebt
            BeginIC=$investedCapital; EndIC=$endInvestedCapital; EndNWC=$driver.EndNWC[$i]
        }
        $debt=$endDebt
        $investedCapital=$endInvestedCapital
        $nwc=$driver.EndNWC[$i]
    }

    $last=$rows[-1]
    $period10NOPAT=$last.EBIT*([decimal]1-$taxRate)
    $period10RONIC=$period10NOPAT/$last.BeginIC
    $terminalRONIC=if ($period10RONIC -gt $r) { $r } else { $period10RONIC }
    if ($terminalRONIC -le 0) { $terminalRONIC=$r }
    $terminalNOPAT=$terminalRONIC*$last.EndIC
    $terminalEBIT=$terminalNOPAT/([decimal]1-$taxRate)
    $terminalNetInvestment=$terminalNOPAT*($driver.G/$terminalRONIC)
    $terminalInterest=$last.EndDebt*$driver.InterestRate[-1]
    $terminalPretax=$terminalEBIT-$terminalInterest
    $terminalTax=if ($terminalPretax -gt 0) { $terminalPretax*$taxRate } else { [decimal]0 }
    $terminalNetIncome=$terminalPretax-$terminalTax
    $terminalBorrowing=$lenderShare*$terminalNetInvestment
    $terminalOwnerCash=$terminalNetIncome-$terminalNetInvestment+$terminalBorrowing
    $terminalValue=$terminalOwnerCash/($r-$driver.G)
    $terminalPV=$terminalValue*$discountFactors[-1]
    $unflooredEquity=$explicitPV+$terminalPV+$excessAssets
    $equity=if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }

    return [pscustomobject]@{
        ID=$driver.ID; Name=$driver.Name; Probability=$driver.Probability
        LenderShare=$lenderShare; Rows=$rows; ExplicitPV=$explicitPV
        TerminalRONIC=$terminalRONIC; TerminalNOPAT=$terminalNOPAT
        TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalPV=$terminalPV
        UnflooredEquity=$unflooredEquity; PerShare=$equity/$shares
        MaximumIdentityResidual=$maximumIdentityResidual
    }
}

# Source-supported capital bridge.
$exchangeFraction=[decimal]400/[decimal]500
$exchangedCarrying=[decimal]504.1*$exchangeFraction + [decimal]498.4*$exchangeFraction
$augustNetDebtProceeds=[decimal]5680.0
$refuteOpeningDebt=[decimal]8499.0-$exchangedCarrying+$augustNetDebtProceeds
$finalOpeningDebt=$latestDebt-$exchangedCarrying+$augustNetDebtProceeds
$finalOpeningInvestedCapital=$latestInvestedCapital+$augustNetDebtProceeds
$postExchangeOriginalPrincipal=[decimal]1000+[decimal]3162.5+[decimal]4337.5-[decimal]800+[decimal]5750

function Review-Set([decimal]$setOpeningDebt,[decimal]$setOpeningIC,[bool]$applyR2) {
    $set=@()
    foreach ($driver in $outcomes) {
        $lenderShare=if ($applyR2 -and $driver.ID -eq 'O3') { $L } else { $driver.LenderShare }
        $set += Review-Outcome $driver $lenderShare $setOpeningDebt $setOpeningIC
    }
    return $set
}

$originalSet=Review-Set $openingDebt $openingInvestedCapital $false
$r1Set=Review-Set $refuteOpeningDebt $finalOpeningInvestedCapital $false
$refuteSet=Review-Set $refuteOpeningDebt $finalOpeningInvestedCapital $true
$finalSet=Review-Set $finalOpeningDebt $finalOpeningInvestedCapital $true

function Review-O5([decimal]$distressOpeningDebt) {
    $discountFactors=Review-DiscountFactors $r
    $p1NI=-[decimal]600-$distressOpeningDebt*[decimal]0.085
    $p1OwnerCash=$p1NI+[decimal]3000-[decimal]10000-[decimal]2500+[decimal]1000
    $p2OpeningDebt=$distressOpeningDebt+[decimal]1000
    $p2NI=-[decimal]700-$p2OpeningDebt*[decimal]0.10
    $p2OwnerCash=$p2NI+[decimal]2500-[decimal]5000-[decimal]3000
    $pv=$p1OwnerCash*$discountFactors[0]+$p2OwnerCash*$discountFactors[1]
    $unfloored=$pv+$excessAssets
    $perShare=if ($unfloored -gt 0) { $unfloored/$shares } else { [decimal]0 }
    return [pscustomobject]@{
        ID='O5'; Name='Financing break'; Probability=[decimal]0.08
        Rows=@(
            [pscustomobject]@{Period=1;EndDate=$periodDates[0];Revenue=[decimal]6000;Interest=$distressOpeningDebt*[decimal]0.085;NetIncome=$p1NI;DA=[decimal]3000;Capex=[decimal]10000;WCInvestment=[decimal]2500;NetBorrowing=[decimal]1000;OwnerCash=$p1OwnerCash},
            [pscustomobject]@{Period=2;EndDate=$periodDates[1];Revenue=[decimal]3500;Interest=$p2OpeningDebt*[decimal]0.10;NetIncome=$p2NI;DA=[decimal]2500;Capex=[decimal]5000;WCInvestment=[decimal]3000;NetBorrowing=[decimal]0;OwnerCash=$p2OwnerCash}
        )
        ExplicitPV=$pv; TerminalPV=[decimal]0; TerminalOwnerCash=[decimal]0
        UnflooredEquity=$unfloored; PerShare=$perShare
    }
}

$originalO5=Review-O5 $openingDebt
$refuteO5=Review-O5 $refuteOpeningDebt
$finalO5=Review-O5 $finalOpeningDebt

function Value-FromSet($set,[string]$id) { return ($set | Where-Object ID -eq $id).PerShare }

$finalOutcomes=@()
foreach ($driver in $outcomes) { $finalOutcomes += $finalSet | Where-Object ID -eq $driver.ID }
$finalOutcomes += $finalO5

$probabilitySum=[decimal]0
$weightedExact=[decimal]0
$weightedRoundedInputs=[decimal]0
foreach ($outcome in $finalOutcomes) {
    $probabilitySum += $outcome.Probability
    $weightedExact += $outcome.Probability*$outcome.PerShare
    $weightedRoundedInputs += $outcome.Probability*[decimal][math]::Round([double]$outcome.PerShare,2,[MidpointRounding]::AwayFromZero)
}
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9) { throw 'Probability sum failed.' }

# Validate the final JSON as it will appear in the report.
$descriptions=@{
    O1='Nebius delivers contracted capacity and builds a material multi-tenant software, inference and partner-financed platform with sustained owner-cash margins.'
    O2='Nebius remains an owned and colocated GPU-infrastructure operator whose accepted long-term commitments are renewed or replaced at positive owner-cash margins.'
    O3='Material site, power, hardware or commissioning delays cause credits, refunds or terminations, but Nebius survives and later recovers.'
    O4='Capacity is largely delivered, but competition, customer power and hardware refresh absorb the economics without causing formal distress.'
    O5='Delivery or renewal failures and capital-market closure prevent Nebius from funding or refinancing obligations, leading to restructuring or liquidation.'
}
$jsonObjects=@()
foreach ($outcome in $finalOutcomes) {
    $jsonObjects += [ordered]@{
        id=[string]$outcome.ID
        name=[string]$outcome.Name
        description=[string]$descriptions[$outcome.ID]
        probability=[decimal]$outcome.Probability
        fair_value=[decimal][math]::Round([double]$outcome.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
$jsonText=$jsonObjects | ConvertTo-Json -Depth 4 -Compress
$parsed=$jsonText | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
$uniqueIDs=@($parsed.id | Sort-Object -Unique)
if ($uniqueIDs.Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
$jsonProbability=[decimal]0
foreach ($item in $parsed) {
    if ($item.id -notmatch '^O[1-5]$') { throw 'JSON ID failed.' }
    if ($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]) { throw 'JSON numeric type failed.' }
    $jsonProbability += [decimal]$item.probability
    $matching=$finalOutcomes | Where-Object ID -eq $item.id
    $rounded=[decimal][math]::Round([double]$matching.PerShare,2,[MidpointRounding]::AwayFromZero)
    if ([decimal]$item.probability -ne $matching.Probability -or [decimal]$item.fair_value -ne $rounded) { throw 'JSON/table match failed.' }
}
if ([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 1e-9) { throw 'JSON probability sum failed.' }

Write-Output ('KNOWN_TEST={0}' -f $known)
Write-Output ('CAPITAL_BRIDGE latestDebt={0:N6}; exchangedCarrying={1:N6}; refuteOpeningDebt={2:N6}; finalOpeningDebt={3:N6}; openingIC={4:N6}; originalPrincipal={5:N6}' -f $latestDebt,$exchangedCarrying,$refuteOpeningDebt,$finalOpeningDebt,$finalOpeningInvestedCapital,$postExchangeOriginalPrincipal)

foreach ($driver in $outcomes) {
    $original=Value-FromSet $originalSet $driver.ID
    $afterR1=Value-FromSet $r1Set $driver.ID
    $afterRefute=Value-FromSet $refuteSet $driver.ID
    $final=Value-FromSet $finalSet $driver.ID
    Write-Output ('VALUE {0}: original={1:N9}; afterR1={2:N9}; afterRefute={3:N9}; final={4:N9}; R1effect={5:N9}; R2effect={6:N9}; V1effect={7:N9}' -f $driver.ID,$original,$afterR1,$afterRefute,$final,($afterR1-$original),($afterRefute-$afterR1),($final-$afterRefute))
}
Write-Output ('VALUE O5: original={0:N9}; afterRefute={1:N9}; final={2:N9}; refuteUnfloored={3:N6}; finalUnfloored={4:N6}' -f $originalO5.PerShare,$refuteO5.PerShare,$finalO5.PerShare,$refuteO5.UnflooredEquity,$finalO5.UnflooredEquity)

$weightedOriginal=[decimal]0
$weightedR1=[decimal]0
$weightedRefute=[decimal]0
foreach ($driver in $outcomes) {
    $weightedOriginal += $driver.Probability*(Value-FromSet $originalSet $driver.ID)
    $weightedR1 += $driver.Probability*(Value-FromSet $r1Set $driver.ID)
    $weightedRefute += $driver.Probability*(Value-FromSet $refuteSet $driver.ID)
}
Write-Output ('WEIGHTED original={0:N9}; afterR1={1:N9}; afterRefute={2:N9}; finalExact={3:N9}; finalRoundedInputs={4:N9}; probability={5:N12}' -f $weightedOriginal,$weightedR1,$weightedRefute,$weightedExact,$weightedRoundedInputs,$probabilitySum)

foreach ($outcome in $finalOutcomes | Where-Object ID -ne 'O5') {
    Write-Output ('SCHEDULE {0}' -f $outcome.ID)
    foreach ($row in $outcome.Rows) {
        Write-Output ('{0}|{1}|rev={2:N3}|ebit={3:N3}|interest={4:N3}|tax={5:N3}|ni={6:N3}|da={7:N3}|capex={8:N3}|wc={9:N3}|borrow={10:N3}|ocf={11:N3}|pv={12:N3}|debt={13:N3}|ic={14:N3}' -f $row.Period,$row.EndDate,$row.Revenue,$row.EBIT,$row.Interest,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PV,$row.EndDebt,$row.EndIC)
    }
    Write-Output ('TERMINAL {0}: ronic={1:P9}|nopat={2:N6}|netInvestment={3:N6}|borrow={4:N6}|ocf={5:N6}|pv={6:N6}|explicitPV={7:N6}|unfloored={8:N6}|perShare={9:N9}|identityResidual={10:N12}' -f $outcome.ID,$outcome.TerminalRONIC,$outcome.TerminalNOPAT,$outcome.TerminalNetInvestment,$outcome.TerminalBorrowing,$outcome.TerminalOwnerCash,$outcome.TerminalPV,$outcome.ExplicitPV,$outcome.UnflooredEquity,$outcome.PerShare,$outcome.MaximumIdentityResidual)
}
Write-Output 'SCHEDULE O5'
foreach ($row in $finalO5.Rows) {
    Write-Output ('{0}|{1}|rev={2:N3}|interest={3:N3}|ni={4:N3}|da={5:N3}|capex={6:N3}|wc={7:N3}|borrow={8:N3}|ocf={9:N3}' -f $row.Period,$row.EndDate,$row.Revenue,$row.Interest,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.NetBorrowing,$row.OwnerCash)
}
Write-Output ('TERMINAL O5: pv={0:N6}|unfloored={1:N6}|perShare={2:N9}' -f $finalO5.ExplicitPV,$finalO5.UnflooredEquity,$finalO5.PerShare)
Write-Output ('JSON_VALID count={0}; uniqueIDs={1}; probability={2:N12}; numeric=1; tableMatch=1' -f $parsed.Count,$uniqueIDs.Count,$jsonProbability)
Write-Output ('JSON={0}' -f $jsonText)
