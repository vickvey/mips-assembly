#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
  int n = 0;
  scanf("%d", &n);

  int i = 1;
  while(i <= n) {
    int tspc = 2 * (n - i);
    int j = 1;
    for(; j<=tspc/2; j++) printf(" ");

    j = 1;
    for(; j<=i; j++) printf("%d", j);

    j = i - 1;
    for(; j>=1; j--) printf("%d", j);
    
    j = 1;
    for(; j<=tspc/2; j++) printf(" ");
    printf("\n");
    i++;
  }

  return EXIT_SUCCESS;
}
