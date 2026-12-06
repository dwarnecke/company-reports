param(
    [hashtable]$Override = @{},
    [switch]$Screen,
    [switch]$SummaryOnly
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function MaxD([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Compound([decimal]$factor, [int]$periods) {
    $value = [decimal]1
    for ($j = 0; $j -lt $periods; $j++) { $value *= $factor }
    $value
}
if ((Compound ([decimal]'1.1') 2) -ne [decimal]'1.21') { throw 'Decimal power check failed.' }

$R = $Treasury + $ERP
$September = [datetime]'2026-09-30'
$FiscalEnd = [datetime]'2026-12-31'
$Q4Elapsed = [decimal]($ValuationDate - $September).Days / [decimal]($FiscalEnd - $September).Days
$Q4Remaining = [decimal]1 - $Q4Elapsed
$P1FiscalFraction = [decimal]($ValuationDate.AddYears(1) - $FiscalEnd).Days / [decimal]365
$NextQ4Excluded = $Q4Remaining
$SepExcess = $LiquidSep - $OperatingCash + $DigitalSep
$SepCapital = $BookEquitySep + $DebtSep - $SepExcess
$Leverage = $DebtSep / $SepCapital
$SepOther = $SepCapital - ($OperatingCash + $FixedAssetsSep + $IntangiblesSep + $GoodwillSep + $WorkingCapitalSep - $CapitalPayableSep)
$Q4Ebit = [decimal]$Quarter.Space[1] + [decimal]$Quarter.Network[1] + [decimal]$Quarter.SI[1]
$Q4DA = [decimal]$Quarter.Space[2] + [decimal]$Quarter.Network[2] + [decimal]$Quarter.SI[2]
$Q4Capex = [decimal]$Quarter.Space[3] + [decimal]$Quarter.Network[3] + [decimal]$Quarter.SI[3]
$Q4Sbc = [decimal]$Quarter.Space[4] + [decimal]$Quarter.Network[4] + [decimal]$Quarter.SI[4]
$Q4CashFromOps = $Q4Ebit - $Quarter.OpeningDebtInterest + $Quarter.CashInterestIncome - $Quarter.CashTaxes + $Q4DA + $Q4Sbc - $Quarter.WorkingCapitalInvestment
$Excess = $SepExcess + ($Q4CashFromOps - $Q4Capex - $SpectrumAdvance2026) * $Q4Elapsed
$DistressRecovery = MaxD 0 ([decimal]18 + [decimal]28 + [decimal]35 + [decimal]3 - [decimal]68 - [decimal]17 - [decimal]7)
$DistressUnfloored = [decimal]18 + [decimal]28 + [decimal]35 + [decimal]3 - [decimal]68 - [decimal]17 - [decimal]7
$Q1RevenueShares = @{Space=[decimal]'.22';Network=[decimal]'.22';SI=[decimal]'.287'}
$Q4RevenueShares = @{Space=[decimal]'.29';Network=[decimal]'.29';SI=[decimal]'.20'}

function New-Settings([hashtable]$changes) {
    $settings = @{}
    foreach ($key in $Assumptions.Keys) { $settings[$key] = $Assumptions[$key].Value }
    foreach ($key in $changes.Keys) {
        if (-not $settings.ContainsKey($key)) { throw "Unknown assumption $key" }
        $settings[$key] = [decimal]$changes[$key]
    }
    $settings
}

function Relative([hashtable]$settings, [string]$name, [int]$year, [int]$fullBy) {
    $source = $Assumptions[$name]
    if ($year -lt $source.Start) { return [decimal]1 }
    $steps = [decimal]($fullBy - $source.Start + 1)
    $fraction = MinD 1 ([decimal]($year - $source.Start + 1) / $steps)
    $reference = switch ($name) {
        'MatureComputePrice' { [decimal]10 }
        'MatureComputeUse' { [decimal]'.80' }
        'NetworkPrice' { [decimal]55 }
        'NetworkScale' { [decimal]50 }
        'NetworkCashCost' { [decimal]15 }
        default { $source.Value }
    }
    [decimal]1 + ($settings[$name] / $reference - [decimal]1) * $fraction
}

function Segment([decimal]$sales, [decimal]$cost, [decimal]$rnd, [decimal]$overhead, [decimal]$sbc, [decimal]$dandA, [decimal]$amort, [decimal]$capex) {
    @{ Revenue=$sales; Costs=$cost; RD=$rnd; SGA=$overhead; SBC=$sbc; DA=$dandA; Amort=$amort; Capex=$capex
       EBIT=$sales-$cost-$rnd-$overhead-$sbc-$dandA }
}

function SpaceX-Operating([hashtable]$path, [int]$year, [hashtable]$a) {
    $i = (MinD $year 10) - 1
    $later = [int](MaxD 0 ($year - 10))
    $postGrowth = Compound ([decimal]'1.031') $later
    $edge = $path.Network -ne 'Parity'
    $isOrbital = $path.Compute -eq 'Orbit'
    if ($edge) {
        $launches = [decimal]$StrongLaunchUnits[$i]; $launchPrice = [decimal]$StrongLaunchPrice[$i]; $development = [decimal]$StrongDevelopment[$i]
        $lines = [decimal]$StrongLines[$i]; $arpu = [decimal]$StrongPrice[$i]
        $enterprise = [decimal]$StrongEnterpriseSites[$i]; $gov = [decimal]$StrongGovernment[$i]; $mobile = [decimal]$StrongMobileUsers[$i]
        $launchUnitCost = [decimal]'.020'; $overheadSpace = [decimal]'.88'; $spaceLifeDandA = [decimal]'.009'
        $spaceRD = @(3.7,3.9,3.7,3.4,2.85,2.6,2.45,2.4,2.4,2.4)
        $netSpaceCapex = @(3,3,2.5,2.0,1.65,1.5,1.25,1.08,.88,.76)
        $networkCapacityCost = [decimal]'.062'; $perInstalledLineDandA = [decimal]'.113'
    } else {
        $launches = [decimal]$WeakLaunchUnits[$i]; $launchPrice = [decimal]$WeakLaunchPrice[$i]; $development = [decimal]$WeakDevelopment[$i]
        $lines = [decimal]$WeakLines[$i]; $arpu = [decimal]$WeakPrice[$i]
        $enterprise = [decimal]$WeakEnterpriseSites[$i]; $gov = [decimal]$WeakGovernment[$i]; $mobile = [decimal]$WeakMobileUsers[$i]
        $launchUnitCost = [decimal]'.024'; $overheadSpace = [decimal]'.59'; $spaceLifeDandA = [decimal]'.007'
        $spaceRD = @(3.7,3.55,3.0,2.2,1.75,1.5,1.4,1.35,1.33,1.3)
        $netSpaceCapex = @(3,2.1,1.75,1.35,1.0,.9,.75,.6,.52,.48)
        $networkCapacityCost = [decimal]'.074'; $perInstalledLineDandA = [decimal]'.132'
    }
    if ($year -eq 5) { $launches *= $SpaceShock }
    if ($isOrbital -and $year -ge 10) { $launches += [decimal]10; $lines += [decimal]2; $enterprise += [decimal]200; $mobile += [decimal]16 }
    $launches *= $postGrowth
    $development *= $postGrowth
    $lines *= $postGrowth * (Relative $a NetworkScale $year 10)
    $arpu *= Relative $a NetworkPrice $year 10
    $enterprise *= $postGrowth
    $gov *= $postGrowth
    $mobile *= $postGrowth

    $spaceSale = $launches * $launchPrice + $development
    $spaceDA = [decimal]'.3' * $postGrowth + $launches * $spaceLifeDandA
    $space = Segment $spaceSale ($launches*$launchUnitCost+$development*[decimal]'.34') ([decimal]$spaceRD[$i]*$postGrowth) `
        ($overheadSpace*$postGrowth) ($spaceSale*[decimal]'.055') $spaceDA 0 ($spaceDA+[decimal]$netSpaceCapex[$i]*$postGrowth)

    $lineAdds = MaxD 0 ($lines - $(if ($year -eq 1) { [decimal]'15.3' } elseif ($later -gt 0) { $lines / [decimal]'1.031' } else {
        if ($edge) { [decimal]$StrongLines[$i-1] * (Relative $a NetworkScale ($year-1) 10) }
        else { [decimal]$WeakLines[$i-1] * (Relative $a NetworkScale ($year-1) 10) }
    }))
    $newKits = $lineAdds + $lines*$AnnualLineChurnProxy
    $consumerRevenue = $lines*$arpu*[decimal]12/[decimal]1000
    $enterpriseRevenue = $enterprise*$EnterpriseAnnualPrice/[decimal]1000000
    $mobileRevenue = $mobile*$MobileAnnualPrice/[decimal]1000
    $kitRevenue = $newKits*$KitPrice/[decimal]1000
    $networkSale = $consumerRevenue + $enterpriseRevenue + $mobileRevenue + $kitRevenue + $gov
    $networkDA = $lines*$perInstalledLineDandA + ($enterpriseRevenue+$gov)*[decimal]'.16'
    $networkCashRate = $networkCapacityCost * (Relative $a NetworkCashCost $year 10)
    $costKits = $newKits * $(if ($edge) {[decimal]'.19'} else {[decimal]'.22'})
    $paidBandwidth = $lines * $networkCashRate * [decimal]2.7
    $contractCost = ($enterpriseRevenue+$gov)*[decimal]'.30'+$mobileRevenue*[decimal]'.30'
    $capacityCapex = $lines*$networkCapacityCost*[decimal]2.15 + $lineAdds*[decimal]'.24' + ($enterpriseRevenue+$gov)*[decimal]'.21'
    $networkCapex = MaxD ($networkDA*[decimal]'1.045') $capacityCapex
    $network = Segment $networkSale ($costKits+$paidBandwidth+$contractCost) ($networkSale*[decimal]'.072') `
        ($networkSale*[decimal]'.067') ($networkSale*[decimal]'.022') $networkDA 0 $networkCapex

    $c = $Compute[$path.Compute]
    $nameplate = [decimal]$c.Gw[$i]*(Compound ([decimal]'1.026') $later)
    $use = MinD ([decimal]'.98') ([decimal]$c.Use[$i]*(Relative $a MatureComputeUse $year 7))
    $billable = $nameplate*$use
    $price = [decimal]$c.Price[$i]*(Relative $a MatureComputePrice $year 7)
    if ($year -le 2) { $price *= $a.EarlyComputeRent/[decimal]'16.5' }
    $rental = $billable*$price
    $softScale = [decimal]$c.Software[$i]*$postGrowth
    $cursorSeats = $softScale * [decimal]'1.05'
    $cursor = $cursorSeats * [decimal]360 / [decimal]1000 + $softScale*[decimal]'.075'
    $grok = ($softScale*[decimal]'1.55') * [decimal]120 / [decimal]1000 + $softScale*[decimal]'.081'
    $ads = ($softScale*[decimal]'37') * [decimal]6 / [decimal]1000
    $xSales = $ads + $softScale*[decimal]'.058'
    $software = $cursor+$grok+$xSales
    $orbitalBillable = [decimal]0; $orbitalCap = [decimal]0
    if ($isOrbital) { $orbitalBillable = [decimal]$OrbitalUse[$year-1]; $orbitalCap = [decimal]$OrbitalCapex[$year-1]*$a.OrbitalUnitCost }
    $orbitalRevenue = $orbitalBillable*$OrbitalPrice*(Relative $a MatureComputePrice $year 7)
    $siSales = $rental+$software+$orbitalRevenue
    $idleGw = [decimal]0
    if ($path.Compute -eq 'Reset') { $idleGw = [decimal](@(0,1,1.75,.82,.28,.12,0,0,0,0)[$i]) }
    if ($path.Compute -eq 'Middle') { $idleGw = [decimal](@(0,.4,1.1,1.15,.55,.22,0,0,0,0)[$i]) }
    $amort = [decimal](@(1.35,1.35,1.34,1.05,.08,.08,.08,.08,.08,.08)[$i])*$postGrowth
    $siDA = ($nameplate+$idleGw)*$a.GpuDandAPerGw + $amort + $orbitalBillable/$OrbitalEquippedServiceGw*$OrbitalDandAPerGw*$a.OrbitalUnitCost
    $siCapex = [decimal]$c.Investment[$i]*(Compound ([decimal]'1.027') $later)+$orbitalCap
    if ($year -eq 1) { $siCapex *= $a.EarlyComputeCapex/[decimal]87 }
    if ($year -ge 3) { $siCapex += $nameplate*($a.RefreshCapexPerGw-[decimal]'4.3') }
    $softwareServing = $software*[decimal]'.34'
    $powerAndServing = $billable*[decimal]'1.48'+$nameplate*[decimal]'.52'+$idleGw*[decimal]'.19'
    $orbitalOperations = ($orbitalBillable*$OrbitalVariablePerGw+[decimal]'.023'*$orbitalCap)*$a.OrbitalUnitCost
    $si = Segment $siSales ($powerAndServing+$softwareServing+$orbitalOperations) ([decimal]$c.Frontier[$i]*$postGrowth+$orbitalRevenue*[decimal]'.075') `
        ($siSales*[decimal]'.075') ($siSales*[decimal]'.042') $siDA $amort (MaxD 0 $siCapex)

    $advanceRate = [decimal](@(.23,.21,.16,.12,.11,.10,.10,.10,.10,.10)[$i])
    $targetWC = $spaceSale*[decimal]'.055' - $networkSale*[decimal]'.115' + $siSales*[decimal]'.065' - ($rental+$orbitalRevenue)*$advanceRate
    $targetPayable = MinD 12 (($space.Capex+$network.Capex+$si.Capex)*[decimal]'.086')
    $spectrum = if ($year -eq 1) { ($SpectrumAdvance2026*$Q4Remaining)+$SpectrumCarry2027+$SpectrumCashAtClose+$SpectrumEquityConsideration }
        elseif ($year -eq 2) { [decimal]'.25' } else { $networkSale*[decimal]'.008' }
    $saleProceeds = [decimal]0; $impairment = [decimal]0
    if ($path.Compute -eq 'Reset' -and ($year -eq 3 -or $year -eq 4)) { $saleProceeds = [decimal]2; $impairment = if ($year -eq 3) { [decimal]18 } else { [decimal]14 } }
    if ($path.Compute -eq 'Middle' -and $year -eq 4) { $saleProceeds = [decimal]1; $impairment = [decimal]9 }
    @{
        Space=$space; Network=$network; SI=$si; TargetWC=$targetWC; TargetPayable=$targetPayable
        Other=$spectrum-$saleProceeds; Spectrum=$spectrum; Proceeds=$saleProceeds; Impairment=$impairment
        Launches=$launches; LineCount=$lines; ARPU=$arpu; Enterprise=$enterprise; Mobile=$mobile
        Gw=$nameplate; Usage=$use; Billable=$billable; RentPrice=$price; OrbitalGw=$orbitalBillable
        SpaceRevenue=$spaceSale; NetworkRevenue=$networkSale; SIRevenue=$siSales
        Revenue=$spaceSale+$networkSale+$siSales; EBIT=$space.EBIT+$network.EBIT+$si.EBIT
        DA=$space.DA+$network.DA+$si.DA; Amort=$si.Amort
        Capex=$space.Capex+$network.Capex+$si.Capex; SBC=$space.SBC+$network.SBC+$si.SBC
    }
}

function Opening-SpaceX {
    @{ Cash=$OperatingCash; Fixed=$FixedAssetsSep+($Q4Capex-($Q4DA-[decimal]'.34'))*$Q4Elapsed
       Intangibles=$IntangiblesSep-[decimal]'.34'*$Q4Elapsed
       Other=$SepOther+$GoodwillSep+$SpectrumAdvance2026*$Q4Elapsed; WC=$WorkingCapitalSep+$Quarter.WorkingCapitalInvestment*$Q4Elapsed
       Payable=$CapitalPayableSep; Debt=$DebtSep; Apollo=[decimal]0; NOL=$UsableNol; Credits=$UsableCredits }
}

function Capital([hashtable]$state) {
    $state.Cash+$state.Fixed+$state.Intangibles+$state.Other+$state.WC-$state.Payable
}

function Cash-Tax([decimal]$earnings, [decimal]$ebitda, [decimal]$interest, [hashtable]$state, [decimal]$timing=0) {
    $disallowedInterest = MaxD 0 ($interest-(MaxD 0 $ebitda)*[decimal]'.30')
    $taxableIncome = $earnings+$disallowedInterest+$timing
    $positiveIncome = MaxD 0 $taxableIncome
    if ($positiveIncome -eq 0) {
        $state.NOL += (MaxD 0 (-$taxableIncome))*[decimal]'.6'
        return [decimal]'.18'
    }
    $nolUsed = MinD $state.NOL ($positiveIncome*[decimal]'.75'*[decimal]'.80')
    $state.NOL -= $nolUsed
    $taxBeforeCredits = $positiveIncome*$TaxRate-$nolUsed*[decimal]'.21'
    $creditsUsed = MinD $state.Credits (MaxD 0 ($taxBeforeCredits-$positiveIncome*$TaxMinimum))
    $state.Credits -= $creditsUsed
    MaxD ([decimal]'.18') ($taxBeforeCredits-$creditsUsed)
}

function Forecast([hashtable]$path, [hashtable]$a, [bool]$noBorrow, [bool]$freeze, [bool]$integration) {
    $state = Opening-SpaceX
    $equity = (Capital $state)-$state.Debt
    $lastSales = [decimal]47.933
    $fadeYear = if ($path.Years -eq 20) { 15 } else { 5 }
    $frozen = $null
    $bonusBuckets = [decimal[]]::new($path.Years)
    for ($p = 1; $p -le $path.Years; $p++) {
        $o = SpaceX-Operating $path $p $a
        $q1Revenue = [decimal]0
        if ($p -eq 1) {
            $lastFiscal = @{ Revenue=0; DA=2; Capex=3; SBC=4 }
            $quarterCostLines = @{ Costs=0; RD=1; SGA=2 }
            foreach ($division in 'Space','Network','SI') {
                $q1Revenue += $o[$division].Revenue*$Q1RevenueShares[$division]
                foreach ($metric in $lastFiscal.Keys) {
                    $fourthQuarterShare = if ($metric -eq 'Revenue') { $Q4RevenueShares[$division] } else { [decimal]'.25' }
                    $fraction = [decimal]1-$fourthQuarterShare*$NextQ4Excluded
                    $o[$division][$metric] = $o[$division][$metric]*$fraction+[decimal]$Quarter[$division][$lastFiscal[$metric]]*$Q4Remaining
                }
                foreach ($metric in $quarterCostLines.Keys) {
                    $o[$division][$metric]=$o[$division][$metric]*([decimal]1-[decimal]'.25'*$NextQ4Excluded)+[decimal]$Q4Costs[$division][$quarterCostLines[$metric]]*$Q4Remaining
                }
                $segment=$o[$division]
                $segment.EBIT=$segment.Revenue-$segment.Costs-$segment.RD-$segment.SGA-$segment.SBC-$segment.DA
            }
            $o.Amort = $o.Amort*$P1FiscalFraction+[decimal]'.34'*$Q4Remaining
            foreach ($metric in $lastFiscal.Keys) { $o[$metric] = $o.Space[$metric]+$o.Network[$metric]+$o.SI[$metric] }
            $o.EBIT=$o.Space.EBIT+$o.Network.EBIT+$o.SI.EBIT
            $o.SpaceRevenue=$o.Space.Revenue; $o.NetworkRevenue=$o.Network.Revenue; $o.SIRevenue=$o.SI.Revenue
        }
        $dealCost = [decimal]0
        if ($integration -and ($p -eq 2 -or $p -eq 3)) { $dealCost = $MergerExpenses[$p-2]; $o.EBIT -= $dealCost }
        $targetWC = $o.TargetWC
        $targetPayables = $o.TargetPayable
        if ($p -eq $fadeYear) {
            $frozen = @{Margin=$o.EBIT/$o.Revenue; DA=$o.DA/$o.Revenue; Capex=$o.Capex/$o.Revenue
                WC=$targetWC/$o.Revenue; Payable=$targetPayables/$o.Revenue; Amort=$o.Amort/$o.Revenue}
        }
        if ($freeze -and $p -gt $fadeYear) {
            $o.EBIT=$o.Revenue*$frozen.Margin; $o.DA=$o.Revenue*$frozen.DA; $o.Capex=$o.Revenue*$frozen.Capex; $o.Amort=$o.Revenue*$frozen.Amort
            $targetWC=$o.Revenue*$frozen.WC; $targetPayables=$o.Revenue*$frozen.Payable
        }
        $wc = $targetWC-$state.WC-($targetPayables-$state.Payable)
        $investment = $o.Capex-$o.DA+$wc+$o.Other
        $draw = [decimal]0; $repay = [decimal]0
        if (-not $noBorrow) {
            if ($p -eq 1) { $draw = $ApolloPrincipal }
            if ($p -le 6) {
                $fraction = if ($p -eq 1) { [decimal]'.55' } elseif ($p -eq 6) { [decimal]'.45' } else { [decimal]1 }
                $repay = MinD ($state.Apollo+$draw) ($ApolloPrincipal/$ApolloLife*$fraction)
            }
        }
        $borrow = [decimal]0
        if (-not $noBorrow) {
            $nonApollo = $Leverage*($investment-$draw)
            $borrow = (MaxD (-($state.Debt-$state.Apollo)) $nonApollo)+$draw-$repay
        }
        $openDebt = $state.Debt
        $debtRate = if ($p -eq 1) { $InitialDebtRate } else { $a.DebtCost }
        $interest = ($openDebt-$state.Apollo)*$debtRate+$state.Apollo*$ApolloRate
        $pretax = $o.EBIT-$interest
        $taxTiming = [decimal]0
        if ($p -le 2) {
            $bonusBuckets[$p-1] = (MaxD 0 ($o.SI.Capex-$(if ($p -eq 1) { $ApolloPrincipal } else { [decimal]0 })))*$EarlyBonusEligibleShare
            $taxTiming -= $bonusBuckets[$p-1]
        }
        for ($vintage = [int](MaxD 0 ($p-$BonusReversalYears-1)); $vintage -lt $p-1; $vintage++) {
            $taxTiming += $bonusBuckets[$vintage]/[decimal]$BonusReversalYears
        }
        $tax = Cash-Tax $pretax ($o.EBIT+$o.DA) $interest $state $taxTiming
        $ni = $pretax-$tax
        $owner = $ni-$investment+$borrow
        $state.Fixed += $o.Capex-($o.DA-$o.Amort)-$o.Proceeds-$o.Impairment
        $state.Intangibles += $o.Spectrum-$o.Amort
        if ($p -eq 1) {
            $spectrumReclass = $SpectrumAlreadyPaid+$SpectrumAdvance2026*$Q4Elapsed
            $state.Other -= $spectrumReclass
            $state.Intangibles += $spectrumReclass
        }
        if ($state.Intangibles -lt 0) { $state.Fixed += $state.Intangibles; $state.Intangibles=[decimal]0 }
        $state.WC=$targetWC; $state.Payable=$targetPayables
        $state.Debt += $borrow; $state.Apollo += $draw-$repay
        $equity += $ni-$o.Impairment-$owner
        $capital = Capital $state
        if ((MaxD ($capital-$state.Debt-$equity) ($equity+$state.Debt-$capital)) -gt [decimal]'.0000001') { throw "Balance-sheet break, period $p" }
        [pscustomobject]@{
            Period=$p; End=$ValuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue=$o.Revenue; SpaceRev=$o.SpaceRevenue; ConnRev=$o.NetworkRevenue; SIRev=$o.SIRevenue; TeslaRev=[decimal]0
            SpaceEBIT=$o.Space.EBIT; ConnEBIT=$o.Network.EBIT; SIEBIT=$o.SI.EBIT; TeslaEBIT=[decimal]0
            EBIT=$o.EBIT; Margin=$o.EBIT/$o.Revenue; Growth=$o.Revenue/$lastSales-[decimal]1; SBC=$o.SBC; DA=$o.DA; Capex=$o.Capex; WCInv=$wc; OtherInv=$o.Other
            Interest=$interest; Tax=$tax; NetIncome=$ni; ReportedNI=$pretax-(MaxD ([decimal]'.18') ($pretax*$TaxRate))-$o.Impairment; Borrow=$borrow; OwnerCF=$owner
            Cash=$state.Cash; Fixed=$state.Fixed; Intangibles=$state.Intangibles; OtherAssets=$state.Other; CloseWC=$state.WC; CapPay=$state.Payable
            Invested=$capital; Debt=$state.Debt; OpenDebt=$openDebt; Apollo=$state.Apollo; OpEquity=$equity; NOL=$state.NOL; Credits=$state.Credits
            Launches=$o.Launches; Lines=$o.LineCount; ARPU=$o.ARPU; Enterprise=$o.Enterprise; Mobile=$o.Mobile
            Gw=$o.Gw; Use=$o.Usage; Billable=$o.Billable; RentPrice=$o.RentPrice; OrbitalGw=$o.OrbitalGw; DealCost=$dealCost
            SpaceCost=$o.Space.Costs; SpaceRD=$o.Space.RD; SpaceSGA=$o.Space.SGA; SpaceDA=$o.Space.DA; SpaceCapex=$o.Space.Capex; SpaceSBC=$o.Space.SBC
            ConnCost=$o.Network.Costs; ConnRD=$o.Network.RD; ConnSGA=$o.Network.SGA; ConnDA=$o.Network.DA; ConnCapex=$o.Network.Capex; ConnSBC=$o.Network.SBC
            SICost=$o.SI.Costs; SIRD=$o.SI.RD; SISGA=$o.SI.SGA; SIDA=$o.SI.DA; SICapex=$o.SI.Capex; SISBC=$o.SI.SBC
            LeaseDraw=$draw; LeaseRepayment=$repay; Spectrum=$o.Spectrum; SaleProceeds=$o.Proceeds; Impairment=$o.Impairment; FY27Q1Revenue=$q1Revenue; TaxTiming=$taxTiming
        }
        $lastSales = $o.Revenue
    }
}

function Forecast-Tesla([hashtable]$a, [bool]$noBorrow, [bool]$freeze) {
    $state = $TeslaStart.Clone()
    $state.Other=$TeslaStart.BaseOther; $state.Apollo=[decimal]0; $state.NOL=[decimal]0; $state.Credits=$TeslaCredit
    $equity=(Capital $state)-$state.Debt
    $frozen = $null
    for ($p=2; $p -le 10; $p++) {
        $i=$p-1
        $vehicles=[decimal]$TeslaVehicles[$i]; $price=[decimal]$TeslaVehiclePrice[$i]; $storage=[decimal]$TeslaStorageGwh[$i]
        $carSales=$vehicles*$price
        $energy=$storage*$TeslaStoragePrice
        $service=[decimal]$TeslaServices[$i]
        $sales=$carSales+$energy+$service
        $factoryCost=$vehicles*[decimal](@(0,32.4,32.0,31.9,32.5,32.0,31.95,31.9,31.9,31.9)[$i])
        $da=$sales*[decimal]'.062'
        $sbc=$sales*$TeslaSbcRate
        $rnd=$sales*[decimal]'.06'; $sga=$sales*[decimal]'.051'
        $cost=$factoryCost+$energy*[decimal]'.58'+$service*[decimal]'.815'
        $ebit=$sales-$cost-$sbc-$rnd-$sga-$da
        $capex=$da+$vehicles*[decimal]$TeslaCapacityOutlayPerMillionVehicles[$i]+$storage*[decimal]$TeslaCapacityOutlayPerGwh[$i]+[decimal]$TeslaFactoryAndComputeRamp[$i]
        $targetWC=-$sales*[decimal]'.042'; $payable=$capex*[decimal]'.15'
        if ($p -eq 5) { $frozen=@{Margin=$ebit/$sales;DA=$da/$sales;Capex=$capex/$sales;WC=$targetWC/$sales;Pay=$payable/$sales} }
        if ($freeze -and $p -gt 5) { $ebit=$sales*$frozen.Margin; $da=$sales*$frozen.DA; $capex=$sales*$frozen.Capex; $targetWC=$sales*$frozen.WC; $payable=$sales*$frozen.Pay }
        $wc=$targetWC-$state.WC-($payable-$state.Payable)
        $inv=$capex-$da+$wc
        $borrow=if ($noBorrow) {[decimal]0} else {MaxD (-$state.Debt) ($Leverage*$inv)}
        $openDebt=$state.Debt
        $interest=$openDebt*$a.DebtCost
        $tax=Cash-Tax ($ebit-$interest) ($ebit+$da) $interest $state
        $ni=$ebit-$interest-$tax; $owner=$ni-$inv+$borrow
        $state.Fixed+=$capex-$da; $state.WC=$targetWC; $state.Payable=$payable; $state.Debt+=$borrow
        $equity+=$ni-$owner
        $capital=Capital $state
        if ((MaxD ($capital-$state.Debt-$equity) ($equity+$state.Debt-$capital)) -gt [decimal]'.0000001') { throw "Tesla balance-sheet break, period $p" }
        [pscustomobject]@{
            Period=$p; Revenue=$sales; EBIT=$ebit; SBC=$sbc; DA=$da; Capex=$capex; WCInv=$wc; OtherInv=[decimal]0
            Interest=$interest; Tax=$tax; NetIncome=$ni; ReportedNI=$ni; Borrow=$borrow; OwnerCF=$owner
            Cash=$state.Cash; Fixed=$state.Fixed; Intangibles=$state.Intangibles; OtherAssets=$state.Other; CloseWC=$state.WC; CapPay=$state.Payable
            Invested=$capital; Debt=$state.Debt; OpenDebt=$openDebt; OpEquity=$equity; NOL=$state.NOL; Credits=$state.Credits
            Vehicles=$vehicles; StorageGWh=$storage; AutoRevenue=$carSales; EnergyRevenue=$energy; ServiceRevenue=$service
            AutoEnergyServiceCost=$cost; TeslaRD=$rnd; TeslaSGA=$sga
        }
    }
}

function Terminal($last, [decimal]$rate, [decimal]$g, [decimal]$returnOnCapital, [decimal]$rateOnDebt, [bool]$noBorrow) {
    $growth=[decimal]1+$g
    $terminalSales=$last.Revenue*$growth
    $ebit=$last.EBIT*$growth
    $nopat=$ebit*([decimal]1-$TaxRate)
    $interest=$last.Debt*$rateOnDebt
    $ni=($ebit-$interest)*([decimal]1-$TaxRate)
    $reinvestRate=$g/$returnOnCapital
    $inv=$reinvestRate*$nopat
    $funding=if ($noBorrow) { [decimal]0 } else { $Leverage*$inv }
    $owner=$ni-$inv+$funding
    $forecastWC=($last.CloseWC-$last.CapPay)*$g
    $forecastOther=(MaxD 0 $last.OtherInv)*$growth
    $impliedCapex=$last.DA*$growth+$inv-$forecastWC-$forecastOther
    @{Revenue=$terminalSales; EBIT=$ebit; Interest=$interest; NOPAT=$nopat; NI=$ni; R=$returnOnCapital
      ReinvestRate=$reinvestRate; Investment=$inv; Borrow=$funding; Owner=$owner; Value=$owner/($rate-$g)
      Capex=$impliedCapex; WC=$forecastWC; Other=$forecastOther}
}

function Combine-Rows($parent, $tesla) {
    $p = $parent.PSObject.Copy()
    foreach ($name in 'Revenue','EBIT','SBC','DA','Capex','WCInv','OtherInv','Interest','Tax','NetIncome','ReportedNI','Borrow','OwnerCF','Cash','Fixed','Intangibles','OtherAssets','CloseWC','CapPay','Invested','Debt','OpenDebt','OpEquity','NOL','Credits') {
        $p.$name += $tesla.$name
    }
    $p.TeslaRev=$tesla.Revenue; $p.TeslaEBIT=$tesla.EBIT; $p.Margin=$p.EBIT/$p.Revenue
    $p
}

function Value-Case([string]$id, [hashtable]$a, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
    $path=$Paths[$id]
    if ($id -eq 'H') {
        $discount=Compound ([decimal]1+$rate) 3
        return [pscustomobject]@{ID=$id;Name=$path.Name;Weight=$path.Weight;Value=$DistressRecovery/$discount/$ShareCount;Unfloored=$DistressUnfloored/$discount/$ShareCount;Rows=@();Tesla=@()}
    }
    $g=$a.TerminalGrowth
    $returnOnCapital=$rate
    if ($path.Moat) { $returnOnCapital+=$a.MoatReturnPremium }
    $parent=@(Forecast $path $a $noBorrow $freeze $false)
    $term=Terminal $parent[-1] $rate $g $returnOnCapital $a.DebtCost $noBorrow
    $share=[decimal]1; $teslaRows=@(); $display=$parent
    $prePv=[decimal]0; $postPv=[decimal]0; $termPv=[decimal]0; $mergerAssetPv=[decimal]0; $allocationParent=[decimal]0; $allocationTesla=[decimal]0
    $df=[decimal]1
    if ($path.Tesla) {
        $teslaRows=@(Forecast-Tesla $a $noBorrow $freeze)
        $withCosts=@(Forecast $path $a $noBorrow $freeze $true)
        $incoming=Terminal $teslaRows[-1] $rate $g $rate $a.DebtCost $noBorrow
        $valueParent=$term.Value/(Compound ([decimal]1+$rate) ($path.Years-1))
        $valueTesla=$TeslaStart.Excess+$incoming.Value/(Compound ([decimal]1+$rate) ($path.Years-1))
        $dfAtClose=[decimal]1
        for ($i=1; $i -lt $path.Years; $i++) {
            $dfAtClose/=[decimal]1+$rate
            $valueParent+=$parent[$i].OwnerCF*$dfAtClose
            $valueTesla+=$teslaRows[$i-1].OwnerCF*$dfAtClose
        }
        $valueParent+=$Excess*([decimal]1+$rate)
        $allocationParent=MaxD ([decimal]'.01') $valueParent
        $allocationTesla=MaxD ([decimal]'.01') $valueTesla
        $share=MinD 1 ($allocationParent/($allocationParent+$allocationTesla)*$a.MergerAllocation)
        $display=@($withCosts[0]; for ($i=1; $i -lt $path.Years; $i++) { Combine-Rows $withCosts[$i] $teslaRows[$i-1] })
        $term=Terminal $display[-1] $rate $g $returnOnCapital $a.DebtCost $noBorrow
        $mergerAssetPv=$TeslaStart.Excess/([decimal]1+$rate)
    }
    for ($i=0; $i -lt $path.Years; $i++) {
        $df/=[decimal]1+$rate
        $entry=$display[$i]
        if ($i -eq 0) { $prePv=$entry.OwnerCF*$df } else { $postPv+=$entry.OwnerCF*$df; $entry.Growth=$entry.Revenue/$display[$i-1].Revenue-[decimal]1 }
    }
    $termPv=$term.Value*$df
    $net=$prePv+($postPv+$termPv+$mergerAssetPv+$Excess)*$share
    [pscustomobject]@{ID=$id;Name=$path.Name;Weight=$path.Weight;Value=(MaxD 0 $net)/$ShareCount;Unfloored=$net/$ShareCount
        Equity=$net; PVOwner=$prePv+$postPv*$share; PVTerm=$termPv*$share; Assets=($Excess+$mergerAssetPv)*$share
        Share=$share; MergerParent=$allocationParent; MergerTesla=$allocationTesla; Terminal=$term; Rows=$display; Tesla=$teslaRows; Parent=$parent; Fade=if($path.Years -eq 20){15}else{5}}
}

function Weighted($cases) {
    $value=[decimal]0
    foreach($case in $cases) { $value += $case.Weight*$case.Value }
    $value
}
function Model([hashtable]$a, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
    foreach($id in $Paths.Keys) { Value-Case $id $a $rate $noBorrow $freeze }
}
function S([decimal]$value, [int]$places=2) { $value.ToString("F$places", [cultureinfo]'en-US') }

$settings=New-Settings $Override
$base=@(Model $settings $R $false $false)
$weightCheck=[decimal]0
foreach($case in $base){ $weightCheck+=$case.Weight }
if ($weightCheck -ne [decimal]1) { throw 'Probability check failed.' }
"Rate=$R // L=$Leverage // September capital=$SepCapital // Excess at valuation=$Excess // Owner shares=$ShareCount"
"Q4 elapsed=$Q4Elapsed // 2027 weight=$P1FiscalFraction // Q4 capex=$Q4Capex // Q4 CFO=$Q4CashFromOps // Reserved cash=$RestrictedCash"
"FY25 ending-capital ROIC=$([decimal]'-2.589'/([decimal]'2.573'+[decimal]'38.752'+[decimal]'22.896'-([decimal]'24.747'-$OperatingCash+[decimal]'1.637'))) // LTM ending-capital ROIC=$([decimal]'-.668'/$SepCapital)"
"Historical incremental Connectivity NOPAT / FY24-25 gross cash capex=$(([decimal]'4.423'-[decimal]'.469')*([decimal]1-$TaxRate)/([decimal]'3.498'+[decimal]'4.178'))"
"IREN signed five-year rent/critical IT GW=$([decimal]'9.7'/[decimal]5/[decimal]'.2') // equipment cost per critical IT GW=$([decimal]'5.8'/[decimal]'.2')"
"Weighted value=$(S (Weighted $base) 5)"
if ($SummaryOnly) { $base | Select-Object ID,Weight,Value,Unfloored; return }

if ($Screen) {
    $screening=foreach($key in $Assumptions.Keys) {
        $spec=$Assumptions[$key]
        $lo=$settings.Clone(); $lo[$key]=$spec.Low
        $hi=$settings.Clone(); $hi[$key]=$spec.High
        $vlo=Weighted @(Model $lo $R $false $false)
        $vhi=Weighted @(Model $hi $R $false $false)
        [pscustomobject]@{Assumption=$key; Value=$settings[$key]; Low=$spec.Low; High=$spec.High; WeightedLow=$vlo; WeightedHigh=$vhi
            Span=MaxD ($vlo-$vhi) ($vhi-$vlo); Outcomes=$spec.Applies}
    }
    $screening | Sort-Object Span -Descending | Export-Csv (Join-Path $PSScriptRoot '02-model-screen.csv') -NoTypeInformation
    $screening | Sort-Object Span -Descending | Format-Table -AutoSize
    return
}

$sDown=@(Model $settings ($R-[decimal]'.01') $false $false)
$sUp=@(Model $settings ($R+[decimal]'.01') $false $false)
$sDebt=@(Model $settings $R $true $false)
$sFade=@(Model $settings $R $false $true)
$summaries=for($i=0;$i -lt $base.Count;$i++) {
    $case=$base[$i]
    [pscustomobject]@{ID=$case.ID;Name=$case.Name;Weight=$case.Weight;Value=$case.Value;Unfloored=$case.Unfloored;PVExplicit=$case.PVOwner;PVTerminal=$case.PVTerm;Assets=$case.Assets
        RateDown=$sDown[$i].Value;RateUp=$sUp[$i].Value;NoBorrow=$sDebt[$i].Value;NoFade=$sFade[$i].Value
        LastMargin=$case.Rows[-1].Margin; LastGrowth=$case.Rows[-1].Growth; TerminalReturn=$case.Terminal.R; ReinvestmentRate=$case.Terminal.ReinvestRate
        TerminalNOPAT=$case.Terminal.NOPAT;TerminalNetInvestment=$case.Terminal.Investment;TerminalOwnerCF=$case.Terminal.Owner
        TerminalRevenue=$case.Terminal.Revenue;TerminalEBIT=$case.Terminal.EBIT;TerminalNI=$case.Terminal.NI;TerminalInterest=$case.Terminal.Interest
        TerminalBorrow=$case.Terminal.Borrow;TerminalCapex=$case.Terminal.Capex;LastCapex=$case.Rows[-1].Capex;LastDA=$case.Rows[-1].DA
        P5Rev=$case.Rows[4].Revenue;P10Rev=$case.Rows[9].Revenue;LegacyOwnership=$case.Share;MergerParentAtClose=$case.MergerParent;MergerTeslaAtClose=$case.MergerTesla}
}
$summaries | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
"Sensitivity weighted: $(S (Weighted $sDown)), $(S (Weighted $sUp)), $(S (Weighted $sDebt)), $(S (Weighted $sFade))"
$summaries | Format-Table ID,Weight,Value,Unfloored,RateDown,RateUp,NoBorrow,NoFade,LastMargin,LastGrowth,P5Rev,P10Rev -AutoSize
$linesOut=[Collections.Generic.List[string]]::new()
foreach ($case in $base) {
    if ($case.ID -eq 'H') { continue }
    $case.Rows | Export-Csv (Join-Path $PSScriptRoot "02-model-$($case.ID)-schedule.csv") -NoTypeInformation
    if ($case.Tesla.Count -gt 0) { $case.Tesla | Export-Csv (Join-Path $PSScriptRoot "02-model-$($case.ID)-tesla.csv") -NoTypeInformation }
    $linesOut.Add("### $($case.ID) $($case.Name)")
    $linesOut.Add('')
    $linesOut.Add('| P | Space | Starlink | SI | Tesla | EBIT | NI | D&A | Capex | Change in WC | Other | Net borrow | Owner CF | Net op. capital | Debt | Op. equity |')
    $linesOut.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($row in $case.Rows) {
        $fields=foreach($name in 'SpaceRev','ConnRev','SIRev','TeslaRev','EBIT','NetIncome','DA','Capex','WCInv','OtherInv','Borrow','OwnerCF','Invested','Debt','OpEquity') { S $row.$name 1 }
        $linesOut.Add("| $($row.Period) | $($fields -join ' | ') |")
    }
    $linesOut.Add('')
}
$linesOut | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
