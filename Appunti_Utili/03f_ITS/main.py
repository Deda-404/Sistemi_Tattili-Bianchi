"""Read wrenches from a force/torque sensor and solve the contact sensing problem.

Examples:
    python main.py --surface ellipsoid -a 20 -b 25 -c 30 --samples 5
    python main.py --surface sphere -a 15 --noise 0.01
    python main.py --surface plane -a 30 -b 30 -c 10 --real --ip 192.168.1.1
    python main.py --surface cylinder -a 10 -c 40 --samples 20 --plot
"""

from __future__ import annotations

import argparse
import time

import numpy as np

from its import ATINetFTSensor, ITSSolver, SimulatedForceTorqueSensor, SurfaceType


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Intrinsic Tactile Sensing demo")
    parser.add_argument("--surface", default="ellipsoid", choices=[t.name.lower() for t in SurfaceType])
    parser.add_argument("-a", type=float, default=20.0, help="principal axis a [mm]")
    parser.add_argument("-b", type=float, default=None, help="principal axis b [mm]")
    parser.add_argument("-c", type=float, default=None, help="principal axis c [mm]")
    parser.add_argument("--samples", type=int, default=None,
                        help="number of readings (0 = forever; default: 5 simulated, forever with --real)")
    parser.add_argument("--rate", type=float, default=0.0, help="loop rate [Hz] (0 = as fast as possible)")
    parser.add_argument("--real", action="store_true", help="use the ATI Net F/T sensor instead of the simulator")
    parser.add_argument("--ip", default="172.16.0.67", help="IP address of the Net F/T box")
    parser.add_argument("--torque-unit", default="Nmm", choices=["Nmm", "Nm"],
                        help="torque unit configured on the Net F/T box")
    parser.add_argument("--no-bias", action="store_true",
                        help="with --real, skip the bias computed at startup")
    parser.add_argument("--noise", type=float, default=0.0, help="simulated noise std")
    parser.add_argument("--seed", type=int, default=None)
    parser.add_argument("--plot", action="store_true", help="show the 3D visualizer (needs matplotlib)")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    b = args.b if args.b is not None else (args.a if args.surface == "ellipsoid" else None)
    c = args.c if args.c is not None else (args.a if args.surface == "ellipsoid" else None)

    its = ITSSolver(force_threshold=0.2)
    its.set_surface(args.surface, a=args.a, b=b, c=c)
    print(its)

    if args.real:
        sensor = ATINetFTSensor(address=args.ip, torque_unit=args.torque_unit)
    else:
        sensor = SimulatedForceTorqueSensor(its.surface, noise_std=args.noise, seed=args.seed)

    if args.samples is None:
        args.samples = 0 if args.real else 5  # with the real sensor keep the stream open

    viz = None
    if args.plot:
        from its.visualizer import ContactVisualizer  # imported only when needed (matplotlib)

        viz = ContactVisualizer(its.surface)
        if args.rate <= 0:
            args.rate = 10.0 if args.real else 1.0  # slow down so each sample can be seen

    period = 1.0 / args.rate if args.rate > 0 else 0.0
    with sensor:
        if args.real and not args.no_bias:
            print("Computing bias, do not touch the fingertip...")
            sensor.zero(n_samples=100)
            print(f"bias = {np.round(sensor._bias, 4)}  [N, N mm]")
        if args.samples == 0:
            print("Streaming... press Ctrl+C to stop.")
        i = 0
        try:
            while args.samples == 0 or i < args.samples:
                wrench = sensor.read()
                result = its.solve_contact_sensing_problem(wrench.force, wrench.torque)

                print(f"\n--- sample {i} ---")
                print(f"force  = {np.round(wrench.force, 4)} N")
                print(f"torque = {np.round(wrench.torque, 3)} N mm")
                print(result)
                if viz is not None:
                    viz.update(wrench.force, wrench.torque, result, wrench.timestamp)

                i += 1
                if period:
                    time.sleep(period)
        except KeyboardInterrupt:
            print("\nStopped by user.")
    # leaving the `with` block stops the stream and closes the connection
    if isinstance(sensor, ATINetFTSensor):
        print(sensor.diagnostics())

    if viz is not None and args.samples != 0:
        viz.show()


if __name__ == "__main__":
    main()
