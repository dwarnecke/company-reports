param([switch]$BaseOnly, [scriptblock]$ConfigureInputs)

$ErrorActionPreference = 'Stop'

# All financial inputs and results are USD billions, except $/share and ratios.
$treasury = 0.0506d
$equityPremium = 0.0462d
$g = 0.035d
$blendedTax = 0.24d
$usFederalTax = 0.21d
$usTaxableShare = 0.65d
$nolLimit = 0.80d
$creditUseLimit = 0.25d
$taxFloor = 0.008d
$openingNol = 2.60d
$openingCredits = 0.227d
$dreadnodeNetCash = 0.0746d
$fiddlerCash = 0.400d
$stockDealOwnership = 0.841d
$shareCapCash = 0d
$normalizedMinorityIncome = 0d
$purchaseGoodwillShare = 0.50d
$originalCrwdCoupon = 0.03d
$zsRefinanceFractionP2 = 0.38d
$crwdRefinanceFractionP3 = 0.80d
$preFadePeriod = 5
$stressedCoverageMinimum = 3d
$stressedGrossLeverageMaximum = 3.5d
$shareProxyOverride = $null
$crwdUnreportedCashBridge = 0d
$zsUnreportedCashBridge = 0d
$closingPeriodOffset = 0d
$positiveDebtFundingShare = 1d
$equityCostFractions = @{ Gross = 0.11d; Sales = 0.27d; Research = 0.42d; Admin = 0.20d }

# October 2026 statements. Other asset and liability groups include operating leases.
$crwd = @{
    Cash = 5.366651d; CashMin = 0.550d; Investments = 0.068423d; Restricted = 0.162814d
    Receivables = 1.064101d; Contracts = 1.308377d; OtherAssets = 1.018682d
    Deferred = 5.099822d; OtherLiabs = 1.321297d; Ppe = 1.243559d; Intangibles = 0.818744d
    Goodwill = 2.232186d; BookDebt = 0.746588d; FaceDebt = 0.750d; TotalEquity = 5.953016d
    Minority = 0.040878d
}
$zs = @{
    Cash = 3.891241d; CashMin = 0.300d; Investments = 0d; Restricted = 0d
    Receivables = 0.624987d; Contracts = 0.618554d; OtherAssets = 0.397348d
    Deferred = 2.682160d; OtherLiabs = 0.635549d; Ppe = 0.856108d; Intangibles = 0.201751d
    Goodwill = 1.217831d; BookDebt = 1.696705d; FaceDebt = 1.725d; TotalEquity = 2.793406d
    Minority = 0d
}

# Period 1 beginning December 1, 2026. Company Q4 midpoint and model estimates for FY28.
$q4Revenue = 1.6411d
$q4ServiceRevenue = 0.087d
$postValuationQ4Share = 2d / 3d
$fy28NineMonthRevenue = 5.550d
$fy28NovemberRevenue = 0.670d
$fy28TenMonthServices = 0.292d

# Common period 1 ratios, and prior October capital for the historical return check.
$first = @{
    SubGross = 0.791d; ServiceGross = 0.17d; Sales = 0.345d; Research = 0.280d; Admin = 0.116d
    Cash = 0.075d; Receivables = 0.190d; Contracts = 0.218d; OtherNet = -0.050d; Deferred = 0.830d
    Capex = 0.106d; Da = 0.069d; BoltOn = 0.023d; Charges = 0.050d; Sbc = 0.225d
}
$prior = @{ Equity = 4.059017d; Debt = 0.745099d; Cash = 4.801083d; Investments = 0.081332d }

