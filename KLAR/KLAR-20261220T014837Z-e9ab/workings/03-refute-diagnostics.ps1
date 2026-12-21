$ErrorActionPreference = 'Stop'
# December 19, 2026 data snapshot. Amounts in USD millions.
$Shares = 386.2880395
$Stub = 12.0 / 92.0
$Discount = .096
$AnnualConsensus = @{2027=@(4779.0,190.4); 2028=@(5511.0,365.8)}
$QuarterConsensus = @{2026=@(1101.0,34.96); 2027=@(1350.0,85.75)}
$ConsensusFirstNine28 = @((1245+1309+1323),(66.29+80.45+70.90))
$ResearchSizes = [ordered]@{A=@(7000,10500); B=@(10000,18000); C=@(5800,7800); D=@(4800,5800); E=@(5200,7000); G=@(6600,9800)}
$SpotSEK = 10.54092
$SpotUSDperEUR = 1.0704
$Runoff = @{Loans=.90; OtherFinance=.86; Current=.94; Fixed=.10; Sale=250; Costs=300}
$ValuationDate = [datetime]'2026-12-19'
$HammelExit = [datetime]'2028-12-31'
$HammelEquity = @(7120.0,11030.0)
$BmoQuoted = @{Price=13.0; Exit=[datetime]'2027-11-18'}
$RileyQuoted = @{Price=14.0; Exit=[datetime]'2027-12-03'}
$StageFindings = @('F1','F2','F3','F4','F10','F11')
$Quarter26Revenue = 1057
$Season = 43600 / 150000
$Paths = Import-Csv (Join-Path $PSScriptRoot '03-refute-summary.csv')
$Annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$Stages = Import-Csv (Join-Path $PSScriptRoot '03-refute-stages.csv')
$QuarterConsensus[2028] = @(($AnnualConsensus[2028][0] - $ConsensusFirstNine28[0]),($AnnualConsensus[2028][1] - $ConsensusFirstNine28[1]))

