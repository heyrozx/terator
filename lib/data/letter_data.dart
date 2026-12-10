import 'package:terator/data/letter_descriptions.dart';
import 'package:terator/data/letter_functions/bisnis/surat_kesepakatan_kerja.dart';
import 'package:terator/data/letter_functions/bisnis/surat_keterangan_tempat_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_penawaran_barang.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pesanan_barang.dart';
import 'package:terator/data/letter_functions/bisnis/surat_perjanjian_kerjasama.dart';
import 'package:terator/data/letter_functions/bisnis/surat_komplain_barang.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_izin_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pemutusan_kerjasama.dart';
import 'package:terator/data/letter_functions/bisnis/surat_kuasa_bisnis.dart';
import 'package:terator/data/letter_functions/bisnis/surat_peringatan_pembayaran.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_sponsorship.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pemberitahuan_kenaikan_harga.dart';
import 'package:terator/data/letter_functions/bisnis/surat_penunjukan_distributor.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_perpanjangan_kontrak_bisnis.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pernyataan_kerahasiaan_bisnis.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pengembalian_barang.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_kredit_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_perjanjian_jual_beli.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pengajuan_tender.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_menjadi_supplier.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_domisili.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_tidak_mampu.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_ktp.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_usaha.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_belum_memiliki_rumah.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_kelahiran.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_kematian.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_pindah.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_nikah.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_berkelakuan_baik.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_ahli_waris.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_penghasilan_warga.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_skck.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_beda_nama.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_janda_duda.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_tanah.dart';
import 'package:terator/data/letter_functions/desa/surat_permohonan_bantuan_sosial.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_tidak_sengketa.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_izin_keramaian.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_belum_pernah_menikah.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_kehilangan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_sehat_jasmani_rohani.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_izin_sakit.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_keterangan_bebas_narkoba.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_persetujuan_tindakan_medis.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_rujukan_medis.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_riwayat_penyakit.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_tidak_buta_warna.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_tidak_hamil.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_bantuan_biaya_pengobatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_rekam_medis.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_alergi_obat.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_izin_perawatan_anak.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_visum.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_tidak_merokok.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_second_opinion.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_golongan_darah.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_cuti_sakit_berkepanjangan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_penolakan_tindakan_medis.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_kesehatan_mental.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_kepemilikan_harta.dart';
import 'package:terator/data/letter_functions/keuangan/surat_kwitansi_pembayaran.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pinjaman.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_hutang.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_pelunasan_hutang.dart';
import 'package:terator/data/letter_functions/keuangan/surat_kuasa_pengurusan_keuangan.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pengembalian_dana.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_penghasilan.dart';
import 'package:terator/data/letter_functions/keuangan/surat_perjanjian_sewa_rumah.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_izin_tidak_masuk_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_lamaran_pekerjaan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_pengunduran_diri.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_izin_cuti_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_magang_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_pernyataan_kesediaan_bekerja_paruh_waktu.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_kenaikan_gaji.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_kenaikan_jabatan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_mutasi_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_perpanjangan_kontrak_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_cuti_melahirkan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_reimbursement_biaya.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_surat_keterangan_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_pernyataan_tidak_bekerja_di_tempat_lain.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_pernyataan_kerahasiaan_perusahaan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_pernyataan_bersedia_mengikuti_peraturan_perusahaan.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_kehilangan_ijazah.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_kesanggupan_membayar_ukt.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_pemilik_tempat_tinggal.dart';
import 'package:terator/data/letter_functions/pribadi/surat_persetujuan_suami_istri.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_tanggung_jawab_mutlak.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_bersedia_ditempatkan.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_tidak_menuntut.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_kepemilikan_kendaraan.dart';
import 'package:terator/data/letter_functions/pribadi/surat_kuasa_pengambilan_dokumen.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_kebenaran_data_diri.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_hak_asuh_anak.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_penggunaan_nama.dart';
import 'package:terator/data/letter_functions/sekolah/surat_izin_tidak_masuk_sekolah.dart';
import 'package:terator/data/letter_functions/sekolah/surat_keterangan_penghasilan_orang_tua.dart';
import 'package:terator/data/letter_functions/sekolah/surat_perjanjian_tidak_mengulangi_kesalahan.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_beasiswa.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_pindah_sekolah.dart';
import 'package:terator/data/letter_functions/sekolah/surat_pernyataan_tidak_menerima_beasiswa.dart';
import 'package:terator/data/letter_functions/sekolah/surat_persetujuan_orang_tua.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_cuti_akademik.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_aktif_kembali_kuliah.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_dispensasi.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_pindah_jurusan.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_keringanan_biaya_spp.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_pengantar_penelitian.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_pengantar_magang.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_ujian_susulan.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_surat_keterangan_aktif_kuliah.dart';
import 'package:terator/data/letter_functions/sekolah/surat_pernyataan_bebas_plagiarisme.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_maaf.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_belum_menikah.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_cerai.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_kebenaran_dokumen.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_keluarga_tentang_kematian.dart';
import 'package:terator/data/letter_functions/umum/surat_undangan_acara.dart';
import 'package:terator/data/letter_functions/umum/surat_ucapan_terima_kasih.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_sumbangan.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_bantuan_dana_acara.dart';
import 'package:terator/data/letter_functions/umum/surat_pengaduan_umum.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_tidak_keberatan.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_hibah.dart';
import 'package:terator/data/letter_functions/umum/surat_wasiat.dart';
import 'package:terator/data/letter_functions/umum/surat_pemberitahuan_pindah_alamat.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_tidak_terlibat_kasus_hukum.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_legalisir_ijazah.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_surat_rekomendasi.dart';
import 'package:terator/data/letter_functions/sekolah/surat_pengunduran_diri_mahasiswa.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_perpanjangan_masa_studi.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_pengajuan_judul_skripsi.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_cicilan_biaya_kuliah.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_perbaikan_nilai.dart';
import 'package:terator/data/letter_functions/sekolah/surat_pernyataan_orang_tua_siswa_baru.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_penggantian_kartu_pelajar.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_peminjaman_ruangan_kampus.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_kerja_jarak_jauh.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_penyesuaian_jam_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_kasbon_karyawan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_mengikuti_pelatihan_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_penerimaan_tawaran_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_penolakan_tawaran_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_penjadwalan_ulang_wawancara.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_keberatan_surat_peringatan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_serah_terima_pekerjaan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_pensiun_dini.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_kartu_keluarga.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_jalan.dart';
import 'package:terator/data/letter_functions/desa/surat_laporan_tamu_menginap.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_belum_bekerja.dart';
import 'package:terator/data/letter_functions/desa/surat_undangan_rapat_warga.dart';
import 'package:terator/data/letter_functions/desa/surat_permohonan_perbaikan_fasilitas_umum.dart';
import 'package:terator/data/letter_functions/desa/surat_permohonan_izin_renovasi_rumah.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_kepemilikan_ternak.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_petani.dart';
import 'package:terator/data/letter_functions/desa/surat_laporan_gangguan_keamanan.dart';
import 'package:terator/data/letter_functions/bisnis/surat_konfirmasi_pesanan.dart';
import 'package:terator/data/letter_functions/bisnis/surat_penagihan_pembayaran.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permintaan_penawaran_harga.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pemberitahuan_libur_operasional.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pembatalan_pesanan.dart';
import 'package:terator/data/letter_functions/bisnis/surat_perjanjian_kemitraan_reseller.dart';
import 'package:terator/data/letter_functions/bisnis/surat_perjanjian_sewa_tempat_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_perjanjian_konsinyasi.dart';
import 'package:terator/data/letter_functions/bisnis/surat_berita_acara_serah_terima_barang.dart';
import 'package:terator/data/letter_functions/bisnis/surat_perjanjian_bagi_hasil.dart';
import 'package:terator/data/letter_functions/umum/surat_kuasa_umum.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_audiensi.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_peminjaman_tempat.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_peminjaman_barang.dart';
import 'package:terator/data/letter_functions/umum/surat_pemberitahuan_kegiatan.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_kesanggupan.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_informasi_publik.dart';
import 'package:terator/data/letter_functions/umum/surat_pemberitahuan_pembatalan_acara.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_rekomendasi.dart';
import 'package:terator/data/letter_functions/umum/surat_somasi.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_kehilangan_barang.dart';
import 'package:terator/data/letter_functions/pribadi/surat_izin_orang_tua_menikah.dart';
import 'package:terator/data/letter_functions/pribadi/surat_kuasa_pengurusan_pajak_kendaraan.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_ganti_rugi.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_damai.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_menumpang_kk.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_penjamin.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pengunduran_diri_organisasi.dart';
import 'package:terator/data/letter_functions/pribadi/surat_izin_perjalanan_anak.dart';
import 'package:terator/data/letter_functions/pribadi/surat_kuasa_pengurusan_sertifikat_tanah.dart';
import 'package:terator/data/letter_functions/keuangan/surat_perjanjian_hutang_piutang.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_restrukturisasi_kredit.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_sumber_dana.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_penjamin_pinjaman.dart';
import 'package:terator/data/letter_functions/keuangan/surat_perjanjian_gadai.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_penghapusan_denda.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_penutupan_rekening.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pemblokiran_rekening.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pelunasan_dipercepat.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pengambilan_jaminan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_pulang_atas_permintaan_sendiri.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_keringanan_biaya_rumah_sakit.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_kesediaan_donor_darah.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_bersedia_isolasi_mandiri.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_kuasa_pengambilan_hasil_laboratorium.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_pindah_faskes_bpjs.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_menanggung_biaya_perawatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_klaim_asuransi_kesehatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_izin_kontrol_kesehatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_persetujuan_imunisasi_anak.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_pindah_kelas.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_surat_keterangan_lulus.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_izin_kegiatan_osis.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_perbaikan_data_siswa.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_kunjungan_edukasi.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_penggantian_dosen_pembimbing.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_ujian_skripsi.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_surat_keterangan_bebas_pustaka.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_transkrip_nilai.dart';
import 'package:terator/data/letter_functions/sekolah/surat_permohonan_konversi_nilai_mbkm.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_pembayaran_thr.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_izin_pulang_lebih_awal.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_izin_datang_terlambat.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_pembatalan_pengunduran_diri.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_pengembalian_ijazah.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_laporan_kecelakaan_kerja.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_perubahan_data_karyawan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_pengangkatan_karyawan_tetap.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_pengaduan_karyawan.dart';
import 'package:terator/data/letter_functions/pekerjaan/surat_permohonan_pembayaran_upah_lembur.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_pindah_datang.dart';
import 'package:terator/data/letter_functions/desa/surat_pengantar_pembuatan_kia.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_anak_yatim_piatu.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_kepemilikan_rumah.dart';
import 'package:terator/data/letter_functions/desa/surat_keterangan_terdampak_bencana.dart';
import 'package:terator/data/letter_functions/desa/surat_permohonan_peminjaman_balai_desa.dart';
import 'package:terator/data/letter_functions/desa/surat_pemberitahuan_kerja_bakti.dart';
import 'package:terator/data/letter_functions/desa/surat_pemberitahuan_iuran_warga.dart';
import 'package:terator/data/letter_functions/desa/surat_pengunduran_diri_ketua_rt.dart';
import 'package:terator/data/letter_functions/desa/surat_permohonan_izin_pemakaman.dart';
import 'package:terator/data/letter_functions/bisnis/surat_penawaran_kerjasama_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_penolakan_penawaran_bisnis.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pemberitahuan_keterlambatan_pengiriman.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_penundaan_pembayaran_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_pemberitahuan_perubahan_rekening_usaha.dart';
import 'package:terator/data/letter_functions/bisnis/surat_undangan_peluncuran_produk.dart';
import 'package:terator/data/letter_functions/bisnis/surat_garansi_produk.dart';
import 'package:terator/data/letter_functions/bisnis/surat_ucapan_terima_kasih_mitra_bisnis.dart';
import 'package:terator/data/letter_functions/bisnis/surat_permohonan_kerjasama_endorsement.dart';
import 'package:terator/data/letter_functions/bisnis/surat_jalan_pengiriman_barang.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_narasumber_kegiatan.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_kerja_sama_kegiatan.dart';
import 'package:terator/data/letter_functions/umum/surat_pemberitahuan_berhalangan_hadir.dart';
import 'package:terator/data/letter_functions/umum/surat_pernyataan_kesediaan_menjadi_relawan.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_klarifikasi.dart';
import 'package:terator/data/letter_functions/umum/surat_pengajuan_keberatan_keputusan.dart';
import 'package:terator/data/letter_functions/umum/surat_pencabutan_surat_kuasa.dart';
import 'package:terator/data/letter_functions/umum/surat_penyampaian_laporan_pertanggungjawaban.dart';
import 'package:terator/data/letter_functions/umum/surat_mandat_perwakilan.dart';
import 'package:terator/data/letter_functions/umum/surat_permohonan_perbaikan_data.dart';
import 'package:terator/data/letter_functions/pribadi/surat_permohonan_penerbitan_akta_kelahiran.dart';
import 'package:terator/data/letter_functions/pribadi/surat_permohonan_perbaikan_data_ktp.dart';
import 'package:terator/data/letter_functions/pribadi/surat_kuasa_pengambilan_uang_pensiun.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pemberitahuan_berhenti_sewa_rumah.dart';
import 'package:terator/data/letter_functions/pribadi/surat_taukil_wali_nikah.dart';
import 'package:terator/data/letter_functions/pribadi/surat_perjanjian_pinjam_pakai_barang.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_penanggung_biaya_perjalanan.dart';
import 'package:terator/data/letter_functions/pribadi/surat_keberatan_gangguan_tetangga.dart';
import 'package:terator/data/letter_functions/pribadi/surat_kuasa_ahli_waris.dart';
import 'package:terator/data/letter_functions/pribadi/surat_pernyataan_kesediaan_menjadi_wali_anak.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pembukaan_rekening.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_rekening_koran.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_klaim_asuransi_kendaraan.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pencairan_jht.dart';
import 'package:terator/data/letter_functions/keuangan/surat_sanggahan_transaksi.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_perbaikan_data_slik.dart';
import 'package:terator/data/letter_functions/keuangan/surat_perjanjian_jual_beli_cicilan.dart';
import 'package:terator/data/letter_functions/keuangan/surat_pernyataan_tidak_memiliki_pinjaman.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pengaktifan_rekening.dart';
import 'package:terator/data/letter_functions/keuangan/surat_permohonan_pengurangan_pbb.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_reaktivasi_bpjs_kesehatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_kuasa_pengurusan_bpjs_kesehatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pernyataan_bebas_penyakit_menular.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_medical_check_up.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_penyuluhan_kesehatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_peminjaman_ambulans.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_rehabilitasi_narkoba.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_pengaduan_pelayanan_kesehatan.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_permohonan_penjadwalan_ulang_operasi.dart';
import 'package:terator/data/letter_functions/kesehatan/surat_izin_mendampingi_keluarga_rawat_inap.dart';

