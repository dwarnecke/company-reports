param([switch]$Compact)

. "$PSScriptRoot/03-model-inputs.ps1"
$ErrorActionPreference = 'Stop'

# Discount factors are built by multiplication in decimal.
[decimal]$checkFactor = 1
$checkFactor *= [decimal]1.10
$checkFactor *= [decimal]1.10
if ([decimal]121 / $checkFactor -ne 100) { throw 'Decimal discount check failed.' }
Write-Output "Decimal check: 121 / $checkFactor = 100."

[decimal]$baseRate = $treasuryYield + $equityPremium
[decimal]$reportedCash = [decimal]$opening.Cash + $opening.ShortInvest
[decimal]$grossOpAssets = [decimal]$opening.Assets - $reportedCash - $opening.EquityInvest - $opening.Restricted - $opening.AlteraReceivable + $minCash
[decimal]$grossOpLiabilities = [decimal]$opening.Assets - $opening.Debt - $opening.Equity - $opening.Escrow - $opening.AlteraPayable
[decimal]$investedAtFiling = $grossOpAssets - $grossOpLiabilities
[decimal]$leverage = [decimal]$opening.Debt / $investedAtFiling
[decimal]$tradeAtFiling = [decimal]$opening.AR + $opening.Inventory - $opening.AP - $opening.PayComp
[decimal]$supplyAtFiling = [decimal]$opening.SupplyPrepay - $opening.CustomerDeposit
[decimal]$otherAtFiling = $investedAtFiling - $minCash - $opening.Plant - $tradeAtFiling - $supplyAtFiling - $opening.Receivable + $opening.ClaimReserve

[decimal]$q4Days = ($fy26Close - $balanceDate).Days
[decimal]$elapsedQ4 = ($valuationDate - $balanceDate).Days / $q4Days
[decimal]$remainingQ4 = 1 - $elapsedQ4
[decimal]$lastQuarterFY27 = ($valuationDate.AddYears(1) - $fy27ThirdClose).Days / [decimal]($fy27Close - $fy27ThirdClose).Days

[decimal]$q4Revenue = 0
foreach ($value in $q426.Rev) { $q4Revenue += [decimal]$value }
[decimal]$q4Ebit = $q4Revenue * $q426.GM - $q426.RD - $q426.SG - $q426.Special
[decimal]$q4Interest = [decimal]$opening.Debt * $q426.InterestRate / 4
[decimal]$q4Common = $q4Ebit - $q4Interest - $q426.Tax - $q426.Nci
[decimal]$q4Investment = [decimal]$q426.Cap - $q426.DA + $q426.TradeChange + $q426.SupplyChange + $q426.License + $q426.Lease
[decimal]$q4Owner = $q4Common - $q4Investment + $q426.Borrow
[decimal]$elapsedCash = $q4Owner * $elapsedQ4
[decimal]$excessCash = $reportedCash + $elapsedCash - $minCash - $unavailableCash
[decimal]$excessStakes = [decimal]$opening.EquityInvest * $stakeRealization
[decimal]$alteraFactor = 1
for ($period=1; $period -le $alteraSettlementPeriod; $period++) { $alteraFactor *= 1+$baseRate }
[decimal]$alteraNetValue = ($alteraReceipt - [decimal]$opening.AlteraPayable)/$alteraFactor
[decimal]$excessAssets = $excessCash + $excessStakes + $alteraNetValue
$openingAtDate = @{
    Plant=[decimal]$opening.Plant + ([decimal]$q426.Cap - $q426.DA + [decimal]0.225)*$elapsedQ4
    Trade=$tradeAtFiling + [decimal]$q426.TradeChange*$elapsedQ4
    Supply=$supplyAtFiling + [decimal]$q426.SupplyChange*$elapsedQ4
    Other=$otherAtFiling + ([decimal]$q426.License + $q426.Lease - [decimal]0.225)*$elapsedQ4
    Receivable=[decimal]$opening.Receivable
    Claim=[decimal]$opening.ClaimReserve
    Debt=[decimal]$opening.Debt + [decimal]$q426.Borrow*$elapsedQ4
    Nci=[decimal]$opening.NCI
    Equity=$investedAtFiling - $opening.Debt - $opening.NCI + ($q4Common - $q4Owner)*$elapsedQ4
}
[pscustomobject][ordered]@{
    Treasury=$treasuryYield; ERP=$equityPremium; R=$baseRate
    FY26Q4Remaining=$remainingQ4; FY27Q4Included=$lastQuarterFY27; Q4Ebit=$q4Ebit
    Q4Interest=$q4Interest; Q4Common=$q4Common; Q4Investment=$q4Investment; Q4Owner=$q4Owner
    PreValuationCashMovement=$elapsedCash; ExcessCash=$excessCash; ExcessStakes=$excessStakes; AlteraNetValue=$alteraNetValue
    ExcessAssets=$excessAssets; InvestedCapitalSeptember=$investedAtFiling; L=$leverage
    NovPlant=$openingAtDate.Plant; NovTrade=$openingAtDate.Trade; NovSupply=$openingAtDate.Supply
    NovOther=$openingAtDate.Other; NovDebt=$openingAtDate.Debt; NovNCI=$openingAtDate.Nci; NovEquity=$openingAtDate.Equity
} | Format-List

