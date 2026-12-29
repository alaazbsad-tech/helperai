FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl python3 python3-cryptography libgomp1 libstdc++6 libcurl4t64 libssl3t64 && rm -rf /var/lib/apt/lists/*
WORKDIR /app/AI
RUN curl -fsSL --retry 4 -o cpu.tgz https://github.com/ggml-org/llama.cpp/releases/download/b13806/llama-b13806-bin-ubuntu-x64.tar.gz && echo '284cf63e51ecf187b53662d83f95478803eac79069d29b5d096141b1c444a529  cpu.tgz' | sha256sum -c - && tar -xzf cpu.tgz --strip-components=1 && rm cpu.tgz && LD_LIBRARY_PATH=/app/AI ./llama-server --version
RUN curl -fsSL --retry 4 -o model.gguf https://huggingface.co/unsloth/Qwen3-0.6B-GGUF/resolve/main/Qwen3-0.6B-Q4_K_M.gguf && echo 'ac2d97712095a558e31573f62f466a3f9d93990898b0ec79d7c974c1780d524a  model.gguf' | sha256sum -c -
WORKDIR /app
COPY bot.py .
CMD ["python3","-u","bot.py"]
