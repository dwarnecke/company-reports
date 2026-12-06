param([switch]$Full)

# USD millions, millions of shares, and thousands of miles per active truck.
# Published sources and input judgments are documented in the stage 05 report.
$valuationDate = [datetime]::new(2026, 12, 1)
[decimal]$treasury = .0493
[decimal]$erp = .0462
[decimal]$legalA = 1730.329427
[decimal]$legalB = 290.118430
[decimal]$sponsors = 5
[decimal]$rsu = 109
[decimal]$options = 77
[decimal]$originalDenominator = 2167.45957575
[decimal[]]$hist25 = @(3,17,-901,-816,30,31,-9,67,188,-581,745,142,79,29,56)
[decimal[]]$hist24 = @(0,0,-786,-748,21,34,-22,-3,144,-611,676,110,2,-24,62)
[decimal[]]$hist23 = @(0,0,-835,-796,21,15,1,22,160,-598,716,119,7,-20,59)
[decimal[]]$interim26 = @(6,21,-767,-727,18,92,-2,2,160,-554,609,143,67,-4,44)
[decimal[]]$interim25 = @(2,11,-663,-610,17,23,-6,46,140,-435,551,103,66,12,41)
[decimal[]]$fy25Balance = @(2343,1459,203,19)
[decimal[]]$fy24Balance = @(2138,1223,263,48)
[decimal[]]$fy23Balance = @(2235,1348,250,24)
[decimal[]]$odfl = @(1361.045,1361.308,337.605,4311.057,39.995,120.091,4244.588,59.987,108.437)
[decimal]$liquidAtFiling = 141 + 893
[decimal]$minCash = 100
[decimal]$prevaluationFraction = 2 / [decimal]3
[decimal]$q4GuidedUse = 250
[decimal]$q4AwardTax = 23
[decimal]$q4PpeSpend = 60
[decimal]$q4PpeDep = 8
[decimal]$q3Ppe = 189
[decimal]$openingLegacyTech = 617
[decimal]$openingFixedAssets = $minCash + 17 + 81 + 42
[decimal]$openingFixedLiabs = 80 + 8
[decimal]$openingCurrentAssets = 27
[decimal]$openingCurrentLiabs = 100
[decimal]$openingDebt = 0
[decimal[]]$december = @(1.35,4,70,17,24)
[decimal]$fedRate = .21
[decimal]$stateRate = .03
[decimal]$minimumFedRate = .15
[decimal]$fsNolUseLimit = .80
[decimal]$minimumTaxThreshold = 1000
[decimal]$fedNolReported = 2688
[decimal]$reportedFederalCredits = 248
[decimal]$q3OperatingLoss = 257
[decimal]$q3NetLoss = 234
[decimal]$lossRetention = .85
[decimal[]]$assetRunoff = @(22,18,14,10,7,3,0,0,0,0)
[decimal[]]$nationalLiabRunoff = @(90,74,60,45,30,15,0,0,0,0)
[decimal[]]$regionalLiabRunoff = @(65,48,35,22,12,6,0,0,0,0)
[decimal[]]$reinforceRamp = @(0,.15,.30,.45,.60,.72,.83,.91,.96,1)
[decimal[]]$probabilities = @(.20,.40,.25,.15)
[decimal]$distressTradingUse = 780
[decimal]$distressEquipmentRecovery = 220 * [decimal]0.30
[decimal]$distressRestrictedRecovery = 17 * [decimal]0.50
[decimal]$distressIpProceeds = 20
[decimal[]]$distressClaims = @(108,45,20,75)
[int]$distressYears = 2
$cases = @(
    @{Id='A'; Input='protected'; Growth=[decimal]0.035; OriginalR=[decimal]0.18; Nwc=[decimal]0.05; Weigh=@(5600,14000); WeighMiles=@(7000,20000)}
    @{Id='B'; Input='competitive'; Growth=[decimal]0.03; OriginalR=$null; Nwc=[decimal]0.06; Weigh=@(2200,5000); WeighMiles=@(4000,10000)}
    @{Id='C'; Input='regional'; Growth=[decimal]0.025; OriginalR=$null; Nwc=[decimal]0.04; Weigh=@(350,750); WeighMiles=@(250,600)}
)

