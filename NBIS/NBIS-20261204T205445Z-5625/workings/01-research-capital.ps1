$ErrorActionPreference = 'Stop'

# September 2026 6-K Ex. 99.2, F-2 and Notes 12-14, and FY2025 20-F Note 12.
$classA = [decimal]259597352
$classB = [decimal]33305053
$warrants = [decimal]21065936
$restrictedUnits = [decimal]5493478
$options = [decimal]6735333
$weightedOptionStrike = [decimal]90.18
$cash = [decimal]7425.6
$restrictedCash = [decimal]1215.5
$debtCarryingAmount = [decimal]14162.8
$debtCurrent = [decimal]159.5
$termLoanRemaining = [decimal]751.8
$fy2025Outstanding = [decimal]253016971
$divestmentShares = [decimal]162485725
$divestmentShareValueMillions = [decimal]2286.4
$capexLow = [decimal]40
$capexHigh = [decimal]45
$coverageLow = [decimal]0.75
$coverageHigh = [decimal]0.85

# Amounts are USD millions. Rates are initial shares per USD 1,000 original principal.
$notes = @(
    @{ Maturity = '2029-06'; Original = [decimal]87.5; Redemption = [decimal]105.0; Rate = [decimal]19.4363 },
    @{ Maturity = '2030-02'; Original = [decimal]3450; Redemption = [decimal]3795; Rate = [decimal]3.1902 },
    @{ Maturity = '2030-09'; Original = [decimal]1581.25; Redemption = [decimal]1818.4375; Rate = [decimal]7.2072 },
    @{ Maturity = '2031-03'; Original = [decimal]2587.5; Redemption = [decimal]3105; Rate = [decimal]5.4579 },
    @{ Maturity = '2031-06'; Original = [decimal]87.5; Redemption = [decimal]109.375; Rate = [decimal]19.4363 },
    @{ Maturity = '2032-09'; Original = [decimal]1581.25; Redemption = [decimal]1818.4375; Rate = [decimal]7.2072 },
    @{ Maturity = '2033-03'; Original = [decimal]1750; Redemption = [decimal]2100; Rate = [decimal]5.546 },
    @{ Maturity = '2034-02'; Original = [decimal]2300; Redemption = [decimal]2875; Rate = [decimal]3.0802 }
)

$issued = $classA + $classB
$economicBasic = $issued + $warrants
$grossDiluted = $economicBasic + $restrictedUnits + $options
[decimal]$conversionShares = 0
[decimal]$principal = $termLoanRemaining
[decimal]$originalPrincipal = $termLoanRemaining
'| Maturity | Remaining original note principal (USD m) | Cash redemption absent conversion (USD m) | Initial shares on conversion (m) |'
'|---|---:|---:|---:|'
foreach ($note in $notes) {
    $shares = $note.Original * $note.Rate * [decimal]1000
    $conversionShares += $shares
    $principal += $note.Redemption
    $originalPrincipal += $note.Original
    '| {0} | {1:N2} | {2:N2} | {3:N3} |' -f $note.Maturity, $note.Original, $note.Redemption, ($shares / [decimal]1000000)
}
''
'Issued shares outstanding: {0:N0}' -f $issued
'Economic basic shares including warrants: {0:N0}' -f $economicBasic
'Gross diluted Class A equivalents before notes: {0:N0}' -f $grossDiluted
'Gross all-share option exercise proceeds (USD m): {0:N1}' -f ($options * $weightedOptionStrike / [decimal]1000000)
'Gross ordinary if-converted overhang: {0:N0}' -f $conversionShares
'Gross diluted Class A equivalents with all notes converted: {0:N0}' -f ($grossDiluted + $conversionShares)
'Cash: {0:N1} and restricted cash: {1:N1}' -f $cash, $restrictedCash
'Remaining original note principal plus term loan: {0:N1}' -f $originalPrincipal
'Debt at accreted redemption plus term loan: {0:N1}' -f $principal
'Debt carrying amount: {0:N1}, current: {1:N1}' -f $debtCarryingAmount, $debtCurrent
'Accreted redemption plus loan minus unrestricted cash: {0:N1}' -f ($principal - $cash)
'Debt carrying amount minus unrestricted cash: {0:N1}' -f ($debtCarryingAmount - $cash)
'Increase in issued shares outstanding since FY2025: {0:P1}' -f ($issued / $fy2025Outstanding - 1)
'2024 divestiture value per share received: {0:N2}' -f ($divestmentShareValueMillions * [decimal]1000000 / $divestmentShares)
'2027 capex outside management project coverage assumption (USD bn): {0:N2} to {1:N2}' -f ($capexLow * (1 - $coverageHigh)), ($capexHigh * (1 - $coverageLow))
