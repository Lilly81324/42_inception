#include <stdio.h>

int main(int argc, char **argv)
{
	// Print Hello Word
	printf("Hello from Docker\n");

	// Then print all given parameters, if any
	for (int i = 0; i < argc; i++)
	{
		printf("%s\n", argv[i]);
	}
	return (0);
}