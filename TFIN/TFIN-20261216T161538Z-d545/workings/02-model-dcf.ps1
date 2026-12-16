param([switch]$NoExport)

$ErrorActionPreference = 'Stop'

# USD millions, unless explicitly a percentage or per unit. September 2026 Form 10-Q.
$treasury = [decimal]0.0484
$equityPremium = [decimal]0.0462
$baseRate = $treasury + $equityPremium
$shares = [decimal]24.154951
$excess = [decimal]0
$reported = [ordered]@{
    BankLoans=3446.431; FactLoans=1832.122; PayLoans=405.952; SaleLoans=2.396
    ACL=38.595; Cash=1032.524; Securities=209.770; Property=86.628; Software=50.803
    Intangibles=40.765; Goodwill=355.296; OtherAssets=256.190; OtherLiabilities=120.258
    Deposits=6467.973; Debt=113.491; Equity=978.560; Preferred=45; RWA=6197.9125
    Servicing=2639.810; CoreNIB=678.923; Warehouse=1081.012; PayFloat=570.352; FactReserve=379.363
}
# $405.952m is the residual Payments/other loan allocation after Banking and Factoring.
# Full Q4 movements estimated from the latest financial statements and autumn freight indicators.
$q4Moves = [ordered]@{
    BankLoans=85; FactLoans=75; PayLoans=20; ACL=2; Securities=-12; Property=-1
    Software=1.4; Intangibles=-2.3; OtherAssets=3; OtherLiabilities=5; Deposits=-140
    Equity=23.3; RWA=180; Servicing=-180; CoreNIB=45; Warehouse=21; PayFloat=30; FactReserve=15
}

# Segment activity and unit prices. Forecast years end December 16, 2027–2036.
# Loan endpoints are Banking segment gross loans. Invoice values and prices are USD per invoice.
# Each array is ordered P1 through P10. Wholesale/customer funding is external only at group level.
$plans = @{
  A = @{
    Probability=0.40
    BankLoans = 3730,4030,4060,4100,4560,5040,5550,5990,6370,6690
    Clients   = 8550,9500,10100,9400,11300,12400,13400,14200,14800,15200
    Jobs      = 992,1010,920,900,970,1005,1015,1020,1025,1030
    Invoice   = 2310,2420,2180,1990,2240,2370,2440,2490,2530,2560
    Discount  = .0125,.0125,.0126,.0127,.0126,.0124,.0122,.01205,.01195,.01185
    Paid      = 40,46,46.5,43,51,56.5,61.5,65,68,70.5
    PayTicket = 1590,1680,1530,1380,1520,1620,1710,1760,1795,1820
    Fee       = 1.05,1.12,1.17,1.20,1.25,1.28,1.31,1.34,1.36,1.38
    Attach    = 1.34,1.38,1.43,1.46,1.51,1.54,1.57,1.59,1.61,1.62
    LoadUsers = 6800,10100,14600,18400,25000,34000,44000,51000,57000,61500
    LoadSpend = 44000,44900,42100,40300,44200,46200,48200,50200,51500,52500
    IntelUsers= 260,345,430,490,605,735,875,980,1080,1150
    IntelArpu = 36000,37200,38000,38500,39500,41000,42000,43000,43700,44000
    License   = 1.3,2.0,3.0,4.0,5.5,6.5,7.5,8.5,9.0,9.5
    Servicing = 2240,1970,1710,1540,1700,1830,1940,2020,2090,2160
    Warehouse = 1170,1260,1300,1330,1430,1540,1630,1720,1800,1880
    CoreNIB   = 750,824,885,935,1050,1200,1350,1500,1640,1760
    BankLoss  = .0036,.0036,.0066,.0086,.005,.004,.0038,.0037,.0037,.0037
    FactLoss  = .006,.006,.009,.0125,.008,.0065,.006,.0058,.0058,.006
    PayLoss   = .003,.003,.0046,.006,.004,.0033,.003,.003,.003,.003
    FactUnit  = 6.35,6.20,6.45,6.65,6.18,5.97,5.91,5.89,5.94,6.04
    PayUnit   = .67,.675,.72,.74,.714,.71,.715,.725,.735,.745
    BankFixed = 100,109,118,125,132,140,147,154,160,166
    FactFix   = 22,24,27,30,32,35,38,40,43,45
    PayFixed  = 37,41,46,50,53,57,62,67,71,75
    IntelFix  = 16,18,21,22,24,26,28,30,31,32
    Corporate = 75,85,94,100,105,110,116,122,129,136
  }
  B = @{
    Probability=0.55
    BankLoans = 3720,3970,4000,4000,4460,4700,4960,5220,5410,5550
    Clients   = 8490,8810,8510,7930,8430,8600,8770,8940,9090,9200
    Jobs      = 983,980,897,868,917,932,947,961,974,981
    Invoice   = 2290,2320,2080,1920,2120,2180,2240,2290,2340,2380
    Discount  = .0124,.01220,.01205,.01185,.01165,.01145,.01125,.01110,.01100,.01090
    Paid      = 39.5,42,40,36.8,41,42.3,43.4,44.5,45.6,46.3
    PayTicket = 1580,1660,1490,1350,1490,1550,1600,1640,1680,1720
    Fee       = 1.04,1.06,1.06,1.04,1.035,1.03,1.03,1.03,1.035,1.04
    Attach    = 1.33,1.34,1.34,1.33,1.33,1.34,1.34,1.35,1.35,1.35
    LoadUsers = 6500,8300,9600,9800,11000,12000,12900,13700,14400,15200
    LoadSpend = 43000,43500,40200,38500,41000,42200,43200,44000,44900,45600
    IntelUsers= 246,270,280,280,290,302,318,331,344,357
    IntelArpu = 35500,36000,36200,36200,36400,36700,37000,37500,37900,38300
    License   = 1.0,1.3,1.4,1.4,1.55,1.7,1.85,2.0,2.15,2.30
    Servicing = 2200,1890,1580,1310,1375,1440,1510,1580,1650,1720
    Warehouse = 1160,1240,1270,1290,1370,1430,1500,1570,1650,1730
    CoreNIB   = 745,805,847,885,975,1050,1125,1205,1290,1380
    BankLoss  = .0036,.004,.0068,.009,.0051,.0042,.0039,.0038,.0038,.0038
    FactLoss  = .006,.0065,.010,.014,.0085,.007,.0065,.0063,.0062,.0062
    PayLoss   = .003,.0035,.005,.007,.0043,.0036,.0033,.0033,.0033,.0033
    FactUnit  = 6.45,6.40,6.54,6.75,6.55,6.55,6.60,6.70,6.80,6.93
    PayUnit   = .68,.69,.735,.76,.735,.74,.745,.75,.76,.77
    BankFixed = 100,109,118,125,131,137,143,150,157,164
    FactFix   = 22,24,27,29,30,31,32,33,34,35
    PayFixed  = 37,40,43,44,45,46,47,48,49,50
    IntelFix  = 15,16,16.5,16,15,15,15,15,15,15.4
    Corporate = 75,84,92,96,95,96,98,101,104,107
  }
}

