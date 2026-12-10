#include <stdio.h>
int main(void){ long long seed=42, acc=0; const char *letters="abcdefgh";
 for (long long k=0;k<3000000;k++){ seed=(seed*1103515245+12345)%2147483648LL; long long n=3+seed%4;
  for(long long i=0;i<n;i++){ seed=(seed*1103515245+12345)%2147483648LL; acc+=letters[seed/65536%8]; } }
 printf("%lld %lld\n",seed,acc); return 0; }
