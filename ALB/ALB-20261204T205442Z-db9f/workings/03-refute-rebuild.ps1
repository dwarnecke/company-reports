param([switch]$WriteFiles, [decimal]$TerminalReturn = [decimal]'.12')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Inputs only, transcribed from the model's operating-driver definitions and SEC historical balances.
# No calls to 02-model-dcf.ps1 and no generated schedule is read until validation after the rebuild.
$close = [datetime]'2026-12-04'
$rate = [decimal]'.0508' + [decimal]'.0462'
$growth = [decimal]'.03'
$return = $TerminalReturn
$shares = [decimal]'137.816'
$debt0 = [decimal]'1881.352'
$bookEquity = [decimal]'10820.029'
$sepCash = [decimal]'1845.999'
$sepPPE = [decimal]'8383.981'
$sepIntangibles = [decimal]'198.105'
$affiliateBook = [decimal]'1023.600'
$publicSecurity = [decimal]'22.209'
$privateSecurity = [decimal]'4.564'
$keptCash = [decimal]850
$ordinaryQuarterCapex = [decimal]325 - [decimal]'250.781'
$ordinaryQuarterDep = [decimal]188
$quarterCFO = [decimal]320
$quarterDistributions = [decimal]'48.384' + [decimal]'41.683'
$septNWC = [decimal]'606.375' + [decimal]'145.065' + [decimal]'1392.595' + [decimal]'242.729' -
           [decimal]'684.046' - [decimal]'330.110' - ([decimal]'530.903' - [decimal]'96.373') - [decimal]'371.275'
$daysPrior = ($close - [datetime]'2026-09-30').Days
$daysRemaining = ([datetime]'2026-12-31' - $close).Days
$qPast = [decimal]$daysPrior / ($daysPrior + $daysRemaining)
$qRemain = 1 - $qPast
$calendarWeight = [decimal]($close.AddYears(1) - [datetime]'2026-12-31').Days / 365
$cashOnDate = $sepCash + ($quarterCFO - $ordinaryQuarterCapex) * $qPast - $quarterDistributions
$assetOnDate = $sepPPE + $sepIntangibles + ($ordinaryQuarterCapex - $ordinaryQuarterDep) * $qPast
# Driver order: volume, $/kg, brine, salts fraction, Talison kt, bromine units,
# lithium-specialty units, PCS units, specialties price index, expansion capex, replacement capex.
$drivers = @{
 A = @'
238 19.30 62 .82 110 103 103 101 1.010 140 0
247 12.20 62 .82 115 104 104 102 1.000 205 0
262 6.75 64 .81 120 103 105 100 .990 70 0
285 12.70 66 .83 126 107 110 103 1.000 250 0
315 16.00 69 .85 131 112 115 106 1.010 380 0
343 17.50 71 .86 135 116 121 109 1.030 315 0
365 17.70 73 .86 139 120 126 111 1.050 280 0
382 17.70 75 .87 142 125 132 113 1.060 190 80
394 17.00 76 .87 144 129 137 115 1.060 135 145
400 17.00 77 .87 146 132 140 116 1.065 105 205
'@
 B = @'
238 19.30 62 .82 110 103 103 101 1.010 140 0
251 12.30 63 .83 116 104 104 102 1.000 440 0
262 6.75 65 .81 121 103 105 100 .990 580 0
316 13.40 77 .84 129 107 110 103 1.000 850 0
390 17.00 89 .88 136 112 115 106 1.010 1100 0
435 18.00 100 .90 143 118 122 110 1.030 990 0
490 18.80 112 .91 150 123 129 113 1.050 780 0
515 18.80 124 .92 156 128 137 116 1.060 570 100
530 18.25 128 .92 161 132 143 119 1.065 385 210
540 18.00 130 .92 164 135 147 120 1.070 242 340
'@
 C = @'
238 19.30 62 .82 110 103 103 101 1.010 140 0
248 11.80 63 .81 114 103 102 101 1.000 117 0
262 6.75 65 .80 118 102 101 99 .980 40 0
259 10.40 68 .81 120 104 103 100 .990 98 0
260 12.50 68 .81 122 108 106 103 1.000 118 0
263 13.30 69 .82 124 111 108 104 1.010 106 0
269 13.50 70 .82 127 115 110 106 1.025 132 0
278 13.50 71 .83 130 119 113 107 1.040 114 0
285 13.05 72 .83 132 121 116 108 1.050 98 0
290 13.00 72 .83 134 124 118 109 1.055 80 0
'@
 D = @'
211 19.00 34 .79 110 103 103 101 1.010 145 0
221 12.00 19 .77 115 104 104 102 1.000 201 0
232 6.65 10 .76 120 103 104 100 .990 170 0
240 11.80 9 .77 128 107 108 103 1.000 385 0
255 15.00 9 .78 132 111 112 105 1.010 455 0
281 16.20 9 .79 137 115 117 108 1.030 425 0
300 16.90 9 .79 140 119 122 110 1.050 360 0
320 16.75 9 .80 143 123 127 112 1.060 280 30
330 16.20 9 .80 145 126 132 114 1.060 210 65
340 16.00 9 .80 147 129 135 115 1.060 160 80
'@
}
$prob = [ordered]@{ A = [decimal]'.60'; B = [decimal]'.20'; C = [decimal]'.10'; D = [decimal]'.07'; E = [decimal]'.03' }
$label = @{ A='Brownfield Growth'; B='Contracted Expansion'; C='Sodium Substitution'; D='Chile Curtailment'; E='Financial Restructuring' }

