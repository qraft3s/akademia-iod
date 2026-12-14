# Akademia IOD – MVP

## Co zawiera
- responsywny panel nauki;
- rejestrację, logowanie i wylogowanie przez Supabase Auth;
- 6 działów kursu i przykładowe lekcje;
- testy jednokrotnego wyboru z automatycznym wynikiem;
- kazusy z urzędu i przedsiębiorstwa z modelowym omówieniem;
- bazę najważniejszych artykułów RODO;
- zapis zaliczonych lekcji i wyników testów w bazie Supabase;
- podgląd postępów po zalogowaniu.

## Wymagania
- projekt Supabase (darmowy plan wystarczy do testów);
- statyczny hosting HTTPS, np. Netlify, Vercel lub Cloudflare Pages.

## Konfiguracja bazy
1. Utwórz projekt w Supabase.
2. Otwórz SQL Editor.
3. Wklej całą zawartość `schema.sql` i uruchom.
4. W Authentication -> Providers upewnij się, że Email jest włączony.
5. W Authentication -> URL Configuration ustaw adres wdrożonej aplikacji jako Site URL oraz dodaj go do Redirect URLs.

## Konfiguracja aplikacji
1. W Supabase przejdź do Project Settings -> API.
2. Skopiuj Project URL oraz klucz `anon` / publishable (nigdy service_role).
3. Otwórz `index.html`.
4. Znajdź:
   `const SUPABASE_URL = "WSTAW_SUPABASE_PROJECT_URL";`
   `const SUPABASE_ANON_KEY = "WSTAW_SUPABASE_ANON_KEY";`
5. Wstaw własne wartości.
6. Zapisz plik.

## Publikacja
Najprościej:
1. Zaloguj się do Netlify.
2. Przeciągnij folder z plikiem `index.html` na obszar ręcznego wdrażania (Deploy manually).
3. Netlify utworzy publiczny adres HTTPS.
4. Wklej ten adres w Supabase -> Authentication -> URL Configuration.
5. Otwórz stronę na telefonie i komputerze, utwórz konto i sprawdź synchronizację.

Możesz też użyć Vercel lub Cloudflare Pages. Nie umieszczaj klucza `service_role` w kodzie przeglądarkowym.

## Ważne ograniczenia MVP
- Analizy kazusów są na razie zapisywane lokalnie w przeglądarce; nie synchronizują się między urządzeniami.
- Lekcje i testy są wbudowane w plik aplikacji. Baza zapisuje postęp użytkownika, nie treść kursu.
- W MVP nie ma panelu administratora do edycji kursu, resetowania haseł przez własny ekran ani certyfikatów.
- Treści edukacyjne należy weryfikować z aktualnym tekstem RODO, ustawą krajową i wytycznymi UODO przed użyciem zawodowym.

## Struktura
- `index.html` – aplikacja
- `schema.sql` – tabela postępów i polityki bezpieczeństwa RLS
- `README.md` – instrukcja uruchomienia