$ErrorActionPreference = 'Stop'
function Sum-Decimal([decimal[]]$Values) {
    [decimal]$total = 0
    foreach ($value in $Values) { $total += $value }
    $total
}

function Discount([decimal]$Rate, [int]$P) {
    [decimal]$factor = 1
    for ($i=0; $i -lt $P; $i++) { $factor *= 1+$Rate }
    $factor
}

if (([decimal]121/(Discount .1 2)) -ne 100) { throw 'Known discount example failed.' }
if ((Sum-Decimal $probabilities) -ne 1) { throw 'Probability total failed.' }

$r = $treasury + $erp
$openingCash = $liquidAtFiling - ($q4GuidedUse+$q4AwardTax)*$prevaluationFraction
$excessAssets = $openingCash - $minCash
$latestIc = $openingFixedAssets + $q3Ppe + $openingLegacyTech + $openingCurrentAssets - $openingFixedLiabs - $openingCurrentLiabs
$loanShare = $openingDebt/$latestIc
$grossDilutedShares = $legalA+$legalB-$sponsors+$rsu+$options
$openingPpe = $q3Ppe+$q4PpeSpend-$december[4]-$q4PpeDep*$prevaluationFraction
$preValLoss = $q3OperatingLoss*$prevaluationFraction
$openingNol = [decimal]0.8*$fedNolReported+$lossRetention*(-$interim26[3]+$preValLoss)
$openingFinancialNol = -$hist23[3]-$hist24[3]-$hist25[3]-$interim26[3]+$q3NetLoss*$prevaluationFraction
$openingCredits = $reportedFederalCredits/2
$metricNames = @('Sales','CostOfSales','EBIT','NetIncome','Depreciation','Capex','AssetMovement','LiabilityMovement','SBC','CFO','RD','SGA','Withholding','Derivative','OtherIncome')
$ltm = [ordered]@{}
for ($i=0; $i -lt $metricNames.Count; $i++) {
    $ltm[$metricNames[$i]] = $hist25[$i]+$interim26[$i]-$interim25[$i]
}
$ltm.Gross = $ltm.Sales-$ltm.CostOfSales
$ltm.WorkingCapitalInvestment = -($ltm.AssetMovement+$ltm.LiabilityMovement)
$ltm.NormalizedNI = $ltm.NetIncome-$ltm.Derivative-$ltm.OtherIncome
$ltm.OwnerCashflowProxy = $ltm.NormalizedNI+$ltm.Depreciation-$ltm.Capex-$ltm.WorkingCapitalInvestment
$ltm.CFOAfterCapex = $ltm.CFO-$ltm.Capex
$ltm.CFOAfterWithholding = $ltm.CFOAfterCapex-$ltm.Withholding
if ($ltm.Gross-$ltm.RD-$ltm.SGA -ne $ltm.EBIT -or $ltm.NormalizedNI -ne $ltm.EBIT) { throw 'Historical income bridge failed.' }
$ic23 = $fy23Balance[0]-$fy23Balance[1]+$minCash-$fy23Balance[2]+$fy23Balance[3]
$ic24 = $fy24Balance[0]-$fy24Balance[1]+$minCash-$fy24Balance[2]+$fy24Balance[3]
$ic25 = $fy25Balance[0]-$fy25Balance[1]+$minCash-$fy25Balance[2]+$fy25Balance[3]
$odflReturn = $odfl[0]*(1-$odfl[2]/$odfl[1])/(($odfl[3]+$odfl[4]-$odfl[5]+$odfl[6]+$odfl[7]-$odfl[8])/2)