// Letter key => Premium true/false
// Each category has minimum 7 premium letters.
final premiumLetterMap = {
  // ─── Sekolah (7) ───
  'surat_permohonan_beasiswa': true,
  'surat_permohonan_pindah_sekolah': true,
  'surat_permohonan_cuti_akademik': true,
  'surat_permohonan_pindah_jurusan': true,
  'surat_permohonan_keringanan_biaya_spp': true,
  'surat_permohonan_pengantar_penelitian': true,
  'surat_pernyataan_bebas_plagiarisme': true,

  // ─── Pekerjaan (7) ───
  'surat_pernyataan_kesediaan_bekerja_paruh_waktu': true,
  'surat_permohonan_kenaikan_gaji': true,
  'surat_permohonan_kenaikan_jabatan': true,
  'surat_permohonan_mutasi_kerja': true,
  'surat_permohonan_perpanjangan_kontrak_kerja': true,
  'surat_permohonan_cuti_melahirkan': true,
  'surat_pernyataan_kerahasiaan_perusahaan': true,

  // ─── Desa (7) ───
  'surat_pengantar_nikah': true,
  'surat_keterangan_ahli_waris': true,
  'surat_keterangan_usaha': true,
  'surat_keterangan_tanah': true,
  'surat_keterangan_tidak_sengketa': true,
  'surat_keterangan_janda_duda': true,
  'surat_keterangan_beda_nama': true,

  // ─── Bisnis (7) ───
  'surat_permohonan_izin_usaha': true,
  'surat_kuasa_bisnis': true,
  'surat_penawaran_barang': true,
  'surat_penunjukan_distributor': true,
  'surat_pernyataan_kerahasiaan_bisnis': true,
  'surat_perjanjian_jual_beli': true,
  'surat_pengajuan_tender': true,

  // ─── Umum (7) ───
  'surat_pernyataan_cerai': true,
  'surat_pernyataan_hibah': true,
  'surat_wasiat': true,
  'surat_pernyataan_tidak_terlibat_kasus_hukum': true,
  'surat_pernyataan_tidak_keberatan': true,
  'surat_permohonan_bantuan_dana_acara': true,
  'surat_pengaduan_umum': true,

  // ─── Pribadi (7) ───
  'surat_pernyataan_tanggung_jawab_mutlak': true,
  'surat_pernyataan_bersedia_ditempatkan': true,
  'surat_pernyataan_tidak_menuntut': true,
  'surat_pernyataan_kepemilikan_kendaraan': true,
  'surat_kuasa_pengambilan_dokumen': true,
  'surat_pernyataan_hak_asuh_anak': true,
  'surat_pernyataan_penggunaan_nama': true,

  // ─── Keuangan (7) ───
  'surat_perjanjian_sewa_rumah': true,
  'surat_kuasa_pengurusan_keuangan': true,
  'surat_pernyataan_penghasilan': true,
  'surat_permohonan_pinjaman': true,
  'surat_pernyataan_hutang': true,
  'surat_pernyataan_pelunasan_hutang': true,
  'surat_permohonan_pengembalian_dana': true,

  // ─── Kesehatan (7) ───
  'surat_keterangan_bebas_narkoba': true,
  'surat_permohonan_visum': true,
  'surat_permohonan_second_opinion': true,
  'surat_penolakan_tindakan_medis': true,
  'surat_pernyataan_kesehatan_mental': true,
  'surat_persetujuan_tindakan_medis': true,
  'surat_permohonan_rekam_medis': true,
  // ─── Sekolah (baru: 8 premium, 2 gratis) ───
  'surat_permohonan_surat_rekomendasi': true,
  'surat_pengunduran_diri_mahasiswa': true,
  'surat_permohonan_perpanjangan_masa_studi': true,
  'surat_permohonan_pengajuan_judul_skripsi': true,
  'surat_permohonan_cicilan_biaya_kuliah': true,
  'surat_pernyataan_orang_tua_siswa_baru': true,
  'surat_permohonan_penggantian_kartu_pelajar': true,
  'surat_permohonan_peminjaman_ruangan_kampus': true,
  // ─── Pekerjaan (baru: 8 premium, 2 gratis) ───
  'surat_permohonan_kerja_jarak_jauh': true,
  'surat_permohonan_mengikuti_pelatihan_kerja': true,
  'surat_penerimaan_tawaran_kerja': true,
  'surat_penolakan_tawaran_kerja': true,
  'surat_permohonan_penjadwalan_ulang_wawancara': true,
  'surat_keberatan_surat_peringatan': true,
  'surat_serah_terima_pekerjaan': true,
  'surat_permohonan_pensiun_dini': true,
  // ─── Desa (baru: 8 premium, 2 gratis) ───
  'surat_laporan_tamu_menginap': true,
  'surat_keterangan_belum_bekerja': true,
  'surat_undangan_rapat_warga': true,
  'surat_permohonan_perbaikan_fasilitas_umum': true,
  'surat_permohonan_izin_renovasi_rumah': true,
  'surat_keterangan_kepemilikan_ternak': true,
  'surat_keterangan_petani': true,
  'surat_laporan_gangguan_keamanan': true,
  // ─── Bisnis (baru: 8 premium, 2 gratis) ───
  'surat_permintaan_penawaran_harga': true,
  'surat_pemberitahuan_libur_operasional': true,
  'surat_pembatalan_pesanan': true,
  'surat_perjanjian_kemitraan_reseller': true,
  'surat_perjanjian_sewa_tempat_usaha': true,
  'surat_perjanjian_konsinyasi': true,
  'surat_berita_acara_serah_terima_barang': true,
  'surat_perjanjian_bagi_hasil': true,
  // ─── Umum (baru: 8 premium, 2 gratis) ───
  'surat_permohonan_audiensi': true,
  'surat_permohonan_peminjaman_barang': true,
  'surat_pemberitahuan_kegiatan': true,
  'surat_pernyataan_kesanggupan': true,
  'surat_permohonan_informasi_publik': true,
  'surat_pemberitahuan_pembatalan_acara': true,
  'surat_permohonan_rekomendasi': true,
  'surat_somasi': true,
  // ─── Pribadi (baru: 8 premium, 2 gratis) ───
  'surat_kuasa_pengurusan_pajak_kendaraan': true,
  'surat_pernyataan_ganti_rugi': true,
  'surat_pernyataan_damai': true,
  'surat_pernyataan_menumpang_kk': true,
  'surat_pernyataan_penjamin': true,
  'surat_pengunduran_diri_organisasi': true,
  'surat_izin_perjalanan_anak': true,
  'surat_kuasa_pengurusan_sertifikat_tanah': true,
  // ─── Keuangan (baru: 8 premium, 2 gratis) ───
  'surat_perjanjian_hutang_piutang': true,
  'surat_permohonan_restrukturisasi_kredit': true,
  'surat_pernyataan_sumber_dana': true,
  'surat_pernyataan_penjamin_pinjaman': true,
  'surat_perjanjian_gadai': true,
  'surat_permohonan_pemblokiran_rekening': true,
  'surat_permohonan_pelunasan_dipercepat': true,
  'surat_permohonan_pengambilan_jaminan': true,
  // ─── Kesehatan (baru: 8 premium, 2 gratis) ───
  'surat_pernyataan_pulang_atas_permintaan_sendiri': true,
  'surat_permohonan_keringanan_biaya_rumah_sakit': true,
  'surat_kuasa_pengambilan_hasil_laboratorium': true,
  'surat_permohonan_pindah_faskes_bpjs': true,
  'surat_pernyataan_menanggung_biaya_perawatan': true,
  'surat_permohonan_klaim_asuransi_kesehatan': true,
  'surat_permohonan_izin_kontrol_kesehatan': true,
  'surat_persetujuan_imunisasi_anak': true,
  // ─── 1.8.1: 10 surat baru per kategori, semuanya Premium ───
  'surat_permohonan_pindah_kelas': true,
  'surat_permohonan_surat_keterangan_lulus': true,
  'surat_permohonan_izin_kegiatan_osis': true,
  'surat_permohonan_perbaikan_data_siswa': true,
  'surat_permohonan_kunjungan_edukasi': true,
  'surat_permohonan_penggantian_dosen_pembimbing': true,
  'surat_permohonan_ujian_skripsi': true,
  'surat_permohonan_surat_keterangan_bebas_pustaka': true,
  'surat_permohonan_transkrip_nilai': true,
  'surat_permohonan_konversi_nilai_mbkm': true,
  'surat_permohonan_pembayaran_thr': true,
  'surat_izin_pulang_lebih_awal': true,
  'surat_izin_datang_terlambat': true,
  'surat_permohonan_pembatalan_pengunduran_diri': true,
  'surat_permohonan_pengembalian_ijazah': true,
  'surat_laporan_kecelakaan_kerja': true,
  'surat_permohonan_perubahan_data_karyawan': true,
  'surat_permohonan_pengangkatan_karyawan_tetap': true,
  'surat_pengaduan_karyawan': true,
  'surat_permohonan_pembayaran_upah_lembur': true,
  'surat_pengantar_pindah_datang': true,
  'surat_pengantar_pembuatan_kia': true,
  'surat_keterangan_anak_yatim_piatu': true,
  'surat_keterangan_kepemilikan_rumah': true,
  'surat_keterangan_terdampak_bencana': true,
  'surat_permohonan_peminjaman_balai_desa': true,
  'surat_pemberitahuan_kerja_bakti': true,
  'surat_pemberitahuan_iuran_warga': true,
  'surat_pengunduran_diri_ketua_rt': true,
  'surat_permohonan_izin_pemakaman': true,
  'surat_penawaran_kerjasama_usaha': true,
  'surat_penolakan_penawaran_bisnis': true,
  'surat_pemberitahuan_keterlambatan_pengiriman': true,
  'surat_permohonan_penundaan_pembayaran_usaha': true,
  'surat_pemberitahuan_perubahan_rekening_usaha': true,
  'surat_undangan_peluncuran_produk': true,
  'surat_garansi_produk': true,
  'surat_ucapan_terima_kasih_mitra_bisnis': true,
  'surat_permohonan_kerjasama_endorsement': true,
  'surat_jalan_pengiriman_barang': true,
  'surat_permohonan_narasumber_kegiatan': true,
  'surat_permohonan_kerja_sama_kegiatan': true,
  'surat_pemberitahuan_berhalangan_hadir': true,
  'surat_pernyataan_kesediaan_menjadi_relawan': true,
  'surat_permohonan_klarifikasi': true,
  'surat_pengajuan_keberatan_keputusan': true,
  'surat_pencabutan_surat_kuasa': true,
  'surat_penyampaian_laporan_pertanggungjawaban': true,
  'surat_mandat_perwakilan': true,
  'surat_permohonan_perbaikan_data': true,
  'surat_permohonan_penerbitan_akta_kelahiran': true,
  'surat_permohonan_perbaikan_data_ktp': true,
  'surat_kuasa_pengambilan_uang_pensiun': true,
  'surat_pemberitahuan_berhenti_sewa_rumah': true,
  'surat_taukil_wali_nikah': true,
  'surat_perjanjian_pinjam_pakai_barang': true,
  'surat_pernyataan_penanggung_biaya_perjalanan': true,
  'surat_keberatan_gangguan_tetangga': true,
  'surat_kuasa_ahli_waris': true,
  'surat_pernyataan_kesediaan_menjadi_wali_anak': true,
  'surat_permohonan_pembukaan_rekening': true,
  'surat_permohonan_rekening_koran': true,
  'surat_permohonan_klaim_asuransi_kendaraan': true,
  'surat_permohonan_pencairan_jht': true,
  'surat_sanggahan_transaksi': true,
  'surat_permohonan_perbaikan_data_slik': true,
  'surat_perjanjian_jual_beli_cicilan': true,
  'surat_pernyataan_tidak_memiliki_pinjaman': true,
  'surat_permohonan_pengaktifan_rekening': true,
  'surat_permohonan_pengurangan_pbb': true,
  'surat_permohonan_reaktivasi_bpjs_kesehatan': true,
  'surat_kuasa_pengurusan_bpjs_kesehatan': true,
  'surat_pernyataan_bebas_penyakit_menular': true,
  'surat_permohonan_medical_check_up': true,
  'surat_permohonan_penyuluhan_kesehatan': true,
  'surat_permohonan_peminjaman_ambulans': true,
  'surat_permohonan_rehabilitasi_narkoba': true,
  'surat_pengaduan_pelayanan_kesehatan': true,
  'surat_permohonan_penjadwalan_ulang_operasi': true,
  'surat_izin_mendampingi_keluarga_rawat_inap': true,
};

class LetterData {
  static String html(String key,
      {String? image,
      LetterModel? letter,
      AccountModel? account,
      Map<String, String>? vars}) {
    List<Map<String, dynamic>> data =
        letterDataMap(image, letter: letter, account: account, vars: vars)
            .where((element) => element['key'] == key)
            .toList();
    if (data.isEmpty) return '';
    return data[0]['html'];
  }

  /// Short description of the letter behind [key], or null if it has none.
  static String? description(String key) => letterDescriptions[key];

  /// Fillable fields declared by the template behind [key].
  static List<LetterVariable> variables(String key) {
    final data = letterDataMap(null).where((element) => element['key'] == key);
    if (data.isEmpty) return const [];
    return data.first['variables'] as List<LetterVariable>;
  }

