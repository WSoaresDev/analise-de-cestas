"""
============================================================
 MARKET BASKET ANALYSIS — Script Principal
 Algoritmo: Apriori (mlxtend)
 Banco:     MySQL via mysql-connector-python
 Credenciais lidas do arquivo .env (python-dotenv)
============================================================
"""

import warnings
warnings.filterwarnings("ignore")

import os
import sys

REQUIRED = {
    "dotenv":      "python-dotenv",
    "pandas":      "pandas",
    "matplotlib":  "matplotlib",
    "seaborn":     "seaborn",
    "mysql.connector": "mysql-connector-python",
    "mlxtend":     "mlxtend",
}

missing = []
for module, pkg in REQUIRED.items():
    try:
        __import__(module)
    except ImportError:
        missing.append(pkg)

if missing:
    print("\n❌  Dependências ausentes. Execute no terminal:\n")
    print(f"    pip install {' '.join(missing)}\n")
    print("Ou instale tudo de uma vez:")
    print("    pip install -r requirements.txt\n")
    sys.exit(1)

import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.ticker as mticker
import seaborn as sns
import mysql.connector
from dotenv import load_dotenv
from mlxtend.frequent_patterns import apriori, association_rules
from mlxtend.preprocessing import TransactionEncoder

load_dotenv()  # lê o arquivo .env na mesma pasta (ou pasta pai)

DB_CONFIG = {
    "host":     os.getenv("DB_HOST",     "localhost"),
    "port":     int(os.getenv("DB_PORT", "3306")),
    "user":     os.getenv("DB_USER",     "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME",     "market_basket"),
}

MIN_SUPPORT    = 0.15   # itemset deve aparecer em ≥ 15% das cestas
MIN_CONFIDENCE = 0.50   # P(B|A) ≥ 50%
MIN_LIFT       = 1.0    # lift > 1 → associação positiva
MAX_LEN        = 3      # conjuntos de até 3 itens

def extrair_transacoes(config: dict) -> pd.DataFrame:
    """
    Conecta ao MySQL e retorna um DataFrame com
    duas colunas: id_venda | nome_produto
    """
    query = """
        SELECT
            iv.id_venda,
            p.nome_produto
        FROM itens_venda iv
        JOIN produtos p ON p.id_produto = iv.id_produto
        ORDER BY iv.id_venda, p.nome_produto;
    """
    try:
        conn = mysql.connector.connect(**config)
        df   = pd.read_sql(query, conn)
        conn.close()
    except mysql.connector.Error as err:
        print(f"\n❌  Erro ao conectar ao MySQL: {err}")
        print("    Verifique as credenciais no arquivo .env\n")
        sys.exit(1)

    print(f"[OK] {len(df)} linhas extraídas | "
          f"{df['id_venda'].nunique()} transações únicas")
    return df

def preprocessar(df: pd.DataFrame) -> pd.DataFrame:
    """
    Transforma o DataFrame long em uma matriz booleana
    onde linhas = transações e colunas = produtos.
    """
    cestas = df.groupby("id_venda")["nome_produto"].apply(list).tolist()

    te = TransactionEncoder()
    te_array = te.fit_transform(cestas)
    df_enc   = pd.DataFrame(te_array, columns=te.columns_)

    print(f"[OK] Matriz One-Hot: {df_enc.shape[0]} linhas × {df_enc.shape[1]} colunas")
    return df_enc

def rodar_apriori(df_enc: pd.DataFrame):
    """Retorna (frequent_itemsets, rules) ordenados por lift."""

    frequent_itemsets = apriori(
        df_enc,
        min_support  = MIN_SUPPORT,
        use_colnames = True,
        max_len      = MAX_LEN,
    )
    frequent_itemsets["n_itens"] = frequent_itemsets["itemsets"].apply(len)

    if frequent_itemsets.empty:
        print("⚠️  Nenhum itemset frequente encontrado.")
        print("   Tente reduzir MIN_SUPPORT para 0.10 ou 0.05")
        sys.exit(0)

    rules = association_rules(
        frequent_itemsets,
        metric        = "confidence",
        min_threshold = MIN_CONFIDENCE,
    )
    rules = rules[rules["lift"] >= MIN_LIFT].copy()
    rules.sort_values("lift", ascending=False, inplace=True)
    rules.reset_index(drop=True, inplace=True)

    rules["antecedentes"] = rules["antecedents"].apply(lambda x: ", ".join(sorted(x)))
    rules["consequentes"] = rules["consequents"].apply(lambda x: ", ".join(sorted(x)))

    print(f"[OK] Itemsets frequentes encontrados : {len(frequent_itemsets)}")
    print(f"[OK] Regras geradas                  : {len(rules)}")
    return frequent_itemsets, rules


