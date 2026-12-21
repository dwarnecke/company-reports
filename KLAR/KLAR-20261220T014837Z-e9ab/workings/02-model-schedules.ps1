$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$invariant = [cultureinfo]::InvariantCulture
$rows = Import-Csv (Join-Path $root '02-model-annual.csv')
$summary = Import-Csv (Join-Path $root '02-model-summary.csv')
$conditional = Import-Csv (Join-Path $root '02-model-conditional-legal.csv')

function N($v, [int]$places=0) { ([double]$v).ToString("F$places",$invariant) }
function NS($row,$keys) {
    $v = foreach ($k in $keys) { N $row.$k }
    $v -join '/'
}
function MR($cells) { '| ' + ($cells -join ' | ') + ' |' }

$doc = @(
    '## Forecast and valuation schedules'
    ''
    'USD millions except margin, years and values per share. Forecast periods end December 19 in the indicated year.'
    ''
    foreach ($id in @('A','B','C','D','E')) {
        $sub = @($rows | Where-Object ID -eq $id)
        $s = $summary | Where-Object ID -eq $id
        "### $id"
        ''
        ('FY27 revenue {0}, P5 {1}, P10 {2}. Operating PV {3} plus terminal PV {4}. L0/L1/share {5}/{6}/{7}.' -f (N $s.FY27),(N $s.P5),(N $s.P10),(N $s.ExplicitPV),(N $s.TerminalPV),(N $s.L0 2),(N $s.L1 2),(N $s.Base 2))
        ''
        '| P | GMV | Revenue split PL/PF/FF/other | Revenue | Processing/credit/operating funding/overhead | SBC in overhead | EBIT/margin % | Interest/tax/NCI | Common NI | Capex/D&A/WC/other | Net investment | Net borrowing | Owner CF/PV |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($p in $sub) {
            MR @($p.P,(N $p.GMV),(NS $p @('PLRevenue','PFRevenue','FFRevenue','OtherRevenue')),(N $p.Revenue),(NS $p @('Processing','Credit','OpFunding','Opex')),(N $p.SBC),((N $p.EBIT)+'/'+(N (100*[double]$p.Margin) 1)),(NS $p @('Interest','Tax','Minority')),(N $p.CommonNI),(NS $p @('Capex','DA','WCInvestment','OtherInvestment')),(N $p.NetInvestment),(N $p.NetBorrow),(NS $p @('OwnerCF','PV')))
        }
        ''
        '| P | Op. liquidity | Receivables/other finance | Other assets | Assets | Other op. liabilities/deposits/tied debt | Financing debt/MREL | NCI | Common equity | Net op. assets |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($p in $sub) {
            $other = [double]$p.CurrentAssets + [double]$p.Fixed + [double]$p.GoodwillTax
            MR @($p.P,(N $p.Cash),(NS $p @('Receivables','OtherFinancial')),(N $other),(N $p.Assets),(NS $p @('OperatingLiabs','Deposits','AssetFunding')),(NS $p @('GeneralDebt','MrelDebt')),(N $p.NCI),(N $p.CommonEquity),(N $p.NOA))
        }
        ''
    }
    '### Terminal and valuation bridge'
    ''
    '| ID | Revenue/EBIT/NOPAT | Interest/tax/NCI | Common NI | Investment/borrow | Owner CF | Explicit PV/terminal PV/tax tail PV | Pre-claim equity | Claim PV | Terminal NOA/common | Pro rata investment |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $summary) {
        MR @($s.ID,(NS $s @('TRevenue','TEBIT','TNOPAT')),(NS $s @('TInterest','TTax','TMinority')),(N $s.TNI),(NS $s @('TInvestment','TBorrow')),(N $s.TCF),(NS $s @('ExplicitPV','TerminalPV','TailNolPV')),(N $s.RawOperating),(N $s.ClaimPV),(NS $s @('TNOA','TCommon')),(N $s.TStockRatioInvestment))
    }
    ''
    '### Sensitivities'
    ''
    '| ID | Base | Minus 100 bp | Plus 100 bp | No borrowing | Peak ratios | Peak P/margin |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $summary) {
        MR @($s.ID,(N $s.Base 2),(N $s.Minus100 2),(N $s.Plus100 2),(N $s.NoBorrow 2),(N $s.Peak 2),($s.PeakP+'/'+(N (100*[double]$s.PeakMargin) 1)))
    }
    MR @('F','0.00','0.00','0.00','0.00','0.00','-')
    foreach ($s in $conditional) {
        MR @($s.ID,(N $s.Base 2),(N $s.Minus100 2),(N $s.Plus100 2),(N $s.NoBorrow 2),(N $s.Peak 2),'-')
    }
)
$path = Join-Path $root '02-model-schedules.md'
$doc | Set-Content -LiteralPath $path -Encoding UTF8
$doc
