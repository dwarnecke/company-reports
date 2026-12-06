[CmdletBinding()]
param([switch]$Export)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Inputs in USD billions and billions of shares, unless otherwise noted.
# Load only the stated path drivers, never a Phase 2 cash-flow or valuation function.
$writeFiles = $Export.IsPresent
$phase2 = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw -Encoding UTF8
$inputs = [scriptblock]::Create($phase2.Substring(0, $phase2.IndexOf('function Get-Interest')))
. $inputs -Edition Final
$paths = $Scenarios
$published = [ordered]@{ A=266.17d; B=334.71d; C=159.15d; D=209.67d; E=201.22d; F=203.91d; G=0d; H=219.19d }
$researchSizes = @{
    A=@(51.6d,70.5d); B=@(58.2d,84.5d); C=@(43.1d,48.5d); D=@(40.9d,57.5d)
    E=@(40d,53.4d); F=@(36.1d,59d); H=@(47d,66.9d)
}
$filed = @{
    AsOf=[datetime]'2026-10-25'; Revenue=34.446d; Systems=26.142d; Service=6.901d
    Cash=7.239d+2.100d+4.756d; CurrentDebt=1.299d; LongDebt=5.233d
    AR=8.998d; Inventory=6.889d; OtherCurrent=1.913d; AP=6.696d; Deposits=3.585d
    PPE=5.854d; Intangibles=3.875d+.339d; OtherNoncurrent=3.437d
    NoncurrentTax=1.080d; OtherLiabilities=1.401d; Equity=26.106d; Shares=.798d
}
$asOf = [datetime]'2026-12-04'
$qEnds = @([datetime]'2027-01-31',[datetime]'2027-10-31',[datetime]'2028-01-30')
$balancePolicy = @{ Cash=2d; Dividend=.421d; Credit=1.20d }
$quarterStub = @{ Depreciation=.157d; Capex=.740d; WC=.550d; Acquisition=.045d; Interest=.068d; Tax=.135d }
$newQ1Mix = [decimal[]]@(8.70d,2.00d,.40d)
$decemberTreasury = .0508d
$decemberERP = .0462d
$rateBase = $decemberTreasury+$decemberERP
$sustainableGrowth = .035d
$taxPhase = [decimal[]]@(0,0,.15,.60,1,1,1,1,1,1)
$noteByPeriod = @{
    1=@(1.20d,.033d); 3=@(.70d,.048d); 4=@(.75d,.0175d); 5=@(.55d,.04d)
    9=@(.50d,.051d); 10=@(.45d,.046d); 15=@(.60d,.0585d); 21=@(1d,.0435d); 24=@(.75d,.0275d)
}

function Discount-Cash([decimal]$cash, [decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $years; $i++) { $factor *= 1+$rate }
    $cash / $factor
}
if ((Discount-Cash 121d .10d 2) -ne 100d -or $rateBase -ne .097d) { throw 'Known calculation failed.' }

