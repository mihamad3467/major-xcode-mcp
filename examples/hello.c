#include <stdio.h>

#if defined(__APPLE__)
__attribute__((visibility("default")))
const char* major_xcode_greeting(void) {
    return "Hello from MAJOR XCODE MCP (Apple ARM64 dylib)";
}
#endif

int main(void) {
    printf("Hello from MAJOR XCODE MCP!\n");
    return 0;
}
