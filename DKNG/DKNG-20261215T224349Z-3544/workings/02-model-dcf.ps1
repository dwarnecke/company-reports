param([switch]$Tables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Limit-Decimal([decimal]$First,[decimal]$Second) {
    if ($First -lt $Second) { return $First }
    return $Second
}
function Floor-Decimal([decimal]$First,[decimal]$Second) {
    if ($First -gt $Second) { return $First }
    return $Second
}
function Get-Opening($I) {
    $q4Cash = $I.FY26AdjustedEBITDA - $I.YTD26AdjustedEBITDA - $I.StubCapex - $I.StubTax - $I.StubDebtInterest - $I.StubOtherCash
    $cashBridge = $q4Cash * $I.PreQ4Days / $I.Q4Days
    $quarterDateExcess = $I.FiledCash - $I.MinCash + $I.EquityInvestment - $I.UnfundedVentureCommitments
    $capital = $I.FiledDebtCarrying + $I.FiledEquity - $quarterDateExcess
    $share = $I.FiledDebtCarrying / $capital
    $assets = $I.MinCash + $I.TradeAssets + $I.UserCash + $I.ProductiveAssets + $I.Goodwill + $I.OtherOpAssets
    $liabs = $I.TradeLiabilities + $I.UserLiabilities + $I.OtherOpLiabilities
    [pscustomobject]@{
        CashBridge=$cashBridge; Cash=$I.FiledCash+$cashBridge
        Excess=$quarterDateExcess+$cashBridge; Capital=$capital; Leverage=$share
        OperAssets=$assets; OperLiabs=$liabs; Equity=$assets-$liabs-$I.OpeningGrossDebt
        TradeNet=$I.TradeAssets+$I.MinCash-$I.TradeLiabilities
    }
}
function Get-ProductRows($I,$C) {
    $rows = @()
    for ($j=0; $j -lt 10; $j++) {
        $p=$j+1
        $matureShare = [decimal]$p / 10
        $adoption = 1 + ($I.ExchangeAdoptionScale-1) * $matureShare
        $yieldFactor = 1 + ($I.ExchangeYieldScale-1) * $matureShare
        $casinoFactor = 1 + ($I.CasinoScale-1) * $matureShare
        $hold = [decimal]$C.Hold[$j] / 100 + $I.HoldShift * $matureShare
        $book = [decimal]$C.Active[$j] * [decimal]$C.Stake[$j] * $hold
        $xFlow = [decimal]$C.Flow[$j] * $adoption
        $xYield = [decimal]$C.Yield[$j] / 10000 * $yieldFactor
        $casino = [decimal]$C.Casino[$j] * [decimal]$C.Win[$j] * 12 / 1000 * $casinoFactor
        $contestFees = ([decimal]28 + [decimal]0.60*$p) * ([decimal]6.75+[decimal]0.065*$p) / 1000
        $lotteryFees = ([decimal]36 + [decimal]2.90*$p) * ([decimal]4.0+[decimal]0.075*$p) / 1000
        $other = ($contestFees + $lotteryFees + ([decimal]0.044+[decimal]0.002*$p)) * [decimal]$C.OtherScale
        $xRev=$xFlow*$xYield
        if ($p -eq 1) {
            $cy = @($book,$xRev,$casino,$other)
            $bridge = @(0..3 | ForEach-Object { $cy[$_] + ($I.Q4Product[$_] - $cy[$_] * $I.Q4Fraction[$_]) * ($I.Q4Days-$I.PreQ4Days)/$I.Q4Days })
            $book,$xRev,$casino,$other = $bridge
            $xFlow = $xRev / $xYield
        }
        $shock = [decimal]1
        if ($p -eq 3) { $shock=$I.Trough*($rows[1].Book+$rows[1].Exchange)/($book+$xRev) }
        if ($p -eq 4) { $shock=[decimal]0.86 }
        if ($p -eq 5) { $shock=[decimal]0.90 }
        if ($p -eq 6) { $shock=[decimal]0.97 }
        $rows += [pscustomobject]@{
            Book=$book*$shock; Exchange=$xRev*$shock; Casino=$casino; Other=$other
            Handle=$book*$shock/$hold; Flow=$xFlow*$shock; Hold=$hold; Yield=$xYield
        }
    }
    return $rows
}
function Get-Interest($I,$C,[decimal]$Debt,[int]$Period) {
    $refi = [decimal]$C.Refi+$I.RefiShift
    $convFraction = [decimal]0
    if ($Period -eq 2) { $convFraction=[decimal]0.75 }
    if ($Period -gt 2) { $convFraction=[decimal]1 }
    $b1Fraction = [decimal]0
    if ($Period -eq 6) { $b1Fraction=[decimal]0.78 }
    if ($Period -gt 6) { $b1Fraction=[decimal]1 }
    $b2Fraction = [decimal]0
    if ($Period -eq 7) { $b2Fraction=[decimal]0.31 }
    if ($Period -gt 7) { $b2Fraction=[decimal]1 }
    $base = $I.TermB1*($I.B1Coupon+( $refi-$I.B1Coupon)*$b1Fraction) +
        $I.TermB2*($I.B2Coupon+($refi-$I.B2Coupon)*$b2Fraction) +
        $I.Convertible*$refi*$convFraction
    Floor-Decimal 0 ($base+($Debt-$I.OpeningGrossDebt)*$refi)
}
function Get-CashTax($I,[decimal]$Ebit,[decimal]$Da,[decimal]$Interest,$TaxState,[int]$Period) {
    $earnings = $Ebit-$Interest
    $federalNolUse = [decimal]0
    $stateUse = [decimal]0
    # Simplified Section 163(j) uses positive tax-EBITDA as the deductible interest ceiling.
    $interestRoom = [decimal]0.30*(Floor-Decimal 0 ($Ebit+$Da))
    $currentDeduction = Limit-Decimal $Interest $interestRoom
    $additionalDeduction = Limit-Decimal $TaxState.Interest (Floor-Decimal 0 ($interestRoom-$currentDeduction))
    $TaxState.Interest += $Interest-$currentDeduction-$additionalDeduction
    if ($earnings -gt 0) {
        $stateUse = Limit-Decimal $TaxState.State ($earnings*$I.StateNOLCap)
        $TaxState.State -= $stateUse
    }
    $stateTax = $I.StateRate*(Floor-Decimal 0 ($earnings-$stateUse))
    $federalBase = $Ebit-$currentDeduction-$additionalDeduction-$stateTax
    if ($federalBase -lt 0) { $TaxState.Indef -= $federalBase }
    if ($Period -eq 10) { $TaxState.Expire = [decimal]0 }
    if ($federalBase -gt 0) {
        $oldUse = Limit-Decimal $TaxState.Expire $federalBase
        $TaxState.Expire -= $oldUse
        $remainder = $federalBase-$oldUse
        $newUse = Limit-Decimal $TaxState.Indef ($remainder*$I.FederalNOLCap)
        $TaxState.Indef -= $newUse
        $federalNolUse = $oldUse+$newUse
    }
    return ($I.FederalRate*(Floor-Decimal 0 ($federalBase-$federalNolUse))+$stateTax+$I.OtherTax)
}
function Get-Outcome($I,[string]$Id,[decimal]$Rate,[bool]$NoBorrow=$false,[bool]$Fixed=$false) {
    $C=$Cases[$Id]
    $open=Get-Opening $I
    $products=Get-ProductRows $I $C
    $tax=[ordered]@{Expire=$I.FederalExpireNOL; Indef=$I.FederalIndefNOL; State=$I.StateNOL; Interest=[decimal]0}
    $rows=@()
    $bookEquity=$open.Equity
    $ppeAndInt=$I.ProductiveAssets
    $wcPrev=$open.TradeNet
    $customerCash=$I.UserCash
    $makerCapitalPrev=[decimal]0
    $debt=$I.OpeningGrossDebt
    $excess=$open.Excess
    $leverage=$open.Leverage
    if ($NoBorrow) { $leverage=[decimal]0 }
    $factor=[decimal]1
    $pv=[decimal]0
    $acquiredAmort=@(.145,.128,.112,.098,.081,.063,.048,.034,.020,.008)
    for ($p=1; $p -le 10; $p++) {
        $j=$p-1
        $q=$products[$j]
        $core=$q.Book+$q.Casino+$q.Other
        $revenue=$core+$q.Exchange
        $sportsGross=$q.Book+[decimal]$C.GrossSportsPromo[$j]/100*$q.Handle
        $casinoGross=$q.Casino/(1-$I.BaseCasinoPromo)
        $productTax=$sportsGross*($I.BaseSportsTax+[decimal]$C.TaxSports+$I.TaxShift)+
            $casinoGross*($I.BaseNetTaxGaming+[decimal]$C.TaxCasino+$I.TaxShift)+$q.Other*[decimal]0.045
        $sportsVariable=$q.Handle*($I.BasePayments+$I.BaseData)+$q.Book*$I.BaseAccess
        $casinoVariable=$q.Casino*($I.BaseCasinoContent+$I.CasinoContentShift+$I.BaseCasinoPayments)
        $brokerage=$q.Exchange*[decimal]0.30
        $maker=$q.Exchange*[decimal]$C.MakerFraction
        $exchange=$q.Exchange-$brokerage-$maker
        $exchangeVariable=$brokerage*[decimal]0.16+$exchange*[decimal]0.12+$maker*[decimal]$C.ExternalFraction
        $direct=$sportsVariable+$casinoVariable+$exchangeVariable+$q.Other*$I.BaseOtherCost
        $marketing=$core*([decimal]$C.CoreMarketing[$j]/100+$I.MarketingShift)+[decimal]$C.ExchangeMarketing[$j]
        $tech=[decimal]$C.TechFixed[$j]*$I.TechScale+$revenue*[decimal]0.010
        $ga=[decimal]$C.GnaFixed[$j]+$revenue*[decimal]0.016
        $sbc=$revenue*([decimal]$C.Sbc[$j]/100+$I.SBCShift)
        $da=$revenue*([decimal]0.0222+[decimal]0.00046*$p)+[decimal]$acquiredAmort[$j]
        $capex=$revenue*([decimal]$C.Capex[$j]/100+$I.CapexShift)
        $tradeAsset=$revenue*$I.TradeAssetRate
        $tradeLiability=$revenue*([decimal]$C.TradeLiability[$j]/100+$I.NWCShift)
        $operCash=Floor-Decimal $I.MinCash ($I.MinCash+$I.AdditionalCashRate*($revenue-[decimal]6.407567))
        if ($Fixed -and $p -gt 8) {
            $pre=$rows[7]
            $scale=$revenue/$pre.Rev
            $productTax=$pre.GamingTax*$scale
            $direct=$pre.Direct*$scale
            $marketing=$pre.Marketing*$scale
            $tech=$pre.Tech*$scale
            $ga=$pre.Ga*$scale
            $sbc=$pre.Sbc*$scale
            $da=$pre.Da*$scale
            $capex=$pre.Capex*$scale
            $tradeAsset=$pre.TradeAssets*$scale
            $tradeLiability=$pre.TradeLiabilities*$scale
            $operCash=$pre.OperCash*$scale
        }
        $ebit=$revenue-$productTax-$direct-$marketing-$tech-$ga-$sbc-$da
        $interest=Get-Interest $I $C $debt $p
        $taxPaid=Get-CashTax $I $ebit $da $interest $tax $p
        $ni=$ebit-$interest-$taxPaid
        $tradeNet=$operCash+$tradeAsset-$tradeLiability
        $wc=$tradeNet-$wcPrev
        $wcPrev=$tradeNet
        $makerCapital=$q.Flow*[decimal]$C.ExchangeCapital
        $otherInvestment=$makerCapital-$makerCapitalPrev
        $makerCapitalPrev=$makerCapital
        $netInvestment=$capex-$da+$wc+$otherInvestment
        $borrowing=$leverage*$netInvestment
        if ($borrowing -gt 0) {
            $ceiling=Limit-Decimal ($I.OpeningGrossDebt+$I.RevolverAvailable) ([decimal]$C.DebtCeiling[$j])
            $headroom=Floor-Decimal 0 ($ceiling-$debt)
            $borrowing=Limit-Decimal $borrowing $headroom
        }
        if ($borrowing -lt -$debt) { $borrowing=-$debt }
        $debt+=$borrowing
        $owner=$ni-$netInvestment+$borrowing
        $factor*=1+$Rate
        $pv+=$owner/$factor
        $ppeAndInt+=$capex-$da
        # Hold the opening customer-funding difference steady. Additional balances have a matched backing asset.
        $linkedAsset = $I.UserCash * ( ($q.Handle+$q.Flow)/[decimal]58.038326 * [decimal]0.65 + [decimal]0.35 )
        $linkedClaims = $I.UserLiabilities + ($linkedAsset-$I.UserCash)
        $fixedPlusOther = $ppeAndInt+$I.Goodwill+$I.OtherOpAssets+$makerCapital
        $opAssets=$operCash+$tradeAsset+$linkedAsset+$fixedPlusOther
        $opLiab=$tradeLiability+$linkedClaims+$I.OtherOpLiabilities
        $bookEquity+=$ni-$owner
        if ([math]::Abs($opAssets-$opLiab-$debt-$bookEquity) -gt [decimal]0.000000001) {
            throw "Operating balance sheet does not balance for $Id period $p"
        }
        if ($ppeAndInt -lt 0) { throw "Productive assets below zero for $Id period $p" }
        $rows += [pscustomobject]@{
            P=$p; Rev=$revenue; Book=$q.Book; Exchange=$q.Exchange; Casino=$q.Casino; Other=$q.Other
            Handle=$q.Handle; Flow=$q.Flow; GamingTax=$productTax; Direct=$direct
            Marketing=$marketing; Tech=$tech; Ga=$ga; Sbc=$sbc; Da=$da; Ebit=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$taxPaid; NI=$ni; Capex=$capex; WC=$wc; OtherInvestment=$otherInvestment
            Borrow=$borrowing; Owner=$owner; Factor=$factor; PV=$owner/$factor
            OperCash=$operCash; TradeAssets=$tradeAsset; TradeLiabilities=$tradeLiability
            LinkedAssets=$linkedAsset; LinkedClaims=$linkedClaims; FixedPlusOther=$fixedPlusOther
            OtherLiabilities=$I.OtherOpLiabilities; OpAssets=$opAssets; OpLiabilities=$opLiab
            Debt=$debt; Equity=$bookEquity; NOL=$tax.Expire+$tax.Indef; NOLState=$tax.State
        }
    }
    $last=$rows[9]
    $g=$I.Growth
    if ($Rate -le $g) { throw 'Discount rate must exceed perpetual growth' }
    $rOnNew=$Rate
    $longRunTax=$I.FederalRate + $I.StateRate - $I.FederalRate*$I.StateRate
    $terminalRevenue=$last.Rev*(1+$g)
    $terminalEbit=$terminalRevenue*$last.Margin
    $terminalNopat=$terminalEbit*(1-$longRunTax)
    $terminalInterest=Get-Interest $I $C $last.Debt 11
    $terminalNet=($terminalEbit-$terminalInterest)*(1-$longRunTax)-$I.OtherTax
    $terminalInvestment=$g/$rOnNew*$terminalNopat
    $terminalOwner=$terminalNet-$terminalInvestment+$leverage*$terminalInvestment
    $terminalPv=$terminalOwner/($Rate-$g)/$factor
    $unfloored=$pv+$terminalPv+$excess
    [pscustomobject]@{
        Id=$Id; Rows=$rows; Prob=$C.P; Pv=$pv; TerminalPv=$terminalPv; Excess=$excess
        TerminalRev=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest
        TerminalNI=$terminalNet; Return=$rOnNew; TerminalNopat=$terminalNopat; Reinvest=$terminalInvestment
        TerminalBorrow=$leverage*$terminalInvestment; TerminalOwner=$terminalOwner
        Unfloored=$unfloored*1000/$I.Shares; Value=(Floor-Decimal 0 $unfloored)*1000/$I.Shares
    }
}
function Get-Default($I,[decimal]$Rate) {
    $factor=[decimal]1
    for($p=1;$p -le $I.RecoveryPeriod;$p++) { $factor*=1+$Rate }
    $residual=$I.RecoveryGross-$I.RecoveryPrior-$I.RecoveryDebt
    [pscustomobject]@{Id='E'; Prob=[decimal]0.03; Unfloored=$residual*1000/$I.Shares/$factor; Value=(Floor-Decimal 0 $residual)*1000/$I.Shares/$factor }
}
function Get-Weighted($I,[decimal]$Rate) {
    [decimal]$value=0
    foreach($id in $Cases.Keys) {
        $outcome=Get-Outcome $I $id $Rate
        $value += $outcome.Value*$outcome.Prob
    }
    $outcome=Get-Default $I $Rate
    return ($value+$outcome.Value*$outcome.Prob)
}
function Format-Cells([array]$Cells) {
    return (($Cells | ForEach-Object { '{0:F3}' -f $_ }) -join ' | ')
}
[decimal]$knownFactor=1
1..2 | ForEach-Object { $knownFactor *= [decimal]1.10 }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Decimal discount sanity case failed' }
$rate=$Inputs.Treasury+$Inputs.ERP
$start=Get-Opening $Inputs
'Constants r={0:P2}; g={1:P2}; diluted shares m={2:F6}; excess={3:F6}; L={4:P6}; book capital={5:F6}; cash at valuation date={6:F6}; pre-valuation cash movement={7:F6}' -f $rate,$Inputs.Growth,$Inputs.Shares,$start.Excess,$start.Leverage,$start.Capital,$start.Cash,$start.CashBridge
'Opening operating assets, liabilities, gross borrowing, model equity: '+(Format-Cells @($start.OperAssets,$start.OperLiabs,$Inputs.OpeningGrossDebt,$start.Equity))
$sum=[decimal]0
[decimal]$probability=0
foreach($id in $Cases.Keys) {
    $x=Get-Outcome $Inputs $id $rate
    $probability+=$x.Prob
    $sum += $x.Value*$x.Prob
    $low=Get-Outcome $Inputs $id ($rate-[decimal]0.01)
    $high=Get-Outcome $Inputs $id ($rate+[decimal]0.01)
    $unlevered=Get-Outcome $Inputs $id $rate $true
    $fixed=Get-Outcome $Inputs $id $rate $false $true
    'OUT '+$id+' | '+(Format-Cells @($x.Prob,$x.Unfloored,$x.Value,$x.Pv,$x.TerminalPv,$low.Value,$high.Value,$unlevered.Value,$fixed.Value))
    'SIZE '+$id+' | '+(Format-Cells @($x.Rows[0].Rev,$x.Rows[4].Rev,$x.Rows[9].Rev,(($x.Rows[9].Rev/$x.Rows[8].Rev-1)*100),(($x.Rows[4].Rev/$Cases[$id].Ref5-1)*100),(($x.Rows[9].Rev/$Cases[$id].Ref10-1)*100),$x.Rows[9].NOL,$x.Rows[9].NOLState))
    'TERM '+$id+' | '+(Format-Cells @($x.TerminalRev,$x.TerminalEbit,$x.TerminalInterest,$x.TerminalNI,$x.TerminalNopat,$x.Reinvest,$x.TerminalBorrow,$x.TerminalOwner,$x.Rows[9].Factor))
    if ($Tables) {
        'INCOME '+$id+' | P | Sportsbook | Predictions | Casino | Other | Revenue | Gaming tax | Direct | Marketing | Tech | G&A | SBC | D&A | EBIT | Margin % | Interest | Income tax | NI'
        foreach($row in $x.Rows) {
            (''+$row.P)+' | '+(Format-Cells @($row.Book,$row.Exchange,$row.Casino,$row.Other,$row.Rev,$row.GamingTax,$row.Direct,$row.Marketing,$row.Tech,$row.Ga,$row.Sbc,$row.Da,$row.Ebit,($row.Margin*100),$row.Interest,$row.Tax,$row.NI))
        }
        'CASH '+$id+' | P | NI | D&A | Capex | Op WC investment | Other invest | Net borrow | Owner CF | PV'
        foreach($row in $x.Rows) {
            (''+$row.P)+' | '+(Format-Cells @($row.NI,$row.Da,$row.Capex,$row.WC,$row.OtherInvestment,$row.Borrow,$row.Owner,$row.PV))
        }
        'BALANCE '+$id+' | P | Op cash | Trade assets | User assets | Fixed+other | Total assets | Trade liabs | User claims | Other op liabs | Tot op liabs | Debt | Owner equity'
        foreach($row in $x.Rows) {
            (''+$row.P)+' | '+(Format-Cells @($row.OperCash,$row.TradeAssets,$row.LinkedAssets,$row.FixedPlusOther,$row.OpAssets,$row.TradeLiabilities,$row.LinkedClaims,$row.OtherLiabilities,$row.OpLiabilities,$row.Debt,$row.Equity))
        }
    }
}
$x=Get-Default $Inputs $rate
$probability+=$x.Prob
$sum += $x.Value*$x.Prob
if ($probability -ne 1) { throw 'Probabilities must add to one' }
'OUT E | '+(Format-Cells @($x.Prob,$x.Unfloored,$x.Value,0,0,0,0,0,0))
'WEIGHTED | '+(Format-Cells @($sum))
'range key | low parameter | high parameter | low-end weighted value | high-end weighted value | spread'
$ranges = foreach($range in $ResearchRanges) {
    $lo=[ordered]@{}; $hi=[ordered]@{}
    foreach($key in $Inputs.Keys) {
        $lo[$key]=$Inputs[$key]
        $hi[$key]=$Inputs[$key]
    }
    $lo[$range.Key]=[decimal]$range.Initial
    $hi[$range.Key]=[decimal]$range.End
    $loVal=Get-Weighted $lo $rate
    $hiVal=Get-Weighted $hi $rate
    [pscustomobject]@{Key=$range.Key; Low=$lo[$range.Key]; High=$hi[$range.Key]; LowValue=$loVal; HighValue=$hiVal; Spread=[math]::Abs($hiVal-$loVal)}
}
$ranges | Sort-Object Spread -Descending | ForEach-Object {
    $_.Key+' | '+(Format-Cells @($_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Spread))
}