# Periods 2-10, decimal fractions. Volume includes unit, account and paid module mix changes.
# Costs apply to total revenue. Capex arrays end at period 9. Period 10 solves for steady-state reinvestment.
$cases = [ordered]@{
    A = @{
        Probability = 0.40d; Close = $true; Return = 0.17d; Coupon = 0.063d; WeighSize = @(21d, 36d)
        FalconVolume = @(.19d,.175d,.155d,.138d,.126d,.109d,.089d,.066d,.037d)
        FalconPrice = @(.025d,.023d,.022d,.021d,.019d,.018d,.016d,.015d,.014d)
        ZsStart = 4.75d; ZsVolume = @(0d,.145d,.123d,.113d,.105d,.090d,.078d,.057d,.035d)
        ZsPrice = @(0d,.018d,.017d,.017d,.015d,.014d,.013d,.013d,.013d)
        Services = @(.12d,.11d,.10d,.09d,.085d,.075d,.065d,.055d,.045d)
        SubGross = @(.796d,.803d,.809d,.815d,.818d,.821d,.823d,.825d,.825d)
        ZsGross = @(.769d,.780d,.790d,.798d,.802d,.805d,.807d,.810d,.810d)
        Sales = @(.340d,.326d,.310d,.297d,.283d,.272d,.265d,.261d,.258d)
        Research = @(.275d,.263d,.251d,.241d,.233d,.228d,.224d,.222d,.221d)
        Admin = @(.111d,.102d,.094d,.088d,.083d,.079d,.076d,.075d,.074d)
        Sbc = @(.224d,.210d,.196d,.182d,.167d,.151d,.138d,.128d,.120d)
        Charges = @(.500d,.350d,.175d,.070d,.025d,0d,0d,0d,0d)
        Cash = @(.080d,.078d,.076d,.074d,.073d,.073d,.072d,.072d,.072d)
        Receivables = @(.195d,.190d,.185d,.182d,.179d,.176d,.174d,.173d,.173d)
        Contracts = @(.217d,.214d,.211d,.208d,.206d,.204d,.202d,.200d,.199d)
        OtherNet = @(-.049d,-.049d,-.050d,-.051d,-.052d,-.053d,-.054d,-.055d,-.055d)
        Deferred = @(.793d,.777d,.765d,.757d,.752d,.748d,.745d,.743d,.742d)
        Capex = @(.117d,.110d,.102d,.096d,.093d,.091d,.090d,.090d)
        Da = @(.071d,.074d,.074d,.073d,.071d,.069d,.067d,.065d,.063d)
        BoltOn = @(.023d,.020d,.018d,.016d,.014d,.013d,.012d,.011d,.010d)
    }
    B = @{
        Probability = 0.30d; Close = $true; Return = 0.14d; Coupon = 0.063d; WeighSize = @(17d, 25d)
        FalconVolume = @(.161d,.131d,.111d,.097d,.084d,.072d,.063d,.047d,.033d)
        FalconPrice = @(.020d,.019d,.018d,.016d,.015d,.014d,.013d,.012d,.012d)
        ZsStart = 4.60d; ZsVolume = @(0d,.106d,.094d,.081d,.074d,.063d,.054d,.041d,.032d)
        ZsPrice = @(0d,.013d,.012d,.012d,.011d,.011d,.010d,.010d,.010d)
        Services = @(.10d,.09d,.08d,.075d,.07d,.06d,.055d,.05d,.04d)
        SubGross = @(.792d,.795d,.798d,.801d,.802d,.803d,.804d,.805d,.805d)
        ZsGross = @(.767d,.771d,.774d,.778d,.782d,.784d,.787d,.789d,.790d)
        Sales = @(.349d,.337d,.324d,.312d,.302d,.294d,.288d,.285d,.283d)
        Research = @(.279d,.269d,.258d,.250d,.243d,.238d,.235d,.233d,.232d)
        Admin = @(.114d,.107d,.101d,.095d,.090d,.087d,.084d,.082d,.081d)
        Sbc = @(.230d,.220d,.208d,.196d,.184d,.172d,.160d,.150d,.143d)
        Charges = @(.400d,.240d,.120d,.045d,.020d,0d,0d,0d,0d)
        Cash = @(.081d,.080d,.079d,.077d,.076d,.075d,.074d,.074d,.074d)
        Receivables = @(.199d,.197d,.195d,.192d,.190d,.188d,.186d,.185d,.185d)
        Contracts = @(.218d,.217d,.215d,.213d,.211d,.210d,.209d,.208d,.207d)
        OtherNet = @(-.049d,-.048d,-.048d,-.048d,-.048d,-.048d,-.048d,-.048d,-.048d)
        Deferred = @(.781d,.765d,.751d,.743d,.735d,.729d,.724d,.720d,.718d)
        Capex = @(.116d,.110d,.105d,.100d,.098d,.097d,.096d,.096d)
        Da = @(.070d,.073d,.073d,.072d,.070d,.068d,.066d,.064d,.063d)
        BoltOn = @(.020d,.018d,.016d,.015d,.014d,.013d,.012d,.011d,.010d)
    }
    C = @{
        Probability = 0.20d; Close = $false; Return = 0.15d; Coupon = 0.063d; WeighSize = @(12d, 19d)
        FalconVolume = @(.179d,.143d,.117d,.101d,.091d,.076d,.063d,.049d,.034d)
        FalconPrice = @(.024d,.022d,.021d,.019d,.017d,.016d,.015d,.014d,.014d)
        ZsStart = 0d; ZsVolume = @(0d,0d,0d,0d,0d,0d,0d,0d,0d); ZsPrice = @(0d,0d,0d,0d,0d,0d,0d,0d,0d)
        Services = @(.105d,.09d,.08d,.075d,.065d,.06d,.055d,.05d,.04d)
        SubGross = @(.796d,.801d,.806d,.809d,.812d,.814d,.815d,.815d,.815d)
        ZsGross = @(0d,0d,0d,0d,0d,0d,0d,0d,0d)
        Sales = @(.339d,.326d,.312d,.300d,.290d,.282d,.276d,.271d,.270d)
        Research = @(.275d,.265d,.252d,.244d,.235d,.229d,.225d,.223d,.222d)
        Admin = @(.109d,.101d,.093d,.089d,.083d,.079d,.076d,.075d,.074d)
        Sbc = @(.220d,.205d,.192d,.180d,.166d,.153d,.142d,.133d,.128d)
        Charges = @(.155d,.060d,.025d,0d,0d,0d,0d,0d,0d)
        Cash = @(.075d,.074d,.073d,.072d,.071d,.070d,.070d,.070d,.070d)
        Receivables = @(.190d,.187d,.184d,.182d,.180d,.178d,.176d,.175d,.175d)
        Contracts = @(.216d,.214d,.211d,.208d,.205d,.202d,.200d,.198d,.197d)
        OtherNet = @(-.050d,-.050d,-.051d,-.051d,-.052d,-.052d,-.053d,-.054d,-.054d)
        Deferred = @(.808d,.786d,.768d,.753d,.744d,.737d,.732d,.728d,.725d)
        Capex = @(.108d,.104d,.099d,.095d,.092d,.090d,.089d,.089d)
        Da = @(.070d,.072d,.071d,.069d,.067d,.065d,.063d,.061d,.060d)
        BoltOn = @(.035d,.029d,.025d,.022d,.019d,.017d,.015d,.013d,.012d)
    }
    D = @{
        Probability = 0.09d; Close = $true; Return = 0d; Coupon = 0.080d; WeighSize = @(11.5d, 13d)
        FalconVolume = @(.105d,.041d,.007d,.009d,.018d,.026d,.026d,.028d,.029d)
        FalconPrice = @(-.021d,-.040d,-.048d,-.038d,-.024d,-.015d,-.007d,0d,.004d)
        ZsStart = 4.45d; ZsVolume = @(0d,.028d,.032d,.042d,.046d,.046d,.042d,.038d,.035d)
        ZsPrice = @(0d,-.009d,-.009d,-.006d,-.004d,0d,.003d,.004d,.005d)
        Services = @(.06d,.02d,-.01d,-.01d,.005d,.015d,.02d,.025d,.025d)
        SubGross = @(.775d,.755d,.735d,.729d,.731d,.736d,.740d,.743d,.745d)
        ZsGross = @(.761d,.751d,.742d,.741d,.742d,.743d,.744d,.745d,.745d)
        Sales = @(.355d,.359d,.350d,.344d,.337d,.332d,.327d,.323d,.320d)
        Research = @(.279d,.271d,.260d,.251d,.243d,.237d,.232d,.229d,.227d)
        Admin = @(.118d,.120d,.117d,.112d,.105d,.099d,.094d,.090d,.088d)
        Sbc = @(.234d,.228d,.218d,.204d,.187d,.173d,.160d,.151d,.145d)
        Charges = @(.570d,.410d,.190d,.100d,.050d,.025d,0d,0d,0d)
        Cash = @(.090d,.094d,.094d,.092d,.090d,.088d,.086d,.084d,.084d)
        Receivables = @(.212d,.222d,.230d,.230d,.228d,.225d,.222d,.220d,.219d)
        Contracts = @(.210d,.206d,.201d,.197d,.193d,.189d,.186d,.184d,.184d)
        OtherNet = @(-.047d,-.042d,-.039d,-.039d,-.040d,-.041d,-.042d,-.043d,-.044d)
        Deferred = @(.743d,.698d,.654d,.626d,.612d,.606d,.603d,.602d,.602d)
        Capex = @(.102d,.094d,.085d,.072d,.072d,.073d,.075d,.078d)
        Da = @(.070d,.071d,.068d,.068d,.062d,.060d,.058d,.057d,.056d)
        BoltOn = @(.015d,.009d,.006d,.005d,.005d,.005d,.005d,.005d,.005d)
    }
}

