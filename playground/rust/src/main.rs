mod issues;

/// Returns a greeting for `name`.
fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    println!("{}", greet("world"));
    issues::check(1);
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn returns_greeting() {
        assert_eq!(greet("world"), "Hello, world!");
    }
}
