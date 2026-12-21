param(
    [string]$Assumption = '',
    [decimal]$Override = 0,
    [switch]$RunRanges,
    [switch]$ExportSchedules
)
$ErrorActionPreference = 'Stop'

$riskFree = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$discountRate = $riskFree + $equityRiskPremium
$valuationDate = [datetime]'2026-12-19'
$shares = [decimal]386.535226
$excess = [decimal]0
$openingGeneralDebt = [decimal]734
$openingNci = [decimal]231
$reportedCommonEquity = [decimal]2363
$debtShare = $openingGeneralDebt / ($openingGeneralDebt + $openingNci + $reportedCommonEquity)
$openingGoodwill = [decimal]659
$resolutionBook = @{ Liquid=6332; Loans=10001; OtherFinancial=518; Settlement=522; OtherTangible=584; AcquiredIntangibles=982; Liabilities=16345 }
$resolutionRecovery = @{ Liquid=[decimal]0.985; Loans=[decimal]0.85; OtherFinancial=[decimal]0.75; Settlement=[decimal]0.90; OtherTangible=[decimal]0.45; AcquiredIntangibles=[decimal]0 }
$resolutionCosts = [decimal]200
$q4 = @{ GMV=43600; Revenue=1057; GainOnSale=51; OneTimeSaleGain=15; Network=550; Services=162; Ads=63; LoanInterest=195; TreasuryInterest=36; TransactionMargin=429; AdjustedOp=110; SBC=51; DA=19; InterestReclass=15; Capex=9 }
# Overlap between the quarter and year bridge uses the actual number of days.
$reportedYtdGmv = [decimal]106353
$annual2026Gmv = $reportedYtdGmv + [decimal]$q4.GMV
$fy26Users = [decimal]123
$fy26Ticket = [decimal]112
$fy26Frequency = $annual2026Gmv / ($fy26Users * $fy26Ticket)
$observedNetOperatingFinance = [decimal](3536 + 2796 + 10001 + 518 - 12733 - 994)
$septemberWC = [decimal](522 - 1007 - 484)
$septemberOtherNet = [decimal](535 + 25 - 393)
$septemberFixed = [decimal](24 + 323)
$septemberQuarterBaseGmv = [decimal]145053
$shortLoanSaleMarkdown = [decimal]0.00150
$otherFundingFixed = [decimal]40
$otherFundingPerGmv = [decimal]0.00015
$fy26ShortBook = [decimal]6100
$fy26FairBook = [decimal]4250
$fy26SecuritizationAssets = [decimal]530
$fy26Deposits = [decimal]12950
$fy26LinkedFunding = [decimal]1050
$fy26Liquidity = [decimal]6400
$fy26WC = $septemberWC * $annual2026Gmv / $septemberQuarterBaseGmv
$fy26Fixed = $septemberFixed + [decimal]$q4.Capex - [decimal]$q4.DA
$fy26FinanceNet = $fy26ShortBook + $fy26FairBook + $fy26SecuritizationAssets + $fy26Liquidity - $fy26Deposits - $fy26LinkedFunding
$commonInputs = [ordered]@{
    TerminalGrowth = [decimal]0.03
    MerchantPricing = [decimal]1.00
    CreditLossMultiplier = [decimal]1.00
    FairYieldShift = [decimal]0.00
    SoldGain = [decimal]0.0105
    OverheadMultiplier = [decimal]1.00
    ShortFundingSpread = [decimal]0.00
    DirectInterchange = [decimal]0.0065
    CapitalIntensity = [decimal]1.00
    AdoptionMultiplier = [decimal]1.00
    TaxLossUsable = [decimal]850
    CashTaxRate = [decimal]0.25
    ValuationShares = $shares
    ProtectedROIC = [decimal]0.115
    SoftwareCapexMultiplier = [decimal]1.00
    ShortSaleMarkdown = $shortLoanSaleMarkdown
    OtherFundingCost = [decimal]1.00
}

