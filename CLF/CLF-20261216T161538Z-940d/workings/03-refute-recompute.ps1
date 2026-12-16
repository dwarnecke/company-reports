param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# Source inputs only. No model functions, schedule CSVs, or valuation outputs are loaded by the calculation.
$sourcePath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$errors = $null
$fileTokens = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($sourcePath,[ref]$fileTokens,[ref]$errors)
if ($errors.Count) { throw 'Could not read the published driver declarations.' }
$driverNames = @('core','paths','q4','defaultInputs')
foreach ($statement in $tree.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $statement.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $statement.Left.VariablePath.UserPath -in $driverNames) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}

# Figures re-entered against the September 10-Q, FY2025 10-K, published assumptions, and official rates.
$date = [datetime]'2026-12-16'
$qStart = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$elapsed = ($date - $qStart).Days
$quarterDays = ($yearEnd - $qStart).Days
$p1New = [decimal]350/365
$before = [decimal]$elapsed/$quarterDays
$after = 1-$before
$shares = ([decimal]570584966+2000000)/1000000
$required = [decimal]0.0484+[decimal]0.0462
$g = [decimal]0.025
$cash = [decimal]77
$ar = [decimal]2159
$inventory = [decimal]4694-29
$trade = [decimal]2327+527+310-22
$pp = [decimal]9186-263
$intangibles = [decimal]1041
$otherAssets = [decimal]174+1782+589+640-16-20
$otherLiabilities = [decimal]628+593+300+698+1348-402+279-290
$principal = [decimal]7712+402
$bookCommon = [decimal]5687-(7712-7645)-16
$invested = $cash+$ar+$inventory-$trade+$pp+$intangibles+$otherAssets-$otherLiabilities
$leverage = $principal/$invested
$option = [decimal]16
$stress = [decimal]12.65
$contractCanada = [decimal]0.105
$q4ReportedASP = [decimal]1177
$q4GuidedIncrease = ([decimal]45+55)/2
$benchmark = @{
    A=@(21.8,24.8); B=@(26.5,32.0); C=@(16.5,18.0); D=@(18.0,20.0); F=@(21.5,24.1)
}
if (([decimal]121/([decimal]1.10*[decimal]1.10)) -ne 100 -or $invested -ne ($bookCommon+$principal)) {
    throw 'Known decimal or filed capital check failed.'
}

function AnnualDrivers($path,[int]$i,[decimal]$overhead) {
    $line = @{}
    foreach ($column in @('Tons','Price','Variable','Fixed','Metallics','Downstream','DSO','DIO','DPO','PPEwear','Sustaining','Projects','Grants','Legacy','Central','Rate','IntangibleWear')) {
        $line[$column]=[decimal]$core[$column][$i]
        if ($path.ContainsKey($column)) { $line[$column]+=[decimal]$path[$column][$i] }
    }
    $line.Price -= $stress * [decimal]@(0,0,0.5,1,0.25,0,0,0,0,0)[$i]
    $steel = $line.Tons*$line.Price
    $sales = $steel+$line.Metallics+$line.Downstream
    $cost = $line.Tons*$line.Variable+$line.Fixed+([decimal]0.90*($line.Metallics+$line.Downstream))
    $stockComp = $sales*[decimal]0.003
    $expense = [decimal]385*$overhead+$sales*[decimal]0.004
    return @{
        Sales=$sales; Steel=$steel; Tons=$line.Tons; Metallics=$line.Metallics; OtherSales=$line.Downstream
        CashCOGS=$cost; Fixed=$line.Fixed; Variable=$line.Tons*$line.Variable; SGA=$expense; SBC=$stockComp; Central=$line.Central
        EBITDA=$sales-$cost-$expense-$stockComp-$line.Central; Depr=$line.PPEwear; Amort=$line.IntangibleWear
        Capex=$line.Sustaining+$line.Projects; Grants=$line.Grants; Legacy=$line.Legacy; Rate=$line.Rate
        AR=$sales*$line.DSO/365; Inventory=$cost*$line.DIO/365; Trade=$cost*$line.DPO/365
    }
}

