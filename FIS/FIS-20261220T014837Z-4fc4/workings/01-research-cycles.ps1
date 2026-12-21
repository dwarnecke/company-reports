# FIS GAAP as originally reported or as recast by the indicated contemporary filing.
# Figures in USD millions. Use each cycle's comparison basis consistently where possible.
$FIS2007To2010 = @(
    @{ Year = 2007; Revenue = 2892.9; Operating = 261.6 }
    @{ Year = 2008; Revenue = 3427.7; Operating = 323.8 }
    @{ Year = 2009; Revenue = 3769.5; Operating = 277.9 }
    @{ Year = 2010; Revenue = 5145.6; Operating = 783.0 }
)
$FIS2019To2021 = @(
    @{ Year = 2019; Revenue = 10333; Operating = 969 }
    @{ Year = 2020; Revenue = 12552; Operating = 552 }
    @{ Year = 2021; Revenue = 13877; Operating = 1055 }
)
$TSYS2008To2009 = @(
    @{ Year = 2008; Revenue = 1721.646; Operating = 368.675 }
    @{ Year = 2009; Revenue = 1688.062; Operating = 342.033 }
)
$CardVolumes2019To2020 = @(127.4, 124.4)
$CreditVolumes2006To2009 = @(21.7, 21.6)
$CreditValue2006To2009 = @(2.12, 1.92)

function Show-Period($Label, $Series, $Peak, $Trough) {
    $Margins = @($Series | ForEach-Object { $_.Operating / $_.Revenue })
    $Average = ($Margins | Measure-Object -Average).Average
    '{0}: simple average {1:P2}, peak-to-trough margin loss {2:N2} pp.' -f $Label,$Average,(100*($Margins[$Peak]-$Margins[$Trough]))
    foreach ($Year in $Series) {
        '{0}: revenue {1:N1}, operating income {2:N1}, margin {3:P2}' -f $Year.Year,$Year.Revenue,$Year.Operating,($Year.Operating/$Year.Revenue)
    }
}

Show-Period 'FIS credit crisis' $FIS2007To2010 1 2
Show-Period 'FIS pandemic' $FIS2019To2021 0 1
Show-Period 'TSYS credit crisis' $TSYS2008To2009 0 1
'National card count change, 2019-20 {0:P2}. Credit count and dollar-value change, 2006-09 {1:P2} and {2:P2}.' -f ($CardVolumes2019To2020[1]/$CardVolumes2019To2020[0]-1),($CreditVolumes2006To2009[1]/$CreditVolumes2006To2009[0]-1),($CreditValue2006To2009[1]/$CreditValue2006To2009[0]-1)