# Read only the raw commercial driver CSVs. All model arithmetic below is independent.
$driverText = Get-Content (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
foreach ($case in $cases) {
    $pattern = '(?ms)^\$' + $case.Input + " = @'\r?\n(?<rows>.*?)\r?\n'@"
    $match = [regex]::Match($driverText,$pattern)
    if (-not $match.Success) { throw "Missing driver inputs for $($case.Id)." }
    $rows = @($match.Groups['rows'].Value | ConvertFrom-Csv)
    if ($rows.Count -ne 10) { throw 'Incomplete commercial drivers.' }
    $case.Drivers = @(for ($i=0; $i -lt 10; $i++) {
        $d = $rows[$i]
        $unitMiles = [decimal]$d.Dmi
        $development = [decimal]$d.Rd
        if ($case.Id -eq 'B') { $unitMiles -= $unitMiles*10/220*$reinforceRamp[$i] }
        if ($case.Id -eq 'C') { $development += 10*$reinforceRamp[$i] }
        [pscustomobject]@{
            HaulMiles=[decimal]$d.T*[decimal]$d.Tmi/1000
            DriverMiles=[decimal]$d.D*$unitMiles/1000
            HaulTrucks=[decimal]$d.T; DriverTrucks=[decimal]$d.D
            HaulFee=[decimal]$d.Tr; DriverFee=[decimal]$d.Dr
            HaulCost=[decimal]$d.Tcost; DriverCost=[decimal]$d.Dcost; Service=[decimal]$d.Service
            RD=$development; Admin=[decimal]$d.Sga; Capex=[decimal]$d.Capex
        }
    })
}

function Audit-GoingConcern($Case, [decimal]$Rate, [decimal]$DebtShare, [bool]$Freeze, [bool]$UseCompetitiveTerminal, [bool]$UseFinancialNol, [decimal]$Shares, [decimal]$StartingFinancialNol=$openingFinancialNol) {
    $operatingRows = @(for ($i=0; $i -lt 10; $i++) {
        $d = $Case.Drivers[$i]
        $stub = [decimal]($i -eq 0)
        [pscustomobject]@{
            HaulRevenue=$d.HaulMiles*$d.HaulFee+$stub*$december[0]
            DriverRevenue=$d.DriverMiles*$d.DriverFee
            Miles=$d.HaulMiles+$d.DriverMiles
            Variable=$d.HaulMiles*$d.HaulCost+$d.DriverMiles*$d.DriverCost
            Support=$d.Service+$stub*$december[1]
            RD=$d.RD+$stub*$december[2]
            Admin=$d.Admin+$stub*$december[3]
            Equip=$d.Capex+$stub*$december[4]
            TechWeight=if ($i -lt 8) { [decimal]1 } elseif ($i -eq 8) { 7/[decimal]12 } else { [decimal]0 }
        }
    })
    [decimal]$totalLegacyWeight = Sum-Decimal @($operatingRows | ForEach-Object { ($_.HaulRevenue+$_.DriverRevenue)*$_.TechWeight })
    $baseNwc = $openingCurrentAssets-$openingCurrentLiabs
    $ppe = $openingPpe
    $tech = $openingLegacyTech
    $debt = $openingDebt
    $bookEquity = $openingFixedAssets+$ppe+$tech+$baseNwc-$openingFixedLiabs-$debt
    $regularNol = $openingNol
    $financialNol = $StartingFinancialNol
    $credits = $openingCredits
    $history = [System.Collections.Generic.List[decimal]]::new()
    $currentLiabRunoff = if ($Case.Id -eq 'C') { $regionalLiabRunoff } else { $nationalLiabRunoff }
    [decimal]$cumFlow = 0
    [decimal]$peakFunding = 0
    [decimal]$largestResidual = 0
    [decimal]$lastRevenue = 0
    $periods = @(for ($i=0; $i -lt 10; $i++) {
        $row = $operatingRows[$i]
        $year = $i+1
        $sales = $row.HaulRevenue+$row.DriverRevenue
        $ppeSpend = $row.Equip
        $dep = [decimal]0.16*$ppe+[decimal]0.08*$ppeSpend
        $asset = [decimal]0.12*$sales+$assetRunoff[$i]
        $endNwc = $Case.Nwc*$sales+$assetRunoff[$i]-$currentLiabRunoff[$i]
        $gross = $sales-$row.Variable-$row.Support-[decimal]0.65*$dep
        $operatingProfit = $sales-$row.Variable-$row.Support-$row.RD-$row.Admin-$dep
        if ($year -eq 7) {
            $saved = @($operatingProfit/$sales)
            $saved += @($ppeSpend/$sales)
            $saved += @($dep/$sales)
            $saved += @($endNwc/$sales)
        }
        if ($Freeze -and $year -gt 7) {
            $operatingProfit = $saved[0]*$sales
            $ppeSpend = $saved[1]*$sales
            $dep = $saved[2]*$sales
            $endNwc = $saved[3]*$sales
        }
        $legacyCharge = if ($year -eq 9) { $tech } else { $openingLegacyTech*$sales*$row.TechWeight/$totalLegacyWeight }
        $afsiProxy = $operatingProfit-$legacyCharge
        [decimal]$fsLossUsed = 0
        if ($afsiProxy -lt 0) { $financialNol -= $afsiProxy }
        else {
            $fsLossUsed = [math]::Min($financialNol,$fsNolUseLimit*$afsiProxy)
            $financialNol -= $fsLossUsed
        }
        [decimal]$camt = 0
        [decimal]$tax = 0
        [decimal]$usedNol = 0
        [decimal]$usedCredits = 0
        if ($operatingProfit -lt 0) { $regularNol -= $lossRetention*$operatingProfit }
        else {
            $usedNol = [math]::Min($regularNol,[decimal]0.8*$operatingProfit)
            $regularNol -= $usedNol
            $regular = $fedRate*($operatingProfit-$usedNol)
            if ($history.Count -ge 3) {
                $last3 = $history.GetRange($history.Count-3,3)
                if ((Sum-Decimal $last3)/3 -gt $minimumTaxThreshold) {
                    $camtIncome = if ($UseFinancialNol) { [math]::Max([decimal]0,$afsiProxy-$fsLossUsed) } else { $operatingProfit }
                    $camt = $minimumFedRate*$camtIncome
                }
            }
            $creditRoom = [math]::Max([decimal]0,$regular-$camt)
            $usedCredits = [math]::Min($credits,[math]::Min($regular/2,$creditRoom))
            $credits -= $usedCredits
            $tax = [math]::Max($regular-$usedCredits,$camt)+$stateRate*$operatingProfit
        }
        $history.Add($afsiProxy)
        $ownerIncome = $operatingProfit-$tax
        $nwcChange = $endNwc-$baseNwc
        $newInvestment = $ppeSpend-$dep+$nwcChange
        $newDebt = $DebtShare*$newInvestment
        $ownerFlow = $ownerIncome-$newInvestment+$newDebt
        $cumFlow += $ownerFlow
        $peakFunding = [math]::Max($peakFunding,-$cumFlow)
        $ppe += $ppeSpend-$dep
        $tech -= $legacyCharge
        $debt += $newDebt
        $bookEquity += $ownerIncome-$legacyCharge-$ownerFlow
        $currentLiability = $asset-$endNwc
        $assetTotal = $openingFixedAssets+$asset+$ppe+$tech
        $liabTotal = $openingFixedLiabs+$currentLiability+$debt
        $residual = [math]::Abs($assetTotal-$liabTotal-$bookEquity)
        $largestResidual = [math]::Max($largestResidual,$residual)
        if ($residual -gt [decimal]0.000001) { throw "Balance failed in $($Case.Id) period ${year}. A=$assetTotal L=$liabTotal E=$bookEquity ChangeNwc=$nwcChange PPE=$ppe Tech=$tech Residual=$residual" }
        $revGrowth = if ($year -gt 1) { $sales/$lastRevenue-1 }
        $lastRevenue = $sales
        $baseNwc = $endNwc
        [pscustomobject][ordered]@{
            P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$sales; HaulRevenue=$row.HaulRevenue; DriverRevenue=$row.DriverRevenue; Miles=$row.Miles
            Growth=$revGrowth; Gross=$gross; Rd=$row.RD; Sga=$row.Admin; SBC=($row.RD+$row.Admin)*([decimal]0.22-[decimal]0.01*$year)
            Ebit=$operatingProfit; Margin=$operatingProfit/$sales; LegacyAmort=$legacyCharge; AFSI=$afsiProxy
            Tax=$tax; MinimumFederal=$camt; UsedFederalLoss=$usedNol; RegularNol=$regularNol; UsedCredits=$usedCredits; Credits=$credits
            UsedFinancialLoss=$fsLossUsed; FinancialNol=$financialNol; NormalizedNI=$ownerIncome; ReportedNI=$ownerIncome-$legacyCharge
            Dep=$dep; Capex=$ppeSpend; DeltaNwc=$nwcChange; Nwc=$endNwc; NetInvestment=$newInvestment; Borrowing=$newDebt
            Flow=$ownerFlow; PresentFlow=$ownerFlow/(Discount $Rate $year)
            Ppe=$ppe; Tech=$tech; OperatingAssets=$assetTotal; OperatingLiabs=$liabTotal; CommonEquity=$bookEquity
        }
    })
    $last = $periods[-1]
    $g = $Case.Growth
    $terminalReturn = if ($UseCompetitiveTerminal -or $null -eq $Case.OriginalR) { $Rate } else { $Case.OriginalR }
    if ($g -ge $Rate) { throw 'Invalid terminal spread.' }
    $nextRevenue = $last.Revenue*(1+$g)
    $nextNopat = $nextRevenue*$last.Margin*(1-$fedRate-$stateRate)
    $requiredInvestment = $nextNopat*$g/$terminalReturn
    $terminalOwnerFlow = $nextNopat-$requiredInvestment+$DebtShare*$requiredInvestment
    $terminal = $terminalOwnerFlow/($Rate-$g)
    $explicit = Sum-Decimal $periods.PresentFlow
    $pvTerminal = $terminal/(Discount $Rate 10)
    $equity = $explicit+$pvTerminal+$excessAssets
    $unfloored = $equity/$Shares
    $diagnostics = @(for ($i=0; $i -lt 2; $i++) {
        $index = @(4,9)[$i]
        $d = $Case.Drivers[$index]
        $p = $periods[$index]
        [decimal]$salesTarget = $Case.Weigh[$i]
        [decimal]$mileTarget = $Case.WeighMiles[$i]
        [pscustomobject]@{
            Period=$index+1
            ModelDriverTrucks=$d.DriverTrucks
            DriverTrucksAtWeighSales=($salesTarget-$p.HaulRevenue)/($p.DriverRevenue/$d.DriverTrucks)
            ModelHaulTrucks=$d.HaulTrucks
            HaulTrucksAtWeighSalesAndMiles=(($salesTarget-$mileTarget*$d.DriverFee)/($d.HaulFee-$d.DriverFee))/($d.HaulMiles/$d.HaulTrucks)
        }
    })
    $impliedCapex = $last.Dep*(1+$g)+$requiredInvestment-$last.Nwc*$g
    if ($DebtShare -eq 0 -and $terminalReturn -eq $Rate -and [math]::Abs($terminal-$nextNopat/$Rate) -gt .000001) { throw 'Terminal competitive return identity failed.' }
    [pscustomobject][ordered]@{
        Id=$Case.Id; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; UnflooredEquity=$equity
        P1Revenue=$periods[0].Revenue; P5Revenue=$periods[4].Revenue; P10Revenue=$last.Revenue
        Weigh5Gap=$periods[4].Revenue/[decimal]$Case.Weigh[0]-1; Weigh10Gap=$last.Revenue/[decimal]$Case.Weigh[1]-1
        P5Miles=$periods[4].Miles; P10Miles=$last.Miles; P10Margin=$last.Margin; P10Growth=$last.Growth
        P7Ratios=$saved; P10Ratios=@($last.Margin,($last.Capex/$last.Revenue),($last.Dep/$last.Revenue),($last.Nwc/$last.Revenue))
        R=$terminalReturn; G=$g; P11Revenue=$nextRevenue; P11Nopat=$nextNopat; P11Investment=$requiredInvestment
        P11ImpliedCapex=$impliedCapex; P11CapexRatio=$impliedCapex/$nextRevenue
        ReinvestmentRate=$requiredInvestment/$nextNopat; P11Flow=$terminalOwnerFlow
        TerminalValue=$terminal; PvTerminal=$pvTerminal; PvExplicit=$explicit; PeakFunding=$peakFunding
        ExternalNeed=$peakFunding-$excessAssets; MaxBalanceResidual=$largestResidual
        IncrementalMarginP5ToP10=($last.Ebit-$periods[4].Ebit)/($last.Revenue-$periods[4].Revenue)
        IncrementalMarginP9ToP10=($last.Ebit-$periods[8].Ebit)/($last.Revenue-$periods[8].Revenue)
        WeighDriverDiagnostics=$diagnostics
        Periods=$periods
    }
}

function Audit-Distress([decimal]$Rate,[decimal]$Shares) {
    $cash = [math]::Max([decimal]0,$openingCash-$distressTradingUse)
    $recovery = $cash+$distressEquipmentRecovery+$distressRestrictedRecovery+$distressIpProceeds
    $claims = Sum-Decimal $distressClaims
    $residual = $recovery-$claims
    $unfloored = $residual/((Discount $Rate $distressYears)*$Shares)
    [pscustomobject]@{Id='D'; Cash=$cash; Recovery=$recovery; Claims=$claims; Residual=$residual; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)}
}

