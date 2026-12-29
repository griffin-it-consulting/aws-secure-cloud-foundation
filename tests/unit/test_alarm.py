"""Check the alarm filter against sample flow records and the watcher against a fake clock."""
import re
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))
from watch_alarm import watch  # noqa: E402

RECORD = "2 000000000000 eni-00112233 10.41.0.70 10.41.0.250 40000 20001 6 1 60 1766750000 1766750060 {} {}"


def matches(pattern, record):
    """Subset of the CloudWatch space-delimited syntax: names and equality."""
    fields, values = [field.strip() for field in pattern.strip("[]").split(",")], record.split(" ")
    if len(fields) != len(values):
        return False
    return all(value == field.split("=")[1].strip() for field, value in zip(fields, values) if "=" in field)


class AlarmTests(unittest.TestCase):
    def setUp(self):
        self.source = (ROOT / "terraform/modules/monitoring/main.tf").read_text(encoding="utf-8")
        self.pattern = re.search(r'pattern\s*=\s*"(\[.*\])"', self.source)[1]

    def test_only_rejected_records_count(self):
        self.assertTrue(matches(self.pattern, RECORD.format("REJECT", "OK")))
        self.assertFalse(matches(self.pattern, RECORD.format("ACCEPT", "OK")))
        self.assertFalse(matches(self.pattern, "2 000000000000 eni-00112233 - - - - - - - 1 2 - NODATA"))

    def test_generator_exceeds_the_default_threshold(self):
        ports = int(re.search(r'variable "ports".*?default\s*=\s*(\d+)', (ROOT / "tests/alarm/main.tf").read_text(encoding="utf-8"), re.DOTALL)[1])
        threshold = int(re.search(r"reject_threshold\s*=\s*optional\(number, (\d+)\)", (ROOT / "terraform/environments/main.tf").read_text(encoding="utf-8"))[1])
        self.assertGreater(ports, threshold)

    def run_states(self, *states, minutes=10):
        now, queue = [0], list(states)

        def sleep(seconds):
            now[0] += seconds
        return watch(lambda: queue.pop(0) if len(queue) > 1 else queue[0], minutes, 60, lambda: now[0], sleep)

    def test_watcher_needs_alarm_and_recovery(self):
        result = self.run_states("INSUFFICIENT_DATA", "OK", "ALARM", "ALARM", "OK")
        self.assertTrue(result["recovered"])
        self.assertEqual([row["state"] for row in result["history"]], ["INSUFFICIENT_DATA", "OK", "ALARM", "OK"])

    def test_watcher_reports_an_alarm_that_never_fires(self):
        self.assertEqual(self.run_states("OK", minutes=2)["alarm_reached"], False)
        self.assertEqual(self.run_states("ALARM", minutes=2)["recovered"], False)


if __name__ == "__main__":
    unittest.main()
