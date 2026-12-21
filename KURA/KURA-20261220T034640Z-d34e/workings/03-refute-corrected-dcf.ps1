$ErrorActionPreference = 'Stop'

# USD millions except dates, patient counts, ratios and per-share figures.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$discountRate = $treasury + $equityRiskPremium
$growth = 0.02
$shares = 95.244949
$september = @{ Liquid=492.096; Debt=9.833; Equity=17.960; Deferred=443.892 }
$leverage = $september.Debt / ($september.Debt + $september.Equity)
$bridge = @{ Draw=50.0; Equity=5.0; Payoff=11.6; Fees=1.0; Q4CashUse=60.0; Q4Sales=19.5; Q4Collab=9.332; Q4RD=62.0; Q4Field=19.0; Q4Other=8.0; Q4SBC=8.0; DaysElapsed=80; QuarterDays=92; RemainingDays=12 }
$cashFloorAtValuation = 45.0
$caspianRealizable = 3.0
$loanRate = 0.076
$refiRate = 0.08
$advanceDate = [datetime]'2026-11-09'
$refiDate = [datetime]'2033-11-09'
$royaltyStart = [datetime]'2028-10-01'
$royaltyEnd = [datetime]'2036-11-09'
$royaltyRates = @{ FirstTier=0.03; UpperTier=0.01; Cap=0.20 }
$endCharge = 0.02
$earlyCharge = 0.03
$openingOperations = @{ Receivables=15.0; Inventory=5.5; Prepaids=22.0; PPandE=7.6; ROU=6.7; OtherAssets=11.8; PayablesAccruals=71.0; Lease=15.6; OtherLiabilities=4.0 }
$federalRate = 0.21
$stateRate = 0.055
$normalTaxRate = $stateRate + $federalRate * (1 - $stateRate)
$taxOpening = @{ FederalNOL=510.5; StateNOL=650.0; FederalCredits=50.0; StateCredits=8.0; PriorInterest=0.0; NOLUse=0.80; InterestLimit=0.30; FederalCreditAnnual=10.0; StateCreditAnnual=1.5; StateExpiryAnnual=75.0; MinimumStateTax=0.03 }
$royaltyRateExUS = 0.15
$solidCostRate = 0.10
$royaltyCostRate = 0.08
$programCostRate = @(0.05, 0.065, 0.07)
$usSharing = 0.50
$partnerFieldCostRatio = 0.20
$reversionRoyalty = 0.05
$usShareExpiry = [datetime]'2044-07-16'
$usShareExpiryCases = @('A', 'D')
$wcDays = @{ ProductAR=48; RoyaltyAR=90; Inventory=180 }
$market = @{ BaseAML=6816; AnnualPatientGrowth=0.015; BasePDAC=20259 }
$leaseDiscountRate = 0.124
$leasePayments = @(3.60,3.755,3.853,3.954,2.75,2.75,1.714)

