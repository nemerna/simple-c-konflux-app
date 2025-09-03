#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

void print_banner() {
    printf("=================================\n");
    printf("  Simple C Application v1.0     \n");
    printf("  Built for Konflux CI/CD       \n");
    printf("=================================\n\n");
}

void print_system_info() {
    time_t current_time;
    char* time_string;
    
    current_time = time(NULL);
    time_string = ctime(&current_time);
    
    printf("System Information:\n");
    printf("- Current time: %s", time_string);
    printf("- Application: Hello World C App\n");
    printf("- Compiled with: GCC/Clang\n");
    printf("- Ready for security scanning!\n\n");
}

int main(int argc, char *argv[]) {
    print_banner();
    
    // Handle command line arguments
    if (argc > 1) {
        printf("Hello, %s!\n", argv[1]);
        printf("You provided %d argument(s).\n\n", argc - 1);
    } else {
        printf("Hello, World from Konflux!\n");
        printf("Try running with your name as an argument.\n\n");
    }
    
    print_system_info();
    
    // Simple calculation to make the app do something
    int sum = 0;
    for (int i = 1; i <= 100; i++) {
        sum += i;
    }
    printf("Calculated sum 1-100: %d\n\n", sum);
    
    printf("Application completed successfully!\n");
    printf("Ready for Konflux build pipeline...\n");
    
    return 0;
}
