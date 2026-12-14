# APUE Header (`apue.h`)

This directory contains the `apue.h` header file used in *Advanced Programming in the UNIX Environment, 3rd Edition*.

The header provides declarations for APUE helper functions, commonly used macros, and shared definitions required by the book's examples.

## Usage

Include the header in a C source file:

```c
#include "apue.h"
```

Compile from the repository root:

```bash
gcc -Wall -Wextra -Iinclude examples/example.c -o example
```

**Note:** The header is not compiled separately. Some APUE examples require additional supporting `.c` files to be linked during compilation.
