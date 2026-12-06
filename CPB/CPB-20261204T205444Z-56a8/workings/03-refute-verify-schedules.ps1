$ErrorActionPreference='Stop'
$Folder=$PSScriptRoot
$Published=Get-Content -Raw (Join-Path $Folder '02-model-final-schedules.txt')
$Recomputed=Import-Csv (Join-Path $Folder '03-refute-original-recomputed.csv')
$Blocks=[regex]::Matches($Published,'(?m)^Y\|[^\r\n]+(?:\r?\n\d+\|[^\r\n]+){10}')
$Ids=@('A','B','C')
$IncomeMap=@{Meal='Meals';Snack='Snacks';Sales='Sales';EBIT='EBIT';Interest='Interest';Tax='Tax';Common='CommonNI'}
$FlowMap=@{DA='DA';Capex='Capex';DeltaWC='WCInvest';Borrow='Borrow';OCF='OwnerCash';PVCF='PVCash'}
$BalanceMap=@{WC='WC';Fixed='Fixed';Assets='Total';Funding='Total';Debt='ClosingDebt';Equity='CommonEquity'}
$Sets=@($IncomeMap,$FlowMap,$BalanceMap)
$Checked=0
$Max=[decimal]0
for($CaseIndex=0;$CaseIndex -lt $Ids.Count;$CaseIndex++){
    $Current=@($Recomputed | Where-Object ID -eq $Ids[$CaseIndex])
    for($Table=0;$Table -lt $Sets.Count;$Table++){
        $Display=@($Blocks[3*$CaseIndex+$Table].Value -split '\r?\n' | ConvertFrom-Csv -Delimiter '|')
        for($RowIndex=0;$RowIndex -lt 10;$RowIndex++){
            foreach($Field in $Sets[$Table].Keys){
                $Column=$Sets[$Table][$Field]
                $DisplayRow=$Display[$RowIndex]
                $NewRow=$Current[$RowIndex]
                $Residual=[math]::Abs([decimal]$DisplayRow.$Field-[decimal]$NewRow.$Column)
                if($Residual -gt $Max){$Max=$Residual}
                if($Residual -gt [decimal]0.05000001){throw "Mismatch in $($Ids[$CaseIndex]) P$($RowIndex+1) $Field"}
                $Checked+=1
            }
        }
    }
}
[pscustomobject]@{DisplayedCellsChecked=$Checked;LargestRoundingResidual=$Max;OverTolerance=0}
