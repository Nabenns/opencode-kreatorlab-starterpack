# Kreatorlab Skills untuk OpenCode

Panduan lokal untuk menggunakan skill Kreatorlab yang sudah kamu miliki di [OpenCode](https://opencode.ai). Repo ini **tidak menyertakan** file skill, scripts, references, assets, fonts, atau materi Kreatorlab lainnya.

> **Lisensi dan izin:** tiga skill Kreatorlab yang menjadi sasaran panduan ini melarang redistribusi publik tanpa izin tertulis. `voynann-naskah` juga tidak disertakan karena izin redistribusinya belum diverifikasi. Jangan fork dengan menambahkan konten skill sebelum memperoleh izin tertulis pemilik hak.

## Yang kamu perlukan

- OpenCode terpasang dan bisa dijalankan (`opencode --version`).
- Skill yang kamu miliki secara sah sudah ada di `~/.claude/skills/` dengan masing-masing direktori berisi `SKILL.md`.
- Hak penggunaan untuk menyalin skill itu ke lokasi OpenCode lokal. Instalasi script ini hanya lokal dan tidak mengunggah isi skill.
- Untuk pemrosesan video, cek kebutuhan runtime dan lisensi pihak ketiga pada dokumentasi yang menyertai skill milikmu.

## Instalasi

1. Clone starterpack ini:

   ```sh
   git clone https://github.com/Nabenns/opencode-kreatorlab-starterpack.git
   cd opencode-kreatorlab-starterpack
   ```

2. Pastikan OpenCode sudah terpasang:

   ```sh
   opencode --version
   ```

   Jika perintah tidak ditemukan, pasang OpenCode mengikuti [panduan resmi](https://opencode.ai/docs/).

3. Periksa dulu sumber lokal. Folder default adalah `~/.claude/skills`. Ganti dengan lokasi yang benar jika berbeda:

   ```sh
   ls ~/.claude/skills/kreatorlab-motion-3d/SKILL.md \
      ~/.claude/skills/kreatorlab-motion-graphics/SKILL.md \
      ~/.claude/skills/kreatorlab-video-editor/SKILL.md \
      ~/.claude/skills/voynann-naskah/SKILL.md
   ```

4. Jalankan installer. Mode ini menyalin ke `~/.config/opencode/skills`, tidak mengirim file ke jaringan:

   ```sh
   ./install.sh
   ```

   Untuk sumber skill lain:

   ```sh
   ./install.sh --source "$HOME/path/ke/skills"
   ```

   Untuk melihat rencana tanpa mengubah file:

   ```sh
   ./install.sh --dry-run
   ```

   Installer tidak menimpa direktori tujuan yang sudah ada. Jika muncul konflik, periksa dan pindahkan/simpan salinan tujuan secara manual sebelum mengulang.

5. Buka OpenCode dari proyekmu. Skill global akan ditemukan dari `~/.config/opencode/skills`. Cek daftar skill atau minta OpenCode memuat ID berikut secara eksplisit:

   - `kreatorlab-motion-3d`
   - `kreatorlab-motion-graphics`
   - `kreatorlab-video-editor`
   - `voynann-naskah`

   Jika belum muncul, restart sesi OpenCode, pastikan setiap folder punya `SKILL.md`, frontmatter punya `description`, dan tidak ada ID duplikat yang menimpa skill.

## Cara membatalkan

Installer hanya membuat folder untuk skill yang berhasil disalin. Untuk menghapus salinan yang dibuat, hapus folder tujuan yang sesuai secara manual dari `~/.config/opencode/skills/`. Jangan gunakan penghapusan massal jika folder tersebut berisi file lain.

## Kebutuhan per skill

Repo ini sengaja tidak menyalin atau mengulang instruksi dan daftar dependensi internal skill. Buka `README.md`, `PANDUAN.md`, dan `CREDITS.md` pada folder lokal milikmu untuk kebutuhan aktual dan ketentuan lisensi pihak ketiga. Kebutuhan tool dapat berbeda antar versi.

## Catatan format OpenCode

OpenCode membaca skill dari direktori berisi `SKILL.md`. Nama folder menentukan ID skill; field frontmatter `name` adalah nama tampilan. Format dasar:

```markdown
---
name: Nama Skill
 description: Kapan skill digunakan
---

Instruksi milikmu yang boleh digunakan di sini.
```

Contoh di atas hanya menunjukkan struktur format. Jangan mengganti placeholder dengan materi yang tidak kamu miliki haknya untuk dibagikan.

Lihat [dokumentasi Skills OpenCode](https://opencode.ai/docs/skills/) untuk lokasi discovery dan format terbaru.
