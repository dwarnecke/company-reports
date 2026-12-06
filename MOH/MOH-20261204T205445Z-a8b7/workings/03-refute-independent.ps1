param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USDm except per-share and annual unit premiums. Import only the declared
# forecast assumptions, with all algebra and opening balances rebuilt below.
$modelText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$drivers = @{}
foreach ($id in 'A','B','C','D') {
    $match = [regex]::Match($modelText, "(?ms)^    " + $id + " = @'\r?\n(?<payload>.*?)\r?\n'@")
    if (-not $match.Success) { throw "Missing driver rows for $id" }
    $drivers[$id] = $match.Groups['payload'].Value -split '\r?\n'
}
$valuationDate = [datetime]'2026-12-04'
$lastReport = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$assetsCash = [decimal]4479 + 4100 + 345
$excess = [decimal]608 - 500
$fixed = [decimal]324
$intangibles = [decimal]2073
$miscAssets = [decimal]267 + 129
$openingClaim = [decimal]4988
$openingRec = [decimal]3359
$openingPrepaid = [decimal]576
$openingGov = [decimal]1141
$openingAP = [decimal]1183 - 25
$openingDeferred = [decimal]82
$otherOpLiability = [decimal]153
$oldDebt = [decimal]3771 + 179 + 25
$oldEquity = [decimal]4155
$keepAtParent = [decimal]500
$fundingShare = $oldDebt/($oldDebt+$oldEquity-$excess)
$shares = [decimal]'52.2'+[decimal]'0.3'
$rate = [decimal]'0.0508'+[decimal]'0.0462'
$g = [decimal]'0.0325'
$normalTax = [decimal]'0.25'
$federalTax = [decimal]'0.21'
$insuranceShare = [decimal]'0.75'
$taxUseLimit = $insuranceShare + (1-$insuranceShare)*[decimal]'0.8'
$stateBenefit = [decimal]122*[decimal]'0.03'
$ttmPrem = [decimal]43052+30873-32337
$ttmMedical = [decimal]39488+(30873-2444)-(32337-2985)
$serviceMargin = [decimal]'0.1'
$q4 = [decimal[]](8950,1610,567,'0.9305','0.945','0.960',23,540,100,720,30,10,27,10,53,'0.28')
$q4Claim = $q4[0]*$q4[3]+$q4[1]*$q4[4]+$q4[2]*$q4[5]
$q4Ebit = $q4[0]+$q4[1]+$q4[2]-$q4Claim+$q4[6]*$serviceMargin+$q4[8]-$q4[9]-$q4[10]-$q4[11]-$q4[13]
$q4Net = ($q4Ebit-$q4[14])*(1-$q4[15])
$quarterLength = [decimal]($yearEnd-$lastReport).Days
$remainingDays = [decimal]($yearEnd-$valuationDate).Days
$yearLength = [decimal]($valuationDate.AddYears(1)-$valuationDate).Days
$remainingQ4 = $remainingDays/$quarterLength
$calendarPart = ($yearLength-$remainingDays)/$yearLength
$elapsed = [decimal]($valuationDate-$lastReport).Days/$quarterLength
$openingCash = $assetsCash-$excess+($q4Net+$q4[10]+$q4[11]-$q4[12])*$elapsed
$openingFixed = $fixed+($q4[12]-$q4[10])*$elapsed
$openingIntangible = $intangibles-$q4[11]*$elapsed
$openingEquity = $oldEquity-$excess+$q4Net*$elapsed
$openingWC = $openingCash+$openingRec+$openingPrepaid-$openingClaim-$openingGov-$openingAP-$openingDeferred
$planCashBuffer = $assetsCash-$excess-$keepAtParent-$openingClaim
$propertyDep = [decimal[]]('0.00250','0.00235','0.00226','0.00223','0.00221','0.00220','0.00220','0.00220','0.00220','0.00220')
$amort = [decimal[]](42,38,36,34,32,30,29,28,27,26)
$yieldSchedule = [decimal[]]('0.045','0.044','0.043','0.042','0.041','0.0405','0.040','0.040','0.040','0.040')
$shock = [decimal[]](0,0,0,0,0,0,'0.4',1,'0.289',0)
$probs = [ordered]@{ A=[decimal]'0.50'; B=[decimal]'0.20'; C=[decimal]'0.20'; D=[decimal]'0.08'; E=[decimal]'0.02' }
$names = @{ A='Rate Repair'; B='Award Expansion'; C='Funding Squeeze'; D='Contract Displacement'; E='Parent Restructuring' }
$research5 = [decimal[]]('53.67','65.04','42.51','38.03')
$research10 = [decimal[]]('71.92','94.64','50.30','44.68')

