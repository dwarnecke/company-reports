# CoreWeave research-stage financial baseline.
# All monetary inputs and outputs are USD millions unless stated otherwise.
# TTM = FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the run policy.
$knownLeft = [decimal]2
$knownRight = [decimal]3
$knownProduct = $knownLeft * $knownRight
if ($knownProduct -ne [decimal]6) { throw 'Decimal arithmetic check failed.' }

# FY 2025 inputs.
$fy25Revenue = [decimal]5131
$fy25OperatingIncome = [decimal]-46
$fy25CostOfRevenue = [decimal]1453
$fy25TechnologyAndInfrastructure = [decimal]2929
$fy25SalesAndMarketing = [decimal]144
$fy25GeneralAndAdministrative = [decimal]651
$fy25NetIncome = [decimal]-1167
$fy25DA = [decimal]2454
$fy25CashCapex = [decimal]10309
$fy25SBC = [decimal]630
$fy25CashAcquisitions = [decimal]108
$fy25RAndD = [decimal]352
$fy25JVAndStrategicInvestment = [decimal]0
$fy25CFO = [decimal]3058
$fy25InterestExpenseNet = [decimal]-1229
$fy25CapitalizedInterest = [decimal]182
$fy25NonCashPPELiabilityAdditions = [decimal]11151
$fy25OperatingLeaseROUAdditions = [decimal]5836
$fy25FinanceLeaseROUAdditions = [decimal]343
$fy25ARChange = [decimal]-2749
$fy25PrepaidsChange = [decimal]-784
$fy25APAndAccruedChange = [decimal]253
$fy25DeferredRevenueChange = [decimal]4174

# FY 2024 inputs.
$fy24Revenue = [decimal]1915
$fy24OperatingIncome = [decimal]324
$fy24CostOfRevenue = [decimal]493
$fy24TechnologyAndInfrastructure = [decimal]961
$fy24SalesAndMarketing = [decimal]18
$fy24GeneralAndAdministrative = [decimal]119
$fy24NetIncome = [decimal]-863
$fy24DA = [decimal]863
$fy24CashCapex = [decimal]8702
$fy24SBC = [decimal]31
$fy24CashAcquisitions = [decimal]0
$fy24RAndD = [decimal]56
$fy24JVAndStrategicInvestment = [decimal]0
$fy24CFO = [decimal]2749
$fy24InterestExpenseNet = [decimal]-361
$fy24CapitalizedInterest = [decimal]159
$fy24NonCashPPELiabilityAdditions = [decimal]893
$fy24OperatingLeaseROUAdditions = [decimal]2222
$fy24FinanceLeaseROUAdditions = [decimal]142
$fy24ARChange = [decimal]-280
$fy24PrepaidsChange = [decimal]-514
$fy24APAndAccruedChange = [decimal]511
$fy24DeferredRevenueChange = [decimal]2049

# FY 2023 inputs.
$fy23Revenue = [decimal]229
$fy23OperatingIncome = [decimal]-14
$fy23CostOfRevenue = [decimal]69
$fy23TechnologyAndInfrastructure = [decimal]131
$fy23SalesAndMarketing = [decimal]13
$fy23GeneralAndAdministrative = [decimal]30
$fy23NetIncome = [decimal]-594
$fy23DA = [decimal]103
$fy23CashCapex = [decimal]2943
$fy23SBC = [decimal]15
$fy23CashAcquisitions = [decimal]0
$fy23RAndD = [decimal]21
$fy23JVAndStrategicInvestment = [decimal]0
$fy23CFO = [decimal]1833
$fy23InterestExpenseNet = [decimal]-28
$fy23CapitalizedInterest = [decimal]41
$fy23NonCashPPELiabilityAdditions = [decimal]482
$fy23OperatingLeaseROUAdditions = [decimal]481
$fy23FinanceLeaseROUAdditions = [decimal]0
$fy23ARChange = [decimal]-162
$fy23PrepaidsChange = [decimal]-139
$fy23APAndAccruedChange = [decimal]27
$fy23DeferredRevenueChange = [decimal]1986