function Get-HistoricalCapital {
    param([decimal[]]$Amounts)
    $Amounts[0] + $Amounts[1] + $Amounts[2] - $Amounts[3] - $Amounts[4] - $Amounts[5] + $minCash
}

function Write-ModelRow {
    param([object[]]$Values)
    $formatted = foreach ($value in $Values) {
        if ($value -is [decimal]) { $value.ToString('0.00', [cultureinfo]::InvariantCulture) }
        else { $value }
    }
    Write-Host ($formatted -join '|')
}

[decimal]$historyOpening = Get-HistoricalCapital $historical['FY22']
foreach ($key in @('FY23','FY24','FY25','TTM')) {
    if ($key -eq 'TTM') { $historyOpening = Get-HistoricalCapital $ttmOpeningFiscal }
    [decimal]$historyClosing = Get-HistoricalCapital $historical[$key]
    [decimal]$histEbit = $historical[$key][6]
    [decimal]$normalizedTax = [math]::Max([decimal]0, $histEbit*$referenceTax)
    [decimal]$historyRoic = ($histEbit - $normalizedTax) / (($historyOpening + $historyClosing)/2)
    Write-ModelRow @('ROIC',$key,$historyOpening,$historyClosing,$histEbit,($historyRoic*100))
    $historyOpening = $historyClosing
}

