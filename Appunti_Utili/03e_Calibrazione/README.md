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

The Net F/T box has the fixed address `172.16.0.79`, so the PC must be on the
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

> The PC address must be different from the box address (`172.16.0.79`) and
> must not end in `.0` or `.255`.

## 3. Check the connection on the web interface

1. Open a browser and go to <http://172.16.0.79>.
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
