FROM python:3.11-slim

WORKDIR /app

# Устанавливаем зависимости
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем код
COPY ./app /app/

# Создаем папку для статики
RUN mkdir -p /app/static


EXPOSE 8000

# Не запускаем gunicorn сразу, используем manage.py runserver для простоты
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]