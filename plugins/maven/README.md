# maven

This plugin adds aliases for Maven.

To use it, add `maven` to the plugins array in your zshrc file:

```zsh
plugins=(... maven)
```

## Aliases

- `mvnci` → `mvn clean install`
- `mvnciq` → `mvn clean install -DskipTests`
- `mvncp` → `mvn clean package`
- `mvnct` → `mvn clean test`
- `mvndep` → `mvn dependency:tree`
- `mvnprof` → `mvn help:active-profiles`
- `mvnrun` → `mvn spring-boot:run`
- `mvnup` → `mvn -U`
- `mvnver` → `mvn -v`