# Nine-month 2026 inputs.
$m9_26Revenue = [decimal]8314
$m9_26OperatingIncome = [decimal]14
$m9_26CostOfRevenue = [decimal]2778
$m9_26TechnologyAndInfrastructure = [decimal]4805
$m9_26SalesAndMarketing = [decimal]187
$m9_26GeneralAndAdministrative = [decimal]530
$m9_26NetIncome = [decimal]-2075
$m9_26DA = [decimal]4429
$m9_26CashCapex = [decimal]23558
$m9_26SBC = [decimal]478
$m9_26CashAcquisitions = [decimal]0
$m9_26RAndD = [decimal]375
$m9_26JVInvestment = [decimal]960
$m9_26StrategicInvestment = [decimal]173
$m9_26CFO = [decimal]5638
$m9_26InterestExpenseNet = [decimal]-2022
$m9_26CapitalizedInterest = [decimal]230
$m9_26NonCashPPELiabilityAdditions = [decimal]11833
$m9_26OperatingLeaseROUAdditions = [decimal]10865
$m9_26FinanceLeaseROUAdditions = [decimal]432
$m9_26ARChange = [decimal]-1134
$m9_26PrepaidsChange = [decimal]-1053
$m9_26APAndAccruedChange = [decimal]613
$m9_26DeferredRevenueChange = [decimal]3492

# Nine-month 2025 inputs.
$m9_25Revenue = [decimal]3559
$m9_25OperatingIncome = [decimal]44
$m9_25CostOfRevenue = [decimal]944
$m9_25TechnologyAndInfrastructure = [decimal]1978
$m9_25SalesAndMarketing = [decimal]92
$m9_25GeneralAndAdministrative = [decimal]501
$m9_25NetIncome = [decimal]-715
$m9_25DA = [decimal]1633
$m9_25CashCapex = [decimal]6249
$m9_25SBC = [decimal]473
$m9_25CashAcquisitions = [decimal]56
$m9_25RAndD = [decimal]243
$m9_25JVInvestment = [decimal]33
$m9_25StrategicInvestment = [decimal]2
$m9_25CFO = [decimal]1499
$m9_25InterestExpenseNet = [decimal]-841
$m9_25CapitalizedInterest = [decimal]98
$m9_25NonCashPPELiabilityAdditions = [decimal]4837
$m9_25OperatingLeaseROUAdditions = [decimal]2323
$m9_25FinanceLeaseROUAdditions = [decimal]0
$m9_25ARChange = [decimal]-1253
$m9_25PrepaidsChange = [decimal]-516
$m9_25APAndAccruedChange = [decimal]333
$m9_25DeferredRevenueChange = [decimal]1402

# Balance-sheet and share inputs at the latest disclosed dates.
$grossDebtPrincipalSep26 = [decimal]47505
$cashSep26 = [decimal]4122
$marketableSecuritiesSep26 = [decimal]62
$restrictedCashSep26 = [decimal]2282
$operatingLeaseLiabilitiesSep26 = [decimal]18697
$financeLeaseLiabilitiesSep26 = [decimal]649
$classAOct30_26 = [decimal]465.847732
$classBOct30_26 = [decimal]90.277992
$classASep26Rounded = [decimal]464
$classBSep26Rounded = [decimal]90
$potentialSharesSep26 = [decimal]158

function Get-TTM([decimal]$annual, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $annual + $currentNineMonths - $priorNineMonths
}

function Get-WorkingCapitalInvestment(
    [decimal]$arChange,
    [decimal]$prepaidsChange,
    [decimal]$apAndAccruedChange,
    [decimal]$deferredRevenueChange
) {
    # Cash-flow statement signs are cash impacts. Investment is the inverse:
    # positive = use of cash; negative = release/source of cash. Lease liabilities excluded.
    $cashImpact = $arChange + $prepaidsChange + $apAndAccruedChange + $deferredRevenueChange
    return -$cashImpact
}

$fy25WCInvestment = Get-WorkingCapitalInvestment $fy25ARChange $fy25PrepaidsChange $fy25APAndAccruedChange $fy25DeferredRevenueChange
$fy24WCInvestment = Get-WorkingCapitalInvestment $fy24ARChange $fy24PrepaidsChange $fy24APAndAccruedChange $fy24DeferredRevenueChange
$fy23WCInvestment = Get-WorkingCapitalInvestment $fy23ARChange $fy23PrepaidsChange $fy23APAndAccruedChange $fy23DeferredRevenueChange
$m9_26WCInvestment = Get-WorkingCapitalInvestment $m9_26ARChange $m9_26PrepaidsChange $m9_26APAndAccruedChange $m9_26DeferredRevenueChange
$m9_25WCInvestment = Get-WorkingCapitalInvestment $m9_25ARChange $m9_25PrepaidsChange $m9_25APAndAccruedChange $m9_25DeferredRevenueChange