function Taxes($pools,[decimal]$ebit,[decimal]$ebitda,[decimal]$interest,[decimal]$canada,[bool]$perpetuity) {
    $tax = [decimal]0
    foreach ($side in @('US','CA')) {
        if ($side -eq 'US') { $share=1-$canada; $stat=[decimal]0.245; $eligible=[decimal]0.8 }
        else { $share=$canada; $stat=[decimal]0.265; $eligible=[decimal]1 }
        $available = [math]::Max([decimal]0,$ebitda*$share*[decimal]0.30)
        $regionalInterest = $share*$interest
        $current = [math]::Min($regionalInterest,$available)
        $carryInterest = [decimal]0
        $carryLoss = [decimal]0
        if (-not $perpetuity) { $carryInterest = [math]::Min([decimal]$pools[$side+'I'],$available-$current) }
        $net = $share*$ebit-$current-$carryInterest
        if (-not $perpetuity) {
            $carryLoss = [math]::Min([decimal]$pools[$side+'N'],[math]::Max([decimal]0,$net)*$eligible)
            $pools[$side+'I'] += $regionalInterest-$current-$carryInterest
            $pools[$side+'N'] += [math]::Max([decimal]0,-$net)*[decimal]0.85-$carryLoss
            $pools[$side+'Prior'] = [math]::Max([decimal]0,$pools[$side+'Prior']-$carryLoss)
        }
        $tax += $stat*[math]::Max([decimal]0,$net-$carryLoss)
    }
    return $tax
}

