$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# All monetary amounts and share counts are in millions, except per-share values.
$valuationDate = [datetime]'2026-11-30'
$treasury = .0493d
$equityRiskPremium = .0441d
$r = $treasury + $equityRiskPremium
$shares = 52.5d
$tax = .255d
$ids = @('A', 'B', 'C', 'D')
# September 2026 10-Q, pp. 3–6 and Note 7. The $25 current lease is a retained estimate.
$cashAndInvestments = 4479d + 4100d + 345d
$nonOperatingCash = 608d - 300d
$openingDebt = 3771d + 179d + 25d
$openingEquity = 4155d - $nonOperatingCash
$debtFraction = $openingDebt / ($openingDebt + $openingEquity)
$workingBalances = 3359d + 576d - 1141d - (1183d - 25d) - 82d
$fixedAndIntangible = 324d + 2073d
$otherOperatingAssets = 267d + 129d - 153d
$observedClaimsBalance = 4988d
$fy26Premium = 42000d
$nineMonthPremium = [decimal[]]@(24175, 4698, 1994)
# Stage 03 Q4 projections, before the independent Florida check.
$q4 = @{ Premium = [decimal[]]@(8850, 1625, 652); MedicaidOldMcr = .937d
    MedicareMcr = .947d; MarketplaceMcr = .961d; Admin = 645d; Service = 23d
    TangibleDa = 30d; Intangible = 7d; Capex = 28d; FloatYield = .045d }
# FY2025 10-K p. 40, October 22 earnings call CFO remarks, Florida AHCA transition.
$florida = @{ OldQuarter = 1000d; Quarter = 1500d; Annual = 6000d; LegacyMcr = .925d; LaunchMcr = .99d }
$baselineFlorida = @{ A=3850d; B=3750d; C=3850d }
$mapdRunoff = 1000d
$openingRate = .0535d
$taxPassThrough = .047d
$serviceMargin = .11d
$serviceStart = 92d
$serviceGrowth = .025d
$decClaimUplift = [decimal[]]@(.004d, .008d, .045d)
$assetYield = [decimal[]]@(.044d, .043d, .042d, .041d, .04d, .04d, .04d, .04d, .04d, .04d)
$intangibleExpense = [decimal[]]@(28, 24, 22, 20, 17, 15, 13, 11, 10, 9)
$g = @{ A=.03d; B=.025d; C=.025d }
$sbcShare = .0024d
$refutePublished = [decimal[]]@(157.2806d, 160.6647d, 159.1378d, 159.1206d)
$refuteEffects = [decimal[]]@(3.3841d, -1.5269d, -.0172d)
# Note 7 face amounts, coupons and maturity dates. Rate replacement is a scenario input.
$notes = @(
    @{ Size=800d; Rate=.04375d; Maturity=[datetime]'2028-06-15' }
    @{ Size=650d; Rate=.03875d; Maturity=[datetime]'2030-11-15' }
    @{ Size=850d; Rate=.065d; Maturity=[datetime]'2031-02-15' }
    @{ Size=750d; Rate=.03875d; Maturity=[datetime]'2032-05-15' }
    @{ Size=750d; Rate=.0625d; Maturity=[datetime]'2033-01-15' }
)
# Distress waterfall from filed capital and previously stated haircuts and costs.
$distress = @{ ReportedAssets=15652d; ReportedLiabilities=11497d; Intangibles=2073d
    TaxAsset=267d; AtRisk=3359d+576d+324d+129d; Haircut=.35d; Runoff=350d; Estate=350d; Periods=3 }
# Re-opened FY2025 / 9M2026 / 9M2025 cash flow and income statement inputs.
$baseline = [ordered]@{
    Revenue=@(45426d,32752d,34051d); Premium=@(43052d,30873d,32337d)
    Claims=@(39488d,28429d,29352d); EBIT=@(781d,334d,943d); NI=@(472d,112d,632d)
    DA=@(195d,117d,151d); Capex=@(101d,94d,102d); SBC=@(47d,85d,27d)
    Mergers=@(245d,0d,245d); CFO=@(-535d,629d,-237d)
    Receivables=@(-145d,174d,-118d); Prepaid=@(52d,11d,-25d)
    ClaimsPayable=@(-132d,101d,-157d); Government=@(-591d,-185d,-467d)
    Accrued=@(-221d,88d,-195d); Deferred=@(-51d,16d,-44d)
}
$timeLimitedStarFunding = 140d

