param([string]$ModelResults = (Join-Path $PSScriptRoot '05-compare-attempt-1\going-concern.csv'))

$ErrorActionPreference = 'Stop'
# MarketScreener Projected Income Statement, December fiscal years, snapshot read
# November 30, 2026. USD millions except the annual published EPS.
$annualSales = [decimal[]](7556,8468)
$annualIncome = [decimal[]](210.2,587)
$annualEBIT = [decimal[]](237.7,692.7)
$annualPretax = [decimal[]](242.8,659.5)
$annualPublishedEPS = [decimal[]](0.3956,1.165)
$q4Sales = [decimal[]](2040,2420,0)
$q4Income = [decimal[]](53.21,352.3,0)
$q4EBIT = [decimal[]](71.28,354.6,0)
$q4Pretax = [decimal[]](66.85,377.6,0)
$q1ToQ3Sales2028 = [decimal[]](2007,1873,1931)
$q1ToQ3Income2028 = [decimal[]](127.7,130.9,3.312)
$q1ToQ3EBIT2028 = [decimal[]](159.6,169.5,23.97)
$q1ToQ3Pretax2028 = [decimal[]](131.1,54.41,-72.25)
$decemberPart = [decimal]0.40
$shares = [decimal]536.420
$weights = @{ A=[decimal]0.15; B=[decimal]0.25; C=[decimal]0.45; D=[decimal]0.10; E=[decimal]0.05 }

if (([decimal]105 / (1 + [decimal]0.05)) -ne 100) { throw 'Known PV failed.' }
$q4Sales[2] = $annualSales[1]
$q4Income[2] = $annualIncome[1]
$q4EBIT[2] = $annualEBIT[1]
$q4Pretax[2] = $annualPretax[1]
foreach ($sales in $q1ToQ3Sales2028) { $q4Sales[2] -= $sales }
foreach ($income in $q1ToQ3Income2028) { $q4Income[2] -= $income }
foreach ($ebit in $q1ToQ3EBIT2028) { $q4EBIT[2] -= $ebit }
foreach ($pretax in $q1ToQ3Pretax2028) { $q4Pretax[2] -= $pretax }
$modeled = @(Import-Csv -LiteralPath $ModelResults)

for ($i = 0; $i -lt 2; $i++) {
    $period = $i + 1
    $consensusSales = $annualSales[$i] + $decemberPart * ($q4Sales[$i] - $q4Sales[$i+1])
    $consensusIncome = $annualIncome[$i] + $decemberPart * ($q4Income[$i] - $q4Income[$i+1])
    $consensusEBIT = $annualEBIT[$i] + $decemberPart * ($q4EBIT[$i] - $q4EBIT[$i+1])
    $consensusPretax = $annualPretax[$i] + $decemberPart * ($q4Pretax[$i] - $q4Pretax[$i+1])
    $c = $modeled | Where-Object { $_.ID -eq 'C' -and [int]$_.Period -eq $period }
    $weightedSales = [decimal]0; $weightedIncome = [decimal]0
    foreach ($line in $modeled | Where-Object { [int]$_.Period -eq $period }) {
        # E has a residual recovery calculation, and contributes zero operating earnings to this diagnostic.
        $weightedSales += $weights[$line.ID] * [decimal]$line.Sales
        $weightedIncome += $weights[$line.ID] * [decimal]$line.NetIncome
    }
    $gap = $consensusIncome - [decimal]$c.NetIncome
    $scale = ($consensusSales - [decimal]$c.Sales) * [decimal]$c.NetIncome / [decimal]$c.Sales
    [pscustomobject]@{
        Period = $period; FiscalSales = $annualSales[$i]; FiscalNetIncome = $annualIncome[$i]
        FiscalPublishedEPS = $annualPublishedEPS[$i]; OldQ4Sales = $q4Sales[$i]; NextQ4Sales = $q4Sales[$i+1]
        OldQ4NI = $q4Income[$i]; NextQ4NI = $q4Income[$i+1]
        ConsensusSales = $consensusSales; ConsensusNI = $consensusIncome; ConsensusEPS = $consensusIncome/$shares
        WeightedSales = $weightedSales; WeightedNI = $weightedIncome; WeightedEPS = $weightedIncome/$shares
        SurvivingOnlySales = $weightedSales / (1 - $weights.E); SurvivingOnlyNI = $weightedIncome / (1 - $weights.E)
        LicensedSales = [decimal]$c.Sales; LicensedNI = [decimal]$c.NetIncome; LicensedEPS = [decimal]$c.NetIncome/$shares
        ConsensusLessLicensed = $gap; Scale = $scale; UnallocatedBasisAndMargin = $gap - $scale
        ConsensusEBIT = $consensusEBIT; ConsensusPretax = $consensusPretax; LicensedEBIT = [decimal]$c.EBIT
        ImpliedDifferenceBelowEBIT = ($consensusIncome-$consensusEBIT) - ([decimal]$c.NetIncome-[decimal]$c.EBIT)
        EqualMonthlySales = $annualSales[$i] + ($q4Sales[$i] - $q4Sales[$i+1])/3
        EqualMonthlyNI = $annualIncome[$i] + ($q4Income[$i] - $q4Income[$i+1])/3
    } | Format-List
}
