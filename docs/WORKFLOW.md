# Development Workflow - Areca RAID Manager for Ubuntu

## Git Workflow

### Branching Strategy

- `main` - Stable release branch
- `develop` - Integration branch
- `feature/*` - New features
- `fix/*` - Bug fixes
- `release/*` - Release preparation

### Commit Convention

Use conventional commits:

```
feat: add support for Ubuntu 24.04
fix: correct service restart on upgrade
docs: update CLI reference
chore: update .gitignore
```

### Pull Request Process

1. Fork the repository
2. Create feature branch from `main`
3. Make changes with tests
4. Run ShellCheck on all scripts
5. Submit PR with description
6. Address review feedback
7. Merge when approved

## Release Process

1. Update version in scripts and documentation
2. Update CHANGELOG.md
3. Create release archive: `./scripts/build.sh`
4. Tag release: `git tag v1.0.1`
5. Push tag: `git push origin v1.0.1`
6. GitHub Actions creates release automatically

## CI/CD Pipeline

- **On Push/PR:** ShellCheck linting, script validation
- **On Tag:** Release archive creation, GitHub release

---

**Related:** [DEVELOPMENT.md](DEVELOPMENT.md) | [CONTRIBUTING.md](../CONTRIBUTING.md)
