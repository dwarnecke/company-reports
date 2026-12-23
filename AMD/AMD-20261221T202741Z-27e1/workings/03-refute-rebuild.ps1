param([switch]$Quiet)
$ErrorActionPreference = 'Stop'
# Prior driver inputs only. This script does not execute the prior DCF or read any forecast schedule.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$IndependentRate = [double]($Treasury + $Premium)
$FiscalQuarter = 91
# Q3 10-Q cash flow warrant add-back less the below-EBIT remeasurement, a proxy for Q4 only.
$WarrantStubProxy = 1.179d - 1.097d
$ExcessAssets = [double]($SepLiquid + $SepToDateOperatingFcf - $SepToDateEmployeeWithholdingNet - $OctoberEquity - $AnthropicClosing - $TaalasClosingCash - $OperatingCashFloor - $RestrictedCashReserve + ($MarketableEquity-$RestrictedMarketable)*$MarketableReleaseFactor - $TaalasExpectedContingentCash)
$DebtWeight = [double]($BookDebt / ($BookEquity + $BookDebt + $WarrantBook - $SepLiquid + $OperatingCashFloor + $RestrictedCashReserve - $MarketableEquity + $RestrictedMarketable))
$Merchant = @{
    ID='H'; Name='Merchant Stack Lock-In'; P=.05d; Research=@(80,95); Cycle=4; Warrant=.105d
    Cpu=@(6.86,7.85,8.17,7.02,7.44,7.78,8.10,8.40,8.65,8.88); CpuPrice=@(4.18,4.12,4.10)
    Ai=@(1.59,2.00,1.83,1.13,1.25,1.32,1.38,1.43,1.47,1.51); AiPrice=@(27.2,22.2,20.4)
    ClientShare=@(.26,.30,.33); ConsoleTake=.98d; AdaptiveTake=1d; Network=@(.034,.033,.036)
    CpuGross=@(.59,.58,.57); AiGross=@(.48,.42,.42); ResearchRatio=@(.14,.150,.141); SalesRatio=@(.063,.064,.060); SbcRatio=@(.027,.029,.026)
    CapexRatio=@(.044,.036,.034); WorkingProfile=@(65,113,75,.048,.053); CapacityLoss=@(.40,.85,2.00,3.30,1.20,.45,.20,0,0,0); NewStrategic=@(.95,.60,.15,0,0,0,0,0,0,0)
}
$Stages = @(
    @{ ID='Original'; FiscalCorrection=$false; RdCorrection=$false; AddMerchant=$false },
    @{ ID='F1'; FiscalCorrection=$true; RdCorrection=$false; AddMerchant=$false },
    @{ ID='F2'; FiscalCorrection=$true; RdCorrection=$true; AddMerchant=$false },
    @{ ID='F3'; FiscalCorrection=$true; RdCorrection=$true; AddMerchant=$true },
    @{ ID='F4'; FiscalCorrection=$true; RdCorrection=$true; AddMerchant=$true; InterestPrecision=$true },
    @{ ID='F5'; FiscalCorrection=$true; RdCorrection=$true; AddMerchant=$true; InterestPrecision=$true; GrossStub=$true }
)

function Get-ThreePointValue($Series, [int]$Index) {
    $blend = if ($Index -lt 4) {$Index/4d} else {($Index-4)/5d}
    $left = if ($Index -lt 4) {0} else {1}
    return [double]($Series[$left]*(1-$blend)+$Series[$left+1]*$blend)
}

function Get-RolloverInterest([double]$Debt, [int]$Year, [bool]$PreservePrecision) {
    $interestOnPrincipal = 0d
    foreach ($tranche in $CouponByMaturity) {
        $coupon = if ($tranche[0] -ge $Year) {$tranche[2]} else {$RefinanceCoupon}
        $interestOnPrincipal += $tranche[1]*$coupon
    }
    $increment = if ($PreservePrecision) { [math]::Max(0.0,$Debt-$Principal) } else { [math]::Max(0,$Debt-$Principal) }
    return ($interestOnPrincipal / $Principal * [math]::Min($Debt,$Principal)) + $increment*$RefinanceCoupon
}

