# ── Colors ───────────────────────────────────────────────────────────────────
set fish_color_command green
set fish_color_param normal
set fish_color_error red --bold
set fish_color_comment brblack

# ── Editor ────────────────────────────────────────────────────────────────────
set -gx EDITOR nvim
set -gx VISUAL nvim

# ── vim → nvim ────────────────────────────────────────────────────────────────
abbr vim nvim
abbr vi nvim

# ── k8s ───────────────────────────────────────────────────────────────────────
abbr k kubectl
abbr kg 'kubectl get'
abbr kd 'kubectl describe'
abbr kl 'kubectl logs -f'
abbr kns 'kubectl config set-context --current --namespace'
abbr kctx 'kubectl config use-context'
abbr kgp 'kubectl get pods'
abbr kgpw 'kubectl get pods -w'
abbr kge 'kubectl get events --sort-by=.lastTimestamp'
abbr kx 'kubectl exec -it'

# ── Docker ────────────────────────────────────────────────────────────────────
abbr dps 'docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
abbr dc docker-compose
abbr dex 'docker exec -it'
abbr dl 'docker logs -f'

# ── General ───────────────────────────────────────────────────────────────────
abbr ll 'ls -lah'
abbr tf terraform
abbr cat bat

# ── fzf.fish ──────────────────────────────────────────────────────────────────
set fzf_preview_dir_cmd eza --all --color=always
set fzf_fd_opts --hidden --exclude=.git

# ── Homebrew (Apple Silicon) ──────────────────────────────────────────────────
fish_add_path /opt/homebrew/bin