function Get-AuditOpening([bool]$CorrectGuide, [bool]$RollStub) {
    [decimal]$q1Days = ($qEnds[0]-$filed.AsOf).Days
    [decimal]$expired = ($asOf-$filed.AsOf).Days / $q1Days
    [decimal]$remaining = ($qEnds[0]-$asOf).Days / $q1Days
    [decimal]$nextQ1 = ($asOf.AddYears(1)-$qEnds[1]).Days / ($qEnds[2]-$qEnds[1]).Days
    if (($qEnds[0]-$asOf).Days+273+($asOf.AddYears(1)-$qEnds[1]).Days -ne 365) { throw 'P1 date splice.' }
    $mix = [decimal[]]@($QuarterlySystems[0],$QuarterlyService[0],$QuarterlyOther[0])
    if ($CorrectGuide) { $mix = $newQ1Mix }
    $systems = $mix[0]*$remaining+9.10d+9.45d+9.80d+10.30d*$nextQ1
    $service = $mix[1]*$remaining+2d+2.13d+2.20d+2.30d*$nextQ1
    $other = $mix[2]*$remaining+.50d+.47d+.45d+.50d*$nextQ1
    $q1Revenue = $mix[0]+$mix[1]+$mix[2]
    $q1EBIT = .554d*$mix[0]+.353d*$mix[1]+.30d*$mix[2]-.155d*$q1Revenue
    $stubNI = ($q1EBIT-$quarterStub.Interest)*(1-$quarterStub.Tax)*$expired
    $stubWorking = $quarterStub.WC*$expired
    $stubPPE = ($quarterStub.Capex-.9d*$quarterStub.Depreciation)*$expired
    $stubIntangibles = ($quarterStub.Acquisition-.1d*$quarterStub.Depreciation)*$expired
    $stubCash = $stubNI-$stubWorking-$stubPPE-$stubIntangibles
    $wc = $filed.AR+$filed.Inventory+$filed.OtherCurrent-$filed.AP+$balancePolicy.Dividend-$filed.Deposits
    $debt = $filed.CurrentDebt+$filed.LongDebt
    $netOther = $filed.OtherNoncurrent-$balancePolicy.Credit-$filed.NoncurrentTax-$filed.OtherLiabilities
    $capital = $balancePolicy.Cash+$wc+$filed.PPE+$filed.Intangibles+$balancePolicy.Credit+$netOther
    $excess = $filed.Cash-$balancePolicy.Cash-$balancePolicy.Dividend+$stubCash
    if ($capital -ne $filed.Equity+$debt+$balancePolicy.Dividend-($filed.Cash-$balancePolicy.Cash)) { throw 'Filed opening balance failed.' }
    $debtShare = $debt/$capital
    $ppe = $filed.PPE
    $intangibles = $filed.Intangibles
    if ($RollStub) {
        $wc += $stubWorking
        $ppe += $stubPPE
        $intangibles += $stubIntangibles
        $capital += $stubWorking+$stubPPE+$stubIntangibles
    }
    [pscustomobject]@{
        Systems=$systems; Service=$service; Other=$other; Leverage=$debtShare; Excess=$excess
        Debt=$debt; Capital=$capital; Equity=$capital-$debt; WC=$wc; PPE=$ppe
        Intangibles=$intangibles; NetOther=$netOther; StubNI=$stubNI; StubCash=$stubCash
        StubWC=$stubWorking; StubPPE=$stubPPE; StubIntangibles=$stubIntangibles
    }
}

function Get-AuditInterest([decimal]$debt, [int]$year) {
    [decimal]$legacy = 0
    [decimal]$coupons = 0
    foreach ($maturity in $noteByPeriod.Keys) {
        if ($maturity -ge $year) {
            $face, $coupon = $noteByPeriod[$maturity]
            $legacy += $face
            $coupons += $face*$coupon
        }
    }
    if ($debt -lt $legacy) { return $debt*$coupons/$legacy }
    return $coupons+($debt-$legacy)*.058d
}

