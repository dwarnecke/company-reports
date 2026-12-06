param([ValidateSet('Screen','Final','Summary')] [string]$Mode = 'Screen')
$ErrorActionPreference = 'Stop'

# The endpoint ranges were set from stages 01-03 before the new source search.
# Most scenario ranges bracket the P10 input. Changes phase in linearly from P2.
# Asterisked paths have explicit P2-P10 bounds to represent different budget timing.
$ranges = @(
    @('Reserve','minimumCash',75,160,'Recent operating use and two-quarter expenditure cushion'),
    @('Pre-date operating cash use','cashUsedFromOperationsNineMonths',197,274,'Q2 and Q3 stand-alone cash use, plus a larger deployment quarter'),
    @('Pre-date capex run rate','capexNineMonths',59,74,'Q2 and Q3 physical additions through another deployment'),
    @('Pre-date D&A run rate','depreciationNineMonths',26,30,'Recent standalone quarterly D&A'),
    @('License/refinance cost','debtRate',0.07,0.12,'Near-term Treasury plus lender spread, to early-stage unsecured financing'),
    @('FY26 revenue within guidance','annualRevenueOverride',31,34,'Issuer November 5 full-year guidance endpoints'),
    @('Q4 R&D','fourthQuarter2026.Research',97.482,122.5,'Filed Q3 and a quarter at the high FY27 cost run rate'),
    @('Q4 selling','fourthQuarter2026.Selling',12.5,19.5,'Filed Q3 and staffing or channel sensitivity'),
    @('Q4 G&A','fourthQuarter2026.Admin',18.75,27.75,'Filed Q3 and staffing or public-company scope'),
    @('Q4 capex','fourthQuarter2026.Capex',20,35,'Q2 and Q3 physical spend and a larger deployment month'),
    @('Q4 D&A','fourthQuarter2026.DA',8,13.25,'Trailing standalone quarter and larger in-service capacity'),
    @('Q4 other investment','fourthQuarter2026.OtherInvestment',0,0.8,'Isolated historical capitalized software assets and expanded work'),
    @('FY27 access','fullYear2027.Access',46,65,'FY26 mix and Q3 backlog conversion, with upside from new closes'),
    @('FY27 systems','fullYear2027.Hardware',0,33,'Bundled recognition or timing delay, to two FY25-size acceptances'),
    @('FY27 software','fullYear2027.Software',0,6,'No separate reported revenue to several paid agreements'),
    @('FY27 R&D','fullYear2027.Research',360,490,'Annualized Q3 spend and further staffing, supplier and laboratory ramp'),
    @('FY27 selling','fullYear2027.Selling',50,78,'Recent quarterly sales expense and different deployment support'),
    @('FY27 G&A','fullYear2027.Admin',75,111,'Recent public-company operating costs and professional fees'),
    @('FY27 physical capex','fullYear2027.Capex',81,161,'Nine-month 2026 spending plus a range of incremental deployments'),
    @('FY27 D&A','fullYear2027.DA',36,53,'Annualized current D&A and additions to deployed capacity'),
    @('FY27 other investment','fullYear2027.OtherInvestment',0.6,3.2,'Filed capitalized software asset and broader implementation'),
    @('P1 access margin','firstYearGrossMargins[0]',0.33,0.52,'Filed Q3 consolidated GAAP margin and higher paid utilization'),
    @('P1 system margin','firstYearGrossMargins[1]',0.15,0.42,'First-deployment and recurring construction sensitivities'),
    @('P1 software margin','firstYearGrossMargins[2]',0.50,0.77,'Services-heavy early mix through paid software'),
    @('P1 core NWC','firstYearWorkingCapitalRatio',0.07,0.24,'Core September capital versus vendor and receivable step-up'),
    @('P1 customer lease receivable','customerLeaseAtFirstYearEnd',0,11.546,'Opening carrying amount and acceleration or delay in runoff'),
    @('U.S. share of taxable profit','usProfitShare',0.60,0.88,'FY2025 geography and divergent commercial footprints'),
    @('U.S. tax rate','usTaxRate',0.21,0.27,'Federal rate through state and mixed footprint'),
    @('U.K. opening loss bank','openingUkLosses',150,218,'Disclosed DTA covers mainly U.K. losses at a 25% rate'),
    @('Minimum annual cash tax','minimumCashTax',0,0.65,'No current tax in a loss year through FY24 total cash tax level'),
    @('Finite tax asset eligibility','finiteTaxAssetFraction',0,1,'Ownership limitations through full modeled availability'),
    @('R terminal growth','scenarios.R.Growth',0.024,0.035,'Recurring lab budget and 4.38% P10 growth'),
    @('C terminal growth','scenarios.C.Growth',0.02,0.0375,'Nominal multi-vendor sales and 3.75% P10 growth'),
    @('U terminal growth','scenarios.U.Growth',0.03,0.0475,'Mature installed-base growth and 4.90% P10 growth'),
    @('P terminal growth','scenarios.P.Growth',0.02,0.035,'Software renewals and 3.81% P10 growth'),
    @('U marginal return','protectedReturn',0.11,0.185,'Small protected spread through discounted Cadence benchmark'),
    @('R access volume','scenarios.R.AccessUnits',49,112,'Concentrated public procurement or broad institutional renewals'),
    @('R access price','scenarios.R.AccessPrice',0.90,2.10,'Smaller pooled trials through Azure H2 premium annual tariff'),
    @('R systems volume','scenarios.R.Systems',1,3,'Observed isolated sales through several independent deliveries'),
    @('R systems price','scenarios.R.SystemPrice',13,22,'D-Wave and issuer standalone hardware transactions'),
    @('R software volume','scenarios.R.SoftwareUnits',20,60,'Nexus adoption, limited stand-alone contract proof'),
    @('R software price','scenarios.R.SoftwarePrice',0.30,0.85,'Integration and specialized support versus simple access'),
    @('R access margin','scenarios.R.AccessMargin',0.43,0.64,'Q3 direct delivery absorption versus stable lab utilization'),
    @('R systems margin','scenarios.R.SystemMargin',0.20,0.48,'Reported deployment mix and single-unit execution uncertainty'),
    @('R software margin','scenarios.R.SoftwareMargin',0.58,0.82,'Implementation-heavy versus repeatable software'),
    @('R R&D reset*','scenarios.R.Research',@(190,80,48,36,33,32,32,32,33),@(330,220,135,89,68,58,55,55,56),'Q3 annualized expense through a Rigetti-type strategic scope reduction'),
    @('R selling','scenarios.R.Selling',10,23,'Small assisted sales team versus renewed tender work'),
    @('R admin','scenarios.R.Admin',14,30,'Lean public administration or continued fixed governance costs'),
    @('R physical capex','scenarios.R.Capex',20,40,'Replacement versus multiple ongoing system installs'),
    @('R D&A','scenarios.R.DA',20,32,'Reduced R&D fleet versus installed system depreciation'),
    @('R core NWC','scenarios.R.WCRatio',0.075,0.20,'Milestone billing versus supplier prepayments'),
    @('R other investment','scenarios.R.OtherRatio',0.005,0.025,'Historical internal-use software through additional tools'),
    @('C access volume','scenarios.C.AccessUnits',155,345,'Substitutable platforms and weigh buyer pool'),
    @('C access price','scenarios.C.AccessPrice',1.35,2.85,'Azure H2 tariffs and bundled enterprise service'),
    @('C systems volume','scenarios.C.Systems',6,15,'Prototype delivery scale versus repeat installations'),
    @('C systems price','scenarios.C.SystemPrice',17,32,'Comparable pilot delivery versus larger generations'),
    @('C software volume','scenarios.C.SoftwareUnits',85,240,'Paid adoption uncertainty at multi-vendor deployment'),
    @('C software price','scenarios.C.SoftwarePrice',0.45,1.10,'Portable subscriptions through multi-team integration'),
    @('C access margin','scenarios.C.AccessMargin',0.47,0.68,'Price competition, cloud and machine utilization'),
    @('C systems margin','scenarios.C.SystemMargin',0.25,0.49,'Lower manufacturing margin or proven repetition'),
    @('C software margin','scenarios.C.SoftwareMargin',0.62,0.85,'Implementation and license mix'),
    @('C R&D','scenarios.C.Research',170,350,'Mature research cost across distinct architectures'),
    @('C selling','scenarios.C.Selling',58,125,'Channel-led sales through extensive support'),
    @('C admin','scenarios.C.Admin',54,114,'Shared operations through global deployment overhead'),
    @('C physical capex','scenarios.C.Capex',68,137,'Customer-owned capacity versus own replacement'),
    @('C D&A','scenarios.C.DA',64,113,'Smaller platform asset base through larger fleet'),
    @('C core NWC','scenarios.C.WCRatio',0.09,0.23,'Prepaid subscriptions through system inventory'),
    @('C other investment','scenarios.C.OtherRatio',0.005,0.024,'Internal-use capitalization versus extensive tools'),
    @('U access volume','scenarios.U.AccessUnits',215,540,'Several scaled clusters through capture of many weigh-stage buyers'),
    @('U access price','scenarios.U.AccessPrice',2.10,5.20,'Current upper H2 annual tariff through dedicated or multi-workflow commitments'),
    @('U systems volume','scenarios.U.Systems',11,28,'Capacity constraints through repeat hyperscaler procurement'),
    @('U systems price','scenarios.U.SystemPrice',23,46,'Current analogues through premium dedicated systems'),
    @('U software volume','scenarios.U.SoftwareUnits',140,355,'Paid migration versus multi-workflow reuse'),
    @('U software price','scenarios.U.SoftwarePrice',0.85,2.40,'Standalone software versus proprietary application royalties and support'),
    @('U access margin','scenarios.U.AccessMargin',0.53,0.77,'Current vendor depreciation sensitivity through mature utilization'),
    @('U systems margin','scenarios.U.SystemMargin',0.31,0.57,'Factory ramp versus repeatable assembly'),
    @('U software margin','scenarios.U.SoftwareMargin',0.69,0.89,'Service-intensive software versus reusable IP'),
    @('U R&D','scenarios.U.Research',390,690,'Reusable core versus continued multi-generation engineering and replacement'),
    @('U selling','scenarios.U.Selling',175,340,'Partner leverage through more direct enterprise support'),
    @('U admin','scenarios.U.Admin',135,270,'Software scale versus global facilities and regulatory costs'),
    @('U physical capex','scenarios.U.Capex',210,470,'Partner-funded fleet versus company-owned deployment'),
    @('U D&A','scenarios.U.DA',165,290,'Lower owned asset deployment or shorter productive lives'),
    @('U core NWC','scenarios.U.WCRatio',0.11,0.28,'Cloud prepayments versus inventory and contract assets'),
    @('U other investment','scenarios.U.OtherRatio',0.007,0.037,'Internal software investment versus larger application stack'),
    @('P access volume','scenarios.P.AccessUnits',8,25,'Legacy exit pace and remaining lab demand'),
    @('P access price','scenarios.P.AccessPrice',0.60,1.40,'Legacy price competition through specialized services'),
    @('P legacy systems*','scenarios.P.Systems',@(0,0,0,0,0,0,0,0,0),@(2,2,1,0,0,0,0,0,0),'Cancel pending units or deliver more contracted units before exit'),
    @('P systems price*','scenarios.P.SystemPrice',@(12,12,0,0,0,0,0,0,0),@(21,21,0,0,0,0,0,0,0),'Legacy sales benchmark spread'),
    @('P software volume','scenarios.P.SoftwareUnits',60,150,'Slow paid adoption through weigh estimate'),
    @('P software price','scenarios.P.SoftwarePrice',0.45,1.25,'Support-light license versus embedded implementation'),
    @('P access margin','scenarios.P.AccessMargin',0.39,0.65,'Legacy low utilization or use of partner capacity'),
    @('P system margin*','scenarios.P.SystemMargin',@(0.12,0.12,0,0,0,0,0,0,0),@(0.38,0.38,0,0,0,0,0,0,0),'Legacy system cost and delivery risk'),
    @('P software margin','scenarios.P.SoftwareMargin',0.61,0.85,'Services burden through reproducible licensing'),
    @('P R&D reset*','scenarios.P.Research',@(140,55,23,22,21,21,22,23,24),@(260,130,64,44,37,34,34,35,37),'Hardware switch-off speed and continuing application engineering'),
    @('P selling','scenarios.P.Selling',8,22,'Selling through technology partners versus direct industry sales'),
    @('P admin','scenarios.P.Admin',11,25,'Simpler footprint versus overhead persistence'),
    @('P physical capex','scenarios.P.Capex',5,13,'Cloud hosted path versus some renewed own equipment'),
    @('P D&A','scenarios.P.DA',7,15,'Depreciation of residual hardware and software mix'),
    @('P core NWC','scenarios.P.WCRatio',0.035,0.15,'Upfront software billing versus expensive implementation'),
    @('P other investment','scenarios.P.OtherRatio',0.022,0.07,'Lower maintenance versus full application tooling'),
    @('F distress year','failure.Year',3,6,'Starting cash and annual operations and capital use'),
    @('F residual cash','failure.Cash',20,90,'Precipitous funding stop versus an orderly earlier process'),
    @('F other recovery','failure.OtherProceeds',10,70,'Limited IP transfer and alternate buyers for usable equipment'),
    @('F financing claims','failure.FinancingClaims',52,90,'Carrying amount and remaining nominal license obligation'),
    @('F operating claims and cost','failure.OperatingClaimsAndCosts',28,75,'Operating and wind-down costs against filed accruals and lease commitments')
)

