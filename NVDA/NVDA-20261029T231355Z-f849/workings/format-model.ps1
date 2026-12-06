. .\model-calcs.ps1 | Out-Null

function N0($x) { return ('{0:N0}' -f [decimal]$x) }
function N1($x) { return ('{0:N1}' -f [decimal]$x) }
function P1($x) { return ('{0:P1}' -f [decimal]$x) }
function P2($x) { return ('{0:P2}' -f [decimal]$x) }

foreach ($o in $outcomes) {
    $c=$results[$o.Id]
    Write-Output ("## {0} {1}" -f $o.Id,$o.Name)
    Write-Output '| P/end | Compute | Graphics | Revenue | Growth | GP | R&D | SG&A | Special | OI | Interest | Tax | NI | SBC in opex |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for($i=0;$i -lt 10;$i++) {
        Write-Output ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} |" -f $periods[$i],$dates[$i],(N0 $c.Compute[$i]),(N0 $c.Graphics[$i]),(N0 $c.Revenue[$i]),(P1 $c.Growth[$i]),(N0 $c.GrossProfit[$i]),(N0 $c.Research[$i]),(N0 $c.Sga[$i]),(N0 $c.Charge[$i]),(N0 $c.OperatingIncome[$i]),(N0 $c.Interest[$i]),(N0 $c.Tax[$i]),(N0 $c.NetIncome[$i]),(N0 $c.Sbc[$i]))
    }
    Write-Output ''
    Write-Output '| P/end | NI | +D&A | -Capex | -WC investment | -Other reinvestment | Owner cash | Margin | DF | PV |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for($i=0;$i -lt 10;$i++) {
        Write-Output ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} |" -f $periods[$i],$dates[$i],(N0 $c.NetIncome[$i]),(N0 $c.Da[$i]),(N0 $c.Capex[$i]),(N0 $c.NwcInvestment[$i]),(N0 $c.OtherReinvestment[$i]),(N0 $c.OwnerCash[$i]),(P1 $c.OwnerMargin[$i]),(N1 $c.DiscountFactor[$i]),(N0 $c.PvOwnerCash[$i]))
    }
    Write-Output ''
    Write-Output '| P/end | Min cash | OCA | OCL | NWC | PPE | Fixed op assets | Growth assets | Total op assets | Other op liab. | Debt | Common equity | Check |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for($i=0;$i -lt 10;$i++) {
        Write-Output ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} |" -f $periods[$i],$dates[$i],(N0 $minimumCash),(N0 $c.OperatingCurrentAssets[$i]),(N0 $c.OperatingCurrentLiabilities[$i]),(N0 $c.Nwc[$i]),(N0 $c.Ppe[$i]),(N0 $fixedOperatingAssets),(N0 $c.GrowthAssets[$i]),(N0 $c.TotalOperatingAssets[$i]),(N0 $otherOperatingLiabilities),(N0 $debt),(N0 $c.Equity[$i]),(N0 $c.BalanceCheck[$i]))
    }
    Write-Output ''
    Write-Output ("VALUATION {0}: PV explicit={1}; PV terminal={2}; excess={3}; equity={4}; per-share={5}; r-100bp={6}; r+100bp={7}; P5-ratio terminal sensitivity={8}; terminal share={9}; terminal reinvestment rate={10}; implied RONIC={11}; balance-sheet RONIC={12}" -f $o.Id,(N0 $c.SumPv),(N0 $c.PvTerminal),(N0 $excess),(N0 $c.EquityValue),(N1 $c.PerShare),(N1 $c.PerShareLowRate),(N1 $c.PerShareHighRate),(N1 $c.PreFadePerShare),(P1 $c.TerminalShare),(P1 $c.TerminalReinvestmentRate),(P1 $c.ImpliedRonic),(P1 $c.BalanceSheetRonic))
    Write-Output ("TERMINAL {0}: revenue={1}; NI={2}; D&A={3}; capex={4}; WC investment={5}; other reinvestment={6}; owner cash={7}; TV={8}; total reinvestment={9}" -f $o.Id,(N0 $c.Rev11),(N0 $c.Ni11),(N0 $c.Da11),(N0 $c.Capex11),(N0 $c.Wc11),(N0 $c.Other11),(N0 $c.Fcfe11),(N0 $c.TerminalValue),(N0 $c.TerminalReinvestment))
    Write-Output ''
}
