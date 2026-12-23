"""User-defined site list. Touches no system files: python3 linux/test_sites.py"""
import contextlib
import io
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import emydpi as core


class SiteTests(unittest.TestCase):
    def test_normalize(self):
        for text, want in [("https://www.Ornek.com/sayfa?x=1", "ornek.com"), ("ornek.org:443", "ornek.org"),
                           ("*.cdn.ornek.net", "cdn.ornek.net"), ("  alt.ornek.com.tr ", "alt.ornek.com.tr"),
                           ("com.tr", ""), ("localhost", ""), ("-kotu.com", ""), ("iki kelime", ""), ("", "")]:
            self.assertEqual(core.normalize_site(text), want, text)

    def test_load_and_allow(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "emydpi-sites.txt"
            path.write_text("# comment\nOrnek.org\n\nornek.org\nbroken line\n../etc/passwd\nalt.ornek.net\n", encoding="utf-8")
            sites = core.load_custom_sites(str(path))
            self.assertEqual(sites, ["ornek.org", "alt.ornek.net"])
            self.assertEqual(core.custom_host_names(sites),
                             ["ornek.org", "www.ornek.org", "alt.ornek.net", "www.alt.ornek.net"])
            for host in ("ornek.org", "cdn.ornek.org", "a.b.alt.ornek.net"):
                self.assertTrue(core.is_allowed_host(host, sites), host)
            for host in ("ornek.net", "kotuornek.org", "ornek.org.example"):
                self.assertFalse(core.is_allowed_host(host, sites), host)
        self.assertEqual(core.load_custom_sites(str(Path(folder) / "missing.txt")), [])

    def test_manage_and_install(self):
        with tempfile.TemporaryDirectory() as folder:
            hosts = Path(folder) / "hosts"
            unit = Path(folder) / "emydpi.service"
            original = "127.0.0.1 localhost\n# keep me\n"
            hosts.write_text(original, encoding="utf-8")
            calls = []
            output = io.StringIO()
            with patch.object(core, "INSTALL_DIR", folder), patch.object(core, "HOSTS_PATH", str(hosts)), \
                    patch.object(core, "SERVICE_PATH", str(unit)), patch.object(core.os, "geteuid", lambda: 0, create=True), \
                    patch.object(core.subprocess, "run", lambda cmd, **kw: calls.append(cmd)), \
                    contextlib.redirect_stdout(output):
                # Not installed: only the list is written
                self.assertEqual(core.manage_sites("add", "https://www.ornek.org/"), 0)
                self.assertEqual(core.load_custom_sites(), ["ornek.org"])
                self.assertEqual(hosts.read_text(encoding="utf-8"), original)
                self.assertEqual(calls, [])
                # A service domain cannot be added as a user-defined site
                self.assertEqual(core.manage_sites("add", "cdn.discordapp.com"), 1)
                self.assertEqual(core.manage_sites("add", "com.tr"), 1)
                # Install writes the sites into the hosts block
                self.assertEqual(core.install(("Discord",), "tlsrec"), 0)
                text = hosts.read_text(encoding="utf-8")
                self.assertIn("127.0.0.1\tornek.org\n", text)
                self.assertIn("127.0.0.1\twww.ornek.org\n", text)
                self.assertIn("127.0.0.1\tdiscord.com\n", text)
                self.assertTrue(text.startswith(original))
                self.assertEqual(core.installed_config(), (("Discord",), "tlsrec"))
                # Adding while installed keeps the services and method, and restarts the service
                calls.clear()
                self.assertEqual(core.manage_sites("add", "ikinci.net"), 0)
                self.assertIn(["systemctl", "restart", "emydpi.service"], calls)
                self.assertEqual(core.installed_config(), (("Discord",), "tlsrec"))
                self.assertIn("127.0.0.1\tikinci.net\n", hosts.read_text(encoding="utf-8"))
                self.assertEqual(hosts.read_text(encoding="utf-8").count(core.BEGIN_MARK), 1)
                # Remove
                self.assertEqual(core.manage_sites("remove", "ornek.org"), 0)
                text = hosts.read_text(encoding="utf-8")
                self.assertNotIn("ornek.org", text)
                self.assertIn("ikinci.net", text)
                # Uninstall restores the hosts file
                self.assertEqual(core.uninstall(), 0)
                self.assertEqual(hosts.read_text(encoding="utf-8"), original)

    def test_root_required(self):
        with patch.object(core.os, "geteuid", lambda: 1000, create=True), contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(core.manage_sites("add", "ornek.org"), 1)


if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    unittest.main()
