# Render the computed Stage 03 model objects as compact Markdown tables.
$ErrorActionPreference = 'Stop'
. .\03-model-dcf.ps1 | Out-Null

function M($x) { return ('{0:N1}' -f [decimal]$x) }
function V($x) { return ('{0:N3}' -f [decimal]$x) }
function Pc($x) { return ('{0:P1}' -f [decimal]$x) }
function Ct($x) { return ('{0:N0}' -f [decimal]$x) }

Write-Output ('Constants: r={0}; Treasury={1}; ERP={2}; IC={3}; L={4}; shares={5}; excess={6}' -f (Pc $r),(Pc $treasury10Y),(Pc $impliedErp),(M $openingInvestedCapital),(Pc $L),(V $shares),(M $excessAssets))

foreach ($o in @($o1,$o2,$o3)) {
    Write-Output ""
    Write-Output ("## {0} {1}" -f $o.ID,$o.Name)
    Write-Output ""
    Write-Output '| P | End date | Avg TaaS trucks | Avg DaaS trucks | TaaS revenue | DaaS revenue | Other/licensing | Revenue | Growth |'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $o.Rows) {
        Write-Output ('| P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $x.Period,$x.EndDate,(Ct $x.AvgTaas),(Ct $x.AvgDaas),(M $x.TaasRevenue),(M $x.DaasRevenue),(M $x.OtherRevenue),(M $x.Revenue),(Pc $x.RevenueGrowth))
    }
    Write-Output ""
    Write-Output '| P | Revenue | Gross margin | R&D | SG&A | EBIT | Cash tax | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | OCF margin |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $o.Rows) {
        Write-Output ('| P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} |' -f $x.Period,(M $x.Revenue),(Pc $x.GrossMargin),(M $x.Rnd),(M $x.Sga),(M $x.EBIT),(M $x.Tax),(M $x.NetIncome),(M $x.DA),(M $x.Capex),(M $x.WCInvestment),(M $x.NetBorrowing),(M $x.OwnerCash),(Pc $x.OwnerCashMargin))
    }
    Write-Output ""
    Write-Output '| P | Operating cash | Net long-lived assets | Other net operating assets | Invested capital | Debt | Common invested capital | Owner funding / (distribution) |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $o.Rows) {
        Write-Output ('| P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $x.Period,(M $x.OperatingCash),(M $x.LongLivedAssets),(M $x.OtherNetOperatingAssets),(M $x.InvestedCapital),(M $x.Debt),(M $x.CommonInvestedCapital),(M $x.OwnerFunding))
    }
    Write-Output ""
    Write-Output '| P | Cap-failure flag | Retreat flag | No-repeat streak | DaaS truck share | DaaS paid-mile share | Repeat fleets | OEM scaled | OCF positive | O1 qualifying | Qualifying streak | Material L4 | Assigned | Pass |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|'
    foreach ($x in $o.Rows) {
        Write-Output ('| P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} |' -f $x.Period,$x.CapitalFailure,$x.Retreat,$x.NoRepeatStreak,(Pc $x.DaasTruckShare),(Pc $x.DaasPaidMileShare),$x.RepeatFleets,$x.OemScaled,$x.OwnerCashPositive,$x.O1Qualifying,$x.QualifyingStreak,$x.MaterialL4,$x.Assigned,$x.AssignmentPass)
    }
    Write-Output ""
    Write-Output ('Terminal: g={0}; revenue={1}; gross margin={2}; R&D={3}; SG&A={4}; EBIT={5}; NOPAT={6}; D&A={7}; capex={8}; WC investment={9}; net investment={10}; reinvestment rate={11}; implied RONIC={12}; balance-sheet incremental return={13}; owner cash={14}; terminal value={15}; PV terminal={16}; terminal ending IC={17}; pre-fade P{18} per share={19}.' -f (Pc $o.Terminal.Growth),(M $o.Terminal.Revenue),(Pc $o.Terminal.GrossMargin),(M $o.Terminal.Rnd),(M $o.Terminal.Sga),(M $o.Terminal.EBIT),(M $o.Terminal.Nopat),(M $o.Terminal.DA),(M $o.Terminal.Capex),(M $o.Terminal.WCInvestment),(M $o.Terminal.NetInvestment),(Pc $o.Terminal.ReinvestmentRate),(Pc $o.Terminal.ImpliedRonic),(Pc $o.Terminal.BalanceSheetIncrementalReturn),(M $o.Terminal.OwnerCash),(M $o.Terminal.TerminalValue),(M $o.Terminal.PVTerminal),(M $o.Terminal.EndInvestedCapital),$o.Terminal.PreFadePeriod,(V $o.Terminal.PreFadePerShare))
    Write-Output ('Valuation: PV explicit={0}; unfloored equity={1}; reported equity={2}; per share={3}; net-borrowing-zero per share={4}.' -f (M $o.PVExplicit),(M $o.UnflooredEquity),(M $o.Equity),(V $o.PerShare),(V $o.NetBorrowingZeroPerShare))
    Write-Output ""
    Write-Output '| Hurdle | Unfloored equity | Floored per share |'
    Write-Output '|---:|---:|---:|'
    foreach($s in $o.Sensitivity){ Write-Output ('| {0} | {1} | {2} |' -f (Pc $s.Rate),(M $s.UnflooredEquity),(V $s.PerShare)) }
}

Write-Output ""
Write-Output '## O4 Capital Failure'
Write-Output ""
Write-Output '| P | End date | Owner receipt / (funding) | Common recovery | Cap-failure flag | Retreat flag | No-repeat streak | DaaS truck share | DaaS mile share | Material L4 | Assigned | Pass |'
Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|'
foreach($x in $o4.Rows){
    $flow=if($x.Period-eq1){$o4.FundingP1}elseif($x.Period-eq2){$o4.FundingP2}else{0}
    $recovery=if($x.Period-eq2){$o4.Recovery}else{0}
    Write-Output ('| P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} |' -f $x.Period,$x.EndDate,(M $flow),(M $recovery),$x.CapitalFailure,$x.Retreat,$x.NoRepeatStreak,(Pc $x.DaasTruckShare),(Pc $x.DaasPaidMileShare),$x.MaterialL4,$x.Assigned,$x.AssignmentPass)
}
Write-Output ('Valuation: PV pre-event funding={0}; recovery={1}; unfloored equity={2}; reported per share={3}; net-borrowing-zero per share={4}.' -f (M $o4.PVExplicit),(M $o4.Recovery),(M $o4.UnflooredEquity),(V $o4.PerShare),(V $o4.NetBorrowingZeroPerShare))
Write-Output ""
Write-Output '| Hurdle | Unfloored equity | Floored per share |'
Write-Output '|---:|---:|---:|'
foreach($s in $o4.Sensitivity){ Write-Output ('| {0} | {1} | {2} |' -f (Pc $s.Rate),(M $s.UnflooredEquity),(V $s.PerShare)) }

Write-Output ""
Write-Output ('Weighted scenario per share={0}' -f (V $weightedPerShare))
