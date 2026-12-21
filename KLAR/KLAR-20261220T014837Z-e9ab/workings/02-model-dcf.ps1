$ErrorActionPreference = 'Stop'
# Amounts in USD millions. Time 0 is 2026-12-19.
$Treasury = 0.0498d
$ERP = 0.0462d
$R = [double]($Treasury + $ERP)
$G = 0.035
$Shares = 386.2880395
$ExistingOptions = @(
    @{ Shares=3.6809575; Strike=24.20 },
    @{ Shares=3.530696; Strike=32.50 },
    @{ Shares=24.452652; Strike=52.70 },
    @{ Shares=27.132727; Strike=60.60 },
    @{ Shares=10.223454; Strike=84.00 }
)
$Excess = 0
$TaxRate = 0.24
$OpeningNol = 650
$LocalProfits = 0.35
$TaxFloorRate = 0.006
$ClaimTax = 0.206
$ClaimGross = 1450
$ClaimRetained = 0.35
$ClaimYears = 4
$ClaimProbability = 0.65
$SepDate = [datetime]'2026-09-30'
$ValueDate = [datetime]'2026-12-19'
$End26 = [datetime]'2026-12-31'
$Sep = @{Cash=6332; Loans=10001; OtherFin=518; CurrentAssets=1057; CurrentLiab=1826; Fixed=347; Goodwill=659; TaxAsset=25; Deposits=12733; AssetFunding=994; Debt=792; NCI=231; Common=2363}
$Dec = @{Cash=6517; Loans=10550; OtherFin=535; CurrentAssets=1115; CurrentLiab=1905; Fixed=330; Goodwill=659; TaxAsset=25; Deposits=13110; AssetFunding=1100; NCI=231}
$Q4 = @{Gmv=43600; LaterRev=555; FullRev=45; FairRev=335; OtherRev=122; Process=263; Credit=200; Funding=147; Opex=400; DandA=27; Capex=10; SBC=51; Minority=6}
$SepRegBankRwaSek = 91168.526
$SepRegBankFundsSek = 16852.824
$SEK = 10.54092
$BankRwaPerLoan = $SepRegBankRwaSek / $SEK / $Sep.Loans
$BankOwnFundsRate = $SepRegBankFundsSek / $SepRegBankRwaSek
$BankExposurePerLoan = 195112.784 / $SEK / $Sep.Loans
$MrelRwa = 0.2104
$MrelLeverage = 0.06
$MrelExtraBuffer = 0.0075
$ExistingEligibleFraction = 0.30
$MrelCost = 0.075
$MrelPhase = @(0, 0.25, 0.60, 1.00)
$Q4Share = 43600 / 150000
$Q4ProfitShare = 0.28
$BaseOpex = @(490, 415, 190, 299)
$OpeningFairBook = 4730
$FairNetCoupon = 0.105
$FairMerchantYield = 0.014
$OpexElasticity = @(0.58, 0.68, 0.55, 0.48)
$OverheadInflation = 0.022
$AnnualNCI = 23
$ShockFactors = @{ 3=1.0; 4=0.30 }
# Buyers are in millions; frequency is purchases per year and ticket is USD.
# Ratio vectors use years 1, 5, 10 and (for B) 20.
# Rates are fractions. Member counts are in millions. Endpoints interpolate linearly.
$Cases = [ordered]@{
 A=@{Label='Merchant Led Growth'; P=.45d; TerminalReturn=.110; Users=@(131,138,136,146,155,165,176,187,197,205); Frequency=@(12.3,12.67,12.18,12.96,13.18,13.62,13.79,13.82,13.72,13.62); InitialTicket=108; TicketGrowth=.017; FairMix=@(.165,.20,.23); FullMix=@(.11,.14,.16); PLPrice=@(.0205,.0202,.0195); PFPrice=@(.009,.009,.009); FFPrice=@(.054,.054,.053); Members=@(3.5,5.1,6.3); Fee=@(65,68,70); Ads=@(.00155,.00152,.0014); FFRetain=@(.242,.235,.230); PLRetain=@(.050,.048,.048); Capital=@(.304,.286,.281); DepRate=@(.025,.026,.027); Proc=@(1,.95,.91); Credit=@(1,.95,.94); Labor=@(1,1,.98); SBC=@(.034,.024,.018); Capex=@(.013,.014,.016); Float=@(.0052,.00525,.00525); BorrowRate=.060}
 B=@{Label='Everyday Card Adoption'; P=.25d; TerminalReturn=.110; Users=@(134,149,146,160,172,184,197,210,224,234,243,252,262,273,284,295,306,317,328,339); Frequency=@(12.19,13.07,12.81,13.65,13.78,14.47,14.99,15.39,15.52,15.44,15.71,16.01,16.23,16.31,16.36,16.35,16.32,16.26,16.17,16.06); InitialTicket=112; TicketGrowth=.018; FairMix=@(.171,.26,.30,.33); FullMix=@(.123,.205,.25,.30); PLPrice=@(.0206,.021,.0212,.0205); PFPrice=@(.0094,.0105,.011,.0105); FFPrice=@(.056,.061,.064,.063); Members=@(3.8,7.5,12,20); Fee=@(67,73,77,79); Ads=@(.0016,.00175,.0018,.0017); FFRetain=@(.245,.260,.276,.277); PLRetain=@(.050,.049,.049,.048); Capital=@(.305,.300,.294,.290); DepRate=@(.025,.025,.026,.027); Proc=@(1,1.025,1.10,1.18); Credit=@(1,1.02,.98,.94); Labor=@(1.02,1.12,1.15,1.22); SBC=@(.034,.028,.024,.021); Capex=@(.014,.017,.019,.018); Float=@(.0051,.0050,.0049,.0048); BorrowRate=.060}
 C=@{Label='Deposit Advantage Erodes'; P=.15d; TerminalReturn=0; Users=@(127,132,130,138,145,151,157,163,167,171); Frequency=@(11.96,12.03,11.41,11.87,11.79,12.01,12.19,12.28,12.3,12.36); InitialTicket=108; TicketGrowth=.015; FairMix=@(.152,.18,.20); FullMix=@(.108,.122,.14); PLPrice=@(.0204,.0198,.0196); PFPrice=@(.009,.0088,.0086); FFPrice=@(.054,.053,.053); Members=@(3.3,4.1,5.2); Fee=@(64,65,66); Ads=@(.00152,.00145,.0014); FFRetain=@(.230,.217,.210); PLRetain=@(.049,.046,.045); Capital=@(.308,.300,.294); DepRate=@(.027,.037,.039); Proc=@(1,.95,.93); Credit=@(.99,.93,.91); Labor=@(.99,.93,.92); SBC=@(.034,.024,.019); Capex=@(.012,.013,.015); Float=@(.0051,.00495,.0049); BorrowRate=.068}
 D=@{Label='Gatekeeper Capture'; P=.10d; TerminalReturn=0; Users=@(125,125,119,124,130,135,140,145,150,155); Frequency=@(11.96,12.03,11.4,12.11,12.49,12.91,13.04,13.13,13.15,13.1); InitialTicket=107; TicketGrowth=.013; FairMix=@(.154,.17,.183); FullMix=@(.108,.13,.145); PLPrice=@(.0201,.0173,.016); PFPrice=@(.0088,.0074,.007); FFPrice=@(.053,.048,.046); Members=@(3.15,3.55,4.05); Fee=@(63,61,61); Ads=@(.00148,.0012,.0010); FFRetain=@(.232,.204,.191); PLRetain=@(.048,.044,.043); Capital=@(.312,.302,.294); DepRate=@(.026,.028,.029); Proc=@(1.03,1.03,1.025); Credit=@(1,.91,.86); Labor=@(.97,.77,.62); SBC=@(.033,.025,.020); Capex=@(.012,.012,.014); Float=@(.00495,.0043,.0041); BorrowRate=.067}
 E=@{Label='Credit Rule Reset'; P=.03d; TerminalReturn=0; Users=@(126,128,121,129,134,141,148,154,160,164); Frequency=@(11.94,12,11.45,11.95,12.17,12.31,12.4,12.49,12.45,12.5); InitialTicket=107; TicketGrowth=.016; FairMix=@(.150,.16,.175); FullMix=@(.111,.145,.17); PLPrice=@(.0202,.0190,.0188); PFPrice=@(.009,.0088,.0086); FFPrice=@(.052,.050,.049); Members=@(3.2,3.9,4.75); Fee=@(64,64,65); Ads=@(.00152,.00142,.00135); FFRetain=@(.225,.204,.198); PLRetain=@(.048,.045,.044); Capital=@(.314,.305,.295); DepRate=@(.026,.028,.029); Proc=@(1.01,.98,.94); Credit=@(.97,.85,.81); Labor=@(1.03,.98,.91); SBC=@(.034,.024,.019); Capex=@(.014,.015,.015); Float=@(.005,.00475,.0046); BorrowRate=.065}
}
$ResolutionProbability = .02d
$ResolutionYears = 2
$ResolutionRealization = @{Cash=.97; Loans=.77; OtherFin=.65; Trade=.75; Other=.45; Tangible=.40}
$ResolutionFranchise = 350
$ResolutionCosts = 320
$GatekeeperRunoff = @{AtP=3; Loans=.90; OtherFinance=.86; Current=.94; Fixed=.10; Sale=250; Costs=300}
$HistoricalCapital = @(
 @{Year='FY24'; EBIT=-121; FinancingInterest=46; BeginningEquity=2197; EndingEquity=2257; BeginDebt=(45+75+20+123); EndDebt=(136+171+13+87)},
 @{Year='FY25'; EBIT=-230; FinancingInterest=51; BeginningEquity=2257; EndingEquity=2684; BeginDebt=(136+171+13+87); EndDebt=(326+184+84+80)}
)

