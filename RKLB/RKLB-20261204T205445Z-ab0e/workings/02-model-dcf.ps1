param(
    [switch]$Schedules,
    [switch]$Compact,
    [switch]$Ranges,
    [switch]$Sensitivities,
    [string]$Assumption,
    [decimal]$TestValue
)
$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. Forecast arrays correspond to 2027–2036.
$inputs = @{
    Treasury = [decimal]0.0508; ERP = [decimal]0.0462; Growth = [decimal]0.025
    Shares = [decimal]691.593199; CashAndSecurities = [decimal]4703.849
    CashFloor = [decimal]100; RestrictedCash = [decimal]8.414
    EquityReported = [decimal]5802.570; DebtReported = [decimal]17.379
    StartingNWC = [decimal]30.852; StartingPPE = [decimal]422.238; StartingIntangibles = [decimal]307.849
    Q4CashBeforeInterestAndCapex = [decimal]-38; Q4CashInterest = [decimal]45; Q4Capex = [decimal]40
    Q4Legacy = [decimal]64; Q4Systems = [decimal]216; Q4GrossMargin = [decimal]0.35
    Q4Opex = [decimal]165; Q4SBC = [decimal]18; Q4DA = [decimal]20
    PreStub = [decimal]65 / [decimal]92; Year1Stub = [decimal]27 / [decimal]92
    Year1FY27 = [decimal]338 / [decimal]365; CloseFraction = [decimal]157 / [decimal]365
    TargetShares = [decimal]106.158479; CashPrice = [decimal]27; Collar = [decimal]0.32
    TargetDebt = [decimal]2159.5; SellerNote = [decimal]183.4; TargetExcess = [decimal]47.853
    TargetPPE = [decimal]2061.704; TargetIntangibles = [decimal]361.853
    TargetNWC = [decimal]85.874; TargetCashFloor = [decimal]50
    TargetOtherNet = [decimal]-171.205; ClosingFees = [decimal]35
    CoreDebtRate = [decimal]0.065; TargetDebtRate = [decimal]0.068
    FederalTax = [decimal]0.21; OtherTax = [decimal]0.04
    CoreNOL = [decimal]840.916; CoreCredits = [decimal]7.437
    TargetUsableNOL = [decimal]350; TargetNOLLimit = [decimal]45; TargetCredits = [decimal]15
    SystemsBuildCost = [decimal]0.65; SystemsMerchantCost = [decimal]0.53
    NeutronUnit = [decimal]34; NeutronPrice = [decimal]59; NeutronFlights = [decimal]17
    NetworkFleet = [decimal]2700; NetworkRetention = [decimal]1
    NetworkOpex = [decimal]0.20; MoatR = [decimal]0.115
    CoreSBC = [decimal]0.036; CoreNWC = [decimal]0.08; CoreCapex = [decimal]1
    RecoveryAssets = [decimal]760; RecoveryClaims = [decimal]1550; RecoveryCash = [decimal]450; RecoveryYear = 6
    PriorBookEquity = [decimal]382.453; PriorDebt = [decimal]416.456; PriorLiquidity = [decimal]479.676
    LatestBookEquity = [decimal]1721.854; LatestDebt = [decimal]168.764; LatestLiquidity = [decimal]1098.824
    LatestOperatingLoss = [decimal]-228.838
}
$cases = @(
    @{ ID = 'A'; P = [decimal]0.45; Merge = $true; Scale = $true; Protect = $true },
    @{ ID = 'B'; P = [decimal]0.10; Merge = $true; Scale = $true; Protect = $false },
    @{ ID = 'C'; P = [decimal]0.25; Merge = $true; Scale = $false; Protect = $true },
    @{ ID = 'D'; P = [decimal]0.07; Merge = $true; Scale = $false; Protect = $false },
    @{ ID = 'E'; P = [decimal]0.07; Merge = $false; Scale = $true; Protect = $false },
    @{ ID = 'F'; P = [decimal]0.05; Merge = $false; Scale = $false; Protect = $false }
)
$defaultP = [decimal]0.01
$paths = @{
    Electron = @(23,24,18,23,26,27,29,30,31,32)
    Haste = @(5,5,4,6,6,7,7,8,8,8)
    LegacyOH = @(24,27,29,31,33,35,37,39,41,43)
    Neutron = @(0,2,2,5,7,9,11,13,16,17)
    NeutronASP = @(65,65,66,65,65,64,63,62,60.5,59)
    NeutronVariable = @(58,55,52,48,44,41,39,37,35,34)
    NeutronOH = @(19,45,52,62,72,83,92,99,104,106)
    NeutronDevelopment = @(198,190,178,154,126,107,94,85,82,80)
    FailedDevelopment = @(198,179,120,53,16,0,0,0,0,0)
    NeutronCapex = @(123,155,132,145,124,126,123,116,111,107)
    FailedCapex = @(119,82,32,8,0,0,0,0,0,0)
    ScaleBuses = @(14,18,11,19,25,30,36,41,48,50)
    NoScaleBuses = @(14,17,10,18,22,26,31,35,38,40)
    ScaleBusPrice = @(27,27,25,27,28,28,28,28,28,28)
    NoScaleBusPrice = @(27,26,24,25,25,25,25,25,25,25)
    ScaleMerchant = @(660,690,466,590,600,650,700,740,780,800)
    NoScaleMerchant = @(660,685,470,565,600,650,700,740,775,800)
    FactoryOH = @(0.090,0.091,0.132,0.101,0.090,0.086,0.085,0.084,0.087,0.090)
    PrimeCostPremium = @(0.038,0.027,0.077,0.025,0.014,0.004,-0.009,-0.014,-0.008,0)
    MerchantCostPremium = @(0.040,0.030,0.035,0.018,0.009,0,-0.010,-0.013,-0.008,0)
    CoreEngineering = @(95,103,111,115,123,132,141,149,158,167)
    Corporate = @(0.157,0.150,0.171,0.140,0.127,0.116,0.107,0.101,0.103,0.105)
    SBCRate = @(0.069,0.060,0.064,0.053,0.047,0.041,0.037,0.034,0.035,0.036)
    CoreCapexRate = @(0.072,0.073,0.080,0.080,0.076,0.073,0.069,0.066,0.071,0.073)
    CoreAmortization = @(34,33,30,28,24,21,18,14,10,7)
    WorkingRate = @(0.076,0.072,0.131,0.116,0.088,0.073,0.073,0.074,0.078,0.080)
    ProtectedIoT = @(2.35,2.49,2.64,2.80,3.00,3.20,3.40,3.60,3.80,4.00)
    ProtectedARPU = @(7.50,7.40,7.30,7.25,7.20,7.13,7.10,7.05,7.00,7.00)
    ProtectedVoice = @(.394,.391,.389,.385,.380,.372,.364,.357,.353,.350)
    ProtectedBroadband = @(.016,.016,.017,.017,.018,.018,.019,.019,.020,.020)
    ProtectedGovernment = @(111,114,117,121,124,128,132,136,140,144)
    ProtectedOther = @(388,404,420,444,480,537,588,653,729,761)
    ErodedIoT = @(2.35,2.42,2.44,2.40,2.30,2.20,2.12,2.04,2.00,2.00)
    ErodedARPU = @(7.50,7.20,6.95,6.74,6.50,6.30,6.12,6.00,5.94,5.85)
    ErodedVoice = @(.394,.380,.360,.342,.320,.300,.278,.260,.247,.235)
    ErodedBroadband = @(.016,.015,.014,.013,.012,.012,.011,.011,.010,.010)
    ErodedGovernment = @(111,110,109,108,106,104,102,100,98,96)
    ErodedOther = @(388,406,421,424,431,437,448,468,493,515)
    NetworkFleetSpend = @(0,0,0,.10,.16,.20,.22,.18,.14,0)
    ProtectedDA = @(226,229,219,201,172,146,159,176,196,202)
    ErodedDA = @(226,229,219,198,162,128,121,130,139,142)
}
# Test one economic assumption at a time; ranges are anchored to disclosed pricing, costs, or physical scale.
$assumptionRanges = [ordered]@{
    SystemsBuildCost = @(0.57,0.72); SystemsMerchantCost = @(0.44,0.59)
    NeutronUnit = @(26,46); NeutronPrice = @(50,70); NeutronFlights = @(10,24)
    NetworkFleet = @(1800,3600); NetworkRetention = @(0.80,1.22); NetworkOpex = @(0.16,0.26)
    Growth = @(0.018,0.034); MoatR = @(0.097,0.14); CoreSBC = @(0.027,0.052)
    CoreNWC = @(0.035,0.14); CoreCapex = @(0.78,1.27); Collar = @(0.24,0.40)
    TargetDebtRate = @(0.057,0.088); TargetUsableNOL = @(90,580)
    ClosingFees = @(20,75); CashFloor = @(65,160)
}

