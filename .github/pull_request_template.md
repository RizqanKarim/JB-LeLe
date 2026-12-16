## Ringkasan Perubahan

<!-- Jelaskan secara singkat dan jelas perubahan apa yang dilakukan pada PR ini. -->

## Referensi Tiket Jira

- Tiket: [JBL-xxx](https://jira.example.com/browse/JBL-xxx)

## Jenis Perubahan

- [ ] Fitur baru (`feature`)
- [ ] Perbaikan bug (`bugfix`)
- [ ] Refactoring / peningkatan kualitas kode
- [ ] Pembaruan dokumentasi / konfigurasi CI/CD
- [ ] Perubahan skema database (migration)

## Checklist Definition of Done (DoD)

- [ ] Implementasi sudah sesuai dengan desain Figma dan kebutuhan PRD
- [ ] Migration aman (dapat di-rollback / tidak merusak data yang ada)
- [ ] Lulus pengecekan style kode Laravel Pint (`./vendor/bin/pint --test`)
- [ ] Lulus analisis statis PHPStan / Larastan (`./vendor/bin/phpstan analyse`)
- [ ] Seluruh automated test lulus (`php artisan test`)
- [ ] Tidak ada kredensial, API key, token, atau secret yang tertinggal di dalam kode