# Ratios below are fractions of GMV, except expense, capex and D&A ratios
# (fractions of revenue), retention fractions, and yields on loan balances.
# Three-point paths are calendar 2027, 2032 and 2036. Annual arrays are 2027-36.
$scenarios = [ordered]@{
    A = @{
        Name='Checkout Compounding'; Probability=[decimal]0.45; P5=8000; P10=12500; Protected=$true
        Users=@(.09,.08,.065,.075,.068,.058,.048,.035,.023,.014); Frequency=@(.07,.067,.022,.072,.057,.046,.038,.026,.014,.006)
        Fair=@(.160,.190,.195); Full=@(.115,.143,.160); Direct=@(.15,.21,.25); Merchant=@(1,.99,.97)
        ShortRetain=@(.74,.73,.72); FairRetain=@(.62,.60,.60); FairDays=@(111,116,116); Liquidity=@(.48,.39,.35)
        FairYield=@(.180,.167,.162); Deposits=@(.0245,.0235,.0235); LiquidityYield=@(.027,.027,.027)
        Tech=@(.111,.086,.081); Marketing=@(.100,.084,.078); Service=@(.046,.031,.027); General=@(.071,.055,.052)
        DA=@(.016,.013,.012); Capex=@(.010,.013,.012); WC=@(.0065,.0061,.0058); RiskCapital=@(.197,.195,.192)
        DepositSavings=@(0,0,0); CreditBase=@(1.00,.98,.97); DebtRate=@(.073,.061,.060)
        UsProfitShare=@(.38,.45,.46); Subsidy=@(.0090,.0086,.0083); Fee=@(.0034,.0032,.0030)
    }
    B = @{
        Name='Everyday Wallet'; Probability=[decimal]0.20; P5=10500; P10=20000; Protected=$false
        Users=@(.105,.105,.083,.114,.102,.089,.073,.053,.032,.017); Frequency=@(.105,.112,.045,.111,.093,.074,.058,.039,.020,.008)
        Fair=@(.158,.175,.175); Full=@(.125,.230,.315); Direct=@(.18,.36,.48); Merchant=@(1,.99,.98)
        ShortRetain=@(.73,.71,.70); FairRetain=@(.62,.59,.57); FairDays=@(111,117,117); Liquidity=@(.48,.38,.34)
        FairYield=@(.180,.170,.168); Deposits=@(.0245,.0230,.0225); LiquidityYield=@(.027,.027,.027)
        Tech=@(.117,.091,.080); Marketing=@(.103,.096,.083); Service=@(.046,.030,.026); General=@(.071,.052,.044)
        DA=@(.016,.014,.013); Capex=@(.013,.017,.014); WC=@(.0064,.0053,.0049); RiskCapital=@(.200,.195,.192)
        DepositSavings=@(0,0,0); CreditBase=@(1.01,.98,.96); DebtRate=@(.073,.061,.060)
        UsProfitShare=@(.39,.45,.45); Subsidy=@(.0090,.0086,.0084); Fee=@(.0034,.00315,.0030)
    }
    C = @{
        Name='U.S. Bank Scale'; Probability=[decimal]0.10; P5=9500; P10=16000; Protected=$false
        Users=@(.092,.105,.079,.104,.090,.077,.063,.045,.024,.016); Frequency=@(.075,.093,.028,.086,.068,.063,.051,.030,.016,.007)
        Fair=@(.165,.212,.225); Full=@(.115,.147,.163); Direct=@(.15,.23,.27); Merchant=@(1,1.00,.98)
        ShortRetain=@(.75,.74,.72); FairRetain=@(.63,.67,.65); FairDays=@(113,122,120); Liquidity=@(.48,.42,.38)
        FairYield=@(.182,.173,.165); Deposits=@(.0250,.0245,.0240); LiquidityYield=@(.027,.027,.027)
        Tech=@(.112,.090,.082); Marketing=@(.101,.088,.080); Service=@(.047,.033,.029); General=@(.075,.058,.051)
        DA=@(.016,.014,.013); Capex=@(.012,.015,.013); WC=@(.0065,.0060,.0058); RiskCapital=@(.205,.211,.202)
        DepositSavings=@(0,.00045,.00050); CreditBase=@(1.02,1.01,.99); DebtRate=@(.075,.063,.061)
        UsProfitShare=@(.39,.56,.57); Subsidy=@(.0090,.0088,.0084); Fee=@(.0034,.0032,.0030)
    }
    D = @{
        Name='Checkout Commoditization'; Probability=[decimal]0.20; P5=5500; P10=6500; Protected=$false
        Users=@(.052,.037,.015,.047,.038,.028,.022,.017,.015,.013); Frequency=@(.042,.020,-.021,.027,.017,.012,.010,.007,.006,.004)
        Fair=@(.155,.161,.161); Full=@(.117,.146,.155); Direct=@(.15,.22,.25); Merchant=@(.98,.86,.83)
        ShortRetain=@(.74,.71,.70); FairRetain=@(.62,.56,.55); FairDays=@(111,109,107); Liquidity=@(.48,.37,.34)
        FairYield=@(.175,.161,.159); Deposits=@(.0245,.0237,.0235); LiquidityYield=@(.027,.027,.027)
        # Lost defaults remove cohorts whose reacquisition spend no longer pays.
        # D keeps the servicing and compliance platform for the retained book.
        Tech=@(.115,.098,.087); Marketing=@(.098,.066,.054); Service=@(.046,.035,.031); General=@(.073,.066,.060)
        DA=@(.016,.014,.013); Capex=@(.010,.011,.011); WC=@(.0064,.0058,.0056); RiskCapital=@(.195,.193,.190)
        DepositSavings=@(0,0,0); CreditBase=@(1.01,.99,.97); DebtRate=@(.073,.064,.062)
        UsProfitShare=@(.36,.33,.32); Subsidy=@(.0088,.0074,.0070); Fee=@(.0034,.00305,.0029)
    }
    E = @{
        Name='Funding Franchise Break'; Probability=[decimal]0.04; P5=3800; P10=4800; Protected=$false
        Users=@(.035,-.024,-.088,-.035,.018,.033,.032,.025,.019,.013); Frequency=@(.035,-.050,-.074,-.040,.027,.026,.021,.014,.009,.006)
        Fair=@(.145,.091,.102); Full=@(.13,.20,.21); Direct=@(.15,.23,.26); Merchant=@(.99,.97,.95)
        ShortRetain=@(.73,.66,.66); FairRetain=@(.58,.45,.48); FairDays=@(108,99,102); Liquidity=@(.48,.47,.42)
        FairYield=@(.180,.176,.173); Deposits=@(.0265,.0310,.0280); LiquidityYield=@(.027,.027,.027)
        Tech=@(.114,.100,.090); Marketing=@(.094,.076,.072); Service=@(.050,.039,.035); General=@(.082,.067,.060)
        DA=@(.016,.015,.014); Capex=@(.010,.011,.011); WC=@(.0063,.0052,.0050); RiskCapital=@(.210,.222,.205)
        DepositSavings=@(0,0,0); CreditBase=@(1.05,1.06,1.01); DebtRate=@(.080,.081,.071)
        UsProfitShare=@(.36,.34,.34); Subsidy=@(.0088,.0090,.0088); Fee=@(.0034,.00317,.0030)
    }
    F = @{ Name='Bank Resolution'; Probability=[decimal]0.01 }
}
$testRanges = [ordered]@{
    TerminalGrowth=@([decimal]0.025,[decimal]0.0375)
    MerchantPricing=@([decimal]0.92,[decimal]1.06)
    CreditLossMultiplier=@([decimal]0.87,[decimal]1.19)
    FairYieldShift=@([decimal]-0.022,[decimal]0.018)
    SoldGain=@([decimal]0.004,[decimal]0.018)
    OverheadMultiplier=@([decimal]0.91,[decimal]1.11)
    ShortFundingSpread=@([decimal]-0.003,[decimal]0.0065)
    DirectInterchange=@([decimal]0.0045,[decimal]0.0095)
    CapitalIntensity=@([decimal]0.85,[decimal]1.18)
    AdoptionMultiplier=@([decimal]0.88,[decimal]1.10)
    TaxLossUsable=@([decimal]300,[decimal]1500)
    CashTaxRate=@([decimal]0.206,[decimal]0.29)
    ValuationShares=@([decimal]384.54,[decimal]403.0)
    ProtectedROIC=@([decimal]0.105,[decimal]0.145)
    SoftwareCapexMultiplier=@([decimal]0.80,[decimal]1.35)
    ShortSaleMarkdown=@([decimal]0.0012,[decimal]0.0019)
    OtherFundingCost=@([decimal]0.80,[decimal]1.30)
}

