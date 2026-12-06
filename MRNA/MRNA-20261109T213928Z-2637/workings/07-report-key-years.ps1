$ErrorActionPreference = 'Stop'

# Inputs copied from the final corrected schedules. USD billions.
[decimal]$r = 0.0929
$outcomes = @(
    [pscustomobject]@{ Name='Broad oncology'; Revenue=@([decimal]3.250,[decimal]8.430,[decimal]14.470,[decimal]14.904); OwnerCash=@([decimal]-1.454,[decimal]0.944,[decimal]2.550,[decimal]2.657); TerminalPv=[decimal]17.372877; Probability=[decimal]0.30; Value=[decimal]60.549412 },
    [pscustomobject]@{ Name='Melanoma franchise'; Revenue=@([decimal]3.100,[decimal]5.830,[decimal]6.440,[decimal]6.633); OwnerCash=@([decimal]-1.456,[decimal]0.576,[decimal]0.677,[decimal]0.585); TerminalPv=[decimal]3.822594; Probability=[decimal]0.36; Value=[decimal]19.369324 },
    [pscustomobject]@{ Name='Alternative therapy'; Revenue=@([decimal]2.950,[decimal]5.330,[decimal]7.920,[decimal]8.158); OwnerCash=@([decimal]-1.682,[decimal]0.067,[decimal]1.078,[decimal]0.921); TerminalPv=[decimal]6.025048; Probability=[decimal]0.06; Value=[decimal]21.083589 },
    [pscustomobject]@{ Name='Seasonal self-funding'; Revenue=@([decimal]3.000,[decimal]3.950,[decimal]4.650,[decimal]4.790); OwnerCash=@([decimal]-1.469,[decimal]0.173,[decimal]0.449,[decimal]0.389); TerminalPv=[decimal]2.545775; Probability=[decimal]0.13; Value=[decimal]12.312692 },
    [pscustomobject]@{ Name='Controlled runoff'; Revenue=@([decimal]2.680,[decimal]2.140,[decimal]1.800,[decimal]1.764); OwnerCash=@([decimal]-1.633,[decimal]-0.198,[decimal]-0.004,[decimal]0.003); TerminalPv=[decimal]0.011767; Probability=[decimal]0.12; Value=[decimal]1.723389 },
    [pscustomobject]@{ Name='Financial distress'; Revenue=@([decimal]2.650,$null,$null,$null); OwnerCash=@([decimal]-2.035,$null,$null,$null); TerminalPv=[decimal]0; Probability=[decimal]0.03; Value=[decimal]0.013915 }
)

# Decimal arithmetic smoke test.
[decimal]$test = [decimal]1.1 * [decimal]1.1
if ($test -ne [decimal]1.21) { throw "Decimal test failed: $test" }
"Decimal test: $test"

$discountFactors = @{}
[decimal]$factor = 1
1..10 | ForEach-Object {
    $factor = $factor * (1 + $r)
    $discountFactors[$_] = $factor
}

foreach ($outcome in $outcomes) {
    "`n$($outcome.Name)"
    $periods = @(1,5,10)
    for ($i = 0; $i -lt 3; $i++) {
        $revenue = $outcome.Revenue[$i]
        $cash = $outcome.OwnerCash[$i]
        if ($null -eq $revenue -or $null -eq $cash) {
            "P$($periods[$i]): n/a"
        } else {
            [decimal]$margin = $cash / $revenue
            [decimal]$pv = $cash / $discountFactors[$periods[$i]]
            "P$($periods[$i]): revenue=$revenue owner_cash=$cash margin=$margin pv=$pv"
        }
    }
    if ($null -ne $outcome.Revenue[3]) {
        [decimal]$terminalMargin = $outcome.OwnerCash[3] / $outcome.Revenue[3]
        "Terminal: revenue=$($outcome.Revenue[3]) owner_cash=$($outcome.OwnerCash[3]) margin=$terminalMargin pv_terminal_value=$($outcome.TerminalPv)"
    } else {
        "Terminal: n/a"
    }
}

[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
}
"`nWeighted value from displayed full-precision inputs: $weightedValue"

[decimal]$runoffReinvestmentRate = [decimal]-0.02 / $r
 [decimal]$growthReinvestmentRate = [decimal]0.03 / $r
"Growth-outcome terminal reinvestment rate g/RONIC: $growthReinvestmentRate"
"Controlled-runoff terminal reinvestment rate g/RONIC: $runoffReinvestmentRate"

# Worked melanoma terminal and equity bridge.
[decimal]$melanomaTerminalOwnerCash = [decimal]0.585
[decimal]$melanomaTv10 = $melanomaTerminalOwnerCash / ($r - [decimal]0.03)
[decimal]$melanomaPvTv = $melanomaTv10 / $discountFactors[10]
"Melanoma TV at P10 from rounded terminal cash: $melanomaTv10"
"Melanoma PV terminal from rounded terminal cash: $melanomaPvTv"

[decimal]$melanomaPvExplicitExact = [decimal]-1.496495
[decimal]$melanomaPvTerminalExact = [decimal]3.822594
[decimal]$excessAssets = [decimal]5.976
[decimal]$shares = [decimal]428.620975
[decimal]$melanomaEquity = $melanomaPvExplicitExact + $melanomaPvTerminalExact + $excessAssets
[decimal]$melanomaPerShare = $melanomaEquity * 1000 / $shares
"Melanoma equity bridge from displayed six-decimal inputs: $melanomaEquity"
"Melanoma per share from displayed six-decimal inputs: $melanomaPerShare"
