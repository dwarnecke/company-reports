param([ValidateSet('Audit','Final')][string]$Mode='Audit')
$ErrorActionPreference = 'Stop'

# Independent implementation. Company amounts are USD millions.
# Scenario arrays are numerical drivers from 02-model-dcf.ps1, without its schedules or functions.
$day0 = [datetime]'2026-12-04'
$lastStatement = [datetime]'2026-09-30'
$firstClosing = [datetime]'2026-12-31'
$discount = .0508d+.0462d
$growth = .03d
$noteRate = .0612d
$rawShares = 20789055d+21542491d-20934161d
$shares = $rawShares/1000000d
$openingDebt = 92.750d
$loan0 = 10882.449d
$acl0 = 134.780d
$eq0 = 2234.240d
$dep0 = 12596.635d
$cash0 = 510.531d
$afs0 = 1980.623d
$invest0 = 118.067d
$boli0 = 298.496d
$ppe0 = 193.341d
$saleLoans0 = 9.080d
$other0 = 247.342d
$otherLiab0 = 141.183d
$gw0 = 838.426d
$cdi0 = 121.233d
$L = $openingDebt/($eq0+$openingDebt)
$p = [ordered]@{ A=.55d; B=.25d; C=.15d; D=.05d }
$names = @{ A='Regional Compounder'; B='Repeat Acquirer'; C='Franchise Erosion'; D='Forced Resolution' }

# Pegs for the Q4 2026 bridge ahead of published Q4 actuals.
$q4LoanInterest=174.7d
$q4LiquidInterest=25.7d
$q4DepositInterest=55.5d
$q4Fees = @(12.8d,3.6d,6.8d,4d,2.35d,4.15d)
$q4People=44.2d
$q4SharePay=3.1d
$q4CashOccupancy=12.3d
$q4Processing=7d
$q4Marketing=3.3d
$q4Assessment=1.8d
$q4Other=5.2d
$q4Dep=3.5d
$q4Amort=5.838d
$q4Merger=1.5d
$q4Chargeoffs=1.2d
$q4DeltaLoans=60d
$q4DeltaDeposits=140d
$q4DeltaAcl=2d
$q4Capex=4.7d
$q4EquityActivity=-12d
$oldQuarterEarnings=69d
$exCashDividend=.36d*20.789055d
$daysInQ4 = [decimal]($firstClosing-$lastStatement).Days
$daysAfterValue = [decimal]($firstClosing-$day0).Days
$days2027 = [decimal]($day0.AddYears(1)-$firstClosing).Days
$elapsed = 1d-$daysAfterValue/$daysInQ4
$q4Piece = $daysAfterValue/$daysInQ4
$fyPiece = $days2027/365d
$coveredDays = [decimal]($day0.AddYears(1)-([datetime]'2027-06-30')).Days