function Get-NetAssets($b) {
    $b.Cash + $b.Loans + $b.OtherFin + $b.CurrentAssets + $b.Fixed + $b.Goodwill + $b.TaxAsset - $b.CurrentLiab - $b.Deposits - $b.AssetFunding
}
$SepNOA = Get-NetAssets $Sep
$L = $Sep.Debt / $SepNOA
if ([math]::Abs($SepNOA - $Sep.Debt - $Sep.NCI - $Sep.Common) -gt .01) { throw 'September balance sheet does not reconcile' }
$DecNOA = Get-NetAssets $Dec
$Dec.Debt = $Sep.Debt + $L * ($DecNOA - $SepNOA)
$StubShare = ($End26 - $ValueDate).Days / ($End26 - $SepDate).Days
$BaseOpen = @{}
foreach ($name in $Dec.Keys) {
    $BaseOpen[$name] = $Dec[$name] + ($Sep[$name] - $Dec[$name]) * $StubShare
}
$ClaimNet = $ClaimGross * $ClaimRetained * (1 - $ClaimTax)

function Get-DriverValue($values, [int]$yr) {
    $knots = @(1,5,10,20)
    for ($j=1; $j -lt $values.Count; $j++) {
        if ($yr -le $knots[$j]) {
            $scale = ($yr - $knots[$j-1]) / ($knots[$j] - $knots[$j-1])
            return $values[$j-1] + $scale * ($values[$j] - $values[$j-1])
        }
    }
    return $values[-1]
}