# N2 applies the lower access realization to the same booked workload.
# Early access pricing remains tied to the prior model. Phase in the late price gap.
$forteHourlyTariff = [decimal]7000
$aqtHourlyTariff = [decimal]4800
$illustrativeReservedHours = [decimal]550
$priceGridMillions = [decimal]0.05
$accessRepricingFractions = [decimal[]]@(0, 0, 0.10, 0.25, 0.45, 0.70, 0.90, 1, 1)
$ibmFlexMinimumMinutes = [decimal]400
$ibmFlexMinuteTariff = [decimal]72
$ibmPremiumMinimumMinutes = [decimal]5200
$ibmPremiumMinuteTariff = [decimal]48
$dWaveThirdQuarterGrossProfit = [decimal]2.386
$dWaveThirdQuarterRevenue = [decimal]4.513
$coreWeaveAnnualRevenue = [decimal]5131
$coreWeaveCostOfRevenue = [decimal]1453

$blendedHourlyTariff = ($forteHourlyTariff + $aqtHourlyTariff) / 2
$suggestedAnnualPrice = $illustrativeReservedHours * $blendedHourlyTariff / 1000000
$revisedPrice = [math]::Round($suggestedAnnualPrice / $priceGridMillions, 0, [MidpointRounding]::AwayFromZero) * $priceGridMillions
$decision = @{ revisedUAccessPrice = $revisedPrice }

$originalPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$source = Get-Content -LiteralPath $originalPath -Raw
$beforeCheck = '$checkFactor = [decimal]1'
$source = $source.Replace($beforeCheck, @'
$finiteTaxAssetFraction = [decimal]1
$revisedUAccessPrice = [decimal]0
$annualRevenueOverride = [decimal]0
foreach ($key in $overrides.Keys) {
    $parts = $key -split '\.'
    $value = $overrides[$key]
    if ($parts.Count -eq 1) {
        if ($key -match '^firstYearGrossMargins\[(\d+)\]$') {
            $firstYearGrossMargins[[int]$Matches[1]] = [decimal]$value
        } else {
            Set-Variable -Name $key -Value ([decimal]$value) -Scope Local
        }
    } elseif ($parts[0] -eq 'scenarios') {
        $target = $scenarios[$parts[1]]
        $field = $parts[2]
        if ($value -is [array]) {
            $target[$field] = $value
        } elseif ($target[$field] -is [array]) {
            $original = $target[$field]
            $shift = [decimal]$value - [decimal]$original[8]
            $target[$field] = @(for ($i = 0; $i -lt 9; $i++) {
                $changed = [decimal]$original[$i] + $shift * [decimal]($i + 1) / [decimal]9
                if ($field -in @('Systems','AccessUnits','SoftwareUnits')) {
                    [math]::Round([math]::Max([decimal]0, $changed), 0)
                } else {
                    [math]::Max([decimal]0, $changed)
                }
            })
        } else {
            $target[$field] = [decimal]$value
        }
    } else {
        $target = Get-Variable -Name $parts[0] -ValueOnly
        $target[$parts[1]] = [decimal]$value
    }
}
if ($revisedUAccessPrice -gt 0) {
    $target = $scenarios.U
    $priceGap = $revisedUAccessPrice - $target.AccessPrice[8]
    for ($i = 0; $i -lt $accessRepricingFractions.Count; $i++) {
        $oldPrice = [decimal]$target.AccessPrice[$i]
        $costPerEquivalent = $oldPrice * (1 - [decimal]$target.AccessMargin[$i])
        $newPrice = $oldPrice + $priceGap * $accessRepricingFractions[$i]
        if ($newPrice -le 0) {
            throw 'Access price must be positive.'
        }
        $target.AccessPrice[$i] = $newPrice
        $target.AccessMargin[$i] = 1 - $costPerEquivalent / $newPrice
        if ($PrintRepricing -and $accessRepricingFractions[$i] -gt 0) {
            '{0} | {1:0.00} | {2:0.00} | {3:0.0000} | {4:0.00%} | {5:0.00%}' -f ($i + 2),$oldPrice,$newPrice,$costPerEquivalent,($costPerEquivalent / $oldPrice * -1 + 1),$target.AccessMargin[$i]
        }
    }
}
'@ + "`r`n" + $beforeCheck)
$source = $source.Replace('$unfloored = ($explicitPV + $terminalPV + $excessCash + $taxAsset)', '$taxAsset *= $finiteTaxAssetFraction' + "`r`n    " + '$unfloored = ($explicitPV + $terminalPV + $excessCash + $taxAsset)')
$source = $source.Replace('$oneMonthOfQuarter = [decimal]1 / [decimal]3', @'
if ($annualRevenueOverride -gt 0) {
    $quarter4Revenue = $annualRevenueOverride - $firstNineMonthsRevenue
}
$oneMonthOfQuarter = [decimal]1 / [decimal]3
'@)

$screenSource = $source.Substring(0, $source.IndexOf('function Format-Line'))
$screenSource = $screenSource.Replace("Write-Output 'Decimal control: 100 discounted at 25% for two periods is 64.'", '')
$screenSource += @'

$valueByOutcome = [ordered]@{}
$weighted = [decimal]0
foreach ($id in $scenarios.Keys) {
    $v = Get-Valuation -Id $id -DiscountRate $rate -DebtShare $leverage
    $valueByOutcome[$id] = $v.Floored
    $weighted += $v.Floored * $scenarios[$id].Probability
}
$failurePool = $failure.Cash + $failure.OtherProceeds - $failure.FinancingClaims - $failure.OperatingClaimsAndCosts
$failureDiscount = [decimal]1
foreach ($i in 1..([int]$failure.Year)) {
    $failureDiscount *= [decimal]1 + $rate
}
$valueByOutcome.F = [math]::Max([decimal]0, ($failurePool / $failureDiscount / $shares))
$weighted += $valueByOutcome.F * $failure.Probability
[pscustomobject]@{ Weighted = $weighted; ByOutcome = $valueByOutcome }
'@

function Invoke-ScreenRun {
    param([hashtable]$Overrides)
    $PrintRepricing = $false
    & ([scriptblock]::Create($screenSource))
}

if ($Mode -eq 'Screen') {
    $base = Invoke-ScreenRun @{}
    $expected = [decimal]2.5284522711559437505709108934
    if ([math]::Abs($base.Weighted - $expected) -gt [decimal]0.00000001) {
        throw "Base failed to reproduce 03-model-dcf.ps1: $($base.Weighted)"
    }
    Write-Output "Base weighted value $($base.Weighted)."
    $rows = foreach ($row in $ranges) {
        $lo = Invoke-ScreenRun @{$row[1] = $row[2]}
        $hi = Invoke-ScreenRun @{$row[1] = $row[3]}
        [pscustomobject]@{
            Assumption = $row[0]; Input = $row[1]; Low = ($row[2] -join ','); High = ($row[3] -join ',')
            ValueLow = $lo.Weighted; ValueHigh = $hi.Weighted
            Spread = [math]::Abs($hi.Weighted - $lo.Weighted); Anchor = $row[4]
        }
    }
    $rows | Sort-Object Spread -Descending | ForEach-Object {
        '{0} | {1} -> {2} | {3:0.000} / {4:0.000} | {5:0.000} | {6}' -f $_.Assumption,$_.Low,$_.High,$_.ValueLow,$_.ValueHigh,$_.Spread,$_.Anchor
    }
} else {
    $base = Invoke-ScreenRun @{}
    $revised = Invoke-ScreenRun $decision
    Write-Output ('Weighted base {0:0.000000}; revised {1:0.000000}; change {2:0.000000}.' -f $base.Weighted,$revised.Weighted,($revised.Weighted - $base.Weighted))
    Write-Output ('AWS tariff midpoint USD/hour {0}; normalization hours {1}; annual at midpoint USDm {2}; revised price USDm {3}.' -f $blendedHourlyTariff,$illustrativeReservedHours,$suggestedAnnualPrice,$revisedPrice)
    Write-Output ('IBM entry annual Flex and Premium USD {0} and {1}; D-Wave Q3 gross margin {2:0.00%}; CoreWeave FY25 headline gross margin {3:0.00%}.' -f ($ibmFlexMinimumMinutes * $ibmFlexMinuteTariff),($ibmPremiumMinimumMinutes * $ibmPremiumMinuteTariff),($dWaveThirdQuarterGrossProfit / $dWaveThirdQuarterRevenue),(1 - $coreWeaveCostOfRevenue / $coreWeaveAnnualRevenue))
    Write-Output 'Period | Old price | New price | Direct cost per equivalent | Old access margin | New access margin'
    $PrintRepricing = $true
    $overrides = $decision
    & ([scriptblock]::Create($source)) -Compact:($Mode -eq 'Summary')
}
