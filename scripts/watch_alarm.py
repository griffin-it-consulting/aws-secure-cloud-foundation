"""Wait for a CloudWatch alarm to reach ALARM and then recover. It only reads."""
import argparse
import json
import shutil
import subprocess
import sys
import time


def read_state(name, region):
    answer = subprocess.run(
        [shutil.which("aws") or "aws", "cloudwatch", "describe-alarms", "--alarm-names", name, "--region", region, "--output", "json"],
        capture_output=True, text=True, timeout=30, check=False,
    )
    if answer.returncode:
        raise RuntimeError(answer.stderr.strip() or "AWS did not answer.")
    alarms = json.loads(answer.stdout)["MetricAlarms"]
    if len(alarms) != 1:
        raise RuntimeError(f"Alarm {name} was not found in {region}.")
    return alarms[0]["StateValue"]


def watch(read, minutes, interval=20, clock=time.monotonic, sleep=time.sleep):
    """Return the state changes and whether ALARM was followed by OK."""
    started, history, alarmed = clock(), [], False
    while True:
        state, second = read(), round(clock() - started)
        if not history or history[-1]["state"] != state:
            history.append({"second": second, "state": state})
        alarmed = alarmed or state == "ALARM"
        if alarmed and state == "OK":
            return {"alarm_reached": True, "recovered": True, "history": history}
        if second >= minutes * 60:
            return {"alarm_reached": alarmed, "recovered": False, "history": history}
        sleep(interval)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--alarm", required=True)
    parser.add_argument("--region", required=True)
    parser.add_argument("--minutes", type=int, default=40)
    args = parser.parse_args()
    try:
        result = watch(lambda: read_state(args.alarm, args.region), args.minutes)
    except (RuntimeError, OSError, subprocess.TimeoutExpired) as error:
        print(f"Error: {error}", file=sys.stderr)
        return 2
    print(json.dumps(result, indent=2))
    return 0 if result["recovered"] else 1


if __name__ == "__main__":
    sys.exit(main())