  static List<Map<String, dynamic>> listLetters({String q = ''}) {
    List<Map<String, dynamic>> result = [
      {
        "id": 1,
        "title": "Surat Sekolah",
        "letters": [
          {
            "key": "surat_izin_tidak_masuk_sekolah",
            "title": "Surat Izin Tidak Masuk Sekolah",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_pindah_sekolah",
            "title": "Surat Permohonan Pindah Sekolah",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_beasiswa",
            "title": "Surat Permohonan Beasiswa",
            "subtitle": "SMP/SMA",
          },
          {
            "key": "surat_pernyataan_tidak_menerima_beasiswa",
            "title": "Surat Pernyataan Tidak Menerima Beasiswa",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_keterangan_penghasilan_orang_tua",
            "title": "Surat Keterangan Penghasilan Orang Tua",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_persetujuan_orang_tua",
            "title": "Surat Persetujuan Orang Tua",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_perjanjian_tidak_mengulangi_kesalahan",
            "title": "Surat Perjanjian Tidak Mengulangi Kesalahan",
            "subtitle": "SMP/SMA"
          },
          // ─── 10 Surat Sekolah Baru ───
          {
            "key": "surat_permohonan_cuti_akademik",
            "title": "Surat Permohonan Cuti Akademik",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_aktif_kembali_kuliah",
            "title": "Surat Permohonan Aktif Kembali Kuliah",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_dispensasi",
            "title": "Surat Permohonan Dispensasi",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_pindah_jurusan",
            "title": "Surat Permohonan Pindah Jurusan",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_keringanan_biaya_spp",
            "title": "Surat Permohonan Keringanan Biaya SPP",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_pengantar_penelitian",
            "title": "Surat Permohonan Surat Pengantar Penelitian",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_pengantar_magang",
            "title": "Surat Permohonan Surat Pengantar Magang/PKL",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_ujian_susulan",
            "title": "Surat Permohonan Mengikuti Ujian Susulan",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_surat_keterangan_aktif_kuliah",
            "title": "Surat Permohonan Surat Keterangan Aktif Kuliah",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_pernyataan_bebas_plagiarisme",
            "title": "Surat Pernyataan Bebas Plagiarisme",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_legalisir_ijazah",
            "title": "Surat Permohonan Legalisir Ijazah",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_surat_rekomendasi",
            "title": "Surat Permohonan Surat Rekomendasi Dosen",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_pengunduran_diri_mahasiswa",
            "title": "Surat Pengunduran Diri Mahasiswa",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_perpanjangan_masa_studi",
            "title": "Surat Permohonan Perpanjangan Masa Studi",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_pengajuan_judul_skripsi",
            "title": "Surat Permohonan Pengajuan Judul Skripsi",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_cicilan_biaya_kuliah",
            "title": "Surat Permohonan Cicilan Biaya Kuliah",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_perbaikan_nilai",
            "title": "Surat Permohonan Perbaikan Nilai",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_pernyataan_orang_tua_siswa_baru",
            "title": "Surat Pernyataan Orang Tua Siswa Baru",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_penggantian_kartu_pelajar",
            "title": "Surat Permohonan Penggantian Kartu Pelajar/KTM",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_peminjaman_ruangan_kampus",
            "title": "Surat Permohonan Peminjaman Ruangan Kampus",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_pernyataan_kesanggupan_membayar_ukt",
            "title": "Surat Pernyataan Kesanggupan Membayar UKT",
            "subtitle": "Kuliah/Kampus"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_permohonan_pindah_kelas",
            "title": "Surat Permohonan Pindah Kelas",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_surat_keterangan_lulus",
            "title": "Surat Permohonan Surat Keterangan Lulus",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_izin_kegiatan_osis",
            "title": "Surat Permohonan Izin Kegiatan OSIS",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_perbaikan_data_siswa",
            "title": "Surat Permohonan Perbaikan Data Siswa",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_kunjungan_edukasi",
            "title": "Surat Permohonan Kunjungan Edukasi",
            "subtitle": "SMP/SMA"
          },
          {
            "key": "surat_permohonan_penggantian_dosen_pembimbing",
            "title": "Surat Permohonan Penggantian Dosen Pembimbing",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_ujian_skripsi",
            "title": "Surat Permohonan Ujian Sidang Skripsi",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_surat_keterangan_bebas_pustaka",
            "title": "Surat Permohonan Surat Keterangan Bebas Pustaka",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_transkrip_nilai",
            "title": "Surat Permohonan Transkrip Nilai",
            "subtitle": "Kuliah/Kampus"
          },
          {
            "key": "surat_permohonan_konversi_nilai_mbkm",
            "title": "Surat Permohonan Konversi Nilai MBKM",
            "subtitle": "Kuliah/Kampus"
          },
        ]
      },
      {
        "id": 2,
        "title": "Surat Pekerjaan",
        "letters": [
          {
            "key": "surat_permohonan_magang_kerja",
            "title": "Surat Permohonan Magang Kerja"
          },
          {
            "key": "surat_izin_tidak_masuk_kerja",
            "title": "Surat Izin Tidak Masuk Kerja"
          },
          {
            "key": "surat_permohonan_izin_cuti_kerja",
            "title": "Surat Permohonan Izin Cuti Kerja"
          },
          {"key": "surat_pengunduran_diri", "title": "Surat Pengunduran Diri"},
          {
            "key": "surat_pernyataan_kesediaan_bekerja_paruh_waktu",
            "title": "Surat Pernyataan Kesediaan Bekerja Paruh Waktu"
          },
          {
            "key": "surat_lamaran_pekerjaan",
            "title": "Surat Lamaran Pekerjaan"
          },
          // ─── 10 Surat Pekerjaan Baru ───
          {
            "key": "surat_permohonan_kenaikan_gaji",
            "title": "Surat Permohonan Kenaikan Gaji"
          },
          {
            "key": "surat_permohonan_kenaikan_jabatan",
            "title": "Surat Permohonan Kenaikan Jabatan"
          },
          {
            "key": "surat_permohonan_mutasi_kerja",
            "title": "Surat Permohonan Mutasi Kerja"
          },
          {
            "key": "surat_permohonan_perpanjangan_kontrak_kerja",
            "title": "Surat Permohonan Perpanjangan Kontrak Kerja"
          },
          {
            "key": "surat_permohonan_cuti_melahirkan",
            "title": "Surat Permohonan Cuti Melahirkan"
          },
          {
            "key": "surat_permohonan_reimbursement_biaya",
            "title": "Surat Permohonan Reimbursement Biaya"
          },
          {
            "key": "surat_permohonan_surat_keterangan_kerja",
            "title": "Surat Permohonan Surat Keterangan Kerja"
          },
          {
            "key": "surat_pernyataan_tidak_bekerja_di_tempat_lain",
            "title": "Surat Pernyataan Tidak Bekerja di Tempat Lain"
          },
          {
            "key": "surat_pernyataan_kerahasiaan_perusahaan",
            "title": "Surat Pernyataan Kerahasiaan Perusahaan"
          },
          {
            "key": "surat_pernyataan_bersedia_mengikuti_peraturan_perusahaan",
            "title": "Surat Pernyataan Bersedia Mengikuti Peraturan Perusahaan"
          },
          {
            "key": "surat_permohonan_kerja_jarak_jauh",
            "title": "Surat Permohonan Kerja Jarak Jauh (WFH)"
          },
          {
            "key": "surat_permohonan_penyesuaian_jam_kerja",
            "title": "Surat Permohonan Penyesuaian Jam Kerja"
          },
          {
            "key": "surat_permohonan_kasbon_karyawan",
            "title": "Surat Permohonan Kasbon Karyawan"
          },
          {
            "key": "surat_permohonan_mengikuti_pelatihan_kerja",
            "title": "Surat Permohonan Mengikuti Pelatihan Kerja"
          },
          {
            "key": "surat_penerimaan_tawaran_kerja",
            "title": "Surat Penerimaan Tawaran Kerja"
          },
          {
            "key": "surat_penolakan_tawaran_kerja",
            "title": "Surat Penolakan Tawaran Kerja"
          },
          {
            "key": "surat_permohonan_penjadwalan_ulang_wawancara",
            "title": "Surat Permohonan Penjadwalan Ulang Wawancara"
          },
          {
            "key": "surat_keberatan_surat_peringatan",
            "title": "Surat Keberatan atas Surat Peringatan"
          },
          {
            "key": "surat_serah_terima_pekerjaan",
            "title": "Berita Acara Serah Terima Pekerjaan"
          },
          {
            "key": "surat_permohonan_pensiun_dini",
            "title": "Surat Permohonan Pensiun Dini"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_permohonan_pembayaran_thr",
            "title": "Surat Permohonan Pembayaran THR"
          },
          {
            "key": "surat_izin_pulang_lebih_awal",
            "title": "Surat Izin Pulang Lebih Awal"
          },
          {
            "key": "surat_izin_datang_terlambat",
            "title": "Surat Izin Datang Terlambat"
          },
          {
            "key": "surat_permohonan_pembatalan_pengunduran_diri",
            "title": "Surat Permohonan Pembatalan Pengunduran Diri"
          },
          {
            "key": "surat_permohonan_pengembalian_ijazah",
            "title": "Surat Permohonan Pengembalian Ijazah Asli"
          },
          {
            "key": "surat_laporan_kecelakaan_kerja",
            "title": "Surat Laporan Kecelakaan Kerja"
          },
          {
            "key": "surat_permohonan_perubahan_data_karyawan",
            "title": "Surat Permohonan Perubahan Data Karyawan"
          },
          {
            "key": "surat_permohonan_pengangkatan_karyawan_tetap",
            "title": "Surat Permohonan Pengangkatan Karyawan Tetap"
          },
          {
            "key": "surat_pengaduan_karyawan",
            "title": "Surat Pengaduan Karyawan kepada HRD"
          },
          {
            "key": "surat_permohonan_pembayaran_upah_lembur",
            "title": "Surat Permohonan Pembayaran Upah Lembur"
          },
        ]
      },
      {
        "id": 3,
        "title": "Surat Desa",
        "letters": [
          {
            "key": "surat_keterangan_tidak_mampu",
            "title": "Surat Keterangan Tidak Mampu"
          },
          {
            "key": "surat_keterangan_domisili",
            "title": "Surat Keterangan Domisili"
          },
          // ─── 8 Surat Desa Baru ───
          {
            "key": "surat_pengantar_ktp",
            "title": "Surat Pengantar Pembuatan KTP"
          },
          {"key": "surat_keterangan_usaha", "title": "Surat Keterangan Usaha"},
          {
            "key": "surat_keterangan_belum_memiliki_rumah",
            "title": "Surat Keterangan Belum Memiliki Rumah"
          },
          {
            "key": "surat_keterangan_kelahiran",
            "title": "Surat Keterangan Kelahiran"
          },
          {
            "key": "surat_keterangan_kematian",
            "title": "Surat Keterangan Kematian"
          },
          {
            "key": "surat_keterangan_pindah",
            "title": "Surat Keterangan Pindah"
          },
          {"key": "surat_pengantar_nikah", "title": "Surat Pengantar Nikah"},
          {
            "key": "surat_keterangan_berkelakuan_baik",
            "title": "Surat Keterangan Berkelakuan Baik"
          },
          {
            "key": "surat_keterangan_ahli_waris",
            "title": "Surat Keterangan Ahli Waris"
          },
          // ─── 10 Surat Desa Baru ───
          {
            "key": "surat_keterangan_penghasilan_warga",
            "title": "Surat Keterangan Penghasilan Warga"
          },
          {"key": "surat_pengantar_skck", "title": "Surat Pengantar SKCK"},
          {
            "key": "surat_keterangan_beda_nama",
            "title": "Surat Keterangan Beda Nama"
          },
          {
            "key": "surat_keterangan_janda_duda",
            "title": "Surat Keterangan Janda/Duda"
          },
          {"key": "surat_keterangan_tanah", "title": "Surat Keterangan Tanah"},
          {
            "key": "surat_permohonan_bantuan_sosial",
            "title": "Surat Permohonan Bantuan Sosial"
          },
          {
            "key": "surat_keterangan_tidak_sengketa",
            "title": "Surat Keterangan Tidak Sengketa"
          },
          {
            "key": "surat_pengantar_izin_keramaian",
            "title": "Surat Pengantar Izin Keramaian"
          },
          {
            "key": "surat_keterangan_belum_pernah_menikah",
            "title": "Surat Keterangan Belum Pernah Menikah"
          },
          {
            "key": "surat_keterangan_kehilangan",
            "title": "Surat Keterangan Kehilangan"
          },
          {
            "key": "surat_pengantar_kartu_keluarga",
            "title": "Surat Pengantar Pembuatan Kartu Keluarga"
          },
          {"key": "surat_keterangan_jalan", "title": "Surat Keterangan Jalan"},
          {
            "key": "surat_laporan_tamu_menginap",
            "title": "Surat Laporan Tamu Menginap"
          },
          {
            "key": "surat_keterangan_belum_bekerja",
            "title": "Surat Keterangan Belum Bekerja"
          },
          {
            "key": "surat_undangan_rapat_warga",
            "title": "Surat Undangan Rapat Warga"
          },
          {
            "key": "surat_permohonan_perbaikan_fasilitas_umum",
            "title": "Surat Permohonan Perbaikan Fasilitas Umum"
          },
          {
            "key": "surat_permohonan_izin_renovasi_rumah",
            "title": "Surat Permohonan Izin Renovasi Rumah"
          },
          {
            "key": "surat_keterangan_kepemilikan_ternak",
            "title": "Surat Keterangan Kepemilikan Ternak"
          },
          {
            "key": "surat_keterangan_petani",
            "title": "Surat Keterangan Petani"
          },
          {
            "key": "surat_laporan_gangguan_keamanan",
            "title": "Surat Laporan Gangguan Keamanan Lingkungan"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_pengantar_pindah_datang",
            "title": "Surat Pengantar Pindah Datang"
          },
          {
            "key": "surat_pengantar_pembuatan_kia",
            "title": "Surat Pengantar Pembuatan KIA"
          },
          {
            "key": "surat_keterangan_anak_yatim_piatu",
            "title": "Surat Keterangan Anak Yatim/Piatu"
          },
          {
            "key": "surat_keterangan_kepemilikan_rumah",
            "title": "Surat Keterangan Kepemilikan Rumah"
          },
          {
            "key": "surat_keterangan_terdampak_bencana",
            "title": "Surat Keterangan Terdampak Bencana"
          },
          {
            "key": "surat_permohonan_peminjaman_balai_desa",
            "title": "Surat Permohonan Peminjaman Balai Desa"
          },
          {
            "key": "surat_pemberitahuan_kerja_bakti",
            "title": "Surat Pemberitahuan Kerja Bakti"
          },
          {
            "key": "surat_pemberitahuan_iuran_warga",
            "title": "Surat Pemberitahuan Iuran Warga"
          },
          {
            "key": "surat_pengunduran_diri_ketua_rt",
            "title": "Surat Pengunduran Diri Ketua RT"
          },
          {
            "key": "surat_permohonan_izin_pemakaman",
            "title": "Surat Permohonan Izin Pemakaman"
          },
        ]
      },
      {
        "id": 4,
        "title": "Surat Bisnis",
        "letters": [
          {
            "key": "surat_kesepakatan_kerjasama",
            "title": "Surat Kesepakatan Kerjasama"
          },
          {
            "key": "surat_keterangan_tempat_usaha",
            "title": "Surat Keterangan Tempat Usaha"
          },
          // ─── 8 Surat Bisnis Baru ───
          {
            "key": "surat_penawaran_barang",
            "title": "Surat Penawaran Barang/Jasa"
          },
          {"key": "surat_pesanan_barang", "title": "Surat Pesanan Barang"},
          {
            "key": "surat_perjanjian_kerjasama_bisnis",
            "title": "Surat Perjanjian Kerjasama Bisnis"
          },
          {
            "key": "surat_komplain_barang",
            "title": "Surat Komplain Barang/Jasa"
          },
          {
            "key": "surat_permohonan_izin_usaha",
            "title": "Surat Permohonan Izin Usaha"
          },
          {
            "key": "surat_pemutusan_kerjasama",
            "title": "Surat Pemutusan Kerjasama"
          },
          {"key": "surat_kuasa_bisnis", "title": "Surat Kuasa Bisnis"},
          {
            "key": "surat_peringatan_pembayaran",
            "title": "Surat Peringatan Pembayaran"
          },
          // ─── 10 Surat Bisnis Baru ───
          {
            "key": "surat_permohonan_sponsorship",
            "title": "Surat Permohonan Sponsorship"
          },
          {
            "key": "surat_pemberitahuan_kenaikan_harga",
            "title": "Surat Pemberitahuan Kenaikan Harga"
          },
          {
            "key": "surat_penunjukan_distributor",
            "title": "Surat Penunjukan Distributor"
          },
          {
            "key": "surat_permohonan_perpanjangan_kontrak_bisnis",
            "title": "Surat Permohonan Perpanjangan Kontrak Bisnis"
          },
          {
            "key": "surat_pernyataan_kerahasiaan_bisnis",
            "title": "Surat Pernyataan Kerahasiaan Bisnis (NDA)"
          },
          {
            "key": "surat_pengembalian_barang",
            "title": "Surat Pengembalian Barang"
          },
          {
            "key": "surat_permohonan_kredit_usaha",
            "title": "Surat Permohonan Kredit Usaha"
          },
          {
            "key": "surat_perjanjian_jual_beli",
            "title": "Surat Perjanjian Jual Beli"
          },
          {"key": "surat_pengajuan_tender", "title": "Surat Pengajuan Tender"},
          {
            "key": "surat_permohonan_menjadi_supplier",
            "title": "Surat Permohonan Menjadi Supplier"
          },
          {
            "key": "surat_konfirmasi_pesanan",
            "title": "Surat Konfirmasi Pesanan"
          },
          {
            "key": "surat_penagihan_pembayaran",
            "title": "Surat Penagihan Pembayaran"
          },
          {
            "key": "surat_permintaan_penawaran_harga",
            "title": "Surat Permintaan Penawaran Harga"
          },
          {
            "key": "surat_pemberitahuan_libur_operasional",
            "title": "Surat Pemberitahuan Libur Operasional"
          },
          {
            "key": "surat_pembatalan_pesanan",
            "title": "Surat Pembatalan Pesanan"
          },
          {
            "key": "surat_perjanjian_kemitraan_reseller",
            "title": "Surat Perjanjian Kemitraan Reseller"
          },
          {
            "key": "surat_perjanjian_sewa_tempat_usaha",
            "title": "Surat Perjanjian Sewa Tempat Usaha"
          },
          {
            "key": "surat_perjanjian_konsinyasi",
            "title": "Surat Perjanjian Konsinyasi (Titip Jual)"
          },
          {
            "key": "surat_berita_acara_serah_terima_barang",
            "title": "Berita Acara Serah Terima Barang"
          },
          {
            "key": "surat_perjanjian_bagi_hasil",
            "title": "Surat Perjanjian Bagi Hasil Usaha"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_penawaran_kerjasama_usaha",
            "title": "Surat Penawaran Kerjasama Usaha"
          },
          {
            "key": "surat_penolakan_penawaran_bisnis",
            "title": "Surat Penolakan Penawaran"
          },
          {
            "key": "surat_pemberitahuan_keterlambatan_pengiriman",
            "title": "Surat Pemberitahuan Keterlambatan Pengiriman"
          },
          {
            "key": "surat_permohonan_penundaan_pembayaran_usaha",
            "title": "Surat Permohonan Penundaan Pembayaran"
          },
          {
            "key": "surat_pemberitahuan_perubahan_rekening_usaha",
            "title": "Surat Pemberitahuan Perubahan Rekening"
          },
          {
            "key": "surat_undangan_peluncuran_produk",
            "title": "Surat Undangan Peluncuran Produk"
          },
          {"key": "surat_garansi_produk", "title": "Surat Garansi Produk"},
          {
            "key": "surat_ucapan_terima_kasih_mitra_bisnis",
            "title": "Surat Ucapan Terima Kasih kepada Mitra Bisnis"
          },
          {
            "key": "surat_permohonan_kerjasama_endorsement",
            "title": "Surat Permohonan Kerjasama Endorsement"
          },
          {
            "key": "surat_jalan_pengiriman_barang",
            "title": "Surat Jalan Pengiriman Barang"
          },
        ]
      },
      {
        "id": 5,
        "title": "Surat Umum",
        "letters": [
          {
            "key": "surat_pernyataan_kebenaran_dokumen",
            "title": "Surat Pernyataan Kebenaran Dokumen"
          },
          {
            "key": "surat_pernyataan_belum_menikah",
            "title": "Surat Pernyataan Belum Menikah"
          },
          {"key": "surat_pernyataan_cerai", "title": "Surat Pernyataan Cerai"},
          {
            "key": "surat_pernyataan_keluarga_tentang_kematian",
            "title": "Surat Pernyataan Keluarga Tentang Kematian"
          },
          {"key": "surat_permohonan_maaf", "title": "Surat Permohonan Maaf"},
          // ─── 10 Surat Umum Baru ───
          {"key": "surat_undangan_acara", "title": "Surat Undangan Acara"},
          {
            "key": "surat_ucapan_terima_kasih",
            "title": "Surat Ucapan Terima Kasih"
          },
          {
            "key": "surat_permohonan_sumbangan",
            "title": "Surat Permohonan Sumbangan/Donasi"
          },
          {
            "key": "surat_permohonan_bantuan_dana_acara",
            "title": "Surat Permohonan Bantuan Dana Acara"
          },
          {"key": "surat_pengaduan_umum", "title": "Surat Pengaduan/Keluhan"},
          {
            "key": "surat_pernyataan_tidak_keberatan",
            "title": "Surat Pernyataan Tidak Keberatan"
          },
          {"key": "surat_pernyataan_hibah", "title": "Surat Pernyataan Hibah"},
          {"key": "surat_wasiat", "title": "Surat Wasiat"},
          {
            "key": "surat_pemberitahuan_pindah_alamat",
            "title": "Surat Pemberitahuan Pindah Alamat"
          },
          {
            "key": "surat_pernyataan_tidak_terlibat_kasus_hukum",
            "title": "Surat Pernyataan Tidak Sedang Terlibat Kasus Hukum"
          },
          {"key": "surat_kuasa_umum", "title": "Surat Kuasa Umum"},
          {
            "key": "surat_permohonan_audiensi",
            "title": "Surat Permohonan Audiensi"
          },
          {
            "key": "surat_permohonan_peminjaman_tempat",
            "title": "Surat Permohonan Peminjaman Tempat"
          },
          {
            "key": "surat_permohonan_peminjaman_barang",
            "title": "Surat Permohonan Peminjaman Barang"
          },
          {
            "key": "surat_pemberitahuan_kegiatan",
            "title": "Surat Pemberitahuan Kegiatan"
          },
          {
            "key": "surat_pernyataan_kesanggupan",
            "title": "Surat Pernyataan Kesanggupan"
          },
          {
            "key": "surat_permohonan_informasi_publik",
            "title": "Surat Permohonan Informasi Publik"
          },
          {
            "key": "surat_pemberitahuan_pembatalan_acara",
            "title": "Surat Pemberitahuan Pembatalan/Penundaan Acara"
          },
          {
            "key": "surat_permohonan_rekomendasi",
            "title": "Surat Permohonan Rekomendasi"
          },
          {"key": "surat_somasi", "title": "Surat Teguran (Somasi)"},
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_permohonan_narasumber_kegiatan",
            "title": "Surat Permohonan Narasumber"
          },
          {
            "key": "surat_permohonan_kerja_sama_kegiatan",
            "title": "Surat Permohonan Kerja Sama Kegiatan"
          },
          {
            "key": "surat_pemberitahuan_berhalangan_hadir",
            "title": "Surat Pemberitahuan Berhalangan Hadir"
          },
          {
            "key": "surat_pernyataan_kesediaan_menjadi_relawan",
            "title": "Surat Pernyataan Kesediaan Menjadi Relawan"
          },
          {
            "key": "surat_permohonan_klarifikasi",
            "title": "Surat Permohonan Klarifikasi"
          },
          {
            "key": "surat_pengajuan_keberatan_keputusan",
            "title": "Surat Pengajuan Keberatan"
          },
          {
            "key": "surat_pencabutan_surat_kuasa",
            "title": "Surat Pencabutan Kuasa"
          },
          {
            "key": "surat_penyampaian_laporan_pertanggungjawaban",
            "title": "Surat Penyampaian Laporan Pertanggungjawaban"
          },
          {"key": "surat_mandat_perwakilan", "title": "Surat Mandat"},
          {
            "key": "surat_permohonan_perbaikan_data",
            "title": "Surat Permohonan Perbaikan Data"
          },
        ]
      },
      {
        "id": 6,
        "title": "Surat Pribadi",
        "letters": [
          {
            "key": "surat_pernyataan_pemilik_tempat_tinggal",
            "title": "Surat Pernyataan Pemilik Tempat Tinggal"
          },
          {
            "key": "surat_persetujuan_suami_istri",
            "title": "Surat Persetujuan Suami Istri"
          },
          {
            "key": "surat_pernyataan_kehilangan_ijazah",
            "title": "Surat Pernyataan Kehilangan Ijazah",
          },
          // ─── 8 Surat Pribadi Baru ───
          {
            "key": "surat_pernyataan_tanggung_jawab_mutlak",
            "title": "Surat Pernyataan Tanggung Jawab Mutlak"
          },
          {
            "key": "surat_pernyataan_bersedia_ditempatkan",
            "title": "Surat Pernyataan Bersedia Ditempatkan"
          },
          {
            "key": "surat_pernyataan_tidak_menuntut",
            "title": "Surat Pernyataan Tidak Menuntut"
          },
          {
            "key": "surat_pernyataan_kepemilikan_kendaraan",
            "title": "Surat Pernyataan Kepemilikan Kendaraan"
          },
          {
            "key": "surat_kuasa_pengambilan_dokumen",
            "title": "Surat Kuasa Pengambilan Dokumen"
          },
          {
            "key": "surat_pernyataan_kebenaran_data_diri",
            "title": "Surat Pernyataan Kebenaran Data Diri"
          },
          {
            "key": "surat_pernyataan_hak_asuh_anak",
            "title": "Surat Pernyataan Hak Asuh Anak"
          },
          {
            "key": "surat_pernyataan_penggunaan_nama",
            "title": "Surat Pernyataan Penggunaan Nama"
          },
          {
            "key": "surat_pernyataan_kehilangan_barang",
            "title": "Surat Pernyataan Kehilangan Barang/Dokumen"
          },
          {
            "key": "surat_izin_orang_tua_menikah",
            "title": "Surat Izin Orang Tua untuk Menikah"
          },
          {
            "key": "surat_kuasa_pengurusan_pajak_kendaraan",
            "title": "Surat Kuasa Pengurusan Pajak Kendaraan (Samsat)"
          },
          {
            "key": "surat_pernyataan_ganti_rugi",
            "title": "Surat Pernyataan Ganti Rugi"
          },
          {"key": "surat_pernyataan_damai", "title": "Surat Pernyataan Damai"},
          {
            "key": "surat_pernyataan_menumpang_kk",
            "title": "Surat Pernyataan Menumpang KK"
          },
          {
            "key": "surat_pernyataan_penjamin",
            "title": "Surat Pernyataan Penjamin"
          },
          {
            "key": "surat_pengunduran_diri_organisasi",
            "title": "Surat Pengunduran Diri dari Organisasi"
          },
          {
            "key": "surat_izin_perjalanan_anak",
            "title": "Surat Izin Perjalanan Anak di Bawah Umur"
          },
          {
            "key": "surat_kuasa_pengurusan_sertifikat_tanah",
            "title": "Surat Kuasa Pengurusan Sertifikat Tanah"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_permohonan_penerbitan_akta_kelahiran",
            "title": "Surat Permohonan Penerbitan Akta Kelahiran"
          },
          {
            "key": "surat_permohonan_perbaikan_data_ktp",
            "title": "Surat Permohonan Perbaikan Data KTP"
          },
          {
            "key": "surat_kuasa_pengambilan_uang_pensiun",
            "title": "Surat Kuasa Pengambilan Uang Pensiun"
          },
          {
            "key": "surat_pemberitahuan_berhenti_sewa_rumah",
            "title": "Surat Pemberitahuan Berhenti Sewa Rumah"
          },
          {
            "key": "surat_taukil_wali_nikah",
            "title": "Surat Taukil Wali Nikah"
          },
          {
            "key": "surat_perjanjian_pinjam_pakai_barang",
            "title": "Surat Perjanjian Pinjam Pakai Barang"
          },
          {
            "key": "surat_pernyataan_penanggung_biaya_perjalanan",
            "title":
                "Surat Pernyataan Penanggung Biaya Perjalanan (Sponsor Visa)"
          },
          {
            "key": "surat_keberatan_gangguan_tetangga",
            "title": "Surat Keberatan atas Gangguan Tetangga"
          },
          {"key": "surat_kuasa_ahli_waris", "title": "Surat Kuasa Ahli Waris"},
          {
            "key": "surat_pernyataan_kesediaan_menjadi_wali_anak",
            "title": "Surat Pernyataan Kesediaan Menjadi Wali Anak"
          },
        ]
      },
      {
        "id": 7,
        "title": "Surat Keuangan",
        "letters": [
          {
            "key": "surat_pernyataan_kepemilikan_harta",
            "title": "Surat Pernyataan Kepemilikan Harta"
          },
          // ─── 8 Surat Keuangan Baru ───
          {"key": "surat_kwitansi_pembayaran", "title": "Kwitansi Pembayaran"},
          {
            "key": "surat_permohonan_pinjaman",
            "title": "Surat Permohonan Pinjaman"
          },
          {
            "key": "surat_pernyataan_hutang",
            "title": "Surat Pernyataan Hutang"
          },
          {
            "key": "surat_pernyataan_pelunasan_hutang",
            "title": "Surat Pernyataan Pelunasan Hutang"
          },
          {
            "key": "surat_kuasa_pengurusan_keuangan",
            "title": "Surat Kuasa Pengurusan Keuangan"
          },
          {
            "key": "surat_permohonan_pengembalian_dana",
            "title": "Surat Permohonan Pengembalian Dana"
          },
          {
            "key": "surat_pernyataan_penghasilan",
            "title": "Surat Pernyataan Penghasilan"
          },
          {
            "key": "surat_perjanjian_sewa_rumah",
            "title": "Surat Perjanjian Sewa Rumah"
          },
          {
            "key": "surat_perjanjian_hutang_piutang",
            "title": "Surat Perjanjian Hutang Piutang"
          },
          {
            "key": "surat_permohonan_restrukturisasi_kredit",
            "title": "Surat Permohonan Restrukturisasi Kredit"
          },
          {
            "key": "surat_pernyataan_sumber_dana",
            "title": "Surat Pernyataan Sumber Dana"
          },
          {
            "key": "surat_pernyataan_penjamin_pinjaman",
            "title": "Surat Pernyataan Penjamin Pinjaman"
          },
          {"key": "surat_perjanjian_gadai", "title": "Surat Perjanjian Gadai"},
          {
            "key": "surat_permohonan_penghapusan_denda",
            "title": "Surat Permohonan Penghapusan Denda Keterlambatan"
          },
          {
            "key": "surat_permohonan_penutupan_rekening",
            "title": "Surat Permohonan Penutupan Rekening Bank"
          },
          {
            "key": "surat_permohonan_pemblokiran_rekening",
            "title": "Surat Permohonan Pemblokiran Rekening"
          },
          {
            "key": "surat_permohonan_pelunasan_dipercepat",
            "title": "Surat Permohonan Pelunasan Dipercepat"
          },
          {
            "key": "surat_permohonan_pengambilan_jaminan",
            "title": "Surat Permohonan Pengambilan Dokumen Jaminan"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_permohonan_pembukaan_rekening",
            "title": "Surat Permohonan Pembukaan Rekening Bank"
          },
          {
            "key": "surat_permohonan_rekening_koran",
            "title": "Surat Permohonan Rekening Koran"
          },
          {
            "key": "surat_permohonan_klaim_asuransi_kendaraan",
            "title": "Surat Permohonan Klaim Asuransi Kendaraan"
          },
          {
            "key": "surat_permohonan_pencairan_jht",
            "title": "Surat Permohonan Pencairan Jaminan Hari Tua (JHT)"
          },
          {
            "key": "surat_sanggahan_transaksi",
            "title": "Surat Sanggahan Transaksi"
          },
          {
            "key": "surat_permohonan_perbaikan_data_slik",
            "title": "Surat Permohonan Perbaikan Data SLIK OJK"
          },
          {
            "key": "surat_perjanjian_jual_beli_cicilan",
            "title": "Surat Perjanjian Jual Beli Secara Cicilan"
          },
          {
            "key": "surat_pernyataan_tidak_memiliki_pinjaman",
            "title": "Surat Pernyataan Tidak Memiliki Pinjaman"
          },
          {
            "key": "surat_permohonan_pengaktifan_rekening",
            "title": "Surat Permohonan Pengaktifan Kembali Rekening"
          },
          {
            "key": "surat_permohonan_pengurangan_pbb",
            "title": "Surat Permohonan Pengurangan PBB"
          },
        ]
      },
      {
        "id": 8,
        "title": "Surat Kesehatan",
        "letters": [
          {
            "key": "surat_pernyataan_sehat_jasmani_rohani",
            "title": "Surat Pernyataan Sehat Jasmani dan Rohani",
          },
          // ─── 8 Surat Kesehatan Baru ───
          {"key": "surat_izin_sakit", "title": "Surat Izin Sakit"},
          {
            "key": "surat_keterangan_bebas_narkoba",
            "title": "Surat Pernyataan Bebas Narkoba"
          },
          {
            "key": "surat_persetujuan_tindakan_medis",
            "title": "Surat Persetujuan Tindakan Medis"
          },
          {
            "key": "surat_permohonan_rujukan_medis",
            "title": "Surat Permohonan Rujukan Medis"
          },
          {
            "key": "surat_pernyataan_riwayat_penyakit",
            "title": "Surat Pernyataan Riwayat Penyakit"
          },
          {
            "key": "surat_pernyataan_tidak_buta_warna",
            "title": "Surat Pernyataan Tidak Buta Warna"
          },
          {
            "key": "surat_pernyataan_tidak_hamil",
            "title": "Surat Pernyataan Tidak Hamil"
          },
          {
            "key": "surat_permohonan_bantuan_biaya_pengobatan",
            "title": "Surat Permohonan Bantuan Biaya Pengobatan"
          },
          // ─── 10 Surat Kesehatan Baru ───
          {
            "key": "surat_permohonan_rekam_medis",
            "title": "Surat Permohonan Rekam Medis"
          },
          {
            "key": "surat_pernyataan_alergi_obat",
            "title": "Surat Pernyataan Alergi Obat"
          },
          {
            "key": "surat_izin_perawatan_anak",
            "title": "Surat Izin Perawatan Anak"
          },
          {
            "key": "surat_permohonan_visum",
            "title": "Surat Permohonan Visum et Repertum"
          },
          {
            "key": "surat_pernyataan_tidak_merokok",
            "title": "Surat Pernyataan Tidak Merokok"
          },
          {
            "key": "surat_permohonan_second_opinion",
            "title": "Surat Permohonan Second Opinion"
          },
          {
            "key": "surat_pernyataan_golongan_darah",
            "title": "Surat Pernyataan Golongan Darah"
          },
          {
            "key": "surat_permohonan_cuti_sakit_berkepanjangan",
            "title": "Surat Permohonan Cuti Sakit Berkepanjangan"
          },
          {
            "key": "surat_penolakan_tindakan_medis",
            "title": "Surat Penolakan Tindakan Medis"
          },
          {
            "key": "surat_pernyataan_kesehatan_mental",
            "title": "Surat Pernyataan Kesehatan Mental"
          },
          {
            "key": "surat_pernyataan_pulang_atas_permintaan_sendiri",
            "title": "Surat Pernyataan Pulang Atas Permintaan Sendiri"
          },
          {
            "key": "surat_permohonan_keringanan_biaya_rumah_sakit",
            "title": "Surat Permohonan Keringanan Biaya Rumah Sakit"
          },
          {
            "key": "surat_pernyataan_kesediaan_donor_darah",
            "title": "Surat Pernyataan Kesediaan Donor Darah"
          },
          {
            "key": "surat_pernyataan_bersedia_isolasi_mandiri",
            "title": "Surat Pernyataan Bersedia Isolasi Mandiri"
          },
          {
            "key": "surat_kuasa_pengambilan_hasil_laboratorium",
            "title": "Surat Kuasa Pengambilan Hasil Pemeriksaan Medis"
          },
          {
            "key": "surat_permohonan_pindah_faskes_bpjs",
            "title": "Surat Permohonan Pindah Faskes BPJS Kesehatan"
          },
          {
            "key": "surat_pernyataan_menanggung_biaya_perawatan",
            "title": "Surat Pernyataan Penanggung Biaya Perawatan"
          },
          {
            "key": "surat_permohonan_klaim_asuransi_kesehatan",
            "title": "Surat Permohonan Klaim Asuransi Kesehatan"
          },
          {
            "key": "surat_permohonan_izin_kontrol_kesehatan",
            "title": "Surat Permohonan Izin Kontrol Kesehatan"
          },
          {
            "key": "surat_persetujuan_imunisasi_anak",
            "title": "Surat Persetujuan Imunisasi Anak"
          },
          // 1.8.1: surat baru (Premium)
          {
            "key": "surat_permohonan_reaktivasi_bpjs_kesehatan",
            "title": "Surat Permohonan Reaktivasi BPJS Kesehatan"
          },
          {
            "key": "surat_kuasa_pengurusan_bpjs_kesehatan",
            "title": "Surat Kuasa Pengurusan BPJS Kesehatan"
          },
          {
            "key": "surat_pernyataan_bebas_penyakit_menular",
            "title": "Surat Pernyataan Bebas Penyakit Menular"
          },
          {
            "key": "surat_permohonan_medical_check_up",
            "title": "Surat Permohonan Medical Check Up"
          },
          {
            "key": "surat_permohonan_penyuluhan_kesehatan",
            "title": "Surat Permohonan Penyuluhan Kesehatan"
          },
          {
            "key": "surat_permohonan_peminjaman_ambulans",
            "title": "Surat Permohonan Peminjaman Ambulans"
          },
          {
            "key": "surat_permohonan_rehabilitasi_narkoba",
            "title": "Surat Permohonan Rehabilitasi Narkoba"
          },
          {
            "key": "surat_pengaduan_pelayanan_kesehatan",
            "title": "Surat Pengaduan Pelayanan Kesehatan"
          },
          {
            "key": "surat_permohonan_penjadwalan_ulang_operasi",
            "title": "Surat Permohonan Penjadwalan Ulang Operasi"
          },
          {
            "key": "surat_izin_mendampingi_keluarga_rawat_inap",
            "title": "Surat Izin Mendampingi Keluarga Rawat Inap"
          },
        ]
      },
    ];

