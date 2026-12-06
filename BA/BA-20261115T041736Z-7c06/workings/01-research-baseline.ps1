# Boeing research-stage calculations. All dollar inputs are USD millions.
# Sources: Boeing 2021-2025 Forms 10-K and 2026 Q3 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic smoke test required by the analytical policy.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw "Decimal arithmetic test failed" }

$years = 2021..2025
$revenue = @{
    2021=[decimal]62286; 2022=[decimal]66608; 2023=[decimal]77794;
    2024=[decimal]66517; 2025=[decimal]89463
}
$operatingIncome = @{
    2021=[decimal]-2902; 2022=[decimal]-3547; 2023=[decimal]-773;
    2024=[decimal]-10707; 2025=[decimal]4281
}
$commonIncome = @{
    2021=[decimal]-4202; 2022=[decimal]-4935; 2023=[decimal]-2222;
    2024=[decimal]-11875; 2025=[decimal]1890
}
$da = @{
    2021=[decimal]2144; 2022=[decimal]1979; 2023=[decimal]1861;
    2024=[decimal]1836; 2025=[decimal]1953
}
$capex = @{
    2021=[decimal]980; 2022=[decimal]1222; 2023=[decimal]1527;
    2024=[decimal]2230; 2025=[decimal]2942
}
$sbc = @{
    2021=[decimal]833; 2022=[decimal]725; 2023=[decimal]690;
    2024=[decimal]407; 2025=[decimal]426
}

# Seven operating working-capital cash-flow adjustments, exactly as filed:
# A/R, unbilled receivables, advances/progress billings, inventory,
# other current assets, A/P, and accrued liabilities. Positive = cash source.
$wcCashEffect = @{
    2021 = [decimal]-713 + -586 + 2505 + -1127 + 345 + -3783 + -3687
    2022 = [decimal]142 + 6 + 108 + 420 + -591 + 838 + 2956
    2023 = [decimal]-128 + 321 + 3365 + -1681 + 389 + 1672 + 779
    2024 = [decimal]-37 + -60 + 4069 + -12353 + -16 + -793 + 1563
    2025 = [decimal]-95 + -677 + -723 + -1501 + 155 + 724 + 1341
}

# TTM bridge: FY2025 + nine months 2026 - nine months 2025.
$fy25 = [ordered]@{
    Revenue=89463; CommonIncome=1890; DA=1953; Capex=2942;
    AR=-95; Unbilled=-677; Advances=-723; Inventory=-1501;
    OtherCurrent=155; AP=724; Accrued=1341; SBC=426;
    Borrowing=165; DebtRepayment=3621; Acquisitions=1248;
    SupplierNotesIssued=662; SupplierNotesRepaid=2; DistributionRights=9
}
$ytd26 = [ordered]@{
    Revenue=70965; CommonIncome=-823; DA=1753; Capex=3040;
    AR=-1130; Unbilled=-1039; Advances=8113; Inventory=-6733;
    OtherCurrent=-127; AP=2436; Accrued=-1562; SBC=361;
    Borrowing=46; DebtRepayment=8415; Acquisitions=0;
    SupplierNotesIssued=11; SupplierNotesRepaid=12; DistributionRights=0
}
$ytd25 = [ordered]@{
    Revenue=65515; CommonIncome=-6244; DA=1417; Capex=1986;
    AR=-836; Unbilled=-679; Advances=-2065; Inventory=-116;
    OtherCurrent=227; AP=539; Accrued=574; SBC=343;
    Borrowing=138; DebtRepayment=721; Acquisitions=0;
    SupplierNotesIssued=292; SupplierNotesRepaid=0; DistributionRights=0
}

$ttm = [ordered]@{}
foreach ($key in $fy25.Keys) {
    $ttm[$key] = [decimal]$fy25[$key] + [decimal]$ytd26[$key] - [decimal]$ytd25[$key]
}
$ttmWcCashEffect = $ttm.AR + $ttm.Unbilled + $ttm.Advances + $ttm.Inventory +
                   $ttm.OtherCurrent + $ttm.AP + $ttm.Accrued
$ttmWcInvestment = -$ttmWcCashEffect
$ttmNetBorrowing = $ttm.Borrowing - $ttm.DebtRepayment
$ttmOtherReinvestment = $ttm.Acquisitions + $ttm.SupplierNotesIssued -
                        $ttm.SupplierNotesRepaid + $ttm.DistributionRights
