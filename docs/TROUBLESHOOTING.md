# Troubleshooting

* Crusader requires that TCP and UDP ports 35481 are open for its tests.
  Crusader also uses ports 35482 for the remote webserver
  and port 35483 for discovering other Crusader servers.
  Check that your firewall is letting those ports through.

* On macOS, the first time you open the pre-built
  `Crusader` app (or the `crusader` command line binary),
  the OS refuses to let it run because the app is not notarized by Apple.
  You must use **System Settings -> Privacy & Security -> Open Anyway**
  to approve Crusader to run.

* On macOS, if a test to another computer fails with
  `Failed to connect to server` ... `No route to host (os error 65)`
  (while tests to `127.0.0.1` work),
  macOS is blocking Crusader's access to the local network.
  Use **System Settings -> Privacy & Security -> Local Network**
  to allow access for the app that launches Crusader
  (your terminal app, such as Terminal or iTerm2,
  if you run Crusader from the command line),
  then quit and relaunch that app.

* The message
  `Warning: Load termination timed out. There may be residual untracked traffic in the background.`
  is not necessarily harmful.
  It may happen due to the TCP termination being lost
  or TCP incompatibilities between OSes.
  It's likely benign if you see throughput and latency drop
  to idle values after the tests in the graph.

* The up and down latency measurements rely on symmetric stable latency
  measurements to the server.
  These values may be wrong if those assumption don't hold on test startup.