function Get-CalendarCase($case) {
    $prev = $Dec
    $prevFairBook = $OpeningFairBook
    for ($yr=1; $yr -le $case.Users.Count; $yr++) {
        $drv = @{}
        foreach ($key in @('FairMix','FullMix','PLPrice','PFPrice','FFPrice','Members','Fee','Ads','FFRetain','PLRetain','Capital','DepRate','Proc','Credit','Labor','SBC','Capex','Float')) {
            $drv[$key] = Get-DriverValue $case[$key] $yr
        }
        $shock = [double]$ShockFactors[$yr]
        $ticket = $case.InitialTicket * [math]::Pow(1 + $case.TicketGrowth, $yr-1)
        $gmv = $case.Users[$yr-1] * $case.Frequency[$yr-1] * $ticket
        $fair = $gmv * $drv.FairMix
        $full = $gmv * $drv.FullMix
        $later = $gmv - $fair - $full
        $fairBook = $fair * $drv.FFRetain
        $loans = $later * $drv.PLRetain + $fairBook
        $cash = $loans * (0.60 - 0.02 * [math]::Min($yr,10) / 10 + 0.025 * $shock)
        $otherFin = $loans * 0.05
        $assetFunding = $loans * (0.086 - 0.02 * [math]::Min($yr,10) / 10)
        $financialCapital = $loans * ($drv.Capital + 0.016 * $shock)
        $deposits = $cash + $loans + $otherFin - $financialCapital - $assetFunding
        $members = $drv.Members * $drv.Fee
        $otherRevenue = $members + $gmv * $drv.Ads + 0.0235 * ($prev.Cash + $cash) / 2
        $laterRevenue = $later * ($drv.PLPrice - 0.00025 * $shock)
        $fullRevenue = $full * $drv.PFPrice
        $fairInterest = $FairNetCoupon * ($prevFairBook + $fairBook) / 2
        $fairFee = $fair * $FairMerchantYield
        $fairTransferAndService = $fair * ($drv.FFPrice - $FairMerchantYield - $FairNetCoupon * $drv.FFRetain - 0.0021 * $shock)
        $fairRevenue = $fairInterest + $fairFee + $fairTransferAndService
        $revenue = $laterRevenue + $fullRevenue + $fairRevenue + $otherRevenue
        $processing = $drv.Proc * ($later * 0.0071 + $full * 0.0053 + $fair * 0.0063) + 0.28 * $members
        $credit = $drv.Credit * ($later * 0.0061 + $full * 0.0006 + $fair * 0.0155) + $shock * ($later * 0.0019 + $fair * 0.0055)
        $funding = ($prev.Deposits + $deposits) / 2 * ($drv.DepRate + 0.005 * $shock) + ($prev.AssetFunding + $assetFunding) / 2 * (0.058 + 0.012 * $shock) + $gmv * (0.00038 + 0.0002 * $shock)
        $scale = $revenue / 4800
        $opexCash = 0
        for ($k=0; $k -lt $BaseOpex.Count; $k++) {
            $opexCash += $BaseOpex[$k] * [math]::Pow($scale, $OpexElasticity[$k])
        }
        $opexCash *= [math]::Pow(1 + $OverheadInflation, $yr-1) * $drv.Labor * (1 - 0.025 * $shock)
        $sbc = $drv.SBC * $revenue
        $da = (0.016 + 0.003 * [math]::Exp(-$yr / 4)) * $revenue
        $capex = $drv.Capex * $revenue
        $fixed = $prev.Fixed + $capex - $da
        if ($fixed -lt 110) {
            $capex += 110 - $fixed
            $fixed = 110
        }
        $currentAssets = 0.0074 * $gmv
        $currentLiab = $currentAssets + $drv.Float * $gmv
        $nci = $AnnualNCI * [math]::Pow(1 + $G, $yr-1) + 0.002 * [math]::Max(0, $revenue - 4800)
        $row = @{Gmv=$gmv; LaterGmv=$later; FullGmv=$full; FairGmv=$fair; Members=$drv.Members; LaterRev=$laterRevenue; FullRev=$fullRevenue; FairRev=$fairRevenue; OtherRev=$otherRevenue; Process=$processing; Credit=$credit; Funding=$funding; Opex=($opexCash+$sbc+$da); DandA=$da; Capex=$capex; SBC=$sbc; Minority=$nci; Cash=$cash; Loans=$loans; OtherFin=$otherFin; CurrentAssets=$currentAssets; CurrentLiab=$currentLiab; Fixed=$fixed; Goodwill=$Dec.Goodwill; TaxAsset=$Dec.TaxAsset; Deposits=$deposits; AssetFunding=$assetFunding}
        $prev = $row
        $prevFairBook = $fairBook
        $row
    }
}

