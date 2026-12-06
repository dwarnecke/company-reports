param(
    [ValidateSet('Run','Screen','Export','Final','Additional')]
    [string]$Mode = 'Run',
    [hashtable]$Override = @{}
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Vector([string]$Line) {
    foreach ($item in $Line.Split(' ', [StringSplitOptions]::RemoveEmptyEntries)) {
        [decimal]::Parse($item, [Globalization.CultureInfo]::InvariantCulture)
    }
}

function Get-Blend($From, $To, [decimal]$Weight) {
    for ($i = 0; $i -lt $From.Count; $i++) {
        [decimal]$From[$i] + ([decimal]$To[$i] - [decimal]$From[$i]) * $Weight
    }
}

function Get-Curve($Start, $Middle, $End, [int]$Year, [int]$Pre, [int]$Years) {
    if ($Year -le $Pre) { Get-Blend $Start $Middle (([decimal]$Year - 1) / ($Pre - 1)) }
    else { Get-Blend $Middle $End (([decimal]$Year - $Pre) / ($Years - $Pre)) }
}

function Get-Option($Options,[string]$Key,[decimal]$Default) {
    if ($Options.ContainsKey($Key)) { return [decimal]$Options[$Key] }
    $Default
}

function Get-Driver($Knots,[int]$Year) {
    if ($Year -eq 1) { Get-Vector $CommonP1; return }
    $before = 1
    foreach ($after in ($Knots.Keys | Sort-Object)) {
        if ($Year -eq $after) { Get-Vector $Knots[$after]; return }
        if ($Year -lt $after) {
            $left = $CommonP1
            if ($before -ne 1) { $left = $Knots[$before] }
            Get-Blend @(Get-Vector $left) @(Get-Vector $Knots[$after]) (([decimal]$Year - $before) / ($after - $before))
            return
        }
        $before = $after
    }
    throw "No driver knot for period $Year"
}

function Get-Sales($Driver) {
    $Driver[0] * $Driver[1] * $Driver[2] * $Driver[3]
    $Driver[4] * $Driver[5] * $Driver[6]
    $Driver[4] * $Driver[5] * $Driver[7]
    $Driver[8] * $Driver[9] * $Driver[10]
    $Driver[11] * $Driver[12]
    $Driver[13] * $Driver[14]
    $Driver[15] * $Driver[16] * $Driver[17] / [decimal]1000000
}

function Get-Total($Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += [decimal]$value }
    $sum
}

function Get-Opening {
    $stub = $Q4PreValuation
    $cashProfit = ([decimal]$PostQuarter.Q4EBIT - $BaseCoupon / 4) * (1 - [decimal]$PostQuarter.Q4Tax)
    $wcChange = $stub * [decimal]$PostQuarter.Q4WC
    $operatingCash = $stub * ($cashProfit + [decimal]$PostQuarter.Q4DA - [decimal]$PostQuarter.Q4Capex - [decimal]$PostQuarter.Q4WC)
    $excess = $SeptemberCash + $ExtraLiquid + $operatingCash - [decimal]$PostQuarter.OctEquity - [decimal]$PostQuarter.TaalasCash - $MinCash
    $pp = [decimal]$September.PPE + $stub * ([decimal]$PostQuarter.Q4Capex - [decimal]'.30')
    $goodwillAdd = [decimal]'4.92' + [decimal]'.85'
    $acquisitionIntangibles = ([decimal]$PostQuarter.WorldLabsStock + [decimal]$PostQuarter.TaalasCash + [decimal]$PostQuarter.TaalasStock) - $goodwillAdd
    [pscustomobject]@{
        Excess=$excess; CashBridge=$operatingCash; AR=[decimal]$September.AR + $wcChange
        Inv=[decimal]$September.Inv; Pre=[decimal]$September.Pre; AP=[decimal]$September.AP; Acc=[decimal]$September.Acc
        PPE=$pp; Int=[decimal]$September.Int - $stub * [decimal]'.85' + $acquisitionIntangibles
        Good=[decimal]$September.Good + $goodwillAdd; OtherAssets=[decimal]$September.OtherAssets + [decimal]$PostQuarter.OctEquity - $ExtraLiquid
        OtherLiab=[decimal]$September.OtherLiab; NWC=$SepWC + $wcChange; Debt=$FaceDebt
    }
}

