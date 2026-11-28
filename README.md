# PCCoding

**PCCoding** é um assistente de inteligência artificial local desenvolvido para ajudar com programação, criação de códigos, comandos e conversas utilizando modelos de IA através do Ollama.

O projeto possui duas interfaces: uma versão para terminal Windows (`.BAT`) e uma versão Web.

## Versões

### 1. PCCoding BAT

<badge color="success">Windows</badge>

Versão executada diretamente pelo terminal do Windows.

**Recursos:**
- Chat com inteligência artificial.
- Code Creator para criação de códigos.
- Command Assistant para auxiliar com comandos.
- Image Generator com integração ao Stable Diffusion.
- Configurações personalizáveis.
- Confirmação antes de executar comandos.

**Como executar:**

1. Instale o [Ollama](https://ollama.com/).
2. Baixe o modelo:

```bat
ollama pull qwen3.5:4b
```

3. Extraia os arquivos do PCCoding.
4. Execute `PCCoding.bat`.

### 2. PCCoding Web

<badge color="info">Web</badge>

Versão com interface gráfica moderna, desenvolvida em HTML, CSS e JavaScript.

**Recursos:**
- Interface inspirada em assistentes modernos de IA.
- Chat integrado ao Ollama.
- Seleção de modelo.
- Histórico de conversas armazenado localmente.
- Layout responsivo.
- Menu de ferramentas.

**Como executar:**

Na pasta da versão Web, execute:

```bash
python -m http.server 8000
```

Abra o navegador e acesse:

```text
http://localhost:8000
```

## Requisitos

| Requisito | Utilização |
|---|---|
| Windows 10 ou superior | Versão BAT |
| Ollama | Inteligência artificial |
| Python | Servidor da versão Web |
| Navegador moderno | Interface Web |
| Stable Diffusion | Geração de imagens na versão BAT |

## Modelo padrão

O modelo configurado inicialmente é:

```text
qwen3.5:4b
```

Para instalá-lo:

```bash
ollama pull qwen3.5:4b
```

## Estrutura dos projetos

**Versão BAT:**

```text
PCCoding/
├── PCCoding.bat
├── PCCoding.ps1
├── settings.ps1
├── README.txt
├── workspace
