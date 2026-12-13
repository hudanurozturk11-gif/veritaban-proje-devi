from baglanti import baglan

baglanti = baglan()
imlec = baglanti.cursor()

imlec.execute("SELECT yorum_id, kullanici_adi, metin, duygu FROM v_yorum_detay")
for satir in imlec.fetchall():
    print(satir)

imlec.close()
baglanti.close()