# NBIS as of 2026-11-30. USD billions, except source history in USD millions and shares in millions.
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]::new(2026,11,30)
[decimal]$treasuryPar = 0.0493
[decimal]$monthlyPremium = 0.0441
[decimal]$auditDiscount = $treasuryPar+$monthlyPremium
[decimal]$q3Sbc = 0.0587
$terminalYears = 580
$tolerance = 0.00000001d
$shareInputs = @(259597352d,33305053d,21065936d,5493478d,6735333d)
$sepSources = @{
    Assets=38.7441d; Liabilities=26.4449d; Debt=14.1908d; Cash=7.4256d; Restricted=1.2155d
    Plant=19.3419d; Intangibles=0.0819d; Goodwill=0.6057d; RightOfUse=2.1343d; Lease=1.8815d
    Investments=1.6039d; Safe=0.1771d; Minority=0.001d; Developer=0.3486d; Advances=9.4092d
    Pipelines=12.5004d; Receivables=4.0399d
}
# Source columns are FY25, 9M25 and 9M26. Interim Note 4 and cash flow statements supply the WC ledger.
$sourceHistory = [ordered]@{
    Revenue=@(529.8d,302.1d,1962.1d); EBIT=@(-611.7d,-361.7d,-253.5d)
    NetIncome=@(82.5d,351.3d,393.3d); ContinuingNetIncome=@(9.8d,278.6d,393.3d)
    DA=@(417.9d,223.3d,826.4d); Capex=@(4066d,2010d,15430.7d); SBC=@(83.2d,58.3d,196.5d)
    ContinuingCFO=@(401.9d,-432.4d,4231.1d); Acquisitions=@(0d,0d,251.6d); Developer=@(0d,0d,348.6d)
    Deferred=@(1565.8d,-0.7d,7829d)
}
$workingCash = @(
    @(-714.6d,-17.8d,-29d,1565.8d,-339.2d,-101.8d),
    @(-81.8d,-5.9d,-54.4d,-0.7d,-172.3d,-109d),
    @(-3333.9d,-119d,-116.4d,7829d,-842.3d,-32.8d)
)
$oneOffFY25 = 45.7d
$yearEnd2025Invested = 4.5940d+4.1277d+0.1027d-(3.6781d-0.75d)-0.8477d
$compareTransfer = 0.05d

function Sum-Amounts($items) {
    [decimal]$sum=0d
    foreach ($item in $items) { $sum += [decimal]$item }
    $sum
}

function Print-Amounts([string]$label, $items) {
    $display = @($items | ForEach-Object { ([decimal]$_).ToString('0.000000',[cultureinfo]::InvariantCulture) })
    "$label $($display -join ' ')"
}

if ([decimal]::Round(100d/(1.10d*1.10d),4) -ne 82.6446d) { throw 'Small discount check failed.' }

# Load Model's top-level assumptions only. No prior valuation code or schedules are executed.
$tokens=$null
$parseErrors=$null
$inputPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile($inputPath,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count -ne 0) { throw 'Model input file cannot be parsed.' }
foreach ($statement in $modelAst.EndBlock.Statements) {
    if ($statement -isnot [System.Management.Automation.Language.AssignmentStatementAst]) { break }
    . ([scriptblock]::Create($statement.Extent.Text))
}
if ($cases.Count -ne 4 -or $legacy.Count -ne 10 -or $r -ne $auditDiscount) { throw 'Incomplete driver input.' }

$historical = @{}
foreach ($line in $sourceHistory.Keys) {
    $period = $sourceHistory[$line]
    $historical[$line] = $period[0]-$period[1]+$period[2]
    Print-Amounts "TTM $line" @($historical[$line])
}
$historyWc = -(Sum-Amounts $workingCash[0])+(Sum-Amounts $workingCash[1])-(Sum-Amounts $workingCash[2])
$auditShares = (Sum-Amounts $shareInputs)/1000000d
$invested = $sepSources.Assets-$sepSources.Liabilities+$sepSources.Debt+$sepSources.Safe-
    ($sepSources.Cash-$minimumCash)-$sepSources.Investments
