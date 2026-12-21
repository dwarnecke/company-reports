[CmdletBinding()]
param([switch]$ApplyCorrections,[switch]$FixCapacity,[switch]$FixCalendar,[switch]$FixTrust,[switch]$FixMinority,[switch]$FixCash,[switch]$NoFiles,[switch]$AsData)
$ErrorActionPreference = 'Stop'
if ($ApplyCorrections) { $FixCapacity=$FixCalendar=$FixTrust=$FixMinority=$FixCash=$true }

# Read prior numerical drivers only. No prior functions, forecast schedules or output CSVs are used.
$modelInputsPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$modelSource = Get-Content -LiteralPath $modelInputsPath -Raw -Encoding UTF8
$inputBegin = $modelSource.IndexOf('$valuationDate =')
$inputEnd = $modelSource.IndexOf('function New-OpeningBalance')
if ($inputBegin -lt 0 -or $inputEnd -le $inputBegin) { throw 'Prior numerical driver block missing.' }
. ([scriptblock]::Create($modelSource.Substring($inputBegin,$inputEnd-$inputBegin)))

# Sourced FY26 balance-sheet values and judgmental recovery parameters for the audit.
$filedConsolidatedAssets = 105.568
$filedConsolidatedLiabilities = 77.313
$absAccruedInterest = .011
$orchardNetPrice = .251
if ($FixCash) { $excessAssets -= $orchardNetPrice }
$preRefuteValues = [ordered]@{ A=204.55; B=268.55; C=152.81; D=235.23; E=167.00; F=20.41 }
$fleetTurn = @(.12,.13,.15)
$growthSpendingWeights = @(.62,.15,.23)
$investmentWeights = @(.40,.18,.42)
$partsCaseWeights = @(1,.45,.15)
$cycleCosts = @(1.12,.74,1.0)
$plannedVolumes = @(1.10,0.982,1.05)
if (-not $FixCapacity) { $plannedVolumes[1] = 0.0 }
$bookPayouts = @(0,1.025,1.02,1,1,1,1.035,.96,.87,.97,1)
$loanPricingPulse = @(0,.0005,.0007,.0005,.0003,0,0,-.001,-.002,-.0005,0)
$leaseDisposals = @(0,.010,.012,.010,.010,.010,.020,.065,.175,.055,.012)
$fiscalClose = @($lastBalanceDate,$nextFiscalStart)
for ($year=2; $year -le 10; $year++) {
    $nextClose = $fiscalClose[-1].AddDays(364)
    if ($nextClose.Month -eq 10 -and $nextClose.Day -lt 27) { $nextClose = $nextClose.AddDays(7) }
    $fiscalClose += $nextClose
}
$stubDays = @(for ($year=0; $year -le 10; $year++) { ($valuationDate.AddYears($year)-$fiscalClose[$year]).Days })

function Get-AlignedFlow($before,$after,[int]$year,[double]$firstQuarterShare) {
    $before+(($stubDays[$year]*$after-$stubDays[$year-1]*$before)/$volumeDaysQuarter)*$firstQuarterShare
}

function Sum-Fields([object[]]$records, [string]$field) {
    ($records | Measure-Object -Property $field -Sum).Sum
}