$ttmRevenue = Get-TTM $fy25Revenue $m9_26Revenue $m9_25Revenue
$ttmOperatingIncome = Get-TTM $fy25OperatingIncome $m9_26OperatingIncome $m9_25OperatingIncome
$ttmCostOfRevenue = Get-TTM $fy25CostOfRevenue $m9_26CostOfRevenue $m9_25CostOfRevenue
$ttmTechnologyAndInfrastructure = Get-TTM $fy25TechnologyAndInfrastructure $m9_26TechnologyAndInfrastructure $m9_25TechnologyAndInfrastructure
$ttmSalesAndMarketing = Get-TTM $fy25SalesAndMarketing $m9_26SalesAndMarketing $m9_25SalesAndMarketing
$ttmGeneralAndAdministrative = Get-TTM $fy25GeneralAndAdministrative $m9_26GeneralAndAdministrative $m9_25GeneralAndAdministrative
$ttmNetIncome = Get-TTM $fy25NetIncome $m9_26NetIncome $m9_25NetIncome
$ttmDA = Get-TTM $fy25DA $m9_26DA $m9_25DA
$ttmCashCapex = Get-TTM $fy25CashCapex $m9_26CashCapex $m9_25CashCapex
$ttmWCInvestment = Get-TTM $fy25WCInvestment $m9_26WCInvestment $m9_25WCInvestment
$ttmSBC = Get-TTM $fy25SBC $m9_26SBC $m9_25SBC
$ttmCashAcquisitions = Get-TTM $fy25CashAcquisitions $m9_26CashAcquisitions $m9_25CashAcquisitions
$ttmRAndD = Get-TTM $fy25RAndD $m9_26RAndD $m9_25RAndD
$ttmJVAndStrategicInvestment = Get-TTM $fy25JVAndStrategicInvestment ($m9_26JVInvestment + $m9_26StrategicInvestment) ($m9_25JVInvestment + $m9_25StrategicInvestment)
$ttmCFO = Get-TTM $fy25CFO $m9_26CFO $m9_25CFO
$ttmInterestExpenseNet = Get-TTM $fy25InterestExpenseNet $m9_26InterestExpenseNet $m9_25InterestExpenseNet
$ttmCapitalizedInterest = Get-TTM $fy25CapitalizedInterest $m9_26CapitalizedInterest $m9_25CapitalizedInterest
$ttmNonCashPPELiabilityAdditions = Get-TTM $fy25NonCashPPELiabilityAdditions $m9_26NonCashPPELiabilityAdditions $m9_25NonCashPPELiabilityAdditions
$ttmOperatingLeaseROUAdditions = Get-TTM $fy25OperatingLeaseROUAdditions $m9_26OperatingLeaseROUAdditions $m9_25OperatingLeaseROUAdditions
$ttmFinanceLeaseROUAdditions = Get-TTM $fy25FinanceLeaseROUAdditions $m9_26FinanceLeaseROUAdditions $m9_25FinanceLeaseROUAdditions
$ttmCashFCF = $ttmCFO - $ttmCashCapex

$basicSharesOct30_26 = $classAOct30_26 + $classBOct30_26
$fullyConvertedSharesSep26 = $classASep26Rounded + $classBSep26Rounded + $potentialSharesSep26
$classAVotes = $classAOct30_26
$classBVotes = $classBOct30_26 * [decimal]10
$classBVoteShare = $classBVotes / ($classAVotes + $classBVotes)
$unrestrictedNetDebt = $grossDebtPrincipalSep26 - $cashSep26 - $marketableSecuritiesSep26