def plotar_resultados(frequent_itemsets: pd.DataFrame, rules: pd.DataFrame) -> None:

    sns.set_theme(style="whitegrid", palette="muted")
    fig, axes = plt.subplots(1, 3, figsize=(18, 6))
    fig.suptitle("Market Basket Analysis — Resultados do Apriori",
                 fontsize=15, fontweight="bold", y=1.02)

    top_sets = (
        frequent_itemsets
        .sort_values("support", ascending=False)
        .head(15)
        .copy()
    )
    top_sets["label"] = top_sets["itemsets"].apply(
        lambda x: "\n+ ".join(sorted(x))
    )
    axes[0].barh(top_sets["label"][::-1], top_sets["support"][::-1],
                 color=sns.color_palette("Blues_d", len(top_sets)))
    axes[0].set_title("Top 15 Itemsets por Suporte", fontweight="bold")
    axes[0].set_xlabel("Suporte")
    axes[0].xaxis.set_major_formatter(mticker.PercentFormatter(xmax=1))

    if len(rules) > 0:
        sc = axes[1].scatter(
            rules["support"],
            rules["confidence"],
            c=rules["lift"],
            cmap="YlOrRd",
            s=80,
            alpha=0.8,
            edgecolors="grey",
            linewidths=0.4,
        )
        plt.colorbar(sc, ax=axes[1], label="Lift")
        axes[1].set_title("Suporte × Confiança (cor = Lift)", fontweight="bold")
        axes[1].set_xlabel("Suporte")
        axes[1].set_ylabel("Confiança")
        axes[1].xaxis.set_major_formatter(mticker.PercentFormatter(xmax=1))
        axes[1].yaxis.set_major_formatter(mticker.PercentFormatter(xmax=1))
    else:
        axes[1].text(0.5, 0.5, "Sem regras suficientes",
                     ha="center", va="center", transform=axes[1].transAxes)

    if len(rules) > 0:
        top_rules = rules.head(10).copy()
        top_rules["regra"] = top_rules["antecedentes"] + "\n→ " + top_rules["consequentes"]
        axes[2].barh(top_rules["regra"][::-1], top_rules["lift"][::-1],
                     color=sns.color_palette("Oranges_d", len(top_rules)))
        axes[2].set_title("Top 10 Regras por Lift", fontweight="bold")
        axes[2].set_xlabel("Lift")
        axes[2].axvline(1, color="red", linestyle="--", linewidth=1, label="Lift = 1")
        axes[2].legend(fontsize=8)
    else:
        axes[2].text(0.5, 0.5, "Sem regras para exibir",
                     ha="center", va="center", transform=axes[2].transAxes)

    plt.tight_layout()
    plt.savefig("resultados_apriori.png", dpi=150, bbox_inches="tight")
    print("[OK] Gráfico salvo como 'resultados_apriori.png'")
    plt.show()

def exibir_relatorio(rules: pd.DataFrame) -> None:
    cols_exibir = [
        "antecedentes", "consequentes",
        "support", "confidence", "lift", "leverage", "conviction"
    ]
    df_rel = rules[cols_exibir].copy()
    df_rel.columns = [
        "SE (antecedente)", "ENTÃO (consequente)",
        "Suporte", "Confiança", "Lift", "Leverage", "Conviction"
    ]
    for col in ["Suporte", "Confiança"]:
        df_rel[col] = df_rel[col].map("{:.1%}".format)
    for col in ["Lift", "Leverage", "Conviction"]:
        df_rel[col] = df_rel[col].map("{:.4f}".format)

    print("\n" + "=" * 80)
    print("  TOP REGRAS DE ASSOCIAÇÃO (ordenadas por Lift ↓)")
    print("=" * 80)
    print(df_rel.to_string(index=True))
    print("=" * 80)

def main() -> None:
    print("\n🛒  Iniciando Market Basket Analysis...\n")

    df_raw             = extrair_transacoes(DB_CONFIG)
    df_enc             = preprocessar(df_raw)
    frequent_itemsets, rules = rodar_apriori(df_enc)

    exibir_relatorio(rules)
    plotar_resultados(frequent_itemsets, rules)

    print("\n✅  Análise concluída com sucesso!\n")


if __name__ == "__main__":
    main()