# Period drivers.
$path = @{
    A=@{
        G=[decimal[]](.044,.045,.006,.045,.046,.043,.041,.039,.036,.034)
        Loans=[decimal[]](.865,.872,.855,.861,.869,.872,.873,.873,.873,.873)
        Dda=[decimal[]](.228,.232,.222,.229,.236,.238,.240,.241,.242,.242)
        Broker=[decimal[]](.026,.025,.037,.028,.024,.022,.021,.020,.020,.020)
        CostLoading=[decimal[]](0,0,.0004,0,0,0,0,0,0,0)
        Cet=[decimal[]](.113,.113,.116,.114,.113,.1125,.1125,.1125,.1125,.1125)
        Aum=[decimal[]](.055,.055,-.070,.085,.064,.054,.049,.043,.038,.035)
        Efficiency=[decimal[]](1,1,1.015,1,.990,.985,.980,.978,.978,.978)
    }
    B=@{
        G=[decimal[]](.044,.045,.006,.040,.043,.040,.038,.038,.035,.034)
        Loans=[decimal[]](.865,.872,.855,.851,.858,.862,.849,.854,.858,.860)
        Dda=[decimal[]](.228,.232,.222,.218,.220,.224,.214,.218,.222,.225)
        Broker=[decimal[]](.026,.025,.037,.038,.035,.033,.040,.036,.033,.031)
        CostLoading=[decimal[]](0,0,.0004,.0008,.0007,.0006,.0011,.001,.0009,.0008)
        Cet=[decimal[]](.113,.113,.116,.116,.115,.114,.116,.115,.114,.114)
        Aum=[decimal[]](.055,.055,-.070,.080,.058,.051,.044,.044,.039,.035)
        Efficiency=[decimal[]](1,1,1.015,1.012,.997,.990,1.004,.990,.980,.975)
    }
    C=@{
        G=[decimal[]](.015,0,-.023,.025,.029,.029,.028,.026,.025,.026)
        Loans=[decimal[]](.861,.852,.829,.829,.838,.842,.844,.845,.845,.846)
        Dda=[decimal[]](.211,.191,.150,.146,.142,.140,.138,.137,.136,.136)
        Broker=[decimal[]](.041,.053,.077,.075,.073,.070,.069,.067,.065,.064)
        CostLoading=[decimal[]](.0008,.0023,.0042,.0046,.0045,.0043,.0043,.0043,.0043,.0043)
        Cet=[decimal[]](.116,.118,.122,.121,.119,.118,.118,.118,.118,.118)
        Aum=[decimal[]](.030,.010,-.105,.051,.040,.037,.033,.030,.028,.028)
        Efficiency=[decimal[]](1.015,1.032,1.068,1.075,1.061,1.055,1.050,1.047,1.045,1.045)
    }
}
$acquisition = [decimal[]](0,0,0,3500,0,0,4400,0,0,0)
$loanRate = [decimal[]](.0610,.0607,.05805,.0599,.0610,.0609,.0606,.0603,.0602,.0602)
$securityRate = [decimal[]](.040,.039,.036,.037,.038,.038,.038,.038,.038,.038)
$cashRate = [decimal[]](.039,.038,.032,.034,.035,.035,.035,.035,.035,.035)
$depositRateExtra = [decimal[]](.00065,.00055,.0012,.0005,.00015,0,0,0,0,0)
$initialMarks = [decimal[]](23,16,10,6,3,1,0,0,0,0)
$futureMarks = [decimal[]](0,0,0,7,9,4,9,10,5,1)
$calendarAmort = [decimal[]](23.019,20.361,17.457,14.703,11.882,9.5,7.4,5.5,3.6,1.973)
$ncoRate = [decimal[]](.0012,.0017,.0036,.0024,.0017,.00155,.0015,.0017,.0019,.0021)
$reserve = [decimal[]](.0123,.0131,.0162,.0150,.0133,.0128,.01275,.01275,.01275,.01275)
$effectiveTax = [decimal[]](.214,.218,.220,.221,.222,.222,.222,.222,.222,.222)
$mortgageActivity = [decimal[]](.98,1,.89,1.08,1.04,1,1,1,1,1)

function Sum-Decimal($entries) {
    $total = 0d
    foreach ($entry in $entries) { $total += [decimal]$entry }
    $total
}
function Check-Close([decimal]$left,[decimal]$right,[string]$description) {
    if ([math]::Abs($left-$right) -gt 0.000000001d) { throw "$description $left vs $right" }
}
function Mean([decimal]$a,[decimal]$b) { ($a+$b)/2d }
function Money([decimal]$n) { [math]::Round($n,2,[MidpointRounding]::AwayFromZero) }
function PVFactor([decimal]$rate,[int]$years) {
    $denominator=1d
    foreach ($i in (1..$years)) { $denominator*=1d+$rate }
    1d/$denominator
}

