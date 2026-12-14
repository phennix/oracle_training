# Oracle training environment
Docker based environment to run code examples used in Oracle training courses (https://mylearn.oracle.com/ou/home).

In the current example configuration LLM requests are routed through litellm to local Ollama server (litellm_config.yaml).


File structure:
```
training-env/
├── Dockerfile
├── docker-compose.yml
├── entrypoint.sh
├── litellm_config.yaml
└── examples/              # Your external folder mapped into the container
    └── test_langgraph.py  # Sample script to verify everything works
```


## Start & Verify the Environment
### Build and start the containers:
```Bash
docker compose up -d --build
```

### Pull a local LLM into Ollama (one-time step):
```Bash
docker exec -it local-ollama ollama pull llama3.2:3b
```

### Connect via SSH:
```Bash
ssh dev@localhost -p 2222
# Password: dev
```

(You can also connect directly from VS Code using the Remote - SSH extension with ssh dev@localhost -p 2222.)