function ResolvePath($id,[decimal]$discount,[bool]$calendar,[bool]$commonTax,[bool]$noBorrow=$false,[bool]$hold=$false,[bool]$neutralWC=$false,[bool]$alignASP=$false) {
    $path=$paths[$id]
    $chance=[decimal]$path.Probability
    if ($id -eq 'E') {
        $gross=$cash+$ar*[decimal]0.77+$inventory*[decimal]0.48+$pp*[decimal]0.34+[decimal]1170*[decimal]0.15
        $claims=$principal+[decimal]390+550+1100
        $factor=1+$discount
        $unfloored=($gross-$claims)/($factor*$factor*$factor)/$shares
        return [pscustomobject]@{ ID=$id; Name=$path.Name; P=$chance; Value=[math]::Max([decimal]0,$unfloored); Raw=$unfloored; Rows=@() }
    }

    $quarterASP=[decimal]$q4.Price
    $quarterFixed=[decimal]$q4.Fixed
    $quarterWCRelease=[decimal]$q4.NetWCRelease
    if ($neutralWC) { $quarterWCRelease=0 }
    if ($alignASP) {
        $quarterASP=$q4ReportedASP+$q4GuidedIncrease
        # Preserve the previously modeled aggregate EBITDA in the absence of a disclosed cost split.
        $quarterFixed += [decimal]$q4.Tons*($quarterASP-[decimal]$q4.Price)
    }
    $quarterSteel=[decimal]$q4.Tons*$quarterASP
    $quarterSales=$quarterSteel+[decimal]$q4.Metallics+[decimal]$q4.Downstream
    $quarterCost=[decimal]$q4.Tons*[decimal]$q4.Variable+$quarterFixed+[decimal]0.90*([decimal]$q4.Metallics+[decimal]$q4.Downstream)
    $quarterEBITDA=$quarterSales-$quarterCost-[decimal]$q4.SGASBC-[decimal]$q4.Central
    $quarter = @{
        Sales=$quarterSales; Steel=$quarterSteel; Tons=[decimal]$q4.Tons; Metallics=[decimal]$q4.Metallics; OtherSales=[decimal]$q4.Downstream
        CashCOGS=$quarterCost; Fixed=$quarterFixed; Variable=[decimal]$q4.Tons*[decimal]$q4.Variable
        SGA=[decimal]$q4.SGASBC-$quarterSales*[decimal]0.003; SBC=$quarterSales*[decimal]0.003; Central=[decimal]$q4.Central
        EBITDA=$quarterEBITDA; Depr=[decimal]$q4.PPEwear; Amort=[decimal]$q4.IntangibleWear; Capex=[decimal]$q4.Sustaining+[decimal]$q4.Projects
        Grants=[decimal]$q4.Grants; Legacy=[decimal]$q4.Legacy; Rate=[decimal]$q4.Rate
    }
    $pools=@{USN=[decimal]2450; CAN=[decimal]700; USI=[decimal]650; CAI=[decimal]120; USPrior=[decimal]2450; CAPrior=[decimal]700}
    $earlyEBIT=($quarterEBITDA-$quarter.Depr-$quarter.Amort)*$before
    $earlyInterest=$principal*$quarter.Rate*$elapsed/365
    $earlyTax=Taxes $pools $earlyEBIT ($quarterEBITDA*$before) $earlyInterest $contractCanada $false
    $earlyNet=$earlyEBIT-$earlyInterest-$earlyTax
    $netOther=$otherAssets-$otherLiabilities+($quarter.Legacy-$quarter.Grants)*$before
    $ppe=$pp+($quarter.Capex-$quarter.Depr)*$before
    $int=$intangibles-$quarter.Amort*$before
    $wc=$ar+$inventory-$trade-$quarterWCRelease*$before
    $sweep=$earlyNet+($quarter.Depr+$quarter.Amort-$quarter.Capex-$quarter.Legacy+$quarter.Grants+$quarterWCRelease)*$before
    $debt=$principal-$sweep
    $common=$bookCommon+$earlyNet
    $cashShare=$leverage
    if ($noBorrow) { $cashShare=0 }

    $drivers=@()
    $plantOverhead=[decimal]1
    for ($i=0;$i -lt 10;$i++) {
        $drivers += AnnualDrivers $path $i $plantOverhead
        $plantOverhead *= [decimal]1.022
    }
    $annualFields=@('Sales','Steel','Tons','Metallics','OtherSales','CashCOGS','Fixed','Variable','SGA','SBC','Central','EBITDA','Depr','Amort','Capex','Grants','Legacy')
    $rows=@()
    $disc=[decimal]1
    $pv=[decimal]0
    for ($i=0;$i -lt 10;$i++) {
        $year=2027+$i
        $days=365+[int][datetime]::IsLeapYear($year)
        $annual=$drivers[$i]
        $op=$annual.Clone()
        $effectiveRate=$annual.Rate
        $canada=[decimal]$path.CanadaMix
        if ($i -eq 0) {
            foreach ($field in $annualFields) { $op[$field]=$annual[$field]*$p1New+$quarter[$field]*$after }
            $effectiveRate=$annual.Rate*$p1New+$quarter.Rate*[decimal]15/365
            if ($commonTax) { $canada=$contractCanada }
        } elseif ($calendar) {
            $lastDays=365+[int][datetime]::IsLeapYear($year-1)
            $fiscalStub=[decimal]15/$lastDays
            $nextPortion=[decimal]($days-15)/$days
            foreach ($field in $annualFields) { $op[$field]=$drivers[$i-1][$field]*$fiscalStub+$annual[$field]*$nextPortion }
            $effectiveRate=$drivers[$i-1].Rate*$fiscalStub+$annual.Rate*$nextPortion
        }
        if ($year -eq 2034) { $pools.USN -= $pools.USPrior; $pools.USPrior=0 }
        if ($year -eq 2035) { $pools.CAN -= $pools.CAPrior; $pools.CAPrior=0 }
        if ($hold -and $i -ge 7) {
            $anchor=$rows[6]
            $ratio=$op.Sales/$anchor.Revenue
            $op.EBITDA=($anchor.EBIT+$anchor.DA)*$ratio
            $op.Depr=$anchor.Depreciation*$ratio
            $op.Amort=$anchor.Amortization*$ratio
            $op.Capex=$anchor.Capex*$ratio
            $op.AR=$anchor.AR*$ratio
            $op.Inventory=$anchor.Inventory*$ratio
            $op.Trade=$anchor.Trade*$ratio
        }
        $amort=[math]::Min($op.Amort,$int)
        $da=$op.Depr+$amort
        $ebit=$op.EBITDA-$da
        $interest=$debt*$effectiveRate
        $tax=Taxes $pools $ebit $op.EBITDA $interest $canada $false
        $income=$ebit-$interest-$tax
        $closingWC=$op.AR+$op.Inventory-$op.Trade
        $wcFlow=$closingWC-$wc
        $otherFlow=$op.Legacy-$op.Grants
        $investment=$op.Capex-$da+$wcFlow+$otherFlow
        $netDebt=$cashShare*$investment
        $owner=$income+$da-$op.Capex-$wcFlow-$otherFlow+$netDebt
        $wc=$closingWC
        $ppe+=$op.Capex-$op.Depr
        $int-=$amort
        $netOther+=$otherFlow
        $debt+=$netDebt
        $common+=$income-$owner
        $capital=$cash+$wc+$ppe+$int+$netOther
        if ([math]::Abs($capital-$debt-$common) -gt [decimal]0.00000001) { throw "$id does not balance in P$($i+1)" }
        $disc*=1+$discount
        $pv+=$owner/$disc
        $rows += [pscustomobject][ordered]@{
            ID=$id; P=($i+1); End=$date.AddYears($i+1).ToString('yyyy-MM-dd'); Revenue=$op.Sales; Tons=$op.Tons; ASP=$op.Steel/$op.Tons
            Metallics=$op.Metallics; OtherSales=$op.OtherSales; VariableTotal=$op.Variable; Fixed=$op.Fixed; CashCOGS=$op.CashCOGS
            SGA=$op.SGA; SBC=$op.SBC; Central=$op.Central; EBITDA=$op.EBITDA; EBIT=$ebit; EBITMargin=$ebit/$op.Sales
            Interest=$interest; CashTax=$tax; NetIncome=$income; DA=$da; Depreciation=$op.Depr; Amortization=$amort
            Capex=$op.Capex; Grants=$op.Grants; Legacy=$op.Legacy; WCInvestment=$wcFlow; OtherInvestment=$otherFlow; Investment=$investment
            Borrowing=$netDebt; OwnerCF=$owner; PV=$owner/$disc; AR=$op.AR; Inventory=$op.Inventory; Trade=$op.Trade; WC=$wc
            PPE=$ppe; Intangibles=$int; OtherNet=$netOther; Capital=$capital; Debt=$debt; Equity=$common
        }
    }
    $last=$rows[-1]
    $rOnNewCapital=$discount
    $terminalEBIT=$last.EBIT*(1+$g)
    $terminalInterest=$debt*$drivers[-1].Rate
    $terminalTax=Taxes $pools $terminalEBIT ($last.EBITDA*(1+$g)) $terminalInterest $canada $true
    $terminalNet=$terminalEBIT-$terminalInterest-$terminalTax
    $terminalNopat=$terminalEBIT*(1-[decimal]0.245-$canada*[decimal]0.02)
    $terminalInvestment=$terminalNopat*$g/$rOnNewCapital
    $terminalBorrowing=$terminalInvestment*$cashShare
    $terminalCash=$terminalNet-$terminalInvestment+$terminalBorrowing
    $terminalValue=$terminalCash/($discount-$g)
    $raw=($pv+$terminalValue/$disc+$option)/$shares
    return [pscustomobject]@{
        ID=$id; Name=$path.Name; P=$chance; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows
        Bridge=$sweep; OpeningDebt=$principal-$sweep; PVExplicit=$pv; PVTerminal=$terminalValue/$disc
        TerminalEBIT=$terminalEBIT; TerminalTax=$terminalTax; TerminalNet=$terminalNet; TerminalInterest=$terminalInterest; NOPAT=$terminalNopat
        TermInvestment=$terminalInvestment; TermBorrowing=$terminalBorrowing; TermOwner=$terminalCash; TermValue=$terminalValue
        P5Gap=$rows[4].Revenue/([decimal]1000*[decimal]$benchmark[$id][0])-1
        P10Gap=$last.Revenue/([decimal]1000*[decimal]$benchmark[$id][1])-1
    }
}