function Get-AuditCase([string]$id, $opening, [decimal]$rate, [bool]$NoBorrow, $frozen) {
    if ($id -eq 'G') {
        $residual = 3.40d+1.50d+.80d+2.25d-1.10d-2d-6d-.35d
        $raw = (Discount-Cash $residual $rate 4)/$filed.Shares
        return [pscustomobject]@{ Id='G'; Probability=.01d; Name=$Default.Name; Value=0d; Raw=$raw; Terminal=$null; Schedule=@() }
    }
    $driver = $paths[$id]
    $loanRatio = $opening.Leverage
    if ($NoBorrow) { $loanRatio=0d }
    $debt = $opening.Debt
    $working = $opening.WC
    $ppe = $opening.PPE
    $intangibles = $opening.Intangibles
    $creditBalance = $balancePolicy.Credit
    $bookEquity = $opening.Equity
    [decimal]$fleetEnd=1
    $priorSystems = $filed.Systems
    $priorSales = $filed.Revenue
    [decimal]$lossCarry = 0
    [decimal]$forecastPV = 0
    $schedule = for ($year = 1; $year -le 10; $year++) {
        $i = $year-1
        [decimal]$step = [decimal]$i/9
        $fleetStart = $fleetEnd
        $fleetEnd = .955d*$fleetStart+.0042d*$priorSystems
        $systems = [decimal]$driver.Market[$i]*[decimal]$driver.Share[$i]
        $services = $filed.Service*($fleetStart+$fleetEnd)/2*[decimal]$driver.Spend[$i]*[decimal]$driver.Coverage[$i]
        $other = [decimal]$driver.Other[$i]
        if ($year -eq 1) { $systems=$opening.Systems; $services=$opening.Service; $other=$opening.Other }
        $sales = $systems+$services+$other
        $grossOther = .30d
        if (($id -eq 'F' -and $year -eq 4) -or ($id -eq 'H' -and $year -in 2,3,4)) { $grossOther=.20d }
        $gross = $systems*[decimal]$driver.ToolGM[$i]+$services*[decimal]$driver.ServiceGM[$i]+$other*$grossOther
        $rd = $sales*[decimal]$driver.RD[$i]
        $sga = $sales*[decimal]$driver.SG[$i]
        $ebit = $gross-$rd-$sga
        $wcShock = [decimal]$driver.WC[$i]
        $arDays = 84d-8d*$step+365d*$wcShock
        $inventoryRate = .176d-.041d*$step+.65d*$wcShock
        $payableRate = .170d-.028d*$step-.25d*$wcShock
        $depositRate = .101d-.014d*$step-.30d*$wcShock
        $capexRate = [decimal]$driver.Capex[$i]
        $useFreeze = ($null -ne $frozen -and $year -gt $driver.Fade)
        if ($useFreeze) {
            $ebit = $sales*$frozen.Margin
            $arDays = $frozen.ARDays
            $inventoryRate = $frozen.InventoryRate
            $payableRate = $frozen.APRate
            $depositRate = $frozen.DepositRate
            $capexRate = $frozen.CapexRate
        }
        $capex = $sales*$capexRate
        $da = .093d*($ppe+$capex/2)/.9d
        if ($useFreeze) { $da = $sales*$frozen.DandARate }
        $grossAcquisitions = .0045d*$sales
        if ($id -eq 'B') { $grossAcquisitions = .006d*$sales }
        $creditCash = 0d
        if ($year -le 2) { $creditCash=.60d }
        $otherInvestment = $grossAcquisitions-$creditCash
        $creditBalance -= $creditCash
        $arp = $arDays/365d*$sales
        $inv = $sales*$inventoryRate
        $ap = $sales*$payableRate
        $deposit = $sales*$depositRate
        $otherCurrent = .044d*$sales
        $closingWC = $arp+$inv+$otherCurrent-$ap-$deposit
        $workingInvestment = $closingWC-$working
        $grossInvestment = $capex+$workingInvestment+$otherInvestment-$da
        $interest = Get-AuditInterest $debt $year
        $pretax = $ebit-$interest
        $taxRate = .135d+.015d*$taxPhase[$i]
        $taxBase = [math]::Max($pretax,0d)
        $nolUsed = [math]::Min(.80d*$taxBase,$lossCarry)
        $lossCarry += [math]::Max(0d,-$pretax)-$nolUsed
        $tax = $taxRate*($taxBase-$nolUsed)
        $income = $pretax-$tax
        $borrow = [math]::Max(-$debt,$loanRatio*$grossInvestment)
        $ocf = $income+$da-$capex-$workingInvestment-$otherInvestment+$borrow
        $pv = Discount-Cash $ocf $rate $year
        $forecastPV += $pv
        $ppe += $capex-.9d*$da
        $intangibles += $grossAcquisitions-.1d*$da
        $debt += $borrow
        $bookEquity += $income-$ocf
        $netCapital = $balancePolicy.Cash+$closingWC+$ppe+$intangibles+$creditBalance+$opening.NetOther
        $errorAmount = $netCapital-$debt-$bookEquity
        if ([math]::Abs($errorAmount) -gt .000000001d) { throw "Balance mismatch $id P$year" }
        [pscustomobject]@{
            Id=$id; Year=$year; End=$asOf.AddYears($year).ToString('yyyy-MM-dd'); Systems=$systems; Service=$services; Other=$other
            Revenue=$sales; Growth=$sales/$priorSales-1; GrossProfit=$gross; COGS=$sales-$gross; Research=$rd; SGandA=$sga
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; CashTax=$tax-$creditCash; NetIncome=$income
            DandA=$da; Capex=$capex; WCI=$workingInvestment; OtherInvestment=$otherInvestment; NetInvestment=$grossInvestment
            NetBorrow=$borrow; Owner=$ocf; PV=$pv; DiscountFactor=(Discount-Cash 1d $rate $year)
            AR=$arp; Inventory=$inv; OtherCurrent=$otherCurrent; AP=$ap; Deposits=$deposit; WC=$closingWC; PPE=$ppe
            Intangibles=$intangibles; CreditAsset=$creditBalance; InvestedCapital=$netCapital; Debt=$debt; Equity=$bookEquity
            BalanceCheck=$errorAmount; ARDays=$arDays; InventoryRate=$inventoryRate; APRate=$payableRate
            DepositRate=$depositRate; CapexRate=$capexRate; DandARate=$da/$sales
        }
        $working = $closingWC
        $priorSystems = $systems
        $priorSales = $sales
    }
    $rNew = $rate
    if ($driver.Moat) { $rNew = .19d+[decimal]$driver.ReturnSpread }
    $last = $schedule[9]
    $terminalSales = $last.Revenue*(1+$sustainableGrowth)
    $terminalEBIT = $last.EBIT*(1+$sustainableGrowth)
    $nopat = .85d*$terminalEBIT
    $terminalInterest = Get-AuditInterest $debt 11
    $terminalIncome = .85d*($terminalEBIT-$terminalInterest)
    $terminalInvestment = ($sustainableGrowth/$rNew)*$nopat
    $terminalBorrow = $loanRatio*$terminalInvestment
    $terminalOwner = $terminalIncome-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($rate-$sustainableGrowth)
    $terminalPV = Discount-Cash $terminalValue $rate 10
    $raw = ($forecastPV+$terminalPV+$opening.Excess)/$filed.Shares
    [pscustomobject]@{
        Id=$id; Probability=[decimal]$driver.Prob; Name=$driver.Name; Value=[math]::Max(0d,$raw); Raw=$raw; Schedule=$schedule
        Terminal=[pscustomobject]@{ Id=$id; Revenue=$terminalSales; EBIT=$terminalEBIT; NOPAT=$nopat; R=$rNew
            ReinvestmentShare=$sustainableGrowth/$rNew; Interest=$terminalInterest; NetIncome=$terminalIncome
            NetInvestment=$terminalInvestment; NetBorrow=$terminalBorrow; Owner=$terminalOwner; TerminalValue=$terminalValue
            PVTerminal=$terminalPV; PVAnnual=$forecastPV; Excess=$opening.Excess
        }
    }
}