function Build-Industrial($inputs) {
    # Build by segment and fleet cohort, then convert fiscal flow drivers for P1.
    $result = @()
    for ($segment=0; $segment -lt 3; $segment++) {
        $lastFleet = 1.0
        $prices = $fiscal27NetPrice[$segment]
        $tag = $segmentNames[$segment]
        $rowSet = @()
        for ($year=1; $year -le 10; $year++) {
            $since = $year-1
            $prices *= 1+$nominalRealization[$year]
            $units = $vsFy26Unit[$segment][$year]*(1+$inputs[$tag][$year])
            $lastFleet += $fleetTurn[$segment]*($units-$lastFleet)
            $casePrice = $prices*(1+@(1.0,.4,0)[$segment]*$inputs.AgPrice[$year])
            $partsRate = 1.0+.01*$since+$partsCaseWeights[$segment]*$inputs.Parts[$year]
            $quantityDollars = $baseSales[$segment]*((1-$basePartsShare[$segment])*$units+$basePartsShare[$segment]*$lastFleet*$partsRate)
            $technology = @(($inputs.Acres[$year]*$paidPerAcre/1000+$inputs.Kits[$year]*$inputs.KitPrice),($inputs.Kits[$year]*.0019),$inputs.CFTech[$year])[$segment]
            $equipment = $quantityDollars*$casePrice+$technology
            $revenue = $equipment*(1+$otherOperatingRevenueRatio[$segment])
            $fixedBeforeFlex = $baseFixedPlant[$segment]*[math]::Pow(1.024,$since)*(1+.32*[math]::Max(0.0,$units-$plannedVolumes[$segment]))
            $warranty = $equipment*$baseWarrantyRate[$segment]
            if ($year -eq 1) {
                # FY27 reference comes from A, even when the test case begins with a different kit price.
                $guideUnits = $vsFy26Unit[$segment][1]
                $guideFleet = 1+$fleetTurn[$segment]*($guideUnits-1)
                $guideQuantity = $baseSales[$segment]*((1-$basePartsShare[$segment])*$guideUnits+$basePartsShare[$segment]*$guideFleet)
                $guideDigital = @(($scenarios.A.Acres[1]*$paidPerAcre/1000+$scenarios.A.Kits[1]*$scenarios.A.KitPrice),($scenarios.A.Kits[1]*.0019),$scenarios.A.CFTech[1])[$segment]
                $guideSales = $guideQuantity*$fiscal27NetPrice[$segment]+$guideDigital
                $guideFactory = $baseFixedPlant[$segment]*(1+.32*[math]::Max(0.0,$guideUnits-$plannedVolumes[$segment]))
                $guideExpenses = $guideFactory+$baseRnD[$segment]+$baseSelling[$segment]+$guideSales*$baseWarrantyRate[$segment]+$baseTariffs[$segment]+.46*$guideDigital
                $productionCoefficient = ($guideSales*(1+$otherOperatingRevenueRatio[$segment]-$fy27MarginTarget[$segment])-$guideExpenses)/$guideQuantity
            }
            $scale = $equipment/$guideSales
            $development = $baseRnD[$segment]*(.60*[math]::Pow(1.025,$since)+.40*$scale)+$inputs.GrowthSpend[$year]*$growthSpendingWeights[$segment]
            $selling = $baseSelling[$segment]*(.50*[math]::Pow(1.022,$since)+.50*$scale)*(1-.55*$inputs.Savings[$year])
            $factory = $fixedBeforeFlex*(1-$inputs.Savings[$year]-$factoryFlex[$year])
            $variable = $quantityDollars*[math]::Pow(1.020,$since)*$productionCoefficient
            $tariff = $baseTariffs[$segment]*(.72+.28*$scale)
            $disruption = $equipment*$inventoryStress[$year]*$cycleCosts[$segment]
            $rowSet += [pscustomobject]@{
                Sales=$equipment; Revenue=$revenue
                Production=($variable+$tariff+$warranty+.46*$technology+$disruption)
                Overhead=($development+$selling+$factory)
                Capex=($basePlantCapex[$segment]*(.46*[math]::Pow(1.024,$since)+.54*$scale)*(1-1.35*$factoryFlex[$year])+$inputs.CapexLift[$year]*$investmentWeights[$segment])
                DA=($baseIndustrialDA[$segment]*(.62*[math]::Pow(1.025,$since)+.38*$scale))
            }
        }
        $aligned = @(for ($year=1; $year -le 10; $year++) {
            $row = $rowSet[$year-1].PSObject.Copy()
            if ($year -eq 1 -or $FixCalendar) {
                foreach ($name in @('Sales','Revenue','Production','Overhead','Capex','DA')) {
                    $q1Fraction = if ($name -in @('Sales','Revenue','Production')) { $q1Weights[$segment] } else { $q1FixedExpenseShare }
                    $following = if ($year -lt 10) { $rowSet[$year].$name } else { $row.$name*(1+$g) }
                    $row.$name = Get-AlignedFlow $row.$name $following $year $q1Fraction
                }
            }
            $row
        })
        $result += @{ Annual=$rowSet; Aligned=$aligned }
    }
    $result
}