$modelPath = Join-Path $PSScriptRoot '..\03-model.md'
$weighPath = Join-Path $PSScriptRoot '..\02-weigh.md'
$refutePath = Join-Path $PSScriptRoot '..\04-refute.md'
$comparePath = Join-Path $PSScriptRoot '..\05-compare.md'
$curveLabels = [ordered]@{
    MedicaidRate='Medicaid yield change'; MedicaidVolume='Medicaid volume change'; Scope='Medicaid scope'
    MedicareRate='Medicare yield change'; MedicareVolume='Medicare volume change'
    MarketRate='Marketplace yield change'; MarketVolume='Marketplace volume change'
    MedicaidMcr='Medicaid MCR'; MedicareMcr='Medicare MCR'; MarketMcr='Marketplace MCR'
    Admin='G&A as a share of premium'; Liquidity='Operating liquidity / premium'
    ClaimsBalance='Claims payable / premium'; Capex='Capex / premium'
    TangibleDa='Tangible D&A / premium'; Interest='Opening financing cost'
}
function Fmt([decimal]$n, [string]$format = '0.0000') {
    $n.ToString($format, [cultureinfo]::InvariantCulture)
}
function Assert-Near([decimal]$actual, [decimal]$expected, [decimal]$tolerance, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt $tolerance) {
        throw "Review check failed for $label (actual $actual; expected $expected)"
    }
}
function Factor([decimal]$rate, [int]$years) {
    $factor = 1d
    for ($i = 0; $i -lt $years; $i++) { $factor *= 1d + $rate }
    return $factor
}
function Sum-Amounts($items) {
    $total = 0d
    foreach ($item in $items) { $total += [decimal]$item }
    return $total
}
function Round-Cents([decimal]$value) {
    [decimal]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}
