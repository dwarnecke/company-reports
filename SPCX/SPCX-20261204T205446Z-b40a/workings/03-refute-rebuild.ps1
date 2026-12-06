param(
    [switch]$Save,
    [decimal]$GrainPurchaseProxy=3.6,
    [decimal]$GiftShareProxy=.027
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Sources and inputs are above. Corrections are separable so that each effect can be measured.
$SpectrumShares = [decimal]'.2618'
# Proxy sources are T-Mobile 3Q26 10-Q Note 6 and the White House December 1 funded-account count.
$Rate = $Treasury + $ERP
$G = $Assumptions.TerminalGrowth.Value
$BorrowingRate = $Assumptions.DebtCost.Value
$RiskPremiumOnCapital = $Assumptions.MoatReturnPremium.Value
$Q4Stub = [decimal]27 / 92
$Q4ToDate = 1 - $Q4Stub
$Q4Amort = [decimal]'.34'
$LegacyRecovery = [decimal]18 + 28 + 35 + 3 - 68 - 17 - 7

function Lower([decimal]$x, [decimal]$y) { if ($x -le $y) { $x } else { $y } }
function Upper([decimal]$x, [decimal]$y) { if ($x -ge $y) { $x } else { $y } }
function Accumulate([decimal]$factor, [int]$n) {
    $result = [decimal]1
    for ($k = 1; $k -le $n; $k++) { $result = $result * $factor }
    $result
}
function Assert-Close([decimal]$left, [decimal]$right, [string]$label) {
    if ((Upper ($left - $right) ($right - $left)) -gt [decimal]'.00000001') {
        throw "$label, calculated $left expected $right"
    }
}
Assert-Close (Accumulate ([decimal]'1.10') 2) ([decimal]'1.21') 'Decimal compound check'

$NetLiquidSep = $LiquidSep + $DigitalSep - $OperatingCash
$InvestedSep = $DebtSep + $BookEquitySep - $NetLiquidSep
$L = $DebtSep / $InvestedSep
$QuarterTotals = [decimal[]]::new(5)
foreach ($line in $Quarter.Space,$Quarter.Network,$Quarter.SI) {
    for ($i = 0; $i -lt 5; $i++) { $QuarterTotals[$i] += [decimal]$line[$i] }
}
$CFO = $QuarterTotals[1] + $QuarterTotals[2] + $QuarterTotals[4] - $Quarter.OpeningDebtInterest +
       $Quarter.CashInterestIncome - $Quarter.CashTaxes - $Quarter.WorkingCapitalInvestment
$FY26Sales = [decimal]'27.083' + $QuarterTotals[0]
$Excess = $NetLiquidSep + $Q4ToDate * ($CFO - $QuarterTotals[3] - $SpectrumAdvance2026)
$OtherSep = $InvestedSep - $OperatingCash - $FixedAssetsSep - $IntangiblesSep - $WorkingCapitalSep + $CapitalPayableSep

function Division([decimal]$sales,[decimal]$direct,[decimal]$research,[decimal]$admin,[decimal]$sbc,[decimal]$da,[decimal]$cap) {
    @{Sales=$sales; Direct=$direct; Research=$research; Admin=$admin; SBC=$sbc; DA=$da; Capex=$cap}
}
function Operating-Income($d) { $d.Sales - $d.Direct - $d.Research - $d.Admin - $d.SBC - $d.DA }

function Operations($p, [int]$year, [decimal]$grain) {
    $i = [int](Lower $year 10) - 1
    $distance = [int](Upper 0 ($year - 10))
    $scale = Accumulate ([decimal]'1.031') $distance
    $edge = $p.Network -ne 'Parity'
    if ($edge) {
        $missions = $StrongLaunchUnits; $missionPrices = $StrongLaunchPrice; $dev = $StrongDevelopment
        $clients = $StrongLines; $prices = $StrongPrice; $enterprise = $StrongEnterpriseSites
        $government = $StrongGovernment; $mobile = $StrongMobileUsers
        $launchCost = [decimal]'.020'; $launchDA = [decimal]'.009'; $spaceAdmin = [decimal]'.88'
        $spaceResearch = @(3.7,3.9,3.7,3.4,2.85,2.6,2.45,2.4,2.4,2.4)
        $spaceInvestment = @(3,3,2.5,2,1.65,1.5,1.25,1.08,.88,.76)
        $networkCost = [decimal]'.062'; $lineDA = [decimal]'.113'; $hardware = [decimal]'.19'
    } else {
        $missions = $WeakLaunchUnits; $missionPrices = $WeakLaunchPrice; $dev = $WeakDevelopment
        $clients = $WeakLines; $prices = $WeakPrice; $enterprise = $WeakEnterpriseSites
        $government = $WeakGovernment; $mobile = $WeakMobileUsers
        $launchCost = [decimal]'.024'; $launchDA = [decimal]'.007'; $spaceAdmin = [decimal]'.59'
        $spaceResearch = @(3.7,3.55,3,2.2,1.75,1.5,1.4,1.35,1.33,1.3)
        $spaceInvestment = @(3,2.1,1.75,1.35,1,.9,.75,.6,.52,.48)
        $networkCost = [decimal]'.074'; $lineDA = [decimal]'.132'; $hardware = [decimal]'.22'
    }
    $n = [decimal]$missions[$i]
    $lines = [decimal]$clients[$i]
    $sites = [decimal]$enterprise[$i]
    $phones = [decimal]$mobile[$i]
    if ($year -eq 5) { $n *= $SpaceShock }
    if ($p.Compute -eq 'Orbit' -and $year -ge 10) { $n += 10; $lines += 2; $sites += 200; $phones += 16 }
    $n *= $scale; $lines *= $scale
    if ($year -eq 1) { $priorLines = [decimal]'15.3' }
    elseif ($distance -gt 0) { $priorLines = $lines / [decimal]'1.031' }
    else { $priorLines = [decimal]$clients[$i-1] }
    $newLines = Upper 0 ($lines - $priorLines)
    $kits = $newLines + $AnnualLineChurnProxy*$lines
    $development = [decimal]$dev[$i]*$scale
    $spaceSales = $n*[decimal]$missionPrices[$i] + $development
    $spaceDA = [decimal]'.3' * $scale + $n*$launchDA
    $space = Division $spaceSales ($n*$launchCost + $development*[decimal]'.34') ([decimal]$spaceResearch[$i]*$scale) ($spaceAdmin*$scale) ($spaceSales*[decimal]'.055') $spaceDA ($spaceDA+[decimal]$spaceInvestment[$i]*$scale)

    $netContracts = $scale*($sites*$EnterpriseAnnualPrice/1000000 + [decimal]$government[$i])
    $netMobile = $scale*$phones*$MobileAnnualPrice/1000
    $netSales = $lines*[decimal]$prices[$i]*12/1000 + $netContracts + $netMobile + $kits*$KitPrice/1000
    $netDirect = $kits*$hardware + $lines*$networkCost*[decimal]'2.7' + ($netContracts + $netMobile)*[decimal]'.30'
    $netDA = $lines*$lineDA + $netContracts*[decimal]'.16'
    $netCap = Upper ($netDA*[decimal]'1.045') ($lines*$networkCost*[decimal]'2.15' + $newLines*[decimal]'.24' + $netContracts*[decimal]'.21')
    $network = Division $netSales $netDirect ($netSales*[decimal]'.072') ($netSales*[decimal]'.067') ($netSales*[decimal]'.022') $netDA $netCap

    $terrestrial = $Compute[$p.Compute]
    $gw = [decimal]$terrestrial.Gw[$i]*(Accumulate ([decimal]'1.026') $distance)
    $rented = $gw*[decimal]$terrestrial.Use[$i]
    $rental = $rented*[decimal]$terrestrial.Price[$i]
    $software = [decimal]$terrestrial.Software[$i]*$scale*([decimal]'1.05'*360/1000+[decimal]'.075'+[decimal]'1.55'*120/1000+[decimal]'.081'+[decimal]37*6/1000+[decimal]'.058')
    $orbitalGW = [decimal]0; $orbitalInvestment = [decimal]0
    if ($p.Compute -eq 'Orbit') { $orbitalGW = [decimal]$OrbitalUse[$year-1]; $orbitalInvestment = [decimal]$OrbitalCapex[$year-1] }
    $orbitalSales = $orbitalGW*$OrbitalPrice
    $siSales = $rental + $software + $orbitalSales
    $idle = switch ($p.Compute) {
        Reset { [decimal](@(0,1,1.75,.82,.28,.12,0,0,0,0)[$i]) }
        Middle { [decimal](@(0,.4,1.1,1.15,.55,.22,0,0,0,0)[$i]) }
        default { [decimal]0 }
    }
    $amort = [decimal](@(1.35,1.35,1.34,1.05,.08,.08,.08,.08,.08,.08)[$i])*$scale
    $siDA = ($gw+$idle)*$Assumptions.GpuDandAPerGw.Value + $amort + $orbitalGW*$OrbitalDandAPerGw/$OrbitalEquippedServiceGw
    $siCapex = [decimal]$terrestrial.Investment[$i]*(Accumulate ([decimal]'1.027') $distance) + $orbitalInvestment
    if ($year -ge 3) { $siCapex += $gw*($Assumptions.RefreshCapexPerGw.Value - [decimal]'4.3') }
    $siDirect = $rented*[decimal]'1.48' + $gw*[decimal]'.52' + $idle*[decimal]'.19' + $software*[decimal]'.34' +
                $orbitalGW*$OrbitalVariablePerGw + $orbitalInvestment*[decimal]'.023'
    $siRD = [decimal]$terrestrial.Frontier[$i]*$scale + $orbitalSales*[decimal]'.075'
    $si = Division $siSales $siDirect $siRD ($siSales*[decimal]'.075') ($siSales*[decimal]'.042') $siDA (Upper 0 $siCapex)
    $advance = [decimal](@(.23,.21,.16,.12,.11,.10,.10,.10,.10,.10)[$i])
    $wc = $spaceSales*[decimal]'.055' - $netSales*[decimal]'.115' + $siSales*[decimal]'.065' - ($rental+$orbitalSales)*$advance
    $payable = Lower 12 (($space.Capex+$network.Capex+$si.Capex)*[decimal]'.086')
    $spectrum = switch ($year) {
        1 { $SpectrumAdvance2026*$Q4Stub + $SpectrumCarry2027 + $SpectrumCashAtClose + $SpectrumEquityConsideration + $grain }
        2 { [decimal]'.25' }
        default { $netSales*[decimal]'.008' }
    }
    $salesOfFixed = [decimal]0; $impairment = [decimal]0
    if ($p.Compute -eq 'Reset' -and $year -in 3,4) {
        $salesOfFixed = [decimal]2
        $impairment = if ($year -eq 3) { [decimal]18 } else { [decimal]14 }
    }
    if ($p.Compute -eq 'Middle' -and $year -eq 4) { $salesOfFixed = [decimal]1; $impairment = [decimal]9 }
    $calendar2027 = $spaceSales + $netSales + $siSales
    $calendarQ1 = $spaceSales*[decimal]'.22' + $netSales*[decimal]'.22' + $siSales*[decimal]'.287'
    if ($year -eq 1) {
        foreach ($segment in 'Space','Network','SI') {
            $d = switch ($segment) { Space {$space} Network {$network} SI {$si} }
            $q4share = if ($segment -eq 'SI') { [decimal]'.20' } else { [decimal]'.29' }
            $priorQ = $Quarter[$segment]
            $priorCosts = $Q4Costs[$segment]
            $seasonal = 1 - $Q4Stub*[decimal]'.25'
            $d.Sales = $d.Sales*(1 - $Q4Stub*$q4share) + $Q4Stub*[decimal]$priorQ[0]
            $d.Direct = $d.Direct*$seasonal + $Q4Stub*[decimal]$priorCosts[0]
            $d.Research = $d.Research*$seasonal + $Q4Stub*[decimal]$priorCosts[1]
            $d.Admin = $d.Admin*$seasonal + $Q4Stub*[decimal]$priorCosts[2]
            $d.DA = $d.DA*$seasonal + $Q4Stub*[decimal]$priorQ[2]
            $d.Capex = $d.Capex*$seasonal + $Q4Stub*[decimal]$priorQ[3]
            $d.SBC = $d.SBC*$seasonal + $Q4Stub*[decimal]$priorQ[4]
        }
        $amort = $amort*[decimal]338/365 + $Q4Amort*$Q4Stub
    }
    Assert-Close ([decimal]$Quarter.Space[1]) ([decimal]$Quarter.Space[0]-[decimal]$Q4Costs.Space[0]-[decimal]$Q4Costs.Space[1]-[decimal]$Q4Costs.Space[2]-[decimal]$Quarter.Space[4]-[decimal]$Quarter.Space[2]) 'Space Q4 lines'
    @{`
        Sales=$space.Sales+$network.Sales+$si.Sales
        EBIT=(Operating-Income $space)+(Operating-Income $network)+(Operating-Income $si)
        SpaceEBIT=(Operating-Income $space); NetworkEBIT=(Operating-Income $network); SIEBIT=(Operating-Income $si)
        SpaceSales=$space.Sales; NetworkSales=$network.Sales; SISales=$si.Sales
        DA=$space.DA+$network.DA+$si.DA; SICapex=$si.Capex; Capex=$space.Capex+$network.Capex+$si.Capex
        SBC=$space.SBC+$network.SBC+$si.SBC; WC=$wc; Pay=$payable; Amort=$amort
        Spectrum=$spectrum; Proceeds=$salesOfFixed; Impairment=$impairment
        Calendar2027=$calendar2027; Q1=$calendarQ1
    }
}

function Tesla-Operations([int]$year) {
    $i = $year-1
    $unit = [decimal]$TeslaVehicles[$i]; $storage = [decimal]$TeslaStorageGwh[$i]
    $energy = $storage*$TeslaStoragePrice; $service = [decimal]$TeslaServices[$i]
    $sales = $unit*[decimal]$TeslaVehiclePrice[$i] + $energy + $service
    $cost = $unit*[decimal](@(0,32.4,32,31.9,32.5,32,31.95,31.9,31.9,31.9)[$i]) + $energy*[decimal]'.58' + $service*[decimal]'.815'
    $da = $sales*[decimal]'.062'
    $sbc = $sales*$TeslaSbcRate
    $capex = $da+$unit*[decimal]$TeslaCapacityOutlayPerMillionVehicles[$i]+$storage*[decimal]$TeslaCapacityOutlayPerGwh[$i]+[decimal]$TeslaFactoryAndComputeRamp[$i]
    @{Sales=$sales; EBIT=$sales-$cost-$sbc-$sales*[decimal]'.111'-$da
      DA=$da; Capex=$capex; SBC=$sbc; WC=-$sales*[decimal]'.042'; Pay=$capex*[decimal]'.15'
      Spectrum=[decimal]0; Proceeds=[decimal]0; Impairment=[decimal]0; Amort=[decimal]0}
}

function Opening([bool]$tesla) {
    if ($tesla) {
        $s = $TeslaStart.Clone()
        $s.Other=$TeslaStart.BaseOther; $s.NOL=[decimal]0; $s.Credits=$TeslaCredit
    } else {
        $s = @{Cash=$OperatingCash; Fixed=$FixedAssetsSep+($QuarterTotals[3]-$QuarterTotals[2]+$Q4Amort)*$Q4ToDate
          Intangibles=$IntangiblesSep-$Q4Amort*$Q4ToDate; Other=$OtherSep+$SpectrumAdvance2026*$Q4ToDate
          WC=$WorkingCapitalSep+$Quarter.WorkingCapitalInvestment*$Q4ToDate; Payable=$CapitalPayableSep
          Debt=$DebtSep; NOL=$UsableNol; Credits=$UsableCredits}
    }
    $s.Apollo=[decimal]0; $s.Equity=(Investment-Stock $s)-$s.Debt
    $s
}
function Investment-Stock($s) { $s.Cash+$s.Fixed+$s.Intangibles+$s.Other+$s.WC-$s.Payable }
function Tax-Due($s,[decimal]$pretax,[decimal]$interest,[decimal]$ebitda,[decimal]$timing) {
    $taxable = $pretax + (Upper 0 ($interest-[decimal]'.30'*(Upper 0 $ebitda))) + $timing
    if ($taxable -le 0) { $s.NOL -= $taxable*[decimal]'.60'; return [decimal]'.18' }
    $lossApplied = Lower $s.NOL ($taxable*[decimal]'.60')
    $s.NOL -= $lossApplied
    $beforeCredits = $taxable*$TaxRate-$lossApplied*[decimal]'.21'
    $credit = Lower $s.Credits (Upper 0 ($beforeCredits-$taxable*$TaxMinimum))
    $s.Credits -= $credit
    Upper ([decimal]'.18') ($beforeCredits-$credit)
}

function Roll($s,$u,[int]$year,[bool]$tesla,[bool]$noBorrow,[bool]$spectrumFix,$bonuses) {
    $stock = if ($spectrumFix -and $year -eq 1 -and -not $tesla) { $SpectrumEquityConsideration } else { [decimal]0 }
    $other = $u.Spectrum - $stock - $u.Proceeds
    $workingInvestment = ($u.WC - $u.Pay) - ($s.WC - $s.Payable)
    $investment = $u.Capex - $u.DA + $workingInvestment + $other
    $draw = [decimal]0; $repay = [decimal]0; $borrowing = [decimal]0
    if (-not $noBorrow) {
        if (-not $tesla -and $year -le 6) {
            if ($year -eq 1) { $draw = $ApolloPrincipal }
            $fraction = ([decimal]'.55',[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]'.45')[$year-1]
            $repay = Lower ($s.Apollo+$draw) ($ApolloPrincipal*$fraction/$ApolloLife)
        }
        $borrowing = (Upper ($s.Apollo-$s.Debt) ($L*($investment-$draw))) + $draw - $repay
    }
    $debtRate = if ($year -eq 1) { $InitialDebtRate } else { $BorrowingRate }
    $openingDebt = $s.Debt
    $interest = ($openingDebt-$s.Apollo)*$debtRate+$s.Apollo*$ApolloRate
    $timing = [decimal]0
    if (-not $tesla) {
        if ($year -le 2) {
            $eligible = if ($year -eq 1) { $u.SICapex - $ApolloPrincipal } else { $u.SICapex }
            $bonuses[$year] = (Upper 0 $eligible)*$EarlyBonusEligibleShare
            $timing -= $bonuses[$year]
        }
        foreach ($vintage in 1,2) {
            if ($vintage -lt $year -and $year -le $vintage+$BonusReversalYears) {
                $timing += $bonuses[$vintage]/$BonusReversalYears
            }
        }
    }
    $pretax = $u.EBIT - $interest
    $tax = Tax-Due $s $pretax $interest ($u.EBIT+$u.DA) $timing
    $income = $pretax - $tax
    $owner = $income + $u.DA - $u.Capex - $workingInvestment - $other + $borrowing
    Assert-Close $owner ($income-$investment+$borrowing) "Owner cash flow year $year"
    $s.Fixed += $u.Capex - $u.DA + $u.Amort - $u.Proceeds - $u.Impairment
    $s.Intangibles += $u.Spectrum - $u.Amort
    if ($year -eq 1 -and -not $tesla) {
        $reclass = $SpectrumAlreadyPaid + $SpectrumAdvance2026*$Q4ToDate
        $s.Other -= $reclass; $s.Intangibles += $reclass
    }
    if ($s.Intangibles -lt 0) { $s.Fixed += $s.Intangibles; $s.Intangibles = [decimal]0 }
    $s.WC=$u.WC; $s.Payable=$u.Pay
    $s.Debt += $borrowing; $s.Apollo += $draw-$repay
    $s.Equity += $income - $u.Impairment - $owner + $stock
    $capital = Investment-Stock $s
    Assert-Close $capital ($s.Debt+$s.Equity) "Operating balance sheet year $year"
    [pscustomobject]@{
        Year=$year; Sales=$u.Sales; EBIT=$u.EBIT; DA=$u.DA; Capex=$u.Capex; SBC=$u.SBC; WCInvestment=$workingInvestment
        Other=$other; StockConsideration=$stock; Investment=$investment; Borrow=$borrowing; OpeningDebt=$openingDebt; Debt=$s.Debt
        Interest=$interest; CashTax=$tax; NI=$income; Owner=$owner; Capital=$capital; Equity=$s.Equity
        OperatingCash=$s.Cash; Fixed=$s.Fixed; Intangibles=$s.Intangibles; OtherAssets=$s.Other; WC=$s.WC; Pay=$s.Payable
        Q1=$u.Q1; Calendar2027=$u.Calendar2027
        GAAProxy=$pretax-(Upper ([decimal]'.18') ($pretax*$TaxRate))-$u.Impairment
    }
}

function Capture-Ratios($u) {
    $ratio = @{}
    foreach ($k in 'EBIT','DA','Capex','WC','Pay','Amort') { $ratio[$k]=$u[$k]/$u.Sales }
    $ratio
}
function Sum-Operations($left,$right) {
    $joint = @{Sales=$left.Sales+$right.Sales}
    foreach ($k in 'EBIT','DA','Capex','WC','Pay','Amort') { $joint[$k]=$left[$k]+$right[$k] }
    $joint
}
function Forecast($p,[bool]$noBorrow,[bool]$spectrumFix,[int]$freeze,[bool]$withCosts,[decimal]$grain) {
    $parent = Opening $false
    $tesla = if ($p.Tesla) { Opening $true }
    $bonuses = [decimal[]]::new(3)
    $fadeYear = if ($p.Years -eq 20) { 15 } else { 5 }
    $parentRatio = $null; $targetRatio = $null; $jointRatio = $null
    $previousSales = $FY26Sales
    for ($y = 1; $y -le $p.Years; $y++) {
        $ops = Operations $p $y $grain
        if ($withCosts -and $p.Tesla -and $y -in 2,3) { $ops.EBIT -= $MergerExpenses[$y-2] }
        $targetOps = if ($p.Tesla -and $y -gt 1) { Tesla-Operations $y }
        if ($freeze -gt 0 -and $y -eq $fadeYear) {
            $parentRatio = Capture-Ratios $ops
            if ($targetOps) {
                $targetRatio = Capture-Ratios $targetOps
                $jointRatio = Capture-Ratios (Sum-Operations $ops $targetOps)
            }
        }
        if ($freeze -gt 0 -and $y -gt $fadeYear) {
            foreach ($k in $parentRatio.Keys) {
                $ops[$k] = $ops.Sales*$parentRatio[$k]
                if ($targetOps) { $targetOps[$k] = $targetOps.Sales*$targetRatio[$k] }
            }
            if ($targetOps -and $freeze -eq 2) {
                foreach ($k in 'EBIT','DA','Capex','WC','Pay') {
                    $combined = $jointRatio[$k]*($ops.Sales+$targetOps.Sales)
                    $scale = ($ops.Sales+$targetOps.Sales)
                    $adjust = $combined-$ops[$k]-$targetOps[$k]
                    $parentAdjustment = $adjust*$ops.Sales/$scale
                    $ops[$k] += $parentAdjustment
                    $targetOps[$k] += $adjust-$parentAdjustment
                    Assert-Close ($ops[$k]+$targetOps[$k]) $combined "Group pre-fade ratio $k year $y"
                }
            }
        }
        $parentRow = Roll $parent $ops $y $false $noBorrow $spectrumFix $bonuses
        $targetRow = if ($targetOps) { Roll $tesla $targetOps $y $true $noBorrow $false $bonuses }
        $jointRow = $parentRow.PSObject.Copy()
        if ($targetRow) {
            foreach ($heading in 'Sales','EBIT','DA','Capex','SBC','WCInvestment','Other','Investment','Borrow','OpeningDebt','Debt','Interest','CashTax','NI','Owner','Capital','Equity','OperatingCash','Fixed','Intangibles','OtherAssets','WC','Pay','GAAProxy') {
                $jointRow.$heading += $targetRow.$heading
            }
        }
        $jointRow | Add-Member -NotePropertyName 'Growth' -NotePropertyValue ($jointRow.Sales/$previousSales-1)
        $previousSales = $jointRow.Sales
        Assert-Close $jointRow.Capital ($jointRow.Equity+$jointRow.Debt) "Group balance year $y"
        [pscustomobject]@{Parent=$parentRow; Target=$targetRow; Joint=$jointRow}
    }
}
function Terminal($last,[decimal]$r,[decimal]$RCapital,[bool]$noBorrow) {
    $ebit = $last.EBIT*(1+$G)
    $nopat = $ebit*(1-$TaxRate)
    $interest = $last.Debt*$BorrowingRate
    $ni = $nopat-$interest*(1-$TaxRate)
    $investment = ($G/$RCapital)*$nopat
    $borrow = if ($noBorrow) { [decimal]0 } else { $L*$investment }
    $owner = $ni - $investment + $borrow
    Assert-Close $investment ($G/$RCapital*$nopat) 'Terminal reinvestment identity'
    @{NOPAT=$nopat; R=$RCapital; NI=$ni; Investment=$investment; Interest=$interest; Borrow=$borrow; Owner=$owner; Value=$owner/($r-$G)}
}

function Appraise([string]$id,[decimal]$r,[bool]$spectrumFix,[bool]$moatFix,[bool]$noBorrow,[int]$freeze,[decimal]$grain=0,[decimal]$gift=0) {
    $p=$Paths[$id]
    $spectrumCount = if ($spectrumFix) { $SpectrumShares } else { [decimal]0 }
    $retained = $ShareCount/($ShareCount+$spectrumCount+$gift)
    if ($id -eq 'H') {
        $unfloored=$LegacyRecovery/(Accumulate (1+$r) 3)/$ShareCount
        return [pscustomobject]@{ID=$id; Name=$p.Name; Probability=$p.Weight; Unfloored=$unfloored; Fair=(Upper 0 $unfloored)}
    }
    $ratioOfNewCapital = if ($p.Moat -and (-not $moatFix -or $id -eq 'B')) { $r+$RiskPremiumOnCapital } else { $r }
    $rows = @(Forecast $p $noBorrow $spectrumFix $freeze $false $grain)
    $closingShare = [decimal]1; $parentClose=[decimal]0; $targetClose=[decimal]0; $assetClosePV=[decimal]0
    if ($p.Tesla) {
        # The common exchange is computed at the new parent's post-spectrum, pre-Tesla capitalization.
        $parentTerminal = Terminal $rows[-1].Parent $r $ratioOfNewCapital $noBorrow
        $targetTerminal = Terminal $rows[-1].Target $r $r $noBorrow
        $dfClose = 1/(Accumulate (1+$r) ($p.Years-1))
        $parentClose = $parentTerminal.Value*$dfClose + $Excess*(1+$r)
        $targetClose = $targetTerminal.Value*$dfClose + $TeslaStart.Excess
        $closeGrowth = [decimal]1
        for ($i=1; $i -lt $p.Years; $i++) {
            $closeGrowth *= 1+$r
            $parentClose += $rows[$i].Parent.Owner/$closeGrowth
            $targetClose += $rows[$i].Target.Owner/$closeGrowth
        }
        $parentClose = Upper ([decimal]'.01') $parentClose
        $targetClose = Upper ([decimal]'.01') $targetClose
        $closingShare = Lower 1 ($parentClose/($parentClose+$targetClose)*$Assumptions.MergerAllocation.Value)
        $assetClosePV = $TeslaStart.Excess/(1+$r)
        $rows = @(Forecast $p $noBorrow $spectrumFix $freeze $true $grain)
    }
    $terminal = Terminal $rows[-1].Joint $r $ratioOfNewCapital $noBorrow
    $openingOwners = [decimal]0; $laterOwners = [decimal]0; $cashFactor = [decimal]1
    foreach ($row in $rows) {
        $cashFactor *= 1+$r
        if ($row.Joint.Year -eq 1) { $openingOwners = $row.Joint.Owner/$cashFactor }
        else { $laterOwners += $row.Joint.Owner/$cashFactor }
    }
    $pvTerminal = $terminal.Value/$cashFactor*$closingShare*$retained
    $assignedAssets = ($assetClosePV+$Excess)*$closingShare*$retained
    $pvOwner = ($openingOwners+$laterOwners*$closingShare)*$retained
    $unfloored = ($pvTerminal+$assignedAssets+$pvOwner)/$ShareCount
    [pscustomobject]@{
        ID=$id; Name=$p.Name; Probability=$p.Weight; Unfloored=$unfloored; Fair=(Upper 0 $unfloored)
        Terminal=$terminal; PVOwner=$pvOwner; PVTerminal=$pvTerminal; Assets=$assignedAssets; Retained=$retained
        TeslaAllocation=$closingShare; ParentAtClose=$parentClose; TeslaAtClose=$targetClose; Rows=$rows
    }
}

function Weighted($cases,[bool]$rounded=$false) {
    $value=[decimal]0
    foreach ($case in $cases) {
        $fair = if ($rounded) { [decimal]::Round($case.Fair,2,[MidpointRounding]::AwayFromZero) } else { $case.Fair }
        $value += $case.Probability*$fair
    }
    $value
}

$baseline = @(foreach ($id in $Paths.Keys) { Appraise $id $Rate $false $false $false 0 })
$correction1 = @(foreach ($id in $Paths.Keys) { Appraise $id $Rate $true $false $false 0 })
$moatCorrection = @(foreach ($id in $Paths.Keys) { Appraise $id $Rate $true $true $false 0 })
$grainCorrection = @(foreach ($id in $Paths.Keys) { Appraise $id $Rate $true $true $false 0 $GrainPurchaseProxy })
$corrected = @(foreach ($id in $Paths.Keys) { Appraise $id $Rate $true $true $false 0 $GrainPurchaseProxy $GiftShareProxy })
$probabilities = [decimal]0
foreach ($case in $corrected) { $probabilities += $case.Probability }
Assert-Close $probabilities 1 'Probability sum'
if ($probabilities -ne [decimal]1) { throw 'Unexact probability sum' }

# The old output is first opened here, after all independent base valuations are computed.
$old = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$result = for ($i=0; $i -lt $corrected.Count; $i++) {
    $b=$baseline[$i]; $c=$corrected[$i]
    Assert-Close $b.Fair ([decimal]$old[$i].Value) "$($b.ID) original fair value"
    Assert-Close $b.Unfloored ([decimal]$old[$i].Unfloored) "$($b.ID) original unfloored value"
    $down = Appraise $c.ID ($Rate-[decimal]'.01') $true $true $false 0 $GrainPurchaseProxy $GiftShareProxy
    $up = Appraise $c.ID ($Rate+[decimal]'.01') $true $true $false 0 $GrainPurchaseProxy $GiftShareProxy
    $noBorrow = Appraise $c.ID $Rate $true $true $true 0 $GrainPurchaseProxy $GiftShareProxy
    $oldFreeze = Appraise $c.ID $Rate $true $true $false 1 $GrainPurchaseProxy $GiftShareProxy
    $freeze = Appraise $c.ID $Rate $true $true $false 2 $GrainPurchaseProxy $GiftShareProxy
    $row = [ordered]@{ID=$c.ID; Name=$c.Name; Probability=$c.Probability; Old=$old[$i].Value; Recomputed=$b.Fair
        Spectrum=$correction1[$i].Fair; Moat=$moatCorrection[$i].Fair; Grain=$grainCorrection[$i].Fair; Fair=$c.Fair; Unfloored=$c.Unfloored
        Down=$down.Fair; Up=$up.Fair; NoBorrow=$noBorrow.Fair; FormerFade=$oldFreeze.Fair; NoFade=$freeze.Fair}
    if ($c.ID -ne 'H') {
        Assert-Close $b.Terminal.Investment ([decimal]$old[$i].TerminalNetInvestment) "$($b.ID) original terminal investment"
        $former = Import-Csv (Join-Path $PSScriptRoot "02-model-$($b.ID)-schedule.csv")
        $crosswalk = @{Sales='Revenue'; EBIT='EBIT'; DA='DA'; Capex='Capex'; SBC='SBC'; WCInvestment='WCInv'
          Other='OtherInv'; Interest='Interest'; CashTax='Tax'; NI='NetIncome'; Borrow='Borrow'; Owner='OwnerCF'
          Capital='Invested'; Debt='Debt'; Equity='OpEquity'; OperatingCash='Cash'; Fixed='Fixed'
          Intangibles='Intangibles'; OtherAssets='OtherAssets'; WC='CloseWC'; Pay='CapPay'}
        for ($j=0; $j -lt $b.Rows.Count; $j++) {
            foreach ($line in $crosswalk.Keys) {
                Assert-Close $b.Rows[$j].Joint.$line ([decimal]$former[$j].($crosswalk[$line])) "$($b.ID) old line $line at period $($j+1)"
            }
        }
        $u=$c.Rows[0].Joint; $v=$c.Rows[1].Joint; $last=$c.Rows[-1].Joint
        foreach ($n in '1','2') {
            $period = if ($n -eq '1') {$u} else {$v}
            $row["P${n}Sales"]=$period.Sales; $row["P${n}NI"]=$period.NI; $row["P${n}AccrualProxy"]=$period.GAAProxy
        }
        $row.P1Q1=$u.Q1; $row.FY27Sales=$u.Calendar2027; $row.P1Other=$u.Other; $row.P1Borrow=$u.Borrow
        $row.P1OldGrowth=[decimal]$former[0].Growth; $row.P1Growth=$u.Growth
        $row.P5Sales=$c.Rows[4].Joint.Sales; $row.P10Sales=$c.Rows[9].Joint.Sales
        $row.R=$c.Terminal.R; $row.TerminalNOPAT=$c.Terminal.NOPAT; $row.TerminalNI=$c.Terminal.NI
        $row.TerminalInvestment=$c.Terminal.Investment; $row.TerminalBorrow=$c.Terminal.Borrow; $row.TerminalOwner=$c.Terminal.Owner
        $row.PVOwner=$c.PVOwner; $row.PVTerminal=$c.PVTerminal; $row.Assets=$c.Assets; $row.TeslaAllocation=$c.TeslaAllocation
        $row.Retained=$c.Retained
        if ($Save) {
            $c.Rows | ForEach-Object {$_.Joint} | Export-Csv (Join-Path $PSScriptRoot "03-refute-$($c.ID)-schedule.csv") -NoTypeInformation
        }
    }
    [pscustomobject]$row
}

"r=$Rate g=$G debt=$DebtSep invested=$InvestedSep L=$L excess=$Excess shares=$ShareCount retention=$($corrected[0].Retained) CFO=$CFO"
"FY26 sales for growth comparison=$FY26Sales"
"Weights=$probabilities; base=$(Weighted $baseline); spectrum=$(Weighted $correction1); moat=$(Weighted $moatCorrection); grain=$(Weighted $grainCorrection); corrected=$(Weighted $corrected); printed weighted=$(Weighted $corrected $true)"
$result | Format-Table ID,Probability,Recomputed,Spectrum,Fair,Down,Up,NoBorrow,FormerFade,NoFade
if ($Save) {
    $headings = $result[0].PSObject.Properties.Name
    $result | Select-Object $headings | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
}