function Get-OrdinaryValue([double]$rawEquity) {
    $ordinary = [math]::Max(0,$rawEquity) / $Shares
    $participating = $Shares
    foreach ($award in $ExistingOptions) {
        if ($ordinary -le $award.Strike) { break }
        $ordinary = ($ordinary * $participating + $award.Shares * $award.Strike) / ($participating + $award.Shares)
        $participating += $award.Shares
    }
    $ordinary
}

function Get-Valuation($case, $calendar, [double]$discount, [string]$variant) {
    $opening = $BaseOpen
    $previousGmv = 145091
    $debt = $opening.Debt
    $mrelDebt = 0
    $nol = $OpeningNol
    $rows = [System.Collections.Generic.List[object]]::new()
    $cumulativePV = 0
    $prevAnnual = $Q4
    for ($i=0; $i -lt $calendar.Count; $i++) {
        $j = $i + 1
        $cy = $calendar[$i]
        $previousBS = if ($i -eq 0) { $Dec } else { $calendar[$i-1] }
        $period = @{}
        foreach ($key in @('Gmv','LaterRev','FullRev','FairRev','OtherRev','Process','Credit','Funding','Opex','DandA','Capex','SBC','Minority')) {
            $season = if ($key -in @('Process','Credit','Funding')) { $Q4ProfitShare } elseif ($key -in @('Opex','DandA','Capex','SBC','Minority')) { .25 } else { $Q4Share }
            $priorWeight = if ($i -eq 0) { $StubShare } else { $StubShare * $season }
            $period[$key] = $prevAnnual[$key] * $priorWeight + $cy[$key] * (1 - $StubShare * $season)
        }
        $closing = @{}
        foreach ($key in @('Cash','Loans','OtherFin','CurrentAssets','CurrentLiab','Fixed','Goodwill','TaxAsset','Deposits','AssetFunding')) {
            $closing[$key] = $cy[$key] + ($previousBS[$key] - $cy[$key]) * $StubShare
        }
        $revenue = $period.LaterRev + $period.FullRev + $period.FairRev + $period.OtherRev
        $ebit = $revenue - $period.Process - $period.Credit - $period.Funding - $period.Opex
        $wc = $closing.CurrentAssets - $closing.CurrentLiab
        if ($variant -eq 'Peak' -and $j -ge $case.PeakPeriod) {
            $period.Capex = $case.PeakCapex * $revenue
            $period.DandA = $case.PeakDa * $revenue
            $ebit = $case.PeakMargin * $revenue
            $period.Opex = $revenue - $period.Process - $period.Credit - $period.Funding - $ebit
            $closing.CurrentLiab = $closing.CurrentAssets - $case.PeakWc * $revenue
            $wc = $closing.CurrentAssets - $closing.CurrentLiab
        }
        $closing.Fixed = $opening.Fixed + $period.Capex - $period.DandA
        $openingWC = $opening.CurrentAssets - $opening.CurrentLiab
        $wcInvestment = $wc - $openingWC
        $openingNOA = Get-NetAssets $opening
        $noa = Get-NetAssets $closing
        $investment = $noa - $openingNOA
        $otherInvestment = $investment - $wcInvestment - $period.Capex + $period.DandA

        $mrelReq = $closing.Loans * [math]::Max(($MrelRwa + $MrelExtraBuffer - $BankOwnFundsRate) * $BankRwaPerLoan, $MrelLeverage * $BankExposurePerLoan - $BankOwnFundsRate * $BankRwaPerLoan)
        $phase = $MrelPhase[[math]::Min($j,3)]
        $newOrganic = if ($variant -eq 'NoBorrow') { 0 } else { [math]::Max(-$debt, $L * $investment) }
        $newMrel = if ($variant -eq 'NoBorrow') { 0 } else { [math]::Max(0, $phase * $mrelReq - $ExistingEligibleFraction * ($debt + $newOrganic)) }
        $interest = $debt * $case.BorrowRate + $mrelDebt * $MrelCost
        $borrow = $newOrganic + $newMrel - $mrelDebt
        $debt += $newOrganic
        $mrelDebt = $newMrel
        $pretax = $ebit - $interest
        $taxFloor = $TaxFloorRate * $revenue
        $grossTax = [math]::Max($taxFloor, $TaxRate * $pretax)
        $nolUse = [math]::Min($nol, [math]::Max(0, [math]::Min($LocalProfits * $pretax, ($grossTax - $taxFloor) / $TaxRate)))
        $tax = $grossTax - $TaxRate * $nolUse
        $nol -= $nolUse
        $net = $pretax - $tax - $period.Minority
        $owner = $net - $investment + $borrow
        $pv = $owner / [math]::Pow(1 + $discount, $j)
        $cumulativePV += $pv
        $allLiab = $closing.CurrentLiab + $closing.Deposits + $closing.AssetFunding + $debt + $mrelDebt
        $allAssets = $closing.Cash + $closing.Loans + $closing.OtherFin + $closing.CurrentAssets + $closing.Fixed + $closing.Goodwill + $closing.TaxAsset
        $common = $noa - $debt - $mrelDebt - $Dec.NCI
        $openCommon = $openingNOA - ($debt + $mrelDebt - $borrow) - $Dec.NCI
        if ([math]::Abs($allAssets - $allLiab - $Dec.NCI - $common) -gt .01 -or [math]::Abs($common - ($openCommon + $net - $owner)) -gt .01) {
            throw "Balance reconciliation failed for $($case.Label) P$j $variant"
        }
        $rows.Add([pscustomobject][ordered]@{
            P=$j; GMV=$period.Gmv; PLRevenue=$period.LaterRev; PFRevenue=$period.FullRev; FFRevenue=$period.FairRev; OtherRevenue=$period.OtherRev; Revenue=$revenue
            Processing=$period.Process; Credit=$period.Credit; OpFunding=$period.Funding; Opex=$period.Opex; SBC=$period.SBC; EBIT=$ebit; Margin=($ebit/$revenue)
            Interest=$interest; Tax=$tax; Minority=$period.Minority; CommonNI=$net; Capex=$period.Capex; DA=$period.DandA; WCInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$investment; NetBorrow=$borrow; OwnerCF=$owner; PV=$pv
            Cash=$closing.Cash; Receivables=$closing.Loans; OtherFinancial=$closing.OtherFin; CurrentAssets=$closing.CurrentAssets; Fixed=$closing.Fixed; GoodwillTax=($closing.Goodwill + $closing.TaxAsset)
            Assets=$allAssets; OperatingLiabs=$closing.CurrentLiab; Deposits=$closing.Deposits; AssetFunding=$closing.AssetFunding; GeneralDebt=$debt; MrelDebt=$mrelDebt
            NCI=$Dec.NCI; CommonEquity=$common; NOA=$noa; NOLRemaining=$nol; WCRatio=($wc/$revenue); GmvGrowth=($period.Gmv/$previousGmv-1)
        })
        $previousGmv = $period.Gmv
        $opening = $closing
        $prevAnnual = $cy
    }

    $last = $rows[$rows.Count-1]
    $financeShare = if ($variant -eq 'NoBorrow') { 0 } else { $L }
    $terminalR = if ($case.TerminalReturn -eq 0) { $discount } else { $case.TerminalReturn }
    $termRevenue = $last.Revenue * (1 + $G)
    $termEbit = $last.Margin * $termRevenue
    $termNopat = $termEbit * (1 - $TaxRate)
    $termInvestment = $G / $terminalR * $termNopat
    $termNetBorrow = $financeShare * $termInvestment
    $termInterest = $debt * $case.BorrowRate + $mrelDebt * $MrelCost
    $termMinority = $last.Minority * (1 + $G)
    $termTax = [math]::Max($TaxFloorRate * $termRevenue, ($termEbit - $termInterest) * $TaxRate)
    $termNet = $termEbit - $termInterest - $termTax - $termMinority
    $termCF = $termNet - $termInvestment + $termNetBorrow
    $termPV = $termCF / ($discount - $G) / [math]::Pow(1 + $discount, $rows.Count)
    $taxShieldPV = 0
    $baseUseCap = [math]::Max(0, [math]::Min($LocalProfits * ($termEbit - $termInterest), ($termTax - $TaxFloorRate * $termRevenue) / $TaxRate))
    if ($baseUseCap -gt 0) {
        for ($y=1; $nol -gt .000001; $y++) {
            $used = [math]::Min($nol, $baseUseCap * [math]::Pow(1+$G, $y-1))
            $taxShieldPV += $used * $TaxRate / [math]::Pow(1+$discount, $rows.Count + $y)
            $nol -= $used
        }
    }
    $claimPV = $ClaimNet / [math]::Pow(1 + $discount, $ClaimYears)
    $raw = $cumulativePV + $termPV + $taxShieldPV + $Excess
    $nil = Get-OrdinaryValue $raw
    $paid = Get-OrdinaryValue ($raw + $claimPV)
    [pscustomobject][ordered]@{
        Rows=$rows; Variant=$variant; R=$discount; TerminalR=$terminalR; TerminalReinvestment=($G / $terminalR); TerminalRevenue=$termRevenue
        TerminalEBIT=$termEbit; TerminalNOPAT=$termNopat; TerminalNI=$termNet; TerminalInterest=$termInterest; TerminalTax=$termTax
        TerminalMinority=$termMinority; TerminalInvestment=$termInvestment; TerminalBorrow=$termNetBorrow; TerminalCF=$termCF
        TerminalPV=$termPV; ExplicitPV=$cumulativePV; TailNolPV=$taxShieldPV; RawOperatingEquity=$raw; ClaimPV=$claimPV
        TerminalNOA=$last.NOA + $termInvestment; TerminalCommon=$last.CommonEquity + $termNet - $termCF
        TerminalStockRatioReinvestment=$last.NOA * $G
        L0=$nil; L1=$paid; PerShare=($nil * (1 - $ClaimProbability) + $paid * $ClaimProbability)
    }
}