function Estimate-WC($sales, $turnover, $floorplan, [int]$n) {
    $sales0 = ($baseSales | Measure-Object -Sum).Sum
    $rawWC = ($minimumEquipmentCash+$financialCashAndSecurities)*(1+$opexLiquidityScale*($turnover/$reportedBaseRevenue-1))
    $rawWC += $floorplan+$openOtherReceivables*(1+$otherReceivableVariableShare*($turnover/$reportedBaseRevenue-1))
    $rawWC -= $openOtherAccruals*(1+$otherAccrualVariableShare*($turnover/$reportedBaseRevenue-1))
    for ($j=0; $j -lt 3; $j++) {
        $realization = $sales[$j]/$baseSales[$j]
        $netRatio = $tradeARRatio*$industrialWCWeights.AR[$j]+$inventoryRatios[$n]*$industrialWCWeights.Inventory[$j]-$tradeAPRatio*$industrialWCWeights.AP[$j]
        $rawWC += $netRatio*$sales0*$realization
    }
    $rawWC
}

function Get-AuditPath($key,$inputs,$rates,[switch]$NoBorrow,$peak=$null) {
    $manufacturing = @(Build-Industrial $inputs)
    $baseRetail = $financeAssetOpen
    $lease = $leaseBookOpen
    $floorplan = $dealerFinanceOpen
    $securitized = $matchDebt
    $borrowed = $filedConsolidatedLiabilities - (14.239+.401+1.456+$matchDebt)
    $yield = $openingRate
    $trustYield = $openingABSRate
    $capital = $filedConsolidatedAssets-$excessAssets-($filedConsolidatedLiabilities-$borrowed)
    $rollingEquity = $capital-$borrowed
    $priorWC = $minimumEquipmentCash+$financialCashAndSecurities+$openIndustrialAR+$openInventory+$earlyInventoryFromCash+$floorplan+$openOtherReceivables-$openTradeAP-$openOtherAccruals
    $poolShare = $matchDebt/$financeAssetOpen
    $salesActual = ($baseSales | Measure-Object -Sum).Sum
    $steadyReturn = if ($key -eq 'E') { $fleetLifeReturn } elseif ($inputs.HasMoat) { $moatReturn } else { $rates }
    $capexReturn = if ($inputs.HasMoat) { $steadyReturn } else { $r }
    $marginalABS = if ($key -eq 'E') { $fleetLifeTerminalABSShare } else { $poolShare }
    $flows = @()

    for ($n=1; $n -le 10; $n++) {
        $seg = @(for ($j=0; $j -lt 3; $j++) { $manufacturing[$j].Aligned[$n-1] })
        $shipments = @($seg | ForEach-Object Sales)
        $mix = $shipments
        $pulse = $lendingPulses[$n]
        if ($n -eq 1 -or $FixCalendar) {
            $mix = @(foreach ($item in $manufacturing) {
                $thisSales = $item.Annual[$n-1].Sales
                $nextSales = if ($n -lt 10) { $item.Annual[$n].Sales } else { $thisSales*(1+$g) }
                Get-AlignedFlow $thisSales $nextSales $n $q1Weights[3]
            })
            $nextPulse = if ($n -lt 10) { $lendingPulses[$n+1] } else { $pulse }
            $pulse = Get-AlignedFlow $pulse $nextPulse $n $q1Weights[3]
        }
        $machines = ($shipments | Measure-Object -Sum).Sum
        $machineScale = $machines/$salesActual
        $volumeCredit = $agOriginationWeight*($mix[0]+$mix[1])/($baseSales[0]+$baseSales[1])+(1-$agOriginationWeight)*$mix[2]/$baseSales[2]
        $owingNow = $baseRetail*(1-$loanTurnover)+$retailOriginations*(1+$originationResponseToMachineSales*($volumeCredit-1))*(1+$pulse)
        if ($n -eq 10) { $owingNow = [math]::Min($owingNow,$baseRetail*(1+$matureLoanGrowthCeiling)) }
        $leaseActivity = ($mix | Measure-Object -Sum).Sum/$salesActual
        $leaseNow = $lease*(1-$leaseRunoff)+$leaseRunoff*$leaseBookOpen*(1+$leaseResponseToMachineSales*($leaseActivity-1))*(1+$pulse)
        $floorNow = $dealerFinanceOpen*(.2+.8*$machineScale)*$bookPayouts[$n]
        $trustNow = $poolShare*$owingNow
        $centralLoan = ($baseRetail+$owingNow)/2
        $centralLease = ($lease+$leaseNow)/2
        $leaseDep = $centralLease*$leaseDepRate
        $financeRevenue = $centralLoan*($retailYield+$loanPricingPulse[$n])+$dealerYield*($floorplan+$floorNow)/2+$leaseRentYield*$centralLease+$baseFeeIncome*$machineScale
        $loanLosses = $centralLoan*($baseNetCreditCost+$creditAdd[$n]+$inputs.CreditRisk)
        $financeProfit = $financeRevenue-$leaseDep-$loanLosses-($leaseDisposals[$n]+$baseOtherFSOperating)*$machineScale-$financeAdminFixed*[math]::Pow(1.024,$n-1)-$financeAdminVariable*$centralLoan-$securitized*$trustYield
        $totalSales = (Sum-Fields $seg Revenue)+$financeRevenue
        $corporateCost = $baseHQ*(.6*[math]::Pow(1.025,$n-1)+.4*$machineScale)
        $industrialEbit = @($seg | ForEach-Object { $_.Revenue-$_.Production-$_.Overhead })
        $operatingIncome = ($industrialEbit | Measure-Object -Sum).Sum+$financeProfit-$corporateCost
        $fundingCost = $borrowed*$yield
        $wc = Estimate-WC $shipments $totalSales $floorNow $n
        $dAndA = (Sum-Fields $seg DA)+$leaseDep
        $cashCapital = (Sum-Fields $seg Capex)+$leaseNow-$lease+$leaseDep
        if ($n -eq 1) { $cashCapital += .020 }
        $afterTaxOp = $operatingIncome*(1-$bookTaxRate)
        if ($n -eq 10 -and $null -eq $peak) {
            $cashCapital = $dAndA+$afterTaxOp*$g/$capexReturn-($wc+$owingNow*(1-$marginalABS))*$g/(1+$g)
        }
        if ($null -ne $peak -and $n -ge $peak.Period) {
            $ratioScale = $totalSales/$peak.Revenue
            $operatingIncome = $peak.EBIT*$ratioScale
            $cashCapital = $peak.Capex*$ratioScale
            $dAndA = $peak.DA*$ratioScale
            $wc = $peak.WCStock*$ratioScale
            $afterTaxOp = $operatingIncome*(1-$bookTaxRate)
        }
        $pretax = $operatingIncome-$fundingCost
        $taxable = [math]::Max(0.0,$pretax)
        $bookTax = $taxable*$bookTaxRate
        $currentTax = [math]::Max(0.0,$taxable*$cashTaxRates[$n]-$creditUse[$n])
        $workingChange = $wc-$priorWC
        $otherUse = ($owingNow-$trustNow)-($baseRetail-$securitized)+$currentTax-$bookTax
        if ($n -eq 1) { $otherUse += $fiscal27PensionCash-$fiscal27PensionService }
        $invest = $cashCapital-$dAndA+$workingChange+$otherUse
        $common = $pretax-$bookTax-$minorityIncome
        $additionalDebt = if ($NoBorrow) { 0.0 } else { $L*$invest }
        $owner = $common-$invest+$additionalDebt
        $capital += $invest
        $borrowed += $additionalDebt
        $rollingEquity += $common-$owner
        if ([math]::Abs($capital-$borrowed-$rollingEquity) -gt 0.000001) { throw 'Independent capital and financing roll failed.' }
        $flows += [pscustomobject]@{
            ID=$key; Period=$n; End=$valuationDate.AddYears($n).ToString('yyyy-MM-dd'); PPA=$seg[0].Revenue; SAT=$seg[1].Revenue; CF=$seg[2].Revenue; FS=$financeRevenue
            Revenue=$totalSales; EBIT=$operatingIncome; Margin=$operatingIncome/$totalSales
            PPAEBIT=$industrialEbit[0]; SATEBIT=$industrialEbit[1]; CFEBIT=$industrialEbit[2]; FSEBIT=$financeProfit; Corporate=$corporateCost
            Interest=$fundingCost; Tax=$bookTax; NI=$common; Capex=$cashCapital; DA=$dAndA
            WCStock=$wc; WCChange=$workingChange; Other=$otherUse; NetInv=$invest; Borrowing=$additionalDebt
            OwnerCF=$owner; PV=$owner/[math]::Pow(1+$rates,$n); Capital=$capital; Debt=$borrowed; Equity=$rollingEquity
            FinanceLoans=$owingNow; FinanceLeases=$leaseNow
        }
        $yield += $refinanceShare*($regularNewCoupon+$netFundingStress[$n]+$inputs.CreditRisk*.75-$yield)
        $trustYield = $standardCouponABS+.75*$netFundingStress[$n]
        $baseRetail=$owingNow; $lease=$leaseNow; $floorplan=$floorNow; $securitized=$trustNow; $priorWC=$wc
    }

    $end = $flows[-1]
    $tvCore = $end.EBIT*(1+$g)
    $termInvestment = $tvCore*(1-$bookTaxRate)*$g/$steadyReturn
    $lever = if ($NoBorrow) {0.0} else {$L}
    $tFCFE = ($tvCore-$borrowed*$yield)*(1-$bookTaxRate)-$minorityIncome*(1+$g)-(1-$lever)*$termInvestment
    $terminalPV = $tFCFE/($rates-$g)/[math]::Pow(1+$rates,10)
    $projectedPV = Sum-Fields $flows PV
    [pscustomobject]@{
        ID=$key; Annual=$flows; PerShare=($excessAssets+$projectedPV+$terminalPV)/$shares
        ProjectedPV=$projectedPV; TerminalPV=$terminalPV; TermOwnerCF=$tFCFE; TermInvestment=$termInvestment
        TermNOPAT=($tvCore*(1-$bookTaxRate)); TermRevenue=($end.Revenue*(1+$g)); TermR=$steadyReturn
        Peak=($flows | Sort-Object -Property @{Expression='Margin';Descending=$true},Period | Select-Object -First 1)
    }
}

