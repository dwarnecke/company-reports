param([switch]$SummaryOnly)

# All monetary inputs and outputs are USD billions except filed EUR inputs and per-ADS outputs.
$fx = 1.0801d
$rf = .0508d
$erp = .0462d
$shares = 1.149683604d
$date = '2026-12-04'
$base = @{
    G=.035d; R=.14d; CorePrice=0d; NewLogos=0d; Migration=1d; PaidAI=1d
    CloudCost=0d; RD=0d; Sales=0d; Tax=0d; Capex=0d; DA=0d; Deferred=0d
    MA=1d; Contract=0d; Rate=.0425d; Venture=.75d; Stub=.45d; MinCash=1.60d
    TechWolf=.20d; Sbc=0d; Service=0d; CustomerCash=.15d; Receivables=0d; Minor=.01d
}
$ranges = [ordered]@{
    G=@(.025d,.041d); R=@(.115d,.18d); CorePrice=@(-.018d,.022d)
    NewLogos=@(-.026d,.031d); Migration=@(.70d,1.22d); PaidAI=@(.50d,1.40d)
    CloudCost=@(-.035d,.05d); RD=@(-.016d,.023d); Sales=@(-.028d,.026d)
    Tax=@(-.025d,.025d); Capex=@(-.005d,.011d); DA=@(-.004d,.007d)
    Deferred=@(-.05d,.04d); MA=@(.60d,1.60d); Contract=@(-.035d,.035d)
    Rate=@(.0323d,.06d); Venture=@(.55d,.90d); Stub=@(.25d,.65d)
    MinCash=@(1.20d,2.50d); TechWolf=@(.05d,.45d); Sbc=@(-.007d,.010d)
    Service=@(-.045d,.035d); CustomerCash=@(0d,.35d); Receivables=@(-.026d,.030d)
    Minor=@(.002d,.024d)
}
# Q3 2026 statement and slide 26. Lease operating classification uses H1 lease carrying amount.
$q3 = @{Debt=8.550d; NetLiquidity=2.213d; Equity=46.461d; Nci=.513d; AR=7.139d;
    AP=3.003d; Deferred=8.371d; PPE=4.549d; Lease=1.735d; Intangible=34.012d;
    ContractCost=5.25d; Venture=6.716d}
# FY26 estimates. Rows are private core, public core, adjacent cloud, data/workflow, licenses, support, all service revenue.
# A modeled split of reported 9M and projected Q4 cloud establishes the private/public/adjacent perimeters.
$nine26 = @(10.95d,4.49d,2.249d,1.222d,.395d,7.342d,3.055d)
$four26 = @(4.48d,1.16d,.80d,.44d,.50d,2.40d,1.18d)
$startingUnits = @{Private=16d; Public=42d; Legacy=25d; Staff=16.5d; Util=.74d}
$supportEndStubDays = 27d
$quarterDays = 92d
$buybackAfterQ3Eur = .53139966131d
$q4FcfEur = 10d - 7.968d
$prefade = 5