$distress = @{
    Probability = 0.01d; Year = 4; Cash = 1.10d; Receivables = 0.45d; Equipment = 0.25d
    Investments = 0.03d; Platform = 1.20d; FaceDebt = 0.75d; Leases = 0.20d; VendorPayroll = 1.05d
    CustomerCures = 0.65d; UninsuredLiability = 1.30d; Administration = 0.25d
}

if ($null -ne $ConfigureInputs) { . $ConfigureInputs }

function Get-CompoundFactor([decimal]$rate, [int]$periods) {
    $factor = 1d
    for ($year = 0; $year -lt $periods; $year++) { $factor *= 1d + $rate }
    $factor
}

function Get-WorkingCapital($book) {
    $book.CashMin + $book.Receivables + $book.Contracts + $book.OtherAssets - $book.Deferred - $book.OtherLiabs
}

function Get-NwcRatio($ratios) {
    $ratios.Cash + $ratios.Receivables + $ratios.Contracts + $ratios.OtherNet - $ratios.Deferred
}

function Get-Tax([decimal]$income, [decimal]$revenue, $attributes) {
    $floor = $taxFloor * $revenue
    $tax = [Math]::Max($floor, $blendedTax * $income)
    $availableBenefit = $tax - $floor
    $usIncome = [Math]::Max(0d, $income * $usTaxableShare)
    $nolUsed = [Math]::Min($attributes.Nol, [Math]::Min($usIncome * $nolLimit, $availableBenefit / $usFederalTax))
    $nolBenefit = $nolUsed * $usFederalTax
    $creditUsed = [Math]::Min($attributes.Credits, [Math]::Min($availableBenefit - $nolBenefit, ($usIncome - $nolUsed) * $usFederalTax * $creditUseLimit))
    $attributes.Nol -= $nolUsed
    $attributes.Credits -= $creditUsed
    $tax - $nolBenefit - $creditUsed
}