# Material shared prices and ratios. Sensitivity endpoints were recorded before the new research.
$inputs = [ordered]@{
    Growth=.035; MoatReturn=.120; BankYield=.0700; DepositPrice=.0265; Rebate=.0300
    LoanCapital=.108; FactPrice=1.00; PayFeeA=1.00; FactDays=36; FeeFloatDays=2.4
    AWorkflowUnits=1.00; GroupCost=1.02; Provision=1.00; Tax=.245
    Capex=1.00; WorkingCapital=.10; ParentRate=.0675; Excess=0
    BankUnits=1.00; BWorkflowUnits=1.00; Ancillary=1.00; CashYield=.037
    StableDeposits=1.00; PayFinancing=1.00
}
$ranges = [ordered]@{
    Growth=@(.025,.042); MoatReturn=@(.108,.139); BankYield=@(.063,.074)
    DepositPrice=@(.021,.034); Rebate=@(.024,.038); LoanCapital=@(.095,.125)
    FactPrice=@(.93,1.045); PayFeeA=@(.80,1.19); FactDays=@(31,42)
    AWorkflowUnits=@(.80,1.18); GroupCost=@(.93,1.09); Provision=@(.78,1.42)
    Tax=@(.224,.270); Capex=@(.87,1.20); WorkingCapital=@(.045,.155)
    ParentRate=@(.061,.078); FeeFloatDays=@(1.7,3.1); Excess=@(0,10.75)
    BankUnits=@(.91,1.10); BWorkflowUnits=@(.87,1.12); Ancillary=@(.65,1.23)
    CashYield=@(.031,.043); StableDeposits=@(.85,1.15); PayFinancing=@(.78,1.22)
}

# The latest quarter is used to estimate the 15 remaining December days of P1.
# These are Q4 calendar-quarter forecasts, based on Q3 income and post-September indicators.
$q4 = @{
    BankRevenue=57; FactRevenue=51; PayRevenue=25; IntelRevenue=2.5; CorporateOperating=1.7
    BankCost=27; FactCost=17; PayCost=16; IntelCost=4.5; CorpCost=26; SBC=3.7
    Dep=2.8; SoftwareDA=3.9; IntangibleDA=2.3; Capex=5.4; Provision=5.2
}

function Get-DecimalMap($source) {
    $result = [ordered]@{}
    foreach ($key in $source.Keys) { $result[$key] = [decimal]$source[$key] }
    $result
}
function Mean([decimal]$a,[decimal]$b) { ($a+$b)/2 }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }

[decimal]$testFactor=1
1..2 | ForEach-Object { $testFactor *= [decimal]1.10 }
if ($testFactor -ne [decimal]1.21) { throw 'Decimal discount-factor check failed.' }