function Get-ModelValue {
    param([string]$Id, [hashtable]$Spec, [decimal]$DiscountRate, [switch]$NoNewBorrow, [switch]$Freeze, [switch]$FreezeTerminal)

    [decimal]$g = $Spec.G
    [decimal]$requiredReturn = $DiscountRate
    [decimal]$baseReturn = $baseRate
    if ($Spec.Return -gt 0) {
        $requiredReturn = [decimal]$Spec.Return
        $baseReturn = [decimal]$Spec.Return
    }
    if ($DiscountRate -le $g -or $requiredReturn -le $g) { throw "Inconsistent discount or return for $Id." }
    $balance = $openingAtDate.Clone()
    [decimal[]]$revenueBySegment = @(0,0,0,0)
    [decimal]$discountFactor = 1
    [decimal]$pvYears = 0
    [decimal]$previousRevenue = 0
    $preFade = @{}
    $rows = @(
        for ($year = 1; $year -le 10; $year++) {
            $p = $year - 1
            [decimal]$capex = 0
            [decimal]$da = 0
            [decimal]$sales = 0
            [decimal]$grossMargin = 0
            [decimal]$rdRatio = 0
            [decimal]$sgRatio = 0
            [decimal]$special = 0
            if ($year -eq 1) {
                $quarters = @($q127,$q227,$Spec.Q3,$Spec.Q4)
                [decimal[]]$weights = @(1,1,1,$lastQuarterFY27)
                [decimal]$gross = $q4Revenue * $q426.GM * $remainingQ4
                [decimal]$rd = [decimal]$q426.RD * $remainingQ4
                [decimal]$sg = [decimal]$q426.SG * $remainingQ4
                $special = [decimal]$q426.Special * $remainingQ4
                $da = [decimal]$q426.DA * $remainingQ4
                $capex = [decimal]$q426.Cap * $remainingQ4
                for ($i=0; $i -lt 4; $i++) { $revenueBySegment[$i] = [decimal]$q426.Rev[$i] * $remainingQ4 }
                for ($i=0; $i -lt 4; $i++) {
                    $q = $quarters[$i]
                    [decimal]$qRevenue = 0
                    for ($j=0; $j -lt 4; $j++) {
                        $revenueBySegment[$j] += [decimal]$q[$j] * $weights[$i]
                        $qRevenue += [decimal]$q[$j]
                    }
                    $gross += $qRevenue*[decimal]$q[4]*$weights[$i]
                    $rd += [decimal]$q[5]*$weights[$i]
                    $sg += [decimal]$q[6]*$weights[$i]
                    $special += [decimal]$q[7]*$weights[$i]
                    $da += [decimal]$q[8]*$weights[$i]
                    $capex += [decimal]$q[9]*$weights[$i]
                }
                foreach ($value in $revenueBySegment) { $sales += $value }
                $grossMargin = $gross/$sales
                $rdRatio = $rd/$sales
                $sgRatio = $sg/$sales
            } else {
                $idx = $year - 2
                $revenueBySegment[0] *= 1 + [decimal]$Spec.Client[$idx]
                $revenueBySegment[1] *= 1 + [decimal]$Spec.Server[$idx]
                $revenueBySegment[2] *= 1 + [decimal]$Spec.Foundry[$idx]
                $revenueBySegment[3] *= 1 + [decimal]$Spec.Other[$idx]
                foreach ($value in $revenueBySegment) { $sales += $value }
                $grossMargin = [decimal]$Spec.GM[$idx]
                $rdRatio = [decimal]$Spec.RD[$idx]
                $sgRatio = [decimal]$Spec.SG[$idx]
                $special = [decimal]$Spec.Special[$idx]
                $da = $sales * [decimal]$Spec.DA[$idx]
                $capex = $sales * [decimal]$Spec.Cap[$idx]
            }
            [decimal]$tradeWC = $sales * [decimal]$Spec.WC[$p]
            [decimal]$supplyWC = $Spec.Supply[$p]
            if ($year -eq ($fadeStart-1)) {
                $preFade = @{ GM=$grossMargin; RD=$rdRatio; SG=$sgRatio; Special=$special/$sales; DA=$da/$sales; Cap=$capex/$sales; WC=$tradeWC/$sales; Supply=$supplyWC/$sales }
            }
            if ($Freeze -and $year -ge $fadeStart) {
                $grossMargin = $preFade.GM
                $rdRatio = $preFade.RD
                $sgRatio = $preFade.SG
                $special = $sales * $preFade.Special
                $da = $sales * $preFade.DA
                $capex = $sales * $preFade.Cap
                $tradeWC = $sales * $preFade.WC
                $supplyWC = $sales * $preFade.Supply
            }
            [decimal]$ebit = $sales * ($grossMargin - $rdRatio - $sgRatio) - $special
            [decimal]$wcInvest = $tradeWC + $supplyWC - $balance.Trade - $balance.Supply
            [decimal]$interest = $balance.Debt * [decimal]$Spec.Rate[$p]
            [decimal]$pretax = $ebit - $interest
            [decimal]$tax = [math]::Max([decimal]$Spec.TaxFloor[$p], ($pretax * [decimal]$Spec.TaxRate[$p] - [decimal]$Spec.Credit[$p]))
            [decimal]$niConsolidated = $pretax - $tax
            [decimal]$nci = $Spec.Nci[$p]
            [decimal]$ni = $niConsolidated - $nci
            [decimal]$grant = $grantReceipts[$p]
            [decimal]$claim = $claimPayments[$p]
            [decimal]$lease = $leasePayments[$p]
            [decimal]$license = $licensesByYear[$p]
            [decimal]$amort = [math]::Min([decimal]0.70, $license + [decimal]0.15)
            [decimal]$acquisition = 0
            [decimal]$acquiredAsset = 0
            if ($year -eq 1) { $acquisition = $classiqCash; $acquiredAsset = $classiqAddition }
            [decimal]$partner = $Spec.Partner[$p]
            [decimal]$sale = $Spec.Sale[$p]
            [decimal]$plantRemoved = $Spec.PlantRemoved[$p]
            if ($year -eq 10) {
                $license = $sales * [decimal]$unleveredLicenseRatioP10[$Id]
                if (!$Freeze) {
                    # Make P10 sustainable: at trend growth its ratios produce the required P11 net investment.
                    [decimal]$trendWorkingCapital = ($tradeWC + $supplyWC) * $g / (1+$g)
                    $capex = $da + $g/$baseReturn * $ebit * (1-[decimal]$Spec.TaxRate[$p]) - $trendWorkingCapital - $license - $lease
                }
            }
            [decimal]$otherInvest = $license + $lease + $acquisition + $claim - $grant - $partner - $sale
            [decimal]$netInvest = $capex - $da + $wcInvest + $otherInvest
            [decimal]$netDebt = [math]::Max(-$balance.Debt, $leverage * $netInvest)
            if ($NoNewBorrow) { $netDebt = [math]::Min([decimal]0,$netDebt) }
            [decimal]$ownerCash = $ni - $netInvest + $netDebt
            $discountFactor *= (1+$DiscountRate)
            [decimal]$pv = $ownerCash/$discountFactor
            $pvYears += $pv

            $balance.Plant += $capex - $da + $amort - $plantRemoved
            $balance.Trade = $tradeWC
            $balance.Supply = $supplyWC
            $balance.Other += $license + $lease + $acquiredAsset - $amort
            $balance.Receivable -= $grant
            $balance.Claim -= $claim
            $balance.Debt += $netDebt
            $balance.Nci += $partner
            $balance.Equity += $ni - $ownerCash - ($plantRemoved - $sale) - ($acquisition - $acquiredAsset)
            [decimal]$assets = $minCash + $balance.Plant + $balance.Trade + $balance.Supply + $balance.Other + $balance.Receivable - $balance.Claim
            [decimal]$funding = $balance.Debt + $balance.Nci + $balance.Equity
            if ([math]::Abs($assets-$funding) -gt [decimal]0.000000000001) { throw "Balance error in $Id year $year." }
            [decimal]$growth = 0
            if ($year -gt 1) { $growth = $sales/$previousRevenue-1 }
            $previousRevenue=$sales
            [pscustomobject][ordered]@{
                Year=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
                Client=$revenueBySegment[0]; Server=$revenueBySegment[1]; External=$revenueBySegment[2]; OtherRevenue=$revenueBySegment[3]; Sales=$sales; Growth=$growth
                GM=$grossMargin; Gross=$sales*$grossMargin; RD=$sales*$rdRatio; SG=$sales*$sgRatio; Special=$special
                EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NIConsolidated=$niConsolidated; NciIncome=$nci; NI=$ni
                DA=$da; Capex=$capex; WCInvest=$wcInvest; License=$license; Lease=$lease; Acquisition=$acquisition
                Grant=$grant; Claim=$claim; Partner=$partner; Sale=$sale; OtherInvest=$otherInvest; NetInvest=$netInvest
                NetDebt=$netDebt; OwnerCF=$ownerCash; PV=$pv
                Cash=$minCash; Plant=$balance.Plant; WC=$tradeWC+$supplyWC; OtherNet=$balance.Other
                AMIC=$balance.Receivable; ClaimReserve=$balance.Claim; OpIC=$assets; Debt=$balance.Debt; Minority=$balance.Nci
                CommonEquity=$balance.Equity; Funding=$funding; BalanceError=$assets-$funding
            }
        }
    )
    $last = $rows[-1]
    [decimal]$p11Sales = $last.Sales*(1+$g)
    [decimal]$p11Ebit = $last.EBIT*(1+$g)
    [decimal]$p11Nopat = $p11Ebit*(1-[decimal]$Spec.TaxRate[-1])
    [decimal]$p11Interest = $last.Debt*[decimal]$Spec.Rate[-1]
    [decimal]$p11Tax = [math]::Max([decimal]$Spec.TaxFloor[-1]*(1+$g), ($p11Ebit-$p11Interest)*[decimal]$Spec.TaxRate[-1])
    [decimal]$p11NI = $p11Ebit - $p11Interest - $p11Tax - $last.NciIncome*(1+$g)
    [decimal]$p11Investment = $g/$requiredReturn*$p11Nopat
    [decimal]$p11RatiosInvest = ($last.Capex-$last.DA+$last.License+$last.Lease)*(1+$g) + $last.WC*$g
    if (!$Freeze -and $DiscountRate -eq $baseRate) {
        if ([math]::Abs($p11Investment-$p11RatiosInvest) -gt [decimal]0.000000000001) { throw "Terminal investment error in $Id." }
        if ([math]::Abs($last.Growth-$g) -gt [decimal]0.02) { throw "Terminal growth transition error in $Id." }
    }
    if ($FreezeTerminal) { $p11Investment = $p11RatiosInvest }
    [decimal]$p11Borrow = $p11Investment*$leverage
    if ($NoNewBorrow) { $p11Borrow = [math]::Min([decimal]0,$p11Borrow) }
    [decimal]$p11Owner = $p11NI - $p11Investment + $p11Borrow
    [decimal]$tv = $p11Owner/($DiscountRate-$g)
    [decimal]$pvTerminal = $tv/$discountFactor
    [decimal]$nonOpDiscount = 1
    for ($period=1; $period -le $alteraSettlementPeriod; $period++) { $nonOpDiscount *= 1+$DiscountRate }
    [decimal]$scenarioExcess = $excessCash + $excessStakes + ($alteraReceipt - [decimal]$opening.AlteraPayable)/$nonOpDiscount
    [decimal]$raw = ($pvYears+$pvTerminal+$scenarioExcess)/$shares
    [pscustomobject][ordered]@{
        Id=$Id; Name=$Spec.Name; Probability=[decimal]$Spec.P; Rate=$DiscountRate; G=$g; Return=$requiredReturn
        ReinvestPct=$p11Investment/$p11Nopat; P11Sales=$p11Sales; P11Ebit=$p11Ebit; P11Nopat=$p11Nopat
        P11Interest=$p11Interest; P11Tax=$p11Tax; P11NI=$p11NI; P11Investment=$p11Investment
        P11RatiosInvest=$p11RatiosInvest; P11Borrow=$p11Borrow; P11OwnerCF=$p11Owner; Terminal=$tv
        PVYears=$pvYears; PVTerminal=$pvTerminal; Excess=$scenarioExcess; Raw=$raw
        Value=[math]::Max([decimal]0,$raw); Rows=$rows
    }
}

