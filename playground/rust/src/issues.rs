//! Deliberate problems that should show as diagnostics.

pub fn check(x: i32) -> i32 {
    let unused = 1; // rustc: unused variable
    return x; // clippy: needless return
}
