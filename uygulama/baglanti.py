import mysql.connector


def baglan():
    return mysql.connector.connect(
        host="localhost",
        user="oya",
        password="sifre123",
        database="duygu_analizi"
    )