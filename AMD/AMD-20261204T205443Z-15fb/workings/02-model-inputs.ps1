# AMD valuation-date and forecast inputs, USD billions unless described otherwise.
$Treasury = [decimal]'0.0508'
$Erp = [decimal]'0.0462'
$Growth = [decimal]'0.035'
$Shares = [decimal]'1.681783776'
$FaceDebt = [decimal]'7.125'
$BookDebt = [decimal]'7.079'
$BaseCoupon = [decimal]'0.32639125'
$NewCoupon = [decimal]'0.0575'
$Maturity = @{2='.625';3='1.250';4='.750';5='1.500';6='.500';7='1.000';10='1.000'}
$MaturityCoupon = @{2='.04319';3='.046';4='.02375';5='.05';6='.03924';7='.0525';10='.055'}
$MinCash = [decimal]'2.4'
$SeptemberCash = [decimal]'15.776'
$ExtraLiquid = [decimal]'.248'
$WarrantLiability = [decimal]'1.2'
$September = @{AR='9.209'; Inv='11.463'; Pre='3.023'; AP='7.756'; Acc='6.730'; PPE='3.929'; Int='15.101'; Good='25.470'; OtherAssets='10.841'; OtherLiab='3.658'}
$PostQuarter = @{OctEquity='1'; TaalasCash='1.25'; TaalasStock='.25'; WorldLabsStock='8.2'; Q4Capex='.8'; Q4DA='1.15'; Q4EBIT='4.50'; Q4WC='1.2'; Q4Tax='.154'}
$Q4Revenue = [decimal[]]('12.4','3.02','.62','.96') # DC, Client, Gaming, Embedded
$FY27Q4Share = [decimal[]]('.29','.28','.31','.25')
$Q4PreValuation = [decimal]69 / [decimal]91
$Q4PostValuation = [decimal]22 / [decimal]91
$FY27Excluded = [decimal]21 / [decimal]91
$SepOtherNet = [decimal]$September.OtherAssets - [decimal]$September.OtherLiab
$SepWC = [decimal]$September.AR + [decimal]$September.Inv + [decimal]$September.Pre - [decimal]$September.AP - [decimal]$September.Acc
$SepIC = $MinCash + $SepWC + [decimal]$September.PPE + [decimal]$September.Int + [decimal]$September.Good + $SepOtherNet - $ExtraLiquid
$Leverage = $FaceDebt / $SepIC
$CashRateStart = [decimal]'.158'
$CashRateEnd = [decimal]'.18'
$TaxBenefits = [decimal[]]('.075','.065','.050','.035','.020')
$WarrantYr = 4
$StartGpuScale = [decimal]1
$StartGpuPrice = [decimal]1
$StartGpuCostShift = [decimal]0
$StartOpexShift = [decimal]0