$reported = Get-DecimalMap $reported
$inputs = Get-DecimalMap $inputs
$q4 = Get-DecimalMap $q4
$reportedGross = $reported.BankLoans+$reported.FactLoans+$reported.PayLoans
$balance = $reportedGross-$reported.ACL+$reported.SaleLoans+$reported.Cash+$reported.Securities+$reported.Property+$reported.Software+$reported.Intangibles+$reported.Goodwill+$reported.OtherAssets
if ($balance -ne [decimal]7680.282) { throw "Incorrect reported assets: $balance" }
if ($balance -ne ($reported.Deposits+$reported.Debt+$reported.Equity+$reported.OtherLiabilities)) { throw 'Reported balance sheet fails.' }
$L = $reported.Debt / ($reported.Equity+$reported.Debt-$excess)

$opening = Get-DecimalMap $reported
$bridgeDays = [decimal]77/92
foreach ($item in $q4Moves.Keys) { $opening[$item] += [decimal]$q4Moves[$item]*$bridgeDays }
$openingGross = $opening.BankLoans+$opening.FactLoans+$opening.PayLoans
$opening.Cash = $opening.Deposits+$opening.Debt+$opening.Equity+$opening.OtherLiabilities-($openingGross-$opening.ACL+$opening.SaleLoans+$opening.Securities+$opening.Property+$opening.Software+$opening.Intangibles+$opening.Goodwill+$opening.OtherAssets)
$opening.CreditCapital = $openingGross-$opening.ACL+$opening.SaleLoans+$opening.Cash+$opening.Securities-$opening.Deposits
$opening.Buffer = [decimal]0

