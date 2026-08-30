# Lessons learned

## Start with the repeated annoyance

The project did not start as a router experiment. It started because every print job required the same awkward sequence: someone asked me for help, I unpacked the printer, connected it to my PC, printed the document, and stored the printer again. Making that routine disappear gave the project a clear test: my family should be able to print without involving me.

## Give old hardware one clear job

The old router works well because its role is limited. It connects one printer to the network and serves an access point in a weak-coverage area. I would not load the same device with several unrelated services.

## Keep the client side stable

The access point solved the coverage problem I noticed while placing the printer. Clients connect to the same local AP while Travelmate handles the upstream connection behind it. They do not need to know which saved network is active.

## Debug discovery and printing separately

Avahi makes the printer visible, but IPP and the firewall determine whether a print job reaches it. Testing port 631 before touching the Avahi service file saved time and kept the firewall rules narrow.

## Make firewall intent visible

A named rule with one source subnet and one port is easy to inspect and test. A general `wwan`-to-`lan` forward would hide why the path exists and expose devices that do not need to be reachable.

## One radio sets the ceiling

STA and AP mode can coexist on one radio, but they still share airtime and channel constraints. The arrangement is useful for recovery and light traffic. A second radio is the better choice when throughput or predictable channel behavior matters.
