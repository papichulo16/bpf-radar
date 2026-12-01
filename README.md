# BPF-radar - KVM-based eBPF Rootkit Detection Engine 

<img width="3462" height="1024" alt="bpfradar-transparent" src="https://github.com/user-attachments/assets/93774193-aff8-48ce-aebc-c798b75f7919" />

The project utilizes the RootView project for its introspection. [Click here for the RootView repo](https://github.com/papichulo16/rootview)

#### Web server

Our senior design professor forced us to make a web GUI to showcase the tool. Plus it is nice.

It needs the `rootview` package and `librootview.so` from a RootView checkout next to this one so make sure you initialize it first.

Run the `scripts/run-web.sh` script. It should then open a port in localhost under `ROOTVIEW_PORT` (default `8000`).

