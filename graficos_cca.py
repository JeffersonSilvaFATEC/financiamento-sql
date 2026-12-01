# =========== Gráficos ==========

#Gráfico de barras de valor de financiamento por programa

import pandas as pd
from sqlalchemy import create_engine
import matplotlib.pyplot as plt

engine = create_engine("mysql+pymysql://root:@localhost/CCA")     # Replace with your database connection string


df = pd.read_sql("SELECT * FROM clientes", engine)
df["pedido_vistoria"] = pd.to_datetime(df["pedido_vistoria"])
df["retorno_vistoria"] = pd.to_datetime(df["retorno_vistoria"])
df["prazo_vistoria"] = (df["retorno_vistoria"] - df["pedido_vistoria"]).dt.days



grafico1 = df.groupby("programa")["valor_financiamento"].mean()
fig, ax = plt.subplots()
grafico1.sort_values(ascending=False).plot(kind="bar", ax=ax)
ax.set_title("SBPE concentra mais da metade dos financiamentos")
ax.set_xlabel("Programa")
ax.set_ylabel("Valor Financiado")
plt.xticks(rotation=0)
ax.bar_label(ax.containers[0], fmt="{:,.0f}")
ax.ticklabel_format(style="plain", axis="y")
plt.savefig("financiamento_por_programa.png", dpi=150, bbox_inches="tight")
plt.show()


# ========= Prazo médio de vistoria por credenciado =========

grafico2 = df.groupby("credenciado_vistoria")["prazo_vistoria"].mean().dropna()
fig, ax = plt.subplots()
grafico2.sort_values(ascending=True).plot(kind="barh", ax=ax)
ax.set_title("Prazo médio de vistoria por credenciado")
ax.set_xlabel("Prazo médio (dias)")
ax.set_ylabel("Credenciado")
plt.xticks(rotation=0)
ax.bar_label(ax.containers[0], fmt="{:,.1f}")
ax.ticklabel_format(style="plain", axis="x")
plt.savefig("prazo_vistoria_por_credenciado.png", dpi=150, bbox_inches="tight")
plt.show()
