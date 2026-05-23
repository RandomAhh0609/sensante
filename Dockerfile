FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install --no-cache-dir requests

COPY . .

RUN python -c "import requests, os; os.makedirs('models', exist_ok=True); [open('models/'+f,'wb').write(requests.get('https://raw.githubusercontent.com/RandomAhh0609/sensante/main/models/'+f).content) for f in ['model.pkl','encoder_sexe.pkl','encoder_region.pkl','feature_cols.pkl']]"

EXPOSE 8000

CMD ["uvicorn", "api.main:app", "--host", "0.0.0.0", "--port", "8000"]