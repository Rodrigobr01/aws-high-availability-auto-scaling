# Publicar pelo VS Code (Windows)
1. Extraia o ZIP e abra a pasta aws-high-availability-auto-scaling no VS Code (Arquivo > Abrir pasta).
2. Instale Git se necessário: https://git-scm.com/download/win ; reinicie o VS Code.
3. Abra Terminal > Novo terminal. Execute um comando por vez:
```powershell
git --version
git init -b main
git status
git add .
git diff --cached --stat
git commit -m "docs: document AWS scaling lab and IaC example"
```
Se Git solicitar identidade, configure git config user.name e git config user.email com seus próprios dados (preferencialmente e-mail noreply do GitHub).
4. Em https://github.com/new crie um repositório vazio chamado aws-high-availability-auto-scaling. Não inicialize README ou licença.
5. Execute:
```powershell
git remote add origin https://github.com/Rodrigobr01/aws-high-availability-auto-scaling.git
git push -u origin main
```
6. Autentique pelo navegador quando solicitado. Confira os arquivos e o README no GitHub. Não force push se o repositório já existir; clone-o primeiro.
7. Adicione tópicos aws, ec2, autoscaling, cloudwatch, terraform, portfolio. Fixe o projeto no perfil.
Nunca publique chaves AWS, arquivos tfstate, tokens ou evidências não anonimizadas.