# Annual rows are keyed by period. Courses are paid-course equivalents. Foreign is
# partner net sales. Rd, Field and Overhead are pre-SBC cash cost bases. Earned is
# ASC 606 release of previously deferred balances, including new milestone cash.
# Blank commercial assets have zero contribution. Payoff is a financing exit.
$scenarioInput = [ordered]@{
 A = @{ Name='Frontline Adoption'; Probability=[decimal]0.45; Target=@(520,850); Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
610,0,0,0,.118,.24,0,245,74,30,29,100,70,0,0
760,0,0,35,.125,.24,0,252,81,31,28,100,110,50,0
730,545,0,115,.128,.24,0,208,86,31,26,115,0,0,0
700,1120,0,225,.129,.24,0,162,90,33,25,120,75,0,0
680,1580,0,350,.130,.24,0,132,96,34,25,120,50,0,0
670,1900,0,500,.130,.24,0,119,104,36,25,110,0,0,0
655,2200,0,620,.130,.24,0,112,109,38,26,85,0,0,0
640,2420,0,700,.130,.24,0,108,113,39,27,70,50,0,0
630,2610,0,750,.130,.24,0,106,116,40,28,62,0,0,0
620,2700,0,800,.130,.24,0,106,118,41,29,80,0,0,0
600,2840,0,930,.129,.247,0,110,123,42,30,0,0,0,0
590,2990,0,1030,.129,.252,0,115,128,44,31,0,0,0,0
580,3130,0,1110,.128,.257,0,120,132,45,32,0,0,0,0
570,3200,0,1190,.128,.263,0,126,137,46,33,0,0,0,0
550,3220,0,1270,.127,.268,0,131,141,48,35,0,0,0,0
530,3230,0,1300,.126,.271,0,137,144,50,36,0,0,0,0
500,3210,0,1270,.124,.270,0,141,144,51,36,0,0,0,0
420,2260,0,920,.096,.197,0,109,98,43,29,0,0,0,0
275,720,0,465,.071,.152,0,38.24,37.25,21.57,11.76,0,0,0,0
275,720,0,475,.072,.155,0,39,38,22,12,0,0,0,0
'@ }
 B = @{ Name='Specialty Franchise'; Probability=[decimal]0.25; Target=@(110,130); Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
600,0,0,0,.118,0,0,245,74,30,29,100,70,0,0
710,0,0,35,.125,0,0,192,68,28,25,100,40,0,0
730,0,0,60,.128,0,0,62,38,18,13,100,0,0,0
735,0,0,80,.129,0,0,34,25,13,7,95,0,0,0
730,0,0,95,.130,0,0,25,22,11,5,70,0,0,0
760,0,0,110,.130,0,0,21,21,11,5,86,0,0,0
790,0,0,120,.129,0,0,18,21,11,5,0,0,0,0
810,0,0,129,.128,0,0,16,20,11,5,0,0,0,0
830,0,0,134,.127,0,0,16,20,11,5,0,0,0,0
850,0,0,138,.126,0,0,16,20,11,5,0,0,0,0
'@ }
 C = @{ Name='Rival Displacement'; Probability=[decimal]0.10; Target=@(45,25); RefinanceKeep=0.50; Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
580,0,0,0,.115,0,0,216,66,28,26,100,45,0,0
560,0,0,28,.118,0,0,139,51,22,18,100,0,0,0
490,0,0,48,.117,0,0,39,24,12,8,90,0,0,0
390,0,0,58,.112,0,0,16,13,7,4,70,0,0,0
330,0,0,57,.110,0,0,8,9,5,2,65,0,0,0
250,0,0,45,.110,0,0,5,7,4,1.5,61,0,0,0
205,0,0,38,.111,0,0,3,5,3.5,1.0,0,0,0,0
180,0,0,36,.111,0,0,3,4.5,3.2,.8,0,0,0,0
174,0,0,33,.112,0,0,3,4.3,3.1,.8,0,0,0,0
179,0,0,33,.112,0,0,3,4.3,3.1,.8,0,0,0,0
'@ }
 D = @{ Name='Solid Tumor Franchise'; Probability=[decimal]0.05; Target=@(150,360); Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
610,0,0,0,.118,0,.15,258,74,30,29,100,70,50,0
720,0,0,30,.125,0,.15,197,64,29,25,100,0,0,0
760,0,0,52,.128,0,.15,131,48,27,21,90,0,0,0
770,0,70,75,.129,0,.15,96,40,25,18,85,0,0,0
770,0,230,100,.130,0,.15,83,41,27,17,80,0,0,0
800,0,425,115,.130,0,.15,84,47,29,17,58,0,0,0
820,0,710,121,.130,0,.15,84,53,32,18,0,0,0,0
830,0,1010,125,.130,0,.15,82,60,33,19,0,0,0,0
840,0,1300,129,.130,0,.15,80,66,34,20,0,0,0,0
850,0,1530,130,.130,0,.15,83,71,36,21,0,0,0,0
815,0,1760,130,.126,0,.151,85,75,37,22,0,0,0,0
760,0,2040,125,.122,0,.152,88,79,39,23,0,0,0,0
690,0,2280,115,.118,0,.153,92,85,40,24,0,0,0,0
605,0,2470,100,.112,0,.154,94,88,42,25,0,0,0,0
520,0,2660,85,.105,0,.155,96,90,43,26,0,0,0,0
435,0,2770,70,.097,0,.154,97,91,43,26,0,0,0,0
390,0,2830,63,.092,0,.143,95,87,42,25,0,0,0,0
360,0,2450,60,.085,0,.128,85,72,37,21,0,0,0,0
340,0,2200,57,.080,0,.117,75,63,32,18,0,0,0,0
340,0,2200,58.14,.0816,0,.11934,76.5,64.26,32.64,18.36,0,0,0,0
'@ }
 E = @{ Name='Early Generic Entry'; Probability=[decimal]0.02; Target=@(100,30); RefinanceKeep=0.50; Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
600,0,0,0,.118,0,0,245,74,30,29,100,70,0,0
710,0,0,30,.125,0,0,178,66,27,23,100,40,0,0
736,0,0,51,.128,0,0,53,34,17,12,100,0,0,0
710,0,0,62,.129,0,0,29,25,12,7,95,0,0,0
690,0,0,72,.129,0,0,21,19,10,4,70,0,0,0
610,0,0,75,.121,0,0,12,15,8,3,86,0,0,0
435,0,0,72,.091,0,0,9,11,6,2,0,0,0,0
320,0,0,69,.076,0,0,5,8,4,1.5,0,0,0,0
280,0,0,67,.070,0,0,4,6,3.5,1.0,0,0,0,0
285,0,0,67,.070,0,0,4,6,3.5,1.0,0,0,0,0
'@ }
 G = @{ Name='Safety Restriction'; Probability=[decimal]0.01; Target=@(10,5); Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
595,0,0,0,.118,0,0,241,74,30,29,100,45,0,0
555,0,0,20,.116,0,0,119,46,24,21,100,0,0,0
65,0,0,40,.110,0,0,24,11,8,7,95,0,0,0
0,0,0,64,0,0,0,4,0,7,1.5,135,0,0,1
0,0,0,67,0,0,0,1.3,0,2.3,.5,58,0,0,0
0,0,0,55,0,0,0,.9,0,1.9,.4,0,0,0,0
0,0,0,45,0,0,0,.7,0,1.6,.3,0,0,0,0
0,0,0,37,0,0,0,.65,0,1.4,.25,0,0,0,0
0,0,0,32.7,0,0,0,.60,0,1.35,.24,0,0,0,0
0,0,0,33.33,0,0,0,.60,0,1.35,.24,0,0,0,0
'@ }
 H = @{ Name='Partner Exit'; Probability=[decimal]0.02; Target=@(75,100); Data=@'
Salvage,Front,Solid,Foreign,SalPrice,FrontPrice,SolidPrice,Rd,Field,Overhead,Sbc,Earned,Milestone,Draw,Payoff
595,0,0,0,.118,0,0,242,74,30,29,100,0,0,0
590,0,0,0,.119,0,0,151,57,25,23,100,0,0,0
480,0,0,0,.121,0,0,45,26,13,10,300,0,0,0
495,0,0,28,.125,0,0,22,20,9,5,0,0,0,0
530,0,0,50,.127,0,0,17,20,9,4,0,0,0,0
570,0,0,54,.127,0,0,16,20,9,4,0,0,0,0
610,0,0,59,.127,0,0,15,20,9,4,0,0,0,0
650,0,0,62,.127,0,0,15,21,9,4,0,0,0,0
690,0,0,65,.127,0,0,15,21,9,4,0,0,0,0
710,0,0,67,.127,0,0,15,21,9,4,0,0,0,0
'@ }
}

# Restructuring economics. Operating uses exclude financing, then add funded rescue debt.
$default = @{ Probability=[decimal]0.10; Resolution=3; Uses=@(231.0,216.0,115.0); PartnerCash=50.0; RescueDraw=50.0; ProductRights=42.0; OtherAssets=8.0; TradeRecovery=8.0; CureCosts=13.0; TradeClaims=24.0; EmployeeLeaseTax=16.0; Administration=12.0 }
$historical = @(
    @{ Fiscal=2023; EBIT=-165.804; OpenEquity=420.278; CloseEquity=397.273 },
    @{ Fiscal=2024; EBIT=-193.195; OpenEquity=397.273; CloseEquity=413.640 },
    @{ Fiscal=2025; EBIT=-303.631; OpenEquity=413.640; CloseEquity=174.135 }
)

$stub = $bridge.RemainingDays / 365
$actualDays = ($valuationDate - $advanceDate).Days
$openingPik = $bridge.Draw * $loanRate * 0.5 * $actualDays / 365
$openingDebt = $bridge.Draw + $openingPik
$liquidAtValuation = $september.Liquid + $bridge.Draw + $bridge.Equity - $bridge.Payoff - $bridge.Fees - $bridge.Q4CashUse * ($bridge.DaysElapsed / $bridge.QuarterDays)
$excessAssets = $liquidAtValuation - $cashFloorAtValuation + $caspianRealizable
$openingDeferred = $september.Deferred - $bridge.Q4Collab * ($bridge.DaysElapsed / $bridge.QuarterDays)

function Get-OperatingTotals($state) {
    $assets = $state.Reserve + $state.Receivables + $state.Inventory + $state.Prepaids + $state.PPandE + $state.ROU + $state.OtherAssets
    $opLiabilities = $state.PayablesAccruals + $state.Lease + $state.OtherLiabilities + $state.Deferred
    @{ Assets=$assets; OperatingLiabilities=$opLiabilities; WorkingCapital=($state.Receivables + $state.Inventory + $state.Prepaids - $state.PayablesAccruals) }
}

function Get-BusinessForecast($id, $row, $period) {
    $salvage = [double]$row.Salvage
    $frontline = [double]$row.Front
    $solidCourses = [double]$row.Solid
    $us = $salvage * [double]$row.SalPrice + $frontline * [double]$row.FrontPrice
    $solid = $solidCourses * [double]$row.SolidPrice
    $royalty = [double]$row.Foreign * $royaltyRateExUS
    $rd = [double]$row.Rd
    $field = [double]$row.Field
    $overhead = [double]$row.Overhead
    $sbc = [double]$row.Sbc
    $recognition = [double]$row.Earned
    if ($period -eq 1) {
        $q4Slice = $bridge.RemainingDays / $bridge.QuarterDays
        $us = (1 - $stub) * $us + $bridge.Q4Sales * $q4Slice
        $salvage = (1 - $stub) * $salvage + $bridge.Q4Sales * $q4Slice / [double]$row.SalPrice
        $rd = (1 - $stub) * $rd + $bridge.Q4RD * $q4Slice
        $field = (1 - $stub) * $field + $bridge.Q4Field * $q4Slice
        $overhead = (1 - $stub) * $overhead + $bridge.Q4Other * $q4Slice
        $sbc = (1 - $stub) * $sbc + $bridge.Q4SBC * $q4Slice
        $recognition = (1 - $stub) * $recognition + $bridge.Q4Collab * $q4Slice
    }
    $rateIndex = [math]::Min($period - 1, $programCostRate.Count - 1)
    $amlCost = $us * $programCostRate[$rateIndex]
    $cogs = $amlCost + $solid * $solidCostRate + $royalty * $royaltyCostRate
    if ($id -eq 'H' -and $period -ge 3) { $cogs += ($us+$royalty) * $reversionRoyalty }
    $amlFraction = if ($id -eq 'D') { $us / [math]::Max(1.0, $us + $solid) } else { 1.0 }
    $eligibleField = $field * $amlFraction * 0.90
    $partnerCost = $eligibleField * $partnerFieldCostRatio
    $shareExpense = if (($id -eq 'H' -and $period -ge 3) -or $us -eq 0) { 0.0 } else { ($us - $amlCost - $eligibleField + $partnerCost) * $usSharing }
    if ($id -in $usShareExpiryCases -and $valuationDate.AddYears($period - 1) -ge $usShareExpiry) {
        # Kura bears the modeled cost of replacing partner field capacity.
        $field += $partnerCost
        $shareExpense = 0.0
    }
    [pscustomobject]@{ US=$us; Solid=$solid; Royalty=$royalty; Revenue=($us+$solid+$royalty); Salvage=$salvage; Front=$frontline; SolidCourses=$solidCourses; Foreign=[double]$row.Foreign; COGS=$cogs; RD=$rd; Field=$field; Overhead=$overhead; SBC=$sbc; ShareExpense=$shareExpense; ScheduledRelease=$recognition; Milestone=[double]$row.Milestone; Draw=[double]$row.Draw; Payoff=[bool][int]$row.Payoff }
}

function Get-TaxCharge($ledger, $taxEBIT, $da, $interest, $year) {
    $deductibleInterest = [math]::Min($interest + $ledger.PriorInterest, [math]::Max(0.0, ($taxEBIT + $da) * $taxOpening.InterestLimit))
    $ledger.PriorInterest += $interest - $deductibleInterest
    $taxable = $taxEBIT - $deductibleInterest
    if ($year -ge 2034 -and $year -le 2038) { $ledger.StateNOL = [math]::Max(0.0, $ledger.StateNOL - $taxOpening.StateExpiryAnnual) }
    if ($taxable -le 0) {
        $ledger.FederalNOL -= $taxable
        $ledger.StateNOL -= $taxable
        return $taxOpening.MinimumStateTax
    }
    $stateNolUsed = [math]::Min($ledger.StateNOL, $taxable * $taxOpening.NOLUse)
    $ledger.StateNOL -= $stateNolUsed
    $stateGross = ($taxable - $stateNolUsed) * $stateRate
    $stateCreditUsed = [math]::Min($ledger.StateCredits, [math]::Min($stateGross * 0.60, $taxOpening.StateCreditAnnual))
    $ledger.StateCredits -= $stateCreditUsed
    $stateTax = [math]::Max($taxOpening.MinimumStateTax, $stateGross - $stateCreditUsed)
    $fedTaxable = [math]::Max(0.0, $taxable - $stateTax)
    $fedNolUsed = [math]::Min($ledger.FederalNOL, $fedTaxable * $taxOpening.NOLUse)
    $ledger.FederalNOL -= $fedNolUsed
    $fedGross = ($fedTaxable - $fedNolUsed) * $federalRate
    $fedCreditUsed = [math]::Min($ledger.FederalCredits, [math]::Min($fedGross * 0.75, $taxOpening.FederalCreditAnnual))
    $ledger.FederalCredits -= $fedCreditUsed
    return $stateTax + $fedGross - $fedCreditUsed
}

function Get-LoanYear($cohorts, $begin, $end, $newDraw, $paidRoyalties, $payoff, $noBorrowing, $refinanceKeep) {
    $debtOpen = 0.0
    $funded = 0.0
    $interest = 0.0
    $pik = 0.0
    $days = ($end - $begin).Days
    $refiFraction = [math]::Min(1.0, [math]::Max(0.0, ($end - $refiDate).Days / $days))
    foreach ($cohort in $cohorts) {
        $debtOpen += $cohort.Balance
        $funded += $cohort.Funded
        $interest += $cohort.Balance * ($loanRate * (1-$refiFraction) + $refiRate*$refiFraction)
        $pikFraction = [math]::Min(1.0, [math]::Max(0.0, ($cohort.Advance.AddYears(3) - $begin).Days / $days))
        $capitalized = if ($noBorrowing -or $payoff) { 0.0 } else { 0.5 * $loanRate * $cohort.Balance * $pikFraction }
        $cohort.Balance += $capitalized
        $pik += $capitalized
    }
    if ($noBorrowing) { $newDraw = 0.0 }
    if ($newDraw -gt 0) {
        $cohorts.Add(@{ Advance=$end; Funded=$newDraw; Balance=$newDraw })
        $funded += $newDraw
    }
    $refinance = $begin -lt $refiDate -and $end -ge $refiDate -and -not $payoff -and $debtOpen -gt 0
    $charge = if ($refinance) { $funded * $endCharge } else { 0.0 }
    $repayment = 0.0
    if ($refinance -and $refinanceKeep -lt 1) {
        foreach ($cohort in $cohorts) {
            $repayment += $cohort.Balance * (1.0-$refinanceKeep)
            $cohort.Balance *= $refinanceKeep
        }
    }
    if ($payoff) {
        $repayment = $debtOpen + $pik + $newDraw
        $charge = $earlyCharge * $funded
        $cohorts.Clear()
    }
    $nextDebt = $debtOpen + $newDraw + $pik - $repayment
    @{ Opening=$debtOpen; NewDraw=$newDraw; Interest=$interest; PIK=$pik; Charges=$charge; PrincipalRepayment=$repayment; Closing=$nextDebt; RoyaltyBalance=([math]::Max(0.0, $funded*$royaltyRates.Cap - $paidRoyalties)); Refi=$refinance }
}

function Invoke-Outcome($id, $rate, $noBorrowing, $peak) {
    $scenario = $scenarioInput[$id]
    $refinanceKeep = if ($scenario.ContainsKey('RefinanceKeep')) { $scenario.RefinanceKeep } else { 1.0 }
    $rows = @($scenario.Data | ConvertFrom-Csv)
    $state = $openingOperations.Clone()
    $state.Reserve = $cashFloorAtValuation
    $state.Deferred = $openingDeferred
    $openingTotals = Get-OperatingTotals $state
    $bookEquity = $openingTotals.Assets - $openingTotals.OperatingLiabilities - $openingDebt
    $loanCohorts = [System.Collections.Generic.List[hashtable]]::new()
    $loanCohorts.Add(@{ Advance=$advanceDate; Funded=$bridge.Draw; Balance=$openingDebt })
    $paidRoyalties = 0.0
    $participationEnded = $false
    $ledger = $taxOpening.Clone()
    $liquidity = $liquidAtValuation
    $ownerSupportTotal = 0.0
    $pv = 0.0
    $schedule = [System.Collections.Generic.List[object]]::new()
    $lastRevenue = 0.0

    for ($period = 1; $period -le $rows.Count; $period++) {
        $begin = $valuationDate.AddYears($period - 1)
        $end = $valuationDate.AddYears($period)
        $plan = Get-BusinessForecast $id $rows[$period - 1] $period
        $opening = $state
        $priorTotals = Get-OperatingTotals $opening
        $draw = Get-LoanYear $loanCohorts $begin $end $plan.Draw $paidRoyalties $plan.Payoff $noBorrowing $refinanceKeep
        $royaltyPayment = 0.0
        if (-not $participationEnded) {
            $royaltyFraction = [math]::Min(1.0, [math]::Max(0.0, ($end - $royaltyStart).Days / ($end - $begin).Days))
            $eligibleRoyalty = $royaltyFraction * ($royaltyRates.FirstTier * [math]::Min(250.0, $plan.US) + $royaltyRates.UpperTier * [math]::Max(0.0, $plan.US - 1000))
            $royaltyPayment = [math]::Min($draw.RoyaltyBalance, $eligibleRoyalty)
            if ($end -ge $royaltyEnd -or $plan.Payoff) {
                $royaltyPayment = $draw.RoyaltyBalance
                $participationEnded = $true
            }
        }
        $paidRoyalties += $royaltyPayment
        $cashCosts = $plan.COGS + $plan.RD + $plan.Field + $plan.Overhead
        $capex = if ($id -eq 'G' -and $period -ge 4) { 0.08 } else { 0.35 + 0.012 * $plan.RD + 0.003 * ($plan.US + $plan.Solid) }
        $da = 0.22 * $opening.PPandE
        $prepaids = 0.055 * ($plan.RD + $plan.Field + $plan.Overhead)
        $receivables = ($plan.US+$plan.Solid)*$wcDays.ProductAR/365 + $plan.Royalty*$wcDays.RoyaltyAR/365
        $inventory = (0.04*$plan.US+0.08*$plan.Solid) * $wcDays.Inventory/365
        $payables = 0.18*$plan.RD + 0.17*($plan.Field+$plan.Overhead) + 0.15*$plan.COGS + 0.025*$plan.US
        if ($null -ne $peak -and $period -ge $peak.Period) {
            $scale = $plan.Revenue / $peak.RecurringRevenue
            $capex = $peak.Capex * $scale
            $da = $peak.DA * $scale
            $prepaids = $peak.Prepaids * $scale
            $receivables = $peak.AR * $scale
            $inventory = $peak.Inventory * $scale
            $payables = $peak.Payables * $scale
        }
        $deferredRelease = [math]::Min($opening.Deferred + $plan.Milestone, $plan.ScheduledRelease)
        $leaseClose = 0.0
        $rightOfUseClose = 0.0
        if ($period -lt $leasePayments.Count -and -not ($id -eq 'G' -and $period -ge 4)) {
            $leaseClose = [math]::Max(0.0, $opening.Lease*(1+$leaseDiscountRate) - $leasePayments[$period-1])
            $rightOfUseClose = [math]::Max(0.0, $opening.ROU - 0.96)
        }
        $state = @{
            Reserve=[math]::Min(65.0, [math]::Max(2.0, 0.115*$cashCosts)); Receivables=$receivables; Inventory=$inventory
            Prepaids=$prepaids; PPandE=($opening.PPandE+$capex-$da); ROU=$rightOfUseClose
            Lease=$leaseClose; PayablesAccruals=$payables
            OtherAssets=([math]::Max(0.25, $opening.OtherAssets*0.82 + 0.0015*$plan.Revenue)); OtherLiabilities=[math]::Max(0.10, $opening.OtherLiabilities*0.82)
            Deferred=($opening.Deferred+$plan.Milestone-$deferredRelease)
        }
        $endTotals = Get-OperatingTotals $state
        $leaseChange = ($state.ROU-$state.Lease) - ($opening.ROU-$opening.Lease)
        $otherInvestment = $state.Reserve-$opening.Reserve + $state.OtherAssets-$opening.OtherAssets - ($state.OtherLiabilities-$opening.OtherLiabilities) + $leaseChange
        $wcInvestment = $endTotals.WorkingCapital-$priorTotals.WorkingCapital + $opening.Deferred-$state.Deferred
        $investment = $capex - $da + $wcInvestment + $otherInvestment
        $operatingEBIT = $plan.Revenue - $cashCosts - $plan.SBC - $plan.ShareExpense - $da + $leaseChange
        $peakAdjustment = 0.0
        if ($null -ne $peak -and $period -ge $peak.Period) {
            $peakAdjustment = $peak.OperatingMargin * $plan.Revenue - $operatingEBIT
            $operatingEBIT += $peakAdjustment
        }
        $accrualRevenue = $plan.Revenue + $deferredRelease
        $ebit = $operatingEBIT + $deferredRelease
        $financeExpense = $draw.Interest + $draw.Charges + $royaltyPayment
        $tax = Get-TaxCharge $ledger ($operatingEBIT + $plan.Milestone - $draw.Charges - $royaltyPayment) $da $draw.Interest $end.Year
        $netIncome = $ebit - $financeExpense - $tax
        $netBorrowing = $draw.NewDraw+$draw.PIK-$draw.PrincipalRepayment
        $ownerCash = $netIncome-$investment+$netBorrowing
        $bookEquity += $netIncome - $ownerCash
        $gap = $endTotals.Assets - $endTotals.OperatingLiabilities - $draw.Closing - $bookEquity
        if ([math]::Abs($gap) -gt 0.000001) { throw "Balance sheet does not balance for $id period $period ($gap)." }
        $liquidity += $ownerCash + $state.Reserve - $opening.Reserve
        $support = [math]::Max(0.0, $state.Reserve - $liquidity)
        $liquidity += $support
        $ownerSupportTotal += $support
        $discountedCash = $ownerCash / [math]::Pow(1+$rate, $period)
        $pv += $discountedCash
        $schedule.Add([pscustomobject]@{
            ID=$id; Period=$period; Date=$end.ToString('yyyy-MM-dd'); SalvageCourses=$plan.Salvage; FrontlineCourses=$plan.Front; SolidCourses=$plan.SolidCourses; ForeignSales=$plan.Foreign
            USAML=$plan.US; Solid=$plan.Solid; Royalty=$plan.Royalty; RecurringRevenue=$plan.Revenue; AccrualRevenue=$accrualRevenue; CollaborationRelease=$deferredRelease; MilestoneCash=$plan.Milestone
            Growth=$(if ($lastRevenue -gt 0) { $plan.Revenue/$lastRevenue-1 }); COGS=$plan.COGS; RD=$plan.RD; CashField=$plan.Field; CashOverhead=$plan.Overhead; SBC=$plan.SBC; KyowaCharge=$plan.ShareExpense
            LeaseAdjustment=$leaseChange; PeakAdjustment=$peakAdjustment; DA=$da; EBIT=$ebit; OperatingEBIT=$operatingEBIT; OperatingMargin=$operatingEBIT/$plan.Revenue; AccrualMargin=$ebit/$accrualRevenue
            OpeningDebt=$draw.Opening; GrossDraw=$draw.NewDraw; PIK=$draw.PIK; PrincipalPayment=$draw.PrincipalRepayment; Refinance=$draw.Refi; Interest=$draw.Interest; LoanFees=$draw.Charges; LenderRoyalty=$royaltyPayment
            Tax=$tax; NetIncome=$netIncome; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PV=$discountedCash
            OperatingCash=$state.Reserve; AR=$state.Receivables; Inventory=$state.Inventory; Prepaids=$state.Prepaids; PPandE=$state.PPandE; RightOfUse=$state.ROU; OtherAssets=$state.OtherAssets; Payables=$state.PayablesAccruals
            Lease=$state.Lease; OtherLiabilities=$state.OtherLiabilities; Deferred=$state.Deferred; EndingDebt=$draw.Closing; TotalOperatingAssets=$endTotals.Assets; TotalOperatingLiabilities=$endTotals.OperatingLiabilities
            BookEquity=$bookEquity; BalanceGap=$gap; MemoCash=$liquidity; OwnerSupport=$support; FederalNOL=$ledger.FederalNOL; StateNOL=$ledger.StateNOL; FederalCredit=$ledger.FederalCredits; StateCredit=$ledger.StateCredits
        })
        $lastRevenue = $plan.Revenue
    }

    $last = $schedule[$schedule.Count - 1]
    $terminalRevenue = $last.RecurringRevenue * (1+$growth)
    $terminalEbit = $terminalRevenue * $last.OperatingMargin
    $terminalNopat = $terminalEbit * (1-$normalTaxRate)
    $terminalInterest = $last.EndingDebt * $refiRate
    $terminalNetIncome = ($terminalEbit-$terminalInterest)*(1-$normalTaxRate)
    $returnOnNewCapital = $rate
    $terminalInvestment = $growth/$returnOnNewCapital*$terminalNopat
    $terminalLeverage = if ($noBorrowing) { 0.0 } else { $leverage }
    $terminalBorrowing = $terminalLeverage*$terminalInvestment
    $terminalOwnerCash = $terminalNetIncome-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalOwnerCash/($rate-$growth)
    $pvTerminal = $terminalValue/[math]::Pow(1+$rate, $schedule.Count)
    $rawEquity = $pv+$pvTerminal+$excessAssets
    [pscustomobject]@{
        ID=$id; Name=$scenario.Name; Probability=$scenario.Probability; Schedule=$schedule; Periods=$schedule.Count; P5=$schedule[4].RecurringRevenue; P10=$schedule[9].RecurringRevenue
        P5Gap=$schedule[4].RecurringRevenue/$scenario.Target[0]-1; P10Gap=$schedule[9].RecurringRevenue/$scenario.Target[1]-1; EndingGrowth=$last.Growth; EndingMargin=$last.OperatingMargin
        PVExplicit=$pv; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; NOPAT=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNetIncome=$terminalNetIncome
        R=$returnOnNewCapital; ReinvestShare=$growth/$returnOnNewCapital; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        Excess=$excessAssets; RawEquity=$rawEquity; RawPerShare=$rawEquity/$shares; Price=[math]::Max(0.0,$rawEquity)/$shares; OwnerSupport=$ownerSupportTotal
    }
}

function Get-Failure($rate, $noBorrowing) {
    $rescueDraw = if ($noBorrowing) { 0.0 } else { $default.RescueDraw }
    $cohorts = [System.Collections.Generic.List[hashtable]]::new()
    $cohorts.Add(@{ Advance=$advanceDate; Funded=$bridge.Draw; Balance=$openingDebt })
    $cashInterest = 0.0
    $capitalizedDebt = $openingDebt
    for ($period = 1; $period -le $default.Resolution; $period++) {
        $advance = if ($period -eq 1) { $rescueDraw } else { 0.0 }
        $claim = Get-LoanYear $cohorts ($valuationDate.AddYears($period-1)) ($valuationDate.AddYears($period)) $advance 0.0 $false $noBorrowing 1.0
        $cashInterest += $claim.Interest - $claim.PIK
        $capitalizedDebt = $claim.Closing
    }
    $cashBeforeAccrual = $liquidAtValuation + $default.PartnerCash + $rescueDraw - ($default.Uses | Measure-Object -Sum).Sum - $cashInterest
    $cash = [math]::Max(0.0, $cashBeforeAccrual)
    $cashShortfall = [math]::Max(0.0, -$cashBeforeAccrual)
    $assets = $cash+$caspianRealizable+$default.ProductRights+$default.OtherAssets+$default.TradeRecovery
    $royaltyClaim = ($bridge.Draw+$rescueDraw)*$royaltyRates.Cap
    $financeClaims = $capitalizedDebt + $royaltyClaim + ($bridge.Draw+$rescueDraw)*$earlyCharge
    $claims = $financeClaims+$default.CureCosts+$default.TradeClaims+$default.EmployeeLeaseTax+$default.Administration+$cashShortfall
    $raw = $assets-$claims
    $pv = $raw/[math]::Pow(1+$rate,$default.Resolution)
    [pscustomobject]@{ ID='F'; Name='Financing Restructuring'; Probability=$default.Probability; Cash=$cash; CashInterestBeforeResolution=$cashInterest; Assets=$assets; Principal=$capitalizedDebt; RoyaltyClaim=$royaltyClaim; FinanceClaims=$financeClaims; Claims=$claims; ResolutionEquity=$raw; RawEquity=$pv; RawPerShare=$pv/$shares; Price=[math]::Max(0.0,$pv)/$shares }
}

$valuation = [System.Collections.Generic.List[object]]::new()
$forecasts = [System.Collections.Generic.List[object]]::new()
$schedules = [System.Collections.Generic.List[object]]::new()
$checks = [System.Collections.Generic.List[object]]::new()
foreach ($id in $scenarioInput.Keys) {
    $base = Invoke-Outcome $id $discountRate $false $null
    $lower = Invoke-Outcome $id ($discountRate - [decimal]0.01) $false $null
    $higher = Invoke-Outcome $id ($discountRate + [decimal]0.01) $false $null
    $debtFreeGrowth = Invoke-Outcome $id $discountRate $true $null
    $peak = $base.Schedule | Sort-Object @{ Expression='OperatingMargin'; Descending=$true },Period | Select-Object -First 1
    $peakHold = Invoke-Outcome $id $discountRate $false $peak
    $forecasts.Add($base)
    foreach ($entry in $base.Schedule) { $schedules.Add($entry) }
    $valuation.Add([pscustomobject]@{ ID=$id; Name=$base.Name; Probability=$base.Probability; Price=$base.Price; Raw=$base.RawPerShare; Lower=$lower.Price; Upper=$higher.Price; NoNewDebt=$debtFreeGrowth.Price; Peak=$peakHold.Price; PeakPeriod=$peak.Period; PeakMargin=$peak.OperatingMargin })
    if ([math]::Abs($base.P5Gap) -gt 0.25 -or [math]::Abs($base.P10Gap) -gt 0.25) { throw "Research revenue size variance exceeds 25% in $id." }
    if ([math]::Abs($base.EndingGrowth-$growth) -gt 0.02) { throw "Final recurring growth misses terminal convergence in $id." }
    $checks.Add([pscustomobject]@{ ID=$id; P5=$base.P5; P10=$base.P10; P5Gap=$base.P5Gap; P10Gap=$base.P10Gap; FinalGrowth=$base.EndingGrowth; EndingMargin=$base.EndingMargin; OwnerSupport=$base.OwnerSupport })
}
$failure = Get-Failure $discountRate $false
$valuation.Add([pscustomobject]@{ ID='F'; Name=$failure.Name; Probability=$failure.Probability; Price=$failure.Price; Raw=$failure.RawPerShare; Lower=(Get-Failure ($discountRate-[decimal]0.01) $false).Price; Upper=(Get-Failure ($discountRate+[decimal]0.01) $false).Price; NoNewDebt=(Get-Failure $discountRate $true).Price; Peak=$failure.Price; PeakPeriod=$null; PeakMargin=$null })
$totalProbability = [decimal]0
$weightedValue = 0.0
foreach ($item in $valuation) { $totalProbability += $item.Probability; $weightedValue += [double]$item.Probability * $item.Price }
if ($totalProbability -ne 1) { throw 'Probabilities do not sum exactly to one.' }

$schedules | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedule.csv')
$forecasts | Select-Object * -ExcludeProperty Schedule | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-terminal.csv')
$valuation | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-valuations.csv')
$failure | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-recovery.csv')

[pscustomobject]@{ Date=$valuationDate; Rate=$discountRate; Treasury=$treasury; ERP=$equityRiskPremium; Growth=$growth; DilutedMillions=$shares; GrossLiquid=$liquidAtValuation; MinimumCash=$cashFloorAtValuation; ExcessAssets=$excessAssets; L=$leverage; OpenDebt=$openingDebt; OpenDeferred=$openingDeferred; NormalTax=$normalTaxRate; PWeighted=$weightedValue } | Format-List
$historical | ForEach-Object { [pscustomobject]@{ FY=$_.Fiscal; GrossFundedROIC=($_.EBIT/(($_.OpenEquity+$_.CloseEquity)/2+10)) } } | Format-Table -AutoSize
$checks | Format-Table -AutoSize
$forecasts | Select-Object ID,Periods,PVExplicit,TerminalRevenue,NOPAT,TerminalInterest,TerminalNetIncome,TerminalInvestment,TerminalBorrowing,TerminalOwnerCash,PVTerminal,RawEquity | Format-Table -AutoSize
$failure | Format-List
$valuation | Format-Table -AutoSize

