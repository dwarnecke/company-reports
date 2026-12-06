$ErrorActionPreference = 'Stop'

# USD millions, except membership, scripts, and shares where stated.
# Full-year recast: Q1 2026 earnings release, segment realignment, p. 14.
# Nine-month segment figures: Q3 2026 Form 10-Q, Note 9.
$segments = @(
    @{ Name = 'UnitedHealthcare'; Revenue2025 = [decimal]344903; Revenue2024 = [decimal]298208; Income2025 = [decimal]9425; Income2024 = [decimal]15584; RevenueYtd26 = [decimal]258612; RevenueYtd25 = [decimal]257790; IncomeYtd26 = [decimal]12467; IncomeYtd25 = [decimal]9106 }
    @{ Name = 'Optum Health'; Revenue2025 = [decimal]100051; Revenue2024 = [decimal]103516; Income2025 = [decimal]-1115; Income2024 = [decimal]6902; RevenueYtd26 = [decimal]70491; RevenueYtd25 = [decimal]74984; IncomeYtd26 = [decimal]3066; IncomeYtd25 = [decimal]1881 }
    @{ Name = 'Optum Insight'; Revenue2025 = [decimal]21034; Revenue2024 = [decimal]20356; Income2025 = [decimal]3461; Income2024 = [decimal]3965; RevenueYtd26 = [decimal]16001; RevenueYtd25 = [decimal]15579; IncomeYtd26 = [decimal]3611; IncomeYtd25 = [decimal]3289 }
    @{ Name = 'Optum Rx'; Revenue2025 = [decimal]154726; Revenue2024 = [decimal]133231; Income2025 = [decimal]7193; Income2024 = [decimal]5836; RevenueYtd26 = [decimal]113955; RevenueYtd25 = [decimal]113270; IncomeYtd26 = [decimal]4400; IncomeYtd25 = [decimal]4308 }
)
$operatingIncome2025 = [decimal]18964
$portfolioGain2025 = [decimal]568
$restructuringCharge2025 = [decimal]2521
$cyberCharge2025 = [decimal]799
$operatingIncome2024 = [decimal]32287
$cyberAdjustment2024 = [decimal]1950
$portfolioAdjustment2024 = [decimal]170
$strategicGains2024 = [decimal]3333
$operatingIncomeYtd26 = [decimal]23544
$operatingIncomeYtd25 = [decimal]18584
$portfolioGainYtd26 = [decimal]415
$restructuringChargeYtd26 = [decimal]79
$adjustedOperatingIncomeYtd25 = [decimal]18584
$optumEliminations2025 = [decimal]5191
$optumEliminations2024 = [decimal]4146
$corporateEliminations2025 = [decimal]167956
$corporateEliminations2024 = [decimal]150887

# Rx volumes are millions of adjusted scripts. Values are blended segment proxies.
$rxFiscal = @(
    @{ Period = 'FY2025'; Revenue = [decimal]154726; Income = [decimal]7193; Scripts = [decimal]1659 }
    @{ Period = 'FY2024'; Revenue = [decimal]133231; Income = [decimal]5836; Scripts = [decimal]1623 }
    @{ Period = 'Q3 2026'; Revenue = [decimal]39927; Income = [decimal]1718; Scripts = [decimal]393 }
    @{ Period = 'Q3 2025'; Revenue = [decimal]39679; Income = [decimal]1549; Scripts = [decimal]414 }
)
$ltmPremiums = [decimal]350406
$industryChangeInMedicalCareRatio = [decimal]0.01
$capital = @{
    October30BasicShares = [decimal]896022611
    Q3DilutiveEquivalentsMillions = [decimal]5
    SeptemberCurrentDebt = [decimal]5617
    SeptemberLongTermDebt = [decimal]68714
    DecemberCurrentDebt = [decimal]6069
    DecemberLongTermDebt = [decimal]72320
}

foreach ($segment in $segments) {
    $trailingRevenue = $segment.Revenue2025 + $segment.RevenueYtd26 - $segment.RevenueYtd25
    $trailingIncome = $segment.Income2025 + $segment.IncomeYtd26 - $segment.IncomeYtd25
    '{0} | TTM revenue {1:N0} | TTM operating income {2:N0} | FY25 margin {3:N2}% | FY24 margin {4:N2}%' -f `
        $segment.Name, $trailingRevenue, $trailingIncome, `
        ([decimal]100 * $segment.Income2025 / $segment.Revenue2025), `
        ([decimal]100 * $segment.Income2024 / $segment.Revenue2024)
}

$adjusted2025 = $operatingIncome2025 - $portfolioGain2025 + $restructuringCharge2025 + $cyberCharge2025
$adjusted2024 = $operatingIncome2024 + $cyberAdjustment2024 + $portfolioAdjustment2024
$adjustedYtd26 = $operatingIncomeYtd26 - $portfolioGainYtd26 + $restructuringChargeYtd26
$adjustedTrailing = $adjusted2025 + $adjustedYtd26 - $adjustedOperatingIncomeYtd25
'Issuer adjustment bridge (FY25, FY24, nine months 2026, TTM): {0:N0}, {1:N0}, {2:N0}, {3:N0}' -f `
    $adjusted2025, $adjusted2024, $adjustedYtd26, $adjustedTrailing
'FY24 issuer-adjusted operating income less net strategic gains: {0:N0}' -f ($adjusted2024 - $strategicGains2024)
'TTM GAAP operating income: {0:N0}' -f ($operatingIncome2025 + $operatingIncomeYtd26 - $operatingIncomeYtd25)
'Total segment revenue eliminations (FY25, FY24): {0:N0}, {1:N0}' -f `
    (-($optumEliminations2025 + $corporateEliminations2025)), (-($optumEliminations2024 + $corporateEliminations2024))

foreach ($period in $rxFiscal) {
    '{0} | Rx revenue/script ${1:N2} | cost/script ${2:N2} | operating income/script ${3:N2}' -f `
        $period.Period, ($period.Revenue / $period.Scripts), `
        (($period.Revenue - $period.Income) / $period.Scripts), ($period.Income / $period.Scripts)
}

'Operating income sensitivity to a one-point increase in medical care ratio, USDm: -{0:N2}' -f `
    ($ltmPremiums * $industryChangeInMedicalCareRatio)
'Point-in-time diluted share proxy: {0:N0} shares' -f `
    ($capital.October30BasicShares + $capital.Q3DilutiveEquivalentsMillions * [decimal]1000000)
'Gross debt (September 2026, December 2025): {0:N0}, {1:N0}' -f `
    ($capital.SeptemberCurrentDebt + $capital.SeptemberLongTermDebt), `
    ($capital.DecemberCurrentDebt + $capital.DecemberLongTermDebt)
