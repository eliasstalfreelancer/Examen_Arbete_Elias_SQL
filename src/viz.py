import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

def bar(df: pd.DataFrame, title:str, index:str = "Name"):
    df.set_index(index).plot(kind="bar")
    plt.title(title)
    plt.xlabel(df)
    plt.grid(axis="y")
    plt.show()

def barh(df: pd.DataFrame, title:str, index:str = "Name"):
    df.set_index(index).plot(kind="barh")
    plt.title(title)
    plt.ylabel(df)
    plt.grid(axis="x")
    plt.show()

def line_plot(df: pd.DataFrame, 
              title: str,
              x_label:str,
              y_label:str,
              start_period:str = "2024-01",
              end_period:str = "2025-01" ):
    
    df["date"] = pd.to_datetime(
    df["years"].astype(str) + "-" + df["monthdate"].astype(str) + "-01"
    )
    if start_period:
        df = df[df["date"] >= pd.to_datetime(start_period)]
    if end_period:
        df = df[df["date"] <= pd.to_datetime(end_period)]

    df = df.sort_values("date")
    df = df.set_index("date")[start_period:end_period]
    df["monthlysales_nr"].plot(kind="line")
    plt.xlabel(x_label)
    plt.ylabel(y_label)
    plt.grid(True)
    plt.title(title)
    plt.show()

def twobar(df: pd.DataFrame, title):
    
    df.set_index("years")["sales_per_year"].plot(kind="bar")
   
    plt.title(title)
    plt.xlabel(df["sales_per_year"])
    plt.grid(axis="y")
    plt.show()
    df.set_index("years")["OrdersPerYear"].plot(kind="bar")
   
    plt.title(title)
    plt.xlabel(df["OrdersPerYear"])
    plt.grid(axis="y")
    plt.show()




def grouped_bar_chart3(
    df: pd.DataFrame,
    x_colum: str,
    y1_colum: str,
    y2_colum: str,
    y3_colum: str,
    title: str,
    y1_colum_label: str,
    y2_colum_label: str,
    y3_colum_label: str,
    legend_y1: str,
    legend_y2: str,
    legend_y3: str,
    y_label: str,
    width: float = 0.35,
    figsize: tuple = (15, 5)):
    x_labels = df[x_colum].astype(str)
   
    x = np.arange(len(x_labels))

    y1 = df[y1_colum_label]
    y2 = df[y2_colum_label]
    y3 = df[y3_colum_label]

    fig, ax = plt.subplots(figsize=figsize)
   

    ax.bar(x - width, y1, width, label=legend_y1)
    ax.bar(x,         y2, width, label=legend_y2)
    ax.bar(x + width, y3, width, label=legend_y3)

    ax.set_xlabel(x_colum)
    ax.set_ylabel(y_label)
    ax.set_title(title)

    ax.set_xticks(x)
    ax.set_xticklabels(x_labels)

    ax.grid(axis="y")
    ax.legend()

    plt.tight_layout()
    plt.show()

def grouped_bar_chart(
    df: pd.DataFrame,
    x_colum: str,
    y1_colum: str,
    y2_colum: str,
    title: str,
    y1_colum_label: str,
    y2_colum_label: str,
    legend_y1: str,
    legend_y2: str,
    width: float = .35,
    figsize: tuple = (15, 5)):
    x_labels = df[x_colum].astype(str)
    x = np.arange(len(x_labels))

    y1 = df[y1_colum]
    y2 = df[y2_colum]

    fig, ax1 = plt.subplots(figsize=figsize)
    ax2 = ax1.twinx()

    ax1.bar(x - width / 2, y1, width, label=legend_y1)
    ax2.bar(x + width / 2, y2, width, label=legend_y2, color="orange")

    ax1.set_xlabel(x_colum)
    ax1.set_ylabel(y1_colum_label)
    ax2.set_ylabel(y2_colum_label)

    ax1.set_xticks(x)
    ax1.set_xticklabels(x_labels)

    fig.suptitle(title)

    ax1.grid(axis="y")

    ax1.legend(loc="upper left")
    ax2.legend(loc="upper right")

    plt.tight_layout()
    plt.show()

