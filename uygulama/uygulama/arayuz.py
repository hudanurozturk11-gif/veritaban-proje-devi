import tkinter as tk
from tkinter import ttk
from baglanti import baglan


def yorumlari_getir():
    baglanti = baglan()
    imlec = baglanti.cursor()
    imlec.execute(
        "SELECT yorum_id, platform_adi, kullanici_adi, konu_adi, metin, skor, duygu "
        "FROM v_yorum_detay ORDER BY yorum_tarihi DESC"
    )
    satirlar = imlec.fetchall()
    imlec.close()
    baglanti.close()
    return satirlar


def listeyi_yenile():
    # önce tablodaki eski satırları temizle
    for eski in tablo.get_children():
        tablo.delete(eski)
    # sonra veritabanından güncel satırları ekle
    for satir in yorumlari_getir():
        # NULL gelen değerleri ekranda '-' olarak göster
        gosterilecek = ["-" if deger is None else deger for deger in satir]
        tablo.insert("", "end", values=gosterilecek)


pencere = tk.Tk()
pencere.title("Sosyal Medya Duygu Analizi")
pencere.geometry("1000x450")

sutunlar = ("ID", "Platform", "Yazar", "Konu", "Yorum", "Skor", "Duygu")
tablo = ttk.Treeview(pencere, columns=sutunlar, show="headings")
genislikler = (40, 90, 100, 160, 380, 60, 80)
for sutun, genislik in zip(sutunlar, genislikler):
    tablo.heading(sutun, text=sutun)
    tablo.column(sutun, width=genislik)
tablo.pack(fill="both", expand=True, padx=10, pady=10)

ttk.Button(pencere, text="Listeyi Yenile", command=listeyi_yenile).pack(pady=(0, 10))

listeyi_yenile()
pencere.mainloop()