$loanFraction = $sepSources.Debt/$invested
$fixedAssets = $minimumCash+$sepSources.Restricted+$sepSources.RightOfUse-$sepSources.Lease
$basedPlant = $sepSources.Plant+$sepSources.Intangibles+$sepSources.Goodwill
$basedTrade = $invested-$basedPlant-$sepSources.Developer-$fixedAssets+$sepSources.Advances
$salesQ4 = $fy26Sales-$sourceHistory.Revenue[2]/1000d
$capexQ4 = $fy26Capex-$sourceHistory.Capex[2]/1000d
$preDateCapex = $capexQ4*(1d-$decemberShareOfQ4)
$preDateSbc = $q3Sbc*2d/3d
$cashBeforeR5 = $sepSources.Cash+$octNovNI+$octNovDA+$octNovNetAdvances-$preDateCapex-
    $octNovTradeUse-$octNovDeveloper-$octNovPrincipalRepaid
$oldExcess = $cashBeforeR5-$minimumCash+$sepSources.Investments-$sepSources.Safe-$sepSources.Minority
$newExcess = $oldExcess+$preDateSbc
$basisAssets = $basedPlant+$preDateCapex-$octNovDA+$sepSources.Developer+$octNovDeveloper+$fixedAssets
$basisTrade = $basedTrade+$octNovTradeUse
$basisAdvances = $sepSources.Advances+$octNovNetAdvances
$basisDebt = Sum-Amounts ($legacy | ForEach-Object { $_.Principal })

Print-Amounts 'OPEN date rate, share count, invested, L, Q4 sales and capex, bridge SBC, cash, excess' @(
    $auditDiscount,$auditShares,$invested,$loanFraction,$salesQ4,$capexQ4,$preDateSbc,($cashBeforeR5+$preDateSbc),$newExcess)
Print-Amounts 'HISTORY net WC, WC before advances, FY25 normalized income/ROIC, FY25 reported ROIC, TTM reported ROIC' @(
    $historyWc,($historyWc+$historical.Deferred),($sourceHistory.EBIT[0]+$oneOffFY25),
    (($sourceHistory.EBIT[0]+$oneOffFY25)/1000d/$yearEnd2025Invested),
    ($sourceHistory.EBIT[0]/1000d/$yearEnd2025Invested),($historical.EBIT/1000d/$invested))

function Get-OperatingDrivers($case) {
    for ($p=1; $p -le 10; $p++) {
        $row = @{ Period=$p }
        if ($p -eq 1) {
            $row.Sales=$salesQ4*$decemberShareOfQ4+$case.FySales*$janNovShareOfFY27Sales
            $row.Partner=$decPartner+$case.FyPartner*$janNovShareOfFY27Sales
            $row.Enable=$decEnablement+$case.FyEnable*$janNovShareOfFY27Sales
            $avride=$decAvride+$fy27Avride*$janNovShareOfFY27Sales
            $triple=$decTripleTen+$fy27TripleTen*$janNovShareOfFY27Sales
            $row.Fleet=$row.Sales-$row.Partner-$row.Enable-$avride-$triple
            $row.Capex=$capexQ4*$decemberShareOfQ4+$case.FyCapex*$janNovShareOfFY27Capex
            $row.Advances=$basisAdvances+$case.P1Advances-$case.P1AdvEarned
        } else {
            $m=$p-2
            $row.Fleet=$case.MW[$m]*$case.Yield[$m]/1000d
            $row.Partner=$case.PartnerMW[$m]*$case.Fee[$m]/1000d
            $row.Enable=$case.Enable[$m]
            $avride=$avrideSales[$m]*$case.MinorScale
            $triple=$tripleSales[$m]*$case.MinorScale
            $row.Sales=$row.Fleet+$row.Partner+$row.Enable+$avride+$triple
            $row.Capex=$case.Capex[$m]
            $row.Advances=$case.Def[$m]
            if ($p -eq 10) { $row.Capex=0d; $row.Advances=$prior.Advances*$row.Sales/$prior.Sales }
        }
        $i=$p-1
        $keep=1d-$case.Rd[$i]-$case.Sga[$i]-$case.Sbc[$i]
        $row.DA=$row.Fleet*$case.Da[$i]+$row.Partner*$partnerDepreciationRate
        $row.EBIT=$row.Fleet*($keep-$case.OwnedCost[$i])+$row.Partner*($keep-$case.PartnerCost)+
            $row.Enable*($keep-$enablementCost)+$avride*$avrideMargin[$i]+$triple*$tripleMargin[$i]-$row.DA
        $row.Trade=$row.Sales*$case.Trade[$i]
        $row.Other=$case.Other[$i]
        if ($p -eq 10) { $row.Other=$row.Sales*$case.OtherSteady }
        $prior=$row
        $row
    }
}

