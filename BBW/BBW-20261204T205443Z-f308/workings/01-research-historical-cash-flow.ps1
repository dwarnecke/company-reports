$ErrorActionPreference = 'Stop'
# Cash-flow working-capital inputs in USD thousands, as signed in each filing.
$historicalWC = @(
    @{ Year = 2007; Lines = @(1738,350,-3445,-1025,9744) }
    @{ Year = 2008; Lines = @(-3795,-1639,-3980,-4330,-3844) }
    @{ Year = 2009; Lines = @(6628,1885,-3852,-4923,-6118) }
    @{ Year = 2019; Lines = @(5053,-805,5839,-2439,-1369,-615) }
    @{ Year = 2020; Lines = @(6785,2747,-2063,4028,-1209,-471) }
    @{ Year = 2021; Lines = @(-25126,-3233,-2579,9561,1917,1371) }
    @{ Year = 2022; Lines = @(357,-3045,-6067,-335,-1485,2895) }
)
foreach ($period in $historicalWC) {
    $workingCapitalInvestment = [decimal]0
    foreach ($line in $period.Lines) { $workingCapitalInvestment -= [decimal]$line }
    'FY{0} working capital investment $000: {1}' -f $period.Year, $workingCapitalInvestment
}
