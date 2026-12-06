$ErrorActionPreference='Stop'
$base=& (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Objects

function Row($values) {
    return ('| '+(($values | ForEach-Object { if ($_ -is [decimal]) { '{0:F0}' -f $_ } else { "$_" } }) -join ' | ')+' |')
}
foreach ($path in $base.Paths) {
    $caseID=$path.ID
    $md=[System.Collections.Generic.List[string]]::new()
    $md.Add("## $caseID. $($path.Name)")
    $md.Add('')
    $md.Add('| Period | Index | Analytics | S&C | Private | Revenue | Growth | EBIT | EBIT margin | Interest | Tax | NI |')
    $md.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($r in $path.Rows) {
        $md.Add((Row @($r.P,$r.Index,$r.Analytics,$r.Sustainability,$r.Private,$r.Revenue,('{0:P1}' -f $r.Growth),$r.Ebit,('{0:P1}' -f $r.Margin),$r.Interest,$r.Tax,$r.NI)))
    }
    $md.Add('')
    $md.Add('| Period | Cash labor | Data / IT | Service / overhead | SBC | D&A | Capex | WC investment | Acquisitions | Tax attribute cash | Net borrowing | Owner cash flow | PV |')
    $md.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($r in $path.Rows) {
        $md.Add((Row @($r.P,$r.Labor,$r.Tech,$r.Service,$r.Sbc,$r.Da,$r.Capex,$r.WCInv,$r.Deal,$r.Credit,$r.Borrow,$r.Owner,$r.PV)))
    }
    $md.Add('')
    $md.Add('| Period | WC assets | WC liabilities | Net PPE / software | Purchased intangibles / goodwill | Cash / other op assets | Total assets | Other op liabilities | Debt | Equity |')
    $md.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $op=$path.Open
    $opes=$op.Cash+$op.Ar+$op.Prepaid+$op.Ppe+$op.Software+$op.Intang+$op.Goodwill+$op.OtherOp
    $opeq=$opes-$op.Accrued-$op.Deferred-$op.LiabOther-$op.Debt
    $md.Add((Row @('Open',($op.Ar+$op.Prepaid),($op.Accrued+$op.Deferred),($op.Ppe+$op.Software),($op.Intang+$op.Goodwill),($op.Cash+$op.OtherOp),$opes,$op.LiabOther,$op.Debt,$opeq)))
    foreach ($r in $path.Rows) {
        $md.Add((Row @($r.P,($r.Ar+$r.Prepaid),($r.Accrued+$r.Deferred),($r.Ppe+$r.SoftAsset),($r.Intang+$r.Goodwill),($r.Cash+$r.Other),$r.Assets,$r.OtherLiab,$r.Debt,$r.Equity)))
    }
    $md.Add('')
    $md.Add('| Period | Total subscription revenue | New logo run rate | Expansion and price | Cancellations | Average AUM, $bn | Yield, bp | ETF fees | Non-ETF fees | Derivatives | Physical capex | Software capex |')
    $md.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($r in $path.Rows) {
        $md.Add((Row @($r.P,$r.Subs,$r.New,$r.Expansion,$r.Cancels,$r.Aum,('{0:F2}' -f $r.Fee),$r.Etf,$r.NonEtf,$r.Derivatives,$r.CapPpe,$r.CapSoft)))
    }
    $md | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot "02-model-$caseID-schedule.md")
    $path.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$caseID-schedule.csv")
    'ID {0}: P5 rev {1:F1}, P10 rev {2:F1}, P10 growth {3:P2}, P10 EBIT margin {4:P2}; value {5:F2}; final net inv {6:F1}' -f $caseID,$path.Rows[4].Revenue,$path.Last.Revenue,$path.Last.Growth,$path.Last.Margin,$path.Value,$path.Last.NetInv
}
'Case E unfloored {0:F2}, distressed shortfall {1:F1}' -f $base.DefaultUnfloored,$base.DefaultShortfall
