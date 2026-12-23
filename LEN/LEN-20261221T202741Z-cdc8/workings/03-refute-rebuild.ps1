$ErrorActionPreference = 'Stop'

# USD millions or units as in the Model driver block. Import inputs only.
# No Model function, calculated schedule, or prior valuation is used.
$driverPath = Join-Path $PSScriptRoot '02-model-owner-cash-flow.ps1'
$parsed = [System.Management.Automation.Language.Parser]::ParseFile($driverPath,[ref]$null,[ref]$null)
$driverDefinition = $parsed.Find({param($n) $n -is [System.Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -eq '$cases'},$false)
if (-not $driverDefinition) { throw 'Model driver block missing.' }
$cases = & ([scriptblock]::Create($driverDefinition.Right.Extent.Text))

$closeShares = 238.0
$r = [decimal]0.0498 + [decimal]0.0462
$g = 0.0275
$taxRate = 0.245
$federalRate = 0.21
$limit = 0.80
$startingPrincipal = 4271.605
$accruedCoupon = 45.0
$openFinancing = $startingPrincipal+$accruedCoupon
$outsideInvestmentBook = 617.3 + 131.3 + 232.1 + 30
$outsideCash = 1287.295-750
$excessAssets = $outsideCash + 644*.40*.85 + 131.3*.75 + 232.1*.55
$minorityCapital = 138.495
$openingFixed = 650.0
$openingHomeVenture = 1461.575-617.3
$openingGoodwill = 3442.359
$openingOther = $openingGoodwill+$openingHomeVenture+550.0
$opexLiabs = 11771.289-$openFinancing
$operatingAssets = 33347.517-$outsideInvestmentBook-$outsideCash
$capital = $operatingAssets-$opexLiabs
$startingWc = $capital-$openingFixed-$openingOther
$leverage = $openFinancing/$capital
$startCommon = $capital-$openFinancing-$minorityCapital
$startBacklog = 13.363
$baseQuarter1Closings = 15.5
$firstStubDays = 21.0
$fy27Q1Days = ([datetime]'2027-03-01'-[datetime]'2026-12-01').Days
$fy28Q1Days = ([datetime]'2028-03-01'-[datetime]'2027-12-01').Days
$closedConsolidated = (77670-257)/77670
$quarterCosts = @(158.9,102.0,12.0,33.0,3.0)

function Interpolate($start,$finish,$part) { (1-$part)*$start+$part*$finish }

function Project($case,[bool]$correctCalendar) {
    $removed = $firstStubDays/$fy27Q1Days
    $added = if ($correctCalendar) { $firstStubDays/$fy28Q1Days } else { $removed }
    $nextCloses = $case.Communities[1]*$case.Pace[1]*.012+$case.Backlog[0]-$case.Backlog[1]
    $newStub = $nextCloses*.22*$added
    $remainingQ1 = $baseQuarter1Closings*(1-$removed)
    $restOfFy = $case.Fiscal2027Units-$baseQuarter1Closings
    $priorWc = $startingWc
    $priorOther = $openingOther
    $priorFixed = $openingFixed
    for ($i=0; $i -lt 10; $i++) {
        $fraction = $i/9.0
        $closings = if ($i -eq 0) { $remainingQ1+$restOfFy+$newStub } else { $case.Communities[$i]*$case.Pace[$i]*.012+$case.Backlog[$i-1]-$case.Backlog[$i] }
        $asp = [double]$case.Prices[$i]
        $hard = $case.BuildRate[$i]*$case.Area[$i]
        $lot = [double]$case.Lot[$i]
        $carry = [double]$case.Carry[$i]
        $otherUnit = [double]$case.OtherHouse[$i]
        $writeOff = [double]$case.Impair[$i]
        if ($i -eq 0) {
            $stubPrice = $case.Prices[1]-4
            $asp = ($remainingQ1*350+$restOfFy*$asp+$newStub*$stubPrice)/$closings
            $hard = ($remainingQ1*$quarterCosts[0]+$restOfFy*$hard+$newStub*$case.BuildRate[1]*$case.Area[1])/$closings
            $lot = ($remainingQ1*$quarterCosts[1]+$restOfFy*$lot+$newStub*$case.Lot[1])/$closings
            $carry = ($remainingQ1*$quarterCosts[2]+$restOfFy*$carry+$newStub*$case.Carry[1])/$closings
            $otherUnit = ($remainingQ1*$quarterCosts[3]+$restOfFy*$otherUnit+$newStub*$case.OtherHouse[1])/$closings
            $writeOff = ($remainingQ1*$quarterCosts[4]+$restOfFy*$writeOff+$newStub*$case.Impair[1])/$closings
        }
        $consClosings = $closings*$closedConsolidated
        $houses = $consClosings*$asp
        $construction = $consClosings*($hard+$lot+$carry+$otherUnit+$writeOff)
        $landSales = .0026*$houses
        $homeFees = .0012*$houses
        $homeRev = $houses+$landSales+$homeFees
        $selling = $consClosings*$case.FieldPerHome*[math]::Pow(1.012,$i)+$houses*$case.SellingRate[$i]+$case.FieldFixed*[math]::Pow(1.022,$i)
        if ($i -eq 0) {
            $selling = $remainingQ1*38.5 + $restOfFy*($case.FieldPerHome+$case.Prices[0]*$case.SellingRate[0]) + .75*$case.FieldFixed + $newStub*($case.FieldPerHome+$stubPrice*$case.SellingRate[1]) + $case.FieldFixed*$added/4
        }
        $landVentures = Interpolate $openingHomeVenture $case.HomeJvCapital $fraction
        $landDistributions = $landVentures*(.043+.015*$fraction)
        $homeProfit = $houses-$construction-.12*$landSales+.58*$homeFees-$selling+$landDistributions

        $loans = .81*$case.MortgageCapture*$closings
        $loanDollars = $loans*$asp*.94
        $titles = .82*$closings
        $warehouse = .088*$loanDollars
        $commercial = $case.Commercial*[math]::Pow(1.023,$i)
        $financialRev = $loanDollars*$case.MortgageSpread+1.65*$titles*[math]::Pow(1.02,$i)+$commercial
        $financialCost = ($loans*6.25+$titles*.80)*[math]::Pow(1.018,$i)+.62*$commercial+$case.FsFixed*[math]::Pow(1.02,$i)+$warehouse*(.052+.45*($case.Interest-.056))
        $financialProfit = $financialRev-$financialCost
        if ($i -eq 0) {
            $afterQ1Share = 1-$remainingQ1/$closings
            $financialRev = $afterQ1Share*$financialRev + 177*(1-$removed)
            $financialProfit = $afterQ1Share*$financialProfit + 70*(1-$removed)
        }
        $rentalAssets = Interpolate 815.073 $case.MfCapital $fraction
        $rentalVenture = $rentalAssets*550/815.073
        $rentalFees = 45*[math]::Pow(1.019,$i)+.065*$rentalAssets
        $saleMultiplier = if ($i -eq 7) { .83 } else { 1.0 }
        $rentalSales = $case.MfSales*[math]::Pow(1.026,$i)*$saleMultiplier
        $rentalProfit = .13*$rentalFees+.04*$rentalSales+$rentalVenture*(.038+.009*$fraction)
        $otherRev = $case.OtherRevenue*[math]::Pow(1.026,$i)
        $rev = $homeRev+$financialRev+$rentalFees+$rentalSales+$otherRev
        $ebit = $homeProfit+$financialProfit+$rentalProfit-27+15*$fraction-$case.HeadOffice*[math]::Pow(1.026,$i)-.0048*$rev-$closings

        $ownedInventory = ($construction-$writeOff*$consClosings)*$case.InventoryDays[$i]/365
        $landDollars = $consClosings*$lot
        $homeNonInventory = (777.311/29049.55+.0273-.084)*$homeRev-.0717*$construction+1081.978*[math]::Pow(1.021,$i+1)
        $netLots = $landDollars*($case.OwnedLotFactor[$i]+$case.DepositFactor[$i]+(.153-.026*$fraction)*.121)
        $bankWc = .25*$warehouse+475+.005*$loanDollars
        $rentalsWc = $rentalAssets-$rentalVenture-$rentalAssets*77.128/815.073
        $otherWc = (302.006-94.521)*[math]::Pow(1.014,$i+1)
        $wc = $homeNonInventory+$ownedInventory+$netLots+$bankWc+$rentalsWc+$otherWc
        $other = $openingGoodwill+$landVentures+$rentalVenture
        $capex = $case.CapexRate*$rev
        $dep = $case.DepRate*$rev
        $fixed = $priorFixed+$capex-$dep
        [pscustomobject]@{
            Year=$i+1; Closings=$closings; Asp=$asp; HomeRev=$homeRev; HomeEbit=$homeProfit; FsRev=$financialRev; FsEbit=$financialProfit; MfRev=$rentalFees+$rentalSales; MfEbit=$rentalProfit; OtherRev=$otherRev; OtherEbit=-27+15*$fraction
            Revenue=$rev; EBIT=$ebit; Margin=$ebit/$rev; Capex=$capex; DA=$dep; WC=$wc; ChangeWC=$wc-$priorWc; Other=$other; ChangeOther=$other-$priorOther; Fixed=$fixed
        }
        $priorWc=$wc
        $priorOther=$other
        $priorFixed=$fixed
    }
}

function Discount($case,$forecast,$discount,[bool]$correctMoat,[bool]$correctTax,[string]$sensitivity) {
    $peak = $forecast | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $debt=$openFinancing
    $commonBook=$startCommon
    $priorWc=$startingWc
    $fixed=$openingFixed
    $pool=0.0
    $prevOwner=0.0
    $rows=foreach ($line in $forecast) {
        $year=$line.Year
        $benchmark = if ($sensitivity -eq 'peak' -and $year -ge $peak.Year) { $peak } else { $line }
        $ratio = $line.Revenue/$benchmark.Revenue
        $ebit=$benchmark.EBIT*$ratio
        $wc=$benchmark.WC*$ratio
        $capex=$benchmark.Capex*$ratio
        $da=$benchmark.DA*$ratio
        $changeWc=$wc-$priorWc
        $netInvest=$capex-$da+$changeWc+$line.ChangeOther
        $fixed += $capex-$da
        $coupon = if ($year -eq 1) { $accruedCoupon } else { 0.0 }
        $interest=($debt-$coupon)*$case.Interest
        $borrow = $leverage*$netInvest
        if ($sensitivity -eq 'noNew') { $borrow=[math]::Min(0,$borrow) }
        $borrow=[math]::Max(-$debt,$borrow-$coupon)
        $pretax=$ebit-$interest
        $totalDue=[math]::Max(0,$pretax)*$taxRate
        $legacy = if ($year -le 3) { [math]::Min(10,$totalDue) } else { 0.0 }
        $rateForLoss = if ($correctTax) { $federalRate } else { $taxRate }
        $fedDue = [math]::Max(0,$pretax)*$rateForLoss
        # Treat legacy tax benefits as $5m federal / $5m state for purposes of
        # applying the federal ceiling. Preserve the total legacy cash benefit.
        $lossCap = $limit*$fedDue
        if ($correctTax) {
            $stateDue = $totalDue-$fedDue
            $legacyFederal = [math]::Min($fedDue,[math]::Max($legacy/2,$legacy-$stateDue))
            $lossCap = $limit*($fedDue-$legacyFederal)
        }
        $used=[math]::Min($pool,[math]::Min($totalDue-$legacy,$lossCap))
        $pool += [math]::Max(0,-$pretax)*$rateForLoss-$used
        $cashTax=$totalDue-$legacy-$used
        $minorityIncome=$line.Revenue*.00033
        $netIncome=$pretax-$cashTax-$minorityIncome
        $cash=$netIncome-$netInvest+$borrow
        $pv=$cash/[math]::Pow(1+[double]$discount,$year)
        $debt+=$borrow
        $commonBook += $netIncome-$cash
        $opCapital=$wc+$fixed+$line.Other
        if ([math]::Abs($opCapital-$debt-$commonBook-$minorityCapital) -gt 1e-5) { throw "Balance failure $($case.Id) P$year" }
        $priorWc=$wc
        [pscustomobject]@{Id=$case.Id;P=$year;Revenue=$line.Revenue;EBIT=$ebit;Margin=$ebit/$line.Revenue;Interest=$interest;Tax=$cashTax;CommonNI=$netIncome;WC=$wc;ChangeWC=$changeWc;Capex=$capex;DA=$da;OtherInvestment=$line.ChangeOther;Investment=$netInvest;Borrowing=$borrow;OpCapital=$opCapital;Debt=$debt;CommonBook=$commonBook;OwnerCash=$cash;PV=$pv}
    }
    $last=$rows[-1]
    $terminalEbit=$last.EBIT*(1+$g)
    $terminalNopat=$terminalEbit*(1-$taxRate)
    $return = [double]$discount
    if (-not $correctMoat) { $return += $case.ReturnSpread }
    $terminalReinvest=$terminalNopat*$g/$return
    $terminalBorrow = if ($sensitivity -eq 'noNew') { 0.0 } else { $terminalReinvest*$leverage }
    $terminalNi=($terminalEbit-$last.Debt*$case.Interest)*(1-$taxRate)-$last.Revenue*.00033*(1+$g)
    $terminalCash=$terminalNi-$terminalReinvest+$terminalBorrow
    $present=(($rows.PV | Measure-Object -Sum).Sum)
    $terminalPv=$terminalCash/([double]$discount-$g)/[math]::Pow(1+[double]$discount,10)
    [pscustomobject]@{Value=($present+$terminalPv+$excessAssets)/$closeShares;TerminalPV=$terminalPv;TerminalRevenue=$last.Revenue*(1+$g);TerminalEBIT=$terminalEbit;TerminalNopat=$terminalNopat;TerminalNI=$terminalNi;TerminalInvestment=$terminalReinvest;TerminalBorrow=$terminalBorrow;TerminalOwner=$terminalCash;ExplicitPV=$present;Rows=$rows;Peak=$peak.Year;Return=$return;DeferredLossAtEnd=$pool}
}

# E independently groups recoveries by source and debt priority. House and
# land use Nov. 30 book bases. All haircut percentages are scenario judgments.
$eRecovered = 1314.606*.30+792.850*.65+10573.718*.62+916.535*.35+1226.927*.50+7322.911*.12+1461.575*.20+1761.978*.22+3053.579*.76+815.073*.40+665.406*.25
$eClaims = (11771.289-1078.310)+1226.927*.50+2600+480+675
$eUnfloored = ($eRecovered-$eClaims)/[math]::Pow(1+[double]$r,3)/$closeShares
$eValue=[math]::Max(0,$eUnfloored)

$stages=[System.Collections.Generic.List[object]]::new()
$schedule=[System.Collections.Generic.List[object]]::new()
$valuation=[System.Collections.Generic.List[object]]::new()
foreach ($case in $cases) {
    $priorInputs=@(Project $case $false)
    $calInputs=@(Project $case $true)
    $rebuild=Discount $case $priorInputs $r $false $false 'base'
    $step1=Discount $case $priorInputs $r $true $false 'base'
    $step2=Discount $case $priorInputs $r $true $true 'base'
    $final=Discount $case $calInputs $r $true $true 'base'
    $minus=Discount $case $calInputs ($r-.01) $true $true 'base'
    $plus=Discount $case $calInputs ($r+.01) $true $true 'base'
    $noNew=Discount $case $calInputs $r $true $true 'noNew'
    $peak=Discount $case $calInputs $r $true $true 'peak'
    $stages.Add([pscustomobject]@{ID=$case.Id;Weight=$case.Probability;Rebuilt=$rebuild.Value;F1=$step1.Value;F2=$step2.Value;F3=$final.Value})
    foreach ($line in $final.Rows) { $schedule.Add($line) }
    $valuation.Add([pscustomobject]@{ID=$case.Id;Name=$case.Name;Weight=$case.Probability;Base=$final.Value;Minus=$minus.Value;Plus=$plus.Value;NoNew=$noNew.Value;Peak=$peak.Value;P5=$final.Rows[4].Revenue;P10=$final.Rows[9].Revenue;PVExplicit=$final.ExplicitPV;PVTerm=$final.TerminalPV;TermRev=$final.TerminalRevenue;TermEBIT=$final.TerminalEBIT;TermNopat=$final.TerminalNopat;TermNI=$final.TerminalNI;TermInvestment=$final.TerminalInvestment;TermBorrowing=$final.TerminalBorrow;TermOwner=$final.TerminalOwner;EndingLossTax=$final.DeferredLossAtEnd})
}
$stages.Add([pscustomobject]@{ID='E';Weight=.02;Rebuilt=$eValue;F1=$eValue;F2=$eValue;F3=$eValue})
$valuation.Add([pscustomobject]@{ID='E';Name='Funding Restructuring';Weight=.02;Base=$eValue;Minus=0;Plus=0;NoNew=0;Peak=0})
$stages | Export-Csv (Join-Path $PSScriptRoot '03-refute-stages.csv') -NoTypeInformation
$schedule | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
$valuation | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv') -NoTypeInformation
$stages | Format-Table -AutoSize
$valuation | Format-Table ID, Base, Minus, Plus, NoNew, Peak, P5, P10, PVExplicit, PVTerm, EndingLossTax -AutoSize
'E gross assets {0:N3} less claims {1:N3}; unfloored PV/share {2:N3}' -f $eRecovered,$eClaims,$eUnfloored