function Get-PathValue($Points, [int]$Index) {
    if ($Index -le 5) { return [decimal]$Points[0] + ([decimal]$Points[1] - [decimal]$Points[0]) * $Index / 5 }
    return [decimal]$Points[1] + ([decimal]$Points[2] - [decimal]$Points[1]) * ($Index - 5) / 4
}

function Get-Blend([decimal]$Prior, [decimal]$Current, [decimal]$PriorWeight, [decimal]$CurrentWeight) {
    return $Prior * $PriorWeight + $Current * $CurrentWeight
}

function Get-QuarterBridge {
    $costLevel = [decimal]$q4.TransactionMargin - [decimal]$q4.AdjustedOp
    # Add back borrowing interest embedded in reported TMD and remove estimated
    # legacy-pool gain. Borrowing expense is later charged on opening debt.
    return @{
        GMV=[decimal]$q4.GMV; Revenue=[decimal]$q4.Revenue - [decimal]$q4.OneTimeSaleGain
        Network=[decimal]$q4.Network; Services=[decimal]$q4.Services; Ads=[decimal]$q4.Ads
        LoanInterest=[decimal]$q4.LoanInterest; TreasuryInterest=[decimal]$q4.TreasuryInterest
        Gain=[decimal]$q4.GainOnSale - [decimal]$q4.OneTimeSaleGain
        Processing=[decimal]270; Credit=[decimal]220; OperatingFunding=[decimal]123
        Tech=[decimal]109; Marketing=[decimal]103; Service=[decimal]47; General=$costLevel - 259
        SBC=[decimal]$q4.SBC; DA=[decimal]$q4.DA; Capex=[decimal]$q4.Capex
        DebtRate=[decimal]0.078; UsProfitShare=[decimal]0.38
        ShortBook=$fy26ShortBook; FairBook=$fy26FairBook; InvolvedAssets=$fy26SecuritizationAssets
        FinNet=$fy26FinanceNet; WC=$fy26WC; Deposits=$fy26Deposits; Linked=$fy26LinkedFunding; Liquidity=$fy26Liquidity
        RWA=$fy26ShortBook*[decimal]0.66 + $fy26FairBook*[decimal]0.87 + $fy26SecuritizationAssets*[decimal]0.90 + $annual2026Gmv*[decimal]0.012
    }
}