# Scenario input triplets refer to anniversary years 1, 5 and 10. Net logos exclude migrations.
$cases = [ordered]@{
    A=@{Name='Cloud Continuity'; P=.55d; Moat=$true; Anchor=@(68d,95d);
        Mig=@(.18d,.18d,.10d); Exit=@(.035d,.035d,.04d); Private=@(.055d,.048d,.037d); Public=@(.09d,.085d,.045d);
        Price=@(.035d,.036d,.015d); Attach=@(.02d,.02d,0d); Data=@(.15d,.105d,.045d); AI=0d;
        Staff=@(.012d,.02d,.012d); Util=@(.735d,.76d,.76d); License=@(-.12d,-.09d,-.04d);
        Cloud=@(.256d,.248d,.235d); RevenueLegacy=@(.114d,.12d,.13d); Service=@(.772d,.745d,.73d);
        RD=@(.18d,.168d,.165d); Sales=@(.224d,.198d,.188d); HQ=@(.043d,.041d,.04d);
        Capex=@(.022d,.023d,.024d); DA=@(.025d,.026d,.026d); MA=@(.015d,.011d,.009d);
        Contract=.188d; Bill=.235d; AR=.151d; RiskAdd=0d}
    B=@{Name='Workflow Platform'; P=.20d; Moat=$true; Anchor=@(78d,124d);
        Mig=@(.19d,.20d,.09d); Exit=@(.030d,.03d,.04d); Private=@(.064d,.07d,.024d); Public=@(.10d,.10d,.042d);
        Price=@(.04d,.040d,.014d); Attach=@(.023d,.028d,.005d); Data=@(.16d,.12d,.043d); AI=1d;
        Staff=@(.024d,.034d,.015d); Util=@(.735d,.773d,.776d); License=@(-.135d,-.105d,-.05d);
        Cloud=@(.260d,.260d,.260d); RevenueLegacy=@(.116d,.125d,.135d); Service=@(.78d,.75d,.728d);
        RD=@(.186d,.183d,.1775d); Sales=@(.225d,.203d,.195d); HQ=@(.045d,.042d,.04d);
        Capex=@(.025d,.032d,.030d); DA=@(.026d,.028d,.031d); MA=@(.026d,.027d,.014d);
        Contract=.191d; Bill=.221d; AR=.160d; RiskAdd=0d}
    C=@{Name='Core Unbundling'; P=.15d; Moat=$false; Anchor=@(49d,51d);
        Mig=@(.157d,.098d,.042d); Exit=@(.05d,.10d,.09d); Private=@(.039d,-.026d,.012d); Public=@(.075d,.025d,.035d);
        Price=@(.024d,.002d,.015d); Attach=@(.005d,-.035d,0d); Data=@(.105d,.015d,.038d); AI=0d;
        Staff=@(.004d,-.026d,.006d); Util=@(.72d,.685d,.713d); License=@(-.15d,-.14d,-.085d);
        Cloud=@(.26d,.286d,.276d); RevenueLegacy=@(.12d,.148d,.155d); Service=@(.785d,.822d,.797d);
        RD=@(.182d,.192d,.173d); Sales=@(.229d,.246d,.224d); HQ=@(.045d,.053d,.047d);
        Capex=@(.021d,.021d,.021d); DA=@(.025d,.026d,.025d); MA=@(.016d,.011d,.007d);
        Contract=.175d; Bill=.178d; AR=.175d; RiskAdd=.0125d}
    D=@{Name='Maintenance Bypass'; P=.09d; Moat=$true; Anchor=@(55d,69d);
        Mig=@(.125d,.097d,.067d); Exit=@(.064d,.098d,.075d); Private=@(.038d,.024d,.026d); Public=@(.073d,.065d,.043d);
        Price=@(.028d,.020d,.018d); Attach=@(.01d,.00d,.005d); Data=@(.12d,.065d,.045d); AI=0d;
        Staff=@(.004d,.006d,.009d); Util=@(.72d,.718d,.735d); License=@(-.107d,-.10d,-.065d);
        Cloud=@(.259d,.270d,.251d); RevenueLegacy=@(.117d,.15d,.147d); Service=@(.777d,.794d,.759d);
        RD=@(.179d,.180d,.170d); Sales=@(.225d,.220d,.205d); HQ=@(.044d,.047d,.042d);
        Capex=@(.022d,.023d,.023d); DA=@(.025d,.025d,.025d); MA=@(.013d,.009d,.008d);
        Contract=.18d; Bill=.212d; AR=.16d; RiskAdd=.005d}
}
$distressYear = 5

function Phase($points, [int]$year) {
    if ($year -le 5) { return [decimal]$points[0] + ($points[1] - $points[0]) * ($year - 1) / 4 }
    return [decimal]$points[1] + ($points[2] - $points[1]) * ($year - 5) / 5
}

