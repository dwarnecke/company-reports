# Broadcom pre-VMware historical baseline in USD millions.
# FY2023 Form 10-K, consolidated statements of operations and cash flows.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$history = [ordered]@{
    FY2022 = [ordered]@{
        Revenue=33203; OperatingIncome=14225; NetIncome=11495; RAndD=4919
        AmortizationIncludingROU=4455; Depreciation=529; Capex=424; SBC=1533
        Receivables=-870; Inventory=-627; Payables=-79; EmployeeLiabilities=136
        OtherCurrent=222; OtherLongTerm=-436; OperatingCashFlow=16736
        AcquisitionsCashNet=246; DivestitureCash=0
    }
    FY2021 = [ordered]@{
        Revenue=27450; OperatingIncome=8519; NetIncome=6736; RAndD=4854
        AmortizationIncludingROU=5502; Depreciation=539; Capex=443; SBC=1704
        Receivables=210; Inventory=-294; Payables=243; EmployeeLiabilities=186
        OtherCurrent=-177; OtherLongTerm=-295; OperatingCashFlow=13764
        AcquisitionsCashNet=8; DivestitureCash=45
    }
}

[decimal]$knownReceivableCashFlow = -12
[decimal]$knownPayableCashFlow = 5
if (-($knownReceivableCashFlow + $knownPayableCashFlow) -ne [decimal]7) {
    throw 'Known working-capital calculation failed.'
}
'Known check passed: a cash outflow of 12 less a cash inflow of 5 requires 7 of investment.'

foreach ($period in $history.Keys) {
    $d = $history[$period]
    [decimal]$workingCapital = -([decimal]$d.Receivables + [decimal]$d.Inventory + [decimal]$d.Payables +
        [decimal]$d.EmployeeLiabilities + [decimal]$d.OtherCurrent)
    "[$period]"
    foreach ($line in $d.Keys) { '{0}={1}' -f $line, $d[$line] }
    'DA={0}' -f ([decimal]$d.AmortizationIncludingROU + [decimal]$d.Depreciation)
    'WorkingCapitalInvestment={0}' -f $workingCapital
    'WorkingCapitalAndOtherLongTermInvestment={0}' -f ($workingCapital - [decimal]$d.OtherLongTerm)
    'CashFlowFromOperationsLessCapex={0}' -f ([decimal]$d.OperatingCashFlow - [decimal]$d.Capex)
    'GAAPOperatingMargin={0:P2}' -f ([decimal]$d.OperatingIncome / [decimal]$d.Revenue)
}