function Set-Forecast([string]$id, $h, [decimal]$rate, [switch]$NoBorrow, [switch]$HoldRatios) {
    $plan = $plans[$id]
    $last = Get-DecimalMap $opening
    $last.InterestDeposits = $opening.Deposits-$opening.Servicing-$opening.CoreNIB-$opening.PayFloat-$opening.FactReserve
    $lendingShare = if ($NoBorrow) { [decimal]0 } else { $L }
    $q4Weight = [decimal]15/92
    $end27Weight = [decimal]350/365
    [decimal]$df = 1
    $pv = [decimal]0
    $remainingNolBenefit = [decimal]5
    $generatedNol = [decimal]0
    $rows = @()
    $fade = $null

    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $d = [ordered]@{}
        foreach ($name in $plan.Keys) { if ($name -ne 'Probability') { $d[$name] = [decimal]$plan[$name][$i] } }
        $adoptionExposure = [decimal]$p/10
        $d.BankLoans *= 1+($h.BankUnits-1)*$adoptionExposure
        $d.CoreNIB *= 1+($h.StableDeposits-1)*$adoptionExposure
        $d.LoadUsers *= 1+($h.Ancillary-1)*$adoptionExposure
        $d.IntelUsers *= 1+($h.Ancillary-1)*$adoptionExposure
        if ($id -eq 'A') {
            $d.Paid *= 1+($h.AWorkflowUnits-1)*$adoptionExposure
            $d.Clients *= 1+($h.AWorkflowUnits-1)*$adoptionExposure*[decimal]0.45
            $d.LoadUsers *= 1+($h.AWorkflowUnits-1)*$adoptionExposure
            $d.Attach *= 1+($h.PayFeeA-1)*$adoptionExposure
        } else {
            $d.Paid *= 1+($h.BWorkflowUnits-1)*$adoptionExposure
            $d.Clients *= 1+($h.BWorkflowUnits-1)*$adoptionExposure*[decimal]0.45
        }
        $d.Discount *= 1+($h.FactPrice-1)*([decimal]0.35+[decimal]0.065*$p)
        $factCount = $d.Clients*$d.Jobs/1000000
        $purchases = $factCount*$d.Invoice
        $paymentVolume = $d.Paid*$d.PayTicket
        $next = [ordered]@{}
        $next.BankLoans = $d.BankLoans
        $next.FactLoans = $purchases*$h.FactDays/365
        $payAttachment = if ($id -eq 'A') { [decimal]0.072-[decimal]0.00065*$p } else { [decimal]0.071-[decimal]0.0015*$p }
        $next.PayLoans = $paymentVolume*$payAttachment*$h.PayFinancing*36/365
        $next.Warehouse = $d.Warehouse
        $next.Servicing = $d.Servicing
        $next.FactReserve = $next.FactLoans*[decimal]0.205
        $next.CoreNIB = $d.CoreNIB
        $floatDays = $h.FeeFloatDays+([decimal]0.8/3)*(MaxD 0 (4-$p))
        $next.PayFloat = $paymentVolume*$floatDays/365
        $next.SaleLoans = [decimal]2.396
        $gross = $next.BankLoans+$next.FactLoans+$next.PayLoans
        $bank = Mean $last.BankLoans $next.BankLoans
        $fact = Mean $last.FactLoans $next.FactLoans
        $pay = Mean $last.PayLoans $next.PayLoans
        $servicing = Mean $last.Servicing $next.Servicing
        $next.RWA = $opening.RWA+($gross-$openingGross)-[decimal]0.10*($next.Warehouse-$opening.Warehouse)
        $next.Buffer = MinD 29 ($p*8)
        $next.CreditCapital = $opening.CreditCapital + ($next.RWA-$opening.RWA)*$h.LoanCapital+$next.Buffer
        $next.ACL = (([decimal]0.0085*$next.BankLoans)+([decimal]0.007*$next.FactLoans)+([decimal]0.004*$next.PayLoans))*$h.Provision
        $next.Cash = 135+(MaxD 0 ($next.Servicing-[decimal]0.75*$next.Warehouse))*[decimal]0.46+[decimal]0.015*$gross
        $next.Securities = MaxD 180 (194+[decimal]0.045*($gross-$openingGross))
        $creditAssets = $gross-$next.ACL+$next.SaleLoans+$next.Cash+$next.Securities
        $next.Deposits = $creditAssets-$next.CreditCapital
        $next.InterestDeposits = $next.Deposits-$next.Servicing-$next.CoreNIB-$next.FactReserve-$next.PayFloat
        if ($next.InterestDeposits -lt 0) { throw "Operating deposit stack is overfunded for $id $p." }

        # External yields plus an internal funding allocation that cancels on consolidation.
        # Opening mix from the Q3 Banking loan table, with less ABL/CRE exposure over time.
        $warehouse = Mean $last.Warehouse $next.Warehouse
        $nonWarehouse = $bank-$warehouse
        $creWeight = [decimal]0.49-[decimal]0.003*$p
        $commercialWeight = [decimal]0.37+[decimal]0.003*$p
        $creBase = $nonWarehouse*$creWeight
        $commercialBase = $nonWarehouse*$commercialWeight
        $otherLoanBase = $nonWarehouse-$creBase-$commercialBase
        $bankGross = $warehouse*($h.BankYield-[decimal]0.009)+$creBase*($h.BankYield-[decimal]0.003)+$commercialBase*($h.BankYield+[decimal]0.008)+$otherLoanBase*($h.BankYield-[decimal]0.006)
        $liquidIncome = (Mean $last.Cash $next.Cash)*$h.CashYield+(Mean $last.Securities $next.Securities)*[decimal]0.043
        $depositCost = $h.DepositPrice - (MaxD 0 ([decimal]0.0045-[decimal]0.0015*($p-1)))
        $externalFunding = (Mean $last.InterestDeposits $next.InterestDeposits)*$depositCost + $servicing*$h.Rebate
        $factFTP = ($fact-(Mean $last.FactReserve $next.FactReserve))*[decimal]0.033
        $payFTP = ($pay-(Mean $last.PayFloat $next.PayFloat))*[decimal]0.033
        $parentInterest = $last.Debt*$h.ParentRate
        $bankRevenue = $bankGross+$liquidIncome-$externalFunding+$factFTP+$payFTP+([decimal]0.0062*$bank)
        $factRevenue = $purchases*$d.Discount+$factCount*[decimal]1.36-$factFTP
        $payRevenue = $d.Paid*$d.Fee*$d.Attach + $pay*[decimal]0.105 - $payFTP + $d.LoadUsers*$d.LoadSpend*[decimal]0.0147/1000000
        $intelRevenue = $d.IntelUsers*$d.IntelArpu/1000000+$d.License
        $corpOperating = [decimal]6.8 + [decimal]0.20*$p
        $bankCost = $d.BankFixed+$bank*[decimal]0.0054
        $factCost = $factCount*$d.FactUnit+$d.FactFix
        $payCost = $d.Paid*$d.PayUnit+$d.PayFixed+$d.LoadUsers*$d.LoadSpend*[decimal]0.0032/1000000
        $intelCost = $d.IntelFix+$intelRevenue*[decimal]0.16
        $corpCost = $d.Corporate
        $sbc = [decimal]15.0+[decimal]1.07*$p
        $provision = ($bank*$d.BankLoss+$fact*$d.FactLoss+$pay*$d.PayLoss)*$h.Provision
        $dep = $last.Property*[decimal]0.138
        $softwareDA = $last.Software*[decimal]0.283
        $intangibleDA = $last.Intangibles*[decimal]0.23

        # P1 calendar stub uses Q4 daily run rate for Dec 17–31 and the 2027 build otherwise.
        if ($p -eq 1) {
            $bankRevenue=$bankRevenue*$end27Weight+$q4.BankRevenue*$q4Weight
            $factRevenue=$factRevenue*$end27Weight+$q4.FactRevenue*$q4Weight
            $payRevenue=$payRevenue*$end27Weight+$q4.PayRevenue*$q4Weight
            $intelRevenue=$intelRevenue*$end27Weight+$q4.IntelRevenue*$q4Weight
            $corpOperating=$corpOperating*$end27Weight+$q4.CorporateOperating*$q4Weight
            $bankCost=$bankCost*$end27Weight+$q4.BankCost*$q4Weight
            $factCost=$factCost*$end27Weight+$q4.FactCost*$q4Weight
            $payCost=$payCost*$end27Weight+$q4.PayCost*$q4Weight
            $intelCost=$intelCost*$end27Weight+$q4.IntelCost*$q4Weight
            $corpCost=$corpCost*$end27Weight+$q4.CorpCost*$q4Weight
            $sbc=$sbc*$end27Weight+$q4.SBC*$q4Weight
            $provision=$provision*$end27Weight+$q4.Provision*$q4Weight
            $dep=$dep*$end27Weight+$q4.Dep*$q4Weight
            $softwareDA=$softwareDA*$end27Weight+$q4.SoftwareDA*$q4Weight
            $intangibleDA=$intangibleDA*$end27Weight+$q4.IntangibleDA*$q4Weight
        }

        $operatingRev = $bankRevenue+$factRevenue+$payRevenue+$intelRevenue+$corpOperating
        $netRev = $operatingRev-$parentInterest
        # From the last recovery year, normalize ongoing control capacity and credit costs.
        $fadeStep = MaxD 0 ($p-8)
        $controlFunding = $operatingRev*[decimal]0.005*$fadeStep
        $provision += $operatingRev*[decimal]0.004*$fadeStep
        $cashExpense = ($bankCost+$factCost+$payCost+$intelCost+$corpCost)*$h.GroupCost+$controlFunding
        $depTotal = $dep+$softwareDA+$intangibleDA
        $valueAdd = $operatingRev-$cashExpense-$sbc-$provision-$depTotal
        $propertyCapex = ($bankRevenue*[decimal]0.028+$operatingRev*[decimal]0.008)*$h.Capex
        $softwareCapex = ($operatingRev*[decimal]0.034+($payRevenue+$intelRevenue)*[decimal]0.023)*$h.Capex
        if ($p -eq 1) {
            # Q4 capex estimate is split using the period 1 mix to avoid a seasonality plug.
            if ($propertyCapex+$softwareCapex -eq 0) { throw "Zero capex, $id. Input $($h.Capex), revenue $operatingRev, Bank $bankRevenue, other $payRevenue." }
            $propertyShare=$propertyCapex/($propertyCapex+$softwareCapex)
            $propertyCapex=$propertyCapex*$end27Weight+$q4.Capex*$q4Weight*$propertyShare
            $softwareCapex=$softwareCapex*$end27Weight+$q4.Capex*$q4Weight*(1-$propertyShare)
        }

        $dataRights = [decimal]0.40 + $intelRevenue*[decimal]0.016
        $workingRatio = $h.WorkingCapital-[decimal]0.003*$fadeStep
        $changeWC = $workingRatio*($operatingRev- $(if ($p -eq 1) { [decimal]544 } else { $rows[-1].OperatingRevenue }))
        $capexTotal = $propertyCapex+$softwareCapex
        if ($p -eq 8) {
            $fade = @{ Margin=$valueAdd/$operatingRev; Capex=$capexTotal/$operatingRev; DA=$depTotal/$operatingRev; WC=$workingRatio }
        }
        if ($HoldRatios -and $p -gt 8) {
            $expenseMix = $capexTotal
            $capexTotal = $fade.Capex*$operatingRev
            $propertyCapex *= $capexTotal/$expenseMix
            $softwareCapex *= $capexTotal/$expenseMix
            $targetDA = $fade.DA*$operatingRev
            $dep *= $targetDA/$depTotal
            $softwareDA *= $targetDA/$depTotal
            $intangibleDA = MinD ($intangibleDA*$targetDA/$depTotal) ($last.Intangibles+$dataRights)
            $softwareDA += $targetDA-($dep+$softwareDA+$intangibleDA)
            $depTotal=$targetDA
            $valueAdd=$fade.Margin*$operatingRev
            $cashExpense=$operatingRev-$sbc-$provision-$depTotal-$valueAdd
            $changeWC=$fade.WC*($operatingRev-$rows[-1].OperatingRevenue)
        }

        $next.Property = $last.Property+$propertyCapex-$dep
        $next.Software = $last.Software+$softwareCapex-$softwareDA
        $next.Intangibles = $last.Intangibles+$dataRights-$intangibleDA
        $next.Goodwill = $last.Goodwill
        $next.OtherAssets = $last.OtherAssets + $changeWC*[decimal]1.3
        $next.OtherLiabilities = $last.OtherLiabilities + $changeWC*[decimal]0.3
        $next.Preferred = $last.Preferred
        $pretax = $valueAdd-$parentInterest
        $taxableBeforeNol = MaxD 0 $pretax
        $generatedNol += MaxD 0 (-$pretax)
        $generatedDeduction = MinD $generatedNol ($taxableBeforeNol*[decimal]0.80)
        $generatedNol -= $generatedDeduction
        $taxableAfterNol = $taxableBeforeNol-$generatedDeduction
        $nolBenefit = MinD $remainingNolBenefit (MinD ([decimal]0.84) ($taxableAfterNol*[decimal]0.04))
        $remainingNolBenefit -= $nolBenefit
        $tax = $taxableAfterNol*$h.Tax-$nolBenefit
        $prefDividend = $next.Preferred*[decimal]0.07125
        $commonIncome = $pretax-$tax-$prefDividend
        $creditInvestment = $next.CreditCapital-$last.CreditCapital
        $otherReinvestment = $creditInvestment+$dataRights
        $netInvestment = $capexTotal-$depTotal+$changeWC+$otherReinvestment
        $borrow = $lendingShare*$netInvestment
        $ocf = $commonIncome-$netInvestment+$borrow
        $next.Debt = $last.Debt+$borrow
        $next.Equity = $last.Equity+$commonIncome-$ocf
        $assets = $creditAssets+$next.Property+$next.Software+$next.Intangibles+$next.Goodwill+$next.OtherAssets
        $claims = $next.Deposits+$next.OtherLiabilities+$next.Debt+$next.Equity
        if ([math]::Abs($assets-$claims) -gt [decimal]0.00001) { throw "Balance sheet fails $id $p." }
        foreach ($asset in 'Property','Software','Intangibles','Cash','Equity') { if ($next[$asset] -lt 0) { throw "Negative $asset for $id $p." } }
        # Regulatory bridge from reported CET1 to modeled tangible common equity, held fixed.
        $cet1Adjustment = [decimal]563.549-($reported.Equity-$reported.Preferred-$reported.Goodwill-$reported.Intangibles)
        $cet1 = ($next.Equity-$next.Preferred-$next.Goodwill-$next.Intangibles+$cet1Adjustment)/$next.RWA
        if ($cet1 -lt [decimal]0.07) { throw "Modeled year-end CET1 falls below the modeled conservation minimum in $id $p." }
        $dBank=$dep*[decimal]0.55
        $dFact=$dep*[decimal]0.12+$softwareDA*[decimal]0.34+$intangibleDA*[decimal]0.23
        $dPay=$dep*[decimal]0.06+$softwareDA*[decimal]0.51+$intangibleDA*[decimal]0.26
        $dIntel=$dep*[decimal]0.01+$softwareDA*[decimal]0.04+$intangibleDA*[decimal]0.48
        $dCorp=$depTotal-$dBank-$dFact-$dPay-$dIntel
        $df /= 1+$rate
        $pvPeriod = $ocf*$df
        $pv += $pvPeriod
        $rows += [pscustomobject][ordered]@{
            ID=$id; Period=$p; BankRevenue=$bankRevenue; FactRevenue=$factRevenue; PayRevenue=$payRevenue
            IntelRevenue=$intelRevenue; CorporateRevenue=$corpOperating-$parentInterest; NetRevenue=$netRev; OperatingRevenue=$operatingRev
            BankExpense=$bankCost*$h.GroupCost+$dBank; FactExpense=$factCost*$h.GroupCost+$dFact
            PayExpense=$payCost*$h.GroupCost+$dPay; IntelExpense=$intelCost*$h.GroupCost+$dIntel
            CorpExpense=$cashExpense-($bankCost+$factCost+$payCost+$intelCost)*$h.GroupCost+$dCorp
            TotalNonInterestExpense=$cashExpense+$sbc+$depTotal; CashNonInterestExpense=$cashExpense; SBC=$sbc; Provision=$provision; EBIT=$valueAdd
            OperatingMargin=$valueAdd/$operatingRev; Interest=$parentInterest; Pretax=$pretax; Tax=$tax; TaxShield=$nolBenefit
            PreferredDividend=$prefDividend; CommonNI=$commonIncome; Depreciation=$dep; SoftwareDA=$softwareDA; IntangibleDA=$intangibleDA
            DA=$depTotal; PropertyCapex=$propertyCapex; SoftwareCapex=$softwareCapex; Capex=$capexTotal
            WC=$changeWC; CreditInvestment=$creditInvestment; DataRights=$dataRights; OtherInvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$borrow; OwnerCF=$ocf; DiscountFactor=$df; PV=$pvPeriod
            Customers=$d.Clients; FactInvoices=$factCount; FactPurchases=$purchases; FactAverageInvoice=$d.Invoice; FactDiscount=$d.Discount
            PaidInvoices=$d.Paid; PaidDollars=$paymentVolume; PaidUnitFee=$d.Fee*$d.Attach; LoadActive=$d.LoadUsers; IntelAccounts=$d.IntelUsers
            BankLoans=$next.BankLoans; FactLoans=$next.FactLoans; PayLoans=$next.PayLoans; GrossLoans=$gross; Allowance=$next.ACL
            SaleLoans=$next.SaleLoans; Cash=$next.Cash; Securities=$next.Securities; Property=$next.Property; Software=$next.Software
            Goodwill=$next.Goodwill; Intangibles=$next.Intangibles; OtherAssets=$next.OtherAssets; AssetTotal=$assets
            ServicingDeposits=$next.Servicing; CoreNIBDeposits=$next.CoreNIB; InterestDeposits=$next.InterestDeposits
            MortgageWarehouse=$next.Warehouse; CREAvg=$creBase; CommercialAvg=$commercialBase; OtherBankAvg=$otherLoanBase
            Deposits=$next.Deposits; OtherLiabilities=$next.OtherLiabilities; Debt=$next.Debt; Preferred=$next.Preferred
            Equity=$next.Equity; CommonEquity=$next.Equity-$next.Preferred; ClaimsTotal=$claims; RWA=$next.RWA; CET1=$cet1
        }
        $last = $next
    }

    $lastPeriod = $rows[-1]
    $return = if ($id -eq 'A') { $h.MoatReturn } else { $rate }
    # A's benchmark return stays fixed across the requested discount-rate sensitivities.
    $g = $h.Growth
    $terminalOperatingRevenue = $lastPeriod.OperatingRevenue*(1+$g)
    $terminalOperatingIncome = $terminalOperatingRevenue*$lastPeriod.OperatingMargin
    $nopat = $terminalOperatingIncome*(1-$h.Tax)
    $terminalInterest = $lastPeriod.Debt*$h.ParentRate
    $terminalPretax = $terminalOperatingIncome-$terminalInterest
    $terminalTax = (MaxD 0 $terminalPretax)*$h.Tax
    $terminalCommon = $terminalPretax-$terminalTax-$lastPeriod.PreferredDividend
    $terminalInvest = $g/$return*$nopat
    $terminalBorrow = $lendingShare*$terminalInvest
    $terminalOCF = $terminalCommon-$terminalInvest+$terminalBorrow
    if ($rate -le $g) { throw 'Invalid terminal assumptions.' }
    $terminal = $terminalOCF/($rate-$g)
    $pvTerminal = $terminal*$df
    $rawValue = ($pv+$pvTerminal+$h.Excess)/$shares
    [pscustomobject]@{
        ID=$id; Rows=$rows; P5=$rows[4].NetRevenue; P10=$lastPeriod.NetRevenue
        Margin=$lastPeriod.OperatingMargin; Growth10=$lastPeriod.NetRevenue/$rows[8].NetRevenue-1
        Rate=$rate; Growth=$g; Return=$return; NOPAT=$nopat; Retention=$g/$return
        TerminalRevenue=$terminalOperatingRevenue-$terminalInterest; TerminalEBIT=$terminalOperatingIncome
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalCommon=$terminalCommon
        TerminalInvestment=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOCF
        TerminalValue=$terminal; PVPeriods=$pv; PVTerminal=$pvTerminal; Excess=$h.Excess
        Raw=$rawValue; Value=(MaxD 0 $rawValue); Year5=$rows[4]; End=$lastPeriod
    }
}

