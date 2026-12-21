# USD millions except where a name explicitly says otherwise.
$periods = @('FY2025','FY2024','FY2023','9M2026','9M2025')
$inputs = [ordered]@{
    'GAAP gross revenue' = @(4180,3331,2565,3735,2991)
    'Network fees' = @(2199,1976,1624,1914,1620)
    'Payments revenue' = @(3471,2990,2386,3063,2552)
    'Tax-free shopping revenue' = @(255,0,0,358,130)
    'Subscription and other revenue' = @(454,341,179,314,309)
    'Operating income' = @(351,247,115,275,223)
    'Consolidated net income' = @(147,295,123,76,94)
    'Cash-flow D&A' = @(432,297,215,403,298)
    'SBC expense' = @(82,65,57,66,57)
    'Interest expense' = @(190,62,32,208,129)
    'Cash from operations' = @(634,500,346,418,410)
    'Property and equipment' = @(10,7,14,17,9)
    'Equipment leased to merchants' = @(125,101,78,96,89)
    'Capitalized software' = @(99,65,44,90,68)
    'Capitalized customer acquisition' = @(61,39,34,56,41)
    'Residual commission buyouts' = @(27,16,9,4,20)
    'Separately purchased intangibles' = @(0,0,2,0,0)
    'Net acquisitions, outflow positive' = @(2745,555,170,-42,2568)
    'Sponsor-bank deposits, outflow positive' = @(16,73,0,13,27)
    'Receivables CFO contribution' = @(5,-75,-53,-13,-7)
    'Prepaids CFO contribution' = @(-5,-2,0,-2,1)
    'Payables CFO contribution' = @(4,25,15,-35,0)
    'Accrued and deferred CFO contribution' = @(-10,27,-6,10,-12)
}
$volumeBillions = @(209,165,178,150)
$classA = [decimal]74943944
$unvested = [decimal]2897424
$preferred = [decimal]10253296
$preferredLow = [decimal]0.9780
$preferredHigh = [decimal]1.2224
$previousEconomicShares = @(89058159,84591174)
$principal = [decimal]5539
$cash = [decimal]1242
$revolver = [decimal]550
$paramountInitial = [decimal]143
$checkBalance = [decimal]100
foreach ($period in 1..2) { $checkBalance *= [decimal]1.1 }
if ($checkBalance -ne [decimal]121) { throw 'Arithmetic check failed.' }
Write-Output "Decimal arithmetic check: 100 x 1.10 x 1.10 = $checkBalance"
$rows = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $source = @($inputs[$line] | ForEach-Object { [decimal]$_ })
    $rows[$line] = @($source[0] + $source[3] - $source[4]) + $source
}
$rows['Revenue less network fees'] = @(0..5 | ForEach-Object {
    $rows['GAAP gross revenue'][$_] - $rows['Network fees'][$_]
})
$rows['Physical capex'] = @(0..5 | ForEach-Object {
    $rows['Property and equipment'][$_] + $rows['Equipment leased to merchants'][$_]
})
$rows['Working-capital investment'] = @(0..5 | ForEach-Object {
    -($rows['Receivables CFO contribution'][$_] + $rows['Prepaids CFO contribution'][$_] +
      $rows['Payables CFO contribution'][$_] + $rows['Accrued and deferred CFO contribution'][$_])
})
$rows.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{ Line=$_.Key; TTM=$_.Value[0]; FY2025=$_.Value[1]; FY2024=$_.Value[2];
      FY2023=$_.Value[3]; NineMonths2026=$_.Value[4]; NineMonths2025=$_.Value[5] }
} | Format-Table -AutoSize
$volume = [decimal]$volumeBillions[0] + $volumeBillions[2] - $volumeBillions[3]
$paymentFees = $rows['Payments revenue'][0] - $rows['Network fees'][0]
$paymentFees2025 = $rows['Payments revenue'][1] - $rows['Network fees'][1]
$paymentFees2024 = $rows['Payments revenue'][2] - $rows['Network fees'][2]
$commonDiluted = $classA + $unvested
[pscustomobject]@{
    LTMVolumeBillions = $volume
    LTMPaymentsGrossBps = $rows['Payments revenue'][0] / $volume * 10
    LTMPaymentsNetBps = $paymentFees / $volume * 10
    FY2025PaymentsNetBps = $paymentFees2025 / $volumeBillions[0] * 10
    FY2024PaymentsNetBps = $paymentFees2024 / $volumeBillions[1] * 10
    LTMGAAPCoverage = $rows['Operating income'][0] / $rows['Interest expense'][0]
    LTMEBITDABeforeOtherItemsCoverage = ($rows['Operating income'][0]+$rows['Cash-flow D&A'][0]) / $rows['Interest expense'][0]
    NetPrincipalAtSep = $principal - $cash
    CashAndRevolverAtSep = $cash + $revolver
    CashAfterInitialParamountOnly = $cash - $paramountInitial
    CommonSharesIncludingUnvested = $commonDiluted
    PreferredConversionLow = $preferred * $preferredLow
    PreferredConversionHigh = $preferred * $preferredHigh
    TotalSharesIfPreferredConvertedLow = $commonDiluted + $preferred * $preferredLow
    TotalSharesIfPreferredConvertedHigh = $commonDiluted + $preferred * $preferredHigh
    ShareChangeDec24ToOct26Pct = ($classA / $previousEconomicShares[0] - 1) * 100
    ShareChangeDec25ToOct26Pct = ($classA / $previousEconomicShares[1] - 1) * 100
} | Format-List