function Get-CalendarProjection($Scenario, [string]$Id, $Inputs) {
    $calendar = [System.Collections.Generic.List[object]]::new()
    $calendar.Add((Get-QuarterBridge))
    $active = $fy26Users
    $frequency = $fy26Frequency
    $ticket = $fy26Ticket
    $last = $calendar[0]
    for ($i = 0; $i -lt 10; $i++) {
        $ratio = @{}
        foreach ($key in @('Fair','Full','Direct','Merchant','ShortRetain','FairRetain','FairDays','Liquidity','FairYield','Deposits','LiquidityYield','Tech','Marketing','Service','General','DA','Capex','WC','RiskCapital','DepositSavings','CreditBase','DebtRate','UsProfitShare','Subsidy','Fee')) {
            $ratio[$key] = Get-PathValue $Scenario[$key] $i
        }

        $active *= 1 + [decimal]$Scenario.Users[$i] * $Inputs.AdoptionMultiplier
        $frequency *= 1 + [decimal]$Scenario.Frequency[$i] * $Inputs.AdoptionMultiplier
        $ticket *= [decimal]1.022
        $gmv = $active * $frequency * $ticket
        $fairGmv = $gmv * $ratio.Fair
        $fullGmv = $gmv * $ratio.Full
        $shortGmv = $gmv - $fairGmv - $fullGmv
        $direct = $ratio.Direct

        $shortBook = $shortGmv * $ratio.ShortRetain * [decimal]27 / 365
        $fairBook = $fairGmv * $ratio.FairRetain * $ratio.FairDays / 365
        $loanBook = $shortBook + $fairBook
        $involved = $loanBook * [decimal]0.052
        $linked = $loanBook * [decimal]0.097
        $rwa = $shortBook * [decimal]0.66 + $fairBook * [decimal]0.87 + $involved * [decimal]0.90 + $gmv * [decimal]0.012
        $targetFinanceNet = ($rwa * $ratio.RiskCapital + $gmv * [decimal]0.0083) * $Inputs.CapitalIntensity
        $deposits = ($loanBook + $involved - $linked - $targetFinanceNet) / (1 - $ratio.Liquidity)
        if ($deposits -lt 0) { throw 'Unfundable negative deposit solution' }
        $liquidity = $deposits * $ratio.Liquidity
        $financeNet = $loanBook + $involved + $liquidity - $linked - $deposits
        $wc = -$gmv * $ratio.WC

        $network = ($shortGmv * [decimal]0.0162 + $fullGmv * [decimal]0.0063 + $fairGmv * $ratio.Subsidy) * (1 - $direct) * $ratio.Merchant * $Inputs.MerchantPricing + $gmv * $direct * $Inputs.DirectInterchange
        $premiumUse = [decimal]0.004 + ($direct - [decimal]0.15) * [decimal]0.050
        $services = $gmv * $ratio.Fee + $active * $premiumUse * [decimal]72
        $ads = $active * ([decimal]1.75 + ($direct - [decimal]0.15) * [decimal]3.5)
        $loanInterest = ($fairBook + $last.FairBook) / 2 * ($ratio.FairYield + $Inputs.FairYieldShift) + $shortGmv * [decimal]0.00085 + ($involved + $last.InvolvedAssets) / 2 * [decimal]0.035
        $treasuryInterest = ($liquidity + $last.Liquidity) / 2 * $ratio.LiquidityYield
        $gain = $fairGmv * (1 - $ratio.FairRetain) * [decimal]0.85 * $Inputs.SoldGain
        $revenue = $network + $services + $ads + $loanInterest + $treasuryInterest + $gain

        $creditStress = [decimal]1
        if ($i -eq 2) { $creditStress = [decimal]1.20 }
        if ($i -eq 3) { $creditStress = [decimal]1.08 }
        if ($Id -eq 'E' -and $i -ge 1 -and $i -le 3) { $creditStress += [decimal]0.13 }
        $credit = ($shortGmv * [decimal]0.0050 * $ratio.ShortRetain / [decimal]0.74 + $fairGmv * [decimal]0.0140 * $ratio.FairRetain / [decimal]0.62) * $ratio.CreditBase * $creditStress * $Inputs.CreditLossMultiplier
        $processing = $gmv * ([decimal]0.00615 + ($direct - [decimal]0.15) * [decimal]0.0029 - $i * [decimal]0.000035)
        # The sale adjustment is charged on short sold loans only. Keep other
        # funding costs beyond deposit coupons and explicit linked debt service.
        $funding = ($deposits + $last.Deposits) / 2 * ($ratio.Deposits + $Inputs.ShortFundingSpread) + ($linked + $last.Linked) / 2 * [decimal]0.054 + $shortGmv * $Inputs.ShortSaleMarkdown * (1 - $ratio.ShortRetain) / [decimal]0.26 + ($otherFundingFixed + $gmv * $otherFundingPerGmv) * $Inputs.OtherFundingCost - $gmv * $ratio.DepositSavings

        # Functional operating expense ratios include economic SBC. Extract it
        # for display, then deduct it explicitly with the other overhead below.
        $sbc = $revenue * ([decimal]0.035 - [decimal]0.0011 * $i)
        $op = @{
            GMV=$gmv; Revenue=$revenue; Network=$network; Services=$services; Ads=$ads; LoanInterest=$loanInterest; TreasuryInterest=$treasuryInterest; Gain=$gain
            Processing=$processing; Credit=$credit; OperatingFunding=$funding
            Tech=$revenue * $ratio.Tech * $Inputs.OverheadMultiplier - $sbc * [decimal]0.48
            Marketing=$revenue * $ratio.Marketing * $Inputs.OverheadMultiplier - $sbc * [decimal]0.32
            Service=$revenue * $ratio.Service * $Inputs.OverheadMultiplier - $sbc * [decimal]0.05
            General=$revenue * $ratio.General * $Inputs.OverheadMultiplier - $sbc * [decimal]0.15
            SBC=$sbc; DA=$revenue * $ratio.DA; Capex=$revenue * $ratio.Capex * $Inputs.SoftwareCapexMultiplier
            Users=$active; Frequency=$frequency; Ticket=$ticket; FairGmv=$fairGmv; FullGmv=$fullGmv; ShortGmv=$shortGmv; Direct=$direct
            ShortBook=$shortBook; FairBook=$fairBook; InvolvedAssets=$involved; FinNet=$financeNet; WC=$wc; Deposits=$deposits; Linked=$linked; Liquidity=$liquidity; RWA=$rwa
            DebtRate=$ratio.DebtRate; UsProfitShare=$ratio.UsProfitShare
        }
        $calendar.Add($op)
        $last = $op
    }
    return ,$calendar
}