function Invoke-DCF([string]$id, [decimal]$rate, [int]$revision, [string]$test='base') {
    $case=$cases[$id]
    $operating=@(Get-OperatingDrivers $case)
    $g=$case.G
    $baseR=$case.R
    $termR=$case.R
    if ($case.R -eq 0d -or ($id -eq 'B' -and $revision -ge 3)) {
        $baseR=$auditDiscount
        $termR=$rate
    }
    $steadyDebt=$loanFraction*(1d+$g)*$operating[-1].EBIT*(1d-$taxRate)/$baseR
    $capital=$basisAssets+$basisTrade-$basisAdvances
    $netWc=$basisTrade-$basisAdvances
    $grossAssets=$basisAssets
    $debt=$basisDebt
    $equity=$capital-$debt
    $lossCarry=$initialNol
    $df=1d
    $totalPv=0d
    for ($p=1; $p -le 10; $p++) {
        $current=$operating[$p-1]
        if ($test -eq 'freeze' -and $p -gt $prefadePeriod) {
            $sixth=$operating[$prefadePeriod-1]
            foreach ($line in @('EBIT','DA','Capex','Trade','Advances')) {
                $current[$line]=$sixth[$line]*$current.Sales/$sixth.Sales
            }
        }
        $closingWc=$current.Trade-$current.Advances
        $wcInvestment=$closingWc-$netWc
        if ($p -eq 10 -and $test -ne 'freeze') {
            $replacementWc=$wcInvestment
            if ($revision -ge 1) { $replacementWc=$closingWc*$g/(1d+$g) }
            $current.Capex=$current.DA+$g/$baseR*$current.EBIT*(1d-$taxRate)-$current.Other-$replacementWc
        }
        $investment=$current.Capex-$current.DA+$current.Other+$wcInvestment
        $active=@($legacy | Where-Object { $_.Mature -ge $p })
        $remaining=@($active | Where-Object { $_.Mature -gt $p })
        $interest=(Sum-Amounts ($active | ForEach-Object { $_.Interest }))+
            ($debt-(Sum-Amounts ($active | ForEach-Object { $_.Principal })))*$case.NewRate
        $pretax=$current.EBIT-$interest
        $lossUsed=[math]::Min($lossCarry,$nolUseLimit*[math]::Max(0d,$pretax))
        $lossCarry=[math]::Min($maxNol,$lossCarry-$lossUsed+$nolCreationShare*[math]::Max(0d,-$pretax))
        $tax=[math]::Max($taxRate*($pretax-$lossUsed),$taxLeakage*$current.Sales)
        $income=$pretax-$tax
        $loan=$loanFraction*$investment
        if ($p -le $case.LoanCaps.Count) { $loan=[math]::Min($loan,$case.LoanCaps[$p-1]) }
        if ($p -gt $lastHighGrowthFundingYear) {
            $progress=($p-$lastHighGrowthFundingYear)/(10d-$lastHighGrowthFundingYear)
            $ceiling=$expansionDebt*(1d-$progress)+$steadyDebt*$progress
            $loan=[math]::Min($loan,$ceiling-$debt)
        }
        $loan=[math]::Max($loan,(Sum-Amounts ($remaining | ForEach-Object { $_.Principal }))-$debt)
        if ($test -eq 'no borrowing') { $loan=[math]::Min(0d,$loan) }
        $ownerCash=$income-$investment+$loan
        $debt+=$loan
        if ($p -eq $lastHighGrowthFundingYear) { $expansionDebt=$debt }
        $impairment=0d
        if ($id -eq 'D' -and $p -eq $impairmentYear) { $impairment=$retrenchedSiteImpairment }
        $equity+=$income-$impairment-$ownerCash
        $netWc=$closingWc
        $grossAssets+=$current.Capex-$current.DA+$current.Other-$impairment
        if ([math]::Abs($grossAssets+$netWc-$debt-$equity) -gt $tolerance) { throw "$id balance, period $p" }
        $df*=1d+$rate
        $totalPv+=$ownerCash/$df
        if ($p -eq 1) { $first=@($current.Sales,$current.Capex,$income,$investment,$loan,$ownerCash,$df) }
    }

    $nextSales=$current.Sales*(1d+$g)
    $nextEbit=$current.EBIT*(1d+$g)
    $nextNopat=$nextEbit*(1d-$taxRate)
    $nextWc=$netWc*$g
    $nextInvestment=$g/$termR*$nextNopat
    if ($test -eq 'freeze') {
        $nextInvestment=($current.Capex-$current.DA)*(1d+$g)+$nextWc+$case.OtherSteady*$nextSales
    }
    $nextCapex=$nextInvestment+$current.DA*(1d+$g)-$nextWc-$case.OtherSteady*$nextSales
    if ($revision -gt 0 -and $rate -eq $auditDiscount -and $test -ne 'freeze' -and
        [math]::Abs($nextCapex-$current.Capex*(1d+$g)) -gt $tolerance) { throw "$id fixed capex ratio" }
    $nextLoan=$nextInvestment*$loanFraction
    if ($test -eq 'no borrowing') { $nextLoan=[math]::Min(0d,$nextLoan) }

    # Rebuild each year's terminal income, cash tax and financing directly. No inherited terminal algebra.
    $terminal=0d
    $terminalFactor=1d
    $growthFactor=1d
    $terminalDebt=$debt
    $termLimit=$terminalYears
    if ($revision -lt 2) { $termLimit=1 }
    for ($p=1; $p -le $termLimit; $p++) {
        $currentPretax=$nextEbit*$growthFactor-$terminalDebt*$case.NewRate
        $currentTax=[math]::Max($taxLeakage*$nextSales*$growthFactor,$currentPretax*$taxRate)
        $terminalCash=$currentPretax-$currentTax+($nextLoan-$nextInvestment)*$growthFactor
        $terminalDebt+=$nextLoan*$growthFactor
        $terminalFactor*=1d+$rate
        $terminal+=$terminalCash/$terminalFactor
        $growthFactor*=1d+$g
    }
    if ($revision -lt 2) { $terminal=$terminalCash/($rate-$g) }
    $raw=($totalPv+$terminal/$df+$oldExcess)*1000d/$auditShares
    if ($revision -ge 5) { $raw+=($newExcess-$oldExcess)*1000d/$auditShares }
    @{
        First=$first; Discount10=$df; P10Capex=$current.Capex; P11Capex=$nextCapex; P11Nopat=$nextNopat
        P11Investment=$nextInvestment; OpeningTerminalDebt=$debt; TerminalLoan=$nextLoan
        TV=$terminal; PVTV=$terminal/$df; PVExplicit=$totalPv; Raw=$raw; Floored=[math]::Max(0d,$raw)
    }
}