function Get-Resolution([double]$discount) {
    $receipts = $ResolutionRealization.Cash * $Sep.Cash + $ResolutionRealization.Loans * $Sep.Loans + $ResolutionRealization.OtherFin * $Sep.OtherFin + $ResolutionRealization.Trade * 522 + $ResolutionRealization.Other * 535 + $ResolutionRealization.Tangible * 24 + $ResolutionFranchise
    $claims = $Sep.Deposits + $Sep.AssetFunding + $Sep.CurrentLiab + $Sep.Debt + $Sep.NCI + $ResolutionCosts
    $raw = ($receipts - $claims) / [math]::Pow(1 + $discount, $ResolutionYears)
    $rawPaid = $raw + $ClaimNet / [math]::Pow(1 + $discount, $ClaimYears)
    [pscustomobject]@{
        Receipts=$receipts; Claims=$claims; RawNoClaim=$raw; RawPaid=$rawPaid
        BreakEvenLoanRecovery=($ResolutionRealization.Loans + ($claims - $receipts) / $Sep.Loans)
        Unfloored=($raw * (1 - $ClaimProbability) + $rawPaid * $ClaimProbability)
        PerShare=(([math]::Max(0,$raw) * (1 - $ClaimProbability) + [math]::Max(0,$rawPaid) * $ClaimProbability) / $Shares)
    }
}

