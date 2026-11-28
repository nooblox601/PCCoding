# PCCoding

**PCCoding** é um assistente de inteligência artificial local desenvolvido para ajudar com programação, criação de códigos e conversas diretamente no seu computador.

O projeto utiliza o [Ollama](https://ollama.com/) para executar modelos de IA localmente, sem depender de serviços pagos de inteligência artificial.

## Recursos

- 💬 **Chat com IA:** converse com o modelo local.
- 💻 **Programação:** obtenha ajuda para criar e entender códigos.
- ⚙️ **Assistente de comandos:** auxílio com comandos do sistema.
- 🎨 **Geração de imagens:** integração planejada com Stable Diffusion.
- 🌐 **Interface Web:** interface moderna inspirada em assistentes de IA.
- 🔒 **Execução local:** utiliza o Ollama instalado no computador.

## Requisitos

- Windows 10 ou superior.
- [Ollama](https://ollama.com/).
- Python (para executar o servidor da interface web).
- Modelo de IA compatível com Ollama.

## Instalação

### 1. Instale o Ollama

Baixe e instale:

https://ollama.com/download

### 2. Baixe o modelo

Abra o terminal e execute:

```bash
ollama pull qwen3.5:4b
```

### 3. Inicie o Ollama

Certifique-se de que o Ollama esteja funcionando no computador.

## Executando a versão Web

Abra o terminal na pasta do projeto e execute:

```bash
python -m http.server 8000
```

Depois, acesse:

```text
http://localhost:8000
```

## Estrutura do projeto

```text
PCCoding/
├── index.html
├── style.css
├── app.js
└── README.md
```

## Tecnologias

- HTML5
- CSS3
- JavaScript
- Ollama
- Python

## Objetivo

O objetivo do PCCoding é oferecer uma alternativa gratuita e local para auxiliar desenvolvedores, estudantes e entusiastas de programação.

## Desenvolvido por

**Nooblox Studios**

---

*PCCoding — Your local AI coding assistant.*