$ordinary=@{}
$scenarios=@{}
foreach ($id in $cases.Keys) {
    $stages=@(foreach ($step in @(0,1,2,3,5)) { Invoke-DCF $id $auditDiscount $step })
    $scenarios[$id]=$stages
    $last=$stages[-1]
    $ordinary[$id]=$last.Floored
    Print-Amounts "P1 $id sales, capex, income, investment, loan, cash, discount divisor" $last.First
    Print-Amounts "TERMINAL $id discount divisor, capex10 before and after, capex11, NOPAT, investment, debt, loan, TV, PVTV, explicit PV" @(
        $last.Discount10,$stages[0].P10Capex,$last.P10Capex,$last.P11Capex,$last.P11Nopat,$last.P11Investment,
        $last.OpeningTerminalDebt,$last.TerminalLoan,$last.TV,$last.PVTV,$last.PVExplicit)
    Print-Amounts "VALUES $id original, R1, R2, R3, R5, final unfloored" @(
        $stages[0].Floored,$stages[1].Floored,$stages[2].Floored,$stages[3].Floored,$last.Floored,$last.Raw)
    $tests=@(
        (Invoke-DCF $id ($auditDiscount-0.01d) 5), (Invoke-DCF $id ($auditDiscount+0.01d) 5),
        (Invoke-DCF $id $auditDiscount 5 'no borrowing'), (Invoke-DCF $id $auditDiscount 5 'freeze')
    )
    Print-Amounts "SENS $id unfloored" ($tests | ForEach-Object { $_.Raw })
    $noLoanBefore=Invoke-DCF $id $auditDiscount 1 'no borrowing'
    $noLoanAfter=Invoke-DCF $id $auditDiscount 2 'no borrowing'
    Print-Amounts "R2 $id no-borrow shortcut versus explicit terminal debt service, dollars/share" @($noLoanBefore.Raw,$noLoanAfter.Raw)
}