function Measure-Rebuild($Case, $Stage, [double]$Discount, [double]$Funding, $Peak) {
    $records = [Collections.Generic.List[object]]::new()
    $parts = 'Cpu','Ai','Net','Client','Gaming','Embedded'
    $fixedAssets = [double]($OpeningGoodwill+$OpeningLeaseNet+$OpeningOtherOperating)
    $wc = [double]($OpeningWorking.AR+$OpeningWorking.Inventory+$OpeningWorking.Prepaid+$OperatingCashFloor+$RestrictedCashReserve-$OpeningWorking.AP-$OpeningWorking.Accrued)
    $ppe = [double]$OpeningDepreciablePpe
    $patents = [double]$OpeningIntangibles
    $stakes = [double]$OpeningOtherStrategic
    $taxLeft = [double]$OpeningTaxAssets
    $debt = [double]$Principal
    $equity = $fixedAssets + $wc + $ppe + $patents + $stakes - $debt
    $attributable = 0d
    $warrantIssued = 0d
    $lastRd = 0d

    for ($i=0; $i -lt 10; $i++) {
        $period = $i+1
        $cycle = ($period -eq $Case.Cycle)
        $supplyBreak = ($Case.ID -eq 'F' -and $period -in @(3,4,5,6))
        $nodeShock = if ($supplyBreak) {@(.085d,.110d,.045d,.020d)[$period-3]} else {0d}
        $cMargin = if ($cycle) {.042d} else {$nodeShock}
        $shipFactor = if ($cycle) {.75d} elseif ($supplyBreak) {@(.74d,.69d,.84d,.93d)[$period-3]} else {1d}
        $adaptiveFactor = if ($cycle) {.65d} elseif ($supplyBreak) {@(.84d,.77d,.92d,.97d)[$period-3]} else {1d}
        $spread = if ($cycle) {.97d} else {1d}
        $sales = @{
            Cpu=$Case.Cpu[$i]*(Get-ThreePointValue $Case.CpuPrice $i)*$spread
            Ai=$Case.Ai[$i]*(Get-ThreePointValue $Case.AiPrice $i)*$spread
            Client=$PCMarketUnits[$i]*(Get-ThreePointValue $Case.ClientShare $i)*$PCNetPrice[$i]*$shipFactor
            Gaming=($ConsoleUnits[$i]*$ConsoleNetPrice[$i]*$Case.ConsoleTake+$GraphicsUnits[$i]*$GraphicsNetPrice[$i])*$shipFactor
            Embedded=($EmbeddedLegacy*[math]::Pow($EmbeddedRetention,$period)+$EmbeddedCohorts[$i]*$Case.AdaptiveTake)*$adaptiveFactor
        }
        $sales.Net = ($sales.Cpu+$sales.Ai)*(Get-ThreePointValue $Case.Network $i)
        if ($period -eq 1) {
            $outgoingDays = if ($Stage.FiscalCorrection) {4} else {5}
            foreach ($part in $parts) {
                $sales[$part] = $sales[$part] + $Q4FY26[$part]*5/$FiscalQuarter - $sales[$part]*$FY27Q4Fraction*$outgoingDays/$FiscalQuarter
            }
            if ($Stage.GrossStub) { $sales.Ai += $WarrantStubProxy*5/$FiscalQuarter }
        }
        $margins = @{Cpu=(Get-ThreePointValue $Case.CpuGross $i); Ai=(Get-ThreePointValue $Case.AiGross $i); Net=.54d; Client=.445d; Gaming=.305d; Embedded=.643d}
        $revenue = 0d
        $manufacturing = 0d
        foreach ($part in $parts) {
            $revenue += $sales[$part]
            $manufacturing += $sales[$part]*(1-$margins[$part]+$cMargin)
        }
        $rd = $revenue*(Get-ThreePointValue $Case.ResearchRatio $i)
        if ($Stage.RdCorrection) {
            if ($cycle -or ($Case.ID -eq 'F' -and $period -eq 3)) { $rd = [math]::Max($rd,$lastRd) }
            if ($Case.ID -eq 'F' -and $period -eq 4) { $rd = [math]::Max($rd,.90d*$lastRd) }
        }
        $lastRd = $rd
        $sga = $revenue*(Get-ThreePointValue $Case.SalesRatio $i)
        $sbc = $revenue*(Get-ThreePointValue $Case.SbcRatio $i)
        $capex = $revenue*(Get-ThreePointValue $Case.CapexRatio $i)
        if ($supplyBreak -and $period -le 4) { $capex += 1.1d }
        $deductibleWear = $ppe*.245d+$capex*.095d
        $amort = [math]::Max(0.0,[math]::Min($patents,[double]$IntangibleRunoff[$i]))
        $da = $deductibleWear+$amort
        $ebit = $revenue-$manufacturing-$rd-$sga-$sbc-$Case.CapacityLoss[$i]-$amort
        $ageBuffer = if ($cycle -or $supplyBreak) {@(7,15)} else {@(0,0)}
        $p = $Case.WorkingProfile
        $wcNew = [math]::Max($OperatingCashFloor+$RestrictedCashReserve,.035d*$revenue) + (($p[0]+$ageBuffer[0])/365d+$p[3]-$p[4])*$revenue + ($p[1]+$ageBuffer[1]-$p[2])/365d*$manufacturing
        if ($null -ne $Peak -and $period -ge $Peak.Period) {
            $peakScale = $revenue/$Peak.Revenue
            $ebit = $Peak.Ebit*$peakScale
            $capex = $Peak.Capex*$peakScale
            $da = $Peak.Da*$peakScale
            $amort = [math]::Max(0.0,[math]::Min($patents,[math]::Min($da,$Peak.Amort*$peakScale)))
            $deductibleWear = $da-$amort
            $wcNew = $Peak.Wc*$peakScale
        }

        $interest = Get-RolloverInterest $debt (2027+$i) ([bool]$Stage.InterestPrecision)
        $rawTax = [math]::Max(0d,$ebit-$interest+.8d*$amort)*$TaxRate[$i]
        $credit = [math]::Min($taxLeft,[math]::Min($rawTax,$CreditUse[$i]))
        $tax = $rawTax-$credit
        $taxLeft -= $credit
        $income = $ebit-$interest-$tax
        $changeWc = $wcNew-$wc
        $otherInvestment = [double]$Case.NewStrategic[$i]
        $invested = $capex-$da+$changeWc+$otherInvestment
        $borrowing = [math]::Max(-$debt,$Funding*$invested)
        $fcfe = $income-$invested+$borrowing
        $warrantIssued += $Case.Warrant*$WarrantTiming[$i]
        if ($period -eq 2) { $warrantIssued += $ClosingTaalasFutureShares }
        $fraction = $BaseShares/($BaseShares+$warrantIssued)
        $attributable += $fcfe*$fraction/[math]::Pow(1+$Discount,$period)
        $ppe += $capex-$deductibleWear
        $patents -= $amort
        $stakes += $otherInvestment
        $debt += $borrowing
        $equity += $income-$fcfe
        $wc = $wcNew
        $assets = $fixedAssets+$wc+$ppe+$patents+$stakes
        if ([math]::Abs($assets-$debt-$equity) -gt 1e-7) { throw "Unbalanced $($Case.ID) $period" }
        $records.Add([pscustomobject][ordered]@{
            ID=$Case.ID; Period=$period; CPU=$sales.Cpu; AI=$sales.Ai; Network=$sales.Net; Client=$sales.Client; Gaming=$sales.Gaming; Embedded=$sales.Embedded
            Revenue=$revenue; Cost=$manufacturing; Rd=$rd; Sga=$sga; Sbc=$sbc; Loss=$Case.CapacityLoss[$i]; Amort=$amort; Ebit=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$tax; Income=$income; Capex=$capex; Da=$da; DeltaWc=$changeWc; Other=$otherInvestment; Investment=$invested; Borrow=$borrowing; Fcfe=$fcfe
            Wc=$wc; Ppe=$ppe; Intangibles=$patents; Stakes=$stakes; Assets=$assets; Debt=$debt; Equity=$equity; CurrentFraction=$fraction
        })
    }
    $last = $records[-1]
    $terminalEbit = $last.Ebit*(1+$LongGrowth)
    $terminalNopat = $terminalEbit*(1-$TaxRate[-1])
    $terminalInterest = Get-RolloverInterest $last.Debt 2037 ([bool]$Stage.InterestPrecision)
    $terminalIncome = $terminalNopat-$terminalInterest*(1-$TaxRate[-1])
    $terminalInvestment = $terminalNopat*$LongGrowth/$Discount
    $terminalBorrow = $terminalInvestment*$Funding
    $terminalCash = $terminalIncome-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalCash/($Discount-$LongGrowth)
    $terminalPv = $terminalValue*$last.CurrentFraction/[math]::Pow(1+$Discount,10)
    return [pscustomobject]@{
        Records=$records; Value=($attributable+$terminalPv+$ExcessAssets)/$BaseShares; ExplicitPv=$attributable; TerminalPv=$terminalPv
        TerminalEbit=$terminalEbit; TerminalIncome=$terminalIncome; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalCash=$terminalCash; TerminalValue=$terminalValue
    }
}