    return result;
  }
}

List<Map<String, dynamic>> letterDataMap(String? image,
    {LetterModel? letter, AccountModel? account, Map<String, String>? vars}) {
  return [
    // ─── Sekolah ───
    {
      "key": "surat_izin_tidak_masuk_sekolah",
      "title": "Surat Izin Tidak Masuk Sekolah",
      "html": suratIzinTidakMasukSekolah(letter, image, account, vars),
      "variables": suratIzinTidakMasukSekolahVariables
    },
    {
      "key": "surat_permohonan_pindah_sekolah",
      "title": "Surat Permohonan Pindah Sekolah",
      "html": suratPermohonanPindahSekolah(letter, image, account, vars),
      "variables": suratPermohonanPindahSekolahVariables
    },
    {
      "key": "surat_permohonan_beasiswa",
      "title": "Surat Permohonan Beasiswa",
      "html": suratPermohonanBeaSiswa(letter, image, account, vars),
      "variables": suratPermohonanBeaSiswaVariables
    },
    {
      "key": "surat_pernyataan_tidak_menerima_beasiswa",
      "title": "Surat Pernyataan Tidak Menerima Beasiswa",
      "html":
          suratPernyataanTidakMenerimaBeasiswa(letter, image, account, vars),
      "variables": suratPernyataanTidakMenerimaBeasiswaVariables
    },
    {
      "key": "surat_keterangan_penghasilan_orang_tua",
      "title": "Surat Keterangan Penghasilan Orang Tua",
      "html": suratKeteranganPenghasilanOrangTua(letter, image, account, vars),
      "variables": suratKeteranganPenghasilanOrangTuaVariables
    },
    {
      "key": "surat_persetujuan_orang_tua",
      "title": "Surat Persetujuan Orang Tua",
      "html": suratPersetujuanOrangTua(letter, image, account, vars),
      "variables": suratPersetujuanOrangTuaVariables
    },
    {
      "key": "surat_perjanjian_tidak_mengulangi_kesalahan",
      "title": "Surat Perjanjian Tidak Mengulangi Kesalahan",
      "html":
          suratPerjanjianTidakMengulangiKesalahan(letter, image, account, vars),
      "variables": suratPerjanjianTidakMengulangiKesalahanVariables
    },
    // ─── Sekolah (10 new) ───
    {
      "key": "surat_permohonan_cuti_akademik",
      "title": "Surat Permohonan Cuti Akademik",
      "html": suratPermohonanCutiAkademik(letter, image, account, vars),
      "variables": suratPermohonanCutiAkademikVariables
    },
    {
      "key": "surat_permohonan_aktif_kembali_kuliah",
      "title": "Surat Permohonan Aktif Kembali Kuliah",
      "html": suratPermohonanAktifKembaliKuliah(letter, image, account, vars),
      "variables": suratPermohonanAktifKembaliKuliahVariables
    },
    {
      "key": "surat_permohonan_dispensasi",
      "title": "Surat Permohonan Dispensasi",
      "html": suratPermohonanDispensasi(letter, image, account, vars),
      "variables": suratPermohonanDispensasiVariables
    },
    {
      "key": "surat_permohonan_pindah_jurusan",
      "title": "Surat Permohonan Pindah Jurusan",
      "html": suratPermohonanPindahJurusan(letter, image, account, vars),
      "variables": suratPermohonanPindahJurusanVariables
    },
    {
      "key": "surat_permohonan_keringanan_biaya_spp",
      "title": "Surat Permohonan Keringanan Biaya SPP",
      "html": suratPermohonanKeringananBiayaSpp(letter, image, account, vars),
      "variables": suratPermohonanKeringananBiayaSppVariables
    },
    {
      "key": "surat_permohonan_pengantar_penelitian",
      "title": "Surat Permohonan Surat Pengantar Penelitian",
      "html": suratPermohonanPengantarPenelitian(letter, image, account, vars),
      "variables": suratPermohonanPengantarPenelitianVariables
    },
    {
      "key": "surat_permohonan_pengantar_magang",
      "title": "Surat Permohonan Surat Pengantar Magang/PKL",
      "html": suratPermohonanPengantarMagang(letter, image, account, vars),
      "variables": suratPermohonanPengantarMagangVariables
    },
    {
      "key": "surat_permohonan_ujian_susulan",
      "title": "Surat Permohonan Mengikuti Ujian Susulan",
      "html": suratPermohonanUjianSusulan(letter, image, account, vars),
      "variables": suratPermohonanUjianSusulanVariables
    },
    {
      "key": "surat_permohonan_surat_keterangan_aktif_kuliah",
      "title": "Surat Permohonan Surat Keterangan Aktif Kuliah",
      "html": suratPermohonanSuratKeteranganAktifKuliah(
          letter, image, account, vars),
      "variables": suratPermohonanSuratKeteranganAktifKuliahVariables
    },
    {
      "key": "surat_pernyataan_bebas_plagiarisme",
      "title": "Surat Pernyataan Bebas Plagiarisme",
      "html": suratPernyataanBebasPlagiarisme(letter, image, account, vars),
      "variables": suratPernyataanBebasPlagiarismeVariables
    },
    // ─── Pekerjaan ───
    {
      "key": "surat_permohonan_magang_kerja",
      "title": "Surat Permohonan Magang Kerja",
      "html": suratPermohonanMagangKerja(letter, image, account, vars),
      "variables": suratPermohonanMagangKerjaVariables
    },
    {
      "key": "surat_keterangan_tempat_usaha",
      "title": "Surat Keterangan Tempat Usaha",
      "html": suratKeteranganTempatUsaha(letter, image, account, vars),
      "variables": suratKeteranganTempatUsahaVariables
    },
    {
      "key": "surat_kesepakatan_kerjasama",
      "title": "Surat Kesepakatan Kerjasama",
      "html": suratKesepakatanKerjasama(letter, image, account, vars),
      "variables": suratKesepakatanKerjasamaVariables
    },
    {
      "key": "surat_izin_tidak_masuk_kerja",
      "title": "Surat Izin Tidak Masuk Kerja",
      "html": suratIzinTidakMasukKerja(letter, image, account, vars),
      "variables": suratIzinTidakMasukKerjaVariables
    },
    {
      "key": "surat_permohonan_izin_cuti_kerja",
      "title": "Surat Permohonan Izin Cuti Kerja",
      "html": suratPermohonanIzinCutiKerja(letter, image, account, vars),
      "variables": suratPermohonanIzinCutiKerjaVariables
    },
    {
      "key": "surat_pengunduran_diri",
      "title": "Surat Pengunduran Diri",
      "html": suratPengunduranDiri(letter, image, account, vars),
      "variables": suratPengunduranDiriVariables
    },
    {
      "key": "surat_pernyataan_kesediaan_bekerja_paruh_waktu",
      "title": "Surat Pernyataan Kesediaan Bekerja Paruh Waktu",
      "html": suratPernyataanKesediaanBekerjaParuhWaktu(
          letter, image, account, vars),
      "variables": suratPernyataanKesediaanBekerjaParuhWaktuVariables
    },
    {
      "key": "surat_lamaran_pekerjaan",
      "title": "Surat Lamaran Pekerjaan",
      "html": suratLamaranPekerjaan(letter, image, account, vars),
      "variables": suratLamaranPekerjaanVariables
    },
    // ─── Pekerjaan (10 new) ───
    {
      "key": "surat_permohonan_kenaikan_gaji",
      "title": "Surat Permohonan Kenaikan Gaji",
      "html": suratPermohonanKenaikanGaji(letter, image, account, vars),
      "variables": suratPermohonanKenaikanGajiVariables
    },
    {
      "key": "surat_permohonan_kenaikan_jabatan",
      "title": "Surat Permohonan Kenaikan Jabatan",
      "html": suratPermohonanKenaikanJabatan(letter, image, account, vars),
      "variables": suratPermohonanKenaikanJabatanVariables
    },
    {
      "key": "surat_permohonan_mutasi_kerja",
      "title": "Surat Permohonan Mutasi Kerja",
      "html": suratPermohonanMutasiKerja(letter, image, account, vars),
      "variables": suratPermohonanMutasiKerjaVariables
    },
    {
      "key": "surat_permohonan_perpanjangan_kontrak_kerja",
      "title": "Surat Permohonan Perpanjangan Kontrak Kerja",
      "html":
          suratPermohonanPerpanjanganKontrakKerja(letter, image, account, vars),
      "variables": suratPermohonanPerpanjanganKontrakKerjaVariables
    },
    {
      "key": "surat_permohonan_cuti_melahirkan",
      "title": "Surat Permohonan Cuti Melahirkan",
      "html": suratPermohonanCutiMelahirkan(letter, image, account, vars),
      "variables": suratPermohonanCutiMelahirkanVariables
    },
    {
      "key": "surat_permohonan_reimbursement_biaya",
      "title": "Surat Permohonan Reimbursement Biaya",
      "html": suratPermohonanReimbursementBiaya(letter, image, account, vars),
      "variables": suratPermohonanReimbursementBiayaVariables
    },
    {
      "key": "surat_permohonan_surat_keterangan_kerja",
      "title": "Surat Permohonan Surat Keterangan Kerja",
      "html": suratPermohonanSuratKeteranganKerja(letter, image, account, vars),
      "variables": suratPermohonanSuratKeteranganKerjaVariables
    },
    {
      "key": "surat_pernyataan_tidak_bekerja_di_tempat_lain",
      "title": "Surat Pernyataan Tidak Bekerja di Tempat Lain",
      "html":
          suratPernyataanTidakBekerjaDiTempatLain(letter, image, account, vars),
      "variables": suratPernyataanTidakBekerjaDiTempatLainVariables
    },
    {
      "key": "surat_pernyataan_kerahasiaan_perusahaan",
      "title": "Surat Pernyataan Kerahasiaan Perusahaan",
      "html":
          suratPernyataanKerahasiaanPerusahaan(letter, image, account, vars),
      "variables": suratPernyataanKerahasiaanPerusahaanVariables
    },
    {
      "key": "surat_pernyataan_bersedia_mengikuti_peraturan_perusahaan",
      "title": "Surat Pernyataan Bersedia Mengikuti Peraturan Perusahaan",
      "html": suratPernyataanBersediaMengikutiPeraturanPerusahaan(
          letter, image, account, vars),
      "variables": suratPernyataanBersediaMengikutiPeraturanPerusahaanVariables
    },
    // ─── Umum ───
    {
      "key": "surat_pernyataan_belum_menikah",
      "title": "Surat Pernyataan Belum Menikah",
      "html": suratPernyataanBelumMenikah(letter, image, account, vars),
      "variables": suratPernyataanBelumMenikahVariables
    },
    {
      "key": "surat_pernyataan_cerai",
      "title": "Surat Pernyataan Cerai",
      "html": suratPernyataanCerai(letter, image, account, vars),
      "variables": suratPernyataanCeraiVariables
    },
    {
      "key": "surat_pernyataan_keluarga_tentang_kematian",
      "title": "Surat Pernyataan Keluarga Tentang Kematian",
      "html":
          suratPernyataanKeluargaTentangKematian(letter, image, account, vars),
      "variables": suratPernyataanKeluargaTentangKematianVariables
    },
    {
      "key": "surat_permohonan_maaf",
      "title": "Surat Permohonan Maaf",
      "html": suratPermohonanMaaf(letter, image, account, vars),
      "variables": suratPermohonanMaafVariables
    },
    // ─── Umum (10 new) ───
    {
      "key": "surat_undangan_acara",
      "title": "Surat Undangan Acara",
      "html": suratUndanganAcara(letter, image, account, vars),
      "variables": suratUndanganAcaraVariables
    },
    {
      "key": "surat_ucapan_terima_kasih",
      "title": "Surat Ucapan Terima Kasih",
      "html": suratUcapanTerimaKasih(letter, image, account, vars),
      "variables": suratUcapanTerimaKasihVariables
    },
    {
      "key": "surat_permohonan_sumbangan",
      "title": "Surat Permohonan Sumbangan/Donasi",
      "html": suratPermohonanSumbangan(letter, image, account, vars),
      "variables": suratPermohonanSumbanganVariables
    },
    {
      "key": "surat_permohonan_bantuan_dana_acara",
      "title": "Surat Permohonan Bantuan Dana Acara",
      "html": suratPermohonanBantuanDanaAcara(letter, image, account, vars),
      "variables": suratPermohonanBantuanDanaAcaraVariables
    },
    {
      "key": "surat_pengaduan_umum",
      "title": "Surat Pengaduan/Keluhan",
      "html": suratPengaduanUmum(letter, image, account, vars),
      "variables": suratPengaduanUmumVariables
    },
    {
      "key": "surat_pernyataan_tidak_keberatan",
      "title": "Surat Pernyataan Tidak Keberatan",
      "html": suratPernyataanTidakKeberatan(letter, image, account, vars),
      "variables": suratPernyataanTidakKeberatanVariables
    },
    {
      "key": "surat_pernyataan_hibah",
      "title": "Surat Pernyataan Hibah",
      "html": suratPernyataanHibah(letter, image, account, vars),
      "variables": suratPernyataanHibahVariables
    },
    {
      "key": "surat_wasiat",
      "title": "Surat Wasiat",
      "html": suratWasiat(letter, image, account, vars),
      "variables": suratWasiatVariables
    },
    {
      "key": "surat_pemberitahuan_pindah_alamat",
      "title": "Surat Pemberitahuan Pindah Alamat",
      "html": suratPemberitahuanPindahAlamat(letter, image, account, vars),
      "variables": suratPemberitahuanPindahAlamatVariables
    },
    {
      "key": "surat_pernyataan_tidak_terlibat_kasus_hukum",
      "title": "Surat Pernyataan Tidak Sedang Terlibat Kasus Hukum",
      "html":
          suratPernyataanTidakTerlibatKasusHukum(letter, image, account, vars),
      "variables": suratPernyataanTidakTerlibatKasusHukumVariables
    },
    // ─── Desa ───
    {
      "key": "surat_keterangan_tidak_mampu",
      "title": "Surat Keterangan Tidak Mampu",
      "html": suratKeteranganTidakMampu(letter, image, account, vars),
      "variables": suratKeteranganTidakMampuVariables
    },
    {
      "key": "surat_keterangan_domisili",
      "title": "Surat Keterangan Domisili",
      "html": suratKeteranganDomisili(letter, image, account, vars),
      "variables": suratKeteranganDomisiliVariables
    },
    // ─── Pribadi ───
    {
      "key": "surat_pernyataan_pemilik_tempat_tinggal",
      "title": "Surat Pernyataan Pemilik Tempat Tinggal",
      "html": suratPernyataanPemilikTempatTinggal(letter, image, account, vars),
      "variables": suratPernyataanPemilikTempatTinggalVariables
    },
    {
      "key": "surat_pernyataan_kebenaran_dokumen",
      "title": "Surat Pernyataan Kebenaran Dokumen",
      "html": suratPernyataanKebenaranDokumen(letter, image, account, vars),
      "variables": suratPernyataanKebenaranDokumenVariables
    },
    {
      "key": "surat_persetujuan_suami_istri",
      "title": "Surat Persetujuan Suami Istri",
      "html": suratPersetujuanSuamiIstri(letter, image, account, vars),
      "variables": suratPersetujuanSuamiIstriVariables
    },
    {
      "key": "surat_pernyataan_kesanggupan_membayar_ukt",
      "title": "Surat Pernyataan Kesanggupan Membayar UKT",
      "html":
          suratPernyataanKesanggupanMembayarUkt(letter, image, account, vars),
      "variables": suratPernyataanKesanggupanMembayarUktVariables
    },
    {
      "key": "surat_pernyataan_kehilangan_ijazah",
      "title": "Surat Pernyataan Kehilangan Ijazah",
      "html": suratPernyataanKehilanganIjazah(letter, image, account, vars),
      "variables": suratPernyataanKehilanganIjazahVariables
    },
    // ─── Pribadi (8 new) ───
    {
      "key": "surat_pernyataan_tanggung_jawab_mutlak",
      "title": "Surat Pernyataan Tanggung Jawab Mutlak",
      "html": suratPernyataanTanggungJawabMutlak(letter, image, account, vars),
      "variables": suratPernyataanTanggungJawabMutlakVariables
    },
    {
      "key": "surat_pernyataan_bersedia_ditempatkan",
      "title": "Surat Pernyataan Bersedia Ditempatkan",
      "html": suratPernyataanBersediaDitempatkan(letter, image, account, vars),
      "variables": suratPernyataanBersediaDitempatkanVariables
    },
    {
      "key": "surat_pernyataan_tidak_menuntut",
      "title": "Surat Pernyataan Tidak Menuntut",
      "html": suratPernyataanTidakMenuntut(letter, image, account, vars),
      "variables": suratPernyataanTidakMenuntutVariables
    },
    {
      "key": "surat_pernyataan_kepemilikan_kendaraan",
      "title": "Surat Pernyataan Kepemilikan Kendaraan",
      "html": suratPernyataanKepemilikanKendaraan(letter, image, account, vars),
      "variables": suratPernyataanKepemilikanKendaraanVariables
    },
    {
      "key": "surat_kuasa_pengambilan_dokumen",
      "title": "Surat Kuasa Pengambilan Dokumen",
      "html": suratKuasaPengambilanDokumen(letter, image, account, vars),
      "variables": suratKuasaPengambilanDokumenVariables
    },
    {
      "key": "surat_pernyataan_kebenaran_data_diri",
      "title": "Surat Pernyataan Kebenaran Data Diri",
      "html": suratPernyataanKebenaranDataDiri(letter, image, account, vars),
      "variables": suratPernyataanKebenaranDataDiriVariables
    },
    {
      "key": "surat_pernyataan_hak_asuh_anak",
      "title": "Surat Pernyataan Hak Asuh Anak",
      "html": suratPernyataanHakAsuhAnak(letter, image, account, vars),
      "variables": suratPernyataanHakAsuhAnakVariables
    },
    {
      "key": "surat_pernyataan_penggunaan_nama",
      "title": "Surat Pernyataan Penggunaan Nama",
      "html": suratPernyataanPenggunaanNama(letter, image, account, vars),
      "variables": suratPernyataanPenggunaanNamaVariables
    },
    // ─── Keuangan (existing + 8 new) ───
    {
      "key": "surat_pernyataan_kepemilikan_harta",
      "title": "Surat Pernyataan Kepemilikan Harta",
      "html": suratPernyataanKepemilikanHarta(letter, image, account, vars),
      "variables": suratPernyataanKepemilikanHartaVariables
    },
    {
      "key": "surat_kwitansi_pembayaran",
      "title": "Kwitansi Pembayaran",
      "html": suratKwitansiPembayaran(letter, image, account, vars),
      "variables": suratKwitansiPembayaranVariables
    },
    {
      "key": "surat_permohonan_pinjaman",
      "title": "Surat Permohonan Pinjaman",
      "html": suratPermohonanPinjaman(letter, image, account, vars),
      "variables": suratPermohonanPinjamanVariables
    },
    {
      "key": "surat_pernyataan_hutang",
      "title": "Surat Pernyataan Hutang",
      "html": suratPernyataanHutang(letter, image, account, vars),
      "variables": suratPernyataanHutangVariables
    },
    {
      "key": "surat_pernyataan_pelunasan_hutang",
      "title": "Surat Pernyataan Pelunasan Hutang",
      "html": suratPernyataanPelunasanHutang(letter, image, account, vars),
      "variables": suratPernyataanPelunasanHutangVariables
    },
    {
      "key": "surat_kuasa_pengurusan_keuangan",
      "title": "Surat Kuasa Pengurusan Keuangan",
      "html": suratKuasaPengurusanKeuangan(letter, image, account, vars),
      "variables": suratKuasaPengurusanKeuanganVariables
    },
    {
      "key": "surat_permohonan_pengembalian_dana",
      "title": "Surat Permohonan Pengembalian Dana",
      "html": suratPermohonanPengembalianDana(letter, image, account, vars),
      "variables": suratPermohonanPengembalianDanaVariables
    },
    {
      "key": "surat_pernyataan_penghasilan",
      "title": "Surat Pernyataan Penghasilan",
      "html": suratPernyataanPenghasilan(letter, image, account, vars),
      "variables": suratPernyataanPenghasilanVariables
    },
    {
      "key": "surat_perjanjian_sewa_rumah",
      "title": "Surat Perjanjian Sewa Rumah",
      "html": suratPerjanjianSewaRumah(letter, image, account, vars),
      "variables": suratPerjanjianSewaRumahVariables
    },
    // ─── Kesehatan (existing + 8 new) ───
    {
      "key": "surat_pernyataan_sehat_jasmani_rohani",
      "title": "Surat Pernyataan Sehat Jasmani dan Rohani",
      "html": suratPernyataanSehatJasmaniRohani(letter, image, account, vars),
      "variables": suratPernyataanSehatJasmaniRohaniVariables
    },
    {
      "key": "surat_izin_sakit",
      "title": "Surat Izin Sakit",
      "html": suratIzinSakit(letter, image, account, vars),
      "variables": suratIzinSakitVariables
    },
    {
      "key": "surat_keterangan_bebas_narkoba",
      "title": "Surat Pernyataan Bebas Narkoba",
      "html": suratKeteranganBebasNarkoba(letter, image, account, vars),
      "variables": suratKeteranganBebasNarkobaVariables
    },
    {
      "key": "surat_persetujuan_tindakan_medis",
      "title": "Surat Persetujuan Tindakan Medis",
      "html": suratPersetujuanTindakanMedis(letter, image, account, vars),
      "variables": suratPersetujuanTindakanMedisVariables
    },
    {
      "key": "surat_permohonan_rujukan_medis",
      "title": "Surat Permohonan Rujukan Medis",
      "html": suratPermohonanRujukanMedis(letter, image, account, vars),
      "variables": suratPermohonanRujukanMedisVariables
    },
    {
      "key": "surat_pernyataan_riwayat_penyakit",
      "title": "Surat Pernyataan Riwayat Penyakit",
      "html": suratPernyataanRiwayatPenyakit(letter, image, account, vars),
      "variables": suratPernyataanRiwayatPenyakitVariables
    },
    {
      "key": "surat_pernyataan_tidak_buta_warna",
      "title": "Surat Pernyataan Tidak Buta Warna",
      "html": suratPernyataanTidakButaWarna(letter, image, account, vars),
      "variables": suratPernyataanTidakButaWarnaVariables
    },
    {
      "key": "surat_pernyataan_tidak_hamil",
      "title": "Surat Pernyataan Tidak Hamil",
      "html": suratPernyataanTidakHamil(letter, image, account, vars),
      "variables": suratPernyataanTidakHamilVariables
    },
    {
      "key": "surat_permohonan_bantuan_biaya_pengobatan",
      "title": "Surat Permohonan Bantuan Biaya Pengobatan",
      "html":
          suratPermohonanBantuanBiayaPengobatan(letter, image, account, vars),
      "variables": suratPermohonanBantuanBiayaPengobatanVariables
    },
    // ─── Kesehatan (10 new) ───
    {
      "key": "surat_permohonan_rekam_medis",
      "title": "Surat Permohonan Rekam Medis",
      "html": suratPermohonanRekamMedis(letter, image, account, vars),
      "variables": suratPermohonanRekamMedisVariables
    },
    {
      "key": "surat_pernyataan_alergi_obat",
      "title": "Surat Pernyataan Alergi Obat",
      "html": suratPernyataanAlergiObat(letter, image, account, vars),
      "variables": suratPernyataanAlergiObatVariables
    },
    {
      "key": "surat_izin_perawatan_anak",
      "title": "Surat Izin Perawatan Anak",
      "html": suratIzinPerawatanAnak(letter, image, account, vars),
      "variables": suratIzinPerawatanAnakVariables
    },
    {
      "key": "surat_permohonan_visum",
      "title": "Surat Permohonan Visum et Repertum",
      "html": suratPermohonanVisum(letter, image, account, vars),
      "variables": suratPermohonanVisumVariables
    },
    {
      "key": "surat_pernyataan_tidak_merokok",
      "title": "Surat Pernyataan Tidak Merokok",
      "html": suratPernyataanTidakMerokok(letter, image, account, vars),
      "variables": suratPernyataanTidakMerokokVariables
    },
    {
      "key": "surat_permohonan_second_opinion",
      "title": "Surat Permohonan Second Opinion",
      "html": suratPermohonanSecondOpinion(letter, image, account, vars),
      "variables": suratPermohonanSecondOpinionVariables
    },
    {
      "key": "surat_pernyataan_golongan_darah",
      "title": "Surat Pernyataan Golongan Darah",
      "html": suratPernyataanGolonganDarah(letter, image, account, vars),
      "variables": suratPernyataanGolonganDarahVariables
    },
    {
      "key": "surat_permohonan_cuti_sakit_berkepanjangan",
      "title": "Surat Permohonan Cuti Sakit Berkepanjangan",
      "html":
          suratPermohonanCutiSakitBerkepanjangan(letter, image, account, vars),
      "variables": suratPermohonanCutiSakitBerkepanjanganVariables
    },
    {
      "key": "surat_penolakan_tindakan_medis",
      "title": "Surat Penolakan Tindakan Medis",
      "html": suratPenolakanTindakanMedis(letter, image, account, vars),
      "variables": suratPenolakanTindakanMedisVariables
    },
    {
      "key": "surat_pernyataan_kesehatan_mental",
      "title": "Surat Pernyataan Kesehatan Mental",
      "html": suratPernyataanKesehatanMental(letter, image, account, vars),
      "variables": suratPernyataanKesehatanMentalVariables
    },
    // ─── Bisnis (8 new) ───
    {
      "key": "surat_penawaran_barang",
      "title": "Surat Penawaran Barang/Jasa",
      "html": suratPenawaranBarang(letter, image, account, vars),
      "variables": suratPenawaranBarangVariables
    },
    {
      "key": "surat_pesanan_barang",
      "title": "Surat Pesanan Barang",
      "html": suratPesananBarang(letter, image, account, vars),
      "variables": suratPesananBarangVariables
    },
    {
      "key": "surat_perjanjian_kerjasama_bisnis",
      "title": "Surat Perjanjian Kerjasama Bisnis",
      "html": suratPerjanjianKerjasama(letter, image, account, vars),
      "variables": suratPerjanjianKerjasamaVariables
    },
    {
      "key": "surat_komplain_barang",
      "title": "Surat Komplain Barang/Jasa",
      "html": suratKomplainBarang(letter, image, account, vars),
      "variables": suratKomplainBarangVariables
    },
    {
      "key": "surat_permohonan_izin_usaha",
      "title": "Surat Permohonan Izin Usaha",
      "html": suratPermohonanIzinUsaha(letter, image, account, vars),
      "variables": suratPermohonanIzinUsahaVariables
    },
    {
      "key": "surat_pemutusan_kerjasama",
      "title": "Surat Pemutusan Kerjasama",
      "html": suratPemutusanKerjasama(letter, image, account, vars),
      "variables": suratPemutusanKerjasamaVariables
    },
    {
      "key": "surat_kuasa_bisnis",
      "title": "Surat Kuasa Bisnis",
      "html": suratKuasaBisnis(letter, image, account, vars),
      "variables": suratKuasaBisnisVariables
    },
    {
      "key": "surat_peringatan_pembayaran",
      "title": "Surat Peringatan Pembayaran",
      "html": suratPeringatanPembayaran(letter, image, account, vars),
      "variables": suratPeringatanPembayaranVariables
    },
    // ─── Bisnis (10 new) ───
    {
      "key": "surat_permohonan_sponsorship",
      "title": "Surat Permohonan Sponsorship",
      "html": suratPermohonanSponsorship(letter, image, account, vars),
      "variables": suratPermohonanSponsorshipVariables
    },
    {
      "key": "surat_pemberitahuan_kenaikan_harga",
      "title": "Surat Pemberitahuan Kenaikan Harga",
      "html": suratPemberitahuanKenaikanHarga(letter, image, account, vars),
      "variables": suratPemberitahuanKenaikanHargaVariables
    },
    {
      "key": "surat_penunjukan_distributor",
      "title": "Surat Penunjukan Distributor",
      "html": suratPenunjukanDistributor(letter, image, account, vars),
      "variables": suratPenunjukanDistributorVariables
    },
    {
      "key": "surat_permohonan_perpanjangan_kontrak_bisnis",
      "title": "Surat Permohonan Perpanjangan Kontrak Bisnis",
      "html": suratPermohonanPerpanjanganKontrakBisnis(
          letter, image, account, vars),
      "variables": suratPermohonanPerpanjanganKontrakBisnisVariables
    },
    {
      "key": "surat_pernyataan_kerahasiaan_bisnis",
      "title": "Surat Pernyataan Kerahasiaan Bisnis (NDA)",
      "html": suratPernyataanKerahasiaanBisnis(letter, image, account, vars),
      "variables": suratPernyataanKerahasiaanBisnisVariables
    },
    {
      "key": "surat_pengembalian_barang",
      "title": "Surat Pengembalian Barang",
      "html": suratPengembalianBarang(letter, image, account, vars),
      "variables": suratPengembalianBarangVariables
    },
    {
      "key": "surat_permohonan_kredit_usaha",
      "title": "Surat Permohonan Kredit Usaha",
      "html": suratPermohonanKreditUsaha(letter, image, account, vars),
      "variables": suratPermohonanKreditUsahaVariables
    },
    {
      "key": "surat_perjanjian_jual_beli",
      "title": "Surat Perjanjian Jual Beli",
      "html": suratPerjanjianJualBeli(letter, image, account, vars),
      "variables": suratPerjanjianJualBeliVariables
    },
    {
      "key": "surat_pengajuan_tender",
      "title": "Surat Pengajuan Tender",
      "html": suratPengajuanTender(letter, image, account, vars),
      "variables": suratPengajuanTenderVariables
    },
    {
      "key": "surat_permohonan_menjadi_supplier",
      "title": "Surat Permohonan Menjadi Supplier",
      "html": suratPermohonanMenjadiSupplier(letter, image, account, vars),
      "variables": suratPermohonanMenjadiSupplierVariables
    },
    // ─── Desa (8 new) ───
    {
      "key": "surat_pengantar_ktp",
      "title": "Surat Pengantar Pembuatan KTP",
      "html": suratPengantarKtp(letter, image, account, vars),
      "variables": suratPengantarKtpVariables
    },
    {
      "key": "surat_keterangan_usaha",
      "title": "Surat Keterangan Usaha",
      "html": suratKeteranganUsaha(letter, image, account, vars),
      "variables": suratKeteranganUsahaVariables
    },
    {
      "key": "surat_keterangan_belum_memiliki_rumah",
      "title": "Surat Keterangan Belum Memiliki Rumah",
      "html": suratKeteranganBelumMemilikiRumah(letter, image, account, vars),
      "variables": suratKeteranganBelumMemilikiRumahVariables
    },
    {
      "key": "surat_keterangan_kelahiran",
      "title": "Surat Keterangan Kelahiran",
      "html": suratKeteranganKelahiran(letter, image, account, vars),
      "variables": suratKeteranganKelahiranVariables
    },
    {
      "key": "surat_keterangan_kematian",
      "title": "Surat Keterangan Kematian",
      "html": suratKeteranganKematian(letter, image, account, vars),
      "variables": suratKeteranganKematianVariables
    },
    {
      "key": "surat_keterangan_pindah",
      "title": "Surat Keterangan Pindah",
      "html": suratKeteranganPindah(letter, image, account, vars),
      "variables": suratKeteranganPindahVariables
    },
    {
      "key": "surat_pengantar_nikah",
      "title": "Surat Pengantar Nikah",
      "html": suratPengantarNikah(letter, image, account, vars),
      "variables": suratPengantarNikahVariables
    },
    {
      "key": "surat_keterangan_berkelakuan_baik",
      "title": "Surat Keterangan Berkelakuan Baik",
      "html": suratKeteranganBerkelakuanBaik(letter, image, account, vars),
      "variables": suratKeteranganBerkelakuanBaikVariables
    },
    {
      "key": "surat_keterangan_ahli_waris",
      "title": "Surat Keterangan Ahli Waris",
      "html": suratKeteranganAhliWaris(letter, image, account, vars),
      "variables": suratKeteranganAhliWarisVariables
    },
    // ─── Desa (10 new) ───
    {
      "key": "surat_keterangan_penghasilan_warga",
      "title": "Surat Keterangan Penghasilan Warga",
      "html": suratKeteranganPenghasilanWarga(letter, image, account, vars),
      "variables": suratKeteranganPenghasilanWargaVariables
    },
    {
      "key": "surat_pengantar_skck",
      "title": "Surat Pengantar SKCK",
      "html": suratPengantarSkck(letter, image, account, vars),
      "variables": suratPengantarSkckVariables
    },
    {
      "key": "surat_keterangan_beda_nama",
      "title": "Surat Keterangan Beda Nama",
      "html": suratKeteranganBedaNama(letter, image, account, vars),
      "variables": suratKeteranganBedaNamaVariables
    },
    {
      "key": "surat_keterangan_janda_duda",
      "title": "Surat Keterangan Janda/Duda",
      "html": suratKeteranganJandaDuda(letter, image, account, vars),
      "variables": suratKeteranganJandaDudaVariables
    },
    {
      "key": "surat_keterangan_tanah",
      "title": "Surat Keterangan Tanah",
      "html": suratKeteranganTanah(letter, image, account, vars),
      "variables": suratKeteranganTanahVariables
    },
    {
      "key": "surat_permohonan_bantuan_sosial",
      "title": "Surat Permohonan Bantuan Sosial",
      "html": suratPermohonanBantuanSosial(letter, image, account, vars),
      "variables": suratPermohonanBantuanSosialVariables
    },
    {
      "key": "surat_keterangan_tidak_sengketa",
      "title": "Surat Keterangan Tidak Sengketa",
      "html": suratKeteranganTidakSengketa(letter, image, account, vars),
      "variables": suratKeteranganTidakSengketaVariables
    },
    {
      "key": "surat_pengantar_izin_keramaian",
      "title": "Surat Pengantar Izin Keramaian",
      "html": suratPengantarIzinKeramaian(letter, image, account, vars),
      "variables": suratPengantarIzinKeramaianVariables
    },
    {
      "key": "surat_keterangan_belum_pernah_menikah",
      "title": "Surat Keterangan Belum Pernah Menikah",
      "html": suratKeteranganBelumPernahMenikah(letter, image, account, vars),
      "variables": suratKeteranganBelumPernahMenikahVariables
    },
    {
      "key": "surat_keterangan_kehilangan",
      "title": "Surat Keterangan Kehilangan",
      "html": suratKeteranganKehilangan(letter, image, account, vars),
      "variables": suratKeteranganKehilanganVariables
    },
    {
      "key": "surat_permohonan_legalisir_ijazah",
      "title": "Surat Permohonan Legalisir Ijazah",
      "html": suratPermohonanLegalisirIjazah(letter, image, account, vars),
      "variables": suratPermohonanLegalisirIjazahVariables
    },
    {
      "key": "surat_permohonan_surat_rekomendasi",
      "title": "Surat Permohonan Surat Rekomendasi Dosen",
      "html": suratPermohonanSuratRekomendasi(letter, image, account, vars),
      "variables": suratPermohonanSuratRekomendasiVariables
    },
    {
      "key": "surat_pengunduran_diri_mahasiswa",
      "title": "Surat Pengunduran Diri Mahasiswa",
      "html": suratPengunduranDiriMahasiswa(letter, image, account, vars),
      "variables": suratPengunduranDiriMahasiswaVariables
    },
    {
      "key": "surat_permohonan_perpanjangan_masa_studi",
      "title": "Surat Permohonan Perpanjangan Masa Studi",
      "html":
          suratPermohonanPerpanjanganMasaStudi(letter, image, account, vars),
      "variables": suratPermohonanPerpanjanganMasaStudiVariables
    },
    {
      "key": "surat_permohonan_pengajuan_judul_skripsi",
      "title": "Surat Permohonan Pengajuan Judul Skripsi",
      "html":
          suratPermohonanPengajuanJudulSkripsi(letter, image, account, vars),
      "variables": suratPermohonanPengajuanJudulSkripsiVariables
    },
    {
      "key": "surat_permohonan_cicilan_biaya_kuliah",
      "title": "Surat Permohonan Cicilan Biaya Kuliah",
      "html": suratPermohonanCicilanBiayaKuliah(letter, image, account, vars),
      "variables": suratPermohonanCicilanBiayaKuliahVariables
    },
    {
      "key": "surat_permohonan_perbaikan_nilai",
      "title": "Surat Permohonan Perbaikan Nilai",
      "html": suratPermohonanPerbaikanNilai(letter, image, account, vars),
      "variables": suratPermohonanPerbaikanNilaiVariables
    },
    {
      "key": "surat_pernyataan_orang_tua_siswa_baru",
      "title": "Surat Pernyataan Orang Tua Siswa Baru",
      "html": suratPernyataanOrangTuaSiswaBaru(letter, image, account, vars),
      "variables": suratPernyataanOrangTuaSiswaBaruVariables
    },
    {
      "key": "surat_permohonan_penggantian_kartu_pelajar",
      "title": "Surat Permohonan Penggantian Kartu Pelajar/KTM",
      "html":
          suratPermohonanPenggantianKartuPelajar(letter, image, account, vars),
      "variables": suratPermohonanPenggantianKartuPelajarVariables
    },
    {
      "key": "surat_permohonan_peminjaman_ruangan_kampus",
      "title": "Surat Permohonan Peminjaman Ruangan Kampus",
      "html":
          suratPermohonanPeminjamanRuanganKampus(letter, image, account, vars),
      "variables": suratPermohonanPeminjamanRuanganKampusVariables
    },
    {
      "key": "surat_permohonan_kerja_jarak_jauh",
      "title": "Surat Permohonan Kerja Jarak Jauh (WFH)",
      "html": suratPermohonanKerjaJarakJauh(letter, image, account, vars),
      "variables": suratPermohonanKerjaJarakJauhVariables
    },
    {
      "key": "surat_permohonan_penyesuaian_jam_kerja",
      "title": "Surat Permohonan Penyesuaian Jam Kerja",
      "html": suratPermohonanPenyesuaianJamKerja(letter, image, account, vars),
      "variables": suratPermohonanPenyesuaianJamKerjaVariables
    },
    {
      "key": "surat_permohonan_kasbon_karyawan",
      "title": "Surat Permohonan Kasbon Karyawan",
      "html": suratPermohonanKasbonKaryawan(letter, image, account, vars),
      "variables": suratPermohonanKasbonKaryawanVariables
    },
    {
      "key": "surat_permohonan_mengikuti_pelatihan_kerja",
      "title": "Surat Permohonan Mengikuti Pelatihan Kerja",
      "html":
          suratPermohonanMengikutiPelatihanKerja(letter, image, account, vars),
      "variables": suratPermohonanMengikutiPelatihanKerjaVariables
    },
    {
      "key": "surat_penerimaan_tawaran_kerja",
      "title": "Surat Penerimaan Tawaran Kerja",
      "html": suratPenerimaanTawaranKerja(letter, image, account, vars),
      "variables": suratPenerimaanTawaranKerjaVariables
    },
    {
      "key": "surat_penolakan_tawaran_kerja",
      "title": "Surat Penolakan Tawaran Kerja",
      "html": suratPenolakanTawaranKerja(letter, image, account, vars),
      "variables": suratPenolakanTawaranKerjaVariables
    },
    {
      "key": "surat_permohonan_penjadwalan_ulang_wawancara",
      "title": "Surat Permohonan Penjadwalan Ulang Wawancara",
      "html": suratPermohonanPenjadwalanUlangWawancara(
          letter, image, account, vars),
      "variables": suratPermohonanPenjadwalanUlangWawancaraVariables
    },
    {
      "key": "surat_keberatan_surat_peringatan",
      "title": "Surat Keberatan atas Surat Peringatan",
      "html": suratKeberatanSuratPeringatan(letter, image, account, vars),
      "variables": suratKeberatanSuratPeringatanVariables
    },
    {
      "key": "surat_serah_terima_pekerjaan",
      "title": "Berita Acara Serah Terima Pekerjaan",
      "html": suratSerahTerimaPekerjaan(letter, image, account, vars),
      "variables": suratSerahTerimaPekerjaanVariables
    },
    {
      "key": "surat_permohonan_pensiun_dini",
      "title": "Surat Permohonan Pensiun Dini",
      "html": suratPermohonanPensiunDini(letter, image, account, vars),
      "variables": suratPermohonanPensiunDiniVariables
    },
    {
      "key": "surat_pengantar_kartu_keluarga",
      "title": "Surat Pengantar Pembuatan Kartu Keluarga",
      "html": suratPengantarKartuKeluarga(letter, image, account, vars),
      "variables": suratPengantarKartuKeluargaVariables
    },
    {
      "key": "surat_keterangan_jalan",
      "title": "Surat Keterangan Jalan",
      "html": suratKeteranganJalan(letter, image, account, vars),
      "variables": suratKeteranganJalanVariables
    },
    {
      "key": "surat_laporan_tamu_menginap",
      "title": "Surat Laporan Tamu Menginap",
      "html": suratLaporanTamuMenginap(letter, image, account, vars),
      "variables": suratLaporanTamuMenginapVariables
    },
    {
      "key": "surat_keterangan_belum_bekerja",
      "title": "Surat Keterangan Belum Bekerja",
      "html": suratKeteranganBelumBekerja(letter, image, account, vars),
      "variables": suratKeteranganBelumBekerjaVariables
    },
    {
      "key": "surat_undangan_rapat_warga",
      "title": "Surat Undangan Rapat Warga",
      "html": suratUndanganRapatWarga(letter, image, account, vars),
      "variables": suratUndanganRapatWargaVariables
    },
    {
      "key": "surat_permohonan_perbaikan_fasilitas_umum",
      "title": "Surat Permohonan Perbaikan Fasilitas Umum",
      "html":
          suratPermohonanPerbaikanFasilitasUmum(letter, image, account, vars),
      "variables": suratPermohonanPerbaikanFasilitasUmumVariables
    },
    {
      "key": "surat_permohonan_izin_renovasi_rumah",
      "title": "Surat Permohonan Izin Renovasi Rumah",
      "html": suratPermohonanIzinRenovasiRumah(letter, image, account, vars),
      "variables": suratPermohonanIzinRenovasiRumahVariables
    },
    {
      "key": "surat_keterangan_kepemilikan_ternak",
      "title": "Surat Keterangan Kepemilikan Ternak",
      "html": suratKeteranganKepemilikanTernak(letter, image, account, vars),
      "variables": suratKeteranganKepemilikanTernakVariables
    },
    {
      "key": "surat_keterangan_petani",
      "title": "Surat Keterangan Petani",
      "html": suratKeteranganPetani(letter, image, account, vars),
      "variables": suratKeteranganPetaniVariables
    },
    {
      "key": "surat_laporan_gangguan_keamanan",
      "title": "Surat Laporan Gangguan Keamanan Lingkungan",
      "html": suratLaporanGangguanKeamanan(letter, image, account, vars),
      "variables": suratLaporanGangguanKeamananVariables
    },
    {
      "key": "surat_konfirmasi_pesanan",
      "title": "Surat Konfirmasi Pesanan",
      "html": suratKonfirmasiPesanan(letter, image, account, vars),
      "variables": suratKonfirmasiPesananVariables
    },
    {
      "key": "surat_penagihan_pembayaran",
      "title": "Surat Penagihan Pembayaran",
      "html": suratPenagihanPembayaran(letter, image, account, vars),
      "variables": suratPenagihanPembayaranVariables
    },
    {
      "key": "surat_permintaan_penawaran_harga",
      "title": "Surat Permintaan Penawaran Harga",
      "html": suratPermintaanPenawaranHarga(letter, image, account, vars),
      "variables": suratPermintaanPenawaranHargaVariables
    },
    {
      "key": "surat_pemberitahuan_libur_operasional",
      "title": "Surat Pemberitahuan Libur Operasional",
      "html": suratPemberitahuanLiburOperasional(letter, image, account, vars),
      "variables": suratPemberitahuanLiburOperasionalVariables
    },
    {
      "key": "surat_pembatalan_pesanan",
      "title": "Surat Pembatalan Pesanan",
      "html": suratPembatalanPesanan(letter, image, account, vars),
      "variables": suratPembatalanPesananVariables
    },
    {
      "key": "surat_perjanjian_kemitraan_reseller",
      "title": "Surat Perjanjian Kemitraan Reseller",
      "html": suratPerjanjianKemitraanReseller(letter, image, account, vars),
      "variables": suratPerjanjianKemitraanResellerVariables
    },
    {
      "key": "surat_perjanjian_sewa_tempat_usaha",
      "title": "Surat Perjanjian Sewa Tempat Usaha",
      "html": suratPerjanjianSewaTempatUsaha(letter, image, account, vars),
      "variables": suratPerjanjianSewaTempatUsahaVariables
    },
    {
      "key": "surat_perjanjian_konsinyasi",
      "title": "Surat Perjanjian Konsinyasi (Titip Jual)",
      "html": suratPerjanjianKonsinyasi(letter, image, account, vars),
      "variables": suratPerjanjianKonsinyasiVariables
    },
    {
      "key": "surat_berita_acara_serah_terima_barang",
      "title": "Berita Acara Serah Terima Barang",
      "html": suratBeritaAcaraSerahTerimaBarang(letter, image, account, vars),
      "variables": suratBeritaAcaraSerahTerimaBarangVariables
    },
    {
      "key": "surat_perjanjian_bagi_hasil",
      "title": "Surat Perjanjian Bagi Hasil Usaha",
      "html": suratPerjanjianBagiHasil(letter, image, account, vars),
      "variables": suratPerjanjianBagiHasilVariables
    },
    {
      "key": "surat_kuasa_umum",
      "title": "Surat Kuasa Umum",
      "html": suratKuasaUmum(letter, image, account, vars),
      "variables": suratKuasaUmumVariables
    },
    {
      "key": "surat_permohonan_audiensi",
      "title": "Surat Permohonan Audiensi",
      "html": suratPermohonanAudiensi(letter, image, account, vars),
      "variables": suratPermohonanAudiensiVariables
    },
    {
      "key": "surat_permohonan_peminjaman_tempat",
      "title": "Surat Permohonan Peminjaman Tempat",
      "html": suratPermohonanPeminjamanTempat(letter, image, account, vars),
      "variables": suratPermohonanPeminjamanTempatVariables
    },
    {
      "key": "surat_permohonan_peminjaman_barang",
      "title": "Surat Permohonan Peminjaman Barang",
      "html": suratPermohonanPeminjamanBarang(letter, image, account, vars),
      "variables": suratPermohonanPeminjamanBarangVariables
    },
    {
      "key": "surat_pemberitahuan_kegiatan",
      "title": "Surat Pemberitahuan Kegiatan",
      "html": suratPemberitahuanKegiatan(letter, image, account, vars),
      "variables": suratPemberitahuanKegiatanVariables
    },
    {
      "key": "surat_pernyataan_kesanggupan",
      "title": "Surat Pernyataan Kesanggupan",
      "html": suratPernyataanKesanggupan(letter, image, account, vars),
      "variables": suratPernyataanKesanggupanVariables
    },
    {
      "key": "surat_permohonan_informasi_publik",
      "title": "Surat Permohonan Informasi Publik",
      "html": suratPermohonanInformasiPublik(letter, image, account, vars),
      "variables": suratPermohonanInformasiPublikVariables
    },
    {
      "key": "surat_pemberitahuan_pembatalan_acara",
      "title": "Surat Pemberitahuan Pembatalan/Penundaan Acara",
      "html": suratPemberitahuanPembatalanAcara(letter, image, account, vars),
      "variables": suratPemberitahuanPembatalanAcaraVariables
    },
    {
      "key": "surat_permohonan_rekomendasi",
      "title": "Surat Permohonan Rekomendasi",
      "html": suratPermohonanRekomendasi(letter, image, account, vars),
      "variables": suratPermohonanRekomendasiVariables
    },
    {
      "key": "surat_somasi",
      "title": "Surat Teguran (Somasi)",
      "html": suratSomasi(letter, image, account, vars),
      "variables": suratSomasiVariables
    },
    {
      "key": "surat_pernyataan_kehilangan_barang",
      "title": "Surat Pernyataan Kehilangan Barang/Dokumen",
      "html": suratPernyataanKehilanganBarang(letter, image, account, vars),
      "variables": suratPernyataanKehilanganBarangVariables
    },
    {
      "key": "surat_izin_orang_tua_menikah",
      "title": "Surat Izin Orang Tua untuk Menikah",
      "html": suratIzinOrangTuaMenikah(letter, image, account, vars),
      "variables": suratIzinOrangTuaMenikahVariables
    },
    {
      "key": "surat_kuasa_pengurusan_pajak_kendaraan",
      "title": "Surat Kuasa Pengurusan Pajak Kendaraan (Samsat)",
      "html": suratKuasaPengurusanPajakKendaraan(letter, image, account, vars),
      "variables": suratKuasaPengurusanPajakKendaraanVariables
    },
    {
      "key": "surat_pernyataan_ganti_rugi",
      "title": "Surat Pernyataan Ganti Rugi",
      "html": suratPernyataanGantiRugi(letter, image, account, vars),
      "variables": suratPernyataanGantiRugiVariables
    },
    {
      "key": "surat_pernyataan_damai",
      "title": "Surat Pernyataan Damai",
      "html": suratPernyataanDamai(letter, image, account, vars),
      "variables": suratPernyataanDamaiVariables
    },
    {
      "key": "surat_pernyataan_menumpang_kk",
      "title": "Surat Pernyataan Menumpang KK",
      "html": suratPernyataanMenumpangKk(letter, image, account, vars),
      "variables": suratPernyataanMenumpangKkVariables
    },
    {
      "key": "surat_pernyataan_penjamin",
      "title": "Surat Pernyataan Penjamin",
      "html": suratPernyataanPenjamin(letter, image, account, vars),
      "variables": suratPernyataanPenjaminVariables
    },
    {
      "key": "surat_pengunduran_diri_organisasi",
      "title": "Surat Pengunduran Diri dari Organisasi",
      "html": suratPengunduranDiriOrganisasi(letter, image, account, vars),
      "variables": suratPengunduranDiriOrganisasiVariables
    },
    {
      "key": "surat_izin_perjalanan_anak",
      "title": "Surat Izin Perjalanan Anak di Bawah Umur",
      "html": suratIzinPerjalananAnak(letter, image, account, vars),
      "variables": suratIzinPerjalananAnakVariables
    },
    {
      "key": "surat_kuasa_pengurusan_sertifikat_tanah",
      "title": "Surat Kuasa Pengurusan Sertifikat Tanah",
      "html": suratKuasaPengurusanSertifikatTanah(letter, image, account, vars),
      "variables": suratKuasaPengurusanSertifikatTanahVariables
    },
    {
      "key": "surat_perjanjian_hutang_piutang",
      "title": "Surat Perjanjian Hutang Piutang",
      "html": suratPerjanjianHutangPiutang(letter, image, account, vars),
      "variables": suratPerjanjianHutangPiutangVariables
    },
    {
      "key": "surat_permohonan_restrukturisasi_kredit",
      "title": "Surat Permohonan Restrukturisasi Kredit",
      "html":
          suratPermohonanRestrukturisasiKredit(letter, image, account, vars),
      "variables": suratPermohonanRestrukturisasiKreditVariables
    },
    {
      "key": "surat_pernyataan_sumber_dana",
      "title": "Surat Pernyataan Sumber Dana",
      "html": suratPernyataanSumberDana(letter, image, account, vars),
      "variables": suratPernyataanSumberDanaVariables
    },
    {
      "key": "surat_pernyataan_penjamin_pinjaman",
      "title": "Surat Pernyataan Penjamin Pinjaman",
      "html": suratPernyataanPenjaminPinjaman(letter, image, account, vars),
      "variables": suratPernyataanPenjaminPinjamanVariables
    },
    {
      "key": "surat_perjanjian_gadai",
      "title": "Surat Perjanjian Gadai",
      "html": suratPerjanjianGadai(letter, image, account, vars),
      "variables": suratPerjanjianGadaiVariables
    },
    {
      "key": "surat_permohonan_penghapusan_denda",
      "title": "Surat Permohonan Penghapusan Denda Keterlambatan",
      "html": suratPermohonanPenghapusanDenda(letter, image, account, vars),
      "variables": suratPermohonanPenghapusanDendaVariables
    },
    {
      "key": "surat_permohonan_penutupan_rekening",
      "title": "Surat Permohonan Penutupan Rekening Bank",
      "html": suratPermohonanPenutupanRekening(letter, image, account, vars),
      "variables": suratPermohonanPenutupanRekeningVariables
    },
    {
      "key": "surat_permohonan_pemblokiran_rekening",
      "title": "Surat Permohonan Pemblokiran Rekening",
      "html": suratPermohonanPemblokiranRekening(letter, image, account, vars),
      "variables": suratPermohonanPemblokiranRekeningVariables
    },
    {
      "key": "surat_permohonan_pelunasan_dipercepat",
      "title": "Surat Permohonan Pelunasan Dipercepat",
      "html": suratPermohonanPelunasanDipercepat(letter, image, account, vars),
      "variables": suratPermohonanPelunasanDipercepatVariables
    },
    {
      "key": "surat_permohonan_pengambilan_jaminan",
      "title": "Surat Permohonan Pengambilan Dokumen Jaminan",
      "html": suratPermohonanPengambilanJaminan(letter, image, account, vars),
      "variables": suratPermohonanPengambilanJaminanVariables
    },
    {
      "key": "surat_pernyataan_pulang_atas_permintaan_sendiri",
      "title": "Surat Pernyataan Pulang Atas Permintaan Sendiri",
      "html": suratPernyataanPulangAtasPermintaanSendiri(
          letter, image, account, vars),
      "variables": suratPernyataanPulangAtasPermintaanSendiriVariables
    },
    {
      "key": "surat_permohonan_keringanan_biaya_rumah_sakit",
      "title": "Surat Permohonan Keringanan Biaya Rumah Sakit",
      "html": suratPermohonanKeringananBiayaRumahSakit(
          letter, image, account, vars),
      "variables": suratPermohonanKeringananBiayaRumahSakitVariables
    },
    {
      "key": "surat_pernyataan_kesediaan_donor_darah",
      "title": "Surat Pernyataan Kesediaan Donor Darah",
      "html": suratPernyataanKesediaanDonorDarah(letter, image, account, vars),
      "variables": suratPernyataanKesediaanDonorDarahVariables
    },
    {
      "key": "surat_pernyataan_bersedia_isolasi_mandiri",
      "title": "Surat Pernyataan Bersedia Isolasi Mandiri",
      "html":
          suratPernyataanBersediaIsolasiMandiri(letter, image, account, vars),
      "variables": suratPernyataanBersediaIsolasiMandiriVariables
    },
    {
      "key": "surat_kuasa_pengambilan_hasil_laboratorium",
      "title": "Surat Kuasa Pengambilan Hasil Pemeriksaan Medis",
      "html":
          suratKuasaPengambilanHasilLaboratorium(letter, image, account, vars),
      "variables": suratKuasaPengambilanHasilLaboratoriumVariables
    },
    {
      "key": "surat_permohonan_pindah_faskes_bpjs",
      "title": "Surat Permohonan Pindah Faskes BPJS Kesehatan",
      "html": suratPermohonanPindahFaskesBpjs(letter, image, account, vars),
      "variables": suratPermohonanPindahFaskesBpjsVariables
    },
    {
      "key": "surat_pernyataan_menanggung_biaya_perawatan",
      "title": "Surat Pernyataan Penanggung Biaya Perawatan",
      "html":
          suratPernyataanMenanggungBiayaPerawatan(letter, image, account, vars),
      "variables": suratPernyataanMenanggungBiayaPerawatanVariables
    },
    {
      "key": "surat_permohonan_klaim_asuransi_kesehatan",
      "title": "Surat Permohonan Klaim Asuransi Kesehatan",
      "html":
          suratPermohonanKlaimAsuransiKesehatan(letter, image, account, vars),
      "variables": suratPermohonanKlaimAsuransiKesehatanVariables
    },
    {
      "key": "surat_permohonan_izin_kontrol_kesehatan",
      "title": "Surat Permohonan Izin Kontrol Kesehatan",
      "html": suratPermohonanIzinKontrolKesehatan(letter, image, account, vars),
      "variables": suratPermohonanIzinKontrolKesehatanVariables
    },
    {
      "key": "surat_persetujuan_imunisasi_anak",
      "title": "Surat Persetujuan Imunisasi Anak",
      "html": suratPersetujuanImunisasiAnak(letter, image, account, vars),
      "variables": suratPersetujuanImunisasiAnakVariables
    },
    // ─── 1.8.1 ───
    {
      "key": "surat_permohonan_pindah_kelas",
      "title": "Surat Permohonan Pindah Kelas",
      "html": suratPermohonanPindahKelas(letter, image, account, vars),
      "variables": suratPermohonanPindahKelasVariables
    },
    {
      "key": "surat_permohonan_surat_keterangan_lulus",
      "title": "Surat Permohonan Surat Keterangan Lulus",
      "html": suratPermohonanSuratKeteranganLulus(letter, image, account, vars),
      "variables": suratPermohonanSuratKeteranganLulusVariables
    },
    {
      "key": "surat_permohonan_izin_kegiatan_osis",
      "title": "Surat Permohonan Izin Kegiatan OSIS",
      "html": suratPermohonanIzinKegiatanOsis(letter, image, account, vars),
      "variables": suratPermohonanIzinKegiatanOsisVariables
    },
    {
      "key": "surat_permohonan_perbaikan_data_siswa",
      "title": "Surat Permohonan Perbaikan Data Siswa",
      "html": suratPermohonanPerbaikanDataSiswa(letter, image, account, vars),
      "variables": suratPermohonanPerbaikanDataSiswaVariables
    },
    {
      "key": "surat_permohonan_kunjungan_edukasi",
      "title": "Surat Permohonan Kunjungan Edukasi",
      "html": suratPermohonanKunjunganEdukasi(letter, image, account, vars),
      "variables": suratPermohonanKunjunganEdukasiVariables
    },
    {
      "key": "surat_permohonan_penggantian_dosen_pembimbing",
      "title": "Surat Permohonan Penggantian Dosen Pembimbing",
      "html": suratPermohonanPenggantianDosenPembimbing(
          letter, image, account, vars),
      "variables": suratPermohonanPenggantianDosenPembimbingVariables
    },
    {
      "key": "surat_permohonan_ujian_skripsi",
      "title": "Surat Permohonan Ujian Sidang Skripsi",
      "html": suratPermohonanUjianSkripsi(letter, image, account, vars),
      "variables": suratPermohonanUjianSkripsiVariables
    },
    {
      "key": "surat_permohonan_surat_keterangan_bebas_pustaka",
      "title": "Surat Permohonan Surat Keterangan Bebas Pustaka",
      "html": suratPermohonanSuratKeteranganBebasPustaka(
          letter, image, account, vars),
      "variables": suratPermohonanSuratKeteranganBebasPustakaVariables
    },
    {
      "key": "surat_permohonan_transkrip_nilai",
      "title": "Surat Permohonan Transkrip Nilai",
      "html": suratPermohonanTranskripNilai(letter, image, account, vars),
      "variables": suratPermohonanTranskripNilaiVariables
    },
    {
      "key": "surat_permohonan_konversi_nilai_mbkm",
      "title": "Surat Permohonan Konversi Nilai MBKM",
      "html": suratPermohonanKonversiNilaiMbkm(letter, image, account, vars),
      "variables": suratPermohonanKonversiNilaiMbkmVariables
    },
    {
      "key": "surat_permohonan_pembayaran_thr",
      "title": "Surat Permohonan Pembayaran THR",
      "html": suratPermohonanPembayaranThr(letter, image, account, vars),
      "variables": suratPermohonanPembayaranThrVariables
    },
    {
      "key": "surat_izin_pulang_lebih_awal",
      "title": "Surat Izin Pulang Lebih Awal",
      "html": suratIzinPulangLebihAwal(letter, image, account, vars),
      "variables": suratIzinPulangLebihAwalVariables
    },
    {
      "key": "surat_izin_datang_terlambat",
      "title": "Surat Izin Datang Terlambat",
      "html": suratIzinDatangTerlambat(letter, image, account, vars),
      "variables": suratIzinDatangTerlambatVariables
    },
    {
      "key": "surat_permohonan_pembatalan_pengunduran_diri",
      "title": "Surat Permohonan Pembatalan Pengunduran Diri",
      "html": suratPermohonanPembatalanPengunduranDiri(
          letter, image, account, vars),
      "variables": suratPermohonanPembatalanPengunduranDiriVariables
    },
    {
      "key": "surat_permohonan_pengembalian_ijazah",
      "title": "Surat Permohonan Pengembalian Ijazah Asli",
      "html": suratPermohonanPengembalianIjazah(letter, image, account, vars),
      "variables": suratPermohonanPengembalianIjazahVariables
    },
    {
      "key": "surat_laporan_kecelakaan_kerja",
      "title": "Surat Laporan Kecelakaan Kerja",
      "html": suratLaporanKecelakaanKerja(letter, image, account, vars),
      "variables": suratLaporanKecelakaanKerjaVariables
    },
    {
      "key": "surat_permohonan_perubahan_data_karyawan",
      "title": "Surat Permohonan Perubahan Data Karyawan",
      "html":
          suratPermohonanPerubahanDataKaryawan(letter, image, account, vars),
      "variables": suratPermohonanPerubahanDataKaryawanVariables
    },
    {
      "key": "surat_permohonan_pengangkatan_karyawan_tetap",
      "title": "Surat Permohonan Pengangkatan Karyawan Tetap",
      "html": suratPermohonanPengangkatanKaryawanTetap(
          letter, image, account, vars),
      "variables": suratPermohonanPengangkatanKaryawanTetapVariables
    },
    {
      "key": "surat_pengaduan_karyawan",
      "title": "Surat Pengaduan Karyawan kepada HRD",
      "html": suratPengaduanKaryawan(letter, image, account, vars),
      "variables": suratPengaduanKaryawanVariables
    },
    {
      "key": "surat_permohonan_pembayaran_upah_lembur",
      "title": "Surat Permohonan Pembayaran Upah Lembur",
      "html": suratPermohonanPembayaranUpahLembur(letter, image, account, vars),
      "variables": suratPermohonanPembayaranUpahLemburVariables
    },
    {
      "key": "surat_pengantar_pindah_datang",
      "title": "Surat Pengantar Pindah Datang",
      "html": suratPengantarPindahDatang(letter, image, account, vars),
      "variables": suratPengantarPindahDatangVariables
    },
    {
      "key": "surat_pengantar_pembuatan_kia",
      "title": "Surat Pengantar Pembuatan KIA",
      "html": suratPengantarPembuatanKia(letter, image, account, vars),
      "variables": suratPengantarPembuatanKiaVariables
    },
    {
      "key": "surat_keterangan_anak_yatim_piatu",
      "title": "Surat Keterangan Anak Yatim/Piatu",
      "html": suratKeteranganAnakYatimPiatu(letter, image, account, vars),
      "variables": suratKeteranganAnakYatimPiatuVariables
    },
    {
      "key": "surat_keterangan_kepemilikan_rumah",
      "title": "Surat Keterangan Kepemilikan Rumah",
      "html": suratKeteranganKepemilikanRumah(letter, image, account, vars),
      "variables": suratKeteranganKepemilikanRumahVariables
    },
    {
      "key": "surat_keterangan_terdampak_bencana",
      "title": "Surat Keterangan Terdampak Bencana",
      "html": suratKeteranganTerdampakBencana(letter, image, account, vars),
      "variables": suratKeteranganTerdampakBencanaVariables
    },
    {
      "key": "surat_permohonan_peminjaman_balai_desa",
      "title": "Surat Permohonan Peminjaman Balai Desa",
      "html": suratPermohonanPeminjamanBalaiDesa(letter, image, account, vars),
      "variables": suratPermohonanPeminjamanBalaiDesaVariables
    },
    {
      "key": "surat_pemberitahuan_kerja_bakti",
      "title": "Surat Pemberitahuan Kerja Bakti",
      "html": suratPemberitahuanKerjaBakti(letter, image, account, vars),
      "variables": suratPemberitahuanKerjaBaktiVariables
    },
    {
      "key": "surat_pemberitahuan_iuran_warga",
      "title": "Surat Pemberitahuan Iuran Warga",
      "html": suratPemberitahuanIuranWarga(letter, image, account, vars),
      "variables": suratPemberitahuanIuranWargaVariables
    },
    {
      "key": "surat_pengunduran_diri_ketua_rt",
      "title": "Surat Pengunduran Diri Ketua RT",
      "html": suratPengunduranDiriKetuaRt(letter, image, account, vars),
      "variables": suratPengunduranDiriKetuaRtVariables
    },
    {
      "key": "surat_permohonan_izin_pemakaman",
      "title": "Surat Permohonan Izin Pemakaman",
      "html": suratPermohonanIzinPemakaman(letter, image, account, vars),
      "variables": suratPermohonanIzinPemakamanVariables
    },
    {
      "key": "surat_penawaran_kerjasama_usaha",
      "title": "Surat Penawaran Kerjasama Usaha",
      "html": suratPenawaranKerjasamaUsaha(letter, image, account, vars),
      "variables": suratPenawaranKerjasamaUsahaVariables
    },
    {
      "key": "surat_penolakan_penawaran_bisnis",
      "title": "Surat Penolakan Penawaran",
      "html": suratPenolakanPenawaranBisnis(letter, image, account, vars),
      "variables": suratPenolakanPenawaranBisnisVariables
    },
    {
      "key": "surat_pemberitahuan_keterlambatan_pengiriman",
      "title": "Surat Pemberitahuan Keterlambatan Pengiriman",
      "html": suratPemberitahuanKeterlambatanPengiriman(
          letter, image, account, vars),
      "variables": suratPemberitahuanKeterlambatanPengirimanVariables
    },
    {
      "key": "surat_permohonan_penundaan_pembayaran_usaha",
      "title": "Surat Permohonan Penundaan Pembayaran",
      "html":
          suratPermohonanPenundaanPembayaranUsaha(letter, image, account, vars),
      "variables": suratPermohonanPenundaanPembayaranUsahaVariables
    },
    {
      "key": "surat_pemberitahuan_perubahan_rekening_usaha",
      "title": "Surat Pemberitahuan Perubahan Rekening",
      "html": suratPemberitahuanPerubahanRekeningUsaha(
          letter, image, account, vars),
      "variables": suratPemberitahuanPerubahanRekeningUsahaVariables
    },
    {
      "key": "surat_undangan_peluncuran_produk",
      "title": "Surat Undangan Peluncuran Produk",
      "html": suratUndanganPeluncuranProduk(letter, image, account, vars),
      "variables": suratUndanganPeluncuranProdukVariables
    },
    {
      "key": "surat_garansi_produk",
      "title": "Surat Garansi Produk",
      "html": suratGaransiProduk(letter, image, account, vars),
      "variables": suratGaransiProdukVariables
    },
    {
      "key": "surat_ucapan_terima_kasih_mitra_bisnis",
      "title": "Surat Ucapan Terima Kasih kepada Mitra Bisnis",
      "html": suratUcapanTerimaKasihMitraBisnis(letter, image, account, vars),
      "variables": suratUcapanTerimaKasihMitraBisnisVariables
    },
    {
      "key": "surat_permohonan_kerjasama_endorsement",
      "title": "Surat Permohonan Kerjasama Endorsement",
      "html": suratPermohonanKerjasamaEndorsement(letter, image, account, vars),
      "variables": suratPermohonanKerjasamaEndorsementVariables
    },
    {
      "key": "surat_jalan_pengiriman_barang",
      "title": "Surat Jalan Pengiriman Barang",
      "html": suratJalanPengirimanBarang(letter, image, account, vars),
      "variables": suratJalanPengirimanBarangVariables
    },
    {
      "key": "surat_permohonan_narasumber_kegiatan",
      "title": "Surat Permohonan Narasumber",
      "html": suratPermohonanNarasumberKegiatan(letter, image, account, vars),
      "variables": suratPermohonanNarasumberKegiatanVariables
    },
    {
      "key": "surat_permohonan_kerja_sama_kegiatan",
      "title": "Surat Permohonan Kerja Sama Kegiatan",
      "html": suratPermohonanKerjaSamaKegiatan(letter, image, account, vars),
      "variables": suratPermohonanKerjaSamaKegiatanVariables
    },
    {
      "key": "surat_pemberitahuan_berhalangan_hadir",
      "title": "Surat Pemberitahuan Berhalangan Hadir",
      "html": suratPemberitahuanBerhalanganHadir(letter, image, account, vars),
      "variables": suratPemberitahuanBerhalanganHadirVariables
    },
    {
      "key": "surat_pernyataan_kesediaan_menjadi_relawan",
      "title": "Surat Pernyataan Kesediaan Menjadi Relawan",
      "html":
          suratPernyataanKesediaanMenjadiRelawan(letter, image, account, vars),
      "variables": suratPernyataanKesediaanMenjadiRelawanVariables
    },
    {
      "key": "surat_permohonan_klarifikasi",
      "title": "Surat Permohonan Klarifikasi",
      "html": suratPermohonanKlarifikasi(letter, image, account, vars),
      "variables": suratPermohonanKlarifikasiVariables
    },
    {
      "key": "surat_pengajuan_keberatan_keputusan",
      "title": "Surat Pengajuan Keberatan",
      "html": suratPengajuanKeberatanKeputusan(letter, image, account, vars),
      "variables": suratPengajuanKeberatanKeputusanVariables
    },
    {
      "key": "surat_pencabutan_surat_kuasa",
      "title": "Surat Pencabutan Kuasa",
      "html": suratPencabutanSuratKuasa(letter, image, account, vars),
      "variables": suratPencabutanSuratKuasaVariables
    },
    {
      "key": "surat_penyampaian_laporan_pertanggungjawaban",
      "title": "Surat Penyampaian Laporan Pertanggungjawaban",
      "html": suratPenyampaianLaporanPertanggungjawaban(
          letter, image, account, vars),
      "variables": suratPenyampaianLaporanPertanggungjawabanVariables
    },
    {
      "key": "surat_mandat_perwakilan",
      "title": "Surat Mandat",
      "html": suratMandatPerwakilan(letter, image, account, vars),
      "variables": suratMandatPerwakilanVariables
    },
    {
      "key": "surat_permohonan_perbaikan_data",
      "title": "Surat Permohonan Perbaikan Data",
      "html": suratPermohonanPerbaikanData(letter, image, account, vars),
      "variables": suratPermohonanPerbaikanDataVariables
    },
    {
      "key": "surat_permohonan_penerbitan_akta_kelahiran",
      "title": "Surat Permohonan Penerbitan Akta Kelahiran",
      "html":
          suratPermohonanPenerbitanAktaKelahiran(letter, image, account, vars),
      "variables": suratPermohonanPenerbitanAktaKelahiranVariables
    },
    {
      "key": "surat_permohonan_perbaikan_data_ktp",
      "title": "Surat Permohonan Perbaikan Data KTP",
      "html": suratPermohonanPerbaikanDataKtp(letter, image, account, vars),
      "variables": suratPermohonanPerbaikanDataKtpVariables
    },
    {
      "key": "surat_kuasa_pengambilan_uang_pensiun",
      "title": "Surat Kuasa Pengambilan Uang Pensiun",
      "html": suratKuasaPengambilanUangPensiun(letter, image, account, vars),
      "variables": suratKuasaPengambilanUangPensiunVariables
    },
    {
      "key": "surat_pemberitahuan_berhenti_sewa_rumah",
      "title": "Surat Pemberitahuan Berhenti Sewa Rumah",
      "html": suratPemberitahuanBerhentiSewaRumah(letter, image, account, vars),
      "variables": suratPemberitahuanBerhentiSewaRumahVariables
    },
    {
      "key": "surat_taukil_wali_nikah",
      "title": "Surat Taukil Wali Nikah",
      "html": suratTaukilWaliNikah(letter, image, account, vars),
      "variables": suratTaukilWaliNikahVariables
    },
    {
      "key": "surat_perjanjian_pinjam_pakai_barang",
      "title": "Surat Perjanjian Pinjam Pakai Barang",
      "html": suratPerjanjianPinjamPakaiBarang(letter, image, account, vars),
      "variables": suratPerjanjianPinjamPakaiBarangVariables
    },
    {
      "key": "surat_pernyataan_penanggung_biaya_perjalanan",
      "title": "Surat Pernyataan Penanggung Biaya Perjalanan (Sponsor Visa)",
      "html": suratPernyataanPenanggungBiayaPerjalanan(
          letter, image, account, vars),
      "variables": suratPernyataanPenanggungBiayaPerjalananVariables
    },
    {
      "key": "surat_keberatan_gangguan_tetangga",
      "title": "Surat Keberatan atas Gangguan Tetangga",
      "html": suratKeberatanGangguanTetangga(letter, image, account, vars),
      "variables": suratKeberatanGangguanTetanggaVariables
    },
    {
      "key": "surat_kuasa_ahli_waris",
      "title": "Surat Kuasa Ahli Waris",
      "html": suratKuasaAhliWaris(letter, image, account, vars),
      "variables": suratKuasaAhliWarisVariables
    },
    {
      "key": "surat_pernyataan_kesediaan_menjadi_wali_anak",
      "title": "Surat Pernyataan Kesediaan Menjadi Wali Anak",
      "html":
          suratPernyataanKesediaanMenjadiWaliAnak(letter, image, account, vars),
      "variables": suratPernyataanKesediaanMenjadiWaliAnakVariables
    },
    {
      "key": "surat_permohonan_pembukaan_rekening",
      "title": "Surat Permohonan Pembukaan Rekening Bank",
      "html": suratPermohonanPembukaanRekening(letter, image, account, vars),
      "variables": suratPermohonanPembukaanRekeningVariables
    },
    {
      "key": "surat_permohonan_rekening_koran",
      "title": "Surat Permohonan Rekening Koran",
      "html": suratPermohonanRekeningKoran(letter, image, account, vars),
      "variables": suratPermohonanRekeningKoranVariables
    },
    {
      "key": "surat_permohonan_klaim_asuransi_kendaraan",
      "title": "Surat Permohonan Klaim Asuransi Kendaraan",
      "html":
          suratPermohonanKlaimAsuransiKendaraan(letter, image, account, vars),
      "variables": suratPermohonanKlaimAsuransiKendaraanVariables
    },
    {
      "key": "surat_permohonan_pencairan_jht",
      "title": "Surat Permohonan Pencairan Jaminan Hari Tua (JHT)",
      "html": suratPermohonanPencairanJht(letter, image, account, vars),
      "variables": suratPermohonanPencairanJhtVariables
    },
    {
      "key": "surat_sanggahan_transaksi",
      "title": "Surat Sanggahan Transaksi",
      "html": suratSanggahanTransaksi(letter, image, account, vars),
      "variables": suratSanggahanTransaksiVariables
    },
    {
      "key": "surat_permohonan_perbaikan_data_slik",
      "title": "Surat Permohonan Perbaikan Data SLIK OJK",
      "html": suratPermohonanPerbaikanDataSlik(letter, image, account, vars),
      "variables": suratPermohonanPerbaikanDataSlikVariables
    },
    {
      "key": "surat_perjanjian_jual_beli_cicilan",
      "title": "Surat Perjanjian Jual Beli Secara Cicilan",
      "html": suratPerjanjianJualBeliCicilan(letter, image, account, vars),
      "variables": suratPerjanjianJualBeliCicilanVariables
    },
    {
      "key": "surat_pernyataan_tidak_memiliki_pinjaman",
      "title": "Surat Pernyataan Tidak Memiliki Pinjaman",
      "html":
          suratPernyataanTidakMemilikiPinjaman(letter, image, account, vars),
      "variables": suratPernyataanTidakMemilikiPinjamanVariables
    },
    {
      "key": "surat_permohonan_pengaktifan_rekening",
      "title": "Surat Permohonan Pengaktifan Kembali Rekening",
      "html": suratPermohonanPengaktifanRekening(letter, image, account, vars),
      "variables": suratPermohonanPengaktifanRekeningVariables
    },
    {
      "key": "surat_permohonan_pengurangan_pbb",
      "title": "Surat Permohonan Pengurangan PBB",
      "html": suratPermohonanPenguranganPbb(letter, image, account, vars),
      "variables": suratPermohonanPenguranganPbbVariables
    },
    {
      "key": "surat_permohonan_reaktivasi_bpjs_kesehatan",
      "title": "Surat Permohonan Reaktivasi BPJS Kesehatan",
      "html":
          suratPermohonanReaktivasiBpjsKesehatan(letter, image, account, vars),
      "variables": suratPermohonanReaktivasiBpjsKesehatanVariables
    },
    {
      "key": "surat_kuasa_pengurusan_bpjs_kesehatan",
      "title": "Surat Kuasa Pengurusan BPJS Kesehatan",
      "html": suratKuasaPengurusanBpjsKesehatan(letter, image, account, vars),
      "variables": suratKuasaPengurusanBpjsKesehatanVariables
    },
    {
      "key": "surat_pernyataan_bebas_penyakit_menular",
      "title": "Surat Pernyataan Bebas Penyakit Menular",
      "html": suratPernyataanBebasPenyakitMenular(letter, image, account, vars),
      "variables": suratPernyataanBebasPenyakitMenularVariables
    },
    {
      "key": "surat_permohonan_medical_check_up",
      "title": "Surat Permohonan Medical Check Up",
      "html": suratPermohonanMedicalCheckUp(letter, image, account, vars),
      "variables": suratPermohonanMedicalCheckUpVariables
    },
    {
      "key": "surat_permohonan_penyuluhan_kesehatan",
      "title": "Surat Permohonan Penyuluhan Kesehatan",
      "html": suratPermohonanPenyuluhanKesehatan(letter, image, account, vars),
      "variables": suratPermohonanPenyuluhanKesehatanVariables
    },
    {
      "key": "surat_permohonan_peminjaman_ambulans",
      "title": "Surat Permohonan Peminjaman Ambulans",
      "html": suratPermohonanPeminjamanAmbulans(letter, image, account, vars),
      "variables": suratPermohonanPeminjamanAmbulansVariables
    },
    {
      "key": "surat_permohonan_rehabilitasi_narkoba",
      "title": "Surat Permohonan Rehabilitasi Narkoba",
      "html": suratPermohonanRehabilitasiNarkoba(letter, image, account, vars),
      "variables": suratPermohonanRehabilitasiNarkobaVariables
    },
    {
      "key": "surat_pengaduan_pelayanan_kesehatan",
      "title": "Surat Pengaduan Pelayanan Kesehatan",
      "html": suratPengaduanPelayananKesehatan(letter, image, account, vars),
      "variables": suratPengaduanPelayananKesehatanVariables
    },
    {
      "key": "surat_permohonan_penjadwalan_ulang_operasi",
      "title": "Surat Permohonan Penjadwalan Ulang Operasi",
      "html":
          suratPermohonanPenjadwalanUlangOperasi(letter, image, account, vars),
      "variables": suratPermohonanPenjadwalanUlangOperasiVariables
    },
    {
      "key": "surat_izin_mendampingi_keluarga_rawat_inap",
      "title": "Surat Izin Mendampingi Keluarga Rawat Inap",
      "html":
          suratIzinMendampingiKeluargaRawatInap(letter, image, account, vars),
      "variables": suratIzinMendampingiKeluargaRawatInapVariables
    },
  ];
}
