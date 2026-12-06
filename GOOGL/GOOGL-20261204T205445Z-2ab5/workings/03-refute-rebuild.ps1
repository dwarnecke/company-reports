param([switch] $Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Source balances, reported as USD billions. The previous output is read only after refiring the model.
$reportedNineMonthsRevenue = [decimal]357.269
$securities = [decimal]56.334 + [decimal]118.845
$septDebt = [decimal]125.102 + [decimal]1.016 + [decimal]3.705
$canadaFace = [decimal]6
$euroFace = [decimal]6
$eurUsd = [decimal]1.0801
$eurCad = [decimal]1.5412
$taxPayableCurrent = [decimal]1.703
$cloudBacklog = [decimal]560.8
$twoYearRecognition = [decimal]0.55
$firstPeriodShare = [decimal]0.25
$secondPeriodCloudQuarterShare = [decimal]0.29

# Supplemental corrections are applied cumulatively and can be rerun independently.
$stages = [ordered]@{
    Original = @{ Tax = [decimal]0; SubsidiaryCash = [decimal]0; ExactFx = $false; Hedge = [decimal]0; InvestmentCash = [decimal]0; InvestmentAsset = [decimal]0; RemovedReserve = [decimal]0 }
    F1 = @{ Tax = $taxPayableCurrent; SubsidiaryCash = [decimal]0; ExactFx = $false; Hedge = [decimal]0; InvestmentCash = [decimal]0; InvestmentAsset = [decimal]0; RemovedReserve = [decimal]0 }
    F2 = @{ Tax = $taxPayableCurrent; SubsidiaryCash = [decimal]5; ExactFx = $false; Hedge = [decimal]0; InvestmentCash = [decimal]0; InvestmentAsset = [decimal]0; RemovedReserve = [decimal]0 }
    F3 = @{ Tax = $taxPayableCurrent; SubsidiaryCash = [decimal]5; ExactFx = $true; Hedge = [decimal]0.120; InvestmentCash = [decimal]0; InvestmentAsset = [decimal]0; RemovedReserve = [decimal]0 }
    F4 = @{ Tax = $taxPayableCurrent; SubsidiaryCash = [decimal]5; ExactFx = $true; Hedge = [decimal]0.120; InvestmentCash = [decimal]10; InvestmentAsset = [decimal]10; RemovedReserve = [decimal]4 }
    F5 = @{ Tax = $taxPayableCurrent; SubsidiaryCash = [decimal]5; ExactFx = $true; Hedge = [decimal]0.120; InvestmentCash = [decimal]10; InvestmentAsset = [decimal]10; RemovedReserve = [decimal]4; Fractional = $true }
    F6 = @{ Tax = $taxPayableCurrent; SubsidiaryCash = [decimal]5; ExactFx = $true; Hedge = [decimal]0.120; InvestmentCash = [decimal]10; InvestmentAsset = [decimal]10; RemovedReserve = [decimal]4; Fractional = $true; UseBacklog = $true }
}

function Sum($Items) {
    [decimal] $total = 0
    foreach ($item in $Items) { $total += $item }
    $total
}

function Blend([decimal] $first, [decimal] $last, [decimal] $fraction) {
    $first * (1-$fraction) + $last * $fraction
}

function Phase([int] $elapsed, [int] $duration, [bool] $useDecimal) {
    [decimal] $weight = [decimal]$elapsed/$duration
    if ($weight -gt 1) { $weight = 1 }
    if ($useDecimal) { return $weight }
    # The published script selected the integer Math.Min overload.
    [decimal][int]$weight
}

function Denominator([decimal] $discount, [int] $years) {
    [decimal] $d = 1
    for ($n = 0; $n -lt $years; $n++) { $d *= 1+$discount }
    $d
}

if ((Denominator .10 2) -ne [decimal]1.21) { throw 'Two-year discount-factor identity failed.' }
if ((Sum @($paths.Values | ForEach-Object { $_.P })) -ne 1) { throw 'Probability sum differs from one.' }
if ($reportedNineMonthsRevenue - (Sum $q4SourcedRevenueYtd) -ne [decimal]0.120) { throw 'Revenue hedge reconciliation failed.' }

function Opening-Accounts($Correction) {
    $cashBridge = ([decimal]44 - ([decimal]200-[decimal]131.953) - [decimal]5.5 - [decimal]0.75) * $preValStub + [decimal]10.6 - [decimal]0.30
    $portfolio = [decimal]90.384 - [decimal]75.2
    $portfolio += ([decimal]75.2 * [decimal]0.85 + [decimal]135.230 - [decimal]27.833 + $Correction.InvestmentAsset) * $drivers.PortfolioRecovery
    $excluded = [decimal]13.807 + [decimal]12.219 + [decimal]3.886 + [decimal]21.398 + [decimal]6.9 + [decimal]8 + $Correction.Tax
    $excess = $securities + $cashBridge - [decimal]25 + $portfolio + [decimal]4 - $excluded - $Correction.InvestmentCash + $Correction.RemovedReserve

    $remainingAccrued = [decimal]74.317 - [decimal]13.807 - [decimal]21.398 - [decimal]3.886 - [decimal]1.703 - [decimal]1.016 - [decimal]3.693 - [decimal]1.053
    $assetsWorking = [decimal]72.784 + [decimal]13.308 + [decimal]23.475 - [decimal]7.1
    $liabilitiesWorking = [decimal]21.975 + [decimal]17.729 + [decimal]11.051 + $remainingAccrued + [decimal]12.6
    $wc = $assetsWorking - $liabilitiesWorking
    $fixed = [decimal]58.117 + [decimal]31.925 + [decimal]1.458 - ([decimal]9.293 - [decimal]2.652 - [decimal]3.171)
    $leaseNet = [decimal]20.273 - [decimal]20.508
    $septemberCapital = 25 + $wc + [decimal]372.827 + [decimal]8.817 + $fixed + $leaseNet
    $newNotes = $novNotePrincipal
    if ($Correction.ExactFx) { $newNotes = $euroFace*$eurUsd + $canadaFace*$eurUsd/$eurCad }
    $debt = $septDebt + $newNotes + [decimal]5 + ([decimal]3-[decimal]0.75)*$preValStub
    $server = ([decimal]372.827-[decimal]145.270)*[decimal]0.60 + ([decimal]42-[decimal]8.4)*$preValStub
    $site = ([decimal]372.827-[decimal]145.270)*[decimal]0.40 + ([decimal]18-[decimal]1.6)*$preValStub
    $cip = [decimal]145.270+([decimal]200-[decimal]131.953+[decimal]3-60)*$preValStub
    $intangible = [decimal]8.817-[decimal]0.37*$preValStub
    $wc += 7*$preValStub
    $cash = 25+$Correction.SubsidiaryCash
    $ic = $wc+$cash+$server+$site+$cip+$intangible+$fixed+$leaseNet
    @{
        Debt=$debt; Surplus=$excess; L=$septDebt/$septemberCapital; IC=$septemberCapital
        Equity=$ic-$debt; WC=$wc; Cash=$cash; Equipment=$server; Site=$site; CIP=$cip
        Intangible=$intangible; Fixed=$fixed; LeaseNet=$leaseNet; LeaseAssets=[decimal]20.273; Bridge=$cashBridge
        Sales=(Sum $q4SourcedRevenueYtd)+(Sum $q4Revenue)+$Correction.Hedge
    }
}

function Segment-Revenue($Branch,[int] $Year,$Prior,[bool] $useDecimal) {
    $x = @{}
    if ($Year -le 10) {
        if ($Year -le 5) {
            $start = $p1Drivers; $finish = $p5Drivers
            $branchStart = $Branch.Y1; $branchFinish = $Branch.Y5
            $fraction = $earlyProgress[$Year-1]
        } else {
            $start = $p5Drivers; $finish = $p10Drivers
            $branchStart = $Branch.Y5; $branchFinish = $Branch.Y10
            $fraction = $laterProgress[$Year-5]
        }
        foreach ($category in $keys) {
            $left = $start[$category]
            $right = $finish[$category]
            if ($branchStart -and $branchStart[$category]) { $left = $branchStart[$category] }
            if ($branchFinish -and $branchFinish[$category]) { $right = $branchFinish[$category] }
            $x[$category] = @(
                for ($index=0; $index -lt $left.Length; $index++) {
                    Blend $left[$index] $right[$index] $fraction
                }
            )
        }
        [decimal] $volumeCycle = 1
        [decimal] $yieldCycle = 1
        if ($Year -eq 3) { $volumeCycle = [decimal]0.99; $yieldCycle = [decimal]0.9848484848484848484848484848 }
        if ($Year -eq 4) { $yieldCycle = [decimal]0.995 }
        $s = $x.Search
        $y = $x.YouTube
        $n = $x.Network
        $p = $x.Plans
        $c = $x.Cloud
        $o = $x.Other
        $scale = Phase $Year 10 $useDecimal
        $raw = @{
            Sessions = $s[0]*$volumeCycle*(Blend 1 $drivers.SearchSessions $scale)
            Capacity = $c[0]
            Trips = $o[0]
            Search = 1000*$s[0]*$s[1]*$s[2]*$volumeCycle*$yieldCycle*(Blend 1 $drivers.SearchSessions $scale)*(Blend 1 $drivers.SearchYield $scale)
            Video = $y[0]*$y[1]*$y[2]*$volumeCycle*$yieldCycle
            Network = $n[0]*$n[1]*$volumeCycle*$yieldCycle
            Plans = $p[0]*$p[1]*[decimal]0.012
            Play = $p[2]*$p[3]
            Device = $p[4]*$p[5]
            Hosted = [decimal]8.76*$c[0]*$c[1]*$c[2]*(Blend 1 $drivers.CloudYield $scale)*(Blend 1 $drivers.CloudUtilization $scale)
            Seats = $c[3]*$c[4]*[decimal]0.012
            Systems = $c[5]*$c[6]
            Bets = $o[0]*$o[1]/1000+$o[2]
        }
        if ($Year -eq 1) {
            $groups = @('Search','Video','Network','Plans Play Device','Hosted Seats Systems','Bets')
            $seasonality = [decimal[]] @(0.276,0.281,0.265,0.287,0.29,0.25)
            $stub = 1-$preValStub
            $fy27 = [decimal]0
            for ($j=0; $j -lt $groups.Count; $j++) {
                $members = $groups[$j] -split ' '
                $fiscal = Sum @($members | ForEach-Object { $raw[$_] })
                $fy27 += $fiscal
                $inPeriod = $fiscal*(1-$stub*$seasonality[$j])+$stub*$q4Revenue[$j]
                foreach ($member in $members) { $raw[$member] *= $inPeriod/$fiscal }
            }
            $raw.FY27 = $fy27
        }
        return $raw
    }
    $ads = $adBeyond10[$Year-11]
    $hostCost = $cloudBeyond10[$Year-11]
    @{
        Search=$Prior.Search*(1+$ads); Sessions=$Prior.Sessions*(1+(Blend $ads .025 .5))
        Video=$Prior.Video*(1+$ads); Network=$Prior.Network*[decimal]1.02
        Plans=$Prior.Plans*(1+$ads); Play=$Prior.Play*(1+$ads); Device=$Prior.Device*(1+$ads)
        Hosted=$Prior.Hosted*(1+$hostCost); Seats=$Prior.Seats*(1+(Blend $hostCost $ads .65))
        Systems=$Prior.Systems*(1+(Blend $hostCost $ads .35)); Capacity=$Prior.Capacity*(1+[decimal]0.88*$hostCost)
        Bets=$Prior.Bets*(1+$ads); Trips=$Prior.Trips*(1+$ads)
    }
}

function Rebuild($Id,$Correction,[decimal] $Discount,[string] $Mode = 'Base') {
    $p = $paths[$Id]
    if ($Id -eq 'F') {
        $raw = ([decimal]285-[decimal]380)/$shares/(Denominator $Discount 4)
        return [pscustomobject]@{Id=$Id;Name=$p.Name;P=$p.P;Value=[decimal]0;Unfloored=$raw;Schedule=@()}
    }
    $o = Opening-Accounts $Correction
    $closing = $o
    $rate = $treasuryYield + $equityPremium
    $return = $rate+$drivers.ReturnSpread*$p.RMult
    $g = $drivers.G
    if ($Mode -eq 'NoBorrow') { $l = [decimal]0 } else { $l = $o.L }
    $forecast = [System.Collections.Generic.List[object]]::new()
    $prev = $null
    $anchor = $null
    $useDecimal = [bool]$Correction.Fractional
    [decimal] $backlogAdjustment = 0
    [decimal] $reportedWindowCloud = 0
    if ($Correction.UseBacklog) {
        $first = Segment-Revenue $p 1 $null $useDecimal
        $second = Segment-Revenue $p 2 $first $useDecimal
        $secondPeriodShare = 1-$firstPeriodShare
        $partThroughSeptember = 1-$preValStub*$secondPeriodCloudQuarterShare
        $reportedWindowCloud = $first.Hosted+$first.Seats+$first.Systems+$partThroughSeptember*($second.Hosted+$second.Seats+$second.Systems)+$preValStub*$q4Revenue[4]
        $shortfall = $cloudBacklog*$twoYearRecognition-$reportedWindowCloud
        if ($shortfall -gt 0) {
            $backlogAdjustment = $shortfall/($firstPeriodShare+$partThroughSeptember*$secondPeriodShare)
        }
    }
    for ($year=1; $year -le $p.N; $year++) {
        $a = Segment-Revenue $p $year $prev $useDecimal
        $hostedAdjustment = [decimal]0
        if ($backlogAdjustment -gt 0 -and $year -le 4) {
            if ($year -eq 1) {
                $hostedAdjustment = $backlogAdjustment*$firstPeriodShare
                $a.FY27 += $hostedAdjustment
            } else {
                $hostedAdjustment = $backlogAdjustment*(1-$firstPeriodShare)*(5-$year)/3
            }
            $a.Capacity *= 1+$hostedAdjustment/$a.Hosted
            $a.Hosted += $hostedAdjustment
        }
        $services = $a.Search+$a.Video+$a.Network+$a.Plans+$a.Play+$a.Device
        $cloud = $a.Hosted+$a.Seats+$a.Systems
        $sales = $services+$cloud+$a.Bets
        $m = Phase ($year-1) 9 $useDecimal
        $taxShare = Phase ($year-1) 4 $useDecimal
        $tax = $drivers.Tax-[decimal]0.035*(1-$taxShare)
        $searchTac = $a.Search*($drivers.SearchTAC+$p.TACAdj*$m)
        $networkTac = $a.Network*[decimal]0.68
        $searchRate = $p.SearchSupport*$m+(Blend .235 .219 $m)
        $searchServing = $a.Sessions*(Blend 3.4 3.9 $m)
        $servicesExpense = $searchTac+$networkTac+$a.Search*$searchRate+$searchServing+$a.Video*[decimal]0.67+$a.Network*[decimal]0.12
        $servicesExpense += $a.Plans*[decimal]0.54+$a.Play*[decimal]0.25+$a.Device*[decimal]0.84
        $cloudExpense = $a.Capacity*($drivers.CloudCost+$p.CloudAdj*$m) + $a.Hosted*(Blend .410 .380 $m) + $a.Seats*[decimal]0.46+$a.Systems*[decimal]0.79
        $betExpense = $a.Trips*(Blend 22 12.5 $m)/1000+(Blend 8.3 7.2 $m)
        $centralExpense = 9 + $sales*$drivers.SharedAI*(1-[decimal]0.15*$m)
        $ebitda = $sales-$servicesExpense-$cloudExpense-$betExpense-$centralExpense

        $minCash = $sales*$operatingCashShare
        if ($minCash -lt 25) { $minCash = [decimal]25 }
        $receivable = $sales*(Blend 55 $drivers.ARDays $m)/365
        $inv = [decimal]0.16*$a.Device+[decimal]0.29*$a.Systems+[decimal]0.04*$cloud
        if ($year -le 3) { $inv += 2*(4-$year) }
        $prepaid = $sales*[decimal]0.034
        $payable = $sales*[decimal]0.048
        $accrued = $sales*[decimal]0.116
        $def = $a.Hosted*(Blend .079 .064 $m)+($a.Seats+$a.Plans)*[decimal]0.075
        $wc = $receivable+$inv+$prepaid-$payable-$accrued-$def
        $license = $sales*[decimal]0.0025
        if ($year -eq 1) { $license = $period1FY27IntangibleSpend + ([decimal]0.45-$period1FY27IntangibleSpend/4)*(1-$preValStub) }
        $loss = [decimal]0
        if ($Id -eq 'E' -and $year -eq 4) { $loss = [decimal]15 }

        $eqOpening = $closing.Equipment
        $siteOpening = $closing.Site
        $cipOpening = $closing.CIP
        $intangOpening = $closing.Intangible
        $amortization = $intangOpening*[decimal]0.135+$license*[decimal]0.075
        $depIntercept = ($eqOpening+[decimal]0.36*[decimal]0.46*$cipOpening)*$drivers.ServerDecay
        $depIntercept += ($siteOpening+[decimal]0.36*[decimal]0.22*$cipOpening)*[decimal]0.058+$amortization
        $depSlope = [decimal]0.36*([decimal]0.53*$drivers.ServerDecay+[decimal]0.13*[decimal]0.058)
        $frozen = $Mode -eq 'PreFade' -and $year -gt $p.Fade

        if ($year -le $p.Fade) {
            $capex = $p.Early[$year-1]
            $earlyFraction = Phase ($year-1) 5 $useDecimal
            $capex += ($drivers.EarlyCapex-246)*(1-$earlyFraction)
            if ($year -eq 1) {
                $capex = $capex+$period1FY27FinanceAdditions+($q4CapexAdditions-$capex*[decimal]0.26-$period1FY27FinanceAdditions/4)*(1-$preValStub)
            }
        } elseif ($frozen) {
            $capex = $anchor.Capex*$sales
        } else {
            # Exact solution to capex's fixed point with the current cohort's first-year depreciation.
            $t = ($year-$p.Fade)/[decimal]($p.N-$p.Fade)
            $w = $g/$return*(1-$tax)
            $funds = ($wc+$minCash)*$g/(1+$g)
            $targetConst = (1-$w)*$depIntercept + $w*$ebitda - $funds - $license
            $floor = (1-$t)*$anchor.Capex*$sales
            $capex = ($floor+$t*$targetConst)/(1-$t*(1-$w)*$depSlope)
            if ($capex -lt $floor) { $capex = $floor }
        }

        $equipStarts = $cipOpening*[decimal]0.46+$capex*[decimal]0.53
        $siteStarts = $cipOpening*[decimal]0.22+$capex*[decimal]0.13
        $eqDep = ($eqOpening+[decimal]0.36*$equipStarts)*$drivers.ServerDecay
        $siteDep = ($siteOpening+[decimal]0.36*$siteStarts)*[decimal]0.058
        $da = $eqDep+$siteDep+$amortization
        $ebit = $ebitda-$da
        $equipEnd = $eqOpening+$equipStarts-$eqDep-$loss
        if ($frozen) {
            $equipEnd += $da-$anchor.DA*$sales
            $inv += $anchor.WC*$sales-$wc
            $wc = $anchor.WC*$sales
            $da = $anchor.DA*$sales
            $ebit = $anchor.Margin*$sales
        }
        $siteEnd = $siteOpening+$siteStarts-$siteDep
        $cipEnd = $cipOpening+$capex-$equipStarts-$siteStarts
        $intangEnd = $intangOpening+$license-$amortization
        $cloudMix = $cloud/$sales/[decimal]0.55
        if ($cloudMix -gt 1) { $cloudMix = [decimal]1 }
        $cloudDaShare = Blend 0.53 0.59 $cloudMix
        if ($Id -eq 'E') { $cloudDaShare -= [decimal]0.13*$m }
        $servicesEbit = $services-$servicesExpense-$da*([decimal]0.905-$cloudDaShare)
        $cloudEbit = $cloud-$cloudExpense-$da*$cloudDaShare
        $betsEbit = $a.Bets-$betExpense-$da*[decimal]0.02
        $unallocated = $ebit-$servicesEbit-$cloudEbit-$betsEbit
        $interest = $closing.Debt*($drivers.DebtRate+$m*$p.Premium)
        $preferred = [decimal]0
        if ($year -le 2) { $preferred = $prefFace*$preferredCoupon }
        if ($year -eq 3) { $preferred = $prefFace*$preferredCoupon*$prefPeriod3Fraction }
        $taxCash = ($ebit-$interest)*$tax
        $ni = $ebit-$interest-$taxCash-$preferred
        $opCashChange = $wc+$minCash-$closing.WC-$closing.Cash
        $reinvestment = $capex+$opCashChange+$license-$da
        $borrowing = $reinvestment*$l
        $owner = $ni+$borrowing-$reinvestment
        $equity = $closing.Equity+$ni-$owner-$loss
        $debt = $closing.Debt+$borrowing
        $priorSales = $closing.Sales
        $leaseAssets = $closing.LeaseAssets*(1+$sales/$priorSales)/2
        $leaseLiability = $leaseAssets-$o.LeaseNet
        $grossAssets = $minCash+$receivable+$inv+$prepaid+$equipEnd+$siteEnd+$cipEnd+$intangEnd+$o.Fixed+$leaseAssets
        $opLiabs = $payable+$accrued+$def+$leaseLiability
        $netAssets = $grossAssets-$opLiabs
        $gap = $netAssets-$debt-$equity
        if ([Math]::Abs($gap) -gt [decimal]0.00000001) { throw "Unbalanced $Id period $year by $gap" }
        $row = [pscustomobject]@{
            ID=$Id; P=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Search=$a.Search; YouTube=$a.Video; Network=$a.Network; PlansDevices=($a.Plans+$a.Play+$a.Device)
            Cloud=$cloud; Hosted=$a.Hosted; Seats=$a.Seats; TPU=$a.Systems; Bets=$a.Bets; Revenue=$sales; Growth=$sales/$priorSales-1
            BacklogHostedAdjustment=$hostedAdjustment; CloudCapacity=$a.Capacity
            ServicesEBIT=$servicesEbit; CloudEBIT=$cloudEbit; BetsEBIT=$betsEbit; UnallocatedEBIT=$unallocated
            TAC=$searchTac+$networkTac; SearchServing=$searchServing; ServicesExpense=$servicesExpense
            CloudExpense=$cloudExpense; BetsExpense=$betExpense; SharedExpense=$centralExpense; SBCIncluded=$sales*(Blend 0.064 0.046 $m)
            EBIT=$ebit; Margin=$ebit/$sales; NOPAT=$ebit*(1-$tax); Interest=$interest; Taxes=$taxCash; Preferred=$preferred
            NetIncome=$ni; DA=$da; Capex=$capex; Other=$license; WC=$wc; Cash=$minCash; WCInvestment=$opCashChange
            NetInvestment=$reinvestment; Borrowing=$borrowing; OwnerCF=$owner; PV=$owner/(Denominator $Discount $year)
            AR=$receivable; Inventory=$inv; Prepaids=$prepaid; Payables=$payable; Accruals=$accrued; DeferredRevenue=$def
            Equipment=$equipEnd; Site=$siteEnd; CIP=$cipEnd; Intangible=$intangEnd
            LeaseAssets=$leaseAssets; LeaseLiabilities=$leaseLiability; FixedOther=$o.Fixed
            OperatingAssets=$grossAssets; OperatingLiabilities=$opLiabs; NetOperatingAssets=$netAssets; Debt=$debt; Equity=$equity; Gap=$gap; FY27=$a.FY27
        }
        $forecast.Add($row)
        if ($year -eq $p.Fade) {
            $anchor = @{ Capex=$capex/$sales; DA=$da/$sales; Margin=$ebit/$sales; WC=$wc/$sales; Cash=$minCash/$sales }
        }
        $closing = @{
            Equipment=$equipEnd; Site=$siteEnd; CIP=$cipEnd; Intangible=$intangEnd; WC=$wc; Cash=$minCash
            Debt=$debt; Equity=$equity; Sales=$sales; LeaseAssets=$leaseAssets
        }
        $prev = $a
    }
    $last = $forecast[$forecast.Count-1]
    $termSales = $last.Revenue*(1+$g)
    $termNOPAT = $last.EBIT*(1+$g)*(1-$drivers.Tax)
    $termNet = $termNOPAT-$last.Debt*($drivers.DebtRate+$p.Premium)*(1-$drivers.Tax)
    $termInvest = $g*$termNOPAT/$return
    if ($Mode -eq 'PreFade') {
        $termInvest = ($anchor.Capex-$anchor.DA+$last.Other/$last.Revenue)*$termSales+($anchor.WC+$anchor.Cash)*$last.Revenue*$g
    }
    $termOwner = $termNet-$termInvest*(1-$l)
    $terminal = $termOwner/($Discount-$g)
    $pvYears = Sum @($forecast | ForEach-Object { $_.PV })
    $pvTerm = $terminal/(Denominator $Discount $p.N)
    $raw = ($pvYears+$pvTerm+$o.Surplus)/$shares
    $value = $raw
    if ($value -lt 0) { $value = 0 }
    [pscustomobject]@{
        Id=$Id; Name=$p.Name; P=$p.P; Value=$value; Unfloored=$raw; Schedule=$forecast
        PVYears=$pvYears; TerminalPV=$pvTerm; TerminalNOI=$termNet; TerminalNOPAT=$termNOPAT
        TerminalInvestment=$termInvest; TerminalFlow=$termOwner; DiscountDenominator=(Denominator $Discount $p.N)
        Period5=$forecast[4].Revenue; Period10=$forecast[9].Revenue; BaseSales=$o.Sales; R=$return
        OpeningDebt=$o.Debt; OpeningEquity=$o.Equity; EndingMargin=$last.Margin; EndingGrowth=$last.Growth
        Excess=$o.Surplus; L=$o.L; Capital=$o.IC; CloudAtPriorDates=$reportedWindowCloud; FirstTwoPeriodsHostedIncrease=$backlogAdjustment
    }
}

$r = $treasuryYield+$equityPremium
$original = @($paths.Keys | ForEach-Object { Rebuild $_ $stages.Original $r })
$previous = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$baseline = foreach ($row in $original) {
    $old = $previous | Where-Object Id -EQ $row.Id
    $difference = $row.Value-[decimal]$old.Value
    if ([Math]::Abs($difference) -gt [decimal]0.000001 -or [Math]::Abs($row.Unfloored-[decimal]$old.Raw) -gt [decimal]0.000001) { throw "Independent calculation for $($row.Id) differs by $difference" }
    [pscustomobject]@{ Id=$row.Id; Modeled=[decimal]$old.Value; Recomputed=$row.Value; Difference=$difference }
}
foreach ($row in $original) {
    if ($row.Id -eq 'F') { continue }
    $priorRows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($row.Id).csv")
    $lines = @('Revenue','EBIT','Interest','Taxes','Preferred','NetIncome','DA','Capex','NetInvestment','OwnerCF','Debt','Equity')
    foreach ($period in $row.Schedule) {
        $recorded = $priorRows[$period.P-1]
        foreach ($field in $lines) {
            if ([Math]::Abs(([decimal]$recorded.$field)-$period.$field) -gt [decimal]0.000001) {
                throw "Independent annual result differs for $($row.Id) P$($period.P) $field"
            }
        }
    }
    if ([Math]::Abs($row.TerminalInvestment-$drivers.G/$row.R*$row.TerminalNOPAT) -gt [decimal]0.000000001) { throw 'Terminal reinvestment check failed.' }
}
$changes = [System.Collections.Generic.List[object]]::new()
$apply = $original
foreach ($stage in $stages.Keys) {
    if ($stage -eq 'Original') { continue }
    $before = $apply
    $apply = @($paths.Keys | ForEach-Object { Rebuild $_ $stages[$stage] $r })
    for ($i=0; $i -lt $apply.Count; $i++) {
        $changes.Add([pscustomobject]@{
            Finding=$stage; Id=$apply[$i].Id; Old=$before[$i].Value; New=$apply[$i].Value; P=$apply[$i].P
            WeightedChange=($apply[$i].Value-$before[$i].Value)*$apply[$i].P
        })
    }
}
$finalCorrections = $stages[($stages.Keys | Select-Object -Last 1)]
$stress = @(
    foreach ($row in $apply) {
        [pscustomobject]@{
            Id=$row.Id
            Minus100=(Rebuild $row.Id $finalCorrections ($r-[decimal]0.01)).Value
            Plus100=(Rebuild $row.Id $finalCorrections ($r+[decimal]0.01)).Value
            NoBorrow=(Rebuild $row.Id $finalCorrections $r 'NoBorrow').Value
            PreFade=(Rebuild $row.Id $finalCorrections $r 'PreFade').Value
        }
    }
)
$origStress = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
foreach ($item in $origStress) {
    $reconstructed = @{
        Minus100=(Rebuild $item.Id $stages.Original ($r-[decimal]0.01)).Value
        Plus100=(Rebuild $item.Id $stages.Original ($r+[decimal]0.01)).Value
        NoBorrow=(Rebuild $item.Id $stages.Original $r 'NoBorrow').Value
        PreFade=(Rebuild $item.Id $stages.Original $r 'PreFade').Value
    }
    foreach ($variant in $reconstructed.Keys) {
        if ([Math]::Abs($reconstructed[$variant]-[decimal]$item.$variant) -gt [decimal]0.000001) {
            throw "Sensitivity $variant diverged for $($item.Id)"
        }
    }
}
$publish = foreach ($row in $apply) {
    [pscustomobject]@{ Id=$row.Id; Name=$row.Name; P=$row.P; Value=[Math]::Round($row.Value,2,[MidpointRounding]::AwayFromZero) }
}
$weighted = Sum @($publish | ForEach-Object { $_.P*$_.Value })
$baseline | Format-Table -AutoSize
$changes | Format-Table -AutoSize
$publish | Format-Table -AutoSize
$stress | ForEach-Object { '{0} {1:F2} {2:F2} {3:F2} {4:F2}' -f $_.Id,$_.Minus100,$_.Plus100,$_.NoBorrow,$_.PreFade }
"Weighted value from printed table: {0:F2}" -f $weighted
$finalOpen = Opening-Accounts $finalCorrections
$finalOpen | ConvertTo-Json -Compress
if ($Export) {
    $baseline | Export-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv') -NoTypeInformation
    $changes | Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
    $stress | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $apply | Select-Object * -ExcludeProperty Schedule | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $publish | Export-Csv (Join-Path $PSScriptRoot '03-refute-outcome-table.csv') -NoTypeInformation
    $finalRows = @($apply | ForEach-Object { $_.Schedule })
    $finalRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    @($publish | ForEach-Object { [ordered]@{ name=$_.Name; probability=$_.P; fair_value=$_.Value } }) | ConvertTo-Json | Set-Content (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding Ascii
}




