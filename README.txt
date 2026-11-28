PCCoding 1.0.1 - Bug-fix release
=================================
1. Extract the entire ZIP into a folder.
2. Run PCCoding.bat.
3. Ensure Ollama is running and the model is installed:
   ollama pull qwen3.5:4b

This release shows a thinking message during model generation, handles API errors,
uses a longer timeout, and returns to the menu after operations.

Menus:
1 Chat
2 Code Creator: writes generated source to workspace
3 Command Assistant: requires typing YES before running the suggested CMD command
4 Image Generator: requires AUTOMATIC1111 Stable Diffusion WebUI started with --api
5 Settings

If a request still takes a long time, test Ollama separately:
ollama run qwen3.5:4b
Then enter: Say hello in one sentence.
