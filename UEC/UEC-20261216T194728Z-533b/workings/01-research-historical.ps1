$ErrorActionPreference = 'Stop'

# FY12 10-K/A; FY15, FY18, FY20, FY22, FY24 10-K statements of operations and cash flows.
# Filed units are dollars through FY20 and thousands of dollars thereafter.
# Working capital combines the signed operating-balance movements, excluding explicit ARO cash settlement.
$history = @(
    @{ FY=2008; Revenue=0; EBIT=(-18840129+55334); Net=-19236124; DAA=372886; PPE=779149; WC=-(-44330-91354+479409); SBC=3808770; Mineral=6574898; Other=(1732580+600000+15000); Scale=1000000 }
    @{ FY=2009; Revenue=0; EBIT=-12948327; Net=-13503576; DAA=526251; PPE=77863; WC=-(21850+115080-127921); SBC=1739604; Mineral=4046265; Other=(-650367+6500+55200); Scale=1000000 }
    @{ FY=2010; Revenue=0; EBIT=(-22431147+517273); Net=-14478669; DAA=794504; PPE=166648; WC=-(-19555-30659+2475429); SBC=7029390; Mineral=6438714; Other=1421900; Scale=1000000 }
    @{ FY=2011; Revenue=0; EBIT=-27906601; Net=-27358095; DAA=1155959; PPE=719171; WC=-(-44457-2063630-96985-42485); SBC=6342739; Mineral=11420180; Other=(1453767+300000); Scale=1000000 }
    @{ FY=2012; Revenue=13757400; EBIT=-24605893; Net=-25083720; DAA=2219924; PPE=1321678; WC=-(-166626+899847-433293+993865); SBC=2909503; Mineral=14938722; Other=(4184269+260650); Scale=1000000 }
    @{ FY=2013; Revenue=9026325; EBIT=-21810629; Net=-21863091; DAA=2778624; PPE=179115; WC=-(900381-380766+228000-1899859); SBC=1015787; Mineral=10010691; Other=275030; Scale=1000000 }
    @{ FY=2014; Revenue=0; EBIT=-22836594; Net=-25975107; DAA=4048870; PPE=163276; WC=-(-700679+426549+30523-1322106); SBC=1309450; Mineral=9160648; Other=161800; Scale=1000000 }
    @{ FY=2015; Revenue=3080000; EBIT=-20335842; Net=-23361928; DAA=3546933; PPE=23041; WC=-(1316959+46866-2954+243686); SBC=5617748; Mineral=5706080; Other=78626; Scale=1000000 }
    @{ FY=2016; Revenue=0; EBIT=-14331743; Net=-17329872; DAA=875724; PPE=18934; WC=-(-23317-85673-30165-622713); SBC=3084163; Mineral=4061159; Other=46084; Scale=1000000 }
    @{ FY=2017; Revenue=0; EBIT=-15218433; Net=-17971056; DAA=497728; PPE=56407; WC=-(2960+190580-68965+1816199); SBC=3769370; Mineral=4120388; Other=(151676+864806-34972); Scale=1000000 }
    @{ FY=2018; Revenue=0; EBIT=-16313981; Net=-17826634; DAA=354624; PPE=12304; WC=-(302258-61416+681286); SBC=3504058; Mineral=4552151; Other=(3588759+346474-215065); Scale=1000000 }
    @{ FY=2019; Revenue=0; EBIT=-14977013; Net=-17152789; DAA=347441; PPE=137287; WC=-(-62225-86395+679522+67873); SBC=2948041; Mineral=4487537; Other=155000; Scale=1000000 }
    @{ FY=2020; Revenue=0; EBIT=-14334523; Net=-14610516; DAA=310222; PPE=83838; WC=-(453949+145594-1243838-37346-76031); SBC=3493218; Mineral=4582403; Other=80000; Scale=1000000 }
    @{ FY=2021; Revenue=0; EBIT=-17512; Net=-14813; DAA=393; PPE=148; WC=-(-28961-113-6+669+7); SBC=5471; Mineral=4479; Other=(80+3397); Scale=1000 }
    @{ FY=2022; Revenue=23161; EBIT=-22710; Net=5252; DAA=1379; PPE=620; WC=-(-37206-1398+17+3262-170); SBC=4681; Mineral=10154; Other=(113588+590+15215); Scale=1000 }
    @{ FY=2023; Revenue=164389; EBIT=8867; Net=-3307; DAA=2007; PPE=555; WC=-(60363+583+383-4355+58); SBC=5523; Mineral=18620; Other=(82117+101+1415+47192-1984); Scale=1000 }
)

if ([decimal]100 / [decimal]8 -ne [decimal]12.5) { throw 'Decimal scale check failed' }
$history | ForEach-Object {
    $row = [ordered]@{ FY=$_.FY }
    foreach ($name in @('Revenue','EBIT','Net','DAA','PPE','WC','SBC','Mineral','Other')) {
        $row[$name] = [decimal]::Round([decimal]$_[$name] / [decimal]$_.Scale, 3)
    }
    [pscustomobject]$row
} | Format-Table -AutoSize
