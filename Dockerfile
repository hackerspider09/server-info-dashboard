FROM python:3.12-alpine

WORKDIR /app

COPY src/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY src/ .

EXPOSE 5000

CMD [ "gunicorn", "-w 2", "-b 0.0.0.0:5000", "app:app" ]