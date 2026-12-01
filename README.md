# BPF-radar - KVM-based eBPF Rootkit detection Engine 

The project utilizes the RootView project for its introspection. [Click here for the RootView repo](https://github.com/papichulo16/rootview)

#### Web server

Our senior design professor forced us to make a web GUI to showcase the tool.

It lives in `webs/dynamic/`: pages, API and configuration are in [its README](webs/dynamic/README.md).

It needs the `rootview` package and `librootview.so` from a RootView checkout next to this one:

```sh
git clone https://github.com/papichulo16/rootview.git
git clone https://github.com/papichulo16/bpf-radar.git
make -C rootview lib            # needs LibVMI; RootView's README has a docker image for it

cd bpf-radar/webs/dynamic
python3 -m venv .venv
.venv/bin/pip install -e ../../../rootview/build -e ".[dev]"
ROOTVIEW_BACKEND=libvmi .venv/bin/rootview-web
```

Then open http://127.0.0.1:8000 (`ROOTVIEW_PORT` to change it). Without `ROOTVIEW_BACKEND=libvmi` it serves the pages with no introspection backend.

`webs/dynamic/run.sh` and `scripts/run-web.sh` still expect the old single-repo layout.
