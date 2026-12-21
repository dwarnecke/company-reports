$ErrorActionPreference = 'Stop'
$werner2022Ebit = [decimal]323.076
$werner2021Equity = [decimal]1327.550
$werner2022Equity = [decimal]1443.635
$werner2021Debt = [decimal]427.5
$werner2022Debt = [decimal]693.75
$werner2021Cash = [decimal]54.196
$werner2022Cash = [decimal]107.240
$tax = [decimal]0.25
$hunt2025Ebit = [decimal]377
$hunt2025Assets = [decimal]2070
$hunt2024Assets = [decimal]2195
$martenMiles = [decimal]65.960*1000000
$martenTractors = [decimal]1035
$firstFleetMiles = [decimal]213370000
$firstFleetTractors = [decimal]2400
$h = ($werner2021Equity+$werner2021Debt-$werner2021Cash+$werner2022Equity+$werner2022Debt-$werner2022Cash)/2
'Werner peak FY2022 book funding return: {0:P3}; funding basis {1:F3}' -f ($werner2022Ebit*(1-$tax)/$h),$h
'J.B. Hunt DCS after tax / average segment assets: {0:P3}' -f ($hunt2025Ebit*(1-$tax)/(($hunt2025Assets+$hunt2024Assets)/2))
'Marten 9M2026 Dedicated miles/week: {0:F1}' -f ($martenMiles/$martenTractors/39)
'FirstFleet unmatched-year miles per tractor-week: {0:F1}' -f ($firstFleetMiles/$firstFleetTractors/52)