function Get-OutcomeValue([string]$Id, $Scenario, $Inputs, [decimal]$Rate, [string]$Mode='Base') {
    if ($Id -eq 'F') {
        $recoveredAssets = [decimal]0
        foreach ($asset in $resolutionRecovery.Keys) { $recoveredAssets += $resolutionBook[$asset] * $resolutionRecovery[$asset] }
        $rawRecovery = ($recoveredAssets - $resolutionBook.Liabilities - $resolutionCosts) / $Inputs.ValuationShares
        $commonRecovery = $rawRecovery
        if ($commonRecovery -lt 0) { $commonRecovery = 0 }
        return [pscustomobject]@{ ID=$Id; Probability=$Scenario.Probability; Raw=$rawRecovery; Value=$commonRecovery; PVPeriods=0; PVTerminal=0; RecoveredAssets=$recoveredAssets }
    }
    $calendar = Get-CalendarProjection $Scenario $Id $Inputs
    $periods = [System.Collections.Generic.List[object]]::new()
    $flowKeys = @('GMV','Revenue','Network','Services','Ads','LoanInterest','TreasuryInterest','Gain','Processing','Credit','OperatingFunding','Tech','Marketing','Service','General','SBC','DA','Capex')
    $balanceKeys = @('ShortBook','FairBook','InvolvedAssets','FinNet','WC','Deposits','Linked','Liquidity','RWA')
    $q4Days = [decimal]92
    $decemberStubDays = [decimal]12
    $q4Before = 1 - $decemberStubDays / $q4Days
    $openingFin = Get-Blend $observedNetOperatingFinance $fy26FinanceNet (1-$q4Before) $q4Before
    $openingWC = Get-Blend $septemberWC $fy26WC (1-$q4Before) $q4Before
    $fixed = Get-Blend $septemberFixed $fy26Fixed (1-$q4Before) $q4Before
    $otherNet = $septemberOtherNet
    $openingTaxLoss = [decimal]$Inputs.TaxLossUsable
    $debt = $openingGeneralDebt
    $discountFactor = [decimal]1
    $pvPeriods = [decimal]0
    $pvPreFinancingPeriods = [decimal]0
    $maximumBalanceError = [decimal]0
    $priorRevenue = [decimal]4105
    $pre = $null

    for ($p = 1; $p -le 10; $p++) {
        $prior = $calendar[$p-1]
        $current = $calendar[$p]
        $year = $valuationDate.Year + $p
        $periodEnd = $valuationDate.AddYears($p)
        $days = [decimal]([datetime]::new($year + 1,1,1) - [datetime]::new($year,1,1)).Days
        $lastYearDays = [decimal]([datetime]::new($year,1,1) - [datetime]::new($year - 1,1,1)).Days
        if ($p -eq 1) { $lastYearDays = $q4Days }
        $currentFraction = 1 - $decemberStubDays / $days
        $f = @{}
        foreach ($key in $flowKeys) { $f[$key] = Get-Blend $prior[$key] $current[$key] ($decemberStubDays / $lastYearDays) $currentFraction }
        foreach ($key in $balanceKeys) { $f[$key] = Get-Blend $prior[$key] $current[$key] (1-$currentFraction) $currentFraction }
        $ebit = $f.Revenue - $f.Processing - $f.Credit - $f.OperatingFunding - $f.Tech - $f.Marketing - $f.Service - $f.General - $f.SBC - $f.DA

        if ($p -eq 6) {
            $pre = @{ Margin=$ebit/$f.Revenue; WC=$f.WC/$f.Revenue; Capex=$f.Capex/$f.Revenue; DA=$f.DA/$f.Revenue }
        }
        if ($Mode -eq 'HoldRatios' -and $p -gt 6) {
            $f.WC = $pre.WC * $f.Revenue
            $f.Capex = $pre.Capex * $f.Revenue
            $f.DA = $pre.DA * $f.Revenue
            $ebit = $pre.Margin * $f.Revenue
        }

        $generalInterest = $debt * $current.DebtRate
        $pretax = $ebit - $generalInterest
        # Use a bounded pool for profitable European entities. A residual tax
        # charge in loss years reflects profitable countries amid group losses.
        $taxBase = $pretax
        if ($taxBase -lt 0) { $taxBase = [decimal]0 }
        $eligibleIncome = $taxBase * (1 - $current.UsProfitShare) * [decimal]0.65
        $lossUsed = $eligibleIncome
        if ($lossUsed -gt $openingTaxLoss) { $lossUsed = $openingTaxLoss }
        $openingTaxLoss -= $lossUsed
        $taxLeakage = [decimal]0
        if ($p -le 3) { $taxLeakage = [decimal]24 * (4 - $p) / 3 }
        $tax = ($taxBase - $lossUsed) * $Inputs.CashTaxRate + $taxLeakage
        $at1AndNciCost = [decimal]22
        $commonIncome = $pretax - $tax - $at1AndNciCost

        $operatingWcInvestment = $f.WC - $openingWC
        $otherInvestment = $f.FinNet - $openingFin
        if ($p -eq 1) {
            # Settlement cash against a liability already accrued at September.
            $otherInvestment += [decimal]16
            $otherNet += [decimal]16
        }
        $investment = $f.Capex - $f.DA + $operatingWcInvestment + $otherInvestment
        $newBorrowing = $debtShare * $investment
        if ($Id -eq 'E' -and $p -ge 2 -and $p -le 5 -and $newBorrowing -gt 0) { $newBorrowing = 0 }
        if ($Mode -eq 'NoBorrow') { $newBorrowing = 0 }
        if ($newBorrowing -lt -$debt) { $newBorrowing = -$debt }
        $debt += $newBorrowing
        $ownerCash = $commonIncome - $investment + $newBorrowing
        $fixed += $f.Capex - $f.DA

        $operatingAssets = $f.ShortBook + $f.FairBook + $f.InvolvedAssets + $f.Liquidity + $f.WC + $otherNet + $fixed + $openingGoodwill
        $operatingLiabilities = $f.Deposits + $f.Linked
        $investedCapital = $operatingAssets - $operatingLiabilities
        $commonBook = $investedCapital - $debt - $openingNci
        $indicativeCET1 = ($commonBook - $openingGoodwill - $fixed * [decimal]0.65) / $f.RWA
        $openingCapital = $openingFin + $openingWC + $openingGoodwill + ($fixed - $f.Capex + $f.DA) + $otherNet
        if ($p -eq 1) { $openingCapital -= [decimal]16 }
        $priorDebt = $debt - $newBorrowing
        $impliedCommonBook = $openingCapital - $priorDebt - $openingNci + $commonIncome - $ownerCash
        $balanceError = [math]::Abs([decimal]($commonBook - $impliedCommonBook))
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }
        $discountFactor *= (1 + $Rate)
        $pvPeriods += $ownerCash / $discountFactor
        $pvPreFinancingPeriods += ($ownerCash + $generalInterest * (1 - $Inputs.CashTaxRate) + $at1AndNciCost - $newBorrowing) / $discountFactor
        $periods.Add([pscustomobject]@{
            ID=$Id; P=$p; Date=$periodEnd.ToString('yyyy-MM-dd'); GMV=$f.GMV; Revenue=$f.Revenue; Growth=$f.Revenue/$priorRevenue-1
            Network=$f.Network; Services=$f.Services; Ads=$f.Ads; LoanInterest=$f.LoanInterest; TreasuryInterest=$f.TreasuryInterest; Gain=$f.Gain
            Processing=$f.Processing; Credit=$f.Credit; OperatingFunding=$f.OperatingFunding; Tech=$f.Tech; Marketing=$f.Marketing; Service=$f.Service; General=$f.General; SBC=$f.SBC
            DA=$f.DA; OpIncome=$ebit; Margin=$ebit/$f.Revenue; Interest=$generalInterest; Pretax=$pretax; Tax=$tax; NciClaim=$at1AndNciCost; CommonIncome=$commonIncome
            Capex=$f.Capex; WCInvestment=$operatingWcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment; Borrow=$newBorrowing; OwnerCash=$ownerCash
            Loans=$f.ShortBook+$f.FairBook; Involved=$f.InvolvedAssets; Liquidity=$f.Liquidity; WC=$f.WC; OtherNet=$otherNet; Fixed=$fixed; Goodwill=$openingGoodwill
            Deposits=$f.Deposits; Linked=$f.Linked; Debt=$debt; NciBook=$openingNci; CommonBook=$commonBook; NetOperatingCapital=$investedCapital
            RWA=$f.RWA; IndicativeCET1=$indicativeCET1; OperatingAssetsNet=$operatingAssets; OperatingLiabilities=$operatingLiabilities
            TaxLossLeft=$openingTaxLoss; PV=$ownerCash/$discountFactor; BalanceError=$balanceError
        })
        $openingWC = $f.WC
        $openingFin = $f.FinNet
        $priorRevenue = $f.Revenue
    }

    $last = $periods[$periods.Count-1]
    $g = $Inputs.TerminalGrowth
    $return = $Rate
    if ($Scenario.Protected) { $return = $Inputs.ProtectedROIC }
    if ($Rate -le $g -or $return -le $g) { throw 'Invalid perpetual rate' }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = $last.Debt * $calendar[10].DebtRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = $terminalPretax * $Inputs.CashTaxRate
    $terminalNop = $terminalEbit * (1 - $Inputs.CashTaxRate)
    $terminalCommon = $terminalPretax - $terminalTax - $last.NciClaim * (1 + $g)
    $terminalInvestment = $g / $return * $terminalNop
    $terminalDebt = $debtShare * $terminalInvestment
    if ($Mode -eq 'NoBorrow') { $terminalDebt = 0 }
    $terminalOwner = $terminalCommon - $terminalInvestment + $terminalDebt
    $tv = $terminalOwner / ($Rate - $g)
    $pvTerminal = $tv / $discountFactor
    $terminalPreFinancing = $terminalOwner + $terminalInterest * (1 - $Inputs.CashTaxRate) + $last.NciClaim * (1 + $g) - $terminalDebt
    $pvPreFinancing = $pvPreFinancingPeriods + $terminalPreFinancing / ($Rate - $g) / $discountFactor
    $raw = ($pvPeriods + $pvTerminal + $excess) / $Inputs.ValuationShares
    $value = $raw
    if ($value -lt 0) { $value = 0 }
    return [pscustomobject]@{
        ID=$Id; Probability=$Scenario.Probability; Raw=$raw; Value=$value; Periods=$periods; PVPeriods=$pvPeriods; PVTerminal=$pvTerminal; TerminalValue=$tv
        R=$return; Reinvest=$g/$return; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNop=$terminalNop; TerminalCommon=$terminalCommon
        TerminalInvestment=$terminalInvestment; TerminalDebt=$terminalDebt; TerminalOwner=$terminalOwner; MaxBalanceError=$maximumBalanceError; PreFinancingPV=$pvPreFinancing
        P5=$periods[4].Revenue; P10=$last.Revenue; P10Growth=$last.Growth; P10Margin=$last.Margin; PreMargin=$pre.Margin
    }
}

