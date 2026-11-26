install dependencies

```bash
pnpm install
```

update dependencies

```bash
pnpm update
```

run locally

```bash
pnpm build
pnpm start
```

containerize

```bash
docker build -t vanilla-ts .
docker run --rm -it -p 8080:80 vanilla-ts
```