if ($Assumption) {
    if (-not $inputs.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $inputs[$Assumption] = $TestValue
}
$checkFactor = [decimal]1
foreach ($year in 1..2) { $checkFactor *= [decimal]1.1 }
if ([decimal]121 / $checkFactor -ne 100) { throw 'Decimal arithmetic check failed' }

function Get-CashTax {
    param([decimal]$Profit,[decimal]$Nol,[decimal]$Credit,[decimal]$Limit,[decimal]$Floor,[hashtable]$Config)
    $positive = [math]::Max([decimal]0,$Profit)
    $used = [math]::Min($Nol,[math]::Min($Limit,$positive * [decimal]0.80))
    $federalTax = ($positive - $used) * $Config.FederalTax
    $creditUsed = [math]::Min($Credit,$federalTax * [decimal]0.5)
    @{
        CashTax = [math]::Max($Floor,$federalTax + $positive * $Config.OtherTax - $creditUsed)
        Nol = $Nol - $used + [math]::Max([decimal]0,-$Profit)
        Credit = $Credit - $creditUsed
    }
}

function Invoke-Valuation {
    param([hashtable]$Config,[decimal]$RateShift=0,[switch]$NoBorrow,[switch]$NoFade)
    $r = $Config.Treasury + $Config.ERP + $RateShift
    $g = $Config.Growth
    $L = $Config.DebtReported / ($Config.EquityReported + $Config.DebtReported - $Config.CashAndSecurities + $Config.CashFloor)
    if ($NoBorrow) { $L = [decimal]0 }
    if ($r -le $g) { throw 'r must exceed g' }
    $preCashMove = ($Config.Q4CashBeforeInterestAndCapex + $Config.Q4CashInterest - $Config.Q4Capex) * $Config.PreStub
    $excess = $Config.CashAndSecurities + $preCashMove - $Config.CashFloor
    $statutory = $Config.FederalTax + $Config.OtherTax
    $discountStep = [decimal]1/(1+$r)
    $probability = $defaultP
    $results = foreach ($outcome in $cases) {
        $probability += $outcome.P
        $reserve = $Config.CashFloor
        $debtCore = $Config.DebtReported
        $debtTarget = [decimal]0
        $coreNwc = $Config.StartingNWC + 15 * $Config.PreStub
        $targetNwc = [decimal]0
        $corePpe = $Config.StartingPPE + ($Config.Q4Capex - [decimal]12) * $Config.PreStub
        $networkPpe = [decimal]0
        $coreInt = $Config.StartingIntangibles - [decimal]8 * $Config.PreStub
        $targetInt = [decimal]0
        $otherNet = $Config.EquityReported + $Config.DebtReported - $Config.CashAndSecurities - $Config.StartingNWC - $Config.StartingPPE - $Config.StartingIntangibles
        $equity = $reserve + $coreNwc + $corePpe + $coreInt + $otherNet - $debtCore
        $coreNol = $Config.CoreNOL
        $coreCredits = $Config.CoreCredits
        $targetNol = $Config.TargetUsableNOL
        $targetCredits = $Config.TargetCredits
        $df = [decimal]1
        $pv = [decimal]0
        $priorRevenue = [decimal]0
        $closeCash = [decimal]0
        $newShares = [decimal]0
        $rows = for ($i=0; $i -lt 10; $i++) {
            $year = $i+1
            $df *= $discountStep
            $legacyRevenue = [decimal]($paths.Electron[$i]) * [decimal]8.5 + [decimal]($paths.Haste[$i]) * 11
            $legacyCost = [decimal]($paths.Electron[$i]) * [decimal]3.5 + [decimal]($paths.Haste[$i]) * [decimal]5.6 + [decimal]($paths.LegacyOH[$i])
            $neutronRevenue = [decimal]0
            $neutronCost = [decimal]0
            $neutronCapex = [decimal]($paths.FailedCapex[$i])
            $neutronDevelopment = [decimal]($paths.FailedDevelopment[$i])
            $busCount = [decimal]($paths.NoScaleBuses[$i])
            $busPrice = [decimal]($paths.NoScaleBusPrice[$i])
            $merchant = [decimal]($paths.NoScaleMerchant[$i])
            if ($outcome.Scale) {
                $busCount = [decimal]($paths.ScaleBuses[$i])
                $busPrice = [decimal]($paths.ScaleBusPrice[$i])
                $merchant = [decimal]($paths.ScaleMerchant[$i])
                $rampWeight = [math]::Max([decimal]0,([decimal]$i-3)/6)
                $flights = [decimal]($paths.Neutron[$i]) + ($Config.NeutronFlights-17)*$rampWeight
                $price = [decimal]($paths.NeutronASP[$i]) + ($Config.NeutronPrice-59)*$rampWeight
                $unitCost = [decimal]($paths.NeutronVariable[$i]) + ($Config.NeutronUnit-34)*$rampWeight
                $neutronRevenue = $flights * $price
                $neutronCost = $flights * $unitCost + [decimal]($paths.NeutronOH[$i])
                $neutronCapex = [decimal]($paths.NeutronCapex[$i])
                $neutronDevelopment = [decimal]($paths.NeutronDevelopment[$i])
                if ($i -eq 0) { $neutronDevelopment -= $neutronCost; $neutronCost = [decimal]0 }
            }
            $prime = $busCount*$busPrice
            $systemsRevenue = $prime+$merchant
            $systemsCost = $prime*($Config.SystemsBuildCost+[decimal]($paths.PrimeCostPremium[$i])) +
                $merchant*($Config.SystemsMerchantCost+[decimal]($paths.MerchantCostPremium[$i])) +
                $systemsRevenue*[decimal]($paths.FactoryOH[$i])
            $coreRevenue = $legacyRevenue+$neutronRevenue+$systemsRevenue
            $coreRD = [decimal]($paths.CoreEngineering[$i])+$neutronDevelopment
            $coreSga = $coreRevenue*[decimal]($paths.Corporate[$i])
            $coreSbc = $coreRevenue*($Config.CoreSBC+[decimal]($paths.SBCRate[$i])-[decimal]0.036)
            $coreCapex = ($systemsRevenue*[decimal]($paths.CoreCapexRate[$i]) + $legacyRevenue*[decimal]0.082 + 9 + $neutronCapex)*$Config.CoreCapex
            $coreAmort = [decimal]($paths.CoreAmortization[$i])
            $coreDep = [decimal]0.128*$corePpe + [decimal]0.06*$coreCapex
            $coreDA = $coreDep+$coreAmort
            $coreNwcClose = $coreRevenue*($Config.CoreNWC+[decimal]($paths.WorkingRate[$i])-[decimal]0.08)
            if ($i -eq 0) {
                $stub = $Config.Year1Stub
                $full = $Config.Year1FY27
                $legacyRevenue = $legacyRevenue*$full + $Config.Q4Legacy*$stub
                $systemsRevenue = $systemsRevenue*$full + $Config.Q4Systems*$stub
                $coreRevenue = $legacyRevenue+$systemsRevenue
                $legacyCost = $legacyCost*$full + $Config.Q4Legacy*([decimal]1-$Config.Q4GrossMargin)*$stub
                $systemsCost = $systemsCost*$full + $Config.Q4Systems*([decimal]1-$Config.Q4GrossMargin)*$stub
                $coreRD = $coreRD*$full + [decimal]94*$stub
                $coreSga = $coreSga*$full + ($Config.Q4Opex-[decimal]94-$Config.Q4SBC)*$stub
                $coreSbc = $coreSbc*$full + $Config.Q4SBC*$stub
                $coreCapex = $coreCapex*$full + $Config.Q4Capex*$stub
                $coreAmort = $coreAmort*$full + [decimal]8*$stub
                $coreDep = $coreDep*$full + ($Config.Q4DA-[decimal]8)*$stub
                $coreDA = $coreDep+$coreAmort
            }
            $coreEbit = $coreRevenue - $legacyCost - $systemsCost - $neutronCost - $coreRD - $coreSga - $coreSbc
            $network = $networkEbit = $networkDAndA = $networkAmort = $networkCapex = $targetNwcClose = $networkSbc = [decimal]0
            $mergerFlow = $assumedEquity = $acqCash = $mandatory = [decimal]0
            $targetInterest = $debtTarget*$Config.TargetDebtRate
            if ($outcome.Merge) {
                $prefix = 'Eroded'
                $exposure = [decimal]0.68
                $networkMaintenance = [decimal]103
                if ($outcome.Protect) {
                    $prefix = 'Protected'
                    $exposure = [decimal]1
                    $networkMaintenance = [decimal]112
                }
                $networkIoT = [decimal]($paths[$prefix+'IoT'][$i]) * [decimal]($paths[$prefix+'ARPU'][$i]) * 12
                $networkVoice = [decimal]($paths[$prefix+'Voice'][$i]) * (48-[decimal]0.15*$i) * 12
                $networkBroadband = [decimal]($paths[$prefix+'Broadband'][$i]) * (243-[decimal]2.5*$i) * 12
                $networkGovernment = [decimal]($paths[$prefix+'Government'][$i])
                $networkOther = [decimal]($paths[$prefix+'Other'][$i])
                $penetration = 1 + ($Config.NetworkRetention-1)*([decimal]$i/9)
                $network = ($networkIoT+$networkVoice+$networkBroadband+$networkOther)*$penetration+$networkGovernment
                $networkDAndA = [decimal]($paths[$prefix+'DA'][$i]) + ($Config.NetworkFleet-2350)*$exposure*[math]::Max([decimal]0,([decimal]$i-4)/5)/[decimal]17.5
                $networkAmort = [decimal]24
                $networkCapex = $networkMaintenance + ([decimal]($paths.NetworkFleetSpend[$i]) * $Config.NetworkFleet * $exposure)
                if ($i -eq 9) { $networkCapex = $networkDAndA + $network*[decimal]0.008 }
                $networkSbc = $network*[decimal]0.044
                $networkCosts = $network*([decimal]0.255+$Config.NetworkOpex)+[decimal]59
                $networkEbit = $network-$networkCosts-$networkDAndA-$networkSbc
                $targetNwcClose = $network*[decimal]0.085
                if ($i -eq 0) {
                    $portion = $Config.CloseFraction
                    $acqCash = $Config.CashPrice*$Config.TargetShares
                    $newShares = $Config.TargetShares*$Config.Collar
                    $mergerFlow = -$acqCash+$Config.TargetExcess-$Config.ClosingFees
                    $reserve += $Config.TargetCashFloor
                    $debtTarget += $Config.TargetDebt
                    $networkPpe += $Config.TargetPPE
                    $targetInt += $Config.TargetIntangibles
                    $targetNwc += $Config.TargetNWC
                    $assumedEquity = $acqCash + $newShares * $Config.CashPrice
                    $otherNet += $assumedEquity + $Config.TargetDebt - $Config.TargetCashFloor - $Config.TargetPPE - $Config.TargetIntangibles - $Config.TargetNWC
                    $targetInterest = ($debtTarget-$Config.SellerNote)*$Config.TargetDebtRate*$portion
                    $mandatory = -$Config.SellerNote
                    $network *= $portion
                    $networkEbit *= $portion
                    $networkDAndA *= $portion
                    $networkAmort *= $portion
                    $networkCapex *= $portion
                    $networkSbc *= $portion
                }
            }
            $interestCore = $debtCore*$Config.CoreDebtRate
            $interest = $interestCore+$targetInterest
            $revenue = $coreRevenue+$network
            $ebit = $coreEbit+$networkEbit
            $capex = $coreCapex+$networkCapex
            $da = $coreDA+$networkDAndA
            $nwcEnd = $coreNwcClose+$targetNwcClose
            $nwc = $nwcEnd-$coreNwc-$targetNwc
            if ($NoFade -and $i -gt 7) {
                $preFade = $rowsSoFar
                $ebit = $revenue*$preFade.Margin
                $coreEbit = $ebit-$networkEbit
                $capex = $revenue*$preFade.CapexRatio
                $coreCapex = $capex-$networkCapex
                $da = $revenue*$preFade.DARatio
                $coreDep = $da-$networkDAndA-$coreAmort
                $coreNwcClose = $revenue*$preFade.NWCRatio-$targetNwcClose
                $nwcEnd = $coreNwcClose+$targetNwcClose
                $nwc = $nwcEnd-$coreNwc-$targetNwc
            }
            $taxCore = Get-CashTax ($coreEbit-$interestCore) $coreNol $coreCredits 100000 ([decimal]1.5) $Config
            $taxTarget = Get-CashTax ($networkEbit-$targetInterest) $targetNol $targetCredits $Config.TargetNOLLimit 0 $Config
            $coreNol = $taxCore.Nol; $coreCredits = $taxCore.Credit
            $targetNol = $taxTarget.Nol; $targetCredits = $taxTarget.Credit
            $tax = $taxCore.CashTax+$taxTarget.CashTax
            $ni = $ebit-$interest-$tax
            $other = [decimal]0
            if ($i -eq 1) { $other = [decimal]11.23 }
            if ($outcome.Merge -and $i -eq 1) { $mergerFlow -= [decimal]15 }
            $invest = $capex-$da+$nwc+$other
            $newBorrow = [math]::Max(-$debtCore,$L*$invest)
            $netBorrow = $newBorrow+$mandatory
            $debtCore += $newBorrow
            $debtTarget += $mandatory
            $flow = $ni-$invest+$netBorrow
            $owner = $flow+$mergerFlow
            $pv += $owner*$df
            $coreNwc = $coreNwcClose
            $targetNwc = $targetNwcClose
            $corePpe += $coreCapex-$coreDep
            $coreInt -= $coreAmort
            $networkPpe += $networkCapex-$networkDAndA+$networkAmort
            $targetInt -= $networkAmort
            $otherNet += $other
            $equity += $ni-$flow+$assumedEquity
            $operatingCapital = $reserve+$nwcEnd+$corePpe+$networkPpe+$coreInt+$targetInt+$otherNet
            $debtEnd = $debtCore+$debtTarget
            if ([math]::Abs($operatingCapital-$debtEnd-$equity) -gt [decimal]0.00001) {
                throw "Operating balance sheet does not balance for $($outcome.ID) period $year"
            }
            $row = [pscustomobject]@{
                ID=$outcome.ID; Year=$year; Legacy=$legacyRevenue; Neutron=$neutronRevenue; Systems=$systemsRevenue; Network=$network
                Revenue=$revenue; Growth=$(if($priorRevenue){$revenue/$priorRevenue-1}else{0})
                LegacyCost=$legacyCost; NeutronCost=$neutronCost; SystemsCost=$systemsCost
                RD=$coreRD; SGA=$coreSga; SBC=$coreSbc+$networkSbc; NetEBIT=$networkEbit
                EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NI=$ni
                DA=$da; Capex=$capex; WCInvestment=$nwc; Other=$other; Borrow=$netBorrow; Merger=$mergerFlow
                Owner=$owner; PV=$owner*$df; Reserve=$reserve; NWC=$nwcEnd; PPE=$corePpe+$networkPpe
                Intangibles=$coreInt+$targetInt; OtherAssets=$otherNet; Capital=$operatingCapital
                Debt=$debtEnd; Equity=$equity; CoreNOL=$coreNol; TargetNOL=$targetNol
                CapexRatio=$capex/$revenue; DARatio=$da/$revenue; NWCRatio=$nwcEnd/$revenue
            }
            if ($i -eq 7) { $rowsSoFar = $row }
            $priorRevenue = $revenue
            $row
        }
        $last = $rows[9]
        $return = $r
        if ($outcome.Protect) { $return = [math]::Max($Config.MoatR,$r) }
        $terminalEBIT = $last.EBIT*(1+$g)
        $terminalNOPAT = $terminalEBIT*(1-$statutory)
        $terminalInterest = $debtCore*$Config.CoreDebtRate + $debtTarget*$Config.TargetDebtRate
        $terminalNI = ($terminalEBIT-$terminalInterest)*(1-$statutory)
        $terminalInvest = ($g/$return)*$terminalNOPAT
        $terminalFlow = $terminalNI-$terminalInvest*(1-$L)
        $terminalPV = $terminalFlow/($r-$g)*$df
        # Value remaining tax attributes as a finite run-off, separate from perpetual cash flow.
        $taxShieldPV = [decimal]0
        $coreProfit = $last.EBIT-$last.NetEBIT-$debtCore*$Config.CoreDebtRate
        $targetProfit = $last.NetEBIT-$debtTarget*$Config.TargetDebtRate
        $shieldFactor = $df
        for ($offset=1; $offset -le 40; $offset++) {
            if ($coreNol+$coreCredits+$targetNol*$outcome.Merge+$targetCredits*$outcome.Merge -le 0) { break }
            $shieldFactor *= $discountStep
            $coreProfit *= 1+$g
            $targetProfit *= 1+$g
            $coreTax = Get-CashTax $coreProfit $coreNol $coreCredits 100000 ([decimal]1.5) $Config
            $taxShieldPV += ($coreProfit*$statutory-$coreTax.CashTax)*$shieldFactor
            $coreNol = $coreTax.Nol
            $coreCredits = $coreTax.Credit
            if ($outcome.Merge) {
                $networkTax = Get-CashTax $targetProfit $targetNol $targetCredits $Config.TargetNOLLimit 0 $Config
                $taxShieldPV += ($targetProfit*$statutory-$networkTax.CashTax)*$shieldFactor
                $targetNol = $networkTax.Nol
                $targetCredits = $networkTax.Credit
            }
        }
        $beforeClaim = $excess+$pv+$terminalPV+$taxShieldPV
        $sellerClaim = $beforeClaim*$newShares/($Config.Shares+$newShares)
        $raw = ($beforeClaim-$sellerClaim)/$Config.Shares
        [pscustomobject]@{
            ID=$outcome.ID; P=$outcome.P; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=$rows
            ExplicitPV=$pv; TerminalPV=$terminalPV; TaxShieldPV=$taxShieldPV; Claim=$sellerClaim; NewShares=$newShares
            R=$return; Reinvestment=$g/$return; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI
            TerminalInvest=$terminalInvest; TerminalBorrow=$terminalInvest*$L; TerminalFlow=$terminalFlow
        }
    }
    if ($probability -ne 1) { throw 'Probabilities do not sum to one' }
    $recoveryFactor = [decimal]1
    foreach ($year in 1..$Config.RecoveryYear) { $recoveryFactor *= 1+$r }
    $defaultRaw = ($Config.RecoveryCash+$Config.RecoveryAssets-$Config.RecoveryClaims)/$recoveryFactor/$Config.Shares
    $results += [pscustomobject]@{ID='G'; P=$defaultP; Raw=$defaultRaw; Value=[math]::Max([decimal]0,$defaultRaw)}
    $weighted = [decimal]0
    foreach ($result in $results) { $weighted += $result.P*$result.Value }
    [pscustomobject]@{ Outcomes=$results; Weighted=$weighted; R=$r; L=$L; Excess=$excess; Bridge=$preCashMove }
}

$base = Invoke-Valuation $inputs
'Discount rate {0:P4}; debt share {1:P4}; excess {2:N3}; cash bridge {3:N3}; weighted value {4:N6}' -f $base.R,$base.L,$base.Excess,$base.Bridge,$base.Weighted
$priorIC = $inputs.PriorBookEquity + $inputs.PriorDebt - $inputs.PriorLiquidity + $inputs.CashFloor
$latestIC = $inputs.LatestBookEquity + $inputs.LatestDebt - $inputs.LatestLiquidity + $inputs.CashFloor
'Book invested capital FY24 and FY25: {0:F3}, {1:F3}; FY25 ROIC: {2:P3}' -f $priorIC,$latestIC,($inputs.LatestOperatingLoss/(($priorIC+$latestIC)/2))
'ID Prob Raw Fair PVFCFE PVTV TaxShieldPV SellerClaim R Reinvest% TerminalNOPAT TerminalNI TerminalInvest TerminalBorrow TerminalFCFE'
foreach ($result in $base.Outcomes) {
    '{0} {1:F2} {2:F4} {3:F4} {4:F2} {5:F2} {6:F2} {7:F2} {8:P2} {9:P2} {10:F2} {11:F2} {12:F2} {13:F2} {14:F2}' -f $result.ID,$result.P,$result.Raw,$result.Value,$result.ExplicitPV,$result.TerminalPV,$result.TaxShieldPV,$result.Claim,$result.R,$result.Reinvestment,$result.TerminalNOPAT,$result.TerminalNI,$result.TerminalInvest,$result.TerminalBorrow,$result.TerminalFlow
}

if ($Ranges) {
    $rank = foreach ($item in $assumptionRanges.Keys) {
        $lower = $inputs.Clone()
        $upper = $inputs.Clone()
        $lower[$item] = [decimal]($assumptionRanges[$item][0])
        $upper[$item] = [decimal]($assumptionRanges[$item][1])
        $lowResult = (Invoke-Valuation $lower).Weighted
        $highResult = (Invoke-Valuation $upper).Weighted
        [pscustomobject]@{Assumption=$item; Low=$lower[$item]; High=$upper[$item]; AtLow=[decimal]::Round($lowResult,4); AtHigh=[decimal]::Round($highResult,4); Swing=[decimal]::Round([math]::Abs($highResult-$lowResult),4)}
    }
    $rank | Sort-Object Swing -Descending | Format-Table -AutoSize
}
if ($Sensitivities) {
    $variants = @((Invoke-Valuation $inputs -RateShift ([decimal]-0.01)),(Invoke-Valuation $inputs -RateShift ([decimal]0.01)),
        (Invoke-Valuation $inputs -NoBorrow),(Invoke-Valuation $inputs -NoFade))
    $sensitivityRows = foreach ($i in 0..6) {
        [pscustomobject]@{ID=$base.Outcomes[$i].ID; Minus100=[decimal]::Round($variants[0].Outcomes[$i].Value,4); Plus100=[decimal]::Round($variants[1].Outcomes[$i].Value,4);
            NoNewBorrow=[decimal]::Round($variants[2].Outcomes[$i].Value,4); BeforeFade=[decimal]::Round($variants[3].Outcomes[$i].Value,4)}
    }
    $sensitivityRows | Format-Table -AutoSize
    'Weighted sensitivity results: ' + (($variants | ForEach-Object { '{0:F6}' -f $_.Weighted }) -join ', ')
}
if ($Compact) {
    foreach ($result in $base.Outcomes) {
        if (-not $result.Rows) { continue }
        $result.ID + ' P / L+N+S+I=Sales / EBIT (M%) / SBC,Int,Tax,NI / DA,CX,WC,O,B,M / FCFE / IC,D,E'
        foreach ($x in $result.Rows) {
            '{0,2}  {1:F0}+{2:F0}+{3:F0}+{4:F0}={5:F0}  {6:F0}({7:F1})  {8:F0},{9:F0},{10:F0},{11:F0}  {12:F0},{13:F0},{14:F0},{15:F0},{16:F0},{17:F0}  {18:F0}  {19:F0},{20:F0},{21:F0}' -f $x.Year,$x.Legacy,$x.Neutron,$x.Systems,$x.Network,$x.Revenue,$x.EBIT,(100*$x.Margin),$x.SBC,$x.Interest,$x.Tax,$x.NI,$x.DA,$x.Capex,$x.WCInvestment,$x.Other,$x.Borrow,$x.Merger,$x.Owner,$x.Capital,$x.Debt,$x.Equity
        }
    }
}
if ($Schedules) {
    $operating = @('Year','Legacy','Neutron','Systems','Network','Revenue','Growth','LegacyCost','NeutronCost','SystemsCost','RD','SGA','SBC','NetEBIT','EBIT','Margin','Interest','Tax','NI')
    $flows = @('Year','DA','Capex','WCInvestment','Other','Borrow','Merger','Owner','PV')
    $capital = @('Year','Reserve','NWC','PPE','Intangibles','OtherAssets','Capital','Debt','Equity','CoreNOL','TargetNOL')
    foreach ($result in $base.Outcomes) {
        if (-not $result.Rows) { continue }
        foreach ($schedule in @($operating,$flows,$capital)) {
            $result.ID + ' | ' + ($schedule -join ' | ')
            foreach ($row in $result.Rows) {
                (($schedule | ForEach-Object {
                    if ($_ -eq 'Year') { $row.Year }
                    elseif ($_ -in @('Margin','Growth')) { '{0:F1}%' -f (100*$row.$_) }
                    else { '{0:F1}' -f $row.$_ }
                }) -join ' | ')
            }
        }
    }
}
