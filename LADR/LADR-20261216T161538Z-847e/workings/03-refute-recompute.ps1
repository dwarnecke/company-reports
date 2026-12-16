param(
    [switch]$Schedules,
    [ValidateSet('None','Property','All')][string]$Corrections = 'None'
)
$ErrorActionPreference = 'Stop'

# Re-entered from the SEC cover, statements and debt note. USD millions.
$actual = [ordered]@{
    cash=41.776d; restricted=21.432d; held=2907.960d; conduit=26.847d; securities=2276.280d
    property=658.607d; venture=40.606d; other=71.170d; accrued=60.495d; otherPay=145.690d
    loanRepo=107.508d; secRepo=874.839d; mortgage=374.677d; mortgageFace=373.511d
    revolver=508d; term=275d; notes=2206.414d; notesFace=2220.904d
    declared=31.447d; unsettled=109.981d; common=1463.135d; minority=-2.527d
}
$shares = 125.992003d
$r = .0484d + .0462d
$g = .03d
$dividend = .23d
$probability = [ordered]@{ A=.55d; B=.20d; C=.20d; D=.05d }
$targets = @{ A=@(440d,510d); B=@(530d,680d); C=@(300d,330d) }
$publishedValue = @{ A=.1632d; B=1.3098d; C=0d; D=.2101d }
$propertyCost = .0627d,.0618d,.0609d,.0600d,.0595d,.0590d,.0590d,.0590d,.0590d,.0590d
$filedOccupancy = .80d
$propertyNoinet = 30.1d
$propertyNoiDiversified = 29.0d
$quarterPropertyExpense = 14.748d
$externalTrailingSales = 26.231d
$externalFY25Sales = 66.847d
$growthCaseInitialExternal = @{ A=($externalTrailingSales+$externalFY25Sales)/2d; B=$externalFY25Sales; C=$externalTrailingSales }
$oldInitialExternal = @{A=100d; B=145d; C=60d}
$sepCorporate = $actual.revolver + $actual.term + $actual.notes
$sepEquity = $actual.common + $actual.minority
$L = $sepCorporate / ($sepCorporate + $sepEquity)

# Read only the three raw 10-year input grids and the short-2026 input row.
# Do not load or execute the model or read its results to calculate the audit.
$inputText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$gridText = [regex]::Match($inputText, '(?s)\$Plan = @\{(.*?)\r?\n\}').Groups[1].Value
$planRows = @{}
foreach ($caseId in 'A','B','C') {
    $block = [regex]::Match($gridText, "(?s)\b$caseId = @\((.*?)\)").Groups[1].Value
    $planRows[$caseId] = @([regex]::Matches($block,"'([0-9. ]+)'") | ForEach-Object {$_.Groups[1].Value})
    if ($planRows[$caseId].Count -ne 10) { throw "Expected ten driver rows for $caseId" }
}
$stubInputs = [regex]::Match($inputText, "\$" + 'Short2026 = ''([0-9. ]+)''').Groups[1].Value

function Check([decimal]$actualValue,[decimal]$expected,[string]$label) {
    if ([math]::Abs([decimal]($actualValue - $expected)) -gt .000000001d) { throw "$label failed ($actualValue versus $expected)" }
}
Check (100d / (1.10d * 1.10d)) 82.64462809917355371900826446d 'Known present value'
Check ($probability.A+$probability.B+$probability.C+$probability.D) 1d 'Probability sum'
$filedAssets = $actual.cash+$actual.restricted+$actual.held+$actual.conduit+$actual.securities+$actual.property+$actual.venture+$actual.other
$filedDebt = $sepCorporate+$actual.loanRepo+$actual.secRepo+$actual.mortgage
Check $filedAssets 6044.678d 'Filed assets'
Check $filedDebt 4346.438d 'Filed carrying debt'
Check $filedAssets ($filedDebt+$actual.accrued+$actual.otherPay+$actual.declared+$sepEquity) 'Filed equity bridge'

# The December bridge uses the previous part's disclosed judgments.
$cashLoanAllocation = 75d
$securitiesReduction = 30d
$additionalRepo = 48d
$cashRetained = 11d
$startAssets = $filedAssets + $cashLoanAllocation - $securitiesReduction
$startOtherPay = $actual.accrued + $actual.otherPay - $actual.unsettled
$startEquity = $sepEquity + $cashRetained
$startAssetDebt = $actual.loanRepo + $actual.secRepo + $additionalRepo + $actual.mortgage
$startCorporate = $startAssets - $startAssetDebt - $startOtherPay - $startEquity
$open = @{
    loans=$actual.held+$cashLoanAllocation; conduit=$actual.conduit; securities=$actual.securities-$securitiesReduction
    property=$actual.property; cash=$actual.cash; restricted=$actual.restricted; venture=$actual.venture
    loanRepo=$actual.loanRepo; secRepo=$actual.secRepo+$additionalRepo; mortgage=$actual.mortgage
    opLiab=$startOtherPay; opAssets=$actual.other; corporate=$startCorporate; equity=$startEquity
    assets=$startAssets; tied=$startAssetDebt
}

