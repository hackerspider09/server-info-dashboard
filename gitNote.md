## Check current remote:
```
git remote -v

Output:
origin  git@github.com:hackerspider09/server-info-dashboard.git (fetch)
origin  git@github.com:hackerspider09/server-info-dashboard.git (push)
```

## Add Azure DevOps repo:
```
git remote add azure <repo-link>

Verify:
git remote -v

Output:
origin <github-repo-link>
azure  <azure-devops-repo-link>
```

## commit:
```
git add .
git commit -m "New changes"
```

## Push to GitHub:
```
git push origin main
```
## Push to Azure DevOps:
```
git push azure main
```