function Read-Decimal([string]$value) {
    [decimal]::Parse(($value.Trim() -replace '[*$,]', '' -replace ([string][char]0x2212), '-'), [cultureinfo]::InvariantCulture)
}
function Read-Table([string]$file, [string]$heading) {
    $lines = Get-Content -LiteralPath $file -Encoding UTF8
    $active = $false
    foreach ($line in $lines) {
        if ($line -cmatch '^#{1,6}\s+') {
            if ($active) { break }
            $active = ($line -creplace '^#{1,6}\s+', '') -eq $heading
        } elseif ($active -and $line.StartsWith('|')) {
            ,@($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        }
    }
}
function Read-Outcomes([string]$file, [string]$heading) {
    $result = [ordered]@{}
    foreach ($cells in (Read-Table $file $heading)) {
        if ($cells[0] -match '^[ADCB]$') {
            $result[$cells[0]] = [pscustomobject]@{
                Name=$cells[1]; Probability=(Read-Decimal $cells[2]); Value=(Read-Decimal $cells[3])
            }
        }
    }
    return $result
}
function Read-Curve([string]$inputText, [bool]$fillZero) {
    $normalized = $inputText.Replace([char]0x2212, '-') -replace '(?<=\d),(?=\d{3}\b)', ''
    $result = @([regex]::Matches($normalized, '[-+]?\d+(?:\.\d+)?') |
        ForEach-Object { Read-Decimal $_.Value })
    while ($result.Count -lt 10) {
        if ($fillZero) { $result += 0d } else { $result += $result[-1] }
    }
    if ($result.Count -ne 10) { throw "Invalid number of curve entries in $inputText" }
    return ,$result
}
$foldersModel = Get-Content -LiteralPath $modelPath -Encoding UTF8
$curves = @{ A=@{}; B=@{}; C=@{} }
foreach ($item in $curveLabels.GetEnumerator()) {
    $line = @($foldersModel | Where-Object { $_.StartsWith("| $($item.Value) |") })
    if ($line.Count -ne 1) { throw "Expected one driver row for $($item.Value)" }
    $parts = $line[0].Split('|')
    for ($slot = 0; $slot -lt 3; $slot++) {
        $curves[$ids[$slot]][$item.Key] = Read-Curve $parts[$slot + 2] ($item.Key -eq 'Scope')
    }
}
Assert-Near (121d / (Factor .1d 2)) 100d 0d 'known two-period discount'
Assert-Near $r .0934d 0d 'Treasury plus equity risk premium'

$ttm = [ordered]@{}
foreach ($item in $baseline.GetEnumerator()) { $ttm[$item.Key] = $item.Value[0] + $item.Value[1] - $item.Value[2] }
$wcKeys = @('Receivables','Prepaid','ClaimsPayable','Government','Accrued','Deferred')
$ttmWorkingInvestment = -(Sum-Amounts ($wcKeys | ForEach-Object { $ttm[$_] }))
'TTM baseline and material reconciling inputs:'
$ttm.GetEnumerator() | ForEach-Object { "$($_.Key) $($_.Value)" }
"Operating WC investment $ttmWorkingInvestment, MCR $(Fmt ($ttm.Claims / $ttm.Premium))"

function Quarter-Bridge([bool]$correctFlorida) {
    $medicalMedicaid = $q4.Premium[0] * $q4.MedicaidOldMcr
    if ($correctFlorida) {
        $medicalMedicaid = ($q4.Premium[0] - $florida.Quarter) * $florida.LegacyMcr + $florida.Quarter * $florida.LaunchMcr
    }
    $medical = $medicalMedicaid + $q4.Premium[1] * $q4.MedicareMcr + $q4.Premium[2] * $q4.MarketplaceMcr
    $q4OperatingLiquid = $cashAndInvestments - $nonOperatingCash
    $ebit = (Sum-Amounts $q4.Premium) - $medical - $q4.Admin + $q4.Service * $serviceMargin +
        $q4OperatingLiquid * $q4.FloatYield / 4d - $q4.TangibleDa - $q4.Intangible
    $pretax = $ebit - $openingDebt * $openingRate / 4d
    $ni = $pretax - [math]::Max(0d,$pretax * $tax)
    $liquid = $q4OperatingLiquid + 2d * ($ni + $q4.TangibleDa + $q4.Intangible - $q4.Capex) / 3d
    [pscustomobject]@{
        Medical=$medical; MedicaidMedical=$medicalMedicaid; EBIT=$ebit; NI=$ni; Liquid=$liquid
        FC=$fixedAndIntangible + 2d * ($q4.Capex - $q4.TangibleDa - $q4.Intangible) / 3d
        Equity=$openingEquity + 2d * $ni / 3d
        WC=$liquid + $workingBalances - $observedClaimsBalance
    }
}
function Start-To-MaturityInterest([datetime]$start, [datetime]$finish, [decimal]$debt, [decimal]$newRate) {
    # Accrue on opening debt. Treat all five notes at face for coupons.
    # The fixed allowance ties opening cash interest and lease and fee estimates to Stage 03.
    $grossCoupon = Sum-Amounts ($notes | ForEach-Object { $_.Size * $_.Rate })
    $interest = $openingDebt * $openingRate - $grossCoupon + ($debt - $openingDebt) * $newRate
    [decimal]$days = ($finish - $start).Days
    foreach ($note in $notes) {
        $elapsed = [math]::Max(0d, [math]::Min($days, [decimal]($finish - $note.Maturity).Days))
        $interest += $note.Size * ($note.Rate + ($newRate - $note.Rate) * $elapsed / $days)
    }
    return $interest
}
function Calculate-Case([string]$id, [int]$fixLevel) {
    $d = $curves[$id]
    $stub = Quarter-Bridge ($fixLevel -ge 1)
    $loanRate = $d.Interest[-1] / 100d
    $previousPremium = [decimal[]](0..2 | ForEach-Object { $nineMonthPremium[$_] + $q4.Premium[$_] })
    $previousPremium[0] -= $florida.OldQuarter
    $previousPremium[1] -= $mapdRunoff
    $december = @{
        Premium=(Sum-Amounts $q4.Premium)/3d; Claims=$stub.Medical/3d; Admin=$q4.Admin/3d
        Tangible=$q4.TangibleDa/3d; Intangible=$q4.Intangible/3d; Capex=$q4.Capex/3d; Service=$q4.Service/3d
    }
    $openingLiquid = $stub.Liquid
    $openingWc = $stub.WC
    $funding = $openingDebt
    $bookEquity = $stub.Equity
    $fixedCapital = $stub.FC
    $maxError = [math]::Abs($fixedCapital + $openingWc + $otherOperatingAssets - $funding - $bookEquity)
    $pv = 0d
    $factor = 1d
    $rows = [System.Collections.Generic.List[object]]::new()
    $floatHeld = 0d
    for ($i = 0; $i -lt 10; $i++) {
        $j = $i + 1
        $start = $valuationDate.AddYears($i)
        $end = $valuationDate.AddYears($j)
        $medicaidMultiplier = (1d+$d.MedicaidRate[$i]/100d) * (1d+$d.MedicaidVolume[$i]/100d)
        $premium = [decimal[]]@(
            ($previousPremium[0] * $medicaidMultiplier + $d.Scope[$i])
            ($previousPremium[1] * (1d+$d.MedicareRate[$i]/100d) * (1d+$d.MedicareVolume[$i]/100d))
            ($previousPremium[2] * (1d+$d.MarketRate[$i]/100d) * (1d+$d.MarketVolume[$i]/100d))
        )
        $incrementalFlorida = 0d
        if ($i -eq 0) {
            $premium[0] += $baselineFlorida[$id]
            if ($fixLevel -ge 1) {
                $incrementalFlorida = $florida.Annual - $baselineFlorida[$id] -
                    ($florida.Quarter - $florida.OldQuarter) * $medicaidMultiplier
                $premium[0] += $incrementalFlorida
            }
        }
        $premTotal = Sum-Amounts $premium
        $adminRate = $d.Admin[$i] / 100d
        $claimsExpense = ($premium[0] * $d.MedicaidMcr[$i] + $premium[1] * $d.MedicareMcr[$i] +
            $premium[2] * $d.MarketMcr[$i]) / 100d
        $claimsExpense += $incrementalFlorida * (1d - $adminRate - $d.MedicaidMcr[$i] / 100d)
        $medicalUplift = Sum-Amounts (0..2 | ForEach-Object { $premium[$_] * $decClaimUplift[$_] })
        $serviceAmount = $serviceStart * (Factor $serviceGrowth $i)
        $newDecember = @{
            Premium=$premTotal/12d; Claims=($claimsExpense+$medicalUplift)/12d
            Admin=$premTotal*$adminRate/12d; Tangible=$premTotal*$d.TangibleDa[$i]/1200d
            Intangible=$intangibleExpense[$i]/12d; Capex=$premTotal*$d.Capex[$i]/1200d; Service=$serviceAmount/12d
        }
        # Balance from December of the earlier calendar year and the following eleven months.
        $period = @{}
        foreach ($key in $newDecember.Keys) {
            $period[$key] = $december[$key] + 11d * $newDecember[$key]
        }
        $period.Claims = $december.Claims + $claimsExpense - $newDecember.Claims
        $investmentIncome = $openingLiquid * $assetYield[$i]
        $revenue = $period.Premium * (1d + $taxPassThrough) + $period.Service + $investmentIncome
        $da = $period.Tangible + $period.Intangible
        $ebit = $revenue - $period.Premium * $taxPassThrough -
            $period.Claims - $period.Admin - (1d - $serviceMargin) * $period.Service - $da
        $interest = $funding * $d.Interest[$i] / 100d
        if ($fixLevel -ge 2) { $interest = Start-To-MaturityInterest $start $end $funding $loanRate }
        $pretax = $ebit - $interest
        $ni = $pretax - [math]::Max(0d, $pretax * $tax)
        $closingLiquid = $period.Premium * $d.Liquidity[$i] / 100d
        $otherWorking = $period.Premium * ($workingBalances / $fy26Premium - $d.ClaimsBalance[$i] / 100d)
        $closingWc = $closingLiquid + $otherWorking
        if ($j -eq 2 -and $id -eq 'C' -and $fixLevel -ge 3) {
            $floatHeld = [math]::Max(0d, $openingWc - $closingWc)
            $closingLiquid += $floatHeld
            $closingWc += $floatHeld
        }
        $investment = $period.Capex + $closingWc - $openingWc - $da
        $newDebt = $investment * $debtFraction
        $owner = $ni - $investment + $newDebt
        $funding += $newDebt
        $bookEquity += $ni - $owner
        $fixedCapital += $period.Capex - $da
        $maxError = [math]::Max($maxError, [math]::Abs($closingWc + $fixedCapital + $otherOperatingAssets - $funding - $bookEquity))
        $factor *= 1d + $r
        $pv += $owner / $factor
        $rows.Add([pscustomobject]@{ Ending=$end; Premium=$period.Premium; Revenue=$revenue; EBIT=$ebit
            NetIncome=$ni; Interest=$interest; Investment=$investment; OCF=$owner; PV=$owner/$factor })
        $december = $newDecember
        $previousPremium = $premium
        $openingLiquid = $closingLiquid
        $openingWc = $closingWc
    }
    $ebit11 = $rows[-1].EBIT * (1d + $g[$id])
    $interest11 = $funding * $loanRate
    if ($fixLevel -ge 2) {
        $interest11 = Start-To-MaturityInterest ($valuationDate.AddYears(10)) ($valuationDate.AddYears(11)) $funding $loanRate
    }
    $pretax11 = $ebit11 - $interest11
    $ni11 = $pretax11 - [math]::Max(0d,$pretax11 * $tax)
    $nopat = $ebit11 * (1d - $tax)
    $inv11 = $g[$id] * $nopat / $r
    $ocf11 = $ni11 - (1d - $debtFraction) * $inv11
    $tv = $ocf11 / ($r - $g[$id])
    $raw = ($pv + $tv / $factor + $nonOperatingCash) / $shares
    Assert-Near $maxError 0d .00000001d "annual balance sheets $id"
    return [pscustomobject]@{
        Raw=$raw; Value=[math]::Max(0d,$raw); Explicit=$pv; TermPV=$tv/$factor; TV=$tv; NOPAT=$nopat
        NetInv11=$inv11; CF11=$ocf11; Reserve=$floatHeld; BSResidual=$maxError; Rows=$rows
    }
}
$refute = Read-Outcomes $refutePath 'Outcome table'
$compare = Read-Outcomes $comparePath 'Outcome table'
$weigh = @{}
foreach ($record in (Read-Table $weighPath 'Outcomes')) {
    if ($record[0] -cmatch '^[A-D]$') {
        $weigh[$record[0]] = @{ Name=$record[1]; Probability=(Read-Decimal $record[3]) }
    }
}
$modelPrinted = Read-Outcomes $modelPath 'Outcome table'
$distressResidual = $distress.ReportedAssets - $distress.ReportedLiabilities - $distress.Intangibles -
    $distress.TaxAsset - $distress.AtRisk*$distress.Haircut - $distress.Runoff - $distress.Estate
$distressRaw = $distressResidual / ((Factor $r $distress.Periods) * $shares)
$distressValue = [math]::Max(0d, $distressRaw)
$matrix = @{}
$priorWeighted = 0d
$latestWeighted = 0d
for ($stage = 0; $stage -le 3; $stage++) {
    $matrix[$stage] = @{ D=$distressValue }
    $latestWeighted = $distressValue * $compare.D.Probability
    foreach ($id in @('A','B','C')) {
        $case = Calculate-Case $id $stage
        $matrix[$stage][$id] = $case.Value
        $latestWeighted += $case.Value * $compare[$id].Probability
        if ($stage -eq 3) {
            "Final $id raw $(Fmt $case.Raw) and P1 premium/OCF $(Fmt $case.Rows[0].Premium) / $(Fmt $case.Rows[0].OCF)"
            "P1 date $($case.Rows[0].Ending.ToString('yyyy-MM-dd')); P10 date $($case.Rows[9].Ending.ToString('yyyy-MM-dd')), maximum balance residual $($case.BSResidual)"
            "PV explicit $(Fmt $case.Explicit); P11 NOPAT $(Fmt $case.NOPAT); net investment $(Fmt $case.NetInv11); owner cash $(Fmt $case.CF11); terminal $(Fmt $case.TV), PV $(Fmt $case.TermPV); hold $(Fmt $case.Reserve)"
        }
    }
    "After $stage Refute findings: value $(Fmt $latestWeighted), delta $(Fmt ($latestWeighted - $priorWeighted))"
    Assert-Near $latestWeighted $refutePublished[$stage] .00005d "Refute bridge level $stage"
    if ($stage -gt 0) { Assert-Near ($latestWeighted - $priorWeighted) $refuteEffects[$stage-1] .00005d "R$stage signed effect" }
    $priorWeighted = $latestWeighted
}
"Final D residual $(Fmt $distressResidual), per-share raw $(Fmt $distressRaw), floored $(Fmt $distressValue)"
$revisedQ4 = Quarter-Bridge $true
"Q4 corrected Medicaid claims $(Fmt $revisedQ4.MedicaidMedical); EBIT $(Fmt $revisedQ4.EBIT); NI $(Fmt $revisedQ4.NI); opening liquid $(Fmt $revisedQ4.Liquid)"
$starPerShare = $timeLimitedStarFunding*(1d-$tax)/12d * (11d/(Factor $r 2) + 1d/(Factor $r 3)) / $shares
"Compare Star Ratings upper-bound diagnostic $(Fmt $starPerShare); C5, C6 and C7 each have zero DCF effect"
$probSum = 0d
$printedWeighted = 0d
$jsonRows = @()
foreach ($id in $ids) {
    if (!$compare.Contains($id) -or !$refute.Contains($id)) { throw "Missing $id" }
    $item = $compare[$id]
    $p = $item.Probability
    if ($p -ge .1d -and ($p % .05d) -ne 0d) { throw "Invalid Weigh probability increment on $id" }
    if ($p -lt .1d -and ($p % .01d) -ne 0d) { throw "Invalid low-probability increment on $id" }
    if (!$item.Name -or $item.Name -ne $refute[$id].Name -or $p -ne $refute[$id].Probability) {
        throw "Name or probability disagreement on $id"
    }
    if ($weigh[$id].Name -cne $item.Name -or $weigh[$id].Probability -ne $p) {
        throw "Weigh names or probabilities differ on $id"
    }
    $probSum += $p
    $printedWeighted += $p * $item.Value
    Assert-Near (Round-Cents $matrix[3][$id]) $item.Value 0d "$id final display"
    Assert-Near $item.Value $refute[$id].Value 0d "$id compare vs refute"
    $quotedName = ConvertTo-Json -InputObject $item.Name -Compress
    $jsonRows += '  {"name": ' + $quotedName + ', "probability": ' + (Fmt $p '0.00') +
        ', "fair_value": ' + (Fmt $item.Value '0.00') + '}'
}
Assert-Near $probSum 1d .000000001d 'probability sum'
Assert-Near (Round-Cents $printedWeighted) 159.12d 0d 'weighted value from printed table'
$validatedRefuteLog = @{}
$historicalDisplayCorrections = 0
foreach ($finding in (Read-Table $refutePath 'Change log' | Where-Object { $_[0] -match '^R[1-3]$' })) {
    $stage = [int]$finding[0].Substring(1)
    $id = $finding[1]
    $beforeAfter = $finding[3] -split '\s*(?:\u2192|->)\s*'
    $loggedBefore = Read-Decimal $beforeAfter[0]
    $rawBefore = $matrix[$stage-1][$id]
    $correctBefore = Round-Cents $rawBefore
    if ($loggedBefore -ne $correctBefore) {
        if ($stage -ne 1 -or $id -ne 'B') { throw "Unexpected display error in $id R$stage" }
        $modelBefore = $modelPrinted[$id].Value
        $roundedTwice = Round-Cents ([decimal]::Round($rawBefore,4,[MidpointRounding]::AwayFromZero))
        Assert-Near $loggedBefore $modelBefore 0d 'V1 copied R1 before display'
        Assert-Near $loggedBefore $roundedTwice 0d 'V1 reproduced double rounding'
        $historicalDisplayCorrections++
        "V1 historical B raw $(Fmt $rawBefore 'G29'); old display $(Fmt $loggedBefore '0.00'); corrected $(Fmt $correctBefore '0.00'); final B $(Fmt $compare.B.Value '0.00')"
    }
    $key = "R$stage $id"
    if ($validatedRefuteLog.ContainsKey($key)) { throw "Duplicate change log row in $key" }
    $validatedRefuteLog[$key] = $true
    Assert-Near (Read-Decimal $beforeAfter[1]) (Round-Cents $matrix[$stage][$id]) 0d "$id R$stage after"
    $loggedOdds = $finding[2] -split '\s*(?:\u2192|->)\s*'
    foreach ($odds in $loggedOdds) { Assert-Near (Read-Decimal $odds) $compare[$id].Probability 0d "$id R$stage odds" }
}
foreach ($stage in 1..3) {
    foreach ($id in $ids) {
        if ($matrix[$stage-1][$id] -ne $matrix[$stage][$id] -and !$validatedRefuteLog.ContainsKey("R$stage $id")) {
            throw "Missing change log for R$stage $id"
        }
    }
}
if ($historicalDisplayCorrections -ne 1) { throw 'V1 historical display check did not reproduce' }
$expectedContingencies = @{ C5='A / B / C'; C6='A / B / C / D'; C7='A / B / C' }
$validatedContingencies = @{}
foreach ($finding in (Read-Table $comparePath 'Change log' | Where-Object { $_[0] -match '^C[5-7]$' })) {
    if ($validatedContingencies.ContainsKey($finding[0]) -or $finding[1] -cne $expectedContingencies[$finding[0]]) {
        throw "Unexpected contingency change log for $($finding[0])"
    }
    $validatedContingencies[$finding[0]] = $true
    $names = $finding[1] -split '\s*/\s*'
    foreach ($column in 2..3) {
        $sides = $finding[$column] -split '\s*(?:\u2192|->)\s*'
        foreach ($side in $sides) {
            $logged = $side -split '\s*/\s*'
            if ($logged.Count -ne $names.Count) { throw "Incomplete change log in $($finding[0])" }
            for ($i = 0; $i -lt $names.Count; $i++) {
                $item = $compare[$names[$i]]
                $expected = $item.Probability
                if ($column -eq 3) { $expected = $item.Value }
                Assert-Near (Read-Decimal $logged[$i]) $expected 0d "Compare $($finding[0]) $($names[$i])"
            }
        }
    }
}
if ($validatedContingencies.Count -ne $expectedContingencies.Count) {
    throw 'Incomplete Compare contingency log'
}
$json = '[' + [Environment]::NewLine + ($jsonRows -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $ids.Count) { throw 'Unexpected JSON array length' }
for ($j = 0; $j -lt $ids.Count; $j++) {
    $object = $parsed[$j]
    $expected = $compare[$ids[$j]]
    if (($object.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $object.name -cne $expected.Name -or [decimal]$object.probability -ne $expected.Probability -or
        [decimal]$object.fair_value -ne $expected.Value) { throw "Unexpected JSON object $j" }
}
"Probability sum $probSum; printed outcome weighted value $printedWeighted; rounded $(Fmt (Round-Cents $printedWeighted) '0.00')"
'Validated final JSON'
$json
