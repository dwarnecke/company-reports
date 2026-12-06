param([string]$View = 'Summary')

# KLAR model-stage calculation workbook. USD millions except per-share data.
# All valuation arithmetic uses [decimal]. Discount factors are built by repeated
# multiplication because exponentiation is unavailable in constrained mode.

[decimal]$r = [decimal]0.0918
[decimal]$shares = [decimal]379.360221
[decimal]$excessAssets = [decimal]1260
[decimal]$openingIC = [decimal]1201
[decimal]$openingNowc = [decimal]157
[decimal]$openingLong = [decimal]1044
[decimal]$taxRate = [decimal]0.25
[decimal]$taxFloorPct = [decimal]0.004
[decimal]$nciPct = [decimal]0.002

$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

[decimal]$q4Gmv = [decimal]150000 - [decimal]33700 - [decimal]36648 - [decimal]35500
[decimal]$q4Revenue = [decimal]4120 - [decimal]2054 - [decimal]960
[decimal]$q4Tmd = [decimal]1635 - [decimal]389 - [decimal]446 - [decimal]350
[decimal]$q4Aoi = [decimal]290 - [decimal]68 - [decimal]91 - [decimal]10
[decimal]$q4Fraction = [decimal]64 / [decimal]92
[decimal]$fy27Fraction = [decimal]302 / [decimal]365

function D([string]$x) { return [decimal]$x }

$outcomes = @{}