$surplus = $Recovery.Cash+$Recovery.AR*$Recovery.ArSale+$Recovery.Inventory*$Recovery.InventorySale+$Recovery.Property*$Recovery.PpeSale+$Recovery.IPAndGoingConcernSale+$Recovery.RestrictedInvestmentRecovery-$Recovery.PriorityAndCosts-$Recovery.Notes-$Recovery.NewDrawnCredit-$Recovery.SupplierAndEmployeeClaims-$Recovery.NetLeaseCapacityGuaranteeClaims-$Recovery.OtherClaims
$defaultValue = [math]::Max(0,$surplus)/$BaseShares/[math]::Pow(1+$IndependentRate,$Recovery.Period)
$stageRows = [Collections.Generic.List[object]]::new()
$resultRows = [Collections.Generic.List[object]]::new()
$allRecords = [Collections.Generic.List[object]]::new()
$forConsensus = [Collections.Generic.List[object]]::new()
foreach ($stage in $Stages) {
    $running = [decimal]0
    $cases = if ($stage.AddMerchant) { @($ScenarioInputs)+@($Merchant) } else {$ScenarioInputs}
    foreach ($case in $cases) {
        $answer = Measure-Rebuild $case $stage $IndependentRate $DebtWeight $null
        $probability = [decimal]$case.P
        if ($stage.AddMerchant -and $case.ID -eq 'A') { $probability -= .05d }
        $rounded = [math]::Round([decimal]$answer.Value,2,[MidpointRounding]::AwayFromZero)
        $running += $rounded*$probability
        $stageRows.Add([pscustomobject]@{Stage=$stage.ID; ID=$case.ID; Name=$case.Name; P=$probability; Value=$rounded})
        if ($stage.ID -eq 'F5') {
            $peak = $answer.Records | Sort-Object -Property @{Expression='Margin';Descending=$true},'Period' | Select-Object -First 1
            $low = (Measure-Rebuild $case $stage ($IndependentRate-.01) $DebtWeight $null).Value
            $high = (Measure-Rebuild $case $stage ($IndependentRate+.01) $DebtWeight $null).Value
            $noBorrow = (Measure-Rebuild $case $stage $IndependentRate 0 $null).Value
            $peakValue = (Measure-Rebuild $case $stage $IndependentRate $DebtWeight $peak).Value
            $resultRows.Add([pscustomobject]@{
                ID=$case.ID; Name=$case.Name; Probability=$probability; Value=$rounded; P1=$answer.Records[0].Revenue; P2=$answer.Records[1].Revenue
                P5=$answer.Records[4].Revenue; P10=$answer.Records[9].Revenue; Target5=$case.Research[0]; Target10=$case.Research[1]
                PeakP=$peak.Period; Low=$low; High=$high; NoBorrow=$noBorrow; PeakValue=$peakValue; ExplicitPV=$answer.ExplicitPv; TerminalPV=$answer.TerminalPv
                TerminalEbit=$answer.TerminalEbit; TerminalNi=$answer.TerminalIncome; TerminalInv=$answer.TerminalInvestment; TerminalBorrow=$answer.TerminalBorrow; TerminalCash=$answer.TerminalCash; TerminalValue=$answer.TerminalValue
            })
            foreach ($record in $answer.Records) { $allRecords.Add($record) }
            foreach ($record in $answer.Records[0..1]) { $forConsensus.Add([pscustomobject]@{ID=$case.ID; Period=$record.Period; Probability=$probability; Revenue=$record.Revenue; Income=$record.Income; EPS=$record.Income/$BaseShares}) }
        }
    }
    $stageRows.Add([pscustomobject]@{Stage=$stage.ID; ID='G'; Name='Creditor Restructuring'; P=.01d; Value=$defaultValue})
    $stageProb = [decimal]0
    foreach ($line in ($stageRows | Where-Object Stage -eq $stage.ID)) { $stageProb += $line.P }
    if ($stageProb -ne 1d) { throw "Stage $($stage.ID) probabilities sum to $stageProb." }
    '{0} weighted from printed outcome prices: {1:F4} -> {2:F2}' -f $stage.ID,$running,[math]::Round($running,2,[MidpointRounding]::AwayFromZero)
}
$resultRows.Add([pscustomobject]@{ID='G'; Name='Creditor Restructuring'; Probability=.01d; Value=$defaultValue; Low=0; High=0; NoBorrow=0; PeakValue=0})
$stageRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-stages.csv')
$resultRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-results.csv')
$allRecords | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-annual.csv')
$forConsensus | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-model-diagnostics.csv')
'Default surplus {0:N4}; before-floor value per share {1:N4}' -f $surplus,($surplus/$BaseShares/[math]::Pow(1+$IndependentRate,$Recovery.Period))
if (-not $Quiet) {
    $resultRows | Select-Object ID,Probability,Value,P1,P2,P5,P10,PeakP,Low,High,NoBorrow,PeakValue | Format-Table | Out-String -Width 180
}
