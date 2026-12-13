import mysql.connector


def baglan():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Yanlisnmr13/",
        database="duygu_analizi"
    )