# Node TAM millions, AMD host attach, sockets per node, CPU ASP USD thousands,
# accelerator-equipped nodes millions, accelerator packages per such node,
# accelerator ASP and incremental system content per package USD thousands,
# PC TAM millions, Ryzen attach, Ryzen ASP USD thousands,
# console units millions and ASP USD thousands, Radeon units millions and ASP USD thousands,
# embedded programs, thousand units per program, USD per unit.
$CommonP1 = '19 .25 1.20 3.40 .46 5.4 10.10 .80 227 .27 .196 28 .079 7 .30 2000 7.5 310'
$Drivers = @{
 A = @{
  5='24 .27 1.25 3.50 1.12 5.54 11.50 2.00 285 .30 .218 41 .101 12 .355 2450 8.6 332'
  10='36 .27 1.25 3.55 1.80 5.95 11.40 1.90 332 .33 .235 42 .104 15 .392 2850 9 351'
  14='46 .26 1.24 3.76 2.50 6.15 11.12 2.00 365 .332 .252 49 .109 16 .410 3240 9.5 365'
  20='57 .25 1.23 3.95 3.20 6.30 10.80 2.00 416 .33 .284 53 .116 18 .443 3810 10.2 393'
 }
 B = @{
  5='22 .25 1.23 3.50 .70 5.28 10.80 .80 275 .27 .190 38 .095 10 .330 2275 8.1 325'
  10='31 .24 1.24 3.85 1.12 5.54 10.30 .90 309 .30 .218 42 .095 10.5 .36 2350 8.8 338'
  14='39 .24 1.23 3.98 1.43 5.74 10.10 .91 340 .30 .236 46 .099 12 .373 2630 9.1 352'
  20='48 .24 1.22 4.20 1.77 5.85 10.00 .90 384 .30 .266 52 .106 13.5 .412 3050 9.8 375'
 }
 C = @{
  5='20 .23 1.23 4.0 .30 4.67 9.60 .60 271 .25 .185 37 .095 9 .33 2000 8 313'
  8='25 .22 1.24 4.22 .37 4.83 9.86 .57 290 .278 .200 40 .095 10 .342 2230 8.5 333'
  10='28 .22 1.25 4.40 .40 5 10 .55 301 .29 .210 42 .095 10.5 .35 2320 8.85 341'
 }
 D = @{
  5='21 .15 1.20 3.50 .58 5.52 10.80 .70 270 .17 .154 36 .092 8 .33 1800 7.6 292'
  8='25 .129 1.20 3.50 .83 5.85 10.62 .76 290 .143 .159 39 .091 8 .35 1980 8.2 300'
  10='28 .12 1.20 3.50 .90 6 10.50 .80 305 .13 .163 40 .09 8 .36 2030 8.4 301'
 }
 E = @{
  2='19 .10 1.20 3.20 .095 4.4 10.2 .4 208 .132 .15 24 .088 5 .32 1560 7 275'
  3='19 .105 1.20 3.20 .104 4.5 10.2 .4 222 .143 .15 26 .088 5.3 .32 1640 7 275'
  5='20 .13 1.23 3.20 .16 4.56 10.20 .40 270 .17 .155 36 .09 8 .33 1690 7 255'
  8='25 .141 1.22 3.45 .24 4.96 10.4 .46 288 .194 .163 36 .09 7.7 .32 1880 8 292'
  10='28 .145 1.22 3.55 .26 5 10.5 .5 302 .205 .17 36 .09 7 .32 2000 8.3 301'
 }
 G = @{
  5='19 .24 1.22 3.90 .26 4.62 10.50 .55 271 .25 .185 37 .095 9 .33 2000 8 313'
  8='24 .232 1.23 4.05 .36 4.72 10.38 .57 290 .267 .198 40 .095 10 .345 2050 8.4 321'
  10='27 .225 1.23 4.20 .39 4.87 10.30 .60 300 .28 .208 42 .095 10.2 .35 2160 8.55 325'
 }
}