function Convert-Drivers([string]$raw) {
    $n = $raw.Split(' ',[System.StringSplitOptions]::RemoveEmptyEntries)
    if ($n.Count -ne 24) { throw 'Driver row could not be parsed' }
    $d = [decimal[]]$n
    return @{
        target=$d[0]; pay=$d[1]/100d; yield=$d[2]/100d; loss=$d[3]/100d; sec=$d[4]; secYield=$d[5]/100d
        conduit=$d[6]; netArea=$d[7]; otherArea=$d[8]; occupancy=$d[9]; rent=$d[10]; otherCost=$d[11]
        wage=$d[12]; sbc=$d[13]; ga=$d[14]; buy=$d[15]; sell=$d[16]; reo=$d[17]; stress=$d[18]
        corp=$d[19]/100d; pledgeLoan=$d[20]; pledgeSec=$d[21]; pledgeProperty=$d[22]; taxable=$d[23]
    }
}

function Step-Book($previous,$d,[decimal]$years,[decimal]$annualOpeningDebt,[int]$period,[string]$id,[string]$mode,$fade) {
    # At base production, solve for lending activity required by the net carrying balance.
    $loanAverage = ($previous.loans + $d.target) / 2d
    $loanLoss = $loanAverage * $d.loss * $years
    $payoffs = $previous.loans * $d.pay * $years
    $funds = $d.target - $previous.loans + $loanLoss + $payoffs + $d.reo * $years
    $conduitEnd = $previous.conduit * (1d - $years) + ($d.conduit / 6d + 10d) * $years
    $secAverage = ($previous.securities + $d.sec) / 2d
    $cashEnd = $previous.cash + $previous.cash * .025d * $years
    $netRentPerFoot = 15d
    $otherRentPerFoot = 25.5d
    $occupancy = $d.occupancy
    $otherPropertyCost = $d.otherCost
    if ($Corrections -ne 'None') {
        $netGross = $propertyNoinet / (1d-.12d)
        $otherGross = $propertyNoinet + $propertyNoiDiversified + 4d*$quarterPropertyExpense - $netGross
        $netRentPerFoot = $netGross / 2.614829d
        $otherRentPerFoot = $otherGross / (2.530614d*$filedOccupancy)
        $occupancy = $filedOccupancy + ($d.occupancy-.94d)
        $otherPropertyCost = (1d - $propertyNoiDiversified / $otherGross) + ($d.otherCost-.62d)
    }
    $netRent = $d.netArea * $netRentPerFoot * $d.rent * $years
    $otherRent = $d.otherArea * $occupancy * $otherRentPerFoot * $d.rent * $years
    $revenue = ($loanAverage * ($d.yield+.0018d) + ($conduitEnd+$previous.conduit)/2d*.048d + $d.conduit*.018d + $secAverage*$d.secYield + ($previous.cash+$cashEnd)/2d*.038d)*$years + $netRent + $otherRent

    $capex = $previous.property * .0145d * $years
    $da = ($previous.property * .049d + .5d) * $years
    $oldWc = $previous.opAssets - $previous.opLiab
    $targetWc = -.06d * $revenue / $years + $d.stress
    if ($null -ne $fade) {
        $capex = $fade.capexRatio * $revenue
        $da = $fade.daRatio * $revenue
        $targetWc = $fade.wcRatio * $revenue / $years
    }
    $wc = $oldWc * (1d-$years) + $targetWc * $years
    $estate = $previous.property + $capex - $da + ($d.buy - $d.sell + $d.reo) * $years
    $loanRepo = $d.target * $d.pledgeLoan
    $secRepo = $d.sec * $d.pledgeSec
    $mortgage = $estate * $d.pledgeProperty
    $restricted = $previous.restricted + .012d * ($secRepo - $previous.secRepo)
    $opLiab = $previous.opLiab * (1d + .02d * $years)

    $assetInt = ($previous.loanRepo*.0515d + $previous.secRepo*.0435d + $previous.mortgage*$propertyCost[$period-1]) * $years
    $corporateInt = $annualOpeningDebt * $d.corp * $years
    $propertyOperatingCost = $netRent*.12d+$otherRent*$otherPropertyCost
    $operations = ($d.wage+$d.sbc+$d.ga)*$years+$propertyOperatingCost+$funds*.0027d+($loanAverage*.0014d+$d.conduit*.004d+$secAverage*.0008d)*$years
    $credit = $loanLoss + $secAverage * .0007d * $years
    $saleMarkup = .18d
    if ($id -eq 'C' -and $period -in 2,3,4,5) { $saleMarkup = -.07d }
    $pretax = $revenue - $assetInt - $corporateInt - $operations - $da - $credit + $d.sell * $saleMarkup * $years
    if ($null -ne $fade) { $pretax = $revenue * $fade.margin }
    $tax = $d.taxable * .26d * $years
    if ($period -eq 1) { $tax -= .15d * $years }
    $income = $pretax - $tax

    # Separate gross balance sheet and individual cash owner bridge.
    $assets = $d.target+$conduitEnd+$d.sec+$estate+$previous.venture+$cashEnd+$restricted+$wc+$opLiab
    $tied = $loanRepo+$secRepo+$mortgage
    $capEnd = $assets-$opLiab-$tied
    $capStart = $previous.assets-$previous.opLiab-$previous.tied
    $invest = $capEnd-$capStart
    $borrow = $invest*$L
    if ($id -eq 'C') {
        if ($invest -lt 0d) { $borrow = .90d * $invest }
        else { $borrow = [math]::Min($borrow,[math]::Max(0d,.49d*$capEnd-$previous.corporate)) }
    }
    if ($mode -eq 'NoBorrow' -and $borrow -gt 0d) { $borrow = 0d }
    $equity = $capEnd - ($previous.corporate + $borrow)
    $working = $wc - $oldWc
    $otherInvestment = ($d.target-$previous.loans)+($conduitEnd-$previous.conduit)+($d.sec-$previous.securities)+($d.buy-$d.sell+$d.reo)*$years+($cashEnd-$previous.cash)+($restricted-$previous.restricted)-($tied-$previous.tied)
    $ownerCash = $income+$da-$capex-$working-$otherInvestment+$borrow
    Check $ownerCash ($income - ($equity - $previous.equity)) "$id-$period owner cash"
    Check $invest ($capex-$da+$working+$otherInvestment) "$id-$period investment decomposition"
    $state = @{
        assets=$assets; tied=$tied; opAssets=$wc+$opLiab; opLiab=$opLiab; corporate=$previous.corporate+$borrow; equity=$equity
        loans=$d.target; conduit=$conduitEnd; securities=$d.sec; property=$estate; venture=$previous.venture
        loanRepo=$loanRepo; secRepo=$secRepo; mortgage=$mortgage; cash=$cashEnd; restricted=$restricted
    }
    Check $assets ($state.corporate+$equity+$opLiab+$tied) "$id-$period balance sheet"
    return @{
        close=$state; revenue=$revenue; pretax=$pretax; income=$income; capex=$capex; da=$da; working=$working; other=$otherInvestment
        wc=$wc; invest=$invest; borrow=$borrow; owner=$ownerCash; nopat=$income+$corporateInt; funds=$funds; payoffs=$payoffs
        propertyRevenue=$netRent+$otherRent; propertyCost=$propertyOperatingCost; conduitSales=$d.conduit*$years
    }
}

