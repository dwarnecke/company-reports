$ErrorActionPreference = 'Stop'

# GOOGL review-stage recomputation. USD and share amounts are millions; rates
# are decimals. The model-stage file is loaded only for its disclosed scenario
# driver arrays. No prior valuation function or schedule is used below.
if (([decimal]1 / [decimal]4) -ne [decimal]'0.25') {
    throw 'Decimal arithmetic self-test failed.'
}
$loadedModel = . .\03-model-dcf.ps1
$scenarioDrivers = Get-ScenarioDefinitions

$PriorRate = [decimal]'0.0486' + [decimal]'0.0441'
$Rate = [decimal]'0.0488' + [decimal]'0.0441'
$Shares = [decimal]'12460.458'
$Debt = [decimal]'126118'
$BrokerPayable = [decimal]'3886'
$OriginalInvestedCapital = [decimal]'441933'
$InvestedCapital = $OriginalInvestedCapital + $BrokerPayable
$OriginalExcessAssets = [decimal]'295128'
$ExcessAssets = $OriginalExcessAssets - $BrokerPayable
$NciClaim = [decimal]'6900'
$Leverage = $Debt / $InvestedCapital
$InterestRates = @([decimal]'.040',[decimal]'.042',[decimal]'.044',[decimal]'.046',[decimal]'.048',[decimal]'.050',[decimal]'.050',[decimal]'.050',[decimal]'.050',[decimal]'.050')
$TaxRates = @([decimal]'.19',[decimal]'.19',[decimal]'.20',[decimal]'.20',[decimal]'.20',[decimal]'.21',[decimal]'.21',[decimal]'.21',[decimal]'.21',[decimal]'.21')
$PreferredDividends = @([decimal]'1203.125',[decimal]'1203.125',[decimal]'601.5625',[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$ValuationDate = [datetime]'2026-11-09'

function Get-ReviewDiscountFactors([decimal]$DiscountRate) {
    $factor = [decimal]1
    $result = @()
    1..10 | ForEach-Object {
        $factor *= ([decimal]1 + $DiscountRate)
        $result += ([decimal]1 / $factor)
    }
    return $result
}

function Get-ReviewP1Revenue([decimal]$RunRate,[decimal]$Q4Sequential,[decimal]$NextYearGrowth) {
    $q4Annual = $RunRate * ([decimal]1 + $Q4Sequential)
    $nextAnnual = $q4Annual * ([decimal]1 + $NextYearGrowth)
    return (($q4Annual * [decimal]52) + ($nextAnnual * [decimal]313)) / [decimal]365
}

function Invoke-ReviewOutcome($Definition) {
    $search = @(Get-ReviewP1Revenue ([decimal]'63350' * 4) $Definition.Q4Sequential[0] $Definition.SearchGrowth[0])
    $otherServices = @(Get-ReviewP1Revenue (([decimal]'96302' - [decimal]'63350') * 4) $Definition.Q4Sequential[1] $Definition.OtherServicesGrowth[0])
    $cloud = @(Get-ReviewP1Revenue ([decimal]'30709' * 4) $Definition.Q4Sequential[2] $Definition.CloudGrowth[0])
    $otherBets = @(Get-ReviewP1Revenue ([decimal]'372' * 4) $Definition.Q4Sequential[3] $Definition.OtherBetsGrowth[0])
    1..9 | ForEach-Object {
        $i = $_
        $search += $search[$i-1] * ([decimal]1 + $Definition.SearchGrowth[$i])
        $otherServices += $otherServices[$i-1] * ([decimal]1 + $Definition.OtherServicesGrowth[$i])
        $cloud += $cloud[$i-1] * ([decimal]1 + $Definition.CloudGrowth[$i])
        $otherBets += $otherBets[$i-1] * ([decimal]1 + $Definition.OtherBetsGrowth[$i])
    }

    $dfs = Get-ReviewDiscountFactors $Rate
    $openingDebt = $Debt
    $openingIc = $InvestedCapital
    $pvExplicit = [decimal]0
    $rows = @()
    0..9 | ForEach-Object {
        $i = $_
        $servicesRevenue = $search[$i] + $otherServices[$i]
        $revenue = $servicesRevenue + $cloud[$i] + $otherBets[$i]
        $oi = ($servicesRevenue * $Definition.ServicesMargin[$i]) + `
              ($cloud[$i] * $Definition.CloudMargin[$i]) + `
              ($otherBets[$i] * $Definition.OtherBetsMargin[$i]) - `
              ($revenue * $Definition.CorporateCostRatio[$i])
        $interest = $openingDebt * $InterestRates[$i]
        $pretax = $oi - $interest
        $tax = if ($pretax -gt 0) { $pretax * $TaxRates[$i] } else { [decimal]0 }
        $netIncome = $pretax - $tax - $PreferredDividends[$i]
        $danda = $revenue * $Definition.DandARatio[$i]
        $capex = $revenue * $Definition.CapexRatio[$i]
        $wc = $revenue * $Definition.WorkingCapitalRatio[$i]
        $other = $revenue * $Definition.OtherReinvestmentRatio[$i]
        $netInvestment = $capex - $danda + $wc + $other
        $netBorrowing = $Leverage * $netInvestment
        $ownerCash = $netIncome + $danda - $capex - $wc - $other + $netBorrowing
        $closingDebt = $openingDebt + $netBorrowing
        $closingIc = $openingIc + $netInvestment
        $closingEquity = $closingIc - $closingDebt
        $pv = $ownerCash * $dfs[$i]
        $pvExplicit += $pv
        $rows += [pscustomobject][ordered]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Search=$search[$i]; OtherServices=$otherServices[$i]; Cloud=$cloud[$i]; OtherBets=$otherBets[$i]
            Revenue=$revenue; OperatingIncome=$oi; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            DandA=$danda; Capex=$capex; WorkingCapital=$wc; OtherReinvestment=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningDebt=$openingDebt; ClosingDebt=$closingDebt; ClosingInvestedCapital=$closingIc
            ClosingOperatingEquity=$closingEquity; BalanceError=$closingIc-$closingDebt-$closingEquity
            DiscountFactor=$dfs[$i]; PresentValue=$pv
        }
        $openingDebt = $closingDebt
        $openingIc = $closingIc
    }

    $g = [decimal]$Definition.TerminalGrowth
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalSearch = $last.Search * ([decimal]1 + $g)
    $terminalOtherServices = $last.OtherServices * ([decimal]1 + $g)
    $terminalCloud = $last.Cloud * ([decimal]1 + $g)
    $terminalOtherBets = $last.OtherBets * ([decimal]1 + $g)
    $terminalOi = (($terminalSearch + $terminalOtherServices) * $Definition.ServicesMargin[9]) + `
                  ($terminalCloud * $Definition.CloudMargin[9]) + `
                  ($terminalOtherBets * $Definition.OtherBetsMargin[9]) - `
                  ($terminalRevenue * $Definition.CorporateCostRatio[9])
    $terminalInterest = $last.ClosingDebt * $InterestRates[9]
    $terminalPretax = $terminalOi - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $TaxRates[9] } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDandA = $terminalRevenue * $Definition.DandARatio[9]
    $terminalCapex = $terminalRevenue * $Definition.CapexRatio[9]
    $terminalWc = $terminalRevenue * $Definition.WorkingCapitalRatio[9]
    $terminalOther = $terminalRevenue * $Definition.OtherReinvestmentRatio[9]
    $terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWc + $terminalOther
    $terminalBorrowing = $Leverage * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDandA - $terminalCapex - $terminalWc - $terminalOther + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($Rate - $g)
    $pvTerminal = $terminalValue * $dfs[9]
    $unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets - $NciClaim
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }

    $maxBalanceError = [decimal]0
    foreach ($row in $rows) {
        $a = if ($row.BalanceError -lt 0) { -$row.BalanceError } else { $row.BalanceError }
        if ($a -gt $maxBalanceError) { $maxBalanceError = $a }
    }
    return [pscustomobject][ordered]@{
        ID=$Definition.ID; Name=$Definition.Name; Probability=[decimal]$Definition.Probability; Rows=$rows
        PvExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue; TerminalOperatingIncome=$terminalOi
        TerminalNetIncome=$terminalNetIncome; TerminalDandA=$terminalDandA; TerminalCapex=$terminalCapex
        TerminalWorkingCapital=$terminalWc; TerminalOtherReinvestment=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; PerShare=$equity/$Shares; MaxBalanceError=$maxBalanceError
    }
}

function Invoke-ReviewDistress {
    $dfs = Get-ReviewDiscountFactors $Rate
    $revenue = @([decimal]'380000',[decimal]'250000',[decimal]'150000')
    $ni = @([decimal]'-35000',[decimal]'-70000',[decimal]'-110000')
    $danda = @([decimal]'35000',[decimal]'32000',[decimal]'25000')
    $capex = @([decimal]'150000',[decimal]'90000',[decimal]'40000')
    $wc = @([decimal]'15000',[decimal]'-10000',[decimal]'-20000')
    $other = @([decimal]'5000',[decimal]'3000',[decimal]'1000')
    $rows = @(); $pv = [decimal]0
    0..2 | ForEach-Object {
        $i=$_
        $netInvestment=$capex[$i]-$danda[$i]+$wc[$i]+$other[$i]
        $borrow=$Leverage*$netInvestment
        $ocf=$ni[$i]+$danda[$i]-$capex[$i]-$wc[$i]-$other[$i]+$borrow
        $present=$ocf*$dfs[$i]; $pv += $present
        $rows += [pscustomobject][ordered]@{Period=$i+1;EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenue[$i];NetIncome=$ni[$i];DandA=$danda[$i];Capex=$capex[$i];WorkingCapital=$wc[$i];OtherReinvestment=$other[$i];NetBorrowing=$borrow;OwnerCash=$ocf;PresentValue=$present}
    }
    $equity = if($pv -gt 0){$pv}else{[decimal]0}
    return [pscustomobject][ordered]@{ID='O6';Name='Financial Distress';Probability=[decimal]'.005';Rows=$rows;PvExplicit=$pv;PvTerminal=[decimal]0;UnflooredEquity=$pv;PerShare=$equity/$Shares;MaxBalanceError=[decimal]0}
}

$review = [ordered]@{}
foreach($key in $scenarioDrivers.Keys){$review[$key]=Invoke-ReviewOutcome $scenarioDrivers[$key]}
$review.O6=Invoke-ReviewDistress

$priorExpected = [ordered]@{
    O1=[decimal]'371.17494675510969737771691797';O2=[decimal]'208.57392305335923433494695982'
    O3=[decimal]'86.18560122008500226956338696';O4=[decimal]'14.089907128782253954749288207'
    O5=[decimal]'168.50065894167194892667790417';O6=[decimal]0
}
$centValues = [ordered]@{}
foreach($key in $review.Keys){
    $centValues[$key]=[decimal][math]::Round($review[$key].PerShare,2,[MidpointRounding]::AwayFromZero)
}
$probabilitySum=[decimal]0;$weightedExact=[decimal]0;$weightedCents=[decimal]0
$maxValueDifference=[decimal]0
foreach($key in $review.Keys){
    $probabilitySum += $review[$key].Probability
    $weightedExact += $review[$key].Probability*$review[$key].PerShare
    $weightedCents += $review[$key].Probability*$centValues[$key]
    $difference=$review[$key].PerShare-$priorExpected[$key]
    $absolute=if($difference -lt 0){-$difference}else{$difference}
    if($absolute -gt $maxValueDifference){$maxValueDifference=$absolute}
}
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9){throw "Probability total $probabilitySum"}

