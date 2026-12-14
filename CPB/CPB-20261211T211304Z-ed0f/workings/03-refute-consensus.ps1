[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# S&P Global via Simply Wall St, December 10. Revenues rounded by publisher.
$annualSales=@([decimal]9500,[decimal]9500,[decimal]9600)
$annualCommon=@([decimal]'504.2',[decimal]'563.7',[decimal]'585.4')
$shares=[decimal]'305.971614'
# Campbell Q1 2027 actual and FY26 seasonality. Use the adjusted FY26 profile for
# the distribution of forecast earnings because GAAP FY26 had a fourth-quarter loss.
$actualSales=[decimal]2643
$actualBasicCommon=[decimal]93
$actualAdjustedCommon=[decimal]138
$salesHistory=@([decimal]2677,[decimal]2564,[decimal]9744)
$adjustedHistory=@([decimal]230,[decimal]152,[decimal]652)
$phases=@(([decimal]40/91),([decimal]41/91),([decimal]43/91))
$files=@{}
foreach ($id in @('A','B','C')) {
    $files[$id]=Import-Csv -LiteralPath (Join-Path $PSScriptRoot ('03-refute-'+$id+'-schedule.csv'))
}
$prob=@{ A=[decimal]'.55'; B=[decimal]'.20'; C=[decimal]'.20' }
$covered=$prob.A+$prob.B+$prob.C
$observations=[System.Collections.Generic.List[object]]::new()
for ($i=0;$i -le 1;$i++) {
    $leftRevenue=$annualSales[$i]*($salesHistory[0]+$phases[$i]*$salesHistory[1])/$salesHistory[2]
    $leftCommon=$annualCommon[$i]*($adjustedHistory[0]+$phases[$i]*$adjustedHistory[1])/$adjustedHistory[2]
    if ($i -eq 0) {
        $leftRevenue=$actualSales+$annualSales[0]*$phases[0]*$salesHistory[1]/$salesHistory[2]
        $leftCommon=$actualBasicCommon+$annualCommon[0]*$phases[0]*$adjustedHistory[1]/$adjustedHistory[2]
    }
    $rightRevenue=$annualSales[$i+1]*($salesHistory[0]+$phases[$i+1]*$salesHistory[1])/$salesHistory[2]
    $rightCommon=$annualCommon[$i+1]*($adjustedHistory[0]+$phases[$i+1]*$adjustedHistory[1])/$adjustedHistory[2]
    $revenue=$annualSales[$i]-$leftRevenue+$rightRevenue
    $common=$annualCommon[$i]-$leftCommon+$rightCommon
    $adjAnchor=$common
    if ($i -eq 0) { $adjAnchor-=$actualAdjustedCommon-$actualBasicCommon }
    $a=$files['A'][$i]
    $weightedSales=[decimal]0
    $weightedIncome=[decimal]0
    foreach ($id in @('A','B','C')) {
        $weightedSales+=$prob[$id]*[decimal]$files[$id][$i].Sales
        $weightedIncome+=$prob[$id]*[decimal]$files[$id][$i].NI
    }
    $scale=($revenue-[decimal]$a.Sales)*([decimal]$a.NI/[decimal]$a.Sales)
    $gap=$common-[decimal]$a.NI
    $adjGap=$adjAnchor-[decimal]$a.NI
    $observations.Add([pscustomobject]@{
        P=$i+1
        ConsensusSales=$revenue; ConsensusCommon=$common; ConsensusEPS=$common/$shares
        AdjustedQ1AnchorIncome=$adjAnchor; AdjustedQ1AnchorEPS=$adjAnchor/$shares
        ModalSales=[decimal]$a.Sales; ModalIncome=[decimal]$a.NI; ModalEPS=[decimal]$a.NI/$shares
        WeightedContributionRevenue=$weightedSales; WeightedContributionIncome=$weightedIncome
        ConditionalSales=$weightedSales/$covered; ConditionalIncome=$weightedIncome/$covered
        ConditionalEPS=$weightedIncome/$covered/$shares
        Gap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$gap-$scale
        AdjustedAnchorGap=$adjGap; AdjustedUnallocated=$adjGap-$scale
    })
}
$observations | Format-List