$bookAssets=$loan0-$acl0+$cash0+$afs0+$invest0+$boli0+$ppe0+$saleLoans0+$other0+$gw0+$cdi0
Check-Close $bookAssets ($dep0+$otherLiab0+$openingDebt+$eq0) 'September statement balance'
Check-Close (Sum-Decimal $p.Values) 1d 'Probability'
Check-Close (Money (100d*(PVFactor .10d 2))) 82.64d 'Known time-value check'
$q4Nii=$q4LoanInterest+$q4LiquidInterest-$q4DepositInterest-$openingDebt*$noteRate*$daysInQ4/365d
$q4Revenue=$q4Nii+(Sum-Decimal $q4Fees)
$q4FullCost=$q4People+$q4SharePay+$q4CashOccupancy+$q4Dep+$q4Processing+$q4Marketing+$q4Assessment+$q4Other+$q4Amort+$q4Merger
$q4FullProvision=$q4DeltaAcl+$q4Chargeoffs+.125d
$consistentQuarterEarnings=($q4Revenue-$q4FullCost-$q4FullProvision)*(1d-$effectiveTax[0])

function Quarter-Snapshot([decimal]$fraction,[decimal]$netEarnings) {
    $deposit = $dep0+$q4DeltaDeposits*$fraction
    $loan = $loan0+$q4DeltaLoans*$fraction
    $credit = $acl0+$q4DeltaAcl*$fraction
    $realEstate = $ppe0+($q4Capex-$q4Dep)*$fraction
    $intangible = $cdi0-$q4Amort*$fraction
    $equity = $eq0+($netEarnings+$q4EquityActivity)*$fraction-$exCashDividend
    $nonCash = $loan-$credit+$afs0+$invest0+$boli0+$realEstate+$saleLoans0+$other0+$gw0+$intangible
    $cash = $deposit+$otherLiab0+$openingDebt+$equity-$nonCash
    @{
        Dep=$deposit; Loan=$loan; Allowance=$credit; Equity=$equity; Fixed=$realEstate; Cash=$cash
        Sec=$afs0; Debt=$openingDebt; Other=$other0; Liab=$otherLiab0; Boli=$boli0; Financial=$invest0
        Held=$saleLoans0; Goodwill=$gw0; Client=$intangible; NewClient=0d; Aum=7600d
    }
}

function Portfolio-Net($statement) {
    $statement.Loan-$statement.Allowance+$statement.Cash+$statement.Sec+$statement.Financial+
        $statement.Boli+$statement.Held-$statement.Dep
}