function Weighted($set) {
    $result=[decimal]0
    foreach ($row in $set) { $result+=$row.P*$row.Value }
    return $result
}

$original=@(foreach ($id in $paths.Keys) { ResolvePath $id $required $false $false })
$calendar=@(foreach ($id in $paths.Keys) { ResolvePath $id $required $true $false })
$sharedTax=@(foreach ($id in $paths.Keys) { ResolvePath $id $required $true $true })
$neutral=@(foreach ($id in $paths.Keys) { ResolvePath $id $required $true $true $false $false $true })
$final=@(foreach ($id in $paths.Keys) { ResolvePath $id $required $true $true $false $false $true $true })
$checks=for ($i=0;$i -lt $original.Count;$i++) {
    [pscustomobject]@{ ID=$original[$i].ID; Original=$original[$i].Value; Calendar=$calendar[$i].Value; SharedTax=$sharedTax[$i].Value; Neutral=$neutral[$i].Value; Final=$final[$i].Value; RawOriginal=$original[$i].Raw; RawCalendar=$calendar[$i].Raw; RawSharedTax=$sharedTax[$i].Raw; Unfloored=$final[$i].Raw }
}
$checks | ConvertTo-Csv -NoTypeInformation
"Weighted original $(Weighted $original), dated $(Weighted $calendar), shared tax $(Weighted $sharedTax), neutral WC $(Weighted $neutral), final $(Weighted $final)."
"As-filed adjusted operating capital $invested, debt $principal, operating equity $bookCommon, L $leverage, shares $shares."
"Q4 modeled pre-date sweep $($final[0].Bridge), valuation-date debt $($final[0].OpeningDebt)."
$summary = $final | Select-Object ID,Name,P,Value,Raw,P5Gap,P10Gap,PVExplicit,PVTerminal,TerminalEBIT,TerminalTax,TerminalNet,TerminalInterest,NOPAT,TermInvestment,TermBorrowing,TermOwner,TermValue
$summary | ConvertTo-Csv -NoTypeInformation
$sens = foreach ($valuation in $final) {
    $id=$valuation.ID
    [pscustomobject]@{
        ID=$id; Minus100=(ResolvePath $id ($required-[decimal]0.01) $true $true $false $false $true $true).Value
        Plus100=(ResolvePath $id ($required+[decimal]0.01) $true $true $false $false $true $true).Value
        NoBorrow=(ResolvePath $id $required $true $true $true $false $true $true).Value
        HoldP7=(ResolvePath $id $required $true $true $false $true $true $true).Value
    }
}
$sens | ConvertTo-Csv -NoTypeInformation

if ($WriteTables) {
    $checks | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-value-bridge.csv')
    $summary | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $sens | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $finalRows=foreach ($valuation in $final) { $valuation.Rows }
    $finalRows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    $oldRows=foreach ($valuation in $original) { $valuation.Rows }
    $oldRows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-original-check.csv')
}
