# 🌓 Windows Theme Toggler (Alternador de Tema)

Um script automatizado em PowerShell que alterna instantaneamente o Windows 10/11 e seus aplicativos entre os temas **Claro** e **Escuro** com apenas um clique. 

O projeto inclui instruções para compilar o script em um aplicativo executável (`.exe`) nativo, permitindo fixá-lo na Barra de Tarefas sem exibir janelas pretas do console (prompt de comando).

## 🚀 Funcionalidades

- 🔄 Alternância inteligente: detecta o tema atual e aplica o oposto automaticamente.
- 💻 Altera o tema tanto do Sistema Operacional (Windows) quanto dos Aplicativos.
- 🪟 Atualização instantânea da interface (reinicia o Explorer em segundo plano).
- 📦 Conversão simples para `.exe` sem janelas de console piscando na tela (`-NoConsole`).

## 🛠️ Como Funciona o Script (`alterar-tema.ps1`)

O script faz a leitura e modificação direta das chaves de registro do Windows responsáveis pela personalização visual:

```powershell
$RegPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
$current = Get-ItemProperty -Path $RegPath -Name "AppsUseLightTheme"
$newValue = if ($current.AppsUseLightTheme -eq 1) { 0 } else { 1 }

# Aplica o novo tema para Apps e Sistema
Set-ItemProperty -Path $RegPath -Name "AppsUseLightTheme" -Value $newValue
Set-ItemProperty -Path $RegPath -Name "SystemUsesLightTheme" -Value $newValue

# Reinicia o Explorer para aplicar a mudança visual imediatamente
Stop-Process -Name "explorer" -Force
```

---

## 📦 Como Compilar em um Aplicativo `.exe`

Para transformar o script em um executável real e embutir um ícone customizado, utilize o módulo `PS2EXE` do PowerShell.

### 1. Pré-requisitos
Abra o PowerShell como **Administrador** e instale o compilador oficial:
```powershell
Install-Module -Name PS2EXE -Force
```

### 2. Preparação dos Arquivos
Certifique-se de ter os seguintes arquivos na mesma pasta (ex: pasta `Downloads`):
- O script `alterar-tema.ps1`
- Um arquivo de imagem no formato de ícone real **`.ico`** (ex: `meu-icone.ico`)

### 3. Executando a Compilação
Navegue até a pasta dos arquivos e execute o comando abaixo para gerar o aplicativo invisível:

```powershell
Invoke-ps2exe -InputFile .\alterar-tema.ps1 -OutputFile .\AlternarTema.exe -IconFile .\meu-icone.ico -NoConsole -verbose
```

* **`-NoConsole`**: Garante que o aplicativo rode em segundo plano de forma limpa.
* **`-IconFile`**: Incorpora o ícone permanentemente no arquivo executável.

---

## 📌 Como Usar

1. Após a compilação, o arquivo `AlternarTema.exe` será gerado.
2. Clique com o botão direito sobre ele e selecione **Fixar na Barra de Tarefas**.
3. Pronto! Basta clicar no ícone fixado para alternar o tema do seu computador a qualquer momento.

## 📝 Licença

Este projeto está sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para obter mais detalhes.