function Value-Case([string]$id,[decimal]$rate,[string]$mode) {
    if ($id -eq 'D') {
        $pool = .70d*($open.loans+$open.conduit)+.87d*$open.securities+.62d*$open.property+.35d*($open.venture+$open.opAssets)+$open.cash+$open.restricted-$dividend*$shares
        $claims = $open.corporate + $actual.notesFace - $actual.notes + $open.loanRepo + $open.secRepo + $actual.mortgageFace + $open.opLiab + 145d
        $denominator = 1d
        foreach ($i in 1..3) { $denominator *= 1d+$rate }
        $equity = ($pool-$claims) / $denominator / $shares
        return @{ value=$dividend/(1d+$rate)+[math]::Max(0d,$equity); unfloored=$dividend/(1d+$rate)+$equity; proceeds=$pool; claims=$claims }
    }
    $slice = 15d/365d
    $short = Convert-Drivers $stubInputs
    if ($Corrections -eq 'All') { $short.conduit = $externalTrailingSales }
    $stub = Step-Book $open $short $slice $open.corporate 1 $id $mode $null
    $previous = $stub.close
    $pvExplicit = 0d
    $discount = 1d
    $freeze = $null
    $rows = foreach ($period in 1..10) {
        $d = Convert-Drivers $planRows[$id][$period-1]
        if ($Corrections -eq 'All') { $d.conduit *= $growthCaseInitialExternal[$id] / $oldInitialExternal[$id] }
        $years = 1d
        $annualInterestDebt = $previous.corporate
        if ($period -eq 1) {
            $d.corp += .001d
            $d.secYield += .0015d
            $years = 1d-$slice
            $annualInterestDebt = $open.corporate
        }
        $part = Step-Book $previous $d $years $annualInterestDebt $period $id $mode $freeze
        $previous = $part.close
        if ($period -eq 1) {
            foreach ($key in 'revenue','pretax','income','capex','da','working','other','invest','borrow','owner','nopat','funds','payoffs','propertyRevenue','propertyCost','conduitSales') { $part[$key] += $stub[$key] }
        }
        if ($mode -eq 'PreFade' -and $period -eq 6) {
            $freeze = @{ margin=$part.pretax/$part.revenue; capexRatio=$part.capex/$part.revenue; daRatio=$part.da/$part.revenue; wcRatio=$part.wc/$part.revenue }
        }
        $discount *= 1d+$rate
        $part.pv = $part.owner/$discount
        $pvExplicit += $part.pv
        $part.period = $period
        $part
    }
    $last = $rows[-1]
    $terminalIncome = (1d+$g)*$last.income
    $terminalNopat = (1d+$g)*$last.nopat
    $terminalInvest = $terminalNopat*$g/$rate
    $terminalBorrow = if ($mode -eq 'NoBorrow') { 0d } else { $terminalInvest*$L }
    $terminalCF = $terminalIncome - $terminalInvest + $terminalBorrow
    $targetPV = $terminalCF/($rate-$g)/$discount
    $unfloored = ($pvExplicit+$targetPV)/$shares
    return @{value=[math]::Max(0d,$unfloored); unfloored=$unfloored; explicitPV=$pvExplicit; terminalPV=$targetPV; terminalNI=$terminalIncome; nopat=$terminalNopat; investment=$terminalInvest; borrowing=$terminalBorrow; terminalCF=$terminalCF; rows=$rows; stub=$stub}
}

