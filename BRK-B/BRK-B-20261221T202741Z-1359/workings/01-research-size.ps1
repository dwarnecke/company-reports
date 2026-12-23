$ErrorActionPreference = 'Stop'

# Model-independent normalized sizing anchor from 01-research-financials.ps1, rounded.
$base = 370.0
$fy23 = 348.718
$fy25 = 348.183

# Judgment: USD billions of controlled operating revenue, excluding portfolio income.
$scenarios = @(
    @('A',0.35,430,510), @('B',0.20,465,585), @('C',0.10,435,520),
    @('D',0.10,425,500), @('E',0.10,425,500), @('F',0.08,420,495),
    @('G',0.06,440,515), @('H',0.01,$null,$null)
)

# Market source anchors are FY25 or the latest available comparable annual data.
$usAuto = 371.042 # NAIC 2025 P&C Market Share, Total Private Passenger Auto.
$brkAuto = 42.905
$usExistingHomesM = 4.060 # NAR annual 2025 series.
$usNewHomesM = 0.678 # Census/HUD October 2026 New Residential Sales, 2025 annual.
$brkHomeClosingsM = 0.023 # Berkshire and Taylor Morrison closing release, 2025 comparable.
$usElectricityTwh = 4295.315 # EIA 2025, all end use, including direct and solar direct use.
$bheRetailGwh9m = @(46764,26566,20423,9377) # BHE 2026 10-Q, operating statistics for four US utilities.
$fractionOfYear = .75 # Simple annualization, judgment, before seasonality adjustments.
$usTrucking = 936.4 # ATA 2026 Trends, 2025 revenue.
$usRail = 80.8 # BTS 2023 Class I operating revenue working proxy.
$bnsfRail = 23.350 # Berkshire 2025 rail-only revenue.
$cededReinsuranceProxy = 347.087 # Griffith Foundation NAIC reinsurance panel, top 40 gross premium benchmark.
$brkReinsuranceProxy = 26.906
$p10Auto = 550.0
$p10HomesM = 5.4
$p10ElectricityTwh = 5700.0
$p10Freight = 1400.0
$p10AutoBerkshire = 61.0
$p10HomeUnitsGoodM = .040
$p10HomeUnitsBadM = .028
$p10BheTwhGood = 175.0
$p10BheTwhBad = 130.0
$p10BnsfRail = 26.0
$p10CededReinsuranceProxy = 480.0
$p10BrkReinsuranceProxy = 22.0

function Get-Cagr($start,$end,$years) { 100*([math]::Pow($end/$start,1.0/$years)-1) }
$probability = [decimal]0
$result = foreach ($scenario in $scenarios) {
    $probability += [decimal]$scenario[1]
    if ($null -ne $scenario[2]) {
        [pscustomobject]@{ID=$scenario[0]; Probability=$scenario[1]; Y5=$scenario[2]; Y10=$scenario[3]; CAGR0to5=(Get-Cagr $base $scenario[2] 5); CAGR5to10=(Get-Cagr $scenario[2] $scenario[3] 5); CAGR0to10=(Get-Cagr $base $scenario[3] 10)}
    }
}
if ($probability -ne 1) { throw 'Probabilities do not sum to one.' }
$result | Format-Table -AutoSize
$homes = $usExistingHomesM+$usNewHomesM
$freight = $usTrucking+$usRail
$bheTwh = ($bheRetailGwh9m | Measure-Object -Sum).Sum/1000/$fractionOfYear
[pscustomobject]@{
    Probability=$probability; HistoricalFY23to25CAGR=(Get-Cagr $fy23 $fy25 2)
    AutoMarket=$usAuto; BerkshireAutoShare=100*$brkAuto/$usAuto; TerminalAutoShare=100*$p10AutoBerkshire/$p10Auto; AutoMarketCAGR=(Get-Cagr $usAuto $p10Auto 10)
    HousingMarketMillion=$homes; BerkshireHomeShare=100*$brkHomeClosingsM/$homes; TerminalHomeShareGood=100*$p10HomeUnitsGoodM/$p10HomesM; TerminalHomeShareBad=100*$p10HomeUnitsBadM/$p10HomesM; HomeMarketCAGR=(Get-Cagr $homes $p10HomesM 10)
    ElectricMarketTwh=$usElectricityTwh; BheAnnualizedTwh=$bheTwh; BheElectricShare=100*$bheTwh/$usElectricityTwh; TerminalElectricShareGood=100*$p10BheTwhGood/$p10ElectricityTwh; TerminalElectricShareBad=100*$p10BheTwhBad/$p10ElectricityTwh; ElectricityMarketCAGR=(Get-Cagr $usElectricityTwh $p10ElectricityTwh 10)
    FreightMarket=$freight; BnsfShare=100*$bnsfRail/$freight; TerminalFreightShare=100*$p10BnsfRail/$p10Freight; FreightMarketCAGR=(Get-Cagr $freight $p10Freight 10)
    ReinsuranceMarket=$cededReinsuranceProxy; BerkshireReinsuranceShare=100*$brkReinsuranceProxy/$cededReinsuranceProxy
    TerminalReinsuranceShare=100*$p10BrkReinsuranceProxy/$p10CededReinsuranceProxy; ReinsuranceMarketCAGR=(Get-Cagr $cededReinsuranceProxy $p10CededReinsuranceProxy 10)
} | Format-List