function Get-Baseline($inputs) {
    $cashAndShort = ($q3.Debt + $q3.NetLiquidity) * $fx
    $debt = $q3.Debt * $fx
    $ventureBook = $q3.Venture * $fx
    $excessAtQ3 = $cashAndShort - $inputs.MinCash - $inputs.CustomerCash
    $capital = $q3.Equity * $fx + $debt - $excessAtQ3 - $ventureBook
    $ppe = ($q3.PPE - $q3.Lease) * $fx
    $intang = $q3.Intangible * $fx
    $contract = $q3.ContractCost * $fx
    $other = $capital - $ppe - $intang - $contract - $inputs.MinCash - ($q3.AR - $q3.AP - $q3.Deferred) * $fx
    $stubCash = ($q4FcfEur * $inputs.Stub - $buybackAfterQ3Eur) * $fx - $inputs.TechWolf
    return @{
        Debt=$debt; Capital=$capital; L=$debt/$capital; Excess=$excessAtQ3 + $ventureBook * $inputs.Venture + $stubCash;
        Ppe=$ppe; Intang=$intang+$inputs.TechWolf; Contract=$contract; Other=$other; AR=$q3.AR*$fx; AP=$q3.AP*$fx;
        Deferred=$q3.Deferred*$fx; Nci=$q3.Nci*$fx; StubCash=$stubCash;
        Equity=$capital+$inputs.TechWolf-$debt-$q3.Nci*$fx
    }
}

