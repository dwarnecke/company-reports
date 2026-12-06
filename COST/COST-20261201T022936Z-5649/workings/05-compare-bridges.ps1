param([switch]$Json)
$ErrorActionPreference='Stop'

# Diagnostic inputs only. The operating forecasts are the stage-04 curves after C1.
$debt=7.575d
$tax=0.26d
$morningstar=@{Discount=0.074d;Tax=0.24d;PerpetuityAfter=20;GrowthII=0.072d;InvestmentII=0.372d
    Shares=444d;HistoricalEquity=280.908d;PublishedFairValue=650d}
$atlas=@{Discount=0.0862d;Growth=0.03d;Return=0.20d;Tax=0.25d;Shares=444.427d;NetEquityAdjustment=-1.728d}
$valuationDate=[datetime]'2026-11-30'
$reportedCash=20.207d # FY26 10-K consolidated balance sheet, as classified by Costco.
$earningsMultiple=38d
$fy26Income=9.226d
$fy26TaxAdjustment=0.155d
$tariffEps=0.15d
$filedEps=20.76d
if((100d*1.21d)/(1.1d*1.1d) -ne 100d){throw 'Known discount check failed.'}
$audit=& (Join-Path $PSScriptRoot '04-refute-recompute.ps1') -CapitalPayableCashBasis -ComparePublished -Json | ConvertFrom-Json
$base=[decimal]$audit.Weighted[-1]
$rate=[decimal]$audit.Rate
$shares=[decimal]$audit.Shares
$openingAdjustment=[decimal]$audit.Excess-$debt
$baseOptions=@{Discount=$rate;Tax=$tax;Shares=$shares;NetAdjustment=$openingAdjustment;Modal=$false
    Horizon=10;Growth=$null;Return=$null;GrowthII=$null;InvestII=$null;FiscalTiming=$false}

function Get-FiscalDiscount([datetime]$payment,[decimal]$cost){
    $year=$valuationDate
    $factor=1d
    while($year.AddYears(1) -le $payment){
        $year=$year.AddYears(1)
        $factor*=1d+$cost
    }
    $fraction=[decimal]($payment-$year).Days/[decimal]($year.AddYears(1)-$year).Days
    (1d-$fraction)/$factor+$fraction/($factor*(1d+$cost))
}

function Get-FiscalPresentValue($rows,[decimal]$caseTax,[decimal]$cost){
    $prevFiscal=$valuationDate
    $pv=0d
    for($fiscal=2027;$fiscal -le 2036;$fiscal++){
        $augEnd=[datetime]::new($fiscal,8,31)
        $nearestSunday=(7-[int]$augEnd.DayOfWeek)%7
        if($nearestSunday -gt 3){$nearestSunday-=7}
        $fiscalEnd=$augEnd.AddDays($nearestSunday)
        $calendarStart=$valuationDate
        $cash=0d
        foreach($row in $rows){
            $calendarEnd=[datetime]$row.End
            $start=[datetime]::new([Math]::Max($prevFiscal.Ticks,$calendarStart.Ticks))
            $end=[datetime]::new([Math]::Min($fiscalEnd.Ticks,$calendarEnd.Ticks))
            if($end -gt $start){
                $flow=[decimal]$row.Ebit*(1d-$caseTax)-[decimal]$row.Investment
                $cash+=$flow*[decimal]($end-$start).Days/[decimal]($calendarEnd-$calendarStart).Days
            }
            $calendarStart=$calendarEnd
        }
        $factor=Get-FiscalDiscount $fiscalEnd $cost
        $pv+=$cash*$factor
        $prevFiscal=$fiscalEnd
    }
    [pscustomobject]@{PV=$pv;TerminalFactor=$factor}
}

function Get-FirmBridge($options){
    $value=0d
    foreach($item in $audit.Results){
        $prob=[decimal]$item.P
        if($options.Modal){
            if($item.ID -ne 'W1'){continue}
            $prob=1d
        }
        $cost=[decimal]$options.Discount
        $caseTax=[decimal]$options.Tax
        $g=[decimal]$item.After.G
        $caseReturn=[decimal]$item.After.R
        $termReturn=$caseReturn
        if($null -ne $options.Growth){$g=[decimal]$options.Growth}
        if($null -ne $options.Return){$termReturn=[decimal]$options.Return}
        $discount=1d
        $pv=0d
        foreach($year in $item.After.Rows){
            $discount*=1d+$cost
            $fcff=[decimal]$year.Ebit*(1d-$caseTax)-[decimal]$year.Investment
            $pv+=$fcff/$discount
        }
        $ebit=[decimal]$item.After.Rows[-1].Ebit
        $stageGrowth=$g
        if($null -ne $options.GrowthII){$stageGrowth=[decimal]$options.GrowthII}
        $stageInvest=$stageGrowth/$caseReturn
        if($null -ne $options.InvestII){$stageInvest=[decimal]$options.InvestII}
        for($t=11;$t -le $options.Horizon;$t++){
            $discount*=1d+$cost
            $ebit*=1d+$stageGrowth
            $pv+=$ebit*(1d-$caseTax)*(1d-$stageInvest)/$discount
        }
        if($cost -le $g){throw 'Invalid terminal discount spread.'}
        $terminalDiscount=1d/$discount
        if($options.FiscalTiming){
            $calendar=Get-FiscalPresentValue $item.After.Rows $caseTax $cost
            $pv=$calendar.PV
            $terminalDiscount=$calendar.TerminalFactor
        }
        $pv+=$ebit*(1d+$g)*(1d-$caseTax)*(1d-$g/$termReturn)/($cost-$g)*$terminalDiscount
        $equity=[Math]::Max(0d,$pv+[decimal]$options.NetAdjustment)
        $value+=$prob*$equity*1000d/[decimal]$options.Shares
    }
    $value
}

