$ErrorActionPreference = 'Stop'

# End-year connections in millions and approximate annual run-rate ARPU
# in USD per month. Other revenues are USD billions. All are judgments.
$phoneMarket10 = [decimal]45
$internetMarket10 = [decimal]20.5
$cases = @(
    [pscustomobject]@{ID='A'; Probability=0.35; Phone=@(11.2,12.1); PhoneArpu=@(40,43); Internet=@(3.3,3.8); InternetArpu=@(51,56); OtherCore=@(4.0,3.9); Digital=@(1.8,1.7); RetainedHealthAg=@(0,0); AI=@(0.15,0.30)}
    [pscustomobject]@{ID='B'; Probability=0.20; Phone=@(10.4,10.0); PhoneArpu=@(37,37); Internet=@(3.0,3.0); InternetArpu=@(47,47); OtherCore=@(3.9,3.4); Digital=@(1.8,1.7); RetainedHealthAg=@(0,0); AI=@(0.15,0.25)}
    [pscustomobject]@{ID='C'; Probability=0.10; Phone=@(11.2,12.1); PhoneArpu=@(40,43); Internet=@(3.3,3.8); InternetArpu=@(51,56); OtherCore=@(4.0,3.9); Digital=@(1.8,1.7); RetainedHealthAg=@(0,0); AI=@(0.70,2.20)}
    [pscustomobject]@{ID='D'; Probability=0.15; Phone=@(11.1,11.9); PhoneArpu=@(40,43); Internet=@(3.25,3.65); InternetArpu=@(51,55); OtherCore=@(4.0,3.8); Digital=@(1.8,1.7); RetainedHealthAg=@(1.55,2.05); AI=@(0.10,0.20)}
    [pscustomobject]@{ID='E'; Probability=0.08; Phone=@(15.5,17.0); PhoneArpu=@(37,40); Internet=@(5.0,5.8); InternetArpu=@(50,55); OtherCore=@(5.1,5.2); Digital=@(1.8,1.7); RetainedHealthAg=@(0,0); AI=@(0.15,0.30)}
    [pscustomobject]@{ID='G'; Probability=0.10; Phone=@(11.2,12.1); PhoneArpu=@(40,43); Internet=@(3.3,3.8); InternetArpu=@(51,56); OtherCore=@(4.0,3.9); Digital=@(0.95,0.60); RetainedHealthAg=@(0,0); AI=@(0.15,0.30)}
)
$distressProbability = [decimal]0.02

function Get-Revenue($Case, [int]$Index) {
    $phone = [decimal]$Case.Phone[$Index] * $Case.PhoneArpu[$Index] * 12 / 1000
    $internet = [decimal]$Case.Internet[$Index] * $Case.InternetArpu[$Index] * 12 / 1000
    $phone + $internet + [decimal]$Case.OtherCore[$Index] + [decimal]$Case.Digital[$Index] +
        [decimal]$Case.RetainedHealthAg[$Index] + [decimal]$Case.AI[$Index]
}

$probabilityTotal = $distressProbability
foreach ($case in $cases) {
    $probabilityTotal += [decimal]$case.Probability
    $phoneShare = [decimal]$case.Phone[1] / $phoneMarket10
    $internetShare = [decimal]$case.Internet[1] / $internetMarket10
    '{0}: P5 revenue {1:N2} USD bn, P10 revenue {2:N2} USD bn, P10 phone share {3:P1}, P10 internet share {4:P1}' -f $case.ID, (Get-Revenue $case 0), (Get-Revenue $case 1), $phoneShare, $internetShare
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }
'Probability total: {0:N2}' -f $probabilityTotal