$base = @{}
$weighted = 0d
Write-Output ('r={0:P2}; L={1:P8}; opening assets={2:0.000}; corporate debt={3:0.000}; equity={4:0.000}' -f $r,$L,$startAssets,$startCorporate,$startEquity)
foreach ($id in 'A','B','C','D') {
    $case = Value-Case $id $r 'Base'
    $base[$id] = $case
    $weighted += $probability[$id]*$case.value
    if ($Corrections -eq 'None' -and ([math]::Round($case.value,4)) -ne $publishedValue[$id]) { throw "$id audit did not match four-place published value" }
    Write-Output ('{0}: modeled {1:0.0000} vs independently calculated {2:0.000000}; unfloored {3:0.000000}' -f $id,$publishedValue[$id],$case.value,$case.unfloored)
    if ($id -eq 'D') {
        Write-Output ('D: proceeds {0:0.000}; claims {1:0.000}' -f $case.proceeds,$case.claims)
    } else {
        Write-Output ('{0}: P1/P2 revenue {1:0.000}/{2:0.000} and NI {3:0.000}/{4:0.000}; P5/P10 deltas versus size {5:P2}/{6:P2}' -f $id,$case.rows[0].revenue,$case.rows[1].revenue,$case.rows[0].income,$case.rows[1].income,($case.rows[4].revenue/$targets[$id][0]-1d),($case.rows[9].revenue/$targets[$id][1]-1d))
        Write-Output ('{0}: terminal NOPAT {1:0.000}; investment {2:0.000}; owner cash {3:0.000}; explicit PV {4:0.000}; terminal PV {5:0.000}' -f $id,$case.nopat,$case.investment,$case.terminalCF,$case.explicitPV,$case.terminalPV)
        if ($Schedules) {
            foreach ($row in $case.rows) {
                Write-Output ('| {0} | {1} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} | {7:0.00} | {8:0.00} | {9:0.00} | {10:0.00} | {11:0.00} | {12:0.00} | {13:0.00} | {14:0.00} | {15:0.00} | {16:0.00} | {17:0.00} |' -f $id,$row.period,$row.conduitSales,$row.propertyRevenue,$row.propertyCost,$row.revenue,$row.income,$row.capex,$row.da,$row.working,$row.other,$row.borrow,$row.owner,$row.pv,$row.close.assets,($row.close.tied+$row.close.opLiab+$row.close.corporate),$row.close.equity,$row.close.conduit)
            }
        }
    }
    $down = Value-Case $id ($r-.01d) 'Base'
    $up = Value-Case $id ($r+.01d) 'Base'
    $unlevered = Value-Case $id $r 'NoBorrow'
    $freeze = Value-Case $id $r 'PreFade'
    Write-Output ('{0} sensitivities: {1:0.0000}, {2:0.0000}, {3:0.0000}, {4:0.0000}' -f $id,$down.value,$up.value,$unlevered.value,$freeze.value)
}
Write-Output ('Weighted full-precision value {0:0.000000}' -f $weighted)
Write-Output ('A P8 copying check: owner cash {0:0.000}; PV {1:0.000}' -f $base.A.rows[7].owner,$base.A.rows[7].pv)