$bridge=[System.Collections.Generic.List[object]]::new()
function Add-Bridge($name,$step,[decimal]$prior,[decimal]$current){
    $bridge.Add([pscustomobject]@{Method=$name;Convention=$step;Before=$prior;After=$current;Effect=$current-$prior})
}

$converted=Get-FirmBridge $baseOptions
$m=$baseOptions.Clone()
Add-Bridge 'Morningstar' 'FCFF and financing-debt equity bridge' $base $converted
$previous=$converted
$steps=@(
    @{Key='Modal';Value=$true;Name='Single modal operating path'}
    @{Key='Discount';Value=$morningstar.Discount;Name='7.4% WACC'}
    @{Key='Tax';Value=$morningstar.Tax;Name='24% tax rate'}
    @{Key='Horizon';Value=$morningstar.PerpetuityAfter;Name='Move perpetuity past year 20 with an unchanged continuation'}
    @{Key='GrowthII';Value=$morningstar.GrowthII;Name='Approximate Stage II EBI growth at disclosed 7.2% average'}
    @{Key='InvestII';Value=$morningstar.InvestmentII;Name='Approximate Stage II reinvestment at disclosed 37.2% average'}
    @{Key='Return';Value=$morningstar.Discount;Name='Set perpetuity return on new capital to WACC'}
    @{Key='Shares';Value=$morningstar.Shares;Name='444 million projected diluted shares'}
)
foreach($step in $steps){
    $m[$step.Key]=$step.Value
    $value=Get-FirmBridge $m
    Add-Bridge 'Morningstar' $step.Name $previous $value
    $previous=$value
}

$w=$baseOptions.Clone()
$previous=$converted
Add-Bridge 'World Market Atlas' 'FCFF and financing-debt equity bridge' $base $converted
$steps=@(
    @{Key='Modal';Value=$true;Name='Single modal operating path'}
    @{Key='Discount';Value=$atlas.Discount;Name='8.62% WACC'}
    @{Key='Tax';Value=$atlas.Tax;Name='25% tax rate'}
    @{Key='Growth';Value=$atlas.Growth;Name='3.00% perpetual growth'}
    @{Key='Return';Value=$atlas.Return;Name='20.0% terminal return on new capital'}
    @{Key='FiscalTiming';Value=$true;Name='Approximate fiscal stub and year-end payment dates'}
    @{Key='NetAdjustment';Value=$atlas.NetEquityAdjustment;Name='Published November 27 net equity adjustment'}
    @{Key='Shares';Value=$atlas.Shares;Name='444.427 million FY26 weighted-average diluted shares'}
)
foreach($step in $steps){
    $w[$step.Key]=$step.Value
    $value=Get-FirmBridge $w
    Add-Bridge 'World Market Atlas' $step.Name $previous $value
    $previous=$value
}

Add-Bridge 'Trefis' 'FCFF and financing-debt equity bridge' $base $converted
$t=$baseOptions.Clone()
$t.NetAdjustment=$reportedCash-$debt
Add-Bridge 'Trefis' 'Apply static filed gross cash, retaining run financing debt' $converted (Get-FirmBridge $t)
$normalized=($fy26Income-$fy26TaxAdjustment-$tariffEps*$shares/1000d)*1000d/$shares
$multipleValue=$normalized*$earningsMultiple
Add-Bridge 'Moschovakis Capital' 'Replace DCF with 38 times normalized FY26 trailing EPS' $base $multipleValue
Add-Bridge 'Moschovakis Capital' 'Use filed FY26 diluted EPS of USD 20.76' $multipleValue ($filedEps*$earningsMultiple)

# Adding forecast years without changing a Gordon continuation must leave present value unchanged.
$h=$baseOptions.Clone()
$h.Horizon=20
if([Math]::Abs((Get-FirmBridge $h)-$converted) -gt 0.00000001d){throw 'Continuation invariance failed.'}

$summary=@(foreach($outcome in $audit.Results){
    [pscustomobject]@{ID=$outcome.ID;P=$outcome.P;Before=$outcome.Wave[-2];After=$outcome.Wave[-1]
        Minus=$outcome.Minus;Plus=$outcome.Plus;NoBorrow=$outcome.NoBorrow;Hold=$outcome.Hold}
})
$res=[pscustomobject]@{
    Refute=$audit.Weighted[-2];Compare=$base;C1=$audit.Effects[-1];AnnualChecks=$audit.Comparisons
    NormalizedEps=$normalized;MorningstarVisiblePsh=$morningstar.HistoricalEquity*1000d/$morningstar.Shares
    MorningstarStage2ImpliedR=$morningstar.GrowthII/$morningstar.InvestmentII
    Outcomes=$summary;Bridges=@($bridge.ToArray())
}
if($Json){$res | ConvertTo-Json -Depth 6 -Compress}
else{
    $res | Select-Object -Property * -ExcludeProperty Outcomes,Bridges | Format-List
    $summary | Format-Table
    $bridge | Format-Table
}
