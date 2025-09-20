from django.shortcuts import render, redirect
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from .forms import SignUpForm

@login_required
def home(request):
    # Página inicial (exige login)
    return render(request, 'home.html')

def register(request):
    # Cadastro de usuário
    if request.method == 'POST':
        form = SignUpForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Cadastro realizado! Faça login.')
            return redirect('login')
        else:
            messages.error(request, 'Verifique os campos.')
    else:
        form = SignUpForm()
    return render(request, 'register.html', {'form': form})