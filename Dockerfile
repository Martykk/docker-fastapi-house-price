#基礎環境層 (Base Layer)
#指令： FROM <映像檔名稱>:<標籤>
FROM python:3.11-slim

#工作空間配置 (Workspace Setup)
#指令： WORKDIR
WORKDIR /app

#依賴安裝層 (Dependency Layer)
#指令： COPY <來源路徑> <目標路徑>
COPY requirements.txt .

#指令： RUN <指令>
RUN pip install --no-cache-dir -r requirements.txt

#程式碼層 (Code Layer)
COPY . .

# 告知 Docker 容器內部服務監聽的埠號
EXPOSE 8000

# 啟動 API 伺服器
CMD ["python", "app.py"]
