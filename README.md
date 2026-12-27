# ТендерСкан

Установка на Windows, работа, расписание и результаты проверок: [public/manual.txt](public/manual.txt). Сначала настройте локальную PostgreSQL и `.env`, затем `install.cmd` и `start.cmd`.

Стек: Next.js App Router, Drizzle, PostgreSQL, Cheerio, Playwright Core. `src/collect.ts` — запросы и фильтрация, `src/parse.ts` — извлечение полей, `src/snapshot.json` — начальная подборка, `src/app/api/data/route.ts` — хранение и планировщик. Не выставляйте приложение в сеть: оно рассчитано на одного человека без авторизации.
