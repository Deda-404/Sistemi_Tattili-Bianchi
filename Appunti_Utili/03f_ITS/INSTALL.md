# ITS - Intrinsic Tactile Sensing: Installation

## Requirements

- Python 3.10 or newer ([python.org](https://www.python.org/downloads/); on Windows tick *Add python.exe to PATH* during setup)
- `pip` (shipped with Python)

Python dependencies, installed automatically by `pip` from `pyproject.toml`:

| Package | Needed for |
|---|---|
| `numpy>=1.23` | always |
| `matplotlib>=3.7` | 3D visualizer (`--plot`), extras `viz` and `dev` |
| `pytest` | running the tests, extra `dev` |

## 1. Download the code

Create a folder on your PC. The folder must look like this:

```
ITS/
├── its/              # the package
├── tests/            # pytest tests
├── main.py           # demo script
├── pyproject.toml
├── README.md
└── INSTALL.md
```

## 2. Create a virtual environment (recommended)

Open a terminal inside the `ITS` folder.

Windows (PowerShell):

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

If PowerShell refuses to run the script, run once
`Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` and retry.

Linux / macOS:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

## 3. Install the package

```bash
python -m pip install --upgrade pip
pip install -e ".[dev]"     # numpy + matplotlib + pytest (recommended)
```

Alternatives:

```bash
pip install -e .            # numpy only (no visualizer, no tests)
pip install -e ".[viz]"     # numpy + matplotlib
```

## 4. Check the installation

```bash
pytest
python main.py --surface ellipsoid -a 20 -b 25 -c 30 --samples 5
```

All tests should pass and the script should print 5 simulated contacts.

## 5. Usage

```bash
python main.py --surface sphere -a 15 --samples 20 --plot     # 3D visualizer
python main.py --surface sphere -a 15 --real --ip 192.168.1.1 # ATI sensor
python main.py --help                                         # all options
```

From Python:

```python
from its import ITSSolver, SurfaceType

its = ITSSolver()
its.set_surface(SurfaceType.ELLIPSOID, a=20.0, b=25.0, c=30.0)  # mm
result = its.solve_contact_sensing_problem(force_N, torque_Nmm)
print(result.contact_point, result.normal_force, result.torsional_moment)
```

# ATI Net F/T Sensor: Setup

How to connect the ATI force/torque sensor to the PC and check that it is
streaming data.

## 1. Connect the hardware

1. Connect the **ATI transducer** cable to the **Net F/T box** (NetBox).
2. Connect the **Net F/T box** to the **switch** with an Ethernet cable.
3. Connect the **PC** to the **switch** with an Ethernet cable (use a USB-Ethernet
   adapter if the PC has no Ethernet port).
4. Power on the Net F/T box.

```
ATI sensor ──► Net F/T box ──► switch ◄── PC
```

## 2. Set a static IP on the PC

The Net F/T box has the fixed address `172.16.0.69`, so the PC must be on the
same subnet.

1. Open **Impostazioni → Rete e Internet → Ethernet** and select the Ethernet
   adapter connected to the switch.
2. Next to **Assegnazione IP** (currently *Automatico (DHCP)*) click **Modifica**.

   ![Ethernet settings](doc/Set%20ip.png)

3. In **Modifica impostazioni IP** select **Manuale**, turn **IPv4** on and fill in:

   | Field | Value |
   |---|---|
   | Indirizzo IP | `172.16.0.10` |
   | Subnet mask | `255.255.255.0` |
   | Gateway, DNS | leave empty |

   ![Manual IP configuration](doc/config%20manual%20ip.png)

4. Click **Salva**.

> The PC address must be different from the box address (`172.16.0.69`) and
> must not end in `.0` or `.255`.

## 3. Check the connection on the web interface

1. Open a browser and go to <http://172.16.0.69>.
2. The ATI **Net F/T** page should open with **System Status: Healthy**.

   ![Net F/T web interface](doc/open_web_interface.png)

If the page does not open, check the cables, that the box is powered, and that
the static IP from step 2 is set on the right adapter.

## 4. Read the streamed data

1. In the left menu click **Snapshot**.
2. The page shows the current loading of the transducer (Fx, Fy, Fz, Tx, Ty, Tz):
   - **User Units**: force and torque in the units selected in *Configurations*
   - **Counts**: raw values, highlighted below
   - minimum and maximum peaks, and the strain gauge data (G0–G5)

   ![Snapshot page](doc/ATI%20Snapshot.png)

3. The page **does not update automatically**: press **Refresh Page** to read new
   values.
4. With the sensor unloaded, press **Bias** to zero the readings, and
   **Reset Peaks** to clear the minimum/maximum peaks.
