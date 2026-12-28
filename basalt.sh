# Get the model files from https://huggingface.co/ukisai/Swift-Qwen4-35B-A3B-Basalt
# hf download ukisai/Swift-Qwen4-35B-A3B-Basalt Swift-Qwen4-35B-A3B-NVFP4.basalt --local-dir models

# clone repo from https://github.com/jesdga95/basalt.git

# create basalt config in appdata/basalt/basalt_config.json

# kv int8, ssh for ngram
#{
#  "version": 2,
#  "models": [{ "model": "/models/basalt/Swift-Qwen4-35B-A3B-NVFP4.basalt", "alias": "qwen4", "gpu": "0,1", "gpu-mode": "peer", "kv": "int8", "max-context": 262144 }],
#  "server": { "host": "0.0.0.0", "port": 8000 }
#}

# seems faster with kv nvfp4 and RAM for ngram
#{
#  "version": 2,
#  "models": [{ "model": "/models/basalt/Swift-Qwen4-35B-A3B-NVFP4.basalt", "alias": "qwen4", "gpu": "0,1", "gpu-mode": "peer", "kv": "nvfp4", "ple-io": "ram", "max-context": 262144 }],
#  "server": { "host": "0.0.0.0", "port": 8000 }
#}

# build the image
# docker build -t basalt .

podman run --device nvidia.com/gpu=all \
-v "./appdata/basalt:/data:U,Z" \
-v "../../models:/models" \
--ipc=host \
-p 8000:8000 \
basalt