$ttmOwnerCashFlow = $ttm.CommonIncome + $ttm.DA - $ttm.Capex -
                    $ttmWcInvestment - $ttmOtherReinvestment + $ttmNetBorrowing

# Segment TTM bridge, including unallocated revenue/costs and FAS/CAS.
$segment = [ordered]@{
    BCA = @([decimal]41494, [decimal]31674, [decimal]30115, [decimal]-7079, [decimal]-1582, [decimal]-6447)
    BDS = @([decimal]27234, [decimal]23017, [decimal]19817, [decimal]-128, [decimal]710, [decimal]379)
    BGS = @([decimal]20923, [decimal]16288, [decimal]15714, [decimal]13474, [decimal]2958, [decimal]2930)
    Unallocated = @([decimal]-188, [decimal]-14, [decimal]-131, [decimal]-3031, [decimal]-1588, [decimal]-2145)
    FAS_CAS = @([decimal]0, [decimal]0, [decimal]0, [decimal]1045, [decimal]460, [decimal]787)
}

# Fully diluted count at 2026-11-14: latest actual common shares plus the
# potential common shares and excluded equity awards disclosed in the Q3 filing.
$commonOutstanding = [decimal]792.449940
$potentialConversionShares = [decimal]36.9
$excludedEquityAwards = [decimal]0.2 + [decimal]0.3 + [decimal]0.7
$fullyDilutedShares = $commonOutstanding + $potentialConversionShares +
                      $excludedEquityAwards

# Cash judgment and current debt.
$cash = [decimal]9498
$shortInvestments = [decimal]11216
$restrictedCash = [decimal]43
$minimumOperatingLiquidity = [decimal]10000
$excessCash = $cash + $shortInvestments - $restrictedCash - $minimumOperatingLiquidity
$currentDebt = [decimal]4569
$longTermDebt = [decimal]41351

# Competitor delivery and backlog comparisons (units).
$boeing2025Deliveries=[decimal]600; $airbus2025Deliveries=[decimal]793
$boeing9m26Deliveries=[decimal]475; $airbus9m26Deliveries=[decimal]547
$boeingBacklog=[decimal]6300; $airbusBacklog=[decimal]9310
$boeingFy24DodContracts=[decimal]19.3; $fy24DodContracts=[decimal]423.3
$topFiveDodContracts=[decimal]39.9+[decimal]25.2+[decimal]19.9+[decimal]19.3+[decimal]18.3

Write-Output "DECIMAL TEST: 10 / 4 = $known"
Write-Output "`nFIVE-YEAR RATIOS (working-capital investment is the negative of the filed cash-flow effect)"
foreach ($year in $years) {
    $wcInvestment = -$wcCashEffect[$year]
    [pscustomobject]@{
        Year=$year
        OperatingMarginPct=[math]::Round([double](100*$operatingIncome[$year]/$revenue[$year]),3)
        CommonNetMarginPct=[math]::Round([double](100*$commonIncome[$year]/$revenue[$year]),3)
        CapexPctRevenue=[math]::Round([double](100*$capex[$year]/$revenue[$year]),3)
        DAPctRevenue=[math]::Round([double](100*$da[$year]/$revenue[$year]),3)
        WCInvestment=$wcInvestment
        WCInvestmentPctRevenue=[math]::Round([double](100*$wcInvestment/$revenue[$year]),3)
        SBCPctRevenue=[math]::Round([double](100*$sbc[$year]/$revenue[$year]),3)
    } | Format-Table -AutoSize | Out-String | Write-Output
}
$fiveYearCommonIncome = [decimal]0
$fiveYearCapex = [decimal]0
$fiveYearSbc = [decimal]0
foreach ($year in $years) {
    $fiveYearCommonIncome += $commonIncome[$year]
    $fiveYearCapex += $capex[$year]
    $fiveYearSbc += $sbc[$year]
}
Write-Output "Five-year totals: common income $fiveYearCommonIncome; capex $fiveYearCapex; SBC expense $fiveYearSbc"