function Check ([decimal]$Left,[decimal]$Right,[string]$Label) {
    if ([math]::Abs($Left-$Right) -gt [decimal]'0.000001') { throw "$Label failed: $Left vs $Right" }
}
Check ([decimal]121/([decimal]'1.1'*[decimal]'1.1')) 100 'Known end-of-year discount'
Check ($openingWC+$openingFixed+$openingIntangible+$miscAssets-$otherOpLiability) ($oldDebt+$openingEquity) 'Opening balance'

function Evaluate ([string]$ID,[decimal]$Discount,[bool]$UseCarryback,[bool]$Borrow,[bool]$Freeze) {
    if ($ID -eq 'E') {
        $assets = $assetsCash+$openingRec*[decimal]'0.90'+$openingPrepaid*[decimal]'0.35'+
            $fixed*[decimal]'0.35'+[decimal]129*[decimal]'0.40'+250
        $opClaims = $openingClaim+$openingGov+$openingAP+$openingDeferred+$otherOpLiability
        $residual = $assets-$opClaims-(3800+179+25)-1400
        $raw = $residual/(1+$Discount)/(1+$Discount)/$shares
        return [pscustomobject]@{ ID=$ID; Value=[math]::Max([decimal]0,$raw); Raw=$raw }
    }

    $capitalDebt = $oldDebt
    $capitalEquity = $openingEquity
    $cashPortfolio = $openingCash
    $property = $openingFixed
    $intangible = $openingIntangible
    $previousWC = $openingWC
    $debtRatio = [decimal]0
    if ($Borrow) { $debtRatio = $fundingShare }
    $incomeLossCarry = [decimal]0
    $stateRemaining = $stateBenefit
    $paidTaxBase = [decimal[]]::new(10)
    $refundDue = [decimal]0
    $df = [decimal]1
    $annualPV = [decimal]0
    $schedule = foreach ($i in 0..9) {
        $year = $i+1
        $a = [decimal[]]($drivers[$ID][$i].Trim() -split '\s+')
        $medic = $a[0]*$a[1]
        $medicare = $a[2]*$a[3]
        $aca = $a[4]*$a[5]
        $premiums = $medic+$medicare+$aca
        $medical = ($medic*$a[7]+$medicare*$a[8]+$aca*$a[9])/100
        $other = $a[6]
        $admin = $premiums*$a[10]/100
        $cashCapex = $premiums*$a[11]/100
        $acquired = $a[12]
        $debtCost = $a[13]/100
        $pda = $premiums*$propertyDep[$i]
        $ida = $amort[$i]
        $misc = $premiums*[decimal]'0.0005'
        $matchedTax = $medic*[decimal]'0.061'
        $interestIncome = $cashPortfolio*$yieldSchedule[$i]
        $interest = $capitalDebt*$debtCost
        if ($year -eq 1) {
            $premiums = $premiums*$calendarPart + ($q4[0]+$q4[1]+$q4[2])*$remainingQ4
            $medical = $medical*$calendarPart + $q4Claim*$remainingQ4
            $other = $other*$calendarPart + $q4[6]*$remainingQ4
            $matchedTax = $matchedTax*$calendarPart + $q4[7]*$remainingQ4
            $interestIncome = $interestIncome*$calendarPart + $q4[8]*$remainingQ4
            $admin = $admin*$calendarPart + $q4[9]*$remainingQ4
            $pda = $pda*$calendarPart + $q4[10]*$remainingQ4
            $ida = $ida*$calendarPart + $q4[11]*$remainingQ4
            $cashCapex = $cashCapex*$calendarPart + $q4[12]*$remainingQ4
            $misc = $misc*$calendarPart + $q4[13]*$remainingQ4
            $interest = $interest*$calendarPart + $q4[14]*$remainingQ4
        }
        $revenue = $premiums+$other+$matchedTax+$interestIncome
        $shockCost = $shock[$i]*[decimal]'0.045'*$revenue
        $medical += $shockCost
        $ebit = $premiums-$medical+$other*$serviceMargin+$interestIncome-$admin-$pda-$ida-$misc
        $scale = $premiums/$ttmPrem
        $claim = $openingClaim*$medical/$ttmMedical
        $cashPortfolio = $claim+$keepAtParent+$planCashBuffer*$scale
        $receiv = $openingRec*$scale
        $prepaid = $openingPrepaid*$scale
        $stateAP = $openingGov*$scale
        $ap = $openingAP*$scale
        $deferred = $openingDeferred*$scale
        $wc = $cashPortfolio+$receiv+$prepaid-$claim-$stateAP-$ap-$deferred
        if ($year -eq 6) {
            $preFade = @(($cashCapex/$premiums),($pda/$premiums),($ida/$premiums),($ebit/$revenue),($wc/$premiums))
        }
        if ($Freeze -and $year -gt 6) {
            $cashCapex = $premiums*$preFade[0]
            $pda = $premiums*$preFade[1]
            $ida = $premiums*$preFade[2]
            $ebit = $revenue*$preFade[3]-$shockCost
            $cashPortfolio += $premiums*$preFade[4]-$wc
            $wc = $premiums*$preFade[4]
        }
        $wcInvestment = $wc-$previousWC
        $pretax = $ebit-$interest
        $annualTaxRate = $normalTax
        if ($year -eq 1) { $annualTaxRate += [decimal]'0.03' }
        if ($year -eq 2) { $annualTaxRate += [decimal]'0.01' }
        $tax = [math]::Max([decimal]0,$pretax)*$annualTaxRate
        $refundPaid = $refundDue
        $refundDue = [decimal]0
        $carrybackUsed = [decimal]0
        if ($pretax -lt 0) {
            $loss = -$pretax
            if ($UseCarryback -and $i -gt 0) {
                $qualified = $loss*$insuranceShare
                for ($lookback=[math]::Max(0,$i-2); $lookback -lt $i; $lookback++) {
                    $use = [math]::Min($paidTaxBase[$lookback],$qualified)
                    $paidTaxBase[$lookback] -= $use
                    $qualified -= $use
                    $carrybackUsed += $use
                }
                $refundDue = $carrybackUsed*$federalTax
            }
            $incomeLossCarry += $loss-$carrybackUsed
        } else {
            $offset = [math]::Min($incomeLossCarry,$pretax*$taxUseLimit)
            $incomeLossCarry -= $offset
            $tax -= $offset*$federalTax
            $paidTaxBase[$i] = ($pretax-$offset)*$insuranceShare
        }
        if ($year -le 2 -and $tax -gt 0) {
            $stateUse = [math]::Min($tax,$stateRemaining/(3-$year))
            $tax -= $stateUse
            $stateRemaining -= $stateUse
        }
        $tax -= $refundPaid
        $net = $pretax-$tax
        $da = $pda+$ida
        $netAdd = $cashCapex-$da+$wcInvestment+$acquired
        $borrowing = $netAdd*$debtRatio
        $ownerCF = $net-$netAdd+$borrowing
        $df *= 1/(1+$Discount)
        $pv = $ownerCF*$df
        $annualPV += $pv
        $property += $cashCapex-$pda
        $intangible += $acquired-$ida
        $capitalDebt += $borrowing
        $capitalEquity += $net-$ownerCF
        $assets = $cashPortfolio+$receiv+$prepaid+$property+$intangible+$miscAssets
        $claims = $claim+$stateAP+$ap+$deferred+$otherOpLiability+$capitalDebt
        Check $assets ($claims+$capitalEquity) "$ID year $year balance"
        $previousWC = $wc
        [pscustomobject]@{ ID=$ID; Period=$year; Revenue=$revenue; Premium=$premiums; EBIT=$ebit; Interest=$interest
            Tax=$tax; NI=$net; WC=$wc; WCInvestment=$wcInvestment; DA=$da; Capex=$cashCapex
            Borrowing=$borrowing; OCF=$ownerCF; PV=$pv; DF=$df; Debt=$capitalDebt; Equity=$capitalEquity
            CarrybackBase=$carrybackUsed; Refund=$refundPaid; LossForward=$incomeLossCarry }
    }

    $end = $schedule[9]
    $terminalEbit = $end.EBIT*(1+$g)
    $terminalPretax = $terminalEbit-$capitalDebt*$debtCost
    $terminalIncome = $terminalPretax-[math]::Max([decimal]0,$terminalPretax)*$normalTax
    $terminalNOPAT = $terminalEbit*(1-$normalTax)
    $terminalInvestment = $g/$Discount*$terminalNOPAT
    $terminalCash = $terminalIncome-$terminalInvestment*(1-$debtRatio)
    $terminalPV = $terminalCash/($Discount-$g)*$df

    $additionalPV = $refundDue*$df/(1+$Discount)
    $futureTaxBase = $terminalPretax
    $taxDF = $df
    while ($incomeLossCarry -gt 0 -and $futureTaxBase -gt 0) {
        $taxDF /= 1+$Discount
        $use = [math]::Min($incomeLossCarry,$futureTaxBase*$taxUseLimit)
        $additionalPV += $taxDF*$use*$federalTax
        $incomeLossCarry -= $use
        $futureTaxBase *= 1+$g
    }
    $raw = ($annualPV+$terminalPV+$additionalPV+$excess)/$shares
    return [pscustomobject]@{ ID=$ID; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Schedule=$schedule
        AnnualPV=$annualPV; TerminalPV=$terminalPV; TaxPV=$additionalPV; EndIncome=$terminalIncome
        NOPAT=$terminalNOPAT; TerminalInvestment=$terminalInvestment; TerminalCash=$terminalCash
        P5=$schedule[4].Revenue; P10=$end.Revenue }
}