function Audit-Portfolios([bool]$Competitive,[bool]$FinancialNol,[decimal]$Shares) {
    $values = @(foreach ($case in $cases) { Audit-GoingConcern $case $r $loanShare $false $Competitive $FinancialNol $Shares })
    $values += Audit-Distress $r $Shares
    [decimal]$weighted = 0
    for ($i=0; $i -lt $values.Count; $i++) { $weighted += $probabilities[$i]*$values[$i].Value }
    [pscustomobject]@{Weighted=$weighted; Cases=$values}
}

$rerun = Audit-Portfolios $false $false $originalDenominator
$afterMoat = Audit-Portfolios $true $false $originalDenominator
$afterTax = Audit-Portfolios $true $true $originalDenominator
$corrected = Audit-Portfolios $true $true $grossDilutedShares
$onlyForecastFsLosses = Audit-GoingConcern $cases[0] $r $loanShare $false $true $true $grossDilutedShares 0
$sensitivity = @(foreach ($case in $cases) {
    [pscustomobject]@{
        Id=$case.Id
        Lower=(Audit-GoingConcern $case ($r-[decimal]0.01) $loanShare $false $true $true $grossDilutedShares).Unfloored
        Higher=(Audit-GoingConcern $case ($r+[decimal]0.01) $loanShare $false $true $true $grossDilutedShares).Unfloored
        NoBorrow=(Audit-GoingConcern $case $r 0 $false $true $true $grossDilutedShares).Unfloored
        Freeze=(Audit-GoingConcern $case $r $loanShare $true $true $true $grossDilutedShares).Unfloored
    }
})
$sensitivity += [pscustomobject]@{
    Id='D'
    Lower=(Audit-Distress ($r-[decimal]0.01) $grossDilutedShares).Unfloored
    Higher=(Audit-Distress ($r+[decimal]0.01) $grossDilutedShares).Unfloored
    NoBorrow=$corrected.Cases[3].Unfloored
    Freeze=$null
}