[decimal]$distressSurplus = [decimal]$distress.Cash + $distress.TradeRecovery + $distress.FabsAndOtherOps + $distress.EquityHoldings - $distress.Creditors - $distress.PriorOperatingClaims - $distress.SubsidiaryClaims - $distress.Administration
[decimal]$distressFactor = 1
for ($year=1; $year -le $distress.Timing; $year++) { $distressFactor *= 1+$baseRate }
[decimal]$distressRaw = $distressSurplus / $distressFactor / $shares
[decimal]$totalWeight = $distress.P
[decimal]$weightedValue = 0
$sensitivities = foreach ($id in $case.Keys) {
    $base = Get-ModelValue $id $case[$id] $baseRate
    $totalWeight += $base.Probability
    $weightedValue += $base.Probability*$base.Value
    $minus = Get-ModelValue $id $case[$id] ($baseRate-[decimal]0.01)
    $plus = Get-ModelValue $id $case[$id] ($baseRate+[decimal]0.01)
    $noBorrow = Get-ModelValue $id $case[$id] $baseRate -NoNewBorrow
    $keepRatios = Get-ModelValue $id $case[$id] $baseRate -Freeze -FreezeTerminal
    $keepReturn = Get-ModelValue $id $case[$id] $baseRate -Freeze

    Write-Host ("`n--- {0} {1} ---" -f $id, $base.Name)
    $base | Select-Object * -ExcludeProperty Rows | Format-List | Out-String | Write-Host
    if ($Compact) {
        Write-Host 'Year|Client|Server|External|Other|Sales|Growth %|GM %|RD|SG|Special|EBIT|Margin %|Interest|Tax|NCI|Common NI'
        foreach ($row in $base.Rows) {
            Write-ModelRow @($row.Year,$row.Client,$row.Server,$row.External,$row.OtherRevenue,$row.Sales,($row.Growth*100),($row.GM*100),$row.RD,$row.SG,$row.Special,$row.EBIT,($row.Margin*100),$row.Interest,$row.Tax,$row.NciIncome,$row.NI)
        }
        Write-Host 'Year|DA|Capex|WC investment|Other investment|Borrow|Owner CF|PV|PPE|NWC|Other net assets|Credit receivable|Claim|Op IC|Debt|Minority|Common equity'
        foreach ($row in $base.Rows) {
            Write-ModelRow @($row.Year,$row.DA,$row.Capex,$row.WCInvest,$row.OtherInvest,$row.NetDebt,$row.OwnerCF,$row.PV,$row.Plant,$row.WC,$row.OtherNet,$row.AMIC,$row.ClaimReserve,$row.OpIC,$row.Debt,$row.Minority,$row.CommonEquity)
        }
    } else {
        $base.Rows | ConvertTo-Csv -NoTypeInformation | Write-Host
    }
    [pscustomobject][ordered]@{
        Id=$id; Probability=$base.Probability; Base=$base.Value; Raw=$base.Raw
        Minus100=$minus.Value; Plus100=$plus.Value; NoNewBorrow=$noBorrow.Value
        PreFadeRatios=$keepRatios.Value; PreFadeWithPrescribedR=$keepReturn.Value
        PreFadeNetInvestment=$keepRatios.P11Investment
    }
}
if ($totalWeight -ne 1) { throw "Probabilities sum to $totalWeight." }
$sensitivities | Format-List
[pscustomobject]@{
    DistressProbability=$distress.P; DistressRecoveryBeforeFloor=$distressSurplus
    DistressRawPerShare=$distressRaw; DistressPerShare=[math]::Max([decimal]0,$distressRaw)
    Probabilities=$totalWeight; ProbabilityWeightedPerShare=$weightedValue
} | Format-List
