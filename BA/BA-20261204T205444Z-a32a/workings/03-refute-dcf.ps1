param([ValidateSet('Original','Tax','Corrected')][string]$Stage='Corrected',[switch]$Json)
$ErrorActionPreference = 'Stop'
# Opening 2026 Q3 balance and time-deposit detail, USD billions.
[decimal]$Treasury = .0508
[decimal]$ERP = .0462
[decimal]$Growth = .0275
[decimal]$ShareCount = .829349940
[decimal]$Cash = 9.498
[decimal]$ReportedShortInvestments = 11.216
[decimal]$TimeDeposits = 10.660
[decimal]$AvailableForSaleDebt = .530
[decimal]$RequiredOperatingCash = 5
[decimal]$PreferredPaid = .08625
[decimal]$PreferredToPay = .345
[decimal]$OpeningDebt = 4.569d + 41.351d
[decimal]$OpeningBookEquity = 6.562
[decimal]$GrossAssets = 170.739
[decimal]$GrossLiabilities = 164.177
[decimal]$HeldAssets = .688
[decimal]$HeldLiabilities = .161
[decimal]$Archer = $HeldAssets - $HeldLiabilities
[decimal]$OpeningPpe = 16.685
[decimal]$OpeningIntangible = 1.279
[decimal]$Goodwill = 17.778
[decimal]$OpeningWcAssets = 4.069d + 10.179d + 90.948d + 2.674d
[decimal]$OpeningWcLiabilities = 15.288d + 67.502d + 26.441d
[decimal]$BeginningTaxPool = 5
[decimal]$EarlyCashTaxRate = .0026
[decimal]$Statutory = .24
[decimal]$TaxUseLimit = .21d * .80d * .85d
[decimal]$TwentySevenDays = 27d / 92d
[decimal]$NextYearDays = 338d / 365d
[decimal]$CycleRetained = 723d / 1606d
$PriorValues = [ordered]@{A=91.76d;B=25.56d;C=17.09d;D=0d}
$Names = [ordered]@{A='Reliable Ramp';B='Factory Constraint';C='Competitive Displacement';D='Capital Restructuring'}
$Weights = [ordered]@{A=.50d;B=.30d;C=.15d;D=.05d}
$Sizes = @{A=@(118d,151d);B=@(100d,121d);C=@(94d,101d)}
[decimal[]]$Funded = @(33,9,8)
[decimal[]]$Conversion = @(.49,.40,.27)
[decimal[]]$SameYear = @(.29,.26,.19)
[decimal[]]$StubAwards = @(5.6,1.25,1.6)
[decimal[]]$DefenseDirectRates = @(.813,.850,.816)
# Read only the literal scenario inputs. This audit does not call the previous model
# or load any of its forecast schedules. All equations are implemented below.
$driverFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($driverFile,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Driver source did not parse' }
$assignment = $ast.Find({ param($n) $n -is [System.Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -eq '$Cases' },$true)
if (-not $assignment) { throw 'Missing case inputs' }
$cases = & ([scriptblock]::Create($assignment.Right.Extent.Text))
if ((100d * 1.10d * 1.10d) -ne 121d) { throw 'Decimal check failed' }
[decimal]$weightSum = 0
foreach ($weight in $Weights.Values) { $weightSum += $weight }
if ([math]::Abs($weightSum-1d) -gt .000000001d) { throw 'Probabilities do not sum to one' }

function Get-PathValue {
    param([string]$Id,[decimal]$Rate,[string]$Version,[switch]$FlatDebt,[switch]$Freeze)
    [decimal]$riskAdjustment = $Rate
    if ($Id -eq 'D') {
        [decimal]$estate = 24d+12d+10d+6d-52d-3d-5.75d
        [decimal]$rawCommon = $estate/(1d+$riskAdjustment)/$ShareCount
        return [pscustomobject]@{ Id=$Id; Raw=$rawCommon; Value=[math]::Max(0d,$rawCommon); Estate=$estate; Rows=@() }
    }
    $c = $cases[$Id]
    [decimal]$investable = $ReportedShortInvestments
    if ($Version -eq 'Corrected') { $investable = $TimeDeposits + $AvailableForSaleDebt }
    [decimal]$surplusBeforeTransaction = $Cash+$investable-$RequiredOperatingCash
    [decimal]$eligibleNonOperations = $surplusBeforeTransaction + $Archer - $PreferredPaid
    [decimal]$assetsAtStart = $GrossAssets-$surplusBeforeTransaction-$HeldAssets
    [decimal]$otherOperatingAssets = $assetsAtStart-$RequiredOperatingCash-$OpeningPpe-$OpeningIntangible-$Goodwill-$OpeningWcAssets
    [decimal]$otherOperatingLiabilities = $GrossLiabilities-$OpeningDebt-$HeldLiabilities-$OpeningWcLiabilities
    [decimal]$priorWc = $OpeningWcAssets-$OpeningWcLiabilities
    [decimal]$debt = $OpeningDebt
    [decimal]$equity = $OpeningBookEquity-$surplusBeforeTransaction-$Archer
    [decimal]$returnOnNewCapital = [math]::Max($Rate,[decimal]$c.Return)
    [decimal]$investmentDebtShare = [decimal]$c.Loan
    if ($FlatDebt) { $investmentDebtShare=0 }
    [decimal]$termBorrowRate = [decimal]$c.Credit
    [decimal]$factor = 1
    [decimal]$pv = 0
    [decimal]$taxPool = $BeginningTaxPool
    [decimal]$govContractPool = 18
    [decimal[]]$defenseBook = $Funded.Clone()
    [decimal]$ppe = $OpeningPpe
    [decimal]$intang = $OpeningIntangible
    [decimal]$lastCommercial = 44
    $annual = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        [decimal]$n = $c.N[$i]
        [decimal]$w = $c.W[$i]
        if ($year -eq 1) {
            $n = 116d*$TwentySevenDays+$n*$NextYearDays
            $w = 39d*$TwentySevenDays+$w*$NextYearDays
        }
        if ($year -eq 7) {
            $n = [decimal]$c.N[5]*$CycleRetained
            $w = [decimal]$c.W[5]*$CycleRetained
        }
        [decimal]$nSales = $n*[decimal]$c.PN[$i]/1000d
        [decimal]$wSales = $w*[decimal]$c.PW[$i]/1000d
        [decimal]$commercial = $nSales+$wSales
        [decimal]$commercialVariable = $nSales*([decimal]$c.CN[$i]+.0035d)+$wSales*[decimal]$c.CW[$i]
        [decimal[]]$signed = @($c.ProductionAwards[$i],$c.LegacyAwards[$i],$c.NextAwards[$i])
        [decimal]$defense = 0
        [decimal]$defenseVariable = 0
        for ($j=0; $j -lt 3; $j++) {
            if ($year -eq 1) { $signed[$j] = $signed[$j]*$NextYearDays+$StubAwards[$j]*$TwentySevenDays }
            [decimal]$work = $Conversion[$j]*$defenseBook[$j]+$SameYear[$j]*$signed[$j]
            $defenseBook[$j] = $defenseBook[$j]+$signed[$j]-$work
            $defense += $work
            $defenseVariable += $work*$DefenseDirectRates[$j]
        }
        [decimal]$newSustain = $c.SustainAwards[$i]
        [decimal]$govServices = .32d*($govContractPool+$newSustain)
        $govContractPool += $newSustain-$govServices
        [decimal]$cServices = [decimal]$c.Fleet[$i]*[decimal]$c.Hours[$i]*[decimal]$c.ServiceYield[$i]
        if ($year -eq 1) { $cServices=$cServices*$NextYearDays+5.8d*.66d*$TwentySevenDays }
        [decimal]$services = $cServices+$govServices
        [decimal]$sales = $commercial+$defense+$services-.24d-.025d*$year

        [decimal]$capex = $commercial*[decimal]$c.Cap[$i]+.035d*$defense+.029d*$services+.36d
        if ($year -eq 1) { $capex += .25d }
        if ($year -eq 2) { $capex += .10d }
        [decimal]$dep = .084d*$ppe+.007d*$sales
        [decimal]$amortization = [math]::Min(.28d,$intang)
        [decimal]$da = $dep+$amortization
        [decimal]$stockPay = (.0047d+.017d)*$sales
        [decimal]$commercialEbit = $commercial-$commercialVariable-[decimal]$c.Over[$i]-[decimal]$c.Rd[$i]-[decimal]$c.Charges[$i]-.62d*$da-.52d*$stockPay
        [decimal]$defenseEbit = .94d*$defense-$defenseVariable-[decimal]$c.DefenseCharge[$i]-.18d*$da-.23d*$stockPay
        [decimal]$servicesEbit = .954d*$services-[decimal]$c.BgsVariable*$cServices-.766d*$govServices-.12d*$da-.18d*$stockPay-.12d
        [decimal]$ebit = $commercialEbit+$defenseEbit+$servicesEbit-.016d*$sales-.37d-.08d*$da-.07d*$stockPay+.72d

        [decimal]$inventoryBasis = .80d*$commercial+.20d*$lastCommercial
        [decimal]$depositBasis = $commercial
        if ($year -eq 7) {
            $inventoryBasis=.48d*$commercial+.52d*$lastCommercial
            $depositBasis=.55d*$commercial+.45d*$lastCommercial
        }
        [decimal]$receivables=.123d*$sales+.10d*$defense
        [decimal]$inventory=[decimal]$c.Inv[$i]*$inventoryBasis+.28d*$defense+.34d*$services
        [decimal]$advances=[decimal]$c.Adv[$i]*$depositBasis+.79d*$defense+.13d*$services
        [decimal]$payables=.151d*$sales
        [decimal]$accruals=(.262d-.007d*$year)*$sales
        [decimal]$wcAssets=$receivables+$inventory+.029d*$sales
        [decimal]$wcLiabilities=$advances+$payables+$accruals
        [decimal]$working=$wcAssets-$wcLiabilities
        if ($Freeze -and $year -eq 10) {
            $p9=$annual[8]
            $scale=$sales/$p9.Sales
            $ebit=$p9.Ebit*$scale
            $capex=$p9.Capex*$scale
            $da=$p9.DA*$scale
            $dep=$da
            $amortization=0
            $working=$p9.Working*$scale
            $wcLiabilities=$wcAssets-$working
        }
        [decimal]$changeWc=$working-$priorWc
        [decimal]$otherSpend=.45d-.037d*$year
        if ($year -eq 7) { $otherSpend+=.30d }
        [decimal]$invest=$capex-$da+$changeWc+$otherSpend
        [decimal]$interest=$debt*$termBorrowRate
        if ($year -eq 1) { $interest=$debt*.0533d }
        [decimal]$pretax=[math]::Max(0d,$ebit-$interest)
        [decimal]$regularTax=$Statutory*$pretax
        [decimal]$floor=$EarlyCashTaxRate*$sales
        [decimal]$taxAllowance=$pretax*$TaxUseLimit
        if ($Version -ne 'Original') {
            $taxAllowance=[math]::Min($taxAllowance,[math]::Max(0d,$regularTax-$floor))
        }
        [decimal]$credit=[math]::Min($taxPool,$taxAllowance)
        $taxPool-=$credit
        [decimal]$tax=[math]::Max($floor,$regularTax-$credit)
        [decimal]$net=$ebit-$interest-$tax-.00015d*$sales
        if ($year -eq 1) { $net-=$PreferredToPay }
        [decimal]$newDebt=$investmentDebtShare*$invest
        if ($newDebt -gt 0) { $newDebt=[math]::Min($newDebt,[math]::Min(10d,[math]::Max(0d,55.92d-$debt))) }
        if (-not $FlatDebt) {
            [decimal]$sweep=[math]::Min(.18d*[math]::Max(0d,$net-$invest),[math]::Max(0d,$debt-30d))
            $newDebt-=$sweep
        }
        [decimal]$fcfe=$net-$invest+$newDebt
        $debt+=$newDebt
        $equity+=$net-$fcfe
        $ppe+=$capex-$dep
        $intang-=$amortization
        $otherOperatingAssets+=$otherSpend
        [decimal]$balanceAssets=$RequiredOperatingCash+$ppe+$intang+$Goodwill+$wcAssets+$otherOperatingAssets
        [decimal]$balanceOpLiabilities=$wcLiabilities+$otherOperatingLiabilities
        [decimal]$check=$balanceAssets-$balanceOpLiabilities-$debt-$equity
        if ([math]::Abs($check) -gt .000000001d) { throw "Balance error $Id P$year = $check" }
        $factor*=1d+$Rate
        $pv+=$fcfe/$factor
        $annual.Add([pscustomobject]@{
            P=$year; Sales=$sales; Ebit=$ebit; Commercial=$commercial; Defense=$defense; Services=$services; N=$n; W=$w
            Capex=$capex; DA=$da; Working=$working; WCInvest=$changeWc; Reinvestment=$invest; Other=$otherSpend
            Floor=$floor; Tax=$tax; TaxUsed=$credit; TaxRemaining=$taxPool; Interest=$interest; NetIncome=$net
            Debt=$debt; NewDebt=$newDebt; Equity=$equity; Assets=$balanceAssets; Liabilities=$balanceOpLiabilities; CF=$fcfe; PV=$fcfe/$factor
        })
        $priorWc=$working
        $lastCommercial=$commercial
    }
    $last=$annual[9]
    [decimal]$terminalSales=$last.Sales*(1d+$Growth)
    [decimal]$terminalEbit=$last.Ebit*(1d+$Growth)
    [decimal]$nopat=$terminalEbit*(1d-$Statutory)
    [decimal]$termPretax=$terminalEbit-$debt*$termBorrowRate
    [decimal]$termNet=$termPretax*(1d-$Statutory)-.00015d*$terminalSales
    [decimal]$termInvestment=$Growth*$nopat/$returnOnNewCapital
    [decimal]$termNewDebt=$investmentDebtShare*$termInvestment
    [decimal]$termFcfe=$termNet-$termInvestment+$termNewDebt
    [decimal]$pvTerm=$termFcfe/($Rate-$Growth)/$factor
    [decimal]$pvTail=0
    [decimal]$tailPretax=$termPretax
    [decimal]$tailSales=$terminalSales
    [decimal]$tailDiscount=$factor
    for ($i=11;$i -le 19 -and $taxPool -gt 0d -and $tailPretax -gt 0d;$i++) {
        [decimal]$permitted=$TaxUseLimit*$tailPretax
        if ($Version -ne 'Original') {
            $permitted=[math]::Min($permitted,[math]::Max(0d,$Statutory*$tailPretax-$EarlyCashTaxRate*$tailSales))
        }
        [decimal]$credit=[math]::Min($taxPool,$permitted)
        $tailDiscount*=1d+$Rate
        $pvTail+=$credit/$tailDiscount
        $taxPool-=$credit
        $tailPretax*=1d+$Growth
        $tailSales*=1d+$Growth
    }
    [decimal]$unfloored=($pv+$pvTerm+$pvTail+$eligibleNonOperations)/$ShareCount
    [decimal]$bookCapital=$OpeningDebt+$OpeningBookEquity-$surplusBeforeTransaction
    [pscustomobject]@{
        Id=$Id; Raw=$unfloored; Value=[math]::Max(0d,$unfloored); Rows=$annual
        Excess=$eligibleNonOperations; OpenAssets=$assetsAtStart; OpenLiab=$GrossLiabilities-$HeldLiabilities-$OpeningDebt
        BookCapital=$bookCapital; L=$OpeningDebt/$bookCapital; TermEbit=$terminalEbit; TermNopat=$nopat; TermNet=$termNet
        TermNetInvestment=$termInvestment; TermDebt=$termNewDebt; TermCash=$termFcfe; TermPv=$pvTerm; TaxTailPv=$pvTail; PvOwner=$pv
    }
}
[decimal]$rate=$Treasury+$ERP
$out = [ordered]@{}
foreach ($version in @('Original','Tax','Corrected')) {
    $values = foreach ($id in $Weights.Keys) { Get-PathValue $id $rate $version }
    [decimal]$weighted=0
    [decimal]$unroundedWeighted=0
    foreach ($entry in $values) {
        $weighted += $Weights[$entry.Id]*[math]::Round([decimal]$entry.Value,2)
        $unroundedWeighted += $Weights[$entry.Id]*[decimal]$entry.Value
    }
    $out[$version] = [pscustomobject]@{ Cases=@($values); Weighted=$weighted; RawWeighted=$unroundedWeighted }
}
$sensitivities=foreach ($id in $Weights.Keys) {
    $less=Get-PathValue $id ($rate-.01d) $Stage
    $more=Get-PathValue $id ($rate+.01d) $Stage
    $noDebt=Get-PathValue $id $rate $Stage -FlatDebt
    $pre=Get-PathValue $id $rate $Stage -Freeze
    [pscustomobject]@{ Id=$id; Less=$less.Value; More=$more.Value; NoBorrow=$noDebt.Value; Pre=$pre.Value }
}
foreach ($original in $out.Original.Cases) {
    if ([math]::Round([decimal]$original.Value,2) -ne $PriorValues[$original.Id]) { throw "Original value failed to reproduce for $($original.Id)" }
}
if ($Json) {
    [pscustomobject]@{ Stages=$out; Sens=@($sensitivities); Weights=$Weights; Names=$Names } | ConvertTo-Json -Depth 10 -Compress
    return
}
'USD billions; discount rate = {0:P2}; shares = {1}; probability total = {2}' -f $rate,$ShareCount,$weightSum
foreach ($version in $out.Keys) {
    $state=$out[$version]
    '{0}: table weighted {1:F6}, raw {2:F8}' -f $version,$state.Weighted,$state.RawWeighted
    $state.Cases | Select-Object Id,Value,Raw,Excess,L,PvOwner,TermPv,TaxTailPv,TermNetInvestment | Format-Table -AutoSize | Out-String -Width 180
}
$sensitivities | Format-Table -AutoSize | Out-String -Width 160

