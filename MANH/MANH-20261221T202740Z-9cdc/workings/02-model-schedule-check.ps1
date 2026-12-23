# Builds the compact schedules for the written report and checks the detailed output.
$ErrorActionPreference='Stop'
[Threading.Thread]::CurrentThread.CurrentCulture=[cultureinfo]'en-US'
$size = @{A=@(1900,2850); B=@(2350,4000); C=@(1350,1650); D=@(1450,2350); E=@(1900,2850)}
$market0=23.0212
$marketGrowth=.07
$market10=$market0*[math]::Pow(1+$marketGrowth,10)
$shareCount=58.586893
$outsideCash=147.572173913043
$recoveryPrice=.70*150
$cases=@('A','B','C','D','E')

function Num($x) { '{0:N0}' -f [double]$x }
function Triple($a,$b,$c) { '{0:N0}/{1:N0}/{2:N0}' -f [double]$a,[double]$b,[double]$c }
function Validate($value,$label) {
    if ([math]::Abs($value) -gt 0.000001) { throw "Failed reconciliation ${label}: $value" }
}

$comparison=@('| ID | P5 sales / research | P10 sales / research | P10 share proxy | P1 growth vs FY26 | P10 growth | P11 growth | Final growth |','|---|---:|---:|---:|---:|---:|---:|---:|')
$keyInputs=@('| ID/P | Direct costs | Cash R&D | Cash selling | Cash G&A | SBC | Severance and remediation | Cash tax | Cash balance |','|---|---:|---:|---:|---:|---:|---:|---:|---:|')
$annualByCase=@{}
foreach($id in $cases) {
    $full=@(Import-Csv (Join-Path $PSScriptRoot "02-model-${id}-financials.csv"))
    $regions=@(Import-Csv (Join-Path $PSScriptRoot "02-model-${id}-segments.csv"))
    $annualByCase[$id]=$full
    $view=@(
        '| P | Americas / EMEA / APAC | Sales | Cloud / services | EBIT | NI | Capex / D&A | WC / other | Owner CF | Assets / liabilities / equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    )
    foreach($p in $full) {
        $i=[int]$p.Period
        $reg=@($regions | Where-Object { [int]$_.Period -eq $i })
        $salesSum=($reg | ForEach-Object {[double]$_.Revenue} | Measure-Object -Sum).Sum
        $marginSum=($reg | ForEach-Object {[double]$_.EBIT} | Measure-Object -Sum).Sum
        Validate ($salesSum-[double]$p.Revenue) "$id/$i regional revenue"
        Validate ($marginSum-[double]$p.OperatingIncome) "$id/$i regional EBIT"
        Validate ([double]$p.TotalAssets-[double]$p.Liabilities-[double]$p.Equity) "$id/$i balance sheet"
        Validate ([double]$p.NetIncomeToCommon-[double]$p.NetInvestment+[double]$p.NetBorrowing-[double]$p.OwnerCashFlow) "$id/$i owner cash flow"
        Validate ([double]$p.Capex-[double]$p.DA+[double]$p.WorkingCapitalInvestment+[double]$p.OtherReinvestment-[double]$p.NetInvestment) "$id/$i investment"
        $r=Triple $reg[0].Revenue $reg[1].Revenue $reg[2].Revenue
        $flow='{0:N0}/{1:N0}' -f [double]$p.Cloud,[double]$p.Services
        $cap='{0:N1}/{1:N1}' -f [double]$p.Capex,[double]$p.DA
        $wc='{0:N0}/{1:N0}' -f [double]$p.WorkingCapitalInvestment,[double]$p.OtherReinvestment
        $bal=Triple $p.TotalAssets $p.Liabilities $p.Equity
        $view += '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} |' -f $i,$r,(Num $p.Revenue),$flow,(Num $p.OperatingIncome),(Num $p.NetIncomeToCommon),$cap,$wc,(Num $p.OwnerCashFlow),$bal
        if($i -in @(1,$full.Count) -and $id -ne 'E') {
            $reserveCash = [double]$p.OperatingCash + [double]$p.UnavailableCash
            $keyInputs += '| {0}/{1} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} |' -f $id,$i,([double]$p.HostingAndCloudDelivery+[double]$p.ServiceDelivery+[double]$p.OtherDirectCosts),[double]$p.RD,[double]$p.SalesMarketing,[double]$p.GA,[double]$p.SBC,([double]$p.Restructuring+[double]$p.Remediation),[double]$p.CashTax,$reserveCash
        }
    }
    if($id -ne 'E') {
        $cycle=[double]$full[1].Revenue/[double]$full[0].Revenue-1
        Validate ($cycle+.051) "$id recession drawdown"
        $view | Set-Content (Join-Path $PSScriptRoot "02-model-${id}-report-schedule.md") -Encoding UTF8
    }
    $p5=[double]$full[4].Revenue
    $p10=[double]$full[9].Revenue
    $p10Growth=$p10/[double]$full[8].Revenue-1
    $p11Value='Terminal'
    if($full.Count -gt 10) { $p11Value='{0:P1}' -f ([double]$full[10].Revenue/$p10-1) }
    $lastGrowth=[double]$full[-1].Revenue/[double]$full[-2].Revenue-1
    if ([math]::Abs($lastGrowth-.0325)-gt .02) { throw "Final growth outside permitted interval in $id." }
    $comparison += '| {0} | {1:N0} / {2:N0} | {3:N0} / {4:N0} | {5:P1} | {6:P1} | {7:P1} | {8} | {9:P1} |' -f $id,$p5,$size[$id][0],$p10,$size[$id][1],($p10/1000/$market10),([double]$full[0].Revenue/1177-1),$p10Growth,$p11Value,$lastGrowth
}
$legalRows=@('| E period | Net legal cash expense | Net income | Owner cash flow |','|---:|---:|---:|---:|')
foreach($p in $annualByCase.E) {
    $a=$annualByCase.A[[int]$p.Period-1]
    Validate ([double]$a.OwnerCashFlow-[double]$p.OwnerCashFlow-[double]$p.Litigation) "E period $($p.Period) legal bridge"
    Validate ([double]$a.Equity-[double]$p.Equity) "E period $($p.Period) equity bridge"
    if([double]$p.Litigation -gt 0) {
        $legalRows += '| {0} | {1:N0} | {2:N0} | {3:N0} |' -f [int]$p.Period,[double]$p.Litigation,[double]$p.NetIncomeToCommon,[double]$p.OwnerCashFlow
    }
}
$slp=@('| ID | Terminal sales | Terminal NOPAT / NI | Terminal net investment | Terminal owner CF | Terminal value | PV forecast | PV terminal | Unfloored equity value |','|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach($t in Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')) {
    $slp += '| {0} | {1:N0} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} |' -f $t.ID,[double]$t.TerminalRevenue,[double]$t.TerminalNOPAT,[double]$t.TerminalInvestment,[double]$t.TerminalCF,[double]$t.TV,[double]$t.PVForecast,[double]$t.PVTerminal,[double]$t.Equity
}
$comparison | Set-Content (Join-Path $PSScriptRoot '02-model-size-check.md') -Encoding UTF8
$keyInputs | Set-Content (Join-Path $PSScriptRoot '02-model-cost-and-cash-check.md') -Encoding UTF8
$legalRows | Set-Content (Join-Path $PSScriptRoot '02-model-E-report-schedule.md') -Encoding UTF8
$slp | Set-Content (Join-Path $PSScriptRoot '02-model-terminal-and-value.md') -Encoding UTF8
$openingExtraValue=$outsideCash/$shareCount
"All schedules reconcile. Foreign cash treatment sensitivity (before any withholding): {0:C2} per share." -f $openingExtraValue
$comparison
$keyInputs
$legalRows
$slp

