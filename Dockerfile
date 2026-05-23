FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install --no-cache-dir requests

COPY . .

RUN python -c "
import requests, os
os.makedirs('models', exist_ok=True)
base = 'https://media.githubusercontent.com/media/RandomAhh0609/sensante/main/models/'
files = ['model.pkl', 'encoder_sexe.pkl', 'encoder_region.pkl', 'feature_cols.pkl']
for f in files:
    r = requests.get(base + f)
    open('models/' + f, 'wb').write(r.content)
    print('Downloaded ' + f + ' : ' + str(len(r.content)) + ' bytes')
"

EXPOSE 8000

CMD ["uvicorn", "api.main:app", "--host", "0.0.0.0", "--port", "8000"]