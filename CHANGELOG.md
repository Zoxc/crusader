# CHANGELOG

The **Crusader Network Tester** measures network rates and latency
in the presence of upload and download traffic.
It produces plots of the traffic rates,
latency and packet loss.

This file lists the changes that have occurred since January 2024 in the project.

## Unreleased

## 0.3.3 - 2026-12-20

* Fix build with newer rustc (1.100)
* Upgrade rfd to 0.15
* Upgrade egui/eframe to 0.31 and drop the egui_plot fork
* Upgrade the Android app to eframe 0.31 and winit 0.30, and drop the egui, winit and egui_plot forks
* Add a universal (Apple Silicon and Intel) macOS app, distributed as a disk image
  that also includes the `crusader` command line binary in a `crusader-cli` folder
* The macOS disk image replaces the separate ARM and X86 macOS downloads
* The pre-built macOS binaries now require macOS 11 or newer
* Use the Crusader icon for the GUI instead of the egui logo
* Link to the project's GitHub repository in the macOS app's About window
* Link to the project's GitHub repository at the bottom of the desktop GUI and in `crusader --help`
* Add pre-built Windows ARM64 binaries
* Document how to allow Local Network access on macOS
* Known issue: the Android app builds but crashes at startup,
  so this release has no pre-built Android app. Use the 0.3.2 Android app instead.

## 0.3.2 - 2024-10-03

* Fix saved raw data path printed after a test
* Avoid duplicate legends when plotting transferred bytes
* Make `--plot-transferred` increase default plot height
* Fix unique output path generation

## 0.3.1 - 2024-09-30

* Increase samples used for clock synchronization and idle latency measurement
* Clock synchronization now uses the average of the lowest 1/3rd of samples
* Adjust for clock drift in tests
* Fix connecting to servers on non-standard port with peers
* Make discovery more robust by sending multiple packets

## 0.3 - 2024-09-16

* Show throughput, latency, and packet loss summaries in plots and with the `test` command
* Rename both option to bidirectional
* Rename `--latency-peer-server` to `--latency-peer-address`
* Continuous clock synchronization with the latency monitor
* Support opening result files in the GUI by drag and drop
* Add `--out-name` command line option to specify result filename prefix
* Change filename prefix for both raw result and plots to `test`
* Add file dialog to save options in GUI
* Add buttons to save and load from the `crusader-results` folder in GUI
* Add an `export` command line command to convert result files to JSON
* Change timeout when connecting a peer to the server to 8 seconds
* Hide advanced parameters in GUI
* Add a reset parameters button in GUI
* Add an option to measure latency-only for the client in the GUI
* Don't allow peers to connect with the regular server
* Added average lines in GUI

## 0.2 - 2024-08-29

* Added support for local discovery of server and peers using UDP port 35483
* The `test` command line option `--latency-peer` is renamed to `--latency-peer-server`.
  A new flag `--latency-peer` will instead search for a local peer.
* Improved error messages
* Fix date/time display in remote web page
* Rename the `Latency` tab to `Monitor`
* Change default streams from 16 to 8.
* Change default throughput sample interval from 20 ms to 60 ms.
* Change default load duration from 5 s to 10 s.
* Change default grace duration from 5 s to 10 s.
* Fix serving from link-local interfaces on Linux
* Fix peers on link-local interfaces
* Show download and upload plots for aggregate tests in the GUI
* Added a shortcut (space) to stop the latency monitor
* Change timeout when connecting to servers and peers to 8 seconds
* Added average lines to the plot output
* Show interface IPs when starting servers

## 0.1 - 2024-08-21

* Added `crusader remote` command to start a web server listening on port 35482.
   It allows starting tests on a separate machine and
   displays the resulting charts in the web page.
* Use system fonts in GUI
* Improved error handling and error messages
* Added `--idle` option to the client to test without traffic
* Save results in a `crusader-results` folder
* Allow building of a server-only binary
* Generated files will use a YYYY-MM-DD HH.MM.SS format
* Rename bandwidth to throughput
* Rename sample rate to sample interval
* Rename `Both` to `Aggregate` and `Total` to `Round-trip` in plots

## 0.0.12 - 2024-07-31

* Create UDP server for each server IP (fixes #22)
* Improved error handling for log messages
* Changed date format to use YYYY-MM-DD in logs

## 0.0.11 - 2024-07-29

* Log file includes timestamps and version number
* Added peer latency measurements
* Added version to title bar of GUI
* Added `plot_max_bandwidth` and `plot_max_latency` command line options

## 0.0.10 - 2024-01-09

* Specify plot title
* Ignore ENOBUFS error
