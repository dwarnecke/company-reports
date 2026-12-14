$ErrorActionPreference = 'Stop'
# UEC historical filings, statements of operations and cash flows. Figures in USD millions unless marked otherwise.
# Other is a sourced list of significant investments, excluding cash PPE and changes in operating working capital.
$history = @(
    @{ Year = '2007*'; Revenue = 0; Ebit = -8.571; Net = -8.045; Daa = 0.084; Sbc = 2.715; Capex = 0.398; Wc = (0.015605,-0.143444,0.072693); Other = '2.535 rights; 0.082 bought databases' },
    @{ Year = '2008'; Revenue = 0; Ebit = -18.840; Net = -19.236; Daa = 0.373; Sbc = 3.809; Capex = 0.779; Wc = (-0.044330,-0.091354,0.479409); Other = '1.733 rights; 0.600 databases; 0.015 land' },
    @{ Year = '2009'; Revenue = 0; Ebit = -12.948; Net = -13.504; Daa = 0.526; Sbc = 1.740; Capex = 0.078; Wc = (0.021850,0.115080,-0.127921); Other = '0.650 net rights inflow; 0.007 databases; 0.055 land' },
    @{ Year = '2010'; Revenue = 0; Ebit = -22.431; Net = -14.479; Daa = 0.795; Sbc = 7.029; Capex = 0.167; Wc = (-0.019555,-0.030659,2.475429); Other = '1.080 STMV/Everest; 0.072 rights; 0.270 databases' },
    @{ Year = '2011'; Revenue = 0; Ebit = -27.907; Net = -27.358; Daa = 1.156; Sbc = 6.343; Capex = 0.719; Wc = (-0.044457,-2.063630,-0.096985,-0.042485); Other = '1.754 rights' },
    @{ Year = '2012'; Revenue = 13.757; Ebit = -24.606; Net = -25.084; Daa = 2.220; Sbc = 2.910; Capex = 1.322; Wc = (-0.166626,0.899847,-0.433293,0.993865); Other = '4.445 rights' },
    @{ Year = '2013'; Revenue = 9.026; Ebit = -21.811; Net = -21.863; Daa = 2.779; Sbc = 1.016; Capex = 0.179; Wc = (0.228,0.900381,-0.380766,-1.899859); Other = '0.275 rights' },
    @{ Year = '2014'; Revenue = 0; Ebit = -22.837; Net = -25.975; Daa = 4.049; Sbc = 1.309; Capex = 0.163; Wc = (-0.700679,0.426549,0.030523,-1.322106); Other = '0.162 rights' },
    @{ Year = '2015'; Revenue = 3.080; Ebit = -20.336; Net = -23.362; Daa = 3.547; Sbc = 5.618; Capex = 0.023; Wc = (1.316959,0.046866,-0.002954,0.243686); Other = '0.079 rights' },
    @{ Year = '2016'; Revenue = 0; Ebit = -14.332; Net = -17.330; Daa = 0.876; Sbc = 3.084; Capex = 0.019; Wc = (-0.023317,-0.085673,-0.030165,-0.622713); Other = '0.046 net acquisition cash' },
    @{ Year = '2017'; Revenue = 0; Ebit = -15.218; Net = -17.971; Daa = 0.498; Sbc = 3.769; Capex = 0.056; Wc = (0.002960,0.190580,-0.068965,1.816199); Other = '0.152 equity stake; 0.865 other long-term assets; 0.035 net acquisition cash inflow' },
    @{ Year = '2018'; Revenue = 0; Ebit = -16.314; Net = -17.827; Daa = 0.355; Sbc = 3.504; Capex = 0.012; Wc = (0.302258,-0.061416,0.681286); Other = '3.589 rights; 0.346 other long-term assets; 0.215 net acquisition cash inflow' },
    @{ Year = '2019'; Revenue = 0; Ebit = -14.977; Net = -17.153; Daa = 0.347; Sbc = 2.948; Capex = 0.137; Wc = (-0.062225,-0.086395,0.679522); Other = '0.155 rights' },
    @{ Year = '2020'; Revenue = 0; Ebit = -14.335; Net = -14.611; Daa = 0.310; Sbc = 3.493; Capex = 0.084; Wc = (0.453949,0.145594,-1.243838); Other = '0.080 rights' },
    @{ Year = '2021'; Revenue = 0; Ebit = -17.512; Net = -14.814; Daa = 0.393; Sbc = 5.472; Capex = 0.148; Wc = (-28.960818,-0.112661,-0.006336,0.699617); Other = '0.080 rights; 3.397 URC' },
    @{ Year = '2022'; Revenue = 23.161; Ebit = -22.710; Net = 5.252; Daa = 1.379; Sbc = 4.681; Capex = 0.620; Wc = (-37.206,-1.398,0.017,3.262); Other = '113.588 Uranium One Americas; 0.590 rights; 15.215 securities' },
    @{ Year = '2023'; Revenue = 164.389; Ebit = 8.867; Net = -3.307; Daa = 2.007; Sbc = 5.523; Capex = 0.555; Wc = (60.363,0.966,-4.355); Other = '82.117 Roughrider; 1.984 net UEX cash inflow; 0.101 rights; 1.415 equity contribution; 47.192 securities' }
)

if (([decimal]10 * [decimal]0.2 + [decimal]1) -ne [decimal]3) { throw 'Decimal arithmetic check failed.' }
'| FY | Revenue | EBIT | Net income | D&A + accretion | SBC | PP&E capex | Core WC investment | Other investing cash |'
'|---|---:|---:|---:|---:|---:|---:|---:|---|'
foreach ($row in $history) {
    $investment = [decimal]0
    foreach ($cashFlow in $row.Wc) { $investment -= [decimal]$cashFlow }
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8} |' -f $row.Year, $row.Revenue, $row.Ebit, $row.Net, $row.Daa, $row.Sbc, $row.Capex, $investment, $row.Other
}
