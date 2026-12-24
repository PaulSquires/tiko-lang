'' A WHOLE ARRAY AS A LOOP'S CONDITION: TKO0649 (fbc 1.10.1 refuses it, 1.20 does not
'' or crashes); and a character of a zstring variable, which is
'' text as a SELECT's subject: 'case 97' is 24 (TKO0714).
dim as long arr( 0 to 1 )
do until arr( ) : exit do : loop                  '' 5
do while arr( ) : exit do : loop                  '' 6
do : exit do : loop until arr( )                  '' 7
do : exit do : loop while arr( )                  '' 8
while arr( ) : exit while : wend                  '' 9
if arr( ) then print 1                            '' 10
dim as zstring * 8 z = "abc" : dim as wstring * 8 w = "abc"
select case z[ 0 ]
case 97 : print 1                                 '' 13
end select
select case ( w[ 0 ] )
case 90 to 99 : print 1                           '' 16
case is < 3 : print 1                             '' 17
end select
do until arr( 0 ) = 0 : exit do : loop
