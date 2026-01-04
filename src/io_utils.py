import pandas as pd 
from sqlalchemy import create_engine 
from urllib.parse import quote_plus


def conect_to_database(user  = "SA",password = "Jontas46",server = "localhost:1433",database = "AdventureWorks2025",driver = quote_plus("ODBC Driver 18 for SQL Server")):
    concetion_string = (
        f"mssql+pyodbc://{user}:{password}@{server}/{database}"
        f"?driver={driver}&Encrypt=yes&TrustServerCertificate=yes"
    )
    engine = create_engine(concetion_string)

    try:
        with engine.connect():
            #print("Anslutning till SQL Server lyckades")
            return engine.connect()
    except Exception as e:
        print("Kunde inte ansluta", e)



def read_display_sql_file(path: str) -> pd.DataFrame: 
    
    start_nr = 0
    end_nr = 0
    with open(path,"r", encoding= "utf-8") as file:
        SQL_txt = file.read()

        if "USE " in SQL_txt.upper():

            for nr in range(len(SQL_txt))[:100]:
                
                if SQL_txt[nr].upper() == "E":
                    start_nr = nr
                    
                    for nr in range(len(SQL_txt)):
                        
                        if SQL_txt[nr+2+start_nr] == " " or SQL_txt[nr+2+start_nr] == "\n":
                            end_nr = nr+2+start_nr #removes the "use" and database name
                            break
                    break
            df = Query(SQL_txt[end_nr:])
            return df
           


def Query(sql:str,Database_con = conect_to_database()) -> pd.DataFrame:
    return pd.read_sql(sql,Database_con)