$outcomes['O1'] = @{
  Name='Network compounds'; Probability=(D '0.27'); Q4Factor=(D '1.00'); FY27GMV=(D '172500'); TerminalG=(D '0.0275'); TerminalRonic=(D '0.0950'); Resolution=$false
  Growth=@((D '0'),(D '0.14'),(D '0.13'),(D '0.12'),(D '0.10'),(D '0.08'),(D '0.065'),(D '0.05'),(D '0.04'),(D '0.035'))
  TxTake=@((D '0.0180'),(D '0.0181'),(D '0.0182'),(D '0.0182'),(D '0.0181'),(D '0.0180'),(D '0.0179'),(D '0.0178'),(D '0.0177'),(D '0.0176'))
  InterestTake=@((D '0.0085'),(D '0.0087'),(D '0.0089'),(D '0.0090'),(D '0.0090'),(D '0.0089'),(D '0.0088'),(D '0.0087'),(D '0.0086'),(D '0.0085'))
  GainTake=@((D '0.0013'),(D '0.0012'),(D '0.0011'),(D '0.0010'),(D '0.0009'),(D '0.0008'),(D '0.0008'),(D '0.0008'),(D '0.0008'),(D '0.0008'))
  ProcRate=@((D '0.0062'),(D '0.0060'),(D '0.0058'),(D '0.0057'),(D '0.0056'),(D '0.0055'),(D '0.0054'),(D '0.0053'),(D '0.0051'),(D '0.0050'))
  PclRate=@((D '0.0050'),(D '0.0048'),(D '0.0046'),(D '0.0044'),(D '0.0043'),(D '0.0042'),(D '0.0041'),(D '0.0040'),(D '0.0040'),(D '0.0039'))
  FundRate=@((D '0.0046'),(D '0.0044'),(D '0.0042'),(D '0.0040'),(D '0.0039'),(D '0.0038'),(D '0.0037'),(D '0.0036'),(D '0.0035'),(D '0.0034'))
  AdjOpexPct=@((D '0.340'),(D '0.340'),(D '0.340'),(D '0.338'),(D '0.337'),(D '0.336'),(D '0.335'),(D '0.335'),(D '0.335'),(D '0.335'))
  DAPct=@((D '0.022'),(D '0.022'),(D '0.021'),(D '0.021'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'))
  SbcPct=@((D '0.033'),(D '0.030'),(D '0.028'),(D '0.026'),(D '0.025'),(D '0.024'),(D '0.023'),(D '0.022'),(D '0.021'),(D '0.020'))
  RestructPct=@((D '0.002'),(D '0.001'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  CapexPct=@((D '0.012'),(D '0.012'),(D '0.012'),(D '0.011'),(D '0.011'),(D '0.010'),(D '0.010'),(D '0.010'),(D '0.010'),(D '0.010'))
  WcPct=@((D '0.015'),(D '0.014'),(D '0.013'),(D '0.012'),(D '0.011'),(D '0.010'),(D '0.010'),(D '0.010'),(D '0.010'),(D '0.010'))
  OtherPct=@((D '0.020'),(D '0.021'),(D '0.022'),(D '0.023'),(D '0.024'),(D '0.025'),(D '0.027'),(D '0.029'),(D '0.031'),(D '0'))
  ActiveConsumers=@((D '135'),(D '148'),(D '160'),(D '172'),(D '183'),(D '193'),(D '202'),(D '210'),(D '217'),(D '223'))
  Merchants=@((D '1.70'),(D '2.05'),(D '2.35'),(D '2.60'),(D '2.82'),(D '3.00'),(D '3.15'),(D '3.28'),(D '3.39'),(D '3.48'))
  PspCount=@(5,5,5,5,5,5,5,5,5,5); MaterialContribution=@(0,0,1,1,1,1,1,1,1,1); EngagementAttribution=@(0,1,1,1,1,1,1,1,1,1)
  Retrench=@(0,0,0,0,0,0,0,0,0,0); FundingFailure=@(0,0,0,0,0,0,0,0,0,0); TrustCause=@(0,0,0,0,0,0,0,0,0,0); Restriction=@(0,0,0,0,0,0,0,0,0,0); PartnerTerms=@(0,0,0,0,0,0,0,0,0,0); ResolutionFlag=@(0,0,0,0,0,0,0,0,0,0)
}

$outcomes['O2'] = @{
  Name='Payment utility'; Probability=(D '0.45'); Q4Factor=(D '1.00'); FY27GMV=(D '165000'); TerminalG=(D '0.0250'); TerminalRonic=$r; Resolution=$false
  Growth=@((D '0'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.0275'))
  TxTake=@((D '0.0178'),(D '0.0178'),(D '0.0177'),(D '0.0177'),(D '0.0176'),(D '0.0175'),(D '0.0174'),(D '0.0173'),(D '0.0172'),(D '0.0172'))
  InterestTake=@((D '0.0082'),(D '0.0082'),(D '0.0082'),(D '0.0082'),(D '0.0081'),(D '0.0081'),(D '0.0080'),(D '0.0080'),(D '0.0080'),(D '0.0080'))
  GainTake=@((D '0.0012'),(D '0.0011'),(D '0.0010'),(D '0.0010'),(D '0.0009'),(D '0.0009'),(D '0.0008'),(D '0.0008'),(D '0.0008'),(D '0.0008'))
  ProcRate=@((D '0.0064'),(D '0.0063'),(D '0.0062'),(D '0.0061'),(D '0.0060'),(D '0.0059'),(D '0.0059'),(D '0.0058'),(D '0.0058'),(D '0.0058'))
  PclRate=@((D '0.0053'),(D '0.0052'),(D '0.0051'),(D '0.0050'),(D '0.0050'),(D '0.0050'),(D '0.0050'),(D '0.0050'),(D '0.0050'),(D '0.0050'))
  FundRate=@((D '0.0047'),(D '0.0046'),(D '0.0045'),(D '0.0044'),(D '0.0043'),(D '0.0043'),(D '0.0042'),(D '0.0042'),(D '0.0042'),(D '0.0042'))
  AdjOpexPct=@((D '0.340'),(D '0.330'),(D '0.320'),(D '0.310'),(D '0.305'),(D '0.300'),(D '0.297'),(D '0.294'),(D '0.292'),(D '0.290'))
  DAPct=@((D '0.022'),(D '0.022'),(D '0.021'),(D '0.021'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'))
  SbcPct=@((D '0.033'),(D '0.031'),(D '0.029'),(D '0.027'),(D '0.026'),(D '0.025'),(D '0.024'),(D '0.023'),(D '0.022'),(D '0.022'))
  RestructPct=@((D '0.002'),(D '0.001'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  CapexPct=@((D '0.010'),(D '0.010'),(D '0.010'),(D '0.009'),(D '0.009'),(D '0.009'),(D '0.008'),(D '0.008'),(D '0.008'),(D '0.008'))
  WcPct=@((D '0.008'),(D '0.008'),(D '0.007'),(D '0.007'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.006'))
  OtherPct=@((D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.023'),(D '0.023'),(D '0'))
  ActiveConsumers=@((D '130'),(D '138'),(D '146'),(D '153'),(D '160'),(D '166'),(D '172'),(D '177'),(D '182'),(D '187'))
  Merchants=@((D '1.55'),(D '1.75'),(D '1.92'),(D '2.08'),(D '2.22'),(D '2.34'),(D '2.45'),(D '2.55'),(D '2.64'),(D '2.72'))
  PspCount=@(5,5,5,5,5,5,5,5,5,5); MaterialContribution=@(0,0,0,0,0,0,0,0,0,0); EngagementAttribution=@(0,0,0,0,0,0,0,0,0,0)
  Retrench=@(0,0,0,0,0,0,0,0,0,0); FundingFailure=@(0,0,0,0,0,0,0,0,0,0); TrustCause=@(0,0,0,0,0,0,0,0,0,0); Restriction=@(0,0,0,0,0,0,0,0,0,0); PartnerTerms=@(0,0,0,0,0,0,0,0,0,0); ResolutionFlag=@(0,0,0,0,0,0,0,0,0,0)
}

$outcomes['O3'] = @{
  Name='Credit retreat'; Probability=(D '0.17'); Q4Factor=(D '1.00'); FY27GMV=(D '135000'); TerminalG=(D '0.0150'); TerminalRonic=$r; Resolution=$false
  Growth=@((D '0'),(D '-0.12'),(D '-0.05'),(D '0'),(D '0.02'),(D '0.03'),(D '0.03'),(D '0.025'),(D '0.02'),(D '0.0175'))
  TxTake=@((D '0.0175'),(D '0.0172'),(D '0.0169'),(D '0.0168'),(D '0.0167'),(D '0.0166'),(D '0.0165'),(D '0.0164'),(D '0.0163'),(D '0.0162'))
  InterestTake=@((D '0.0090'),(D '0.0088'),(D '0.0083'),(D '0.0082'),(D '0.0082'),(D '0.0082'),(D '0.0082'),(D '0.0082'),(D '0.0082'),(D '0.0082'))
  GainTake=@((D '0.0011'),(D '0.0010'),(D '0.0010'),(D '0.0010'),(D '0.0010'),(D '0.0010'),(D '0.0010'),(D '0.0010'),(D '0.0011'),(D '0.0011'))
  ProcRate=@((D '0.0065'),(D '0.0060'),(D '0.0060'),(D '0.0060'),(D '0.0060'),(D '0.0060'),(D '0.0060'),(D '0.0060'),(D '0.0060'),(D '0.0060'))
  PclRate=@((D '0.0120'),(D '0.0155'),(D '0.0120'),(D '0.0090'),(D '0.0075'),(D '0.0065'),(D '0.0060'),(D '0.0057'),(D '0.0055'),(D '0.0055'))
  FundRate=@((D '0.0050'),(D '0.0046'),(D '0.0045'),(D '0.0045'),(D '0.0046'),(D '0.0047'),(D '0.0048'),(D '0.0048'),(D '0.0048'),(D '0.0048'))
  AdjOpexPct=@((D '0.270'),(D '0.250'),(D '0.260'),(D '0.270'),(D '0.280'),(D '0.285'),(D '0.288'),(D '0.290'),(D '0.290'),(D '0.290'))
  DAPct=@((D '0.023'),(D '0.022'),(D '0.021'),(D '0.020'),(D '0.020'),(D '0.019'),(D '0.019'),(D '0.018'),(D '0.018'),(D '0.018'))
  SbcPct=@((D '0.035'),(D '0.035'),(D '0.033'),(D '0.031'),(D '0.030'),(D '0.029'),(D '0.028'),(D '0.027'),(D '0.026'),(D '0.025'))
  RestructPct=@((D '0.010'),(D '0.020'),(D '0.010'),(D '0.005'),(D '0.002'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  CapexPct=@((D '0.008'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'))
  WcPct=@((D '-0.010'),(D '-0.015'),(D '-0.010'),(D '-0.005'),(D '0'),(D '0.001'),(D '0.001'),(D '0.002'),(D '0.002'),(D '0.002'))
  OtherPct=@((D '0.030'),(D '0.045'),(D '0.035'),(D '0.025'),(D '0.018'),(D '0.015'),(D '0.013'),(D '0.012'),(D '0.011'),(D '0'))
  ActiveConsumers=@((D '110'),(D '96'),(D '90'),(D '89'),(D '90'),(D '92'),(D '94'),(D '96'),(D '98'),(D '100'))
  Merchants=@((D '1.30'),(D '1.18'),(D '1.10'),(D '1.08'),(D '1.09'),(D '1.11'),(D '1.13'),(D '1.15'),(D '1.17'),(D '1.19'))
  PspCount=@(5,5,4,4,4,4,4,4,4,4); MaterialContribution=@(0,0,0,0,0,0,0,0,0,0); EngagementAttribution=@(0,0,0,0,0,0,0,0,0,0)
  Retrench=@(1,1,1,1,1,1,1,1,1,1); FundingFailure=@(0,1,1,0,0,0,0,0,0,0); TrustCause=@(0,0,0,0,0,0,0,0,0,0); Restriction=@(0,0,0,0,0,0,0,0,0,0); PartnerTerms=@(0,0,0,0,0,0,0,0,0,0); ResolutionFlag=@(0,0,0,0,0,0,0,0,0,0)
}

$outcomes['O4'] = @{
  Name='Trust fracture'; Probability=(D '0.08'); Q4Factor=(D '0.90'); FY27GMV=(D '120000'); TerminalG=(D '-0.0100'); TerminalRonic=(D '0'); Resolution=$false
  Growth=@((D '0'),(D '-0.12'),(D '-0.08'),(D '-0.06'),(D '-0.04'),(D '-0.03'),(D '-0.02'),(D '-0.015'),(D '-0.01'),(D '-0.01'))
  TxTake=@((D '0.0170'),(D '0.0165'),(D '0.0160'),(D '0.0155'),(D '0.0152'),(D '0.0150'),(D '0.0148'),(D '0.0147'),(D '0.0146'),(D '0.0145'))
  InterestTake=@((D '0.0095'),(D '0.0095'),(D '0.0094'),(D '0.0093'),(D '0.0092'),(D '0.0091'),(D '0.0090'),(D '0.0089'),(D '0.0088'),(D '0.0088'))
  GainTake=@((D '0.0014'),(D '0.0012'),(D '0.0010'),(D '0.0009'),(D '0.0008'),(D '0.0008'),(D '0.0008'),(D '0.0007'),(D '0.0007'),(D '0.0007'))
  ProcRate=@((D '0.0075'),(D '0.0078'),(D '0.0078'),(D '0.0077'),(D '0.0076'),(D '0.0075'),(D '0.0074'),(D '0.0073'),(D '0.0072'),(D '0.0072'))
  PclRate=@((D '0.0060'),(D '0.0063'),(D '0.0062'),(D '0.0060'),(D '0.0058'),(D '0.0057'),(D '0.0056'),(D '0.0055'),(D '0.0055'),(D '0.0055'))
  FundRate=@((D '0.0050'),(D '0.0052'),(D '0.0052'),(D '0.0052'),(D '0.0051'),(D '0.0051'),(D '0.0050'),(D '0.0050'),(D '0.0050'),(D '0.0050'))
  AdjOpexPct=@((D '0.350'),(D '0.360'),(D '0.340'),(D '0.320'),(D '0.300'),(D '0.290'),(D '0.280'),(D '0.270'),(D '0.265'),(D '0.265'))
  DAPct=@((D '0.022'),(D '0.022'),(D '0.021'),(D '0.020'),(D '0.019'),(D '0.018'),(D '0.017'),(D '0.016'),(D '0.015'),(D '0.015'))
  SbcPct=@((D '0.033'),(D '0.033'),(D '0.031'),(D '0.029'),(D '0.027'),(D '0.025'),(D '0.023'),(D '0.022'),(D '0.021'),(D '0.020'))
  RestructPct=@((D '0.020'),(D '0.015'),(D '0.010'),(D '0.008'),(D '0.006'),(D '0.004'),(D '0.002'),(D '0'),(D '0'),(D '0'))
  CapexPct=@((D '0.007'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'))
  WcPct=@((D '-0.010'),(D '-0.012'),(D '-0.010'),(D '-0.008'),(D '-0.006'),(D '-0.005'),(D '-0.004'),(D '-0.003'),(D '-0.003'),(D '-0.003'))
  OtherPct=@((D '0.012'),(D '0.012'),(D '0.011'),(D '0.010'),(D '0.009'),(D '0.008'),(D '0.007'),(D '0.006'),(D '0.005'),(D '0.003'))
  ActiveConsumers=@((D '105'),(D '92'),(D '84'),(D '79'),(D '76'),(D '74'),(D '72'),(D '71'),(D '70'),(D '69'))
  Merchants=@((D '1.10'),(D '0.96'),(D '0.88'),(D '0.83'),(D '0.79'),(D '0.76'),(D '0.74'),(D '0.72'),(D '0.71'),(D '0.70'))
  PspCount=@(4,3,3,3,3,3,3,3,3,3); MaterialContribution=@(0,0,0,0,0,0,0,0,0,0); EngagementAttribution=@(0,0,0,0,0,0,0,0,0,0)
  Retrench=@(0,0,0,0,0,0,0,0,0,0); FundingFailure=@(0,0,0,0,0,0,0,0,0,0); TrustCause=@(1,1,1,1,1,1,1,1,1,1); Restriction=@(0,1,1,1,1,1,1,1,1,1); PartnerTerms=@(1,2,2,2,2,2,2,2,2,2); ResolutionFlag=@(0,0,0,0,0,0,0,0,0,0)
}

$outcomes['O5'] = @{
  Name='Resolution loss'; Probability=(D '0.03'); Q4Factor=(D '0.85'); FY27GMV=(D '100000'); TerminalG=(D '0'); TerminalRonic=(D '0'); Resolution=$true
  Growth=@((D '0'),(D '-0.35'),(D '-0.50'),(D '-1'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  TxTake=@((D '0.0165'),(D '0.0150'),(D '0.0120'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  InterestTake=@((D '0.0100'),(D '0.0090'),(D '0.0060'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  GainTake=@((D '0.0015'),(D '0.0010'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  ProcRate=@((D '0.0080'),(D '0.0090'),(D '0.0120'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  PclRate=@((D '0.0180'),(D '0.0350'),(D '0.0600'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  FundRate=@((D '0.0080'),(D '0.0120'),(D '0.0200'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  AdjOpexPct=@((D '0.300'),(D '0.320'),(D '0.400'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  DAPct=@((D '0.020'),(D '0.018'),(D '0.015'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  SbcPct=@((D '0.030'),(D '0.025'),(D '0.015'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  RestructPct=@((D '0.030'),(D '0.080'),(D '0.150'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  CapexPct=@((D '0.005'),(D '0.003'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  WcPct=@((D '0.030'),(D '0.060'),(D '0.100'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  OtherPct=@((D '0.040'),(D '0.060'),(D '0.100'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  ActiveConsumers=@((D '100'),(D '70'),(D '30'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  Merchants=@((D '0.95'),(D '0.55'),(D '0.20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
  PspCount=@(3,1,0,0,0,0,0,0,0,0); MaterialContribution=@(0,0,0,0,0,0,0,0,0,0); EngagementAttribution=@(0,0,0,0,0,0,0,0,0,0)
  Retrench=@(1,1,1,0,0,0,0,0,0,0); FundingFailure=@(1,1,1,0,0,0,0,0,0,0); TrustCause=@(0,0,0,0,0,0,0,0,0,0); Restriction=@(0,0,0,0,0,0,0,0,0,0); PartnerTerms=@(0,1,3,0,0,0,0,0,0,0); ResolutionFlag=@(0,0,1,1,1,1,1,1,1,1)
}

function Build-Model($id, [decimal]$discountRate, [bool]$noFade) {
  $o = $outcomes[$id]
  $rows = @()
  [decimal]$gmv = ($q4Gmv * $q4Fraction * $o.Q4Factor) + ($o.FY27GMV * $fy27Fraction)
  [decimal]$discountCompound = [decimal]1
  [decimal]$pvFlows = [decimal]0
  [decimal]$nowc = $openingNowc
  [decimal]$long = $openingLong
  [decimal]$priorIC = $openingIC
  [decimal]$priorGmv = [decimal]150000
  [decimal]$priorTmd = [decimal]1635
  [decimal]$priorRevenue = [decimal]4070
  [decimal]$priorConsumers = [decimal]121
  [decimal]$priorMerchants = [decimal]1.30
  [bool]$priorFinancial = $false
  [bool]$everO5 = $false
  [bool]$everO4 = $false
  [bool]$everO3 = $false
  [bool]$everO1 = $false

  for ($i=0; $i -lt 10; $i++) {
    $j = $i
    if ($noFade -and $i -ge 5 -and -not $o.Resolution) { $j = 4 }
    if ($i -gt 0) {
      [decimal]$growth = $o.Growth[$j]
      $gmv = $gmv * ([decimal]1 + $growth)
    } else { [decimal]$growth = ($gmv / $priorGmv) - [decimal]1 }
    if ($o.Resolution -and $i -ge 3) { $gmv = [decimal]0; $growth = [decimal]-1 }

    [decimal]$txRev = $gmv * $o.TxTake[$j]
    [decimal]$interestRev = $gmv * $o.InterestTake[$j]
    [decimal]$gainRev = $gmv * $o.GainTake[$j]
    [decimal]$revenue = $txRev + $interestRev + $gainRev
    [decimal]$processing = $gmv * $o.ProcRate[$j]
    [decimal]$pcl = $gmv * $o.PclRate[$j]
    [decimal]$funding = $gmv * $o.FundRate[$j]
    [decimal]$tmd = $revenue - $processing - $pcl - $funding
    [decimal]$adjOpex = $revenue * $o.AdjOpexPct[$j]
    [decimal]$aoi = $tmd - $adjOpex
    [decimal]$da = $revenue * $o.DAPct[$j]
    [decimal]$sbc = $revenue * $o.SbcPct[$j]
    [decimal]$restruct = $revenue * $o.RestructPct[$j]
    [decimal]$opIncome = $aoi - $da - $sbc - $restruct
    [decimal]$pretax = $opIncome
    [decimal]$taxOnProfit = [decimal]0
    if ($pretax -gt [decimal]0) { $taxOnProfit = $pretax * $taxRate }
    [decimal]$taxFloor = $revenue * $taxFloorPct
    [decimal]$tax = $taxFloor
    if ($taxOnProfit -gt $taxFloor) { $tax = $taxOnProfit }
    [decimal]$netIncome = $pretax - $tax
    [decimal]$nci = $revenue * $nciPct
    if ($revenue -eq [decimal]0) { $nci = [decimal]0; $tax = [decimal]0; $netIncome = [decimal]0 }
    [decimal]$commonNI = $netIncome - $nci
    [decimal]$capex = $revenue * $o.CapexPct[$j]
    [decimal]$wcInv = $revenue * $o.WcPct[$j]
    [decimal]$otherInv = $revenue * $o.OtherPct[$j]

    if (-not $noFade -and $i -eq 9 -and -not $o.Resolution -and $id -ne 'O4') {
      [decimal]$terminalReinvestRate = $o.TerminalG / $o.TerminalRonic
      [decimal]$targetNetInvestment = $commonNI * $terminalReinvestRate
      $otherInv = $targetNetInvestment - $capex + $da - $wcInv
    }

    [decimal]$ownerCash = $commonNI + $da - $capex - $wcInv - $otherInv
    [decimal]$netInvestment = $capex - $da + $wcInv + $otherInv
    $nowc = $nowc + $wcInv
    $long = $long + $capex - $da + $otherInv
    [decimal]$endingIC = $nowc + $long
    [decimal]$tie = $endingIC - ($priorIC + $netInvestment)

    $discountCompound = $discountCompound * ([decimal]1 + $discountRate)
    [decimal]$df = [decimal]1 / $discountCompound
    [decimal]$pv = $ownerCash * $df
    $pvFlows = $pvFlows + $pv

    [decimal]$gmvGrowth = [decimal]-1
    if ($priorGmv -ne [decimal]0) { $gmvGrowth = ($gmv / $priorGmv) - [decimal]1 }
    [decimal]$tmdGrowth = [decimal]-1
    if ($priorTmd -ne [decimal]0) { $tmdGrowth = ($tmd / $priorTmd) - [decimal]1 }
    [decimal]$tmdMargin = [decimal]0
    [decimal]$ocfMargin = [decimal]0
    [decimal]$niMargin = [decimal]0
    if ($revenue -ne [decimal]0) {
      $tmdMargin = $tmd / $revenue
      $ocfMargin = $ownerCash / $revenue
      $niMargin = $commonNI / $revenue
    }
    [int]$tmdBeats = 0; if ($tmdGrowth -gt $gmvGrowth) { $tmdBeats = 1 }
    [bool]$financial = ($tmdBeats -eq 1 -and $tmdMargin -ge (D '0.45') -and $ocfMargin -ge (D '0.08'))
    [int]$financialTwo = 0; if ($financial -and $priorFinancial) { $financialTwo = 1 }

    [decimal]$consumerGrowth = [decimal]-1
    [decimal]$merchantGrowth = [decimal]-1
    if ($priorConsumers -ne [decimal]0) { $consumerGrowth = ($o.ActiveConsumers[$i] / $priorConsumers) - [decimal]1 }
    if ($priorMerchants -ne [decimal]0) { $merchantGrowth = ($o.Merchants[$i] / $priorMerchants) - [decimal]1 }
    [bool]$rawO5 = ($o.ResolutionFlag[$i] -eq 1)
    [bool]$rawO4 = ($o.TrustCause[$i] -eq 1 -and ($o.Restriction[$i] -eq 1 -or $o.PartnerTerms[$i] -ge 2 -or ($i -ge 1 -and $consumerGrowth -le (D '-0.10') -and $merchantGrowth -le (D '-0.10'))))
    [bool]$rawO3 = ($o.Retrench[$i] -eq 1 -and (($o.PclRate[$i] -gt (D '0.015')) -or $o.FundingFailure[$i] -eq 1))
    [bool]$rawO1 = ($i -ge 4 -and $o.PspCount[$i] -ge 3 -and $o.MaterialContribution[$i] -eq 1 -and $o.EngagementAttribution[$i] -eq 1 -and $financialTwo -eq 1)
    if ($rawO5) { $everO5 = $true }
    if ($rawO4 -and -not $everO5) { $everO4 = $true }
    if ($rawO3 -and -not $everO5 -and -not $everO4) { $everO3 = $true }
    if ($rawO1 -and -not $everO5 -and -not $everO4 -and -not $everO3) { $everO1 = $true }
    [int]$o5Pass = 0; if ($everO5) { $o5Pass = 1 }
    [int]$o4Pass = 0; if ($everO4 -and -not $everO5) { $o4Pass = 1 }
    [int]$o3Pass = 0; if ($everO3 -and -not $everO5 -and -not $everO4) { $o3Pass = 1 }
    [int]$o1Pass = 0; if ($everO1 -and -not $everO5 -and -not $everO4 -and -not $everO3) { $o1Pass = 1 }
    [int]$o2Pass = 0
    if ($o5Pass -eq 0 -and $o4Pass -eq 0 -and $o3Pass -eq 0 -and $o1Pass -eq 0) { $o2Pass = 1 }

    $rows += ,@{
      Period=$i+1; Date=$dates[$i]; GMV=$gmv; GMVGrowth=$gmvGrowth; TxRevenue=$txRev; InterestRevenue=$interestRev; GainRevenue=$gainRev; Revenue=$revenue;
      Processing=$processing; PCL=$pcl; PclRate=$o.PclRate[$j]; Funding=$funding; TMD=$tmd; TMDGrowth=$tmdGrowth; TMDMargin=$tmdMargin; AdjOpex=$adjOpex; AOI=$aoi;
      DA=$da; SBC=$sbc; Restruct=$restruct; OperatingIncome=$opIncome; Tax=$tax; NCI=$nci; CommonNI=$commonNI; NIMargin=$niMargin;
      Capex=$capex; WCInv=$wcInv; OtherInv=$otherInv; OwnerCash=$ownerCash; OCFMargin=$ocfMargin; NetInvestment=$netInvestment;
      BeginIC=$priorIC; NOWC=$nowc; LongCapital=$long; EndIC=$endingIC; BSTie=$tie; DF=$df; PV=$pv;
      ActiveConsumers=$o.ActiveConsumers[$i]; ConsumerGrowth=$consumerGrowth; Merchants=$o.Merchants[$i]; MerchantGrowth=$merchantGrowth;
      PspCount=$o.PspCount[$i]; MaterialContribution=$o.MaterialContribution[$i]; EngagementAttribution=$o.EngagementAttribution[$i]; TmdBeats=$tmdBeats; FinancialTwo=$financialTwo;
      Retrench=$o.Retrench[$i]; FundingFailure=$o.FundingFailure[$i]; TrustCause=$o.TrustCause[$i]; Restriction=$o.Restriction[$i]; PartnerTerms=$o.PartnerTerms[$i]; ResolutionFlag=$o.ResolutionFlag[$i];
      O5Pass=$o5Pass; O4Pass=$o4Pass; O3Pass=$o3Pass; O1Pass=$o1Pass; O2Pass=$o2Pass
    }
    $priorIC = $endingIC
    $priorGmv = $gmv
    $priorTmd = $tmd
    $priorRevenue = $revenue
    $priorConsumers = $o.ActiveConsumers[$i]
    $priorMerchants = $o.Merchants[$i]
    $priorFinancial = $financial
  }

  [decimal]$tv = [decimal]0
  [decimal]$pvTv = [decimal]0
  if (-not $o.Resolution) {
    [decimal]$lastOCF = $rows[9].OwnerCash
    $tv = ($lastOCF * ([decimal]1 + $o.TerminalG)) / ($discountRate - $o.TerminalG)
    $pvTv = $tv * $rows[9].DF
  }
  [decimal]$assetAdd = $excessAssets
  if ($o.Resolution) { $assetAdd = [decimal]0 }
  [decimal]$unfloored = $pvFlows + $pvTv + $assetAdd
  [decimal]$floored = $unfloored
  if ($floored -lt [decimal]0) { $floored = [decimal]0 }
  [decimal]$perShare = $floored / $shares
  [decimal]$unflooredPerShare = $unfloored / $shares
  return @{
    ID=$id; Name=$o.Name; Probability=$o.Probability; Rows=$rows; PVFlows=$pvFlows; TV=$tv; PVTV=$pvTv; AssetAdd=$assetAdd; Unfloored=$unfloored; Floored=$floored; PerShare=$perShare; UnflooredPerShare=$unflooredPerShare; Rate=$discountRate; TerminalG=$o.TerminalG; TerminalRonic=$o.TerminalRonic
  }
}

$models = @{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
  $base = Build-Model $id $r $false
  $lowRate = Build-Model $id ($r - (D '0.01')) $false
  $highRate = Build-Model $id ($r + (D '0.01')) $false
  $noFade = Build-Model $id $r $true
  $base.LowRatePerShare = $lowRate.PerShare
  $base.HighRatePerShare = $highRate.PerShare
  $base.LowRateUnflooredPerShare = $lowRate.UnflooredPerShare
  $base.HighRateUnflooredPerShare = $highRate.UnflooredPerShare
  $base.NoFadePerShare = $noFade.PerShare
  $base.NoFadeUnflooredPerShare = $noFade.UnflooredPerShare
  $models[$id] = $base
}

function F0([decimal]$x) { return ('{0:N0}' -f $x) }
function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function FP([decimal]$x) { return ('{0:P1}' -f $x) }

function Print-Summary {
  "KNOWN_TEST=" + ((D '1') + (D '2'))
  "Q4_IMPLIED GMV=" + (F1 $q4Gmv) + " Revenue=" + (F1 $q4Revenue) + " TMD=" + (F1 $q4Tmd) + " AOI=" + (F1 $q4Aoi)
  [decimal]$probSum = [decimal]0
  [decimal]$weighted = [decimal]0
  foreach ($id in @('O1','O2','O3','O4','O5')) {
    $m = $models[$id]
    $probSum += $m.Probability
    $weighted += $m.Probability * $m.PerShare
    $p10 = $m.Rows[9]
    [decimal]$termReinvest = [decimal]0
    if ($p10.CommonNI -ne [decimal]0) { $termReinvest = $p10.NetInvestment / $p10.CommonNI }
    [decimal]$bsRonic = [decimal]0
    [decimal]$deltaIC = $m.Rows[9].EndIC - $m.Rows[7].EndIC
    if ($deltaIC -ne [decimal]0) { $bsRonic = ($m.Rows[9].CommonNI - $m.Rows[7].CommonNI) / $deltaIC }
    "$id|$($m.Name)|P=" + (F2 $m.Probability) + "|PVflows=" + (F1 $m.PVFlows) + "|TV=" + (F1 $m.TV) + "|PVTV=" + (F1 $m.PVTV) + "|assets=" + (F1 $m.AssetAdd) + "|unfloored=" + (F1 $m.Unfloored) + "|share=" + (F2 $m.PerShare) + "|unflooredShare=" + (F2 $m.UnflooredPerShare) + "|r-100=" + (F2 $m.LowRatePerShare) + "/" + (F2 $m.LowRateUnflooredPerShare) + "|r+100=" + (F2 $m.HighRatePerShare) + "/" + (F2 $m.HighRateUnflooredPerShare) + "|noFade=" + (F2 $m.NoFadePerShare) + "/" + (F2 $m.NoFadeUnflooredPerShare) + "|P10_revenue=" + (F1 $p10.Revenue) + "|P10_NI=" + (F1 $p10.CommonNI) + "|P10_OCF=" + (F1 $p10.OwnerCash) + "|P10_netInv=" + (F1 $p10.NetInvestment) + "|P10_OCFm=" + (FP $p10.OCFMargin) + "|termReinvest=" + (FP $termReinvest) + "|BS_RONIC_P8_P10=" + (FP $bsRonic) + "|P10_IC=" + (F1 $p10.EndIC)
  }
  "PROB_SUM=" + $probSum + " WEIGHTED_PER_SHARE=" + (F2 $weighted)
}

function Print-Schedule([string]$id) {
  $m = $models[$id]
  "# $id $($m.Name)"
  "Period|Date|GMV|GMVg|TxRev|InterestRev|GainRev|Revenue|Proc|PCL|Fund|TMD|TMDm|AdjOpex|AOI|DA|SBC|Restruct|OpInc|Tax|NCI|CommonNI|NIm|Capex|WCInv|OtherInv|OwnerCash|OCFm|DF|PV"
  foreach ($x in $m.Rows) {
    "$($x.Period)|$($x.Date)|"+(F0 $x.GMV)+'|'+(FP $x.GMVGrowth)+'|'+(F0 $x.TxRevenue)+'|'+(F0 $x.InterestRevenue)+'|'+(F0 $x.GainRevenue)+'|'+(F0 $x.Revenue)+'|'+(F0 $x.Processing)+'|'+(F0 $x.PCL)+'|'+(F0 $x.Funding)+'|'+(F0 $x.TMD)+'|'+(FP $x.TMDMargin)+'|'+(F0 $x.AdjOpex)+'|'+(F0 $x.AOI)+'|'+(F0 $x.DA)+'|'+(F0 $x.SBC)+'|'+(F0 $x.Restruct)+'|'+(F0 $x.OperatingIncome)+'|'+(F0 $x.Tax)+'|'+(F0 $x.NCI)+'|'+(F0 $x.CommonNI)+'|'+(FP $x.NIMargin)+'|'+(F0 $x.Capex)+'|'+(F0 $x.WCInv)+'|'+(F0 $x.OtherInv)+'|'+(F0 $x.OwnerCash)+'|'+(FP $x.OCFMargin)+'|'+(F2 $x.DF)+'|'+(F0 $x.PV)
  }
  "BALANCE"
  "Period|BeginIC|NOWC|LongOther|EndIC|NetInvest|Tie"
  foreach ($x in $m.Rows) { "$($x.Period)|"+(F0 $x.BeginIC)+'|'+(F0 $x.NOWC)+'|'+(F0 $x.LongCapital)+'|'+(F0 $x.EndIC)+'|'+(F0 $x.NetInvestment)+'|'+(F2 $x.BSTie) }
  "TESTS"
  "Period|PCLrate|Retrench|FundFail|Trust|Restriction|PartnerTerms|ConsumersG|MerchantsG|PSPs|Material|Engagement|TMDbeats|TMDm|OCFm|O5|O4|O3|O1|O2"
  foreach ($x in $m.Rows) { "$($x.Period)|"+(FP $x.PclRate)+"|$($x.Retrench)|$($x.FundingFailure)|$($x.TrustCause)|$($x.Restriction)|$($x.PartnerTerms)|"+(FP $x.ConsumerGrowth)+'|'+(FP $x.MerchantGrowth)+"|$($x.PspCount)|$($x.MaterialContribution)|$($x.EngagementAttribution)|$($x.TmdBeats)|"+(FP $x.TMDMargin)+'|'+(FP $x.OCFMargin)+"|$($x.O5Pass)|$($x.O4Pass)|$($x.O3Pass)|$($x.O1Pass)|$($x.O2Pass)" }
}

function Print-Markdown([string]$id) {
  $m = $models[$id]
  "#### Derived driver and income schedule - USD millions"
  "| P | End date | GMV | GMV g | Transaction/service rev. | Operating interest rev. | Gain on sale | Revenue | Processing | PCL | Funding | TMD | TMD/rev. | Adjusted opex | AOI |"
  "|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
  foreach ($x in $m.Rows) { "| $($x.Period) | $($x.Date) | "+(F0 $x.GMV)+" | "+(FP $x.GMVGrowth)+" | "+(F0 $x.TxRevenue)+" | "+(F0 $x.InterestRevenue)+" | "+(F0 $x.GainRevenue)+" | "+(F0 $x.Revenue)+" | "+(F0 $x.Processing)+" | "+(F0 $x.PCL)+" | "+(F0 $x.Funding)+" | "+(F0 $x.TMD)+" | "+(FP $x.TMDMargin)+" | "+(F0 $x.AdjOpex)+" | "+(F0 $x.AOI)+" |" }
  ""
  "#### Derived common-income and owner-cash schedule - USD millions"
  "| P | D&A | SBC expense | Restructuring | Operating income | Tax | NCI claim | Common NI | NI margin | Capex | WC investment | Other reinvestment | Owner cash | Owner-cash margin | DF | PV owner cash |"
  "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
  foreach ($x in $m.Rows) { "| $($x.Period) | "+(F0 $x.DA)+" | "+(F0 $x.SBC)+" | "+(F0 $x.Restruct)+" | "+(F0 $x.OperatingIncome)+" | "+(F0 $x.Tax)+" | "+(F0 $x.NCI)+" | "+(F0 $x.CommonNI)+" | "+(FP $x.NIMargin)+" | "+(F0 $x.Capex)+" | "+(F0 $x.WCInv)+" | "+(F0 $x.OtherInv)+" | "+(F0 $x.OwnerCash)+" | "+(FP $x.OCFMargin)+" | "+(F2 $x.DF)+" | "+(F0 $x.PV)+" |" }
  ""
  "#### Derived condensed operating balance sheet - USD millions"
  "| P | Beginning common operating IC | Net operating WC | Long-lived/other invested capital | Ending common operating IC | Net investment | Arithmetic tie |"
  "|---:|---:|---:|---:|---:|---:|---:|"
  foreach ($x in $m.Rows) { "| $($x.Period) | "+(F0 $x.BeginIC)+" | "+(F0 $x.NOWC)+" | "+(F0 $x.LongCapital)+" | "+(F0 $x.EndIC)+" | "+(F0 $x.NetInvestment)+" | "+(F2 $x.BSTie)+" |" }
  ""
  "#### Derived partition-rule tests"
  "| P | PCL/GMV | Retrench | Funding failure | Trust cause | Restriction | Major partner terms | Consumer g | Merchant g | Live major PSPs | Material contribution | Engagement attribution | TMD g > GMV g | TMD/rev. | Owner-cash margin | O5 | O4 | O3 | O1 | O2 |"
  "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
  foreach ($x in $m.Rows) { "| $($x.Period) | "+(FP $x.PclRate)+" | $($x.Retrench) | $($x.FundingFailure) | $($x.TrustCause) | $($x.Restriction) | $($x.PartnerTerms) | "+(FP $x.ConsumerGrowth)+" | "+(FP $x.MerchantGrowth)+" | $($x.PspCount) | $($x.MaterialContribution) | $($x.EngagementAttribution) | $($x.TmdBeats) | "+(FP $x.TMDMargin)+" | "+(FP $x.OCFMargin)+" | $($x.O5Pass) | $($x.O4Pass) | $($x.O3Pass) | $($x.O1Pass) | $($x.O2Pass) |" }
}

if ($View -eq 'Summary') { Print-Summary }
elseif ($models.ContainsKey($View)) { Print-Schedule $View }
elseif ($View -match '^M(O[1-5])$') { Print-Markdown $Matches[1] }
else { throw "View must be Summary or O1-O5" }
