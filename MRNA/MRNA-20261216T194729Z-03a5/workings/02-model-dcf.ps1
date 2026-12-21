param([string]$Assumption = '', [decimal]$Value = 0, [switch]$Screen, [switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD millions, millions of shares/doses, thousands of therapy courses and USD thousands per course.
# Valuation date 2026-12-16. December 15 Treasury curve (latest posted) and December 1 Damodaran.
$riskFree = 0.0484d
$equityPremium = 0.0462d
$shares = 428.620975d
$septemberLiquidity = 7976d
$decemberLiquidity = 8150d
$minimumCash = 500d
$unavailableCash = 50d
$debtOpening = 3627d
$bookEquity = 6837d
$bookDebt = 3576d  # 591 term + 2958 notes + 27 finance leases
$bookInvestedCapital = $bookEquity + $bookDebt - ($septemberLiquidity - $minimumCash - $unavailableCash)
$bookL = $bookDebt / $bookInvestedCapital
$debtSecured = 600d
$debtConvert = 3000d
$debtLease = 27d
$securedRate = 0.0848d
$sixthYearNoteInterestFraction = 290d / 365d
$operatingLeaseAsset = 680d
$operatingLeaseLiability = 646d
$assetAtStart = 2010d
$intangibleAtStart = 90d
$startingNwc = [ordered]@{ AR=520d; Inventory=230d; Other=285d; AP=245d; Accrued=525d; Deferred=315d }
$federalRate = 0.21d
$stateRate = 0.03d
$foreignRate = 0.24d
$usProfitShare = 0.78d
$foreignMinimum = 0.010d
$nolUsageCap = 0.80d
$startingCredit = 85d
$allianceShare = 0.50d
$probabilities = [ordered]@{ A=0.40d; B=0.30d; C=0.15d; D=0.07d; E=0.05d; F=0.03d }
$names = @{ A='Melanoma Franchise'; B='Oncology Expansion'; C='Vaccine Specialist'; D='Access Fracture'; E='Metabolic Franchise'; F='Creditor Restructuring' }
$size5 = @{ A=3900d; B=6200d; C=2800d; D=1300d; E=3000d }
$size10 = @{ A=4600d; B=10000d; C=3200d; D=1500d; E=3500d }
$fadeYear = 7
$fiscal26Revenue = 1944d * 1.20d
$q4Revenue = $fiscal26Revenue - 1847d
$stubDays = 15d
$stubWeight = $stubDays / 365d
$stubRevenue = $q4Revenue * $stubDays / 92d
$stubOtherRevenue = 5d
$stubCogs = 33d
$stubResearch = 103d
$stubSga = 39d
$stubSbc = 17d
$stubDa = 9d
$stubCapex = 9d

# Baseline is retained for the first ranking. The verified case is the default at the bottom.
$baseInputs = [ordered]@{
    G=0.025d; MelVolume=1d; LungVolume=1d; OncologyPrice=90d; OncologyUnitCost=22d;
    VaccineVolume=1d; VaccinePrice=1d; SustainingRD=1d; SellingCost=1d; OncologyCapex=1d;
    WorkingCapital=1d; RefinancingRate=0.069d; StartingNol=4950d; LegalCash=325d;
    DecemberLiquidity=8150d; RareVolume=1d; OtherInvestment=1d; FluPremium=0d
}
# Market checks: 15% lower non-melanoma course ramp, and a $17 initially/$12 mature flu premium
# versus the initial blended standalone flu price after identifying its distinct CMS payment line.
$verifiedAdjustments = @{ LungVolume=0.85d; FluPremium=1d }
$ranges = [ordered]@{
    G=@(0.015d,0.035d); MelVolume=@(0.65d,1.30d); LungVolume=@(0.55d,1.35d);
    OncologyPrice=@(62d,120d); OncologyUnitCost=@(14d,37d); VaccineVolume=@(0.79d,1.16d);
    VaccinePrice=@(0.84d,1.08d); SustainingRD=@(0.82d,1.22d); SellingCost=@(0.87d,1.19d);
    OncologyCapex=@(0.70d,1.40d); WorkingCapital=@(0.65d,1.50d); RefinancingRate=@(0.055d,0.087d);
    StartingNol=@(4100d,5700d); LegalCash=@(0d,650d); DecemberLiquidity=@(7950d,8350d);
    RareVolume=@(0.60d,1.25d); OtherInvestment=@(0.65d,1.50d)
}

# Vaccine drivers by period, before outcome-specific intensity and the 2026 stub splice.
$eligibleUS = @(120d,121d,122d,123d,124d,125d,126d,127d,128d,129d)
$covidUptake = @(0.213d,0.206d,0.203d,0.199d,0.193d,0.190d,0.190d,0.190d,0.190d,0.190d)
$covidShare = @(0.41d,0.41d,0.41d,0.41d,0.41d,0.41d,0.41d,0.41d,0.41d,0.41d)
$covidUSPrice = @(115d,113d,111d,109d,107d,105d,103d,102d,101d,102d)
$governmentDoses = @(10.5d,9.8d,9.2d,9d,9.2d,9.4d,9.5d,9.4d,9.1d,9.2d)
$governmentPrice = @(68d,66d,64d,63d,62d,61d,60d,60d,60d,61d)
$foreignCommercialDoses = @(4.7d,4.5d,4.4d,4.4d,4.5d,4.6d,4.7d,4.8d,4.9d,5d)
$foreignCommercialPrice = @(44d,43d,42d,41d,40d,39d,38d,38d,37d,37d)
$fluDoses = @(7.5d,9.6d,11.8d,13.4d,14.8d,16d,17d,18d,18.6d,19d)
$fluPrice = @(33d,32d,31d,30d,29d,28d,27d,27d,27d,27d)
$fluPremium = @(17d,17d,16d,15d,14d,13d,12d,12d,12d,12d)
$combinationDoses = @(2.1d,3.1d,4.5d,5.8d,7.2d,8.3d,9.0d,9.6d,10d,10.3d)
$combinationPrice = @(63d,61d,59d,57d,56d,55d,54d,54d,54d,54d)
$rsvDoses = @(0.60d,0.68d,0.80d,0.94d,1.10d,1.22d,1.32d,1.41d,1.48d,1.55d)
$rsvPrice = @(130d,125d,120d,115d,111d,108d,106d,105d,105d,105d)
$vaccinePackCost = @(14d,10d,8d,10d,16d,19d) # US COVID, public COVID, commercial ex-US COVID, flu, combo, RSV
$vaccineRoyalties = 0.047d
$blackstone = 0.023d
$coursePriceCurve = @(1d,1.06d,1.06d,1.05d,1.04d,1.025d,1.01d,1d,1d,1d)
$courseCostCurve = @(1.50d,1.50d,1.40d,1.30d,1.21d,1.14d,1.08d,1.04d,1.02d,1d)
$rareNetPrice = @(275d,275d,270d,266d,262d,258d,255d,252d,250d,250d)
$rareUnitCost = 64d

# USDm annual drivers except vaccine multipliers and thousands of courses/patient-years.
$commonOther = @(110d,106d,104d,101d,100d,100d,100d,100d,101d,103d)
$zero = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
$cases = @{
    A=@{ Vaccine=@(1d,1d,1d,1d,1.02d,1.02d,1.01d,1d,1d,1d); Mel=@(0d,3d,10d,19d,26d,31d,34d,35d,36d,37d); Lung=$zero; Rare=$zero; Other=$commonOther;
        VaccineFixed=@(327d,295d,273d,254d,238d,225d,212d,202d,200d,202d); OncoFixed=@(60d,78d,88d,93d,95d,97d,98d,98d,99d,100d);
        Rv=@(970d,845d,720d,645d,575d,539d,510d,493d,488d,491d); Ro=@(1180d,1185d,1110d,1030d,820d,710d,640d,602d,598d,605d); Rx=@(550d,505d,425d,347d,260d,235d,220d,210d,207d,207d);
        Sga=@(1010d,1050d,1055d,1010d,925d,870d,825d,791d,793d,803d); Sbc=@(415d,417d,413d,407d,398d,393d,389d,388d,390d,397d);
        Dap=@(205d,214d,225d,237d,245d,250d,255d,260d,265d,270d); Dai=@(35d,33d,28d,22d,21d,20d,20d,20d,20d,20d);
        BaseCap=@(155d,155d,157d,160d,166d,174d,183d,189d,195d,201d); GrowthCap=@(125d,170d,185d,190d,181d,181d,187d,203d,218d,238d);
        OtherInv=@(26d,32d,34d,32d,28d,26d,24d,24d,25d,26d); Draw=400d; SecuredRoll=1d; NotesRoll=1d }
    B=@{ Vaccine=@(1d,1d,1d,1.03d,1.05d,1.06d,1.07d,1.07d,1.07d,1.07d); Mel=@(0d,4d,12d,21d,26d,31d,36d,39d,41d,42d); Lung=@(0d,0d,3d,21d,45d,66d,87d,99d,106d,111d); Rare=$zero; Other=$commonOther;
        VaccineFixed=@(327d,295d,273d,254d,241d,231d,224d,219d,222d,225d); OncoFixed=@(60d,87d,105d,127d,145d,166d,189d,203d,218d,228d);
        Rv=@(970d,845d,743d,670d,631d,618d,615d,620d,626d,636d); Ro=@(1180d,1295d,1438d,1555d,1614d,1638d,1632d,1610d,1578d,1590d); Rx=@(550d,552d,495d,415d,365d,325d,296d,272d,265d,268d);
        Sga=@(1010d,1090d,1220d,1360d,1450d,1500d,1560d,1585d,1600d,1620d); Sbc=@(415d,440d,477d,534d,581d,621d,655d,680d,700d,723d);
        Dap=@(205d,231d,268d,310d,357d,402d,450d,490d,517d,535d); Dai=@(35d,33d,30d,27d,26d,26d,26d,27d,28d,28d);
        BaseCap=@(155d,162d,178d,191d,216d,241d,260d,275d,291d,310d); GrowthCap=@(125d,255d,365d,435d,505d,535d,570d,590d,628d,670d);
        OtherInv=@(26d,35d,46d,52d,55d,55d,58d,62d,66d,68d); Draw=400d; SecuredRoll=1d; NotesRoll=1d }
    C=@{ Vaccine=@(1d,1d,1.02d,1.05d,1.05d,1.06d,1.07d,1.07d,1.07d,1.07d); Mel=$zero; Lung=$zero; Rare=$zero; Other=$commonOther;
        VaccineFixed=@(327d,288d,251d,231d,219d,207d,200d,203d,205d,209d); OncoFixed=@(60d,42d,12d,0d,0d,0d,0d,0d,0d,0d);
        Rv=@(970d,812d,672d,595d,560d,539d,519d,511d,511d,518d); Ro=@(1180d,720d,165d,35d,10d,0d,0d,0d,0d,0d); Rx=@(550d,420d,300d,230d,220d,221d,225d,229d,231d,234d);
        Sga=@(1010d,870d,730d,655d,629d,622d,620d,626d,634d,642d); Sbc=@(415d,365d,310d,273d,252d,243d,236d,234d,234d,238d);
        Dap=@(205d,200d,190d,183d,179d,177d,176d,175d,176d,177d); Dai=@(35d,30d,23d,17d,15d,15d,15d,15d,15d,15d);
        BaseCap=@(155d,145d,145d,155d,175d,195d,225d,246d,277d,300d); GrowthCap=@(115d,60d,20d,0d,0d,0d,0d,0d,0d,0d);
        OtherInv=@(23d,19d,16d,15d,16d,18d,19d,20d,22d,23d); Draw=0d; SecuredRoll=0.50d; NotesRoll=0.40d }
    D=@{ Vaccine=@(1d,0.81d,0.65d,0.54d,0.51d,0.51d,0.50d,0.50d,0.50d,0.50d); Mel=$zero; Lung=$zero; Rare=$zero; Other=@(110d,95d,75d,60d,50d,50d,50d,50d,50d,50d);
        VaccineFixed=@(320d,255d,180d,145d,121d,113d,108d,108d,110d,112d); OncoFixed=@(60d,24d,0d,0d,0d,0d,0d,0d,0d,0d);
        Rv=@(770d,540d,300d,245d,235d,232d,229d,229d,231d,235d); Ro=@(725d,180d,15d,0d,0d,0d,0d,0d,0d,0d); Rx=@(387d,235d,137d,101d,92d,90d,89d,89d,90d,92d);
        Sga=@(810d,620d,460d,387d,349d,341d,334d,332d,335d,340d); Sbc=@(345d,280d,223d,178d,155d,146d,143d,140d,140d,141d);
        Dap=@(205d,201d,192d,167d,144d,124d,108d,100d,96d,95d); Dai=@(35d,28d,20d,12d,9d,9d,9d,9d,9d,9d);
        BaseCap=@(138d,96d,65d,72d,88d,101d,117d,130d,140d,150d); GrowthCap=@(50d,15d,0d,0d,0d,0d,0d,0d,0d,0d);
        OtherInv=@(12d,8d,7d,7d,8d,9d,9d,9d,10d,10d); Draw=0d; SecuredRoll=0d; NotesRoll=0.10d }
    E=@{ Vaccine=@(1d,0.98d,0.94d,0.90d,0.88d,0.87d,0.86d,0.85d,0.84d,0.84d); Mel=$zero; Lung=$zero;
        Rare=@(0d,0.12d,0.58d,1.39d,2.27d,2.74d,3.20d,3.50d,3.67d,3.80d); Other=$commonOther;
        VaccineFixed=@(327d,288d,246d,222d,208d,194d,185d,177d,177d,179d); OncoFixed=@(60d,44d,14d,0d,0d,0d,0d,0d,0d,0d);
        Rv=@(970d,782d,635d,556d,515d,480d,463d,451d,446d,450d); Ro=@(1180d,720d,170d,37d,10d,0d,0d,0d,0d,0d); Rx=@(550d,472d,450d,424d,401d,390d,386d,381d,379d,385d);
        Sga=@(1010d,880d,780d,751d,739d,734d,730d,732d,735d,748d); Sbc=@(415d,368d,334d,300d,278d,266d,256d,250d,250d,254d);
        Dap=@(205d,200d,194d,192d,192d,193d,195d,197d,199d,202d); Dai=@(35d,30d,25d,21d,17d,17d,17d,17d,17d,17d);
        BaseCap=@(155d,151d,165d,181d,208d,224d,243d,260d,277d,298d); GrowthCap=@(115d,64d,35d,25d,21d,20d,20d,20d,20d,20d);
        OtherInv=@(23d,24d,25d,28d,28d,27d,26d,26d,26d,27d); Draw=0d; SecuredRoll=0.50d; NotesRoll=0.45d }
}

# Normalized closing AR / revenue, inventory / direct cost and operating accruals / expense.
$arPct = @(0.184d,0.183d,0.180d,0.178d,0.176d,0.174d,0.172d,0.170d,0.168d,0.168d)
$invPct = @(0.266d,0.258d,0.248d,0.239d,0.230d,0.224d,0.217d,0.213d,0.209d,0.209d)
$otherPct = 0.086d
$apPct = 0.205d
$accruedPct = 0.101d
$deferredVaccinePct = 0.112d
$freshFactoryCapexPct = 0.028d

# F middle case at first maturity. Cash at failure, then asset recoveries and claims at that date.
$distressYear = 5
$distressAssets = [ordered]@{ Cash=650d; Receivables=300d; Inventory=70d; Property=540d; IP=700d; Other=105d }
$distressClaims = [ordered]@{ Secured=600d; Notes=3000d; TradeAndWinddown=450d; OtherSenior=225d }

function MaxD([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function TotalD($items) {
    $sum = 0d
    foreach ($item in $items) { $sum += [decimal]$item }
    $sum
}
function Period1([decimal]$annual, [decimal]$stub) { $annual * (1d-$stubWeight) + $stub }

function Get-Tax([decimal]$pretax, [decimal]$revenue, [decimal]$nol, [decimal]$credit, [int]$year) {
    $us = $pretax * $usProfitShare
    $foreign = MaxD ($revenue * $foreignMinimum) ($pretax * (1d-$usProfitShare) * $foreignRate)
    $used = 0d
    $cashCredit = 0d
    if ($us -gt 0d) {
        $used = MinD $nol ($us * $nolUsageCap)
        $federal = ($us - $used) * $federalRate
        if ($year -le 8) { $cashCredit = MinD $credit ($federal * 0.50d) }
        $tax = $foreign + $federal - $cashCredit + $us * $stateRate
        $nol -= $used
    } else {
        $tax = $foreign
        $nol += -$us * 0.75d
    }
    @{ Tax=$tax; Nol=$nol; Credit=$credit-$cashCredit; Used=$used; CreditUsed=$cashCredit }
}

function Get-Case([string]$id, $m, [decimal]$r, [bool]$noNew, [bool]$hold) {
    $excess = $m.DecemberLiquidity - $minimumCash - $unavailableCash
    if ($id -eq 'F') {
        $recovery = (TotalD $distressAssets.Values) - (TotalD $distressClaims.Values)
        $discount = 1d
        for ($i=0; $i -lt $distressYear; $i++) { $discount *= 1d+$r }
        $raw = $recovery / $discount / $shares
        return [pscustomobject]@{ ID=$id; Value=(MaxD 0d $raw); Raw=$raw; PVOwner=0d; PVTerm=0d; Shield=0d; Excess=0d; TerminalIncome=0d; TerminalNopat=0d; TerminalInvestment=0d; TerminalBorrow=0d; TerminalOwner=0d; TerminalL=0d; Recovery=$recovery; Rows=@() }
    }
    $c = $cases[$id]
    $rows = @()
    $openingNwc = $startingNwc.AR+$startingNwc.Inventory+$startingNwc.Other-$startingNwc.AP-$startingNwc.Accrued-$startingNwc.Deferred
    $ppe = $assetAtStart
    $intangibles = $intangibleAtStart
    $opCapital = $minimumCash+$openingNwc+$ppe+$intangibles+$operatingLeaseAsset-$operatingLeaseLiability
    $debt = $debtOpening
    $equity = $opCapital-$debt
    $secured = $debtSecured
    $notes = $debtConvert
    $reFi = 0d
    $nol = $m.StartingNol
    $credit = $startingCredit
    $discount = 1d
    $presentOwner = 0d
    $previousRevenue = $fiscal26Revenue
    $held = $null

    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $volumeAdjustment = $c.Vaccine[$i] * (1d+($m.VaccineVolume-1d)*(MinD 1d ($year/5d)))
        $priceAdjustment = 1d+($m.VaccinePrice-1d)*(MinD 1d ($year/5d))
        $doses = @(($eligibleUS[$i]*$covidUptake[$i]*$covidShare[$i]),$governmentDoses[$i],$foreignCommercialDoses[$i],$fluDoses[$i],$combinationDoses[$i],$rsvDoses[$i])
        $prices = @($covidUSPrice[$i],$governmentPrice[$i],$foreignCommercialPrice[$i],($fluPrice[$i]+$fluPremium[$i]*$m.FluPremium),$combinationPrice[$i],$rsvPrice[$i])
        $v = @(0d,0d,0d,0d,0d,0d)
        $vVariable = 0d
        for ($j=0; $j -lt 6; $j++) {
            $v[$j] = $doses[$j]*$prices[$j]*$volumeAdjustment*$priceAdjustment
            $vVariable += $doses[$j]*$volumeAdjustment*$vaccinePackCost[$j]*(1d-0.013d*$i)
        }
        if ($year -eq 1) {
            # 2026 stub allocated by product, in USDm. Public and commercial COVID are combined with the US below.
            $vStub = @(35d,25d,9d,2d,0d,0d)
            $vStub[0] += $stubRevenue-$stubOtherRevenue-(TotalD $vStub)
            for ($j=0; $j -lt 6; $j++) { $v[$j] = Period1 $v[$j] $vStub[$j] }
        }
        $vaccine = TotalD $v
        $melCourses = $c.Mel[$i] * $m.MelVolume
        $lungCourses = $c.Lung[$i] * $m.LungVolume
        $rarePatients = $c.Rare[$i] * $m.RareVolume
        $mel = $melCourses * $m.OncologyPrice * $coursePriceCurve[$i] * $allianceShare
        $lung = $lungCourses * $m.OncologyPrice * $coursePriceCurve[$i] * $allianceShare
        $rare = $rarePatients * $rareNetPrice[$i]
        $other = $c.Other[$i]
        if ($year -eq 1) { $other = Period1 $other $stubOtherRevenue }
        $revenue = $vaccine+$mel+$lung+$rare+$other
        $oncVariable = ($melCourses+$lungCourses)*$m.OncologyUnitCost*$courseCostCurve[$i]*$allianceShare
        $rareCost = $rarePatients*$rareUnitCost
        $royalties = $vaccine*$vaccineRoyalties + ($v[3]+$v[4])*$blackstone
        # Fixed production cost includes factory overhead, depreciation, spoilage and rent.
        $cogs = $vVariable+$c.VaccineFixed[$i]+$c.OncoFixed[$i]+$oncVariable+$rareCost+$royalties+0.28d*$other
        $rdFactor = 1d + ($m.SustainingRD-1d)*(MinD 1d ((MaxD 0d ($year-2d))/5d))
        $rd = ($c.Rv[$i]+$c.Ro[$i]+$c.Rx[$i])* $rdFactor
        $sga = $c.Sga[$i]*(1d+($m.SellingCost-1d)*(MinD 1d ($year/5d)))
        $sbc = $c.Sbc[$i]
        $dap = $c.Dap[$i]
        $dai = $c.Dai[$i]
        $capex = $c.BaseCap[$i] + $c.GrowthCap[$i]*$m.OncologyCapex + ($mel+$lung-($c.Mel[$i]+$c.Lung[$i])*90d*$coursePriceCurve[$i]*$allianceShare)*$freshFactoryCapexPct
        $otherInv = $c.OtherInv[$i]*$m.OtherInvestment
        if ($year -eq 1) {
            $cogs = Period1 $cogs $stubCogs
            $rd = Period1 $rd $stubResearch
            $sga = Period1 $sga $stubSga
            $sbc = Period1 $sbc $stubSbc
            $dap = Period1 $dap $stubDa
            $dai = Period1 $dai 0d
            $capex = Period1 $capex $stubCapex
        }
        $ar = $revenue*$arPct[$i]*$m.WorkingCapital
        $inventory = $cogs*$invPct[$i]*$m.WorkingCapital
        $otherOperating = $revenue*$otherPct
        $ap = $cogs*$apPct
        $accrued = ($cogs+$rd+$sga)*$accruedPct
        $deferred = $vaccine*$deferredVaccinePct
        if ($hold -and $year -gt $fadeYear) {
            $cogs = $held.COGS/$held.Revenue*$revenue
            $rd = $held.RD/$held.Revenue*$revenue
            $sga = $held.SGA/$held.Revenue*$revenue
            $dap = $held.DAP/$held.Revenue*$revenue
            $dai = $held.DAI/$held.Revenue*$revenue
            $capex = $held.Capex/$held.Revenue*$revenue
            $ar = $held.AR/$held.Revenue*$revenue
            $inventory = $held.Inventory/$held.Revenue*$revenue
            $otherOperating = $held.OtherOp/$held.Revenue*$revenue
            $ap = $held.AP/$held.Revenue*$revenue
            $accrued = $held.Accrued/$held.Revenue*$revenue
            $deferred = $held.Deferred/$held.Revenue*$revenue
        }

        $ebit = $revenue-$cogs-$rd-$sga
        $interest = $secured*$securedRate + $reFi*$m.RefinancingRate
        $borrow = 0d
        if ($year -eq 1) { $borrow -= $debtLease; $interest += $debtLease * 0.042d }
        if ($year -eq 2 -and -not $noNew) { $borrow += $c.Draw }
        if ($year -eq 5) {
            $borrow -= $secured*(1d-$c.SecuredRoll)
            $reFi += $secured*$c.SecuredRoll
            $secured = 0d
        }
        if ($year -eq 6) {
            $borrow -= $notes*(1d-$c.NotesRoll)
            $interest += $notes*$c.NotesRoll*$m.RefinancingRate*$sixthYearNoteInterestFraction
            $reFi += $notes*$c.NotesRoll
            $notes = 0d
        }
        $tax = Get-Tax ($ebit-$interest) $revenue $nol $credit $year
        $nol = $tax.Nol
        $credit = $tax.Credit
        $netIncome = $ebit-$interest-$tax.Tax
        $nwc = $ar+$inventory+$otherOperating-$ap-$accrued-$deferred
        $wcInvestment = $nwc-$openingNwc
        $da = $dap+$dai
        $investment = $capex-$da+$wcInvestment+$otherInv
        $claimPayment = 0d
        if ($year -eq 2) { $claimPayment = $m.LegalCash }
        $normalizedOwner = $netIncome-$investment+$borrow
        $owner = $normalizedOwner-$claimPayment
        $discount *= 1d+$r
        $pv = $owner/$discount
        $presentOwner += $pv
        $openingNwc = $nwc
        $ppe += $capex-$dap
        $intangibles += $otherInv-$dai
        $newCapital = $minimumCash+$nwc+$ppe+$intangibles+$operatingLeaseAsset-$operatingLeaseLiability
        $debt += $borrow
        $equity += $netIncome-$normalizedOwner
        if ([math]::Abs($newCapital-$opCapital-$investment) -gt 0.00000001d -or [math]::Abs($newCapital-$debt-$equity) -gt 0.00000001d) {
            throw "Balance sheet fails for $id, period $year."
        }
        if ($ppe -lt 0d -or $intangibles -lt 0d) { throw "Negative asset balance for $id, period $year." }
        $opCapital = $newCapital
        $row = [pscustomobject][ordered]@{
            ID=$id; P=$year; Date=('{0}-12-16' -f (2026+$year)); Covid=($v[0]+$v[1]+$v[2]); Flu=$v[3]; Combo=$v[4]; RSV=$v[5]; Vaccine=$vaccine;
            Mel=$mel; Lung=$lung; Rare=$rare; Other=$other; Revenue=$revenue; Growth=($revenue/$previousRevenue-1d); COGS=$cogs; RD=$rd; SGA=$sga; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$revenue;
            Interest=$interest; Taxes=$tax.Tax; NI=$netIncome; DAP=$dap; DAI=$dai; DA=$da; Capex=$capex; WC=$wcInvestment; OtherInv=$otherInv; NetInv=$investment;
            Borrow=$borrow; Legal=$claimPayment; Owner=$owner; PV=$pv; Cash=$minimumCash; AR=$ar; Inventory=$inventory; OtherOp=$otherOperating; AP=$ap;
            Accrued=$accrued; Deferred=$deferred; NWC=$nwc; PPE=$ppe; Intangible=$intangibles; ROU=$operatingLeaseAsset; OpLease=$operatingLeaseLiability;
            Capital=$opCapital; Debt=$debt; Equity=$equity; NOL=$nol; Credit=$credit; NOLUsed=$tax.Used; CreditUsed=$tax.CreditUsed;
            MelCourses=$melCourses; OtherOncoCourses=$lungCourses; RarePatients=$rarePatients
        }
        if ($year -eq $fadeYear) { $held = $row }
        if ($year -eq 2 -and -not $noNew) { $secured += $c.Draw }
        $previousRevenue = $revenue
        $rows += $row
    }

    $g = $m.G
    $final = $rows[-1]
    $termRev = $final.Revenue*(1d+$g)
    $termEBIT = $final.EBIT*(1d+$g)
    $termNopat = $termEBIT*(1d-$federalRate-$stateRate)
    $termInvestment = $g/$r*$termNopat
    $termL = 0d
    $termBorrow = 0d
    if (-not $noNew -and $termInvestment -gt 0d) {
        # Refinance only a recurring leverage amount supported by the modeled debt after paydowns.
        $termBorrow = MinD ($g*$debt) $termInvestment
        $termL = $termBorrow/$termInvestment
    }
    $termInterest = $debt * $m.RefinancingRate
    $termPretax = $termEBIT-$termInterest
    $termTax = (MaxD 0d $termPretax)*($federalRate+$stateRate)
    $termNI = $termPretax-$termTax
    $termOwner = $termNI-$termInvestment+$termBorrow
    $presentTerminal = $termOwner/($r-$g)/$discount

    # Recognize the finite federal NOL shield after P10 separately from the perpetuity.
    $presentShield = 0d
    $shieldDF = $discount
    $shieldUs = $termPretax*$usProfitShare
    for ($j=0; $j -lt 40 -and $nol -gt 0d -and $shieldUs -gt 0d; $j++) {
        $shieldDF *= 1d+$r
        $used = MinD $nol ($nolUsageCap*$shieldUs)
        $nol -= $used
        $presentShield += $used*$federalRate/$shieldDF
        $shieldUs *= 1d+$g
    }
    $raw = ($presentOwner+$presentTerminal+$presentShield+$excess)/$shares
    [pscustomobject]@{ ID=$id; Value=(MaxD 0d $raw); Raw=$raw; PVOwner=$presentOwner; PVTerm=$presentTerminal; Shield=$presentShield; Excess=$excess; TerminalRevenue=$termRev; TerminalIncome=$termNI; TerminalNopat=$termNopat; TerminalInvestment=$termInvestment; TerminalBorrow=$termBorrow; TerminalOwner=$termOwner; TerminalL=$termL; Recovery=0d; Rows=$rows }
}

function Get-Portfolio($m, [decimal]$rate, [bool]$noNew=$false, [bool]$hold=$false) {
    $results = [ordered]@{}
    $weighted = 0d
    foreach ($id in $probabilities.Keys) {
        $case = Get-Case $id $m $rate $noNew $hold
        $results[$id] = $case
        $weighted += $probabilities[$id]*$case.Value
    }
    @{ Results=$results; Weighted=$weighted }
}

function Get-Inputs([bool]$verified) {
    $m = @{}
    foreach ($key in $baseInputs.Keys) { $m[$key] = $baseInputs[$key] }
    if ($verified) { foreach ($key in $verifiedAdjustments.Keys) { $m[$key]=$verifiedAdjustments[$key] } }
    $m
}

if ([decimal]::Round((100d/(1.1d*1.1d)),2) -ne 82.64d) { throw 'Known decimal discount check failed.' }
if ((TotalD $probabilities.Values) -ne 1d) { throw 'Probabilities must sum to 1.' }
$r = $riskFree+$equityPremium
if ($Screen) {
    $ranking = foreach ($key in $ranges.Keys) {
        $lo = Get-Inputs $false
        $hi = Get-Inputs $false
        $lo[$key] = $ranges[$key][0]
        $hi[$key] = $ranges[$key][1]
        $lowResult = (Get-Portfolio $lo $r).Weighted
        $highResult = (Get-Portfolio $hi $r).Weighted
        [pscustomobject]@{ Assumption=$key; Low=$lo[$key]; High=$hi[$key]; WeightedLow=$lowResult; WeightedHigh=$highResult; Swing=[math]::Abs($highResult-$lowResult) }
    }
    $ranking = @($ranking | Sort-Object Swing -Descending)
    if ($WriteSchedules) { $ranking | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-assumption-screen.csv') }
    $ranking | Format-Table Assumption,Low,High,@{L='WeightedLow';E={'{0:F2}' -f $_.WeightedLow}},@{L='WeightedHigh';E={'{0:F2}' -f $_.WeightedHigh}},@{L='Swing';E={'{0:F2}' -f $_.Swing}} -AutoSize
    return
}

$m = Get-Inputs $true
if ($Assumption) {
    if (-not $m.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $m[$Assumption] = $Value
}
$base = Get-Portfolio $m $r
$down = Get-Portfolio $m ($r-0.01d)
$up = Get-Portfolio $m ($r+0.01d)
$noNew = Get-Portfolio $m $r $true
$hold = Get-Portfolio $m $r $false $true
$summary = foreach ($id in $probabilities.Keys) {
    $case = $base.Results[$id]
    $line = [ordered]@{ ID=$id; Name=$names[$id]; P=$probabilities[$id]; Value=$case.Value; Raw=$case.Raw; Minus100=$down.Results[$id].Value; Plus100=$up.Results[$id].Value; NoBorrow=$noNew.Results[$id].Value; PreFade=$hold.Results[$id].Value;
        PVOwner=$case.PVOwner; PVTV=$case.PVTerm; NOLShield=$case.Shield; Excess=$case.Excess; TermNopat=$case.TerminalNopat; TermNI=$case.TerminalIncome;
        TermInvestment=$case.TerminalInvestment; TermBorrow=$case.TerminalBorrow; TermL=$case.TerminalL; TermOwner=$case.TerminalOwner; Recovery=$case.Recovery }
    if ($case.Rows.Count -gt 0) {
        $line.Size5Variance=$case.Rows[4].Revenue/$size5[$id]-1d
        $line.Size10Variance=$case.Rows[9].Revenue/$size10[$id]-1d
    }
    [pscustomobject]$line
}
if ($WriteSchedules) {
    foreach ($id in $probabilities.Keys) {
        if ($base.Results[$id].Rows.Count -eq 0) { continue }
        $base.Results[$id].Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
    }
    $summary | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv')
}
"r=$r, G=$($m.G), shares=$shares, excess=$($m.DecemberLiquidity-$minimumCash-$unavailableCash), book invested capital=$bookInvestedCapital, L=$bookL"
"Weighted per share: base $($base.Weighted), minus 100bp $($down.Weighted), plus 100bp $($up.Weighted), no new borrowing $($noNew.Weighted), pre-fade $($hold.Weighted)"
$summary | Format-Table ID,P,@{L='Value';E={'{0:F2}' -f $_.Value}},@{L='Raw';E={'{0:F2}' -f $_.Raw}},@{L='Minus100';E={'{0:F2}' -f $_.Minus100}},@{L='Plus100';E={'{0:F2}' -f $_.Plus100}},@{L='NoBorrow';E={'{0:F2}' -f $_.NoBorrow}},@{L='PreFade';E={'{0:F2}' -f $_.PreFade}} -AutoSize
