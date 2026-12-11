#!/bin/bash

# 拉起docker环境
docker start dev_home hyk.com rust_dev go_dev kernel_dev python_nodejs_dev react_native_dev java-dev c_dev cj_dev rust_os_dev
# xhost +local:docker

# 定制DEV的会话
DEV_SESSION="DEV"
if tmux has-session -t $DEV_SESSION 2>/dev/null; then
    tmux attach -t $DEV_SESSION
    exit
fi

tmux new -d -s $DEV_SESSION -n shell
tmux new-window -t $DEV_SESSION -n dev_home "docker exec -it dev_home bash"
tmux new-window -t $DEV_SESSION -n rust_dev "docker exec -it rust_dev bash"
tmux new-window -t $DEV_SESSION -n go_dev "docker exec -it go_dev bash"
tmux new-window -t $DEV_SESSION -n kernel_dev "docker exec -it kernel_dev bash"
tmux new-window -t $DEV_SESSION -n python_nodejs_dev "docker exec -it python_nodejs_dev bash"
tmux new-window -t $DEV_SESSION -n react_native_dev "docker exec -it react_native_dev bash"
tmux new-window -t $DEV_SESSION -n java-dev "docker exec -it java-dev bash"
tmux new-window -t $DEV_SESSION -n c_dev "docker exec -it c_dev bash"
tmux new-window -t $DEV_SESSION -n cj_dev "docker exec -it cj_dev bash"
tmux new-window -t $DEV_SESSION -n rust_os_dev "docker exec -it rust_os_dev bash"

# 定制WORK的会话
WORK_SESSION="WORK"
tmux new -d -s $WORK_SESSION -n shell

tmux attach -t $DEV_SESSION:shell

