# CI-node-demo — DevOps завдання 22–24

Навчальний Node.js-проєкт для демонстрації GitHub Actions CI, доповнений трьома прикладами для завдань з GitHub Actions, Docker і Terraform. У ньому немає справжніх паролів або токенів.

## Питання 22 — секрети, ShellCheck та Issue при помилці

Файли: `.github/workflows/q22-security.yml` та `q22/Yakovenko_script.sh`.

Workflow перевіряє, чи не потрапив у репозиторій файл `.env`, запускає Gitleaks для пошуку секретів у Git-історії та ShellCheck для Bash-скрипту. Якщо job перевірок завершується невдало, окремий job автоматично створює GitHub Issue з посиланням на запуск.

Щоб відтворити:

1. Завантажте цей каталог у власний GitHub-репозиторій.
2. У репозиторії відкрийте **Settings → Actions → General → Workflow permissions** і дозвольте `Read and write permissions` або залиште стандартні дозволи й перевірте, що workflow має `issues: write`.
3. Відкрийте **Actions → Q22 security checks → Run workflow** або надішліть push.
4. Для перевірки повідомлення про збій можна тимчасово внести контрольну помилку в окремій гілці, запустити workflow і потім прибрати її. Не додавайте реальні ключі чи паролі.

Gitleaks на персональному GitHub-акаунті не потребує ліцензійного секрету. У разі виявлення справжнього секрету його треба відкликати/замінити; простого видалення з останнього коміту недостатньо, якщо він уже потрапив в історію.

## Питання 23 — Docker Hub

Файли: `q23/Dockerfile`, `q23/.dockerignore`, `q23/package.json`, `q23/src/index.js` та `.github/workflows/q23-dockerhub.yml`.

Workflow збирає Node.js-застосунок і пушить його в Docker Hub. Перед запуском додайте у **Settings → Secrets and variables → Actions → New repository secret**:

| Назва секрету | Значення |
| --- | --- |
| `DOCKERHUB_USERNAME` | Ваш Docker Hub username у нижньому регістрі |
| `DOCKERHUB_TOKEN` | Docker Hub access token з правом запису |

Після push у гілку `main` workflow створює тег образу з коротким хешем коміту, наприклад `yourname/optima-devops-demo:a1b2c3d`. Результат перевірте у вкладці **Actions** та у профілі Docker Hub. Токен зберігайте лише в GitHub Secrets, не у файлах репозиторію.

## Питання 24 — Terraform та Ansible inventory

Файли: `q24/versions.tf`, `q24/variables.tf`, `q24/main.tf`, `q24/outputs.tf` і `q24/README.md`.

Список `var.servers` містить навчальні віртуальні сервери. Terraform створює локальний `inventory.ini` у форматі Ansible та виводить кількість серверів. IP-адреси з діапазону `192.0.2.0/24` зарезервовані для документації й не є адресами реальних серверів.

Команди з каталогу `q24`:

```bash
terraform init
terraform plan
terraform apply
terraform output virtual_server_count
cat inventory.ini
```

Підтвердіть `terraform apply`, ввівши `yes`. Після виконання можна переглянути згенерований inventory. Пояснення призначення `terraform.tfstate` і причини ігнорування його Git наведено в `q24/README.md`.

## Публікація та демонстрація

Після додавання файлів у ваш репозиторій запустіть workflow Q22. Для завдання Q23 додайте два Docker Hub secrets і запустіть workflow на `main`. Публічного посилання на репозиторій та підтвердження успішного пушу тут поки немає: вони з'являться після завантаження до вашого GitHub і Docker Hub.
