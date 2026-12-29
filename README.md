# TinyDFS

A learning project.
TinyDFS is a distributed log storage.

- Database is key-value and uses files for storage.
- The file data are kept in more than one node.
- Consistency over all nodes is eventual.
- Distributed system has built-in fail over in case of a master queue fails.

## Plans

- All messages in a system must be encrypted.
- Different databases on persistence layer could be supported if necessary interfaces are provided.
- This project needs to provide evaluation results in terms of performance improvement due to storing data as well as the improved fault tolerance due to multi-node system.

## Build

From the repository root, run the following command in Bash:

```bash
make
```

On Windows, run the batch file from Command Prompt or PowerShell with Go on
your `PATH`. This builds the same four targets as `make` without requiring Bash
or Make. The Windows executable is `build\tinydfs-amd64-windows.exe`.

```powershell
.\build.bat
```

## Run

Run command within the root repository directory:

```bash
./build/tinydfs --listen <port> --connect <ip_address> <port>
```

For example:
```bash
#leader node (linux os)
./tinydfs-amd64-linux -l 22001 -c 192.168.100.42 22001
#follower node (linux os)
./tinydfs-amd64-linux -l 22002 -c 192.168.100.42 22001
#follower node (linux os)
./tinydfs-amd64-linux -l 22003 -c 192.168.100.42 22001
```

## Tests

Run command within the root repository directory:

```bash
make test
```

## Ideas

- implement interface for write/read for different DBs/S3 support
- research and introduce vector clocks support
- add consistency hashing for both reads and writes
- support for configurable number of replicas and partitions
- research and introduce protocol for master selection
- Benchmarking: writes/reads for n-nodes (LAN, web)

## Literature

- Google File System. Sanjay Ghemawat, Howard Gobioff, Shun-Tak Leung. SOSP 2003. Student Presenter: Rita Chiu.
- Dynamo: Amazon’s Highly Available Key-value Store. Giuseppe DeCandia, Deniz Hastorun, Madan Jampani, Gunavardhan Kakulapati, Avinash Lakshman, Alex Pilchin, Swaminathan Sivasubramanian, Peter Vosshall and Werner Vogels. SOSP 2007.