function Rebuild-Bank([string]$id,[int]$stage,[decimal]$rate,[decimal]$funding,[switch]$Freeze) {
    $driver=$path[$id]
    $exactDebit = $stage -ge 1
    $exactBridge = $stage -ge 2
    $normalizeTerminal = $stage -ge 3
    $quarterEarnings = if ($exactBridge) { $consistentQuarterEarnings } else { $oldQuarterEarnings }
    $previous = Quarter-Snapshot $elapsed $quarterEarnings
    $december = Quarter-Snapshot 1d $quarterEarnings
    $valueDateState = $previous
    $periods = [System.Collections.Generic.List[object]]::new()
    $cumPv=0d
    $den=1d
    for ($y=1;$y -le 10;$y++) {
        $i=$y-1
        $avgStart=if ($y -eq 1 -and $exactBridge) { $december } else { $previous }
        $freezeThis=$Freeze -and $y -gt 5
        $perm=$driver.G[$i]
        if ($y -ge 8) { $perm=$growth+($perm-$growth)*(11-$y)/4d }
        $targetDeposits = if ($id -eq 'B') { $acquisition[$i] } else { 0d }
        $newDeposits=if($y -eq 1) { $december.Dep*(1d+$perm*$fyPiece) } else { $previous.Dep*(1d+$perm)+$targetDeposits }
        $newLoans=$newDeposits*$driver.Loans[$i]
        $reserveTarget=$reserve[$i]
        if($id -eq 'C' -and $y -ge 2) { $reserveTarget+=.0013d }
        $newAllowance=$newLoans*$reserveTarget
        $avgDeposits=Mean $avgStart.Dep $newDeposits
        $avgLoans=Mean $avgStart.Loan $newLoans
        $volume=$avgDeposits/12660d
        $cdPurchase=.022d*$targetDeposits
        $purchasedAmort=.17d*(Mean $previous.NewClient ($previous.NewClient+$cdPurchase))
        $openingAmort=$calendarAmort[$i]*$fyPiece
        if($y -eq 1){ $openingAmort+=$q4Amort*$q4Piece }else{ $openingAmort+=$calendarAmort[$i-1]*(1d-$fyPiece) }
        $openingAmort=[math]::Min(($previous.Client-$previous.NewClient),$openingAmort)
        $noncashClient=$openingAmort+$purchasedAmort
        $afterClient=$previous.Client+$cdPurchase-$noncashClient
        $afterGoodwill=$previous.Goodwill+.093d*$targetDeposits
        $tangible=$newLoans*1.132d*($driver.Cet[$i]-.00952d)
        $afterEquity=$tangible+$afterClient+$afterGoodwill
        $debtIssued=($afterEquity-$previous.Equity)*$funding/(1d-$funding)
        $afterDebt=$previous.Debt+$debtIssued

        $afterCash=.041d*$newDeposits
        $afterFinancial=$newDeposits/$dep0*$invest0
        $afterBoli=$newDeposits/$dep0*$boli0
        $afterHeld=$newDeposits/$dep0*$saleLoans0
        $afterLiab=$newDeposits/$dep0*$otherLiab0
        $afterOther=$newDeposits/$dep0*$other0
        $organicCapex=18.5d*$volume+.0012d*$targetDeposits
        $physicalDA=14d*$volume
        if($y -eq 1 -and $exactBridge){
            $organicCapex=$organicCapex*$fyPiece+$q4Capex*$q4Piece
            $physicalDA=$physicalDA*$fyPiece+$q4Dep*$q4Piece
        }
        if($freezeThis){
            $organicCapex=$anchor.Capex/$anchor.AvgDep*$avgDeposits
            $physicalDA=$anchor.DA/$anchor.AvgDep*$avgDeposits-$noncashClient
            $afterOther=$afterLiab+$previous.Other-$previous.Liab+$anchor.Working/$anchor.AvgDep*$avgDeposits
        }
        $ppeFromDeal=.014d*$targetDeposits
        $afterFixed=$previous.Fixed+$organicCapex-$physicalDA+$ppeFromDeal
        $totalFunding=$newDeposits+$afterLiab+$afterDebt+$afterEquity
        $operatingAssetWithoutSecurities=$newLoans-$newAllowance+$afterCash+$afterFinancial+$afterBoli+$afterFixed+$afterHeld+$afterOther+$afterGoodwill+$afterClient
        $newSecurities=$totalFunding-$operatingAssetWithoutSecurities
        Check-Close ($operatingAssetWithoutSecurities+$newSecurities) $totalFunding "Balance $id P$y"
        if($newSecurities -lt 0d){throw "Negative liquidity in $id P$y"}
        $afterAum=$previous.Aum*(1d+$driver.Aum[$i])+ .43d*$targetDeposits
        $current=@{
            Dep=$newDeposits; Loan=$newLoans; Allowance=$newAllowance; Equity=$afterEquity; Fixed=$afterFixed
            Cash=$afterCash; Sec=$newSecurities; Debt=$afterDebt; Other=$afterOther; Liab=$afterLiab
            Boli=$afterBoli; Financial=$afterFinancial; Held=$afterHeld; Goodwill=$afterGoodwill
            Client=$afterClient; NewClient=$previous.NewClient+$cdPurchase-$purchasedAmort; Aum=$afterAum
        }

        # Sum the premiums for the five loan categories on the portfolio weights.
        $loanMixAdjustment=.21d*.0025d+.21d*.0005d+.17d*.0015d+.20d*.0010d-.21d*.0052d
        if($id -eq 'C'){ $loanMixAdjustment-=.00055d }
        $purchaseIncome=$initialMarks[$i]
        if($id -eq 'B'){ $purchaseIncome+=$futureMarks[$i] }
        $loanIncome=$avgLoans*($loanRate[$i]+$loanMixAdjustment)+$purchaseIncome
        $liquidIncome=(Mean $avgStart.Sec $newSecurities)*$securityRate[$i]+(Mean $avgStart.Cash $afterCash)*.80d*$cashRate[$i]

        $paidDemand=.165d; $mm=.247d; $saving=.135d
        if($id -eq 'C' -and $y -ge 3){$paidDemand=.142d; $mm=.258d; $saving=.130d}
        $paid=1d-$driver.Dda[$i]
        $brokered=$driver.Broker[$i]
        $termShare=$paid-$paidDemand-$mm-$saving-$brokered
        $depositCost=$avgDeposits*($paidDemand*.0115d+$mm*.0210d+$saving*.0120d+$termShare*.0345d+$brokered*.0400d+
            $paid*($depositRateExtra[$i]+$driver.CostLoading[$i]))
        $wealth=(Mean $previous.Aum $afterAum)*.0065d
        $mortgage=(420d*.027d*$mortgageActivity[$i]+2.1d)*$volume
        $debitPrice=.23d
        if($y -eq 1) {
            $debitPrice = if($exactDebit){ .40d-(.40d-.23d)*$coveredDays/$days2027 }else{ Mean .40d .23d }
        }
        $cards=(7d+50d*$debitPrice)*$volume
        $accountFees=15.6d*$volume
        if($id -eq 'C'){ $accountFees*=.92d }
        $lifeIncome=(Mean $avgStart.Boli $afterBoli)*.031d
        $otherFees=16.3d*$volume
        $labor=178d*$volume*$driver.Efficiency[$i]
        $sbc=11d*$volume
        $property=48.4d*$volume*$driver.Efficiency[$i]
        $systems=28d*$volume*(.55d+.45d*$driver.Efficiency[$i])
        $marketing=12.5d*$volume*$driver.Efficiency[$i]
        $insurance=7.3d*$volume
        if($id -eq 'C'){ $insurance*=1.12d }
        $otherCost=21.4d*$volume*$driver.Efficiency[$i]
        $integration=.0085d*$targetDeposits
        $takeLoss=$ncoRate[$i]
        if($id -eq 'C'){ $takeLoss+=.0006d }
        $chargeOffs=$avgLoans*$takeLoss
        $nonLoanProvision=.50d*$volume
        $fees=(Sum-Decimal @($wealth,$mortgage,$cards,$accountFees,$lifeIncome,$otherFees))
        $cashOperatingCost=(Sum-Decimal @($labor,$sbc,$property,$systems,$marketing,$insurance,$otherCost))
        if($y -eq 1) {
            $loanIncome=$loanIncome*$fyPiece+$q4LoanInterest*$q4Piece
            $liquidIncome=$liquidIncome*$fyPiece+$q4LiquidInterest*$q4Piece
            $depositCost=$depositCost*$fyPiece+$q4DepositInterest*$q4Piece
            $fees=$fees*$fyPiece+(Sum-Decimal $q4Fees)*$q4Piece
            $q4CashExpense=$q4FullCost-$q4Merger-$q4Amort-$q4Dep
            $cashOperatingCost=$cashOperatingCost*$fyPiece+$q4CashExpense*$q4Piece
            $integration=$q4Merger*$q4Piece
            $chargeOffs=$chargeOffs*$fyPiece+$q4Chargeoffs*$q4Piece
            if($exactBridge){$nonLoanProvision=$nonLoanProvision*$fyPiece+.125d*$q4Piece}
        }
        $loanProvision=$chargeOffs+$newAllowance-$previous.Allowance-$targetDeposits*$driver.Loans[$i]*$reserveTarget
        $creditCost=$loanProvision+$nonLoanProvision
        $financeCost=$previous.Debt*$noteRate
        $netInterest=$loanIncome+$liquidIncome-$depositCost-$financeCost
        $revenue=$netInterest+$fees
        $da=$physicalDA+$noncashClient
        $expenses=$cashOperatingCost+$integration+$da
        $preTax=$revenue-$creditCost-$expenses
        if($freezeThis){
            $preTax=$anchor.Margin*$revenue
            $expenses=$revenue-$preTax-$creditCost
        }
        $stateTaxOffset=0d
        if($y -le 3){$stateTaxOffset=.20d}
        $taxExpense=$preTax*$effectiveTax[$i]-$stateTaxOffset
        $earnings=$preTax-$taxExpense
        $working=$afterOther-$afterLiab-$previous.Other+$previous.Liab
        $bookDeployment=(Portfolio-Net $current)-(Portfolio-Net $previous)+$ppeFromDeal+.115d*$targetDeposits
        $reinvestment=$organicCapex-$da+$working+$bookDeployment
        $cashToOwners=$earnings-$reinvestment+$debtIssued
        Check-Close $reinvestment ($afterEquity-$previous.Equity+$debtIssued) "Capital $id P$y"
        Check-Close $debtIssued ($funding*$reinvestment) "Debt $id P$y"
        Check-Close ($earnings-$cashToOwners) ($afterEquity-$previous.Equity) "Equity $id P$y"
        $margin=$preTax/$revenue
        if($freezeThis){ Check-Close $margin $anchor.Margin "Constant pre-fade margin $id P$y" }
        $den*=1d+$rate
        $dcfPv=$cashToOwners/$den
        $cumPv+=$dcfPv
        $row=[pscustomobject]@{
            Year=$y; Reven=$revenue; Nii=$netInterest; Fees=$fees; Opex=$expenses; Provision=$creditCost; Tax=$taxExpense
            Net=$earnings; DA=$da; Capex=$organicCapex; Working=$working; OtherInvestment=$bookDeployment
            NetInvestment=$reinvestment; Borrowed=$debtIssued; Owner=$cashToOwners; PV=$dcfPv
            Assets=$totalFunding; Dep=$newDeposits; Debt=$afterDebt; Equity=$afterEquity; OtherLiab=$afterLiab
            NetLoan=$newLoans-$newAllowance; Liquidity=$afterCash+$newSecurities
            OtherAsset=$totalFunding-($newLoans-$newAllowance)-$afterCash-$newSecurities
            AvgDep=$avgDeposits; AvgLoan=$avgLoans; Margin=$margin; FinCost=$financeCost; IntangAmort=$noncashClient
            RemainingIntang=$afterClient; MarkIncome=$purchaseIncome; TaxRate=$effectiveTax[$i]; Pretax=$preTax
            Q4Cash=$valueDateState.Cash; Q4Equity=$valueDateState.Equity
        }
        $periods.Add($row)
        if($y -eq 5){$anchor=$row}
        $previous=$current
    }
    $last=$periods[9]
    $recurringOpIncome=$last.Pretax+$last.FinCost
    $recurringRevenue=$last.Reven
    if($normalizeTerminal){
        $recurringOpIncome+=$last.IntangAmort-$last.MarkIncome
        $recurringRevenue-=$last.MarkIncome
    }
    $opIncomeNext=$recurringOpIncome*(1d+$growth)
    $termNopat=$opIncomeNext*(1d-$last.TaxRate)
    $termNet=($opIncomeNext-$last.Debt*$noteRate)*(1d-$last.TaxRate)
    $return=if($id -eq 'C'){$rate}else{.125d}
    $termInvestment=$termNopat*$growth/$return
    $termDebt=$funding*$termInvestment
    $termFcf=$termNet-$termInvestment+$termDebt
    $term=$termFcf/($rate-$growth)
    $termPv=$term/$den
    $beforeFloor=($cumPv+$termPv)/$shares
    [pscustomobject]@{
        Id=$id; Result=[math]::Max(0d,$beforeFloor); BeforeFloor=$beforeFloor; Year=$periods
        TerminalPv=$termPv; ExplicitPv=$cumPv; Terminal=$term; Nopat=$termNopat; TermNet=$termNet
        TerminalInvestment=$termInvestment; TerminalBorrow=$termDebt; TerminalOwner=$termFcf; R=$return
        TerminalRevenue=$recurringRevenue*(1d+$growth)
        NormalMargin=($recurringOpIncome-$last.FinCost)/$recurringRevenue
    }
}