$recoverable=$distressCashFraction*($cashBeforeR5+$preDateSbc)+
    $distressInUseRecovery*($sepSources.Plant-$sepSources.Pipelines)+
    $distressCipRecovery*($sepSources.Pipelines+$preDateCapex)+
    $distressReceivableRecovery*$sepSources.Receivables+$distressPrivateRecovery*$sepSources.Investments
$claims=$sepSources.Debt-$octNovPrincipalRepaid+$distressPrincipalAccretion+
    $basisAdvances*$distressCustomerClaimFraction+$distressTradeLeaseAdmin+$sepSources.Safe
$rawE=($recoverable-$claims)/(1d+$auditDiscount)*1000d/$auditShares
$ordinary.E=[math]::Max(0d,$rawE)
Print-Amounts 'E recoveries, claims, year-one downside, unfloored, floored' @(
    $recoverable,$claims,($recoverable-$claims),$rawE,$ordinary.E)

$stageTotals=@(for ($i=0; $i -lt 5; $i++) {
    Sum-Amounts ($cases.Keys | ForEach-Object { $probabilities[$_]*$scenarios[$_][$i].Floored })
})
Print-Amounts 'WEIGHTED original, R1, R2, R3, R5' $stageTotals
Print-Amounts 'EFFECTS R1, R2, R3, R4, R5, C1' @(
    ($stageTotals[1]-$stageTotals[0]),($stageTotals[2]-$stageTotals[1]),($stageTotals[3]-$stageTotals[2]),
    0d,($stageTotals[4]-$stageTotals[3]),($compareTransfer*($ordinary.C-$ordinary.D)))
$compareWeights=[ordered]@{}
foreach ($id in $probabilities.Keys) { $compareWeights[$id]=$probabilities[$id] }
$compareWeights.C+=$compareTransfer
$compareWeights.D-=$compareTransfer
$weightTotal=Sum-Amounts $compareWeights.Values
if ([math]::Abs($weightTotal-1d) -gt 0.000000001d) { throw 'Probability mass check failed.' }
foreach ($weight in $compareWeights.Values) {
    if ($weight -le 0d -or $weight -gt 1d -or $weight%0.01d -ne 0d -or
        ($weight -ge 0.10d -and $weight%0.05d -ne 0d)) { throw 'Probability increment check failed.' }
}

$names=@{ A=$cases.A.Name; B=$cases.B.Name; C=$cases.C.Name; D=$cases.D.Name; E='Financial Restructuring' }
$compareReport=Get-Content -Encoding UTF8 -Raw (Join-Path $PSScriptRoot '..\05-compare.md')
$refuteReport=Get-Content -Encoding UTF8 -Raw (Join-Path $PSScriptRoot '..\04-refute.md')
$changes=[regex]::Matches($refuteReport+"`n"+$compareReport,
    '(?m)^\| (R[1-5]|C1) \| ([A-E]) \| (0\.\d\d) . (0\.\d\d) \| \$(\d+\.\d\d) . \$(\d+\.\d\d) \|\s*$')
