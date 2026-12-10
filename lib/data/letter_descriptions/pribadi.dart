const Map<String, String> pribadiLetterDescriptions = {
  'surat_pernyataan_pemilik_tempat_tinggal':
      'Pernyataan pemilik rumah, kos, atau kontrakan bahwa ia tidak keberatan alamatnya dipakai oleh penghuni. Biasa diminta saat mengurus pindah domisili atau administrasi kependudukan.',
  'surat_persetujuan_suami_istri':
      'Pernyataan persetujuan dari suami atau istri atas tindakan pasangannya. Dipakai saat mengajukan pinjaman, bekerja, menjual aset bersama, atau keperluan lain yang butuh izin pasangan.',
  'surat_pernyataan_kehilangan_ijazah':
      'Pernyataan bahwa ijazah asli hilang atau rusak. Dipakai sebagai syarat mengurus surat keterangan pengganti ijazah ke sekolah atau kampus.',
  'surat_pernyataan_tanggung_jawab_mutlak':
      'Pernyataan bahwa data atau dokumen yang diserahkan benar dan siap menanggung akibat hukumnya. Sering diminta instansi pemerintah saat pengajuan izin atau pencairan dana.',
  'surat_pernyataan_bersedia_ditempatkan':
      'Pernyataan kesediaan ditempatkan di wilayah mana pun oleh instansi atau perusahaan. Biasa menjadi syarat pendaftaran CPNS, BUMN, atau rekrutmen perusahaan.',
  'surat_pernyataan_tidak_menuntut':
      'Pernyataan bahwa pihak yang dirugikan tidak akan menuntut secara pidana maupun perdata. Dipakai setelah suatu kejadian, misalnya kecelakaan, diselesaikan secara kekeluargaan.',
  'surat_pernyataan_kepemilikan_kendaraan':
      'Pernyataan bahwa kendaraan bermotor adalah milik sah pribadi dan tidak dalam sengketa. Dipakai saat jual beli, mutasi, atau bila dokumen kendaraan belum atas nama sendiri.',
  'surat_kuasa_pengambilan_dokumen':
      'Surat kuasa kepada orang lain untuk mengambil dokumen di suatu instansi. Dipakai saat pemilik dokumen berhalangan datang sendiri, misalnya untuk mengambil ijazah atau KTP.',
  'surat_pernyataan_kebenaran_data_diri':
      'Pernyataan bahwa data diri dan dokumen yang dilampirkan benar. Biasa diminta saat pendaftaran kerja, beasiswa, sekolah, atau seleksi lainnya.',
  'surat_pernyataan_hak_asuh_anak':
      'Pernyataan kesepakatan hak asuh anak antara orang tua yang berpisah atau bercerai. Dipakai untuk mengurus administrasi anak, seperti sekolah atau dokumen kependudukan.',
  'surat_pernyataan_penggunaan_nama':
      'Pernyataan bahwa beberapa penulisan nama yang berbeda di dokumen merujuk pada orang yang sama. Dipakai saat ada selisih nama antara KTP, ijazah, atau akta.',
  'surat_pernyataan_kehilangan_barang':
      'Pernyataan kehilangan barang atau dokumen beserta keterangan kejadiannya. Dipakai sebagai syarat laporan ke kepolisian atau pengurusan dokumen pengganti.',
  'surat_izin_orang_tua_menikah':
      'Surat izin dari orang tua atau wali kepada anaknya untuk menikah dengan calon pasangan. Biasa menjadi syarat pendaftaran nikah di KUA atau catatan sipil.',
  'surat_kuasa_pengurusan_pajak_kendaraan':
      'Surat kuasa kepada orang lain untuk mengurus pajak, STNK, balik nama, atau mutasi kendaraan di Samsat. Dipakai saat pemilik kendaraan tidak bisa datang sendiri.',
  'surat_pernyataan_ganti_rugi':
      'Pernyataan kesanggupan mengganti kerugian yang dialami pihak lain akibat suatu kejadian. Dipakai untuk mencatat nominal dan cara pembayaran ganti rugi yang disepakati.',
  'surat_pernyataan_damai':
      'Kesepakatan damai antara dua pihak yang berselisih, disertai saksi. Dipakai untuk menyelesaikan masalah secara kekeluargaan agar tidak berlanjut ke jalur hukum.',
  'surat_pernyataan_menumpang_kk':
      'Pernyataan kepala keluarga yang bersedia menerima orang lain untuk menumpang di Kartu Keluarganya. Dipakai saat pindah domisili ke rumah kerabat atau orang lain.',
  'surat_pernyataan_penjamin':
      'Pernyataan kesediaan menjadi penjamin bagi seseorang. Dipakai untuk keperluan seperti kerja, sewa tempat tinggal, atau pendaftaran yang mensyaratkan penjamin.',
  'surat_pengunduran_diri_organisasi':
      'Surat pengunduran diri sebagai anggota atau pengurus organisasi. Dipakai saat ingin keluar dari organisasi, komunitas, atau kepanitiaan secara resmi.',
  'surat_izin_perjalanan_anak':
      'Surat izin orang tua untuk anak di bawah umur yang bepergian tanpa didampingi orang tua. Biasa diminta oleh maskapai, imigrasi, atau penyelenggara perjalanan.',
  'surat_kuasa_pengurusan_sertifikat_tanah':
      'Surat kuasa kepada orang lain untuk mengurus sertifikat tanah di Kantor Pertanahan. Dipakai saat pemilik tanah tidak bisa mengurusnya sendiri.',
  'surat_permohonan_penerbitan_akta_kelahiran':
      'Surat permohonan kepada Dinas Dukcapil untuk menerbitkan akta kelahiran anak. Dipakai orang tua atau wali saat mendaftarkan kelahiran anak.',
  'surat_permohonan_perbaikan_data_ktp':
      'Surat permohonan kepada Dinas Dukcapil untuk memperbaiki data yang salah di KTP elektronik. Dipakai saat ada kesalahan tanggal lahir, nama, pekerjaan, atau status perkawinan.',
  'surat_kuasa_pengambilan_uang_pensiun':
      'Surat kuasa dari pensiunan kepada orang lain untuk mengambil uang pensiun di kantor bayar. Dipakai saat pensiunan sedang sakit atau berhalangan datang sendiri.',
  'surat_pemberitahuan_berhenti_sewa_rumah':
      'Pemberitahuan dari penyewa kepada pemilik rumah bahwa sewa akan diakhiri pada tanggal tertentu. Sekaligus meminta pengembalian uang jaminan (deposit).',
  'surat_taukil_wali_nikah':
      'Surat dari wali nasab yang mewakilkan haknya menikahkan calon mempelai wanita kepada penghulu atau orang lain. Dipakai saat wali tidak bisa atau tidak ingin mengucapkan ijab sendiri.',
  'surat_perjanjian_pinjam_pakai_barang':
      'Perjanjian tertulis saat meminjamkan barang pribadi kepada orang lain. Mengatur lama pinjam, tanggung jawab atas kerusakan, dan pengembalian.',
  'surat_pernyataan_penanggung_biaya_perjalanan':
      'Pernyataan kesediaan menanggung seluruh biaya perjalanan seseorang ke luar negeri. Biasa dilampirkan sebagai surat sponsor saat mengajukan visa.',
  'surat_keberatan_gangguan_tetangga':
      'Surat keberatan yang disampaikan secara baik-baik kepada tetangga atas gangguan seperti kebisingan atau sampah. Dipakai sebelum meminta mediasi dari pengurus RT.',
  'surat_kuasa_ahli_waris':
      'Surat kuasa dari ahli waris kepada ahli waris lain untuk mengurus harta peninggalan almarhum. Dipakai misalnya untuk mencairkan tabungan, klaim asuransi, atau menutup rekening.',
  'surat_pernyataan_kesediaan_menjadi_wali_anak':
      'Pernyataan kesediaan seseorang menjadi wali dan menanggung anak yang orang tuanya meninggal atau tidak dapat mengasuh. Dipakai untuk pendaftaran sekolah atau urusan administrasi anak.',
};