function Invoke-Outcome($scenario, $inputs, [decimal]$rate, [bool]$borrow, [bool]$hold) {
    $initial = Get-Baseline $inputs
    $leverage = if ($borrow) { $initial.L } else { 0d }
    $baseFY = for ($i=0; $i -lt 7; $i++) { ($nine26[$i]+$four26[$i]) * $fx }
    $tail = for ($i=0; $i -lt 7; $i++) { ($four26[$i]/($nine26[$i]+$four26[$i])) * $supportEndStubDays / $quarterDays }
    $fyPrior = $baseFY
    $private = $startingUnits.Private
    $public = $startingUnits.Public
    $legacy = $startingUnits.Legacy
    $staff = $startingUnits.Staff
    $privateSpend = $baseFY[0] / $private
    $publicSpend = $baseFY[1] / $public
    $legacySpend = $baseFY[5] / $legacy
    $billRate = $baseFY[6] / ($staff * $startingUnits.Util)
    $attach = $baseFY[2] / ($baseFY[0] + $baseFY[1])
    $dataCloud = $baseFY[3]
    $lastRevenue = 0d
    foreach ($amount in $baseFY) { $lastRevenue += $amount }
    $baseRevenue = $lastRevenue
    $opexDebt = $initial.Debt
    $common = $initial.Equity
    $oldWc = $inputs.MinCash + $initial.AR + $initial.Other - $initial.AP - $initial.Deferred
    $contract = $initial.Contract
    $ppe = $initial.Ppe
    $intang = $initial.Intang
    $discount = 1d
    $pv = 0d
    $at5 = $null
    $rows = for ($year=1; $year -le 10; $year++) {
        $mature = ([decimal]$year - 1) / 9
        $migration = $legacy * (Phase $scenario.Mig $year) * $inputs.Migration
        $exit = $legacy * (Phase $scenario.Exit $year)
        $legacy -= $migration + $exit
        $private = $private * (1 + (Phase $scenario.Private $year) + $inputs.NewLogos * $mature) + .73d * $migration
        $public = $public * (1 + (Phase $scenario.Public $year) + $inputs.NewLogos * $mature) + .27d * $migration
        $priceIncrease = (Phase $scenario.Price $year) + $inputs.CorePrice * $mature
        $privateSpend *= 1 + $priceIncrease
        $publicSpend *= 1 + $priceIncrease * .85d
        $legacySpend *= 1.02d
        $attach *= 1 + (Phase $scenario.Attach $year)
        $dataCloud *= 1 + (Phase $scenario.Data $year)
        # B public/third-party paid workflow accounts in thousands times USD millions per account.
        $paidAi = $scenario.AI * $inputs.PaidAI * (Phase @(.9d,17d,36d) $year) * (Phase @(.20d,.25d,.29d) $year)
        $staff *= 1 + (Phase $scenario.Staff $year)
        $billRate *= 1.025d
        $licenses = $fyPrior[4] * (1 + (Phase $scenario.License $year))
        $core = $private * $privateSpend + $public * $publicSpend
        $fy = @(($private * $privateSpend), ($public * $publicSpend), ($attach * $core), ($dataCloud + $paidAi), $licenses, ($legacy * $legacySpend), ($staff * (Phase $scenario.Util $year) * $billRate))
        $revenueParts = for ($i=0; $i -lt 7; $i++) { $fy[$i] * (1 - $tail[$i]) + $fyPrior[$i] * $tail[$i] }
        $fyPrior = $fy
        $cloud = $revenueParts[0] + $revenueParts[1] + $revenueParts[2] + $revenueParts[3]
        $support = $revenueParts[5]
        $soldLegacy = $support + $revenueParts[4]
        $service = $revenueParts[6]
        $atsServices = $service * .073d
        $coreServices = $service - $atsServices
        $revenue = $cloud + $soldLegacy + $service
        $growth = $revenue / $lastRevenue - 1
        $cloudCost = $cloud * ((Phase $scenario.Cloud $year) + $inputs.CloudCost * $mature)
        $legacyCost = $soldLegacy * (Phase $scenario.RevenueLegacy $year)
        $serviceCost = $service * ((Phase $scenario.Service $year) + $inputs.Service * $mature)
        $rd = $revenue * ((Phase $scenario.RD $year) + $inputs.RD * $mature)
        $sales = $revenue * ((Phase $scenario.Sales $year) + $inputs.Sales * $mature)
        $hq = $revenue * (Phase $scenario.HQ $year)
        # SBC is embedded in these cost ratios. Only a sensitivity deviation adjusts EBIT.
        $sbc = $revenue * (.039d - .007d * $mature + $inputs.Sbc * $mature)
        $ebit = $revenue - $cloudCost - $legacyCost - $serviceCost - $rd - $sales - $hq - $revenue * $inputs.Sbc * $mature
        $capex = $revenue * ((Phase $scenario.Capex $year) + $inputs.Capex * $mature)
        $da = $revenue * ((Phase $scenario.DA $year) + $inputs.DA * $mature)
        $cashMin = $inputs.MinCash * $revenue / $baseRevenue
        $ar = $revenue * ((.158d * (1-$mature) + $scenario.AR*$mature) + $inputs.Receivables*$mature)
        $ap = ($cloudCost + $legacyCost + $serviceCost) * .277d
        $deferred = $cloud * ((.234d * (1-$mature) + $scenario.Bill*$mature) + $inputs.Deferred*$mature) + .20d * $soldLegacy
        $other = $initial.Other * $revenue / $baseRevenue
        $wc = $cashMin + $ar + $other - $ap - $deferred
        if ($hold -and $year -gt $prefade) {
            $ebit = $at5.Margin * $revenue
            $capex = $at5.Capex / $at5.Revenue * $revenue
            $da = $at5.DA / $at5.Revenue * $revenue
            $wc = $at5.WC / $at5.Revenue * $revenue
            $other = $wc - $cashMin - $ar + $ap + $deferred
        }
        $wcInvestment = $wc - $oldWc
        $taxRate = (Phase @(.287d,.276d,.270d) $year) + $inputs.Tax
        $debtRate = $inputs.Rate + $scenario.RiskAdd * $mature
        $interest = $opexDebt * $debtRate
        $ebt = $ebit - $interest
        $tax = $ebt * $taxRate
        $net = ($ebt - $tax) * (1 - $inputs.Minor)
        $targetContract = $cloud * ((.199d * (1-$mature) + $scenario.Contract * $mature) + $inputs.Contract*$mature)
        $contractNet = $targetContract - $contract
        $acq = $revenue * (Phase $scenario.MA $year) * $inputs.MA
        $otherInvestment = $contractNet + $acq
        $investment = $capex - $da + $wcInvestment + $otherInvestment
        $newDebt = $leverage * $investment
        $owner = $net - $investment + $newDebt
        $discount /= 1 + $rate
        $present = $owner * $discount
        $pv += $present
        # D&A allocation is a roll-forward convention. Capex mostly goes to equipment and acquired spend to intangibles.
        $ppe += .88d * $capex - .58d * $da
        $intang += .12d * $capex - .42d * $da + $acq
        $common += $net - $owner
        $endDebt = $opexDebt + $newDebt
        $capital = $wc + $targetContract + $ppe + $intang
        $balance = $capital - $endDebt - $common - $initial.Nci
        if ([math]::Abs($balance) -gt .00000001d) { throw "Balance sheet failed in period $year`: $balance" }
        $row = [pscustomobject]@{
            Y=$year; Revenue=$revenue; Growth=$growth; Private=$revenueParts[0]; Public=$revenueParts[1]; AddOn=$revenueParts[2]; Data=$revenueParts[3];
            Cloud=$cloud; Lic=$revenueParts[4]; Support=$support; ATS=$cloud+$soldLegacy+$atsServices; Service=$coreServices;
            CloudCost=$cloudCost; LegacyCost=$legacyCost; ServiceCost=$serviceCost; RD=$rd; Sales=$sales; HQ=$hq; SBC=$sbc;
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; Net=$net; DA=$da; Capex=$capex; WCI=$wcInvestment;
            ContractInv=$contractNet; MA=$acq; OtherInv=$otherInvestment; Investment=$investment; Borrow=$newDebt; Owner=$owner; PV=$present;
            Cash=$cashMin; AR=$ar; AP=$ap; Def=$deferred; OtherWC=$other; WC=$wc; Contract=$targetContract; PPE=$ppe; Intang=$intang;
            Capital=$capital; Debt=$endDebt; Common=$common; NCI=$initial.Nci; Check=$balance; TaxRate=$taxRate; DebtRate=$debtRate;
            PrivateUnits=$private; PublicUnits=$public; LegacyUnits=$legacy; Staff=$staff; PaidAI=$paidAi;
            Fiscal=$fy; PctTail=$tail
        }
        if ($year -eq $prefade) { $at5=$row }
        $oldWc = $wc
        $opexDebt = $endDebt
        $contract = $targetContract
        $lastRevenue = $revenue
        $row
    }
    $last = $rows[-1]
    $g = $inputs.G
    $return = if ($scenario.Moat) { $inputs.R } else { $rate }
    $termRevenue = $last.Revenue * (1 + $g)
    $termEbit = $termRevenue * $last.Margin
    $termNopat = $termEbit * (1 - $last.TaxRate)
    $termInterest = $last.Debt * $last.DebtRate
    $termNet = ($termNopat - $termInterest * (1 - $last.TaxRate)) * (1 - $inputs.Minor)
    $termInvestment = $g / $return * $termNopat
    $termCapex = $last.Capex * (1 + $g)
    $termDA = $last.DA * (1 + $g)
    $termWCI = $last.WC * $g
    $termOther = $termInvestment - $termCapex + $termDA - $termWCI
    $termBorrow = $leverage * $termInvestment
    $termOwner = $termNet - $termInvestment + $termBorrow
    $tv = $termOwner / ($rate - $g)
    $pvtv = $tv * $discount
    $unfloored = ($pv + $pvtv + $initial.Excess) / $shares
    return [pscustomobject]@{Rows=$rows; Base=$initial; R=$return; PV=$pv; TV=$tv; PVTV=$pvtv; Excess=$initial.Excess;
        TermRev=$termRevenue; TermEBIT=$termEbit; TermNOPAT=$termNopat; TermNet=$termNet; TermInterest=$termInterest;
        TermInv=$termInvestment; TermBorrow=$termBorrow; TermOwner=$termOwner; Reinvest=$g/$return;
        TermCapex=$termCapex; TermDA=$termDA; TermWCI=$termWCI; TermOther=$termOther;
        Raw=$unfloored; PerShare=[math]::Max($unfloored,0d); Discount=$discount; BaseFY=$baseFY}
}

