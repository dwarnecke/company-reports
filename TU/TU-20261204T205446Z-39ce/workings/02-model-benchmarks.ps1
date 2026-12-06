$fx = [decimal]1.0801 / [decimal]1.5412
$tax = .265d

# Quebecor FY2025 MD&A, Tables 12 and 13. Amounts are CAD billions.
$queAdjustedEBITDA = 2.3932d
$queDA = .858d
$queRestructuring = .0363d
$queNetLiabilities = 7.0188d
$queEquity = 2.737d

# Quebecor Q3 2026 MD&A, Tables 2 and 3; retail broadband, millions.
$internetRevenue = 320.4d
$internetOpen = 1.7393d
$internetClose = 1.7479d
$bellPhoneArpu = 57.07d
$quebecorPhoneArpu = 36.08d
$wirelineUSSupport = 12.213d
$wirelineUSSupportPrior = 13.352d

$queEbit = $queAdjustedEBITDA - $queDA - $queRestructuring
'Quebecor after-tax EBIT over book capital: {0:P3}' -f ($queEbit * (1d - $tax) / ($queNetLiabilities + $queEquity))
'Quebecor Internet revenue per subscriber per month: {0:F2} USD' -f ($internetRevenue / (($internetOpen + $internetClose)/2d) / 3d * $fx)
'Bell service ARPU: {0:F2} USD, Quebecor mobile ARPU: {1:F2} USD' -f ($bellPhoneArpu*$fx),($quebecorPhoneArpu*$fx)
'AT&T business wireline support expense change: {0:P2}' -f ($wirelineUSSupport / $wirelineUSSupportPrior - 1d)