function Get-Resolution([decimal]$rate, [decimal]$bankMark = 0.91, [decimal]$factMark = 0.84, [decimal]$payMark = 0.90, [decimal]$softwareValue = 45, [decimal]$windDown = 115) {
    # Held at September 2026 balance-sheet scale to avoid awarding growth to a failing bank.
    # Haircuts relative to carrying balances, stress judgment, in addition to wind-down costs.
    $recoveries = [ordered]@{
        Cash=$reported.Cash; Securities=$reported.Securities*[decimal]0.94
        BankLoans=$reported.BankLoans*$bankMark; FactLoans=$reported.FactLoans*$factMark
        PayLoans=$reported.PayLoans*$payMark; SaleLoans=$reported.SaleLoans*[decimal]0.90
        Property=$reported.Property*[decimal]0.53; SoftwareAndData=$softwareValue
        OtherAssets=$reported.OtherAssets*[decimal]0.55
    }
    [decimal]$proceeds=0
    foreach ($amount in $recoveries.Values) { $proceeds+=$amount }
    $debtFace=[decimal]121.031
    $claims=$reported.Deposits+$reported.OtherLiabilities+$debtFace+$reported.Preferred+$windDown
    $residual=$proceeds-$claims
    [decimal]$discount=1
    1..4 | ForEach-Object { $discount*=1+$rate }
    [pscustomobject]@{ ID='C'; Proceeds=$proceeds; Claims=$claims; Residual=$residual; Raw=$residual/$discount/$shares; Value=(MaxD 0 ($residual/$discount/$shares)); Recovery=$recoveries }
}