function Number([double]$value,[int]$digits=0) {
    $value.ToString("N$digits",[cultureinfo]::InvariantCulture)
}
function Format-Group($row,[string[]]$keys){
    ($keys | ForEach-Object {Number $row.$_}) -join '/'
}
$a=$Paths|Where-Object ID -eq A
$comparison=foreach($p in @(1,2)){
    $year=2026+$p
    $revKey="P${p}Rev"
    $niKey="P${p}NI"
    $streetRev=$AnnualConsensus[$year][0]+$Stub*($QuarterConsensus[$year-1][0]-$QuarterConsensus[$year][0])
    $streetNI=$AnnualConsensus[$year][1]+$Stub*($QuarterConsensus[$year-1][1]-$QuarterConsensus[$year][1])
    $wRev=($Paths|ForEach-Object{[double]$_.P*[double]$_.$revKey}|Measure-Object -Sum).Sum
    $wNI=($Paths|ForEach-Object{[double]$_.P*[double]$_.$niKey}|Measure-Object -Sum).Sum
    [pscustomobject]@{Period=$p;Series='Consensus, rebased';Revenue=$streetRev;NI=$streetNI;EPS=$streetNI/$Shares}
    [pscustomobject]@{Period=$p;Series='Weighted model';Revenue=$wRev;NI=$wNI;EPS=$wNI/$Shares}
    [pscustomobject]@{Period=$p;Series='A, most likely';Revenue=[double]$a.$revKey;NI=[double]$a.$niKey;EPS=[double]$a.$niKey/$Shares}
}
$consensusTable=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')+@($comparison|ForEach-Object{
    "| P$($_.Period) | $($_.Series) | $(Number $_.Revenue 1) | $(Number $_.NI 1) | $(Number $_.EPS 2) |"
})
$consensusTable|Set-Content (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8

$stepD=$Annual|Where-Object {$_.ID -eq 'D' -and $_.Period -eq '3'}
$periodD=$Annual|Where-Object {$_.ID -eq 'D' -and [int]$_.Period -le 3}
$summaryD=$Paths|Where-Object ID -eq D
$sale=[double]$stepD.Cash+$Runoff.Loans*[double]$stepD.Loans+$Runoff.OtherFinance*[double]$stepD.OtherFin+$Runoff.Current*[double]$stepD.Current+$Runoff.Fixed*[double]$stepD.Fixed+$Runoff.Sale
$prior=[double]$stepD.Asset-[double]$stepD.Common+$Runoff.Costs
$alreadyPaid=($periodD|Measure-Object -Property PV -Sum).Sum
$continue=([double]$summaryD.ExplicitPV+[double]$summaryD.TerminalPV+[double]$summaryD.TailPV-$alreadyPaid)*[math]::Pow(1+$Discount,3)
if($continue -lt $sale-$prior){throw 'D: shutdown is worth more than continuing'}

$sizing=@('| ID | CY27 revenue | P5 rebuilt / size | P10 rebuilt / size | Larger difference |','|---|---:|---:|---:|---:|')
$amountGrid=@()
foreach ($s in ($Paths|Where-Object ID -ne F|Sort-Object ID)){
    $t=$ResearchSizes[$s.ID]
    $p5=[double]$s.P5Rev
    $p10=[double]$s.P10Rev
    $gap=[math]::Max([math]::Abs($p5/$t[0]-1),[math]::Abs($p10/$t[1]-1))
    if($gap -gt .25){throw "Size gap exceeds 25 percent in $($s.ID)"}
    $calendar=([double]$s.P1Rev-$Stub*$Quarter26Revenue)/(1-$Stub*$Season)
    $sizing+="| $($s.ID) | $(Number $calendar) | $(Number $p5) / $(Number $t[0]) | $(Number $p10) / $(Number $t[1]) | $(Number ($gap*100) 1)% |"
    $rows=@($Annual|Where-Object ID -eq $s.ID)
    $amountGrid+=@('',"### $($s.ID) $($s.Name)" ,'', '| P | Revenue | EBIT | NI | Capex/D&A/WC/other | Net borrowing | Owner CF | PV | Assets/op claims/debt/common |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($row in $rows){
        $rowDebt=[double]$row.Debt+[double]$row.MREL
        if([math]::Abs([double]$row.Asset-[double]$row.OperatingClaims-$rowDebt-[double]$row.NCI-[double]$row.Common) -gt 1e-6){throw 'Balance sheet check failed'}
        if([math]::Abs([double]$row.NI-[double]$row.Investment+[double]$row.Borrow-[double]$row.Owner) -gt 1e-6){throw 'Owner cash check failed'}
        $invest=Format-Group $row @('Capex','DA','WC','OtherInvestment')
        $balance="$(Number $row.Asset)/$(Number $row.OperatingClaims)/$(Number $rowDebt)/$(Number $row.Common)"
        $amountGrid+="| $($row.Period) | $(Number $row.Rev) | $(Number $row.EBIT) | $(Number $row.NI) | $invest | $(Number $row.Borrow) | $(Number $row.Owner) | $(Number $row.PV) | $balance |"
    }
}
$sizing|Set-Content (Join-Path $PSScriptRoot '03-refute-size.md') -Encoding UTF8
$amountGrid|Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8

$terminalGrid=@('| ID | P1 revenue mix | P1 operating costs | P1 common bridge | Last margin | Terminal revenue / NOPAT / NI | Terminal investment / borrowing / owner CF | PV explicit / terminal / tax tail |','|---|---:|---:|---:|---:|---:|---:|---:|')
foreach($path in ($Paths|Where-Object ID -ne F|Sort-Object ID)){
    $first=$Annual|Where-Object {$_.ID -eq $path.ID -and $_.Period -eq '1'}
    $mix=Format-Group $first @('Later','Full','Fair','Other')
    $ops=Format-Group $first @('Processing','Credit','OpFunding','Overhead')
    $bridge=Format-Group $first @('Interest','Tax','Minority')
    $tFlows=Format-Group $path @('TRev','TNOPAT','TNI')
    $tInvestment=Format-Group $path @('TInvestment','TBorrow','TOwner')
    $components=Format-Group $path @('ExplicitPV','TerminalPV','TailPV')
    $terminalGrid+="| $($path.ID) | $mix | $ops | $bridge | $(Number ([double]$path.LastMargin * 100) 2)% | $tFlows | $tInvestment | $components |"
}
$terminalGrid|Set-Content (Join-Path $PSScriptRoot '03-refute-terminal.md') -Encoding UTF8

$outcomes=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$sens=@('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$workings=@('| Outcome | Modeled value | Recomputed value |','|---|---:|---:|')
$before=$Stages|Where-Object Stage -eq 0
foreach($path in ($Paths|Sort-Object ID)){
    $outcomes+="| $($path.ID) | $($path.Name) | $(Number $path.P 2) | $(Number $path.Value 2) |"
    $sens+="| $($path.ID) | $(Number $path.Down 2) | $(Number $path.Up 2) | $(Number $path.Unlevered 2) | $(Number $path.Peak 2) |"
    $old=$before|Where-Object ID -eq $path.ID
    $oldValue=if($path.ID -eq 'G'){'-'}else{Number $old.Value 2}
    $workings+="| $($path.ID) | $oldValue | $(Number $path.Value 2) |"
}
($workings+@('')+$sens+@('')+$outcomes)|Set-Content (Join-Path $PSScriptRoot '03-refute-results.md') -Encoding UTF8

$log=@('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
$attribution=for($i=1;$i -le $StageFindings.Count;$i++){
    $from=@($Stages|Where-Object Stage -eq ($i-1))
    $to=@($Stages|Where-Object Stage -eq $i)
    foreach($item in ($to|Where-Object ID -ne Weighted)){
        $old=$from|Where-Object ID -eq $item.ID
        if($null -eq $old){
            $log+="| $($StageFindings[$i-1]) | $($item.ID) | 0.00 -> $(Number $item.P 2) | - -> $(Number $item.Value 5) |"
        }elseif([double]$item.P -ne [double]$old.P -or [math]::Abs([double]$item.Value-[double]$old.Value) -gt 1e-9){
            $log+="| $($StageFindings[$i-1]) | $($item.ID) | $(Number $old.P 2) -> $(Number $item.P 2) | $(Number $old.Value 5) -> $(Number $item.Value 5) |"
        }
    }
    $diff=[double]($to|Where-Object ID -eq Weighted).Value-[double]($from|Where-Object ID -eq Weighted).Value
    "$($StageFindings[$i-1]) $($diff.ToString('+0.00000;-0.00000'))"
}
$log|Set-Content (Join-Path $PSScriptRoot '03-refute-change-log.md') -Encoding UTF8
$consensusTable
$sizing
$attribution
"Runoff sale: $(Number $sale 2); creditors and costs: $(Number $prior 2); runoff value: $(Number ($sale-$prior) 2); continuing: $(Number $continue 2)"
"Qliro deposits in USD: $(Number (2553/$SpotSEK) 1)"
"German facility and announced prospective origination capacity in USD: $(Number (900*$SpotUSDperEUR) 2) / $(Number (5000*$SpotUSDperEUR) 2)"
$exitDiscount=[math]::Pow(1+$Discount,($HammelExit-$ValuationDate).Days/365.25)
"Hammel exit equity / run shares, discounted to the run date: $((($HammelEquity | ForEach-Object {Number ($_/$Shares/$exitDiscount) 2})) -join ' / ')"
foreach($outside in @($BmoQuoted,$RileyQuoted)){
    "Mechanical target PV for $($outside.Price): $(Number ($outside.Price/[math]::Pow(1+$Discount,($outside.Exit-$ValuationDate).Days/365.25)) 2)"
}
