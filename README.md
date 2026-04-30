# Experiments with cross builds

* How to target Windows/macOS from Linux ?
* How to target arm64 from x86 ?

# Conclusion

In Go, or zig, cross compilation is builtin, C++ takes more effort, straightforward way is to use zig to do the job.

# Testing

[Wine](https://gitlab.winehq.org/wine/wine) can be used for Windows PE testing.

[darlinghq](https://github.com/darlinghq/darling) can be used for Mach-O testing, but cannot run arm64.