function Get-Weighted($a,$b,$c) { $a.Value*[decimal]0.40+$b.Value*[decimal]0.55+$c.Value*[decimal]0.05 }

function Get-HistoryReturn([decimal]$opProfit,[decimal]$rateTax,[decimal]$openIC,[decimal]$closeIC) {
    $opProfit*(1-$rateTax)/(Mean $openIC $closeIC)
}

# Reported FY25 and TTM capital comparators. ACI excludes cash from invested capital.
$fy24IC = [decimal]890.919+[decimal]69.662+[decimal]42.352
$fy25IC = [decimal]941.771+[decimal]69.879+[decimal]42.991
$q3IC = $reported.Equity+$reported.Debt
$fy25HistoricalReturn = Get-HistoryReturn ([decimal]32.991+[decimal]6.751) $inputs.Tax $fy24IC $fy25IC
$fy25AdjustedReturn = Get-HistoryReturn ([decimal]9.977+[decimal]6.751) $inputs.Tax $fy24IC $fy25IC
$ttmIndicativeReturn = Get-HistoryReturn ([decimal]66.221+[decimal]6.530) $inputs.Tax $fy25IC $q3IC
$aciOpenIC = [decimal]1424.327+[decimal]924.577-[decimal]216.394
$aciCloseIC = [decimal]1519.078+[decimal]817.608-[decimal]196.462
$aciReturn = Get-HistoryReturn ([decimal]329.914) $inputs.Tax $aciOpenIC $aciCloseIC