function Get-CaseSet($Inputs, [decimal]$Rate, [string]$Mode='Base') {
    $results = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $case = Get-OutcomeValue $id $scenarios[$id] $Inputs $Rate $Mode
        $results[$id] = $case
        $weighted += $case.Value * $case.Probability
    }
    return @{ Cases=$results; Weighted=$weighted }
}

$knownFactor = [decimal]1
for ($i = 0; $i -lt 2; $i++) { $knownFactor *= [decimal]1.10 }
if ([decimal]121 / $knownFactor -ne [decimal]100 -or $discountRate -ne [decimal]0.0960) { throw 'Decimal checks failed' }
$q4Top = $q4.Network + $q4.Services + $q4.Ads + $q4.LoanInterest + $q4.TreasuryInterest + $q4.GainOnSale
if ($q4Top -ne $q4.Revenue) { throw 'Fourth quarter revenue categories do not equal guidance midpoint' }
$sum = [decimal]0
foreach ($id in $scenarios.Keys) { $sum += $scenarios[$id].Probability }
if ($sum -ne 1) { throw 'Probabilities do not sum to one' }
if ($Assumption) {
    if (!$commonInputs.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $commonInputs[$Assumption] = $Override
}

$base = Get-CaseSet $commonInputs $discountRate
if ($RunRanges) {
    $rangeRows = foreach ($key in $testRanges.Keys) {
        $original = $commonInputs[$key]
        $low, $high = $testRanges[$key]
        $commonInputs[$key] = $low
        $valueLow = (Get-CaseSet $commonInputs $discountRate).Weighted
        $commonInputs[$key] = $high
        $valueHigh = (Get-CaseSet $commonInputs $discountRate).Weighted
        $commonInputs[$key] = $original
        [pscustomobject]@{ Assumption=$key; Base=$original; Low=$low; High=$high; WeightedLow=$valueLow; WeightedHigh=$valueHigh; Spread=[math]::Abs([decimal]($valueHigh-$valueLow)) }
    }
    $rangeRows | Sort-Object Spread -Descending | Format-Table -AutoSize
    if ($ExportSchedules) { $rangeRows | Sort-Object Spread -Descending | Export-Csv (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation }
}

'Rate {0:P2}; L {1:P6}; shares {2:F6}m; weighted value ${3:F4}' -f $discountRate, $debtShare, $commonInputs.ValuationShares, $base.Weighted
$lower = Get-CaseSet $commonInputs ($discountRate - [decimal]0.01)
$upper = Get-CaseSet $commonInputs ($discountRate + [decimal]0.01)
$noBorrow = Get-CaseSet $commonInputs $discountRate 'NoBorrow'
$preFade = Get-CaseSet $commonInputs $discountRate 'HoldRatios'
$caseRows = foreach ($id in $scenarios.Keys) {
    $outcome = $base.Cases[$id]
    if ($outcome.MaxBalanceError -gt [decimal]0.00001) { throw "Unreconciled balance sheet for $id" }
    [pscustomobject]@{
        ID=$id; Name=$scenarios[$id].Name; Probability=$outcome.Probability; Value=$outcome.Value; Unfloored=$outcome.Raw
        P5=$outcome.P5; P10=$outcome.P10; P10Growth=$outcome.P10Growth; P10Margin=$outcome.P10Margin; PreMargin=$outcome.PreMargin
        PVPeriods=$outcome.PVPeriods; PVTerminal=$outcome.PVTerminal; R=$outcome.R; Reinvest=$outcome.Reinvest; PreFinancingPV=$outcome.PreFinancingPV
        TerminalRevenue=$outcome.TerminalRevenue; TerminalEbit=$outcome.TerminalEbit; TerminalInterest=$outcome.TerminalInterest; TerminalNop=$outcome.TerminalNop
        TerminalCommon=$outcome.TerminalCommon; TerminalInvestment=$outcome.TerminalInvestment; TerminalBorrowing=$outcome.TerminalDebt; TerminalOwner=$outcome.TerminalOwner; TerminalValue=$outcome.TerminalValue
        LowerRate=$lower.Cases[$id].Value; HigherRate=$upper.Cases[$id].Value; NoBorrow=$noBorrow.Cases[$id].Value; HoldRatios=$preFade.Cases[$id].Value
    }
}
$caseRows | Select-Object ID,Value,Unfloored,P5,P10,P10Growth,P10Margin,LowerRate,HigherRate,NoBorrow,HoldRatios | Format-Table -AutoSize
'Weighted sensitivities: lower rate {0:F4}, higher rate {1:F4}, no borrowing {2:F4}, pre-fade ratios {3:F4}' -f $lower.Weighted,$upper.Weighted,$noBorrow.Weighted,$preFade.Weighted
if ($ExportSchedules) {
    $caseRows | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $allPeriods = foreach ($outcome in $base.Cases.Values) {
        if ($outcome.Periods) { $outcome.Periods }
    }
    $allPeriods | Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
}
