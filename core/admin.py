from django.contrib import admin

from .models import Profile


@admin.register(Profile)
class ProfileAdmin(admin.ModelAdmin):
    list_display = ("full_name", "phone_number", "gender", "city", "created_at")
    search_fields = ("full_name", "phone_number", "city")
    list_filter = ("gender", "city")
