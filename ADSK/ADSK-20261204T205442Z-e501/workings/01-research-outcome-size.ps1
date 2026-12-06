$ErrorActionPreference = 'Stop'
# Judgmental size inputs. Revenue in nominal USD billions. Counts in millions.
$USeAndA2035 = [decimal]2.8725
$USConstructionManagers2035 = [decimal]0.6643
$BuiltEnvironmentShareOfEngineering = [decimal]0.65
$USShareOfGlobalRelevantRoles = [decimal]0.17
$Cases = @(
    [pscustomobject]@{ ID = 'A'; Probability = [decimal]0.59; AEC5BeforeSlowdown = [decimal]7.4; AEC5Slowdown = [decimal]0.4; Other5 = [decimal]4.5; AEC10 = [decimal]9.5; Other10 = [decimal]6.0; RealizedYield = [decimal]1450 }
    [pscustomobject]@{ ID = 'B'; Probability = [decimal]0.25; AEC5BeforeSlowdown = [decimal]9.5; AEC5Slowdown = [decimal]0.5; Other5 = [decimal]5.0; AEC10 = [decimal]15.0; Other10 = [decimal]7.0; RealizedYield = [decimal]1700 }
    [pscustomobject]@{ ID = 'C'; Probability = [decimal]0.15; AEC5BeforeSlowdown = [decimal]5.3; AEC5Slowdown = [decimal]0.3; Other5 = [decimal]3.8; AEC10 = [decimal]5.1; Other10 = [decimal]4.4; RealizedYield = [decimal]1200 }
)
$DefaultProbability = [decimal]0.01
$Probability = $DefaultProbability
$Market = ($USeAndA2035 * $BuiltEnvironmentShareOfEngineering + $USConstructionManagers2035) / $USShareOfGlobalRelevantRoles
$RoundedMarket = [decimal]::Round($Market, 0)
'| ID | Probability | P5 revenue | P10 revenue | P10 AEC revenue | P10 user-equivalents (millions) | P10 market share proxy |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($Case in $Cases) {
    $Probability += $Case.Probability
    $Captured = $Case.AEC10 * 1000 / $Case.RealizedYield
    $Share = [decimal]::Round(100 * $Captured / $RoundedMarket, 0)
    "| $($Case.ID) | $($Case.Probability) | $($Case.AEC5BeforeSlowdown - $Case.AEC5Slowdown + $Case.Other5) | $($Case.AEC10 + $Case.Other10) | $($Case.AEC10) | $([decimal]::Round($Captured, 2)) | $Share% |"
}
"| D | $DefaultProbability | n/a | n/a | n/a | n/a | n/a |"
if ($Probability -ne 1) { throw "Probabilities sum to $Probability" }
"Probability total $Probability"
"Unrounded P10 addressable roles (millions): $Market"

