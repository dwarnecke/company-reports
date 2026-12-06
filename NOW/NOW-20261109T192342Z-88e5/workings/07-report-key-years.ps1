$ErrorActionPreference = 'Stop'

# Report-only formatting checks from the reviewed schedules.
# Inputs are USD millions and are copied from the final review.
function D([string]$x) { [decimal]$x }

$outcomes = @(
    [pscustomobject]@{ Name='AI Orchestrator'; Revenue=@((D '18805.755'),(D '35284.805'),(D '54093.134'),(D '55715.928')); Owner=@((D '2566.291'),(D '6942.616'),(D '12036.109'),(D '12272.975')); PV=@((D '2353.100'),(D '4499.826'),(D '5056.281'),(D '85078.986')); G=D '0.03'; Reinvestment=D '987.200'; TerminalOM=D '0.305'; RONIC=D '0.37602740' }
    [pscustomobject]@{ Name='Workflow Compounder'; Revenue=@((D '17998.107'),(D '27758.374'),(D '38839.769'),(D '40004.962')); Owner=@((D '2265.246'),(D '4701.967'),(D '7034.388'),(D '7158.145')); PV=@((D '2077.064'),(D '3047.559'),(D '2955.094'),(D '49621.849')); G=D '0.03'; Reinvestment=D '708.826'; TerminalOM=D '0.252'; RONIC=D '0.31068493' }
    [pscustomobject]@{ Name='Acquisition Overreach'; Revenue=@((D '17417.226'),(D '24062.534'),(D '31083.149'),(D '31860.228')); Owner=@((D '1760.130'),(D '2163.943'),(D '4081.502'),(D '4135.608')); PV=@((D '1613.910'),(D '1402.550'),(D '1714.609'),(D '26483.817')); G=D '0.025'; Reinvestment=D '466.247'; TerminalOM=D '0.185'; RONIC=D '0.23125' }
    [pscustomobject]@{ Name='Platform Displacement'; Revenue=@((D '16277.250'),(D '17238.350'),(D '17047.661'),(D '17218.137')); Owner=@((D '1341.779'),(D '0.470'),(D '460.664'),(D '465.068')); PV=@((D '1230.313'),(D '0.305'),(D '193.521'),(D '2423.964')); G=D '0.01'; Reinvestment=D '51.995'; TerminalOM=D '0.045'; RONIC=D '0.11065574' }
)

foreach ($o in $outcomes) {
    $margins = for ($i = 0; $i -lt 4; $i++) { $o.Owner[$i] / $o.Revenue[$i] }
    $terminalNopat = $o.Revenue[3] * $o.TerminalOM * (D '0.75')
    $reinvestmentRate = $o.Reinvestment / $terminalNopat
    [pscustomobject]@{
        Outcome = $o.Name
        P1Margin = $margins[0]
        P5Margin = $margins[1]
        P10Margin = $margins[2]
        TerminalMargin = $margins[3]
        ReinvestmentRate = $reinvestmentRate
        ReturnOnNewCapital = $o.RONIC
    }
}

$probability = (D '0.29') + (D '0.40') + (D '0.17') + (D '0.13') + (D '0.01')
$weightedDisplayed = (D '0.29')*(D '129.13') + (D '0.40')*(D '81.57') + (D '0.17')*(D '46.82') + (D '0.13')*(D '12.32') + (D '0.01')*(D '0.00')
"Probability=$probability; weighted displayed=$weightedDisplayed; rounded=$([math]::Round($weightedDisplayed,2))"

$o1TerminalValueAtP10 = (D '12272.975') / ((D '0.0906') - (D '0.03'))
$o1TerminalPv = $o1TerminalValueAtP10 / (D '2.38042736')
$o1P5Pv = (D '6942.616') / (D '1.54286336')
"O1 terminal at P10=$o1TerminalValueAtP10; terminal PV=$o1TerminalPv; P5 PV=$o1P5Pv"