if ((121d / (Get-CompoundFactor 0.10d 2)) -ne 100d) { throw 'Known discount check failed.' }
$r = $treasury + $equityPremium
$crwdNwc = Get-WorkingCapital $crwd
$zsNwc = Get-WorkingCapital $zs
$crwdBookCapital = $crwdNwc + $crwd.Ppe + $crwd.Intangibles + $crwd.Goodwill
$zsBookCapital = $zsNwc + $zs.Ppe + $zs.Intangibles + $zs.Goodwill
$crwdExcessOctober = $crwd.Cash - $crwd.CashMin + $crwd.Investments
$excess = $crwdExcessOctober - $crwd.Minority - $dreadnodeNetCash + $crwdUnreportedCashBridge
$zsExcess = $zs.Cash - $zs.CashMin + $zs.Investments - $shareCapCash + $zsUnreportedCashBridge
$L = $crwd.BookDebt / $crwdBookCapital
$firstRevenue = $q4Revenue * $postValuationQ4Share + $fy28NineMonthRevenue + $fy28NovemberRevenue
$firstServices = $q4ServiceRevenue * $postValuationQ4Share + $fy28TenMonthServices

$baselineOutput = & (Join-Path $PSScriptRoot '01-research-baseline.ps1')
$baselineRows = $baselineOutput[0..6] | ConvertFrom-Csv
$baseTtm = $baselineRows | Where-Object Period -eq 'TTM'
$baseSummary = ($baselineOutput[-1] -split '\r?\n') | Where-Object { $_ -match '^DilutedShareProxyMillions\s*:' }
$shares = [decimal](($baseSummary -split ':')[1].Trim()) / 1000d
if ($null -ne $shareProxyOverride) { $shares = $shareProxyOverride }
$priorCapital = $prior.Equity + $prior.Debt - ($prior.Cash - $crwd.CashMin + $prior.Investments)
$historicalRoic = [decimal]$baseTtm.OperatingIncome / 1000d * (1d - $blendedTax) / (($priorCapital + $crwdBookCapital) / 2d)