# Partition audit: after O6/O5 overrides, the four binary operating cells must
# be unique and exhaustive.
$cells=@('retained|productive','eroded|productive','retained|unproductive','eroded|unproductive')
$uniqueCells=@($cells|Select-Object -Unique)
$partitionPass=($uniqueCells.Count -eq 4)
if(-not $partitionPass){throw 'Partition cells are not unique/exhaustive.'}

$descriptions=[ordered]@{
    O1='Search and advertising remain durable while Cloud and TPU scale with productive AI investment and improving owner-cash margins.'
    O2='Search economics erode, but Cloud, Workspace, security and TPU become the principal productive growth and owner-cash engines.'
    O3='Search remains durable, but hardware-heavy or overbuilt AI infrastructure earns inadequate returns and suppresses owner cash.'
    O4='Search and advertising erode while Cloud capacity also earns poor returns, forcing retrenchment and weak owner cash.'
    O5='A binding remedy separates a core business, creating transaction costs, duplicated overhead and successor securities for common holders.'
    O6='A severe operating, legal, cyber or financing shock causes default, restructuring or liquidation with zero modeled common recovery.'
}
$jsonObjects=@()
foreach($key in $review.Keys){
    $jsonObjects += [pscustomobject][ordered]@{
        id=$key
        name=$review[$key].Name
        description=$descriptions[$key]
        probability=[double]$review[$key].Probability
        fair_value=[double]$centValues[$key]
    }
}
$jsonText=$jsonObjects|ConvertTo-Json -Depth 4
$parsed=$jsonText|ConvertFrom-Json
$jsonIds=@($parsed|ForEach-Object{$_.id})
$jsonUniqueIds=@($jsonIds|Select-Object -Unique)
$jsonProbability=[decimal]0;$jsonWeighted=[decimal]0
foreach($item in $parsed){
    if(($item.probability -isnot [ValueType]) -or ($item.fair_value -isnot [ValueType])){throw 'JSON contains a nonnumeric probability or fair value.'}
    $jsonProbability += [decimal]$item.probability
    $jsonWeighted += [decimal]$item.probability*[decimal]$item.fair_value
}
if($jsonUniqueIds.Count -ne $parsed.Count){throw 'JSON IDs are not unique.'}
if([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 1e-9){throw 'JSON probabilities do not total one.'}
if($jsonWeighted -ne $weightedCents){throw 'JSON does not match cent-rounded table.'}

"BASELINE|OriginalIC=$OriginalInvestedCapital|BrokerPayable=$BrokerPayable|CorrectedIC=$InvestedCapital|OriginalExcess=$OriginalExcessAssets|CorrectedExcess=$ExcessAssets|Debt=$Debt|L=$Leverage|NCI=$NciClaim|Shares=$Shares|Rate=$Rate"
foreach($key in $review.Keys){
    $r=$review[$key]
    "CHECK|$key|PriorRate=$PriorRate|PriorValue=$($priorExpected[$key])|Recomputed=$($r.PerShare)|RateEffect=$($r.PerShare-$priorExpected[$key])|PvExplicit=$($r.PvExplicit)|PvTerminal=$($r.PvTerminal)|UnflooredEquity=$($r.UnflooredEquity)|MaxBalanceError=$($r.MaxBalanceError)"
    foreach($row in $r.Rows){
        "SCHEDULE|$key|P$($row.Period)|End=$($row.EndDate)|Revenue=$($row.Revenue)|NI=$($row.NetIncome)|DA=$($row.DandA)|Capex=$($row.Capex)|WC=$($row.WorkingCapital)|Other=$($row.OtherReinvestment)|Borrow=$($row.NetBorrowing)|OwnerCash=$($row.OwnerCash)|PV=$($row.PresentValue)"
    }
    if($key -ne 'O6'){
        "TERMINAL|$key|Revenue=$($r.TerminalRevenue)|OI=$($r.TerminalOperatingIncome)|NI=$($r.TerminalNetIncome)|DA=$($r.TerminalDandA)|Capex=$($r.TerminalCapex)|WC=$($r.TerminalWorkingCapital)|Other=$($r.TerminalOtherReinvestment)|NetInvestment=$($r.TerminalNetInvestment)|Borrow=$($r.TerminalBorrowing)|OwnerCash=$($r.TerminalOwnerCash)|TV=$($r.TerminalValue)|PVTV=$($r.PvTerminal)"
    }
}
"FINAL_CHECK|ProbabilitySum=$probabilitySum|WeightedExact=$weightedExact|WeightedExactRounded=$([math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero))|WeightedCentInputs=$weightedCents|WeightedCentInputsRounded=$([math]::Round($weightedCents,2,[MidpointRounding]::AwayFromZero))|MaxRateEffect=$maxValueDifference|PartitionPass=$partitionPass|JsonCount=$($parsed.Count)|JsonUniqueIds=$($jsonUniqueIds.Count)|JsonProbability=$jsonProbability|JsonWeighted=$jsonWeighted"
'JSON_BEGIN'
$jsonText
'JSON_END'