$a=Set-Forecast 'A' $inputs $baseRate
$b=Set-Forecast 'B' $inputs $baseRate
$c=Get-Resolution $baseRate
$cAdverse=Get-Resolution $baseRate 0.87 0.78 0.86 20 150
$cLessAdverse=Get-Resolution $baseRate 0.94 0.89 0.93 80 80
if (([decimal]0.40+[decimal]0.55+[decimal]0.05) -ne 1) { throw 'Invalid weights.' }
$summary = foreach ($result in $a,$b) {
    $id=$result.ID
    [pscustomobject]@{
        ID=$id; P5=$result.P5; P10=$result.P10; Growth10=$result.Growth10
        Minus100=(Set-Forecast $id $inputs ($baseRate-[decimal]0.01)).Value
        Plus100=(Set-Forecast $id $inputs ($baseRate+[decimal]0.01)).Value
        NoNewDebt=(Set-Forecast $id $inputs $baseRate -NoBorrow).Value
        RatiosHeld=(Set-Forecast $id $inputs $baseRate -HoldRatios).Value
        Raw=$result.Raw; Value=$result.Value
    }
}
$assumptions = foreach ($key in $ranges.Keys) {
    $valueEnds = foreach ($end in $ranges[$key]) {
        $case = Get-DecimalMap $inputs
        $case[$key]=[decimal]$end
        $caseA=Set-Forecast 'A' $case $baseRate
        $caseB=Set-Forecast 'B' $case $baseRate
        Get-Weighted $caseA $caseB $c
    }
    [pscustomobject][ordered]@{ Assumption=$key; Base=$inputs[$key]; Low=$ranges[$key][0]; High=$ranges[$key][1]; LowValue=$valueEnds[0]; HighValue=$valueEnds[1]; Span=[math]::Abs($valueEnds[1]-$valueEnds[0]) }
}