if ($crwdBookCapital -ne ($crwd.TotalEquity + $crwd.BookDebt - $crwdExcessOctober) -or
    $zsBookCapital -ne ($zs.TotalEquity + $zs.BookDebt - ($zs.Cash - $zs.CashMin))) { throw 'Opening capital does not reconcile.' }

function Invoke-Value($id, $case, [decimal]$rate, [string]$mode) {
    $noDraw = $mode -eq 'NoBorrow'
    $freeze = $mode -eq 'PreFade'
    $returnOnNewCapital = if ($case.Return -eq 0d) { $rate } else { $case.Return }
    $falcon = $firstRevenue - $firstServices
    $services = $firstServices
    $network = 0d
    $nwc = $crwdNwc
    $productive = $crwd.Ppe + $crwd.Intangibles + $dreadnodeNetCash * (1d - $purchaseGoodwillShare)
    $goodwill = $crwd.Goodwill + $dreadnodeNetCash * $purchaseGoodwillShare
    $debt = $crwd.FaceDebt
    $minority = 0d
    $equity = $nwc + $productive + $goodwill - $debt - $minority
    $attributes = @{ Nol = $openingNol; Credits = $openingCredits }
    $presentPeriodCash = 0d
    $presentDealCash = 0d
    $lastRatios = $null
    $lastOperatingMargin = 0d
    $lastRevenue = $firstRevenue
    $rows = for ($period = 1; $period -le 10; $period++) {
        $index = $period - 2
        $ratioIndex = if ($freeze -and $period -gt $preFadePeriod) { $preFadePeriod - 2 } else { $index }
        if ($period -eq 1) {
            $ratios = $first
            $costs = $first
        } else {
            $falcon *= (1d + $case.FalconVolume[$index]) * (1d + $case.FalconPrice[$index])
            $services *= 1d + $case.Services[$index]
            $network = if ($period -eq 2) { $case.ZsStart } else { $network * (1d + $case.ZsVolume[$index]) * (1d + $case.ZsPrice[$index]) }
            $ratios = @{}
            foreach ($name in @('Cash','Receivables','Contracts','OtherNet','Deferred','Da')) { $ratios[$name] = $case[$name][$ratioIndex] }
            $ratios.BoltOn = $case.BoltOn[$index]
            $ratios.Capex = if ($period -lt 10 -or $freeze) { $case.Capex[$ratioIndex] } else { 0d }
            $costs = @{}
            foreach ($name in @('SubGross','ZsGross','Sales','Research','Admin','Sbc')) { $costs[$name] = $case[$name][$ratioIndex] }
            $costs.ServiceGross = $first.ServiceGross
            $costs.Charges = $case.Charges[$index]
        }
        $revenue = $falcon + $services + $network
        $gross = $falcon * $costs.SubGross + $services * $costs.ServiceGross + $network * $costs.ZsGross
        $sales = $revenue * $costs.Sales
        $research = $revenue * $costs.Research
        $admin = $revenue * $costs.Admin
        $sbc = $revenue * $costs.Sbc  # Allocation already included in the operating expense lines.
        if ($period -gt 1 -and $null -ne $case.SbcExpenseDelta) {
            $incrementalSbc = $revenue * $case.SbcExpenseDelta[$ratioIndex]
            $gross -= $equityCostFractions.Gross * $incrementalSbc
            $sales += $equityCostFractions.Sales * $incrementalSbc
            $research += $equityCostFractions.Research * $incrementalSbc
            $admin += $equityCostFractions.Admin * $incrementalSbc
            $sbc += $incrementalSbc
        }
        $operating = $gross - $sales - $research - $admin - $costs.Charges
        if ($freeze -and $period -gt $preFadePeriod) { $operating = $revenue * $preFadeMargin - $costs.Charges }
        if ($period -eq $preFadePeriod) { $preFadeMargin = ($operating + $costs.Charges) / $revenue }
        $costMargin = $operating / $revenue
        if ($period -eq 10 -and !$freeze) {
            $baseEconomicReturn = if ($case.Return -eq 0d) { $r } else { $case.Return }
            $terminalNetInvestmentRatio = $g / $baseEconomicReturn * $costMargin * (1d - $blendedTax)
            $ratios.Capex = $terminalNetInvestmentRatio + $ratios.Da - $ratios.BoltOn - (Get-NwcRatio $ratios) * $g / (1d + $g)
        }
        $da = $revenue * $ratios.Da
        $capex = $revenue * $ratios.Capex
        $other = $revenue * $ratios.BoltOn
        if ($period -eq 1) { $other += $fiddlerCash }

        $newNwc = $revenue * (Get-NwcRatio $ratios)
        $wcInvestment = $newNwc - $nwc
        $netInvestment = $capex - $da + $other + $wcInvestment
        $draw = [Math]::Max(-$debt, $L * $netInvestment)
        if ($draw -gt 0d) { $draw *= $positiveDebtFundingShare }
        if ($noDraw) { $draw = [Math]::Min(0d, $draw) }

        $interest = $debt * $case.Coupon
        if ($period -le 3) {
            $oldFraction = if ($period -eq 3) { 1d - $crwdRefinanceFractionP3 } else { 1d }
            $interest -= [Math]::Min($debt, $crwd.FaceDebt) * ($case.Coupon - $originalCrwdCoupon) * $oldFraction
        }
        if ($case.Close -and $period -eq 2) { $interest -= $zs.FaceDebt * $case.Coupon * (1d - $zsRefinanceFractionP2) }
        if ($id -eq 'D' -and $period -gt 1 -and $draw -gt 0d) {
            $ebitda = $operating + $da
            $capacity = [Math]::Min($stressedGrossLeverageMaximum * $ebitda - $debt,
                ($ebitda / $stressedCoverageMinimum - $interest) / $case.Coupon)
            $draw = [Math]::Min($draw, [Math]::Max(0d, $capacity))
        }
        $beforeTax = $operating - $interest
        $tax = Get-Tax $beforeTax $revenue $attributes
        $netIncome = $beforeTax - $tax - $normalizedMinorityIncome
        $ownerCash = $netIncome - $netInvestment + $draw
        $nwc = $newNwc
        $productive += $capex - $da + $other * (1d - $purchaseGoodwillShare)
        $goodwill += $other * $purchaseGoodwillShare
        $debt += $draw
        $equity += $netIncome - $ownerCash

        $ownerFraction = if ($case.Close -and $period -gt 1) { $stockDealOwnership } else { 1d }
        $factor = Get-CompoundFactor $rate $period
        $discounted = $ownerCash * $ownerFraction / $factor
        $presentPeriodCash += $discounted
        $dealNwc = 0d; $dealProductive = 0d; $dealGoodwill = 0d; $dealDebt = 0d; $dealEquity = 0d
        if ($case.Close -and $period -eq 1) {
            $dealNwc = $zsNwc; $dealProductive = $zs.Ppe + $zs.Intangibles; $dealGoodwill = $zs.Goodwill
            $dealDebt = $zs.FaceDebt; $dealEquity = $zsBookCapital - $dealDebt
            $nwc += $dealNwc; $productive += $dealProductive; $goodwill += $dealGoodwill
            $debt += $dealDebt; $equity += $dealEquity
            $closingFactor = $factor * (1d + $rate * $closingPeriodOffset)
            $presentDealCash = $zsExcess * $stockDealOwnership / $closingFactor
        }
        $cashBalance = $revenue * $ratios.Cash
        $arBalance = $revenue * $ratios.Receivables
        $contractBalance = $revenue * $ratios.Contracts
        $deferredBalance = $revenue * $ratios.Deferred
        $otherOperatingNet = $revenue * $ratios.OtherNet
        if ($case.Close -and $period -eq 1) {
            $cashBalance += $zs.CashMin; $arBalance += $zs.Receivables; $contractBalance += $zs.Contracts
            $deferredBalance += $zs.Deferred; $otherOperatingNet += $zs.OtherAssets - $zs.OtherLiabs
        }
        $capital = $nwc + $productive + $goodwill
        if ([Math]::Abs($capital - $debt - $minority - $equity) -gt 0.000000001d -or
            [Math]::Abs($nwc - ($cashBalance + $arBalance + $contractBalance - $deferredBalance + $otherOperatingNet)) -gt 0.000000001d) {
            throw "Operating balance check failed for $id $mode period $period."
        }
        if ($productive -lt 0d -or $ratios.Capex -lt 0d -or $debt -lt 0d) { throw "Negative asset, capex or debt in $id $mode period $period." }
        $growth = if ($period -eq 1) { 0d } else { $revenue / $lastRevenue - 1d }
        $lastRatios = $ratios; $lastOperatingMargin = $costMargin; $lastRevenue = $revenue
        [pscustomobject][ordered]@{
            ID=$id; Mode=$mode; P=$period; Rev=$revenue; Growth=$growth; Falcon=$falcon; Services=$services; Zscaler=$network
            Gross=$gross; Sales=$sales; RD=$research; GA=$admin; SBC=$sbc; Charges=$costs.Charges; EBIT=$operating; Margin=$costMargin
            Interest=$interest; Tax=$tax; NI=$netIncome; DA=$da; Capex=$capex; WC=$wcInvestment; Other=$other
            NetInvest=$netInvestment; Borrow=$draw; FCFE=$ownerCash; LegacyFCFE=$ownerCash*$ownerFraction; PV=$discounted
            Cash=$cashBalance; AR=$arBalance; Commissions=$contractBalance; Deferred=$deferredBalance; OtherOperatingNet=$otherOperatingNet
            NWC=$nwc; Productive=$productive; Goodwill=$goodwill; Capital=$capital; Debt=$debt; Minority=$minority; OpEquity=$equity
            NOLLeft=$attributes.Nol; CreditsLeft=$attributes.Credits; DealNWC=$dealNwc; DealProductive=$dealProductive
            DealGoodwill=$dealGoodwill; DealDebt=$dealDebt; DealEquity=$dealEquity
        }
    }

    $terminalRevenue = $lastRevenue * (1d + $g)
    $terminalEbit = $terminalRevenue * $lastOperatingMargin
    $terminalTax = [Math]::Max($terminalRevenue * $taxFloor, ($terminalEbit - $debt * $case.Coupon) * $blendedTax)
    $terminalNopat = $terminalEbit * (1d - $blendedTax)
    $terminalNi = $terminalEbit - $debt * $case.Coupon - $terminalTax - $normalizedMinorityIncome * (1d + $g)
    $terminalNetInvest = $g / $returnOnNewCapital * $terminalNopat
    $terminalBorrow = if ($noDraw) { 0d } else { $L * $terminalNetInvest }
    if ($terminalBorrow -gt 0d) { $terminalBorrow *= $positiveDebtFundingShare }
    $terminalFcfe = $terminalNi - $terminalNetInvest + $terminalBorrow
    $terminalDA = $terminalRevenue * $lastRatios.Da
    $terminalCapex = $terminalRevenue * $lastRatios.Capex
    $terminalWc = $terminalRevenue * (Get-NwcRatio $lastRatios) - $nwc
    $terminalOther = $terminalNetInvest - $terminalCapex + $terminalDA - $terminalWc
    if (!$freeze -and $rate -eq $r -and [Math]::Abs($terminalOther - $terminalRevenue * $lastRatios.BoltOn) -gt 0.000000001d) { throw "Terminal reinvestment ratios failed for $id $mode." }
    $terminalFraction = if ($case.Close) { $stockDealOwnership } else { 1d }
    $terminalValue = $terminalFcfe / ($rate - $g)
    $presentTerminal = $terminalValue * $terminalFraction / (Get-CompoundFactor $rate 10)
    $raw = ($presentPeriodCash + $presentTerminal + $presentDealCash + $excess) / $shares
    return @{
        Rows = $rows
        Summary = [pscustomobject][ordered]@{
            ID=$id; Mode=$mode; Probability=$case.Probability; R=$returnOnNewCapital; ReinvestPct=$g/$returnOnNewCapital
            Rate=$rate; Period5=$rows[4].Rev; SizeGap5=$rows[4].Rev/$case.WeighSize[0]-1d
            Period10=$rows[9].Rev; SizeGap10=$rows[9].Rev/$case.WeighSize[1]-1d; Growth10=$rows[9].Growth; Margin10=$lastOperatingMargin
            TR=$terminalRevenue; TE=$terminalEbit; TNOPAT=$terminalNopat; TInterest=$debt*$case.Coupon; TTax=$terminalTax; TNI=$terminalNi
            TDA=$terminalDA; TCapex=$terminalCapex; TWC=$terminalWc; TOther=$terminalOther; TNetInvest=$terminalNetInvest
            TBorrow=$terminalBorrow; TFCFE=$terminalFcfe; TV=$terminalValue; PVForecast=$presentPeriodCash; PVTerminal=$presentTerminal
            PVTargetCash=$presentDealCash; Excess=$excess; Unfloored=$raw; Value=[Math]::Max(0d,$raw)
        }
    }
}