# Distressed realizations as fractions of the September carrying amounts, USD billions via the fixed FX rate.
function Get-Distress([decimal]$rate) {
    $recovery = .25d * (($q3.Debt+$q3.NetLiquidity)*$fx) + .42d*$q3.AR*$fx + .45d*$q3.Venture*$fx +
        .35d*($q3.PPE-$q3.Lease)*$fx + .35d*2.796d*$fx + 1.5d
    $senior = ($q3.Debt + $q3.Lease + $q3.AP + .737d + 2.152d)*$fx + 2d
    $df = 1d
    for ($period=1; $period -le $distressYear; $period++) { $df /= 1 + $rate }
    $common = ($recovery - $senior) / $shares * $df
    return @{Gross=$recovery; Claims=$senior; Raw=$common; PerShare=[math]::Max($common,0d)}
}

function Get-Weighted($inputs, [decimal]$rate, [bool]$borrow=$true, [bool]$hold=$false) {
    $result = [ordered]@{}
    $weighted = 0d
    $probability = .01d
    foreach ($entry in $cases.GetEnumerator()) {
        $outcome = Invoke-Outcome $entry.Value $inputs $rate $borrow $hold
        $result[$entry.Key]=$outcome
        $weighted += $entry.Value.P*$outcome.PerShare
        $probability += $entry.Value.P
    }
    if ($probability -ne 1d) { throw 'Probabilities must sum exactly to one' }
    $result['E'] = Get-Distress $rate
    $result['Weighted'] = $weighted + .01d * $result['E'].PerShare
    return $result
}