function Rebuild-D([decimal]$rate) {
    $proceeds=$cash0+($loan0-$acl0)*.88d+$afs0*.95d+$ppe0*.75d+($invest0+$boli0+$saleLoans0+$other0)*.92d
    $residual=$proceeds-$dep0-$otherLiab0-$openingDebt-75d
    $beforeFloor=$residual*(PVFactor $rate 3)/$shares
    [pscustomobject]@{Id='D';Result=[math]::Max(0d,$beforeFloor);BeforeFloor=$beforeFloor;Residual=$residual}
}

function Line($items) {
    ($items | ForEach-Object {
        if($_ -is [string]){$_} else { ([decimal]$_).ToString('0.000000',[cultureinfo]::InvariantCulture) }
    }) -join '|'
}

$q3Revenue=142.230d+32.200d
Line @('checks',$rawShares,$L,$discount,$q3Revenue,$q4Revenue,$q4FullProvision,$consistentQuarterEarnings,$coveredDays)
$stages=if($Mode -eq 'Audit') {0..3}else{@(3)}
$previousResults=@{}
foreach($stage in $stages){
    $resultById=@{}
    $weighted=0d
    $weightedFromPrint=0d
    foreach($id in $p.Keys){
        $result=if($id -eq 'D'){Rebuild-D $discount}else{Rebuild-Bank $id $stage $discount $L}
        $resultById[$id]=$result
        $weighted+=$p[$id]*$result.Result
        $weightedFromPrint+=$p[$id]*(Money $result.Result)
        Line @('value',$stage,$id,$result.Result,$result.BeforeFloor)
        if($stage -eq 3 -and $id -eq 'D'){ Line @('waterfall',$result.Residual,$result.BeforeFloor) }
        if($stage -eq 3 -and $id -ne 'D'){
            Line @('term',$id,$result.Nopat,$result.TermNet,$result.TerminalInvestment,$result.TerminalBorrow,$result.TerminalOwner,$result.Terminal,$result.TerminalPv,$result.ExplicitPv,$result.NormalMargin,$result.TerminalRevenue)
            foreach($row in $result.Year){
                Line @('annual',$id,$row.Year,$row.Reven,$row.Nii,$row.Fees,$row.Opex,$row.Provision,$row.Tax,$row.Net,$row.Margin,$row.Assets,$row.NetLoan,$row.Liquidity,$row.OtherAsset,$row.Dep,$row.OtherLiab,$row.Debt,$row.Equity,$row.DA,$row.Capex,$row.Working,$row.OtherInvestment,$row.Borrowed,$row.Owner,$row.PV,$row.IntangAmort,$row.MarkIncome,$row.RemainingIntang,$row.AvgLoan,$row.AvgDep,$row.Q4Cash,$row.Q4Equity)
            }
            $lowRate=(Rebuild-Bank $id 3 ($discount-.01d) $L).Result
            $highRate=(Rebuild-Bank $id 3 ($discount+.01d) $L).Result
            $zeroL=(Rebuild-Bank $id 3 $discount 0d).Result
            $frozen=(Rebuild-Bank $id 3 $discount $L -Freeze).Result
            Line @('sens',$id,$lowRate,$highRate,$zeroL,$frozen)
        }
    }
    Line @('weighted',$stage,$weighted,(Money $weightedFromPrint))
    if($stage -gt 0 -and $Mode -eq 'Audit'){
        foreach($id in @('A','B','C')){
            Line @('change',$stage,$id,(Money $previousResults[$id].Result),(Money $resultById[$id].Result))
        }
    }
    $previousResults=$resultById
}