$constants = [pscustomobject][ordered]@{
    Rate=$r; Treasury=$treasury; ERP=$equityPremium; G=$g; Shares=$shares; Excess=$excess; L=$L
    OctoberCapital=$crwdBookCapital; PriorOctoberCapital=$priorCapital; TtmROIC=$historicalRoic
    CrwdNWC=$crwdNwc; ZsNWC=$zsNwc; ZsCapital=$zsBookCapital; ZsExcess=$zsExcess; P1Rev=$firstRevenue; P1Services=$firstServices
}
'CONSTANTS'; $constants | ConvertTo-Csv -NoTypeInformation
$modes = if ($BaseOnly) { @('Base') } else { @('Base','RateDown','RateUp','NoBorrow','PreFade') }
$summaries = foreach ($id in $cases.Keys) {
    foreach ($mode in $modes) {
        $discount = switch ($mode) { 'RateDown' { $r - 0.01d }; 'RateUp' { $r + 0.01d }; default { $r } }
        $result = Invoke-Value $id $cases[$id] $discount $mode
        if ($mode -eq 'Base') { $storedRows = @($storedRows) + $result.Rows }
        $result.Summary
    }
}
'SCHEDULES'; $storedRows | Where-Object { $null -ne $_ } | ConvertTo-Csv -NoTypeInformation
'VALUATIONS'; $summaries | ConvertTo-Csv -NoTypeInformation

