param([ValidateSet('schedules','tables','drivers','all')][string]$Section = 'all', [switch]$Publish)
$ErrorActionPreference='Stop'
$d=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-final.json') -Raw | ConvertFrom-Json
$old=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-initial.json') -Raw | ConvertFrom-Json
$lines=[System.Collections.Generic.List[string]]::new()

if ($Section -in @('schedules','all')) {
    foreach($c in $d.Cases | Where-Object Id -ne 'F'){
        $lines.Add("## $($c.Id). $($c.Name)")
        $lines.Add('')
        $lines.Add('| P | Sports / Casino / Events / Other | Revenue | Gaming tax / Direct / Mktg / Tech / G&A | D&A / SBC | EBIT (%) | Interest / Tax / NI | Capex / WC / Other / Borrow | FCFE / PV | Assets / Op. liabilities / Debt / Equity |')
        $lines.Add('|---:|---|---:|---|---|---:|---|---|---|---|')
        foreach($r in $c.Rows){
            $line='| {0} | {1:F0} / {2:F0} / {3:F0} / {4:F0} | {5:F0} | {6:F0} / {7:F0} / {8:F0} / {9:F0} / {10:F0} | {11:F0} / {12:F0} | {13:F0} ({14:F1}%) | {15:F0} / {16:F0} / {17:F0} | {18:F0} / {19:F0} / {20:F0} / {21:F0} | {22:F0} / {23:F0} | {24:F0} / {25:F0} / {26:F0} / {27:F0} |' -f $r.Y,$r.Sports,$r.Casino,$r.Events,$r.Other,$r.Sales,$r.GamingTax,$r.Variable,$r.Marketing,$r.Tech,$r.GA,$r.DA,$r.SBC,$r.EBIT,($r.Margin*100),$r.Interest,$r.Tax,$r.NI,$r.Capex,$r.WC,$r.OtherI,$r.Borrow,$r.FCFE,$r.PV,$r.A,($r.TradeLiabs+$r.FixedLiabs),$r.Debt,$r.Eq
            $lines.Add($line)
        }
        $lines.Add('')
        $lines.Add(('| Close BS | Operating cash | Receivables and prepaids | Equipment and amortizable assets | Goodwill | New other assets | Other and customer assets | Payables | Other and customer liabilities |' ))
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach($r in $c.Rows){
            $lines.Add(('| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} |' -f $r.Y,$r.Cash,$r.WorkAssets,$r.PPE,$r.Goodwill,$r.OtherCapital,$r.FixedAssets,$r.TradeLiabs,$r.FixedLiabs))
        }
        $lines.Add('')
        $lines.Add(('P11 revenue {0:F0}, EBIT {1:F0}, NOPAT {2:F0}, NI {3:F0}, net investment {4:F0}, net borrowing {5:F0}, FCFE {6:F0}, terminal value {7:F0}. PV of P1 to P10 {8:F0}, PV of terminal value {9:F0}, equity bridge {10:F1}, unfloored / floored share value {11:F2} / {12:F2}.' -f $c.TerminalSales,$c.TerminalEBIT,$c.TerminalNOPAT,$c.TerminalNI,$c.TerminalInvest,$c.TerminalBorrow,$c.TerminalFCFE,$c.TV,$c.PV10,$c.PVTV,$d.Constants.EquityBridge,$c.Raw,$c.Price))
        $lines.Add('')
    }
}
if ($Section -in @('drivers','all')) {
    $lines.Add('| ID | P | Sports adults / penetration / annual stakes / hold | Casino adults / penetration / annual net spend | Predictions consumer dollars / take |')
    $lines.Add('|---|---:|---|---|---|')
    foreach($c in $d.Cases | Where-Object Id -ne 'F'){
        foreach($r in $c.Rows){
            $lines.Add(('| {0} | {1} | {2:F2} / {3:F2}% / {4:F0} / {5:F2}% | {6:F2} / {7:F2}% / {8:F0} | {9:F0} / {10:F2}% |' -f $c.Id,$r.Y,$r.SportsAdults,($r.SportsPen*100),$r.SportsStake,($r.Hold*100),$r.CasinoAdults,($r.CasinoPen*100),$r.CasinoSpend,$r.EventVolume,($r.EventTake*100)))
        }
    }
    $lines.Add('')
}
if ($Section -in @('tables','all')) {
    $lines.Add('| ID | -100bp | +100bp | No new borrowing | P7 ratios |')
    $lines.Add('|---|---:|---:|---:|---:|')
    foreach($r in $d.Sensitivity){$lines.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $r.Id,$r.Minus,$r.Plus,$r.NoDebt,$r.PreFade))}
    $lines.Add('')
    $lines.Add('| Assumption | Base | Low | High | Initial $ at low | Initial $ at high | Final $ at low | Final $ at high |')
    $lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
    foreach($r in $old.Ranges){
        $new=$d.Ranges | Where-Object Key -eq $r.Key
        $lines.Add(('| {0} | {1:0.####} | {2:0.####} | {3:0.####} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f $r.Key,$new.Input,$r.Low,$r.High,$r.ValueLow,$r.ValueHigh,$new.ValueLow,$new.ValueHigh))
    }
    $lines.Add('')
    $lines.Add('| ID | Name | P | Initial price | Final price | P5 vs Research | P10 vs Research | P10 growth |')
    $lines.Add('|---|---|---:|---:|---:|---:|---:|---:|')
    foreach($r in $d.Cases){
        $before=$old.Cases | Where-Object Id -eq $r.Id
        $lines.Add(('| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2}% | {6:F2}% | {7:F2}% |' -f $r.Id,$r.Name,$r.P,$before.Price,$r.Price,($r.Gap5*100),($r.Gap10*100),($r.Growth10*100)))
    }
}
$lines
if ($Publish) { $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8 }
