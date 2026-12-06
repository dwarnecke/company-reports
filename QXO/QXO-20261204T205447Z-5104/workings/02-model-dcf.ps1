param(
    [ValidateSet('All','Base','Ranges','Sensitivities')][string]$Mode = 'All',
    [string]$Assumption,
    [decimal]$Value,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'

# All cash, capital, revenue and equity in USD billions. Shares in billions.
# Treasury Dec 3 and Damodaran Dec 1, 2026. The file is rerunnable without a feed.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$r = $treasury + $erp
$base = @{
    Growth = [decimal]0.0325; RetainedSpread = [decimal]0.0165; Return = [decimal]0.115
    AcqPrice = [decimal]1.30; AcqPace = [decimal]1.00; WorkingEfficiency = [decimal]0.014
    RefiSpread = [decimal]0.0125; CapexFactor = [decimal]1; OrganicMix = [decimal]0
    CycleDepth = [decimal]1; Tax = [decimal]0.25; NOL = [decimal]0.14
    SBC = [decimal]0.008; Excess = [decimal]0.356; Shares = [decimal]1.146958653
    InitialRevenue = [decimal]1; ExitScale = [decimal]1; DealFriction = [decimal]0.025; DistressEBITDA = [decimal]1.25; DistressMultiple = [decimal]6.5
}
$ranges = [ordered]@{
    Growth = @([decimal]0.0225,[decimal]0.04)
    RetainedSpread = @([decimal]0.0075,[decimal]0.028)
    Return = @([decimal]0.10,[decimal]0.15)
    AcqPrice = @([decimal]0.85,[decimal]1.60)
    AcqPace = @([decimal]0.75,[decimal]1.22)
    WorkingEfficiency = @([decimal]0.003,[decimal]0.024)
    RefiSpread = @([decimal]0.008,[decimal]0.030)
    CapexFactor = @([decimal]0.85,[decimal]1.20)
    OrganicMix = @([decimal]-0.005,[decimal]0.006)
    CycleDepth = @([decimal]0.83,[decimal]1.15)
    Tax = @([decimal]0.23,[decimal]0.28)
    NOL = @([decimal]0.05,[decimal]0.28)
    SBC = @([decimal]0.006,[decimal]0.012)
    Excess = @([decimal]0,[decimal]0.55)
    Shares = @([decimal]1.131,[decimal]1.150)
    InitialRevenue = @([decimal]0.96,[decimal]1.045)
    ExitScale = @([decimal]0.65,[decimal]1.30)
    DealFriction = @([decimal]0.015,[decimal]0.045)
    DistressEBITDA = @([decimal]0.9,[decimal]1.6)
    DistressMultiple = @([decimal]5.5,[decimal]8)
}
if ($Assumption) {
    if (!$base.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $base[$Assumption] = $Value
}

# QXO September 2026 10-Q. ABL is undrawn. Existing finance leases are debt.
$openingDebt = [decimal]9.292
$minimumCash = [decimal]0.300
$sepWC = [decimal]2.817 + [decimal]2.542 + [decimal]0.629 + [decimal]0.210 -
    [decimal]1.743 - ([decimal]1.252 - [decimal]0.124 - [decimal]0.006)
$sepPPE = [decimal]1.240
$openingAcquiredCapital = [decimal]14.536 + [decimal]10.767 - [decimal]2.422
$otherOperatingNet = [decimal]1.119 - [decimal]1.107 + [decimal]0.082 -
    [decimal]0.026 - [decimal]0.153
$investedCapital = $minimumCash + $sepWC + $sepPPE + $openingAcquiredCapital + $otherOperatingNet
$L = $openingDebt / $investedCapital
# December 4 balance estimate. Gross liquidity 0.776, less pre-date timing payable 0.120.
$openingWC = $sepWC - [decimal]0.160
$openingPPE = $sepPPE + [decimal]0.042 - [decimal]0.060
$openingCoupon = [decimal]0.0637
$prefA = [decimal]0.090
$prefC = [decimal]0.1425
$prefB = [decimal]0.031625
$seriesBPrincipal = [decimal]0.575
$aConversion = [decimal]0.219
$cConversion = [decimal]0.129
$warrants = @(@{ Q=[decimal]0.1095; K=[decimal]4.566 },@{ Q=[decimal]0.05475; K=[decimal]6.849 },
    @{ Q=[decimal]0.05475; K=[decimal]13.698 })
$legacyPpa = [decimal[]]@(1.147,1.093,1.074,1.074,1.074,1.074,1.062,1.000,0.876,0.864)
$closingPurchaseShare = [decimal]0.50
$newDealWC = [decimal]0.15
$newDealPPE = [decimal]0.04
$interestCarryOpening = [decimal]0.050
$taxCreditOpening = [decimal]0.0003
$interestLimit = [decimal]0.30
$cashScale = [decimal]18
$fadeStart = 8
$projectionLength = 10
$downturn = [decimal[]]@(0,0,0.48,1,0,0,0,0,0,0)
$groupOrder = @('Roof','Insulation','Lumber','Software')
$lines = @{
    Roof = @{ Q4=[decimal]2.36; FY27=[decimal]9.58; Q4Share=[decimal]0.247; NewBuild=[decimal]0.25
        Mat=[decimal]0.733; Crew=[decimal]0; Freight=[decimal]0.027; Branch=[decimal]0.107; Support=[decimal]0.027
        AR=55; Inv=72; AP=46; Reb=[decimal]0.039; Pre=[decimal]0.010; Acc=[decimal]0.055
        Capex=[decimal]0.017; Dep=[decimal]0.0155; Mix=[decimal]0.48; Lost=[decimal]0.50 }
    Insulation = @{ Q4=[decimal]1.51; FY27=[decimal]6.23; Q4Share=[decimal]0.244; NewBuild=[decimal]0.60
        Mat=[decimal]0.510; Crew=[decimal]0.170; Freight=[decimal]0.020; Branch=[decimal]0.089; Support=[decimal]0.031
        AR=60; Inv=42; AP=44; Reb=[decimal]0.015; Pre=[decimal]0.011; Acc=[decimal]0.050
        Capex=[decimal]0.016; Dep=[decimal]0.0140; Mix=[decimal]0.34; Lost=[decimal]0.25 }
    Lumber = @{ Q4=[decimal]0.56; FY27=[decimal]2.31; Q4Share=[decimal]0.242; NewBuild=[decimal]0.85
        Mat=[decimal]0.745; Crew=[decimal]0.032; Freight=[decimal]0.030; Branch=[decimal]0.076; Support=[decimal]0.035
        AR=49; Inv=75; AP=47; Reb=[decimal]0.023; Pre=[decimal]0.010; Acc=[decimal]0.057
        Capex=[decimal]0.023; Dep=[decimal]0.018; Mix=[decimal]0.18; Lost=[decimal]0.25 }
    Software = @{ Q4=[decimal]0.015; FY27=[decimal]0.060; Q4Share=[decimal]0.25; NewBuild=[decimal]0
        Mat=[decimal]0.300; Crew=[decimal]0.300; Freight=[decimal]0; Branch=[decimal]0.260; Support=[decimal]0.100
        AR=45; Inv=0; AP=25; Reb=[decimal]0; Pre=[decimal]0.015; Acc=[decimal]0.050
        Capex=[decimal]0.020; Dep=[decimal]0.013; Mix=[decimal]0; Lost=[decimal]0 }
}
$cases = [ordered]@{
    A=@{ Name='Repeat Consolidation'; Prob=[decimal]0.30; RoofV=@(0,0.027,0.027,0.025,0.023,0.021,0.018,0.018,0.015,0.014)
        InsV=@(0,0.043,0.042,0.038,0.035,0.033,0.028,0.023,0.018,0.016)
        LumV=@(0,0.033,0.032,0.027,0.024,0.024,0.020,0.018,0.016,0.015)
        Price=@(0,0.021,0.021,0.021,0.021,0.021,0.020,0.020,0.019,0.019)
        Acq=@(0,1.25,1.50,2.00,3.25,4.10,3.20,1.60,0.55,0.15)
        Loss=@(0,0,0,0,0,0,0,0,0,0); MarginWeight=[decimal]1; Erosion=[decimal]0; ExtraRefi=[decimal]0 }
    B=@{ Name='Focused Integration'; Prob=[decimal]0.50; RoofV=@(0,0.016,0.016,0.015,0.014,0.015,0.014,0.013,0.013,0.013)
        InsV=@(0,0.022,0.021,0.020,0.020,0.022,0.018,0.016,0.015,0.014)
        LumV=@(0,0.016,0.016,0.016,0.016,0.015,0.014,0.013,0.013,0.013)
        Price=@(0,0.019,0.019,0.019,0.019,0.019,0.019,0.018,0.018,0.018)
        Acq=@(0,0.15,0.15,0.18,0.48,0.50,0.43,0.36,0.27,0.12)
        Loss=@(0,0,0,0,0,0,0,0,0,0); MarginWeight=[decimal]0.72; Erosion=[decimal]0; ExtraRefi=[decimal]0.0025 }
    C=@{ Name='Network Erosion'; Prob=[decimal]0.15; RoofV=@(0,0.003,0.002,0.001,0.002,0.004,0.005,0.007,0.009,0.011)
        InsV=@(0,0.003,0.002,0.002,0.002,0.004,0.006,0.007,0.009,0.012)
        LumV=@(0,0.000,0.001,0.002,0.002,0.003,0.005,0.007,0.009,0.011)
        Price=@(0,0.011,0.011,0.012,0.012,0.013,0.014,0.015,0.016,0.017)
        Acq=@(0,0,0,0,0,0,0,0,0,0)
        Loss=@(0,0.45,1.10,2.10,2.50,2.50,2.50,2.50,2.50,2.50)
        MarginWeight=[decimal]0; Erosion=[decimal]0.014; ExtraRefi=[decimal]0.017 }
    D=@{ Name='Creditor Restructuring'; Prob=[decimal]0.05 }
}
$synergyRamp = [decimal[]]@(0.08,0.23,0.39,0.57,0.75,0.88,1,1,0.92,0.85)
$erosionRamp = [decimal[]]@(0,0.20,0.43,0.72,1,1,0.96,0.90,0.85,0.82)
$refiRamp = [decimal[]]@(0,0,0,0,0.17,0.50,0.83,1,1,1)
$setupCost = [decimal[]]@(0.0055,0.0040,0.0030,0.0021,0.0015,0.0012,0.0010,0.0009,0.0007,0.0006)
$distress = @{ ExtraCash=[decimal]0.30
    Costs=[decimal]0.45; Debt=[decimal]9.292; PrefA=[decimal]1; PrefB=[decimal]0; PrefC=[decimal]3; Period=5 }

[decimal]$test = 100
[decimal]$testFactor = 1.10
if ([Math]::Round($test / ($testFactor * $testFactor),4) -ne [decimal]82.6446) { throw 'Decimal test failed' }

function Get-UnitValue([decimal]$Available, [decimal]$ShareCount, [decimal]$APaid, [decimal]$CPaid) {
    if ($Available -le 0) { return $Available / $ShareCount }
    $low = [decimal]0
    $high = $Available / $ShareCount
    for ($i=0; $i -lt 75; $i++) {
        $unit = ($low + $high) / 2
        $claim = $ShareCount * $unit +
            [Math]::Max([decimal]0,$aConversion * $unit - $APaid) +
            [Math]::Max([decimal]0,$cConversion * $unit - $CPaid)
        foreach ($instrument in $warrants) {
            $claim += $instrument.Q * [Math]::Max([decimal]0,$unit - $instrument.K)
        }
        if ($claim -gt $Available) { $high = $unit } else { $low = $unit }
    }
    ($low + $high) / 2
}

function Invoke-Case([string]$Id, [hashtable]$a, [decimal]$Rate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $c = $cases[$Id]
    if ($Id -eq 'D') {
        $factor = [decimal]1
        for ($i=1; $i -le $distress.Period; $i++) { $factor *= (1+$Rate) }
        $grossRecovery = $a.DistressEBITDA*$a.DistressMultiple + $distress.ExtraCash
        $raw = ($grossRecovery - $distress.Costs - $distress.Debt -
            $distress.PrefA - $distress.PrefB - $distress.PrefC) / $factor / $a.Shares
        return [pscustomobject]@{ ID=$Id; Name=$c.Name; Prob=$c.Prob; Raw=$raw
            Unit=[Math]::Max([decimal]0,$raw); GrossRecovery=$grossRecovery }
    }

    $rows = [System.Collections.Generic.List[object]]::new()
    $lineRows = [System.Collections.Generic.List[object]]::new()
    $organic = @{}; $acquired = @{}; $cyclePeak = @{}
    $funded = $openingDebt
    $ppe = $openingPPE
    $goodwillNet = $openingAcquiredCapital
    $wc = $openingWC
    $cash = $minimumCash
    $capital = $cash + $wc + $ppe + $goodwillNet + $otherOperatingNet
    $prefCapital = [decimal]4.575
    $commonCapital = $capital - $funded - $prefCapital
    $nol = $a.NOL
    $interestCarry = $interestCarryOpening
    $credit = $taxCreditOpening
    $discount = [decimal]1
    $pv = [decimal]0; $apv = [decimal]0; $cpv = [decimal]0
    $previousSales = [decimal]0
    for ($p=1; $p -le $projectionLength; $p++) {
        $k = $p - 1
        $shock = $downturn[$k]
        $priorWC = $wc
        $volumeByLine = @{ Roof=$c.RoofV[$k]; Insulation=$c.InsV[$k]; Lumber=$c.LumV[$k]; Software=0.01 }
        $growthPrice = [decimal]$c.Price[$k]
        $newRunRate = [decimal]$c.Acq[$k] * $(if ($Id -eq 'A') { $a.AcqPace } else { [decimal]1 })
        $priceMultiple = $a.AcqPrice * $(if ($Id -eq 'B') { [decimal]0.77 } else { [decimal]1 })
        $deal = $newRunRate * $priceMultiple
        $acqWC = $newRunRate * $newDealWC
        $acqPPE = $newRunRate * $newDealPPE
        $synergy = $a.RetainedSpread*$c.MarginWeight*$synergyRamp[$k] - $c.Erosion*$erosionRamp[$k]
        $sales = [decimal]0; $cost = [decimal]0; $capex = [decimal]0; $depr = [decimal]0
        $ar = [decimal]0; $inv = [decimal]0; $rebates = [decimal]0
        $pre = [decimal]0; $ap = [decimal]0; $accrued = [decimal]0
        $organicSales = [decimal]0
        $salesByLine = @{}
        foreach ($line in $groupOrder) {
            $x = $lines[$line]
            $vol = [decimal]$volumeByLine[$line]
            if ($p -gt 1 -and $line -ne 'Software') { $vol += $a.OrganicMix }
            $price = $growthPrice
            if ($line -eq 'Lumber' -and $p -eq 3) { $price -= [decimal]0.05 }
            if ($line -eq 'Lumber' -and $p -eq 5) { $price += [decimal]0.05 }
            if ($p -eq 1) {
                $stub = [decimal]27/92
                $organic[$line] = ($x.FY27 + $stub*($x.Q4 - $x.FY27*$x.Q4Share))*$a.InitialRevenue
                $acquired[$line] = [decimal]0
            } else {
                $organic[$line] *= (1+$vol)*(1+$price)
                $acquired[$line] *= (1+[decimal]0.015)*(1+$growthPrice)
            }
            if ($p -eq 2) { $cyclePeak[$line] = $organic[$line] }
            $retained = $organic[$line] - [decimal]$c.Loss[$k]*$x.Lost*$a.ExitScale
            $cycleFactor = [decimal]1
            if ($line -ne 'Software') {
                if ($shock -gt 0) {
                    $depth = $a.CycleDepth*([decimal]0.09 + [decimal]0.24*$x.NewBuild)
                    $cycleFactor = 1-$shock*(1-$cyclePeak[$line]*(1-$depth)/$organic[$line])
                }
                if ($p -eq 5) { $cycleFactor = 1-[decimal]0.05*$a.CycleDepth }
            }
            $increment = $newRunRate*$x.Mix
            $normal = $retained + $acquired[$line] + $closingPurchaseShare*$increment
            $revenue = $retained*$cycleFactor + ($normal-$retained)*$cycleFactor
            $organicSales += $retained*$cycleFactor
            $acquired[$line] += $increment
            $salesByLine[$line] = $revenue
            $sales += $revenue

            $fixedBase = $revenue*[decimal]0.64 + $normal*[decimal]0.36
            $material = $revenue*($x.Mat-$synergy*[decimal]0.62)
            $labor = $revenue*$x.Crew
            $freight = $revenue*($x.Freight-$synergy*[decimal]0.10)
            $branch = $fixedBase*($x.Branch-$synergy*[decimal]0.18)
            $support = $fixedBase*($x.Support-$synergy*[decimal]0.10)
            $cost += $material+$labor+$freight+$branch+$support
            $addCapex = [decimal]0.0015
            if ($Id -eq 'A') { $addCapex += [decimal]0.0025 }
            if ($Id -eq 'C') { $addCapex -= [decimal]0.0015 }
            if ($p -ge 9) { $addCapex *= [decimal]0.45 }
            $localCapex = $revenue*($x.Capex+$addCapex)*$a.CapexFactor
            $localDep = $revenue*($x.Dep + [decimal]0.001*[Math]::Min([decimal]1,($p-1)/[decimal]6))
            $capex += $localCapex
            $depr += $localDep
            $efficiency = $a.WorkingEfficiency*$synergyRamp[$k]*
                $(if ($Id -eq 'C') { [decimal]0.15 } else { [decimal]1 })
            $ar += $revenue*(($x.AR+4*$shock)/365-$efficiency*[decimal]0.32)
            $inv += $material*([Math]::Max([decimal]0,$x.Inv+9*$shock-
                $efficiency*[decimal]365*[decimal]0.70)/365)
            $rebates += $revenue*$x.Reb
            $pre += $revenue*$x.Pre
            $ap += $material*($x.AP/[decimal]365)
            $accrued += $revenue*$x.Acc
            $lineRows.Add([pscustomobject]@{ Period=$p; Segment=$line; VolumeGrowth=$vol
                PriceMix=$price; CycleFactor=$cycleFactor; Revenue=$revenue; Material=$material
                DirectLabor=$labor; Delivery=$freight; Branch=$branch; Support=$support; Capex=$localCapex
                DA=$localDep })
        }
        $allocation = $sales * ([decimal]0.018 - $synergy*[decimal]0.10)
        $integrate = $sales*$setupCost[$k] + $deal*$a.DealFriction
        $sbc = $sales*$a.SBC + $(if ($p -eq 1) { [decimal]0.040 } else { [decimal]0 })
        $ebitda = $sales - $cost - $allocation - $integrate - $sbc
        $ebit = $ebitda - $depr
        $wc = $ar + $inv + $rebates + $pre - $ap - $accrued
        if ($HoldRatios -and $p -gt $fadeStart) {
            $anchor = $rows[$fadeStart-1]
            $ebit = $sales*$anchor.EBITMargin
            $capex = $sales*$anchor.Capex/$anchor.Revenue
            $depr = $sales*$anchor.DA/$anchor.Revenue
            $wc = $sales*$anchor.WC/$anchor.Revenue
            $ebitda = $ebit + $depr
        }
        $interestRate = $openingCoupon*(1-$refiRamp[$k]) +
            ($treasury+$a.RefiSpread+$c.ExtraRefi)*$refiRamp[$k]
        $interest = $funded*$interestRate
        $pretax = $ebit-$interest
        $interestAllowed = [Math]::Min($interest+$interestCarry,
            [Math]::Max([decimal]0,$ebitda*$interestLimit))
        $interestCarry += $interest-$interestAllowed
        $taxableIncome = $ebit-$interestAllowed
        $cashTax = [decimal]0
        if ($taxableIncome -lt 0) { $nol -= $taxableIncome } else {
            $deduction = [Math]::Min($nol,[decimal]0.80*$taxableIncome)
            $nol -= $deduction
            $cashTax = ($taxableIncome-$deduction)*$a.Tax
            $creditUsed = [Math]::Min($credit,$cashTax)
            $credit -= $creditUsed
            $cashTax -= $creditUsed
        }
        $bDiv = [decimal]0
        if ($p -eq 1) { $bDiv = $prefB }
        if ($p -eq 2) { $bDiv = $prefB*[decimal]0.45 }
        $prefDiv = $prefA+$prefC+$bDiv
        $commonNI = $pretax-$cashTax-$prefDiv
        $cashTarget = $minimumCash*[Math]::Max([decimal]1,$sales/$cashScale)
        $wcOrganicInvestment = $wc-$priorWC-$acqWC
        $otherInvestment = $deal + $cashTarget-$cash
        $reinvest = $capex-$depr+$wcOrganicInvestment+$otherInvestment
        $netBorrowing = [decimal]0
        if (!$NoBorrow) { $netBorrowing = $L*$reinvest }
        $ocf = $commonNI-$reinvest+$netBorrowing
        $funded += $netBorrowing
        $ppe += $capex+$acqPPE-$depr
        $goodwillNet += $deal-$acqPPE-$acqWC
        $cash = $cashTarget
        $commonCapital += $commonNI-$ocf
        if ($p -eq 2) { $prefCapital -= $seriesBPrincipal; $commonCapital += $seriesBPrincipal }
        $capital = $cash+$wc+$ppe+$goodwillNet+$otherOperatingNet
        $balance = $capital-$funded-$prefCapital-$commonCapital
        if ([Math]::Abs($balance) -gt [decimal]0.00000001) { throw "$Id period $p balance error: $balance" }
        $discount *= 1+$Rate
        $pv += $ocf/$discount
        $apv += $prefA/$discount
        $cpv += $prefC/$discount
        $growth = $null
        if ($previousSales -gt 0) { $growth = $sales/$previousSales-1 }
        $previousSales = $sales
        $rows.Add([pscustomobject]@{ Period=$p; Roof=$salesByLine.Roof; Insulation=$salesByLine.Insulation
            Lumber=$salesByLine.Lumber; Software=$salesByLine.Software; Revenue=$sales; Growth=$growth
            Organic=$organicSales; Acquired=$sales-$organicSales; ProductBranchCost=$cost
            Corporate=$allocation; Integration=$integrate; SBC=$sbc; EBITDA=$ebitda; DA=$depr
            EBIT=$ebit; EBITMargin=$ebit/$sales; LegacyBookPPA=$legacyPpa[$k]
            Interest=$interest; InterestRate=$interestRate; CashTax=$cashTax; NOL=$nol
            InterestCarry=$interestCarry; InterestAllowed=$interestAllowed; PrefDiv=$prefDiv
            NI=$commonNI; Capex=$capex; WCInvestment=$wcOrganicInvestment; OtherInvestment=$otherInvestment
            NetInvestment=$reinvest; DealCash=$deal
            DebtAdded=$netBorrowing; OwnerCF=$ocf; PV=$ocf/$discount; DiscountFactor=$discount; WC=$wc
            AR=$ar; Inventory=$inv; Rebates=$rebates; Prepaid=$pre; AP=$ap; Accrued=$accrued
            Cash=$cash; PPE=$ppe; DealCapital=$goodwillNet; OtherNetAssets=$otherOperatingNet
            IC=$capital; Debt=$funded; Preferred=$prefCapital; CommonCapital=$commonCapital; BalanceCheck=$balance })
    }
    $last = $rows[$rows.Count-1]
    $terminalGrowth = $a.Growth
    $terminalReturn = $a.Return
    if ($Id -eq 'C') { $terminalReturn = $Rate }
    $terminalBorrowing = $L
    if ($NoBorrow) { $terminalBorrowing = [decimal]0 }
    $terminalSales = $last.Revenue*(1+$terminalGrowth)
    $terminalEbit = $terminalSales*$last.EBITMargin
    $terminalNopat = $terminalEbit*(1-$a.Tax)
    $terminalInterest = $last.Debt*$last.InterestRate
    $terminalDA = $last.DA*(1+$terminalGrowth)
    $terminalAllowed = [Math]::Min($terminalInterest,($terminalEbit+$terminalDA)*$interestLimit)
    $terminalTax = ($terminalEbit-$terminalAllowed)*$a.Tax
    $terminalNI = $terminalEbit-$terminalInterest-$terminalTax-$prefA-$prefC
    $terminalInvestment = ($terminalGrowth/$terminalReturn)*$terminalNopat
    $terminalCF = $terminalNI-$terminalInvestment+$terminalBorrowing*$terminalInvestment
    $terminalValue = $terminalCF/($Rate-$terminalGrowth)
    $pvTerminal = $terminalValue/$discount
    $apv += $prefA/($Rate-$terminalGrowth)/$discount
    $cpv += $prefC/($Rate-$terminalGrowth)/$discount
    $available = $pv+$pvTerminal+$a.Excess
    $raw = Get-UnitValue $available $a.Shares $apv $cpv
    [pscustomobject]@{ ID=$Id; Name=$c.Name; Prob=$c.Prob; Raw=$raw; Unit=[Math]::Max([decimal]0,$raw)
        Rows=$rows; Lines=$lineRows; OwnerPV=$pv; TVPV=$pvTerminal; ClaimAdjustment=$available-$raw*$a.Shares
        TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNI
        TerminalReinvestment=$terminalInvestment; TerminalNetBorrow=$terminalBorrowing*$terminalInvestment
        TerminalFCFE=$terminalCF; TerminalValue=$terminalValue; Return=$terminalReturn
        ReinvestmentRate=$terminalGrowth/$terminalReturn }
}

function Get-Weighted($outcomes) {
    $total = [decimal]0
    foreach ($result in $outcomes) { $total += $result.Unit*$result.Prob }
    $total
}

$results = foreach ($Id in $cases.Keys) { Invoke-Case $Id $base $r $false $false }
$weighted = Get-Weighted $results
'r={0:P4}; Treasury={1:P4}; ERP={2:P4}; L={3:P6}; latest IC={4:N3}; shares={5:N9}; excess={6:N3}' -f
    $r,$treasury,$erp,$L,$investedCapital,$base.Shares,$base.Excess
'Weighted common per share: {0:N6}' -f $weighted
$results | Select-Object ID,Prob,Raw,Unit,OwnerPV,TVPV,ClaimAdjustment,Return,ReinvestmentRate |
    Format-Table -AutoSize

if ($WriteSchedules) {
    $results | Select-Object ID,Name,Prob,Raw,Unit,OwnerPV,TVPV,ClaimAdjustment,TerminalSales,TerminalEBIT,
        TerminalNOPAT,TerminalInterest,TerminalTax,TerminalNI,TerminalReinvestment,TerminalNetBorrow,
        TerminalFCFE,TerminalValue,Return,ReinvestmentRate,GrossRecovery |
        Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    foreach ($z in $results) {
        if ($z.ID -eq 'D') { continue }
        $z.Rows | Export-Csv (Join-Path $PSScriptRoot "02-model-schedule-$($z.ID).csv") -NoTypeInformation
        $z.Lines | Export-Csv (Join-Path $PSScriptRoot "02-model-lines-$($z.ID).csv") -NoTypeInformation
        $z.Rows | Format-Table Period,Revenue,Growth,EBITMargin,NI,DA,Capex,WCInvestment,OtherInvestment,DebtAdded,OwnerCF -AutoSize
        $z | Select-Object ID,TerminalSales,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalTax,TerminalNI,
            TerminalReinvestment,TerminalNetBorrow,TerminalFCFE,TerminalValue | Format-List
    }
}
if ($Mode -in @('All','Sensitivities')) {
    $sensitivity = foreach ($Id in $cases.Keys) {
        [pscustomobject]@{ ID=$Id
            Minus100=(Invoke-Case $Id $base ($r-[decimal]0.01) $false $false).Unit
            Plus100=(Invoke-Case $Id $base ($r+[decimal]0.01) $false $false).Unit
            NoBorrow=(Invoke-Case $Id $base $r $true $false).Unit
            HoldP8=(Invoke-Case $Id $base $r $false $true).Unit }
    }
    $sensitivity | Format-Table -AutoSize
    if ($WriteSchedules) { $sensitivity | Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation }
}
if ($Mode -in @('All','Ranges')) {
    $ranked = foreach ($name in $ranges.Keys) {
        $lo = $base.Clone(); $hi = $base.Clone()
        $lo[$name] = $ranges[$name][0]; $hi[$name] = $ranges[$name][1]
        $loCases = foreach ($Id in $cases.Keys) { Invoke-Case $Id $lo $r $false $false }
        $hiCases = foreach ($Id in $cases.Keys) { Invoke-Case $Id $hi $r $false $false }
        $loValue = Get-Weighted $loCases; $hiValue = Get-Weighted $hiCases
        [pscustomobject]@{ Assumption=$name; Low=$lo[$name]; High=$hi[$name]; AtLow=$loValue; AtHigh=$hiValue
            Swing=[Math]::Abs($hiValue-$loValue) }
    }
    $ranked = $ranked | Sort-Object Swing -Descending
    $ranked | Format-Table -AutoSize
    if ($WriteSchedules) { $ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation }
}