$proceeds = $distress.Cash + $distress.Receivables + $distress.Equipment + $distress.Investments + $distress.Platform
$claims = $distress.FaceDebt + $distress.Leases + $distress.VendorPayroll + $distress.CustomerCures + $distress.UninsuredLiability + $distress.Administration
$residual = $proceeds - $claims
$eRaw = $residual / (Get-CompoundFactor $r $distress.Year) / $shares
$total = [Math]::Max(0d,$eRaw) * $distress.Probability
$unflooredTotal = $eRaw * $distress.Probability
$probabilities = $distress.Probability
foreach ($summary in $summaries | Where-Object Mode -eq 'Base') {
    $total += $summary.Probability * $summary.Value
    $unflooredTotal += $summary.Probability * $summary.Unfloored
    $probabilities += $summary.Probability
}
if ($probabilities -ne 1d) { throw 'Probability sum differs from one.' }
'RECOVERY AND TOTAL'; [pscustomobject][ordered]@{
    RecoveryDatePeriod=$distress.Year; GrossRecovery=$proceeds; Claims=$claims; Residual=$residual; Unfloored=$eRaw
    RateDownUnfloored=$residual / (Get-CompoundFactor ($r - 0.01d) $distress.Year) / $shares
    RateUpUnfloored=$residual / (Get-CompoundFactor ($r + 0.01d) $distress.Year) / $shares
    RecoveryPerShare=[Math]::Max(0d,$eRaw); ProbabilityTotal=$probabilities; WeightedUnfloored=$unflooredTotal; WeightedValue=$total
} | ConvertTo-Csv -NoTypeInformation