# Probability, duration, pre-fade year, terminal R (0 means r), and aggregate warrant claim (million units).
# Cash variable cost percentages at pre-fade and last (CPU, GPU, network/rack, client, console, Radeon, embedded).
# Aggregate R&D, SG&A, SBC percentages at pre-fade and last. Percentages exclude modeled D&A.
# Receivable, inventory, payable days, prepayments and other current liabilities as revenue fractions.
# Last inputs are physical base capex, workload-weighted lab capex, and other-investment fraction.
$Profiles = @{
 A=@{Name='Merchant Platform'; Prob='.25'; Years=20; Pre=14; Return='.16'; Warrants='210'; CostPre='.377 .493 .785 .445 .69 .54 .355'; CostEnd='.398 .522 .805 .46 .70 .56 .37'; OpPre='.112 .065 .026'; OpEnd='.117 .070 .030'; WcPre='61 158 115 .048 .126'; WcEnd='62 151 112 .044 .125'; CapPre='.021 .025 .007'; CapEnd='.020 .020 .005'; Loss='.35 .6 .35 .25 .18'; Add='.85 1.15 .8 .35 .20'}
 B=@{Name='Competitive Multisourcing'; Prob='.35'; Years=20; Pre=14; Return='.13'; Warrants='128'; CostPre='.425 .569 .84 .484 .72 .58 .374'; CostEnd='.445 .594 .86 .50 .73 .60 .39'; OpPre='.125 .073 .032'; OpEnd='.131 .077 .035'; WcPre='61 163 115 .049 .126'; WcEnd='62 156 111 .046 .125'; CapPre='.021 .021 .006'; CapEnd='.020 .017 .005'; Loss='.4 .85 .50 .32 .20'; Add='.80 1.0 .7 .32 .16'}
 C=@{Name='Closed Stacks'; Prob='.15'; Years=10; Pre=7; Return='.12'; Warrants='35'; CostPre='.453 .641 .89 .519 .74 .62 .393'; CostEnd='.465 .666 .90 .525 .75 .63 .400'; OpPre='.138 .077 .036'; OpEnd='.131 .075 .034'; WcPre='64 171 111 .054 .126'; WcEnd='61 156 107 .046 .126'; CapPre='.022 .023 .007'; CapEnd='.020 .015 .004'; Loss='.48 1.25 1.10 .66 .36'; Add='.70 .80 .58 .25 .10'}
 D=@{Name='Compatibility Break'; Prob='.08'; Years=10; Pre=7; Return='0'; Warrants='90'; CostPre='.507 .585 .865 .58 .74 .629 .406'; CostEnd='.525 .612 .88 .60 .75 .64 .409'; OpPre='.152 .081 .037'; OpEnd='.149 .080 .036'; WcPre='65 167 112 .055 .123'; WcEnd='62 156 109 .050 .124'; CapPre='.023 .024 .007'; CapEnd='.021 .020 .005'; Loss='.42 .93 .62 .40 .24'; Add='.75 .95 .65 .30 .12'}
 E=@{Name='Foundry Disruption'; Prob='.04'; Years=10; Pre=7; Return='0'; Warrants='12'; CostPre='.505 .613 .884 .55 .74 .64 .420'; CostEnd='.493 .599 .875 .53 .74 .62 .409'; OpPre='.158 .089 .036'; OpEnd='.140 .082 .034'; WcPre='61 184 93 .059 .118'; WcEnd='62 166 104 .053 .122'; CapPre='.022 .026 .009'; CapEnd='.021 .020 .006'; Loss='.5 1.6 1.25 .70 .33'; Add='.85 1.25 1.10 .80 .41'}
 G=@{Name='Capacity Retrenchment'; Prob='.10'; Years=10; Pre=7; Return='.12'; Warrants='37'; CostPre='.450 .620 .905 .52 .74 .63 .395'; CostEnd='.463 .646 .91 .526 .75 .64 .402'; OpPre='.144 .079 .036'; OpEnd='.139 .077 .034'; WcPre='63 174 109 .057 .125'; WcEnd='60 156 106 .046 .125'; CapPre='.022 .023 .006'; CapEnd='.020 .016 .004'; Loss='.45 1.55 1.35 .72 .38'; Add='.72 .82 .60 .26 .12'}
}
$StartCost = '.402 .49 .855 .46 .69 .59 .385'
$StartOp = '.169 .079 .036'
$StartWC = '63 170 115 .057 .126'
$StartCap = '.023 .029 .006'
$AcquiredAmortization = [decimal[]]('2.6','2.50','2.30','1.98','1.60','1.42','1.20','1.10','1.00','.95','.85','.75','.60','.5','.4','.3','.25','.20','.15','.10')
$PhysicalDecay = [decimal]'.24'
$LossCycle = [decimal[]]('.12','.25','.22','.11','.08') # CPU volume, GPU volume, PC, console, embedded in P2
$LaterCycles = @{12='.38';13='.17';16='.33';17='.15'} # A/B smaller later swings, fraction of P2 shock
$Recovery = @{Year=4; Prob=[decimal]'.03'; Assets=[decimal[]]('2','6','4','1.8','6','1'); Claims=[decimal[]]('8','4','7.125','6','1.2')}
$ScenarioRanges = [ordered]@{
 G=@('g','.027','.042')
 Units=@('gpuUnits','.72','1.25')
 Price=@('gpuPrice','.83','1.18')
 BOM=@('gpuCost','-.070','.055')
 Overhead=@('opex','-.025','.030')
 Returns=@('R','-.025','.040')
 Tax=@('tax','-.025','.03')
 WC=@('wc','.77','1.29')
 Capex=@('capex','.77','1.35')
 Other=@('other','.62','1.62')
 Commitments=@('loss','.45','2.2')
 Warrants=@('warrants','.45','1.52')
 Refi=@('coupon','.047','.075')
 Cycle=@('cycle','.75','1.30')
 Start=@('initial','.90','1.12')
 Excess=@('excess','-2.3','2.2')
 CpuPrice=@('cpuPrice','.88','1.13')
 CpuAttach=@('cpuAttach','.85','1.13')
 Client=@('client','.82','1.16')
 Gaming=@('gaming','.72','1.23')
 Embedded=@('embedded','.79','1.23')
 OtherBOM=@('otherBOM','-.025','.035')
}

