# Marriage Connect

Python + Django matrimonial web application.

## Setup (Windows)

1. Extract the ZIP and open the `Marriage-Connect` folder.
2. Run `powershell -ExecutionPolicy Bypass -File .\scripts\setup_windows.ps1`
   (first run creates `.env` from `.env.example`; set your passwords and run it again).
3. Optional, for PostgreSQL: `docker compose up -d db`
4. Run `powershell -ExecutionPolicy Bypass -File .\scripts\run_windows.ps1`
5. Open http://127.0.0.1:8000 and admin at http://127.0.0.1:8000/admin/

To create an admin user: `python manage.py createsuperuser` (with the venv active).

## Roadmap

- [x] Project structure and home page
- [ ] Mobile OTP registration and login (Django + Firebase Phone OTP)
- [ ] Matrimonial profile creation
- [ ] Search, interest, mutual match, private chat
- [ ] Photo privacy, block and report, admin dashboard
- [ ] Subscription and payment