function Format-Number([double]$n,[int]$digits=0) { $n.ToString("N$digits",[cultureinfo]::InvariantCulture) }
function Write-Grid($rows,$cols,$format) {
    '| ' + ($cols -join ' | ') + ' |'
    '|' + (($cols | ForEach-Object { '---' }) -join '|') + '|'
    foreach ($row in $rows) {
        $cells = foreach ($col in $cols) { Format-Number ($row.$col * $(if ($format[$col] -eq 'pct') {100} else {1})) $(if ($format[$col] -eq 'pct') {1} else {0}) }
        '| ' + ($cells -join ' | ') + ' |'
    }
    ''
}

$sum = $ResolutionProbability
$weighted = 0
$allSummary = [System.Collections.Generic.List[object]]::new()
$allAnnual = [System.Collections.Generic.List[object]]::new()
$legalRows = [System.Collections.Generic.List[object]]::new()
$gatekeeperCheck = $null
Write-Output ('r={0}, L={1:P6}, September NOA={2}, opening NOA={3:N2}, opening debt={4:N2}, opening operating liquidity={5:N2}, L1 net cash={6:N2}' -f $R,$L,$SepNOA,(Get-NetAssets $BaseOpen),$BaseOpen.Debt,$BaseOpen.Cash,$ClaimNet)
foreach ($past in $HistoricalCapital) {
    $avgCapital = ($past.BeginningEquity + $past.BeginDebt + $past.EndingEquity + $past.EndDebt) / 2
    $operatingIncome = $past.EBIT + $past.FinancingInterest
    Write-Output ('{0} operating ROIC {1:P2}, average capital {2}, operating income {3}' -f $past.Year, ($operatingIncome/$avgCapital), $avgCapital, $operatingIncome)
}
foreach ($id in $Cases.Keys) {
    $case = $Cases[$id]
    $calendar = @(Get-CalendarCase $case)
    $base = Get-Valuation $case $calendar $R 'Base'
    $peak = $base.Rows | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $case.PeakMargin = $peak.Margin
    $case.PeakPeriod = $peak.P
    $case.PeakCapex = $peak.Capex / $peak.Revenue
    $case.PeakDa = $peak.DA / $peak.Revenue
    $case.PeakWc = $peak.WCRatio
    $down = Get-Valuation $case $calendar ($R - .01) 'Base'
    $up = Get-Valuation $case $calendar ($R + .01) 'Base'
    $zero = Get-Valuation $case $calendar $R 'NoBorrow'
    $held = Get-Valuation $case $calendar $R 'Peak'
    $last = $base.Rows[$base.Rows.Count-1]
    $calendar27 = $calendar[0]
    $fy27 = $calendar27.LaterRev+$calendar27.FullRev+$calendar27.FairRev+$calendar27.OtherRev
    $summary = [pscustomobject][ordered]@{
        ID=$id; Probability=$case.P; FY27=$fy27; P5=$base.Rows[4].Revenue; P10=$base.Rows[9].Revenue; LastP=$last.P; LastRevenue=$last.Revenue
        LastGrowth=($last.Revenue/$base.Rows[$base.Rows.Count-2].Revenue-1); LastMargin=$last.Margin; LastCommon=$last.CommonEquity; TerminalR=$base.TerminalR; Reinvestment=$base.TerminalReinvestment
        TRevenue=$base.TerminalRevenue; TEBIT=$base.TerminalEBIT; TNOPAT=$base.TerminalNOPAT; TInterest=$base.TerminalInterest
        TTax=$base.TerminalTax; TMinority=$base.TerminalMinority; TNI=$base.TerminalNI; TInvestment=$base.TerminalInvestment; TBorrow=$base.TerminalBorrow; TCF=$base.TerminalCF
        ExplicitPV=$base.ExplicitPV; TerminalPV=$base.TerminalPV; TailNolPV=$base.TailNolPV; ClaimPV=$base.ClaimPV; RawOperating=$base.RawOperatingEquity; L0=$base.L0; L1=$base.L1; Base=$base.PerShare
        TNOA=$base.TerminalNOA; TCommon=$base.TerminalCommon; TStockRatioInvestment=$base.TerminalStockRatioReinvestment
        Minus100=$down.PerShare; Plus100=$up.PerShare; NoBorrow=$zero.PerShare; Peak=$held.PerShare; PeakP=$peak.P; PeakMargin=$peak.Margin
    }
    $sum += $case.P
    $weighted += $case.P * $base.PerShare
    $allSummary.Add($summary)
    if ($id -eq 'D') {
        $stop = $base.Rows[$GatekeeperRunoff.AtP-1]
        $receivedBefore = ($base.Rows | Where-Object P -le $stop.P | Measure-Object PV -Sum).Sum
        $saleProceeds = $stop.Cash + $GatekeeperRunoff.Loans*$stop.Receivables + $GatekeeperRunoff.OtherFinance*$stop.OtherFinancial + $GatekeeperRunoff.Current*$stop.CurrentAssets + $GatekeeperRunoff.Fixed*$stop.Fixed + $GatekeeperRunoff.Sale
        $claims = $stop.Assets - $stop.CommonEquity + $GatekeeperRunoff.Costs
        $gatekeeperCheck = [pscustomobject]@{
            Period=$stop.P; SaleProceeds=$saleProceeds; PriorClaimsAndCosts=$claims
            TerminationCommon=[math]::Max(0,$saleProceeds-$claims)
            ContinuationCommon=($base.RawOperatingEquity-$receivedBefore)*[math]::Pow(1+$R,$stop.P)
        }
    }
    foreach ($branch in @('L0','L1')) {
        $legalRows.Add([pscustomobject]@{ID=$id; Branch=$branch; P=$case.P; Base=$base.$branch; Minus100=$down.$branch; Plus100=$up.$branch; NoBorrow=$zero.$branch; Peak=$held.$branch})
    }
    foreach ($row in $base.Rows) {
        $row | Add-Member -NotePropertyName ID -NotePropertyValue $id
        $allAnnual.Add($row)
    }
    $table = @(
        "## $id - $($case.Label)"
        ''
        '### Annual income and owner cash flow'
        ''
        (Write-Grid $base.Rows @('P','GMV','PLRevenue','PFRevenue','FFRevenue','OtherRevenue','Revenue','Processing','Credit','OpFunding','Opex','SBC','EBIT','Margin','Interest','Tax','Minority','CommonNI','Capex','DA','WCInvestment','OtherInvestment','NetInvestment','NetBorrow','OwnerCF','PV') @{Margin='pct'})
        '### Operating balance sheet'
        ''
        (Write-Grid $base.Rows @('P','Cash','Receivables','OtherFinancial','CurrentAssets','Fixed','GoodwillTax','Assets','OperatingLiabs','Deposits','AssetFunding','GeneralDebt','MrelDebt','NCI','CommonEquity','NOA','NOLRemaining') @{})
        '### Terminal calculation'
        ''
        (Write-Grid @($summary) @('TRevenue','TEBIT','TNOPAT','TInterest','TTax','TMinority','TNI','TInvestment','TBorrow','TCF','ExplicitPV','TerminalPV','TailNolPV','ClaimPV') @{})
    )
    $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot "02-model-outcome-$id.md") -Encoding UTF8
}
if ([math]::Abs($sum-1) -gt .000001) { throw "Operating weights sum to $sum" }
$resolution = Get-Resolution $R
$resolutionDown = Get-Resolution ($R - .01)
$resolutionUp = Get-Resolution ($R + .01)
$weighted += $ResolutionProbability * $resolution.PerShare
$allSummary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv') -NoTypeInformation
$allAnnual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
$gatekeeperCheck | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-gatekeeper-check.csv') -NoTypeInformation
$conditional = foreach ($branch in @('L0','L1')) {
    $group = $legalRows | Where-Object Branch -eq $branch
    $entry = [ordered]@{ID=$branch}
    foreach ($sensitivity in @('Base','Minus100','Plus100','NoBorrow','Peak')) {
        $entry[$sensitivity] = ($group | ForEach-Object { $_.P * $_.$sensitivity } | Measure-Object -Sum).Sum
    }
    [pscustomobject]$entry
}
$conditional | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-conditional-legal.csv') -NoTypeInformation
[pscustomobject]@{
    Receipts=$resolution.Receipts; PriorClaimsAndCosts=$resolution.Claims; RawNoClaimPV=$resolution.RawNoClaim; RawPaidPV=$resolution.RawPaid
    UnflooredEquityPV=$resolution.Unfloored; UnflooredPerShare=($resolution.Unfloored/$Shares); BreakEvenLoanRecovery=$resolution.BreakEvenLoanRecovery
    Base=$resolution.PerShare; Minus100=$resolutionDown.PerShare; Plus100=$resolutionUp.PerShare; NoBorrow=$resolution.PerShare; Peak=$resolution.PerShare
} | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-resolution.csv') -NoTypeInformation
if ([math]::Abs($weighted - ($conditional[0].Base * (1 - $ClaimProbability) + $conditional[1].Base * $ClaimProbability)) -gt .00001) {
    throw 'Legal branch and operating valuations do not reconcile'
}
$allSummary | Format-Table ID,P5,P10,LastP,LastRevenue,LastGrowth,LastMargin,TCF,ExplicitPV,TerminalPV,L0,L1,Base,Minus100,Plus100,NoBorrow,Peak,PeakP -AutoSize | Out-Host
$resolution | Format-List | Out-Host
$gatekeeperCheck | Format-List | Out-Host
Write-Output ('Conditional legal L1 year-{0} cash={1:N2}; probability-weighted value per share={2:N4}' -f $ClaimYears,$ClaimNet,$weighted)