$rows = @(
    [pscustomobject]@{ Line='Revenue'; TTM=$ttmRevenue; FY2025=$fy25Revenue; FY2024=$fy24Revenue; FY2023=$fy23Revenue },
    [pscustomobject]@{ Line='Cost of revenue'; TTM=$ttmCostOfRevenue; FY2025=$fy25CostOfRevenue; FY2024=$fy24CostOfRevenue; FY2023=$fy23CostOfRevenue },
    [pscustomobject]@{ Line='Technology and infrastructure'; TTM=$ttmTechnologyAndInfrastructure; FY2025=$fy25TechnologyAndInfrastructure; FY2024=$fy24TechnologyAndInfrastructure; FY2023=$fy23TechnologyAndInfrastructure },
    [pscustomobject]@{ Line='Sales and marketing'; TTM=$ttmSalesAndMarketing; FY2025=$fy25SalesAndMarketing; FY2024=$fy24SalesAndMarketing; FY2023=$fy23SalesAndMarketing },
    [pscustomobject]@{ Line='General and administrative'; TTM=$ttmGeneralAndAdministrative; FY2025=$fy25GeneralAndAdministrative; FY2024=$fy24GeneralAndAdministrative; FY2023=$fy23GeneralAndAdministrative },
    [pscustomobject]@{ Line='Operating income (loss)'; TTM=$ttmOperatingIncome; FY2025=$fy25OperatingIncome; FY2024=$fy24OperatingIncome; FY2023=$fy23OperatingIncome },
    [pscustomobject]@{ Line='Net income (loss)'; TTM=$ttmNetIncome; FY2025=$fy25NetIncome; FY2024=$fy24NetIncome; FY2023=$fy23NetIncome },
    [pscustomobject]@{ Line='Depreciation and amortization'; TTM=$ttmDA; FY2025=$fy25DA; FY2024=$fy24DA; FY2023=$fy23DA },
    [pscustomobject]@{ Line='Cash capex'; TTM=$ttmCashCapex; FY2025=$fy25CashCapex; FY2024=$fy24CashCapex; FY2023=$fy23CashCapex },
    [pscustomobject]@{ Line='Working-capital investment / (release)'; TTM=$ttmWCInvestment; FY2025=$fy25WCInvestment; FY2024=$fy24WCInvestment; FY2023=$fy23WCInvestment },
    [pscustomobject]@{ Line='Stock-based compensation'; TTM=$ttmSBC; FY2025=$fy25SBC; FY2024=$fy24SBC; FY2023=$fy23SBC },
    [pscustomobject]@{ Line='Cash acquisitions, net'; TTM=$ttmCashAcquisitions; FY2025=$fy25CashAcquisitions; FY2024=$fy24CashAcquisitions; FY2023=$fy23CashAcquisitions },
    [pscustomobject]@{ Line='R&D expense'; TTM=$ttmRAndD; FY2025=$fy25RAndD; FY2024=$fy24RAndD; FY2023=$fy23RAndD },
    [pscustomobject]@{ Line='JV/VIE and strategic cash investments'; TTM=$ttmJVAndStrategicInvestment; FY2025=$fy25JVAndStrategicInvestment; FY2024=$fy24JVAndStrategicInvestment; FY2023=$fy23JVAndStrategicInvestment },
    [pscustomobject]@{ Line='Cash from operations'; TTM=$ttmCFO; FY2025=$fy25CFO; FY2024=$fy24CFO; FY2023=$fy23CFO },
    [pscustomobject]@{ Line='Cash FCF (CFO less cash capex)'; TTM=$ttmCashFCF; FY2025=($fy25CFO-$fy25CashCapex); FY2024=($fy24CFO-$fy24CashCapex); FY2023=($fy23CFO-$fy23CashCapex) },
    [pscustomobject]@{ Line='Interest expense, net'; TTM=$ttmInterestExpenseNet; FY2025=$fy25InterestExpenseNet; FY2024=$fy24InterestExpenseNet; FY2023=$fy23InterestExpenseNet },
    [pscustomobject]@{ Line='Capitalized interest'; TTM=$ttmCapitalizedInterest; FY2025=$fy25CapitalizedInterest; FY2024=$fy24CapitalizedInterest; FY2023=$fy23CapitalizedInterest },
    [pscustomobject]@{ Line='Non-cash PP&E liability additions'; TTM=$ttmNonCashPPELiabilityAdditions; FY2025=$fy25NonCashPPELiabilityAdditions; FY2024=$fy24NonCashPPELiabilityAdditions; FY2023=$fy23NonCashPPELiabilityAdditions },
    [pscustomobject]@{ Line='Operating-lease ROU additions'; TTM=$ttmOperatingLeaseROUAdditions; FY2025=$fy25OperatingLeaseROUAdditions; FY2024=$fy24OperatingLeaseROUAdditions; FY2023=$fy23OperatingLeaseROUAdditions },
    [pscustomobject]@{ Line='Finance-lease ROU additions'; TTM=$ttmFinanceLeaseROUAdditions; FY2025=$fy25FinanceLeaseROUAdditions; FY2024=$fy24FinanceLeaseROUAdditions; FY2023=$fy23FinanceLeaseROUAdditions }
)

Write-Output "Known decimal check: 2 x 3 = $knownProduct"
Write-Output 'USD millions except shares and percentages:'
$rows | Format-Table -AutoSize
Write-Output "Gross debt principal (2026-09-30): $grossDebtPrincipalSep26"
Write-Output "Unrestricted net debt before lease liabilities (2026-09-30): $unrestrictedNetDebt"
Write-Output "Restricted cash not netted against debt: $restrictedCashSep26"
Write-Output "Operating lease liabilities: $operatingLeaseLiabilitiesSep26"
Write-Output "Finance lease liabilities: $financeLeaseLiabilitiesSep26"
Write-Output "Basic shares outstanding (2026-10-30, millions): $basicSharesOct30_26"
Write-Output "Potential fully converted shares (2026-09-30, rounded millions): $fullyConvertedSharesSep26"
Write-Output ("Class B share of votes based on 2026-10-30 share counts: {0:N2}%" -f ($classBVoteShare * [decimal]100))