function Positive([decimal]$Amount) {
    if ($Amount -gt 0) { return $Amount }
    return [decimal]0
}

function Commission([decimal]$Price) {
    # Hinge representation of the marginal rate increases in CORFO's fee table.
    return [decimal]'.068' * $Price + [decimal]'.012' * (Positive ($Price-4)) +
        [decimal]'.02' * (Positive ($Price-5)) + [decimal]'.07' * (Positive ($Price-6)) +
        [decimal]'.08' * (Positive ($Price-7)) + [decimal]'.15' * (Positive ($Price-10))
}

function Rebuild([string]$ID, [int]$Stage, [decimal]$Discount, [bool]$ZeroBorrow, [bool]$FreezeRatios) {
    # Stage 0 reproduces the published drivers. Stage 1 adds new confirmed inputs.
    $outsideInvestments = $publicSecurity
    if ($Stage -ge 1) { $outsideInvestments += $privateSecurity }
    $excess = $cashOnDate - $keptCash + $outsideInvestments
    $openingIC = $debt0 + $bookEquity - ($sepCash - $keptCash + $outsideInvestments)
    $debtFunding = $debt0 / $openingIC
    if ($ZeroBorrow) { $debtFunding = [decimal]0 }

    if ($ID -eq 'E') {
        $proceeds = $sepPPE * [decimal]'.24' + [decimal]'970.6' * [decimal]'.62' + 53 * [decimal]'.25' + 255 + 220
        $claims = $debt0 + 1200 + 480 + 225 + 160
        $discountForEvent = [decimal]1
        foreach ($period in 1..4) { $discountForEvent /= 1 + $Discount }
        $unfloored = ($proceeds - $claims) * $discountForEvent / $shares
        return [pscustomobject]@{ ID=$ID; Value=(Positive $unfloored); Raw=$unfloored; Proceeds=$proceeds; Claims=$claims }
    }

    $prevPrice = [decimal]'16.50'
    $productive = $assetOnDate
    $stakes = $affiliateBook + 25
    $otherCapital = $openingIC - $septNWC - ($sepPPE + $sepIntangibles) - $affiliateBook
    $working = $septNWC - 35
    $debt = $debt0
    $equity = $productive + $stakes + $otherCapital + $working - $debt
    $advance = [decimal]'371.275' - [decimal]'21.9' * $qPast - [decimal]'.014' * ([decimal]'4725.141' + [decimal]'1334.5')
    if ($Stage -ge 2) {
        # FY2025 Note 14 states zero releases through December 2025, and Q3 2026 Note 7 reports $65.6m released through September.
        $advance = [decimal]350 - [decimal]'65.6' - [decimal]'21.9' * $qPast
    }
    $prevCostOfSales = [decimal]4550
    $taxLoss = [decimal]0
    $pvYears = [decimal]0
    $scale = [decimal]1
    $growthDiscount = [decimal]1
    $taxLadder = @([decimal]'.27',[decimal]'.255',[decimal]'.24',[decimal]'.23')
    $rows = @()
    $sixRatios = @()
    $j = 0

    foreach ($driver in ($drivers[$ID] -split '\r?\n')) {
        if (-not $driver.Trim()) { continue }
        $j++
        $v,$p,$brine,$salt,$talisonKt,$bromineIndex,$specIndex,$pcsIndex,$sPrice,$expand,$renew = @($driver.Trim() -split ' ' | ForEach-Object { [decimal]$_ })
        $scale *= [decimal]'1.02'
        $mixPrice = $p * $scale
        $saltPrice = $mixPrice / ([decimal]'.68' + [decimal]'.32' * $salt)
        $es = $v * $mixPrice
        $royalty = (Positive ($brine - 24)) * (Commission $saltPrice)
        $fed = $p
        if ($j -gt 1) { $fed += [decimal]'.18' * ($prevPrice - $p) }
        $hard = [decimal]'7.55' - [decimal]'.70' * ($j - 1) / 9 + [decimal]'1.8' * ($salt - [decimal]'.82')
        $esCost = $royalty + $scale * (120 + [decimal]'.12' * $v + [decimal]'5.65' * $brine +
                  ($v - $brine) * ($hard + [decimal]'.36' * $fed))
        $bromine = 12 * $bromineIndex
        $specLi = 3 * $specIndex
        $specialty = ($bromine + $specLi) * $scale * $sPrice
        $specCost = ([decimal]'.61' * $bromine + [decimal]'.69' * $specLi + 56) * $scale
        $pcs = [decimal]'1.82' * $pcsIndex * (1 + [decimal]'.004' * ($j - 1)) * $scale
        $pcsCost = $pcs * [decimal]'.76'
        $totalCost = $esCost + $specCost + $pcsCost
        $rev = $es + $specialty + $pcs
        $overhead = (392 + [decimal]'.185' * $v) * $scale + [decimal]'.014' * $specialty
        # 392 = Energy 105 + Specialties 86 + PCS 17 + corporate 115 + SBC 35 + R&D 34.
        $talison = ((($p * [decimal]'.8' + $prevPrice * [decimal]'.2') * [decimal]'.67') - [decimal]'4.50') *
                   $talisonKt * $scale * [decimal]'.70'
        $jvNI = $talison + 6 * $scale
        $jvCash = if ($j -le 5) { (Positive $talison) * [decimal]'.72' } else { (Positive $talison) * [decimal]'.8' + 4 * $scale }
        $capex = (280 + [decimal]'.57' * $v + $renew + $expand) * $scale
        $depreciation = $productive * [decimal]'.0645'
        $chileEBIT = $brine * ($saltPrice - [decimal]'8.15' * $scale) - $royalty
        $pricingVolume = $v
        $discrete = if ($j -eq 1) { [decimal]55 } else { [decimal]0 }
        if ($ID -eq 'D' -and $j -le 4) { $discrete += 55 * $scale }
        if ($j -eq 1) {
            $es = $es * $calendarWeight + [decimal]'907.5' * $qRemain
            $specialty = $specialty * $calendarWeight + 380 * $qRemain
            $pcs = $pcs * $calendarWeight + 47 * $qRemain
            $rev = $es + $specialty + $pcs
            $totalCost = $totalCost * $calendarWeight + 1048 * $qRemain
            $overhead = $overhead * $calendarWeight + 121 * $qRemain
            $jvNI = $jvNI * $calendarWeight + 110 * $qRemain
            $jvCash = $jvCash * $calendarWeight + 75 * $qRemain
            $chileEBIT = $chileEBIT * $calendarWeight + 92 * $qRemain
            $capex = $capex * $calendarWeight + $ordinaryQuarterCapex * $qRemain
            $depreciation = $depreciation * $calendarWeight + $ordinaryQuarterDep * $qRemain
            $discrete = $discrete * $calendarWeight + 15 * $qRemain
            $pricingVolume = $v * $calendarWeight + 55 * $qRemain
        }
        $operatingProfit = $rev - $totalCost - $overhead - $depreciation
        $advance = Positive ($advance - [decimal]'87.5')
        $newWorking = [decimal]'.076' * $rev + ([decimal]109 * ([decimal]'.70' * $totalCost + [decimal]'.30' * $prevCostOfSales) - 82 * $totalCost) / 365 - $advance
        if ($j -eq 7) { $sixRatios = @(($operatingProfit/$rev), ($depreciation/$rev), ($capex/$rev), ($newWorking/$rev)) }
        if ($FreezeRatios -and $j -gt 7) {
            $operatingProfit,$depreciation,$capex,$newWorking = @($sixRatios | ForEach-Object { $rev * $_ })
        }
        $int = $debt * [decimal]'.056'
        $chileTaxable = Positive $chileEBIT
        $otherTaxable = $operatingProfit - $int - $chileTaxable
        $allowedLoss = [decimal]0
        if ($otherTaxable -lt 0) { $taxLoss -= $otherTaxable * [decimal]'.30' }
        if ($otherTaxable -gt 0) {
            $allowedLoss = [math]::Min($taxLoss, [decimal]'.45' * $otherTaxable)
            $taxLoss -= $allowedLoss
        }
        $thisChileRate = $taxLadder[[math]::Min($j-1,3)] * (1-$calendarWeight) + $taxLadder[[math]::Min($j,3)] * $calendarWeight
        $tax = $thisChileRate * $chileTaxable + [decimal]'.25' * ((Positive $otherTaxable) - $allowedLoss)
        if ($j -eq 1) { $tax = Positive ($tax - 20) }
        $minority = $specialty * [decimal]'.038'
        $pref = if ($j -eq 1) { [decimal]'41.683' } else { [decimal]0 }
        $ni = $operatingProfit - $int - $tax + $jvNI - $minority - $pref
        $changeWorking = $newWorking - $working
        $netJVInvestment = $jvNI - $jvCash
        $investment = ($capex - $depreciation) + $changeWorking + $netJVInvestment
        $borrowing = $debtFunding * $investment
        $owner = $ni + $depreciation - $capex - $changeWorking - $netJVInvestment + $borrowing - $discrete
        $growthDiscount /= 1 + $Discount
        $pvYears += $owner * $growthDiscount
        $debt += $borrowing
        $productive += $capex - $depreciation
        $stakes += $netJVInvestment
        $equity += $ni - $discrete - $owner
        $working = $newWorking
        $identity = $productive + $stakes + $otherCapital + $working - $equity - $debt
        if ([math]::Abs($identity) -gt [decimal]'0.000000001') { throw "balance failure $ID $j" }
        $rows += [pscustomobject]@{
            P=$j; Volume=$pricingVolume; RealPrice=$es/$pricingVolume/$scale; Brine=$brine; RealSales=$rev/$scale; Revenue=$rev
            EnergySales=$es; SpecSales=$specialty; PCSSales=$pcs; EBIT=$operatingProfit
            Interest=$int; CashTax=$tax; AffiliateNet=$jvNI; Minority=$minority; Preferred=$pref; NI=$ni; DA=$depreciation
            Capex=$capex; WCInvest=$changeWorking; Retention=$netJVInvestment; Borrowing=$borrowing; Discrete=$discrete
            OwnerCash=$owner; PV=$owner*$growthDiscount; WC=$working; Productive=$productive; Stakes=$stakes
            Other=$otherCapital; Debt=$debt; Equity=$equity; Check=$identity
        }
        $prevPrice = $p
        $prevCostOfSales = $totalCost
    }
    $end = $rows[-1]
    $z = 1 + $growth
    $operatingTax = [decimal]'.23' * $chileTaxable * $z + [decimal]'.25' * (Positive (($end.EBIT-$chileTaxable)*$z))
    $termInterest = $debt * [decimal]'.056'
    $cashTax = [decimal]'.23' * $chileTaxable * $z + [decimal]'.25' * (Positive (($end.EBIT-$chileTaxable)*$z-$termInterest))
    $termNOPAT = ($end.EBIT + $end.AffiliateNet - $end.Minority) * $z - $operatingTax
    $termNI = ($end.EBIT + $end.AffiliateNet - $end.Minority) * $z - $cashTax - $termInterest
    $termReinvestment = $termNOPAT * $growth / $return
    $termOwner = $termNI - $termReinvestment * (1 - $debtFunding)
    $terminalPV = $termOwner * $growthDiscount / ($Discount - $growth)
    $raw = ($pvYears + $terminalPV + $excess) / $shares
    return [pscustomobject]@{
        ID=$ID; Value=(Positive $raw); Raw=$raw; PVExplicit=$pvYears; PVTerminal=$terminalPV; TotalExcess=$excess; L=$debtFunding
        TermNOPAT=$termNOPAT; TermInvest=$termReinvestment; TermNI=$termNI; TermOwner=$termOwner; TermInterest=$termInterest
        TermTV=$termOwner / ($Discount - $growth); Rows=$rows
    }
}

