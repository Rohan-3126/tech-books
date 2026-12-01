1.1 Introduction

An Operating system provides services to the programs they run, some of which includes - executing new programs, opening and reading a file, allocating and managing
memory regionsand so on

This chapter provides a tour of the UNIX Operating System from a programmer's perspective

1.2 UNIX Architecture

An Operating System is a software which controls the hardware resources of the computer and provides an environment under which other programs run, and it's
generally called the kernel

+-----------------------------------------------------------------------+

|                             APPLICATIONS                              |
|   +-------------------+  +--------------------+  +----------------+   |
|   |   User Programs   |  |       Shells       |  |  Common Tools  |   |
|   | (e.g., your code) |  | (e.g., bash, zsh)  |  | (e.g., ls, cp) |   |
|   +---------+---------+  +---------+----------+  +-------+--------+   |
+-------------|----------------------|---------------------|------------+

|             |                      |                     |            |
|             v                      v                     v            |
|   +-------------------+            |                     |            |
|   |  C Library / User |            |                     |            |
|   |    Subroutines    |            |                     |            |
|   |  (e.g., printf)   |            |                     |            |
|   +---------+---------+            |                     |            |
+-------------|----------------------|---------------------|------------+

|             |                      |                     |            |
|             v                      v                     v            |
|   +---------------------------------------------------------------+   |
|   |                      SYSTEM CALL INTERFACE                    |   |
|   |                  (e.g., fork, read, write, open)              |   |
|   +--------------------------------+------------------------------+   |
+------------------------------------|----------------------------------+

|                                    v                                  |
|   +---------------------------------------------------------------+   |
|   |                            KERNEL                             |   |
|   |     (Process Control, Memory Management, File System, I/O)    |   |
|   +--------------------------------+------------------------------+   |
+------------------------------------|----------------------------------+
                                     v
                           [ PHYSICAL HARDWARE ]

