#include <stdio.h>
int main(void){
  printf("static const _Alignas(16) uint8_t br_rev16[16][16] = {\n");
  for(int k=0;k<16;k++){printf("  {");for(int i=0;i<16;i++)printf("%d%s",i<=k?k-i:i,i<15?",":"");printf("},\n");}
  printf("};\nstatic const _Alignas(16) uint8_t br_rotl16[16][16] = {\n");
  for(int k=0;k<16;k++){printf("  {");for(int i=0;i<16;i++)printf("%d%s",i<k?i+1:i==k?0:i,i<15?",":"");printf("},\n");}
  printf("};\n");}