function Get-AuditRecovery([double]$discount) {
    $unencumberedCredit = $distress.Book[1]*$distress.Recovery[1]
    $leaseResidual = $distress.Book[3]*$distress.Recovery[3]
    $trustProceeds = $distress.Book[0]*$distress.Recovery[0]+$distress.RestrictedCollateral
    $trustFace = $matchDebt
    $claimsReclassified = 0.0
    $minorityClaim = 0.0
    if ($FixTrust) {
        $trustFace += $absAccruedInterest
        $claimsReclassified = $absAccruedInterest
    }
    if ($FixMinority) { $minorityClaim = $nonControlling }
    $trustPaid = [math]::Min($trustFace,$trustProceeds)
    $cash = $distress.IndustrialCash+$distress.FinanceCash
    if ($FixCash) { $cash -= $orchardNetPrice }
    $generalClaims = $totalDebt-$matchDebt
    $grossLiquidation = $cash+$trustProceeds
    for ($i=1; $i -lt $distress.Book.Count; $i++) { $grossLiquidation += $distress.Book[$i]*$distress.Recovery[$i] }
    $liquidation = $grossLiquidation-$generalClaims-$trustPaid-($distress.ClaimsOnReportedOtherLiabilities-$claimsReclassified)-$distress.AdministrativeCosts-$minorityClaim
    $bid = $distress.SteadyIndustrialCash/($discount-$distress.BuyerG)/[math]::Pow(1+$discount,$distress.TransferCashFlow.Count)
    for ($i=0; $i -lt $distress.TransferCashFlow.Count; $i++) {
        $bid += $distress.TransferCashFlow[$i]/[math]::Pow(1+$discount,$i+1)
    }
    $transfer = $bid+$cash+$unencumberedCredit+$leaseResidual+$distress.FSDealerReceivables*$distress.Recovery[2]+($trustProceeds-$trustPaid)-$generalClaims-($distress.FSOperatingClaims-$claimsReclassified)-$distress.RetainedIndustrialClaims-$distress.SaleCosts-$minorityClaim
    $residue = [math]::Max($transfer,$liquidation)
    [pscustomobject]@{
        ID='F'; Bid=$bid; Gross=$grossLiquidation; TrustFace=$trustFace; TrustPaid=$trustPaid; FSAssets=($trustProceeds+$unencumberedCredit+$leaseResidual+$distress.FSDealerReceivables*$distress.Recovery[2]+$distress.FinanceCash)
        GeneralClaims=$generalClaims; ClaimsReclassified=$claimsReclassified; MinorityClaim=$minorityClaim
        Liquidation=$liquidation; Transfer=$transfer; Unfloored=$residue
        PerShare=[math]::Max(0.0,$residue)/[math]::Pow(1+$discount,$distress.Time)/$shares
    }
}