Write-Output "TTM BASELINE (FY2025 + 9M26 - 9M25)"
foreach ($key in @('Revenue','CommonIncome','DA','Capex','SBC')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $key,$fy25[$key],$ytd26[$key],$ytd25[$key],$ttm[$key])
}
Write-Output "TTM working-capital cash effect by line:"
foreach ($key in @('AR','Unbilled','Advances','Inventory','OtherCurrent','AP','Accrued')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $key,$fy25[$key],$ytd26[$key],$ytd25[$key],$ttm[$key])
}
Write-Output "TTM WC cash effect = $ttmWcCashEffect; WC investment = $ttmWcInvestment"
Write-Output "TTM net borrowing = $($ttm.Borrowing) - $($ttm.DebtRepayment) = $ttmNetBorrowing"
Write-Output "TTM other reinvestment = acquisitions $($ttm.Acquisitions) + supplier notes issued $($ttm.SupplierNotesIssued) - repayments $($ttm.SupplierNotesRepaid) + distribution rights $($ttm.DistributionRights) = $ttmOtherReinvestment"
Write-Output "TTM raw owner cash flow = NI common $($ttm.CommonIncome) + D&A $($ttm.DA) - capex $($ttm.Capex) - WC investment $ttmWcInvestment - other reinvestment $ttmOtherReinvestment + net borrowing $ttmNetBorrowing = $ttmOwnerCashFlow"

Write-Output "`nTTM SEGMENTS"
foreach ($name in $segment.Keys) {
    $v=$segment[$name]
    $rev=$v[0]+$v[1]-$v[2]
    $op=$v[3]+$v[4]-$v[5]
    $margin = if ($rev -ne 0) {[math]::Round([double](100*$op/$rev),3)} else {$null}
    Write-Output ("{0}: revenue {1}; operating income {2}; margin {3}%" -f $name,$rev,$op,$margin)
}
$ttmConsolidatedOperatingIncome = [decimal]-2214 + 203 + 13502 - 2474 + 718
$ttmAdjustedOperatingIncome = $ttmConsolidatedOperatingIncome - [decimal]9566
$bgsAdjustedOp = [decimal]13474 + 2958 - 2930 - 9566
$bgsTtmRevenue = [decimal]20923 + 16288 - 15714
Write-Output "Consolidated TTM operating income: $ttmConsolidatedOperatingIncome; excluding Digital gain: $ttmAdjustedOperatingIncome; adjusted margin $([math]::Round([double](100*$ttmAdjustedOperatingIncome/$ttm.Revenue),3))%"
Write-Output "BGS TTM operating income excluding Digital Aviation sale gain: $bgsAdjustedOp; margin $([math]::Round([double](100*$bgsAdjustedOp/$bgsTtmRevenue),3))%"
Write-Output "BGS adjusted operating income / 2026-09-30 segment assets: $([math]::Round([double](100*$bgsAdjustedOp/[decimal]17058),3))%"
Write-Output "BCA TTM revenue per delivery proxy: $([math]::Round([double]([decimal]43053/[decimal]635),3)) million"

Write-Output "`nSHARES AND BALANCE SHEET"
Write-Output "Fully diluted shares: $commonOutstanding + $potentialConversionShares + $excludedEquityAwards = $fullyDilutedShares million"
Write-Output "Excess cash judgment: $cash + $shortInvestments - restricted $restrictedCash - $minimumOperatingLiquidity = $excessCash"
Write-Output "Total debt: $currentDebt + $longTermDebt = $($currentDebt+$longTermDebt)"

Write-Output "`nINDUSTRY COMPARISONS"
Write-Output "Boeing share of Boeing+Airbus deliveries 2025: $([math]::Round([double](100*$boeing2025Deliveries/($boeing2025Deliveries+$airbus2025Deliveries)),3))%"
Write-Output "Boeing share of Boeing+Airbus deliveries 9M26: $([math]::Round([double](100*$boeing9m26Deliveries/($boeing9m26Deliveries+$airbus9m26Deliveries)),3))%"
Write-Output "Boeing share of approximate Boeing+Airbus backlog units: $([math]::Round([double](100*$boeingBacklog/($boeingBacklog+$airbusBacklog)),3))%"
Write-Output "Boeing FY2024 DoD contract dollars / total: $([math]::Round([double](100*$boeingFy24DodContracts/$fy24DodContracts),3))%"
Write-Output "Boeing share of top-five FY2024 DoD contractor dollars: $([math]::Round([double](100*$boeingFy24DodContracts/$topFiveDodContracts),3))%"
