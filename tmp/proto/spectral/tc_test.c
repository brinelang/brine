__attribute__((target_clones("default","arch=x86-64-v4"))) double f(double *a, int n){double s=0;for(int i=0;i<n;i++)s+=a[i];return s;}
int main(){double a[4]={1,2,3,4};return (int)f(a,4);}