$original = @{}
$corrected = @{}
$compare = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$compareSens = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$ix = 0
$workings = foreach ($id in $probs.Keys) {
    $old = Evaluate $id $rate $false $true $false
    $new = Evaluate $id $rate $true $true $false
    $original[$id] = $old
    $corrected[$id] = $new
    $previous = $compare | Where-Object ID -eq $id
    Check $old.Raw ([decimal]$previous.Raw) "$id prior unfloored value"
    $previousFade = $compareSens | Where-Object ID -eq $id
    Check (Evaluate $id $rate $false $true $true).Value ([decimal]$previousFade.Freeze) "$id prior fade test"
    $gap5 = $null
    $gap10 = $null
    if ($id -ne 'E') {
        $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
        foreach ($i in 0..9) {
            foreach ($col in 'Revenue','Premium','EBIT','Interest','Tax','NI','WC','WCInvestment','DA','Capex','PV','Debt','Equity') {
                Check $old.Schedule[$i].$col ([decimal]$rows[$i].$col) "$id period $($i+1) $col"
            }
            Check $old.Schedule[$i].OCF ([decimal]$rows[$i].OwnerCash) "$id period $($i+1) OCF"
            Check $old.Schedule[$i].Borrowing ([decimal]$rows[$i].NetBorrowing) "$id period $($i+1) net borrowing"
        }
        Check $new.TerminalInvestment ($g/$rate*$new.NOPAT) "$id terminal investment"
        $gap5 = $new.P5/1000/$research5[$ix]-1
        $gap10 = $new.P10/1000/$research10[$ix]-1
    }
    $ix++
    [pscustomobject]@{ ID=$id; Modeled=[decimal]$previous.Value; Rebuilt=$old.Value; Corrected=$new.Value
        Raw=$new.Raw; P5=$new.P5; P10=$new.P10; Gap5=$gap5; Gap10=$gap10; NOPAT=$new.NOPAT
        EndIncome=$new.EndIncome; NetInvestment=$new.TerminalInvestment; TerminalCash=$new.TerminalCash
        AnnualPV=$new.AnnualPV; TerminalPV=$new.TerminalPV; FiniteTaxPV=$new.TaxPV }
}
$changes = foreach ($id in 'A','B','C','D') {
    foreach ($i in 0..9) {
        $a = $original[$id].Schedule[$i]
        $b = $corrected[$id].Schedule[$i]
        if ($a.Tax -ne $b.Tax -or $b.CarrybackBase -gt 0 -or $a.LossForward -ne $b.LossForward) {
            [pscustomobject]@{ ID=$id; Period=$b.Period; CarrybackUsed=$b.CarrybackBase; Refund=$b.Refund
                OldTax=$a.Tax; NewTax=$b.Tax; NI=$b.NI; OCF=$b.OCF; PV=$b.PV; LossForward=$b.LossForward
                Equity=$b.Equity }
        }
    }
}
$sensitivity = foreach ($id in $probs.Keys) {
    [pscustomobject]@{ ID=$id; Minus100=(Evaluate $id ($rate-[decimal]'0.01') $true $true $false).Value
        Plus100=(Evaluate $id ($rate+[decimal]'0.01') $true $true $false).Value
        NoBorrow=(Evaluate $id $rate $true $false $false).Value; Freeze=(Evaluate $id $rate $true $true $true).Value }
}
$weightedModel = [decimal]0
$weightedFinal = [decimal]0
$weightedPrint = [decimal]0
$probSum = [decimal]0
$final = foreach ($id in $probs.Keys) {
    $probSum += $probs[$id]
    $weightedModel += $probs[$id]*$original[$id].Value
    $weightedFinal += $probs[$id]*$corrected[$id].Value
    $asPrinted = [decimal]::Round($corrected[$id].Value,2)
    $weightedPrint += $probs[$id]*$asPrinted
    [ordered]@{ name=$names[$id]; probability=$probs[$id]; fair_value=$asPrinted }
}
Check $probSum 1 'Probability sum'
Check ([decimal]::Round($weightedFinal,2)) ([decimal]::Round($weightedPrint,2)) 'Rounded weighted value'
'r {0:P4}; Q4 EBIT {1:N3}; Q4 NI {2:N3}; opening operating portfolio {3:N3}; L {4:P6}' -f (
    $rate,$q4Ebit,$q4Net,$openingCash,$fundingShare)
'Weighted model {0:N7}; corrected {1:N7}; print {2:N7}; effect {3:N7}' -f (
    $weightedModel,$weightedFinal,$weightedPrint,($weightedFinal-$weightedModel))
$workings | Format-Table -AutoSize
$changes | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
if ($WriteSchedules) {
    foreach ($id in 'A','B','C','D') {
        $corrected[$id].Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
    }
    $workings | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-workings.csv')
    $changes | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-tax-changes.csv')
    $sensitivity | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $final | ConvertTo-Json -Depth 3 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-check.json') -Encoding UTF8
}