if (!$NoExport) {
    $a.Rows | Export-Csv (Join-Path $PSScriptRoot '02-model-outcome-a.csv') -NoTypeInformation
    $b.Rows | Export-Csv (Join-Path $PSScriptRoot '02-model-outcome-b.csv') -NoTypeInformation
    $assumptions | Sort-Object Span -Descending | Export-Csv (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv') -NoTypeInformation
}
'Constants: r={0:P2}; shares={1:N6}m; L={2:P6}; excess={3:N3}; 9/30 actual assets={4:N3}; 12/16 estimated cash={5:N3}' -f $baseRate,$shares,$L,$inputs.Excess,$balance,$opening.Cash
'12/16 opening assets={0:N3}, deposits={1:N3}, equity={2:N3}, gross loans={3:N3}, credit net capital={4:N3}, RWA={5:N3}' -f ($opening.Deposits+$opening.Debt+$opening.Equity+$opening.OtherLiabilities),$opening.Deposits,$opening.Equity,$openingGross,$opening.CreditCapital,$opening.RWA
'Historical returns: FY25 filed {0:P2}, FY25 adjusted {1:P2}, indicative TTM {2:P2}, ACI FY25 {3:P2}' -f $fy25HistoricalReturn,$fy25AdjustedReturn,$ttmIndicativeReturn,$aciReturn
$summary | ForEach-Object { '{0} | P5 {1:N2} | P10 {2:N2} | P10 growth {3:P2} | r-100bp {4:N2} | r+100bp {5:N2} | no new debt {6:N2} | pre-fade ratios {7:N2} | raw {8:N4} | value {9:N4}' -f $_.ID,$_.P5,$_.P10,$_.Growth10,$_.Minus100,$_.Plus100,$_.NoNewDebt,$_.RatiosHeld,$_.Raw,$_.Value }
$c | Select-Object ID,Proceeds,Claims,Residual,Raw,Value | Format-List
'C combined recovery bookends: adverse raw {0:N2}, less adverse raw {1:N2}, common floors {2:N2} to {3:N2}' -f $cAdverse.Raw,$cLessAdverse.Raw,$cAdverse.Value,$cLessAdverse.Value
$a,$b | Select-Object ID,Return,Retention,NOPAT,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalTax,TerminalCommon,TerminalInvestment,TerminalBorrow,TerminalOCF,TerminalValue,PVPeriods,PVTerminal,Raw,Value | Format-List
'Probability-weighted value: ${0:N4}' -f (Get-Weighted $a $b $c)
$assumptions | Sort-Object Span -Descending | ForEach-Object { '{0} | {1:F4} | {2:F4} to {3:F4} | {4:N4} | {5:N4} | {6:N4}' -f $_.Assumption,$_.Base,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Span }