if (([decimal]'.1' + [decimal]'.2') -ne [decimal]'.3') { throw 'Decimal check failed' }
$root = $PSScriptRoot
$sourceDir = Join-Path $root '02-model-schedules'
$stages = 0..2
$results = foreach ($stage in $stages) {
    foreach ($id in $prob.Keys) {
        $trial = Rebuild $id $stage $rate $false $false
        if ($stage -eq 0 -and $id -ne 'E') {
            $prior = Import-Csv (Join-Path $sourceDir ($id+'-annual.csv'))
            for ($i=0; $i -lt 10; $i++) {
                $new = $trial.Rows[$i]
                $old = $prior[$i]
                $fields = @{ Revenue='Revenue'; EBIT='EBIT'; CashTax='CashTax'; NI='NetIncomeToCommon'; OwnerCash='CashFlow'; Debt='ClosingDebt';
                    WC='WC'; Equity='BookEquity'; Productive='ProductiveAssets'; Stakes='OperatingStakes'; Other='OtherNet'; PV='PV' }
                foreach ($metric in $fields.Keys) {
                    if ([math]::Abs([decimal]$old.($fields[$metric]) - [decimal]$new.$metric) -gt [decimal]'0.000000001') {
                        throw ("Reconciliation failed {0} P{1} {2}: old {3} new {4}" -f $id,($i+1),$metric,$old.($fields[$metric]),$new.$metric)
                    }
                }
            }
        }
        [pscustomobject]@{ Stage=$stage; ID=$id; Name=$label[$id]; Probability=$prob[$id]; Base=$trial }
    }
}
foreach ($stage in $stages) {
    $sum = [decimal]0
    $sumP = [decimal]0
    foreach ($entry in $results | Where-Object Stage -eq $stage) {
        $reportedToCent = [decimal]::Round($entry.Base.Value,2,[MidpointRounding]::AwayFromZero)
        $sum += $entry.Probability * $reportedToCent
        $sumP += $entry.Probability
        "Stage {0} {1}: {2:N8} raw {3:N8}" -f $stage,$entry.ID,$entry.Base.Value,$entry.Base.Raw
    }
    if ([math]::Abs($sumP-1) -gt [decimal]'0.000000001') { throw 'Probabilities fail to add to one' }
    "Stage {0} weighted from printed values {1:N5} => {1:N2}" -f $stage,$sum
}
foreach ($id in $prob.Keys) {
    $low = Rebuild $id $stages[-1] ($rate - [decimal]'.01') $false $false
    $high = Rebuild $id $stages[-1] ($rate + [decimal]'.01') $false $false
    $noDebt = Rebuild $id $stages[-1] $rate $true $false
    $flat = Rebuild $id $stages[-1] $rate $false $true
    "Sensitivity {0} {1:N2} {2:N2} {3:N2} {4:N2}" -f $id,$low.Value,$high.Value,$noDebt.Value,$flat.Value
}
if ($WriteFiles) {
    foreach ($entry in $results | Where-Object Stage -eq $stages[-1]) {
        if ($entry.ID -ne 'E') { $entry.Base.Rows | Export-Csv (Join-Path $root ('03-refute-'+$entry.ID+'-annual.csv')) -NoTypeInformation -Encoding UTF8 }
    }
    $results | ForEach-Object {
        [pscustomobject]@{ Stage=$_.Stage; ID=$_.ID; Probability=$_.Probability; Value=$_.Base.Value; Raw=$_.Base.Raw;
            Excess = if ($_.ID -ne 'E') { $_.Base.TotalExcess }; L = if ($_.ID -ne 'E') { $_.Base.L };
            TerminalNOPAT = if ($_.ID -ne 'E') { $_.Base.TermNOPAT }; TerminalInvestment = if ($_.ID -ne 'E') { $_.Base.TermInvest };
            TerminalInterest = if ($_.ID -ne 'E') { $_.Base.TermInterest }; TerminalNI = if ($_.ID -ne 'E') { $_.Base.TermNI };
            TerminalOwner = if ($_.ID -ne 'E') { $_.Base.TermOwner }; TerminalValue = if ($_.ID -ne 'E') { $_.Base.TermTV };
            ExplicitPV = if ($_.ID -ne 'E') { $_.Base.PVExplicit }; TerminalPV = if ($_.ID -ne 'E') { $_.Base.PVTerminal };
            RecoveryProceeds = if ($_.ID -eq 'E') { $_.Base.Proceeds }; RecoveryClaims = if ($_.ID -eq 'E') { $_.Base.Claims } }
    } | Export-Csv (Join-Path $root '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
}