function Format-Portfolio($Portfolio) {
    [pscustomobject]@{
        Weighted=$Portfolio.Weighted
        Cases=@(foreach ($result in $Portfolio.Cases) {
            if ($Full) { $result } else { $result | Select-Object -Property * -ExcludeProperty Periods }
        })
    }
}

[pscustomobject][ordered]@{
    Rate=$r; OriginalShares=$originalDenominator; CorrectedShares=$grossDilutedShares
    Probability=(Sum-Decimal $probabilities); Cash=$openingCash; Excess=$excessAssets; DebtShare=$loanShare
    OpeningFinancialNol=$openingFinancialNol; OpeningRegularNol=$openingNol; SepInvestedCapital=$latestIc
    WithOnlyForecastFinancialLosses=[pscustomobject]@{AValue=$onlyForecastFsLosses.Value; EndingPool=$onlyForecastFsLosses.Periods[-1].FinancialNol}
    HistoricalRoic24=$hist24[2]/(($ic23+$ic24)/2); HistoricalRoic25=$hist25[2]/(($ic24+$ic25)/2); OldDominionRoic=$odflReturn
    Trailing=$ltm
    AsModeled=(Format-Portfolio $rerun); AfterMoat=(Format-Portfolio $afterMoat); AfterTax=(Format-Portfolio $afterTax); Corrected=(Format-Portfolio $corrected)
    Changes=@(($afterMoat.Weighted-$rerun.Weighted),($afterTax.Weighted-$afterMoat.Weighted),($corrected.Weighted-$afterTax.Weighted))
    Sensitivity=@($sensitivity)
} | ConvertTo-Json -Depth 9
