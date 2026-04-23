from django.http import JsonResponse
from .models import TestModel

def index(request):
    # Исправлено: преобразуем QuerySet в список словарей
    data = list(TestModel.objects.values())
    return JsonResponse({'data': data})