if (121d / (1.1d*1.1d) -ne 100d -or 100d*$fx -ne 108.01d) { throw 'Known calculation failed' }
$rate = $rf + $erp
$results = Get-Weighted $base $rate
$opening = Get-Baseline $base
'Discount={0:P2}; L={1:P4}; excess={2:N4}; IC={3:N4}; debt={4:N4}; after-Q3 excess movement={5:N4}; shares={6:N9}; date={7}' -f $rate,$opening.L,$opening.Excess,$opening.Capital,$opening.Debt,$opening.StubCash,$shares,$date
'Opening: Cash {0:N3}; AR {1:N3}; AP {2:N3}; billings {3:N3}; other WC {4:N3}; contract assets {5:N3}; PPE {6:N3}; intang {7:N3}; common {8:N3}; NCI {9:N3}' -f $base.MinCash,$opening.AR,$opening.AP,$opening.Deferred,$opening.Other,$opening.Contract,$opening.Ppe,$opening.Intang,$opening.Equity,$opening.Nci

function Write-Table($rows, $names) {
    '| ' + ($names -join ' | ') + ' |'
    '| ' + (($names | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($line in $rows) {
        $values = foreach ($name in $names) {
            if ($name -eq 'Y') { $line.$name }
            elseif ($name -in @('Margin','Growth')) { '{0:P1}' -f $line.$name }
            else { '{0:N2}' -f $line.$name }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}

foreach ($item in $cases.GetEnumerator()) {
    $value = $results[$item.Key]
    $last = $value.Rows[-1]
    $fifth = $value.Rows[4]
    if ([math]::Abs($last.Growth-$base.G) -gt .02d) { Write-Warning "Review terminal growth transition for $($item.Key)" }
    if ([math]::Abs($fifth.Revenue/$item.Value.Anchor[0]-1) -gt .25d -or [math]::Abs($last.Revenue/$item.Value.Anchor[1]-1) -gt .25d) { Write-Warning "Revenue anchor needs review for $($item.Key)" }
    '[{0}] value {1:N2} raw {2:N2}; P5 {3:N2} vs {4:N0}; P10 {5:N2} vs {6:N0}; P10 growth {7:P2}; margin {8:P2}; PV {9:N2}; PVTV {10:N2}; R {11:P2}; reinvest {12:P2}' -f $item.Key,$value.PerShare,$value.Raw,$fifth.Revenue,$item.Value.Anchor[0],$last.Revenue,$item.Value.Anchor[1],$last.Growth,$last.Margin,$value.PV,$value.PVTV,$value.R,$value.Reinvest
    'Terminal: Rev {0:N3}; EBIT {1:N3}; NOPAT {2:N3}; interest {3:N3}; common NI {4:N3}; investment {5:N3}; borrowing {6:N3}; owner CF {7:N3}; TV {8:N3}; df {9:N8}' -f $value.TermRev,$value.TermEBIT,$value.TermNOPAT,$value.TermInterest,$value.TermNet,$value.TermInv,$value.TermBorrow,$value.TermOwner,$value.TV,$value.Discount
    'Terminal investment split: cash capex {0:N3}; D&A {1:N3}; WC investment {2:N3}; residual other economic reinvestment {3:N3}' -f $value.TermCapex,$value.TermDA,$value.TermWCI,$value.TermOther
    if (!$SummaryOnly) {
        Write-Table $value.Rows @('Y','ATS','Service','Revenue','Growth','EBIT','Margin','Interest','Tax','Net','DA','Capex','WCI','OtherInv','Borrow','Owner','PV')
        Write-Table $value.Rows @('Y','WC','Contract','PPE','Intang','Capital','Debt','Common','NCI','Check')
        'Revenue substreams and annual operating expenses:'
        Write-Table $value.Rows @('Y','Private','Public','AddOn','Data','Lic','Support','CloudCost','LegacyCost','ServiceCost','RD','Sales','HQ','SBC')
        'Working capital and other reinvestment detail:'
        Write-Table $value.Rows @('Y','Cash','AR','AP','Def','OtherWC','ContractInv','MA','Investment')
        'FY27 revenue components: ' + (($value.Rows[0].Fiscal | ForEach-Object { '{0:N3}' -f $_ }) -join ', ')
    }
}
'E liquidation gross {0:N3}; claims {1:N3}; unfloored {2:N2}; floor {3:N2}' -f $results.E.Gross,$results.E.Claims,$results.E.Raw,$results.E.PerShare
'WEIGHTED {0:N4}' -f $results.Weighted

$down = Get-Weighted $base ($rate-.01d)
$up = Get-Weighted $base ($rate+.01d)
$allEquity = Get-Weighted $base $rate $false
$holdRatios = Get-Weighted $base $rate $true $true
'| ID | r minus 100bp | r plus 100bp | No net borrowing | P5 ratios |'
'|---|---:|---:|---:|---:|'
foreach ($id in @('A','B','C','D','E')) {
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} |' -f $id,$down[$id].PerShare,$up[$id].PerShare,$allEquity[$id].PerShare,$holdRatios[$id].PerShare
}

$sweep = foreach ($item in $ranges.GetEnumerator()) {
    $low=$base.Clone(); $high=$base.Clone()
    $low[$item.Key]=$item.Value[0]; $high[$item.Key]=$item.Value[1]
    $lo=(Get-Weighted $low $rate).Weighted
    $hi=(Get-Weighted $high $rate).Weighted
    [pscustomobject]@{Name=$item.Key; Base=$base[$item.Key]; Low=$item.Value[0]; High=$item.Value[1]; LowValue=$lo; HighValue=$hi; Width=[math]::Abs($hi-$lo)}
}
'| Input | Base | Low | High | Weighted low input | Weighted high input | Spread |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($item in ($sweep | Sort-Object Width -Descending)) {
    '| {0} | {1} | {2} | {3} | {4:N2} | {5:N2} | {6:N2} |' -f $item.Name,$item.Base,$item.Low,$item.High,$item.LowValue,$item.HighValue,$item.Width
}



