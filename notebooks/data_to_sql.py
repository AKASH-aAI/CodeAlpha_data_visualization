import pandas as pd 
from sqlalchemy import create_engine

engine = create_engine(
    "mysql+pymysql://root:akash99110@localhost/ecommerce"
)

df = pd.read_csv(r'C:\Users\wardo\Downloads\analyst projects\code alpha projects\project-2 VISUALIZATION\data\Amazon.csv')

df.to_sql(
    name='amazonsales',
    con=engine,
    if_exists='append',
    index=False
)

print('data sended succesfully')  