# Node.js Docker CI/CD

Навчальний Node.js-застосунок для практичної роботи № 9. GitHub Actions збирає Docker-образ, публікує його в Docker Hub і розгортає на Amazon EC2.

## Локальний запуск

```bash
docker build -t nodeapp:local .
docker run --rm -p 3000:3000 nodeapp:local
```

Відкрийте `http://localhost:3000`.

## GitHub Actions secrets

У **Settings → Secrets and variables → Actions → Repository secrets** додайте:

| Secret | Значення |
| --- | --- |
| `DOCKERHUB_USERNAME` | Ім’я користувача Docker Hub |
| `DOCKERHUB_TOKEN` | Docker Hub Personal Access Token |
| `EC2_HOST` | Публічна IP-адреса EC2 |
| `EC2_USER` | Користувач EC2, для Ubuntu — `ubuntu` |
| `EC2_SSH_KEY_B64` | Приватний SSH-ключ у Base64, одним рядком |

Не додавайте токен або приватний ключ до репозиторію.

## Автоматичне розгортання

Push до гілки `main` запускає workflow `.github/workflows/ci.yml`. Він встановлює залежності та збирає проєкт, створює Docker-образ із тегами короткого SHA коміту й назви гілки, публікує його в Docker Hub, а потім підключається до EC2 через SSH.

На EC2 workflow встановлює Docker за потреби, зупиняє попередній процес PM2, завантажує образ із Docker Hub і запускає контейнер `nodeapp` з автоматичним перезапуском. Після запуску виконується HTTP health check на `127.0.0.1:3000`.

Образ має бути публічним, щоб EC2 міг завантажити його без додаткової авторизації Docker Hub. Для доступу до застосунку з браузера поза EC2 потрібно додатково дозволити TCP/3000 у групі безпеки або налаштувати reverse proxy.
