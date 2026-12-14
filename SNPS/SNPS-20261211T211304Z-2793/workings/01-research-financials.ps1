# 01-research-financials.ps1
$inputs = @(
    [pscustomobject]@{ Year=2026; Revenue=9773.958d; EBIT=1027.275d; Receivables=-432.730d; Inventory=-236.740d; Prepaids=-68.795d; Payables=299.006d; DeferredRevenue=821.318d; CashFlow=3293.604d; Capex=257.705d; StockComp=945.429d }
    [pscustomobject]@{ Year=2025; Revenue=7054.178d; EBIT=914.927d; Receivables=-174.140d; Inventory=-22.517d; Prepaids=66.918d; Payables=-13.487d; DeferredRevenue=235.261d; CashFlow=1518.608d; Capex=169.454d; StockComp=893.294d }
    [pscustomobject]@{ Year=2024; Revenue=6127.436d; EBIT=1355.711d; Receivables=-103.460d; Inventory=-51.449d; Prepaids=-410.432d; Payables=187.564d; DeferredRevenue=8.641d; CashFlow=1407.029d; Capex=139.500d; StockComp=692.316d }
    [pscustomobject]@{ Year=2023; Revenue=5318.014d; EBIT=1273.239d; Receivables=-178.432d; Inventory=-123.752d; Prepaids=-106.396d; Payables=170.496d; DeferredRevenue=-113.435d; CashFlow=1703.274d; Capex=189.618d; StockComp=563.292d }
)
$quarterlyInterest = 132.938d
$annualInterest = 562.251d
$yearEndBasic = 190.525d
$quarterWeightedBasic = 191.481d
$quarterWeightedDiluted = 192.135d
$annualizedCoupon = (1000d * .0455d) + (1000d * .0465d) + (2000d * .0485d) + (1500d * .05d) + (2400d * .0515d) + (2100d * .057d)
$cashAndInvestments = 3599.212d
$carryingDebt = 10029d
$customerPaymentTimingEstimate = 400d
$acquiredAmortization = 1612.5d
$previousNonAnsys = 7054.178d - 756.6d
$currentNonAnsys = 9773.958d - 3029.7d
$octoberASRPaid = 1000d
$octoberASRInitialShares = 1.688d
$priorBuybacks = 300d
$fy26ApproxRepurchased = 2.4d
$fy26TreasurySpend = 1150d
if ((1d / (1.10d * 1.10d)) -ne (100d / 121d)) { throw 'Decimal arithmetic test failed.' }
$inputs | ForEach-Object {
    [pscustomobject]@{
        FiscalYear = $_.Year
        WorkingCapitalInvestment = -($_.Receivables + $_.Inventory + $_.Prepaids + $_.Payables + $_.DeferredRevenue)
        OperatingMarginPct = [decimal]::Round(100d * $_.EBIT / $_.Revenue, 2)
        ReportedCashFlowLessCapex = $_.CashFlow - $_.Capex
    }
} | Format-Table -AutoSize
[pscustomobject]@{
    FY26InterestCoverage = [decimal]::Round($inputs[0].EBIT / $annualInterest, 2)
    QuarterlyAnnualizedInterest = 4d * $quarterlyInterest
    AnnualizedNoteCoupon = $annualizedCoupon
    NetDebt = $carryingDebt - $cashAndInvestments
    ReportedBasicPlusDilution = $yearEndBasic + $quarterWeightedDiluted - $quarterWeightedBasic
    FY26CashAfterCapexAndPullForward = $inputs[0].CashFlow - $inputs[0].Capex - $customerPaymentTimingEstimate
    FY26CashAfterCapexPullForwardAndSBC = $inputs[0].CashFlow - $inputs[0].Capex - $customerPaymentTimingEstimate - $inputs[0].StockComp
    EBITExAcquiredIntangiblesOnly = $inputs[0].EBIT + $acquiredAmortization
    RevenueGrowthExAnsysPct = [decimal]::Round(100d * ($currentNonAnsys / $previousNonAnsys - 1d), 2)
    FY26RoughRecognizedBuybackPrice = [decimal]::Round($fy26TreasurySpend / $fy26ApproxRepurchased, 2)
} | Format-List