$stepIndex=@{ R1=1; R2=2; R3=3; R5=4 }
$expectedChanges=@{}
foreach ($finding in $stepIndex.Keys) {
    $step=$stepIndex[$finding]
    foreach ($id in $cases.Keys) {
        $before=[decimal]::Round($scenarios[$id][$step-1].Floored,2)
        $after=[decimal]::Round($scenarios[$id][$step].Floored,2)
        if ($before -ne $after) {
            $expectedChanges["$finding/$id"]=@($probabilities[$id],$probabilities[$id],$before,$after)
        }
    }
}
foreach ($id in $compareWeights.Keys) {
    if ($compareWeights[$id] -ne $probabilities[$id]) {
        $value=[decimal]::Round($ordinary[$id],2)
        $expectedChanges["C1/$id"]=@($probabilities[$id],$compareWeights[$id],$value,$value)
    }
}
foreach ($change in $changes) {
    $key=$change.Groups[1].Value+'/'+$change.Groups[2].Value
    if (-not $expectedChanges.ContainsKey($key)) { throw "Unexpected change: $key" }
    $expected=$expectedChanges[$key]
    for ($i=0; $i -lt $expected.Count; $i++) {
        if ([decimal]$change.Groups[3+$i].Value -ne $expected[$i]) { throw "Change log differs: $key" }
    }
    $expectedChanges.Remove($key)
}
if ($expectedChanges.Count -ne 0) { throw 'The inherited logs omit a change.' }
"VERIFIED $($changes.Count) inherited change log entries."

$rows=[regex]::Matches($compareReport,'(?m)^\| ([A-E]) \| ([\w ]+) \| (0\.\d\d) \| \$(\d+\.\d\d) \|\s*$')
if ($rows.Count -ne $compareWeights.Count) { throw 'Compare table shape differs from model.' }
$jsonRows=@(foreach ($row in $rows) {
    $id=$row.Groups[1].Value
    $name=$row.Groups[2].Value
    $probability=[decimal]$row.Groups[3].Value
    $fairValue=[decimal]::Round($ordinary[$id],2)
    if ($name -ne $names[$id] -or $probability -ne $compareWeights[$id] -or $fairValue -ne [decimal]$row.Groups[4].Value) {
        throw "$id differs from Compare table. Reviewed: $name, $($compareWeights[$id]), $fairValue"
    }
    [pscustomobject][ordered]@{ name=$name; probability=$probability; fair_value=$fairValue }
})
$json=$jsonRows | ConvertTo-Json
$readBack=ConvertFrom-Json $json
for ($i=0; $i -lt $readBack.Count; $i++) {
    $obj=$readBack[$i]
    if (($obj.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $obj.name -ne $jsonRows[$i].name -or [decimal]$obj.probability -ne $jsonRows[$i].probability -or
        [decimal]$obj.fair_value -ne $jsonRows[$i].fair_value) { throw 'JSON schema or content mismatch.' }
}
if ($readBack.Count -ne $rows.Count -or $json.TrimStart()[0] -ne '[') { throw 'JSON array shape mismatch.' }
$printedValue=Sum-Amounts ($jsonRows | ForEach-Object { $_.probability*$_.fair_value })
$exactValue=Sum-Amounts ($compareWeights.Keys | ForEach-Object { $compareWeights[$_]*$ordinary[$_] })
if ([decimal]::Round($printedValue,2) -ne [decimal]::Round($exactValue,2)) { throw 'Printed weighting fails.' }
Print-Amounts 'FINAL period 1 and 10 end years, probability sum, printed-input and exact weighting' @(
    $valuationDate.AddYears(1).Year,$valuationDate.AddYears(10).Year,$weightTotal,$printedValue,$exactValue)
$json