function Get-Case([string]$Id,$Options) {
    $rate = $Treasury + $Erp + (Get-Option $Options 'rate' 0)
    $g = Get-Option $Options 'g' $Growth
    $opening = Get-Opening
    $discountFactor = [decimal]1
    if ($Id -eq 'F') {
        for ($p = 1; $p -le $Recovery.Year; $p++) { $discountFactor *= 1 + $rate }
        $recoveryNet = (Get-Total $Recovery.Assets) - (Get-Total $Recovery.Claims)
        $unfloored = $recoveryNet / $discountFactor / $Shares
        return [pscustomobject]@{
            ID='F'; Name='Commitment Restructuring'; Prob=$Recovery.Prob
            Value=[Math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Rows=@()
        }
    }

    $profile = $Profiles[$Id]
    $years = $profile.Years
    $pre = $profile.Pre
    $R = [decimal]$profile.Return
    if ($R -eq 0) { $R = $rate } else { $R += (Get-Option $Options 'R' 0) }
    $L = $Leverage
    if ($Options.ContainsKey('noDebt')) { $L = [decimal]0 }
    $newRate = Get-Option $Options 'coupon' $NewCoupon
    $unitFactor = Get-Option $Options 'gpuUnits' $StartGpuScale
    $priceFactor = Get-Option $Options 'gpuPrice' $StartGpuPrice
    $bomShift = Get-Option $Options 'gpuCost' $StartGpuCostShift
    $opShift = Get-Option $Options 'opex' $StartOpexShift
    $taxShift = Get-Option $Options 'tax' 0
    $wcFactor = Get-Option $Options 'wc' 1
    $capFactor = Get-Option $Options 'capex' 1
    $otherFactor = Get-Option $Options 'other' 1
    $lossFactor = Get-Option $Options 'loss' 1
    $cycleFactor = Get-Option $Options 'cycle' 1
    $initialFactor = Get-Option $Options 'initial' 1
    $cpuPrice = Get-Option $Options 'cpuPrice' 1
    $cpuAttach = Get-Option $Options 'cpuAttach' 1
    $clientScale = Get-Option $Options 'client' 1
    $gamingScale = Get-Option $Options 'gaming' 1
    $embeddedScale = Get-Option $Options 'embedded' 1
    $otherBOM = Get-Option $Options 'otherBOM' 0
    $warrants = [decimal]$profile.Warrants * (Get-Option $Options 'warrants' 1) / 1000
    $excess = $opening.Excess + (Get-Option $Options 'excess' 0)
    $warrants = [Math]::Min([decimal]'.32',$warrants)
    $p1 = @(Get-Sales @(Get-Vector $CommonP1))
    $p1Dc = $p1[0] + $p1[1] + $p1[2]
    $p1Gaming = $p1[4] + $p1[5]

    $rows = [Collections.Generic.List[object]]::new()
    $losses = @(Get-Vector $profile.Loss)
    $investments = @(Get-Vector $profile.Add)
    $assetOther = $opening.OtherAssets
    $debt = $opening.Debt
    $intAsset = $opening.Int
    $ppe = $opening.PPE
    $nwc = $opening.NWC
    $coupon = $BaseCoupon
    $equity = $MinCash + $ppe + $intAsset + $opening.Good + $assetOther + $nwc - $opening.OtherLiab - $debt
    $previousRevenue = (Get-Total $Q4Revenue) + [decimal]'35.166'
    $pvFlows = [decimal]0
    $pvAfterVesting = [decimal]0
    $preRow = $null

    for ($year = 1; $year -le $years; $year++) {
        $driver = @(Get-Driver $Drivers[$Id] $year)
        if ($year -eq $years - 1) {
            $lastDriver = @(Get-Driver $Drivers[$Id] $years)
            $driver = $lastDriver.Clone()
            # Scale the physical activity behind every product at the terminal approach.
            foreach ($i in @(0,4,8,11,13,15)) { $driver[$i] /= [decimal]'1.046' }
        }
        $cycle = [decimal]0
        if ($year -eq 2) { $cycle = 1 }
        if ($year -eq 3) { $cycle = [decimal]'.34' }
        if ($years -eq 20 -and $LaterCycles.ContainsKey($year)) { $cycle = [decimal]$LaterCycles[$year] }
        $cycle *= $cycleFactor
        $sensitivityRamp = [Math]::Min([decimal]1, ([decimal]$year - 1) / 3)
        $driver[4] *= 1 + ($unitFactor - 1) * $sensitivityRamp
        $driver[1] *= 1 + ($cpuAttach - 1) * $sensitivityRamp
        $driver[9] *= 1 + ($clientScale - 1) * $sensitivityRamp
        $driver[11] *= 1 + ($gamingScale - 1) * $sensitivityRamp
        $driver[13] *= 1 + ($gamingScale - 1) * $sensitivityRamp
        $driver[15] *= 1 + ($embeddedScale - 1) * $sensitivityRamp
        $raw = @(Get-Sales $driver)
        $sales = $raw.Clone()
        $sales[0] *= (1 - $LossCycle[0] * $cycle) * (1 + ($cpuPrice - 1) * $sensitivityRamp)
        $sales[1] *= (1 - $LossCycle[1] * $cycle) * (1 + ($priceFactor - 1) * $sensitivityRamp)
        $sales[2] *= 1 - $LossCycle[1] * $cycle
        $sales[3] *= 1 - $LossCycle[2] * $cycle
        $sales[4] *= 1 - $LossCycle[3] * $cycle
        $sales[5] *= 1 - $LossCycle[3] * $cycle
        $sales[6] *= 1 - $LossCycle[4] * $cycle

        if ($year -eq 1) {
            $group = @(0,0,0,1,2,2,3)
            $weights = @(($p1[0]/$p1Dc), ($p1[1]/$p1Dc), ($p1[2]/$p1Dc), 1, ($p1[4]/$p1Gaming), ($p1[5]/$p1Gaming), 1)
            for ($i = 0; $i -lt $sales.Count; $i++) {
                $j = $group[$i]
                $sales[$i] = $sales[$i] * $initialFactor * (1 - $FY27Excluded * $FY27Q4Share[$j]) + $Q4PostValuation * $Q4Revenue[$j] * $weights[$i]
                $raw[$i] = $sales[$i]
            }
        }
        $revenue = Get-Total $sales
        $dc = $sales[0] + $sales[1] + $sales[2]
        $costRates = @(Get-Curve @(Get-Vector $StartCost) @(Get-Vector $profile.CostPre) @(Get-Vector $profile.CostEnd) $year $pre $years)
        $opRates = @(Get-Curve @(Get-Vector $StartOp) @(Get-Vector $profile.OpPre) @(Get-Vector $profile.OpEnd) $year $pre $years)
        $wcRates = @(Get-Curve @(Get-Vector $StartWC) @(Get-Vector $profile.WcPre) @(Get-Vector $profile.WcEnd) $year $pre $years)
        $capRates = @(Get-Curve @(Get-Vector $StartCap) @(Get-Vector $profile.CapPre) @(Get-Vector $profile.CapEnd) $year $pre $years)
        $cashCOGS = [decimal]0
        for ($i = 0; $i -lt $sales.Count; $i++) { $cashCOGS += $sales[$i] * $costRates[$i] }
        # ASP varies separately from per-package input cost.
        $basePriceGpuSales = $raw[1] * (1 - $LossCycle[1] * $cycle)
        $cashCOGS += ($basePriceGpuSales - $sales[1]) * $costRates[1] + $basePriceGpuSales * $bomShift * $sensitivityRamp
        $baseCpuSales = $raw[0] * (1 - $LossCycle[0] * $cycle)
        $cashCOGS += ($baseCpuSales - $sales[0]) * $costRates[0] + ($revenue - $sales[1] - $sales[2]) * $otherBOM * $sensitivityRamp
        if ($Id -eq 'E' -and $year -ge 2 -and $year -le 4) { $cashCOGS += $revenue * [decimal]'.085' }
        $cashCOGS += $revenue * [decimal]'.018' * $cycle
        $designBase = $revenue + [decimal]'.58' * ((Get-Total $raw) - $revenue)
        $rd = $designBase * ($opRates[0] + $opShift * $sensitivityRamp)
        $sga = $designBase * $opRates[1]
        $sbc = $designBase * $opRates[2]
        $capex = ($capRates[0] * $revenue + $capRates[1] * $dc) * $capFactor
        $physicalDA = [Math]::Min($ppe + $capex, ($ppe + $capex / 2) * $PhysicalDecay)
        $intDA = [Math]::Min($intAsset,$AcquiredAmortization[$year-1])
        $loss = [decimal]0
        $investment = [decimal]0
        if ($year -le 5) { $loss = $losses[$year-1] * $lossFactor; $investment = $investments[$year-1] }
        if ($year -eq $years) { $loss = $revenue * [decimal]'.002' * $lossFactor }
        if ($year -gt 5 -and $year -lt $years) { $loss = $revenue * [decimal]'.002' * $lossFactor }
        $ar = $revenue * $wcRates[0] / 365 * $wcFactor
        $inv = $cashCOGS * ($wcRates[1] + 19 * $cycle) / 365 * $wcFactor
        $prepaid = $revenue * $wcRates[3] * $wcFactor
        $ap = $cashCOGS * $wcRates[2] / 365
        $acc = $revenue * $wcRates[4]
        if ($Options.ContainsKey('freeze') -and $year -gt $pre) {
            $scale = $revenue / $preRow.Revenue
            $capex = $preRow.Capex * $scale
            $targetDA = $preRow.DA * $scale
            $intDA = [Math]::Min($intAsset,[Math]::Min($intDA,$targetDA))
            $physicalDA = $targetDA - $intDA
            if ($physicalDA -gt $ppe + $capex) { throw "Physical D&A exceeds asset balance in $Id period $year" }
            $ar = $preRow.AR * $scale
            $inv = $preRow.Inv * $scale
            $prepaid = $preRow.Prepaid * $scale
            $ap = $preRow.AP * $scale
            $acc = $preRow.Acc * $scale
        }
        $da = $physicalDA + $intDA
        $ebit = $revenue - $cashCOGS - $rd - $sga - $sbc - $loss - $da
        if ($year -eq 1) {
            $stubEbit = $Q4PostValuation * [decimal]$PostQuarter.Q4EBIT
            $originalStubEbit = $Q4PostValuation * (Get-Total $Q4Revenue) * (($ebit + $loss) / $revenue)
            $sga -= $stubEbit - $originalStubEbit
            $ebit += $stubEbit - $originalStubEbit
        }
        if ($Options.ContainsKey('freeze') -and $year -gt $pre) {
            $targetEbit = $revenue * $preRow.Margin
            $sga += $ebit - $targetEbit
            $ebit = $targetEbit
        }

        $cashTaxRate = $CashRateStart + ($CashRateEnd - $CashRateStart) * ([decimal][Math]::Min($year,8)-1) / 7 + $taxShift
        $cashCredit = [decimal]0
        if ($year -le $TaxBenefits.Count) { $cashCredit = $TaxBenefits[$year-1] }
        $interest = $coupon
        $pretax = $ebit - $interest
        $cashTax = [Math]::Max([decimal]0,$pretax * $cashTaxRate - $cashCredit)
        $ni = $pretax - $cashTax
        $closingWC = $ar + $inv + $prepaid - $ap - $acc
        $deltaWC = $closingWC - $nwc
        $other = ($capRates[2] * $revenue + $investment) * $otherFactor
        # Incremental long-lived tooling, technology access and ecosystem capital
        # brings the last explicit year to the terminal economic reinvestment rate.
        if ($year -gt $pre) {
            $fade = ([decimal]$year - $pre) / ($years - $pre)
            $matureInvestment = ($g / $R) * [Math]::Max([decimal]0, $ebit * (1 - $cashTaxRate))
            $matureOther = [Math]::Max([decimal]0, $matureInvestment - $capex + $da - $deltaWC)
            $other += ($matureOther - $other) * $fade
        }
        $netInvestment = $capex - $da + $deltaWC + $other
        $netBorrow = [Math]::Max(-$debt,$L * $netInvestment)
        $owner = $ni - $netInvestment + $netBorrow

        $ppe += $capex - $physicalDA
        $intAsset -= $intDA
        $assetOther += $other
        $nwc = $closingWC
        $debt += $netBorrow
        $coupon += $netBorrow * $newRate
        if ($Maturity.ContainsKey($year)) {
            $coupon += [decimal]$Maturity[$year] * ($newRate - [decimal]$MaturityCoupon[$year])
        }
        $equity += $ni - $owner
        $operatingAssets = $MinCash + $ar + $inv + $prepaid + $ppe + $intAsset + $opening.Good + $assetOther
        $operatingLiab = $ap + $acc + $opening.OtherLiab
        $check = $operatingAssets - $operatingLiab - $debt - $equity
        if ([Math]::Abs($check) -gt [decimal]'.00000001') { throw "Unbalanced $Id period $year" }
        $discountFactor *= 1 + $rate
        $pv = $owner / $discountFactor
        $pvFlows += $pv
        if ($year -gt $WarrantYr) { $pvAfterVesting += $pv }
        $row = [pscustomobject]@{
            ID=$Id; Period=$year; Revenue=$revenue; Growth=$revenue/$previousRevenue-1; DC=$dc
            CPU=$sales[0]; GPU=$sales[1]; Systems=$sales[2]; Client=$sales[3]; Gaming=($sales[4]+$sales[5]); Embedded=$sales[6]
            Nodes=$driver[0]; HostShare=$driver[1]; SocketsPerNode=$driver[2]; CPUASP=$driver[3]*(1+($cpuPrice-1)*$sensitivityRamp); GpuNodes=$driver[4]
            GpuPerNode=$driver[5]; GPUASP=$driver[6]*(1+($priceFactor-1)*$sensitivityRamp); SystemPerPackage=$driver[7]
            PcUnits=$driver[8]; PcAttach=$driver[9]; PcASP=$driver[10]; ConsoleUnits=$driver[11]; ConsoleASP=$driver[12]
            RadeonUnits=$driver[13]; RadeonASP=$driver[14]; EmbeddedPrograms=$driver[15]; EmbeddedUnitsPerProgram=$driver[16]
            EmbeddedASP=$driver[17]; Cycle=$cycle; CashCOGS=$cashCOGS; Research=$rd; SalesAdmin=$sga; SBC=$sbc
            NetLeaseCloudExpense=$loss; DA=$da; PhysicalDA=$physicalDA; IntDA=$intDA; EBIT=$ebit
            Margin=$ebit/$revenue; Interest=$interest; CashTax=$cashTax; NI=$ni; Capex=$capex; ChangeWC=$deltaWC
            Other=$other; NetInvestment=$netInvestment; NetBorrow=$netBorrow; Owner=$owner; DiscountFactor=$discountFactor; PV=$pv
            Cash=$MinCash; AR=$ar; Inv=$inv; Prepaid=$prepaid; PPE=$ppe; Intangible=$intAsset; Goodwill=$opening.Good
            OtherOpAssets=$assetOther; AP=$ap; Acc=$acc; OtherOpLiab=$opening.OtherLiab; Assets=$operatingAssets
            Liab=$operatingLiab; NWC=$nwc; Debt=$debt; Equity=$equity; BalanceCheck=$check
        }
        $rows.Add($row)
        if ($year -eq $pre) { $preRow = $row }
        $previousRevenue = $revenue
    }

    $last = $rows[$rows.Count-1]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalTax = $CashRateEnd + $taxShift
    $terminalNOPAT = $terminalEBIT * (1 - $terminalTax)
    $terminalNI = ($terminalEBIT - $coupon) * (1 - $terminalTax)
    $terminalInvestment = $g / $R * $terminalNOPAT
    $terminalBorrow = $L * $terminalInvestment
    $terminalFlow = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFlow / ($rate - $g)
    $terminalPV = $terminalValue / $discountFactor
    $vestDF = [decimal]1
    for ($i=1; $i -le $WarrantYr; $i++) { $vestDF *= 1 + $rate }
    $claim = [Math]::Max([decimal]0,($pvAfterVesting + $terminalPV - $Shares * [decimal]'.01' / $vestDF) * $warrants / ($Shares + $warrants))
    $unfloored = ($pvFlows + $terminalPV + $excess - $claim) / $Shares
    [pscustomobject]@{
        ID=$Id; Name=$profile.Name; Prob=[decimal]$profile.Prob; Value=[Math]::Max([decimal]0,$unfloored)
        Unfloored=$unfloored; R=$R; Reinvest=$g/$R; Rate=$rate; G=$g; L=$L; Years=$years; Pre=$pre
        P1=$rows[0].Revenue; P5=$rows[4].Revenue; P10=$rows[9].Revenue; Last=$last
        PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
        TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalFlow=$terminalFlow
        TerminalValue=$terminalValue; TerminalPV=$terminalPV; Excess=$excess; Claim=$claim; Warrants=$warrants; Rows=$rows
    }
}

function Get-Run($Options) {
    foreach ($id in @('A','B','C','D','E','F','G')) { Get-Case $id $Options }
}

function Get-Weighted($Cases) {
    $weighted = [decimal]0
    $totalProbability = [decimal]0
    foreach ($case in $Cases) {
        $weighted += $case.Prob * $case.Value
        $totalProbability += $case.Prob
    }
    if ($totalProbability -ne 1) { throw 'Probability total must equal 1' }
    $weighted
}

$testFactor = [decimal]1
for ($i=0; $i -lt 2; $i++) { $testFactor *= [decimal]'1.10' }
if ([decimal]121 / $testFactor -ne [decimal]100) { throw 'Decimal discount check failed' }

$cases = @(Get-Run $Override)
$weighted = Get-Weighted $cases
$opening = Get-Opening
Write-Output ("Date 2026-12-04, Treasury {0}, ERP {1}, r {2}, g {3}, shares {4}, excess assets {5:F6}, latest IC {6:F6}, L {7:F10}, post-September modeled organic cash {8:F6}." -f $Treasury,$Erp,($Treasury+$Erp),$Growth,$Shares,$opening.Excess,$SepIC,$Leverage,$opening.CashBridge)
Write-Output ("Weighted value {0:F6}" -f $weighted)
$cases | Select-Object ID,Name,Prob,Value,Unfloored,P1,P5,P10,PVFlows,TerminalPV,Claim,R,Reinvest | Format-Table -AutoSize

if ($Mode -ne 'Run') {
    $candidates = $ScenarioRanges.GetEnumerator()
    if ($Mode -eq 'Final') { $candidates = $candidates | Where-Object { $_.Key -in @('Price','BOM','Overhead','CpuPrice','Units') } }
    if ($Mode -eq 'Additional') { $candidates = $candidates | Where-Object { $_.Key -in @('CpuPrice','CpuAttach','Client','Gaming','Embedded','OtherBOM') } }
    $screen = foreach ($item in $candidates) {
        $low = $Override.Clone()
        $high = $Override.Clone()
        $low[$item.Value[0]] = $item.Value[1]
        $high[$item.Value[0]] = $item.Value[2]
        $valuesLow = Get-Weighted @(Get-Run $low)
        $valuesHigh = Get-Weighted @(Get-Run $high)
        [pscustomobject]@{Assumption=$item.Key; Low=$item.Value[1]; High=$item.Value[2]; LowValue=$valuesLow; HighValue=$valuesHigh; Spread=[Math]::Abs($valuesHigh-$valuesLow)}
    }
    $screen | Sort-Object Spread -Descending | Format-Table -AutoSize
}
if ($Mode -eq 'Additional') {
    $screen | Sort-Object Spread -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-additional-screen.csv') -NoTypeInformation
}
if ($Mode -in @('Export','Final')) {
    $sensitivity = foreach ($case in $cases) {
        $lo = $Override.Clone(); $lo['rate'] = '-.01'
        $hi = $Override.Clone(); $hi['rate'] = '.01'
        $nd = $Override.Clone(); $nd['noDebt'] = $true
        $fr = $Override.Clone(); $fr['freeze'] = $true
        [pscustomobject]@{ID=$case.ID; Minus100=(Get-Case $case.ID $lo).Value; Plus100=(Get-Case $case.ID $hi).Value; NoNewDebt=(Get-Case $case.ID $nd).Value; PreFade=(Get-Case $case.ID $fr).Value}
    }
    $cases | Select-Object * -ExcludeProperty Rows,Last | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $cases.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
    $screen | Sort-Object Spread -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot $(if ($Mode -eq 'Final') {'02-model-key-sensitivity.csv'} else {'02-model-screen.csv'})) -NoTypeInformation
    $sensitivity | Format-Table -AutoSize
}