$checks = @()
$annual = @()
$recovery = Get-AuditRecovery $r
foreach ($key in $scenarios.Keys) {
    $inputs = $scenarios[$key]
    $basePath = Get-AuditPath $key $inputs $r
    $annual += $basePath.Annual
    $start = $basePath.Annual[0]
    $peak = $basePath.Peak
    $checks += [pscustomobject]@{
        ID=$key; Name=$inputs.Name; Probability=$inputs.Probability; Modeled=$preRefuteValues[$key]
        Rebuilt=([math]::Round($basePath.PerShare,2)); RawValue=$basePath.PerShare
        P1Revenue=$start.Revenue; P1NetIncome=$start.NI; P1EPS=$start.NI/$shares
        P2Revenue=$basePath.Annual[1].Revenue; P2NetIncome=$basePath.Annual[1].NI; P2EPS=$basePath.Annual[1].NI/$shares
        Gap5=($basePath.Annual[4].Revenue/$inputs.Size5-1); Gap10=($basePath.Annual[9].Revenue/$inputs.Size10-1)
        PVExplicit=$basePath.ProjectedPV; PVTerminal=$basePath.TerminalPV; TermOwnerCF=$basePath.TermOwnerCF
        TermInvestment=$basePath.TermInvestment; TermNOPAT=$basePath.TermNOPAT; TermR=$basePath.TermR
        PeakPeriod=$peak.Period; PeakMargin=$peak.Margin
        LowRate=(Get-AuditPath $key $inputs ($r-.01)).PerShare; HighRate=(Get-AuditPath $key $inputs ($r+.01)).PerShare
        NoBorrow=(Get-AuditPath $key $inputs $r -NoBorrow).PerShare; HeldPeak=(Get-AuditPath $key $inputs $r -Peak $basePath.Peak).PerShare
    }
}
$checks += [pscustomobject]@{
    ID='F'; Name='Funding Restructuring'; Probability=$distress.Probability; Modeled=$preRefuteValues.F; Rebuilt=[math]::Round($recovery.PerShare,2); RawValue=$recovery.PerShare
    P1Revenue=$null; P1NetIncome=$null; P1EPS=$null; P2Revenue=$null; P2NetIncome=$null; P2EPS=$null
    Gap5=$null; Gap10=$null; PVExplicit=$null; PVTerminal=$null
    LowRate=(Get-AuditRecovery ($r-.01)).PerShare; HighRate=(Get-AuditRecovery ($r+.01)).PerShare
    NoBorrow=$recovery.PerShare; HeldPeak=$recovery.PerShare
}
$failureCount = @($checks | Where-Object {$_.ID -ne 'F' -and $_.Modeled -ne $_.Rebuilt}).Count
if ($failureCount -and -not ($FixCapacity -or $FixCalendar -or $FixCash)) { throw "$failureCount going-concern rebuilds differ from initial reported cents." }
if (($checks | Measure-Object Probability -Sum).Sum -ne 1) { throw 'Probability sum mismatch.' }
$weighted = ($checks | ForEach-Object {[decimal]$_.Probability*[decimal]$_.Rebuilt} | Measure-Object -Sum).Sum
if (-not $NoFiles) {
    $checks | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit-annual.csv') -NoTypeInformation -Encoding UTF8
    $recovery | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recovery.csv') -NoTypeInformation -Encoding UTF8
}
if ($AsData) { return [pscustomobject]@{ Values=$checks; Annual=$annual; Recovery=$recovery; Weighted=$weighted; StubDays=$stubDays; FiscalClose=$fiscalClose; ExcessAssets=$excessAssets; Shares=$shares } }
$checks | Format-Table ID,Modeled,Rebuilt,P1Revenue,P1NetIncome,P2Revenue,P2NetIncome,Gap5,Gap10,PVExplicit,PVTerminal -AutoSize
$recovery | Format-List
"Probability-weighted share value from printed cents: {0:F2} (raw weighted printed components {1:F6})" -f $weighted,$weighted