$openings = [ordered]@{
    Original=(Get-AuditOpening $false $false)
    Guide=(Get-AuditOpening $true $false)
    Corrected=(Get-AuditOpening $true $true)
}
$cases = [ordered]@{}
$centWeights = [ordered]@{}
foreach ($stage in $openings.Keys) {
    $cases[$stage] = @{}
    [decimal]$centWeight = 0
    [decimal]$probabilitySum = 0
    foreach ($id in $published.Keys) {
        $case = Get-AuditCase $id $openings[$stage] $rateBase $false $null
        $cases[$stage][$id] = $case
        $probabilitySum += $case.Probability
        $centValue = [math]::Round($case.Value,2)
        $centWeight += $centValue*$case.Probability
        if ($stage -eq 'Original' -and $centValue -ne $published[$id]) { throw "Could not reproduce phase 2 at $id. Computed $centValue." }
    }
    if ([math]::Abs($probabilitySum-1d) -gt .000000001d) { throw 'Probabilities do not sum to one.' }
    $centWeights[$stage] = $centWeight
}

$beforeSchedules = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-schedules.csv'))
foreach ($prior in $beforeSchedules) {
    $recomputed = $cases.Original[$prior.Id].Schedule[[int]$prior.Year-1]
    foreach ($column in 'Revenue','EBIT','NetIncome','Capex','DandA','WCI','OtherInvestment','NetBorrow','Owner','DiscountFactor','PV','InvestedCapital','Debt','Equity') {
        if ([math]::Abs($recomputed.$column-[decimal]$prior.$column) -gt .000001d) {
            throw "Phase 2 schedule mismatch for $($prior.Id) P$($prior.Year) $column."
        }
    }
}
if ($beforeSchedules.Count -ne 70) { throw 'Unexpected number of published forecast periods.' }

$priorTerminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-terminal.csv')
$priorSensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-sensitivities.csv')
foreach ($prior in $priorTerminal) {
    $baseline = $cases.Original[$prior.Id]
    $terminal = $baseline.Terminal
    if ($null -eq $terminal) { continue }
    if ([math]::Abs($terminal.NetInvestment-[decimal]$prior.TerminalInvestment) -gt .000001d -or
        [math]::Abs($terminal.PVTerminal-[decimal]$prior.PVTerminal) -gt .000001d) {
        throw "Phase 2 terminal mismatch for $($prior.Id)."
    }
}
foreach ($prior in $priorSensitivity) {
    if ($prior.Id -eq 'G') { continue }
    $opening = $openings.Original
    $freeze = $cases.Original[$prior.Id].Schedule[$paths[$prior.Id].Fade-1]
    $replay = @(
        (Get-AuditCase $prior.Id $opening ($rateBase-.01d) $false $null).Value,
        (Get-AuditCase $prior.Id $opening ($rateBase+.01d) $false $null).Value,
        (Get-AuditCase $prior.Id $opening $rateBase $true $null).Value,
        (Get-AuditCase $prior.Id $opening $rateBase $false $freeze).Value
    )
    $old = [decimal[]]@($prior.Minus100,$prior.Plus100,$prior.NoBorrow,$prior.Frozen)
    for ($i = 0; $i -lt $old.Count; $i++) {
        if ([math]::Abs($old[$i]-$replay[$i]) -gt .000001d) { throw "Phase 2 sensitivity mismatch for $($prior.Id)." }
    }
}

$sensitivities = foreach ($id in $published.Keys) {
    $finalCase = $cases.Corrected[$id]
    $freeze = $null
    if ($id -ne 'G') { $freeze = $finalCase.Schedule[$paths[$id].Fade-1] }
    [pscustomobject]@{
        Id=$id; Minus100=(Get-AuditCase $id $openings.Corrected ($rateBase-.01d) $false $null).Value
        Plus100=(Get-AuditCase $id $openings.Corrected ($rateBase+.01d) $false $null).Value
        NoBorrow=(Get-AuditCase $id $openings.Corrected $rateBase $true $null).Value
        Prefade=(Get-AuditCase $id $openings.Corrected $rateBase $false $freeze).Value
    }
}

$comparison = foreach ($id in $published.Keys) {
    $a = $cases.Original[$id]
    $b = $cases.Guide[$id]
    $c = $cases.Corrected[$id]
    $size5 = $null
    $size10 = $null
    if ($id -ne 'G') {
        $size5 = $c.Schedule[4].Revenue/$researchSizes[$id][0]-1
        $size10 = $c.Schedule[9].Revenue/$researchSizes[$id][1]-1
    }
    [pscustomobject]@{
        Id=$id; Name=$c.Name; Probability=$c.Probability; Published=$published[$id]; Independent=$a.Value
        Guide=$b.Value; Corrected=$c.Value; Raw=$c.Raw; P5Difference=$size5; P10Difference=$size10
    }
}

$orderedCases = @($published.Keys | ForEach-Object { $cases.Corrected[$_] })
$comparison | Format-Table -AutoSize
$centWeights
$openings.Corrected | Format-List
$sensitivities | Format-Table -AutoSize
if ($writeFiles) {
    $comparison | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $orderedCases.Schedule | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $orderedCases.Terminal | Where-Object { $null -ne $_ } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
}
