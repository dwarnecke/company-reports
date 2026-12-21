$data = @(
    @{Year=2023; Equity=4127.688d; Revolver=500d; JointRevolver=522d; BondFace=1200d; Lease=0d; Op=1209.322d; Hedges=-10.836d},
    @{Year=2024; Equity=5457.432d; Revolver=595.5d; JointRevolver=615d; BondFace=2150d; Lease=2.333d; Op=1434.698d; Hedges=26.023d},
    @{Year=2025; Equity=5996.652d; Revolver=398d; JointRevolver=883d; BondFace=2150d; Lease=2.288d; Op=1226.542d; Hedges=39.763d}
)
$cashTaxNormalized = 0.245d
$historical2020Standardized = 1580d
$historical2020Proved = 270.332d
$currentProved = 771d
$distressSaleHaircut = 0.27d
$historicalEstimate = $historical2020Standardized/$historical2020Proved*$currentProved*(1d-$distressSaleHaircut)
$prior = 0d
foreach ($m in $data) {
    $capital = $m.Equity+$m.Revolver+$m.JointRevolver+$m.BondFace+$m.Lease
    if ($prior -gt 0d) {
        $nopat = ($m.Op-$m.Hedges)*(1d-$cashTaxNormalized)
        '{0} NOPAT {1:F3}, average book invested capital {2:F3}, ROIC {3:P2}' -f $m.Year,$nopat,(($prior+$capital)/2d),($nopat/(($prior+$capital)/2d))
    }
    $prior = $capital
}
'Indicative distressed upstream property recovery using 2020 standardized per BOE, pro forma reserve scale and sale haircut: {0:F0}' -f $historicalEstimate

