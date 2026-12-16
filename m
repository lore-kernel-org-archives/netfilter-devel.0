Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.107.17.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414538;
	b=K8Zn390UM/fodO2QXl5egrZXyKi3TfghTsAkA6V2zGjHIZGoLB00oHhVl7Nf0J/YcEuJ
	 MucKEd9StvnInVdUok2O1PLR0NkPZF+hDTGJf7Lw8eQJXmG6gaYQnKYY1a85wtePJvXIu
	 2N5YpfwLtWuTidFbjEBIPkXSq45PMYK87/G0HFyezuBBdKxJxF3uBesS3VWA8ZowMNB+M
	 3EYaWkXsEwwmchf6gjehLpoPFM8yNO5pH3iJgZpo9BxMi+vvZjdi0uH6TTm+cJvMEn6Rf
	 Rtmt4qesco/n/jjo7/f59W5UfFsKko2wsPxbXoXexG2CWN3CeWPjJY6qZ+S71PG9UVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+o2rclk8cS4b0PSgcs0gVD38TO6eYFTXa07r9CdhGpE=;
	b=e4zNx3fo3YcuFM3Jj0y5r5onGzj/2dK6lx+jr+o6yELGypjhppfVb0OP+iFuJqFD/c0v
	 R2jbtuqFmMt2Fd7E7b01MErJPsvCbQuz24LLsJsOiL32K988aJrR/PabLBEnP9q/U+JKK
	 aDzBFggh5wRh5YIcB9oUIwIEaMUeUtkSZmqzJ7g4Mk9T8jIaAORIqim2Ota/apMpaR4iG
	 0ZGXTuy0RrHiiJT0Pn8rvJH4EcmntWCuqQRIjSFitptHgt1b+3r3CmFgv87ui0tJvrHWb
	 eHLaFksxPElCeoYqFqI7GOgLoU9qd57o88vO/NXpEmTwYqPgOq2ft4mpvour6VgbMtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=altlinux.org;
	spf=pass smtp.mailfrom=altlinux.org;
	arc=none smtp.remote-ip=194.107.17.37
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1068606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1068606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=altlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altlinux.org
Received: from localhost (localhost.localdomain [127.0.0.1])
	by imap.altlinux.org (Postfix) with ESMTP id 5BE3260043;
	Wed, 16 Dec 2026 09:48:49 +0000 (UTC)
From: Gleb Fotengauer-Malinovskiy <glebfm@altlinux.org>
To: netfilter-devel@vger.kernel.org
Cc: Gleb Fotengauer-Malinovskiy <glebfm@altlinux.org>
Subject: [PATCH] tests: iptables-test: Skip IDLETIMER tests outside init_net
Date: Wed, 16 Dec 2026 09:48:43 +0000
Message-ID: <20261216094844.919428-1-glebfm@altlinux.org>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Kernels with "netfilter: xt_IDLETIMER: restrict to init_net" reject
IDLETIMER in other network namespaces, so libxt_IDLETIMER.t fails in
the netns iptables-test.py runs in by default.

Let test files declare '# requires: init_net' and skip them when
commands run in a netns, either the one created per test file with
--netns or the one the script unshares at startup. The harness tracks
this itself rather than probing /proc, which breaks with hidepid and in
user or PID namespaces. For that, the unshare re-exec fallback now
passes --in-netns instead of --no-netns.

Link: https://lore.kernel.org/netfilter-devel/b5fe02dadeae419360ff9b991810f4655cdbd807.1788781051.git.zhilinz@nebusec.ai/
Signed-off-by: Gleb Fotengauer-Malinovskiy <glebfm@altlinux.org>
---
 extensions/libxt_IDLETIMER.t |  2 ++
 iptables-test.py             | 34 +++++++++++++++++++++++++++++-----
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/extensions/libxt_IDLETIMER.t b/extensions/libxt_IDLETIMER.t
index 3345d5be..77cf97fb 100644
--- a/extensions/libxt_IDLETIMER.t
+++ b/extensions/libxt_IDLETIMER.t
@@ -1,3 +1,5 @@
+# IDLETIMER keeps global state, kernel may reject it outside init_net
+# requires: init_net
 :INPUT,FORWARD,OUTPUT
 -j IDLETIMER --timeout;;FAIL
 -j IDLETIMER --timeout 42;;FAIL
diff --git a/iptables-test.py b/iptables-test.py
index 40ed7703..1de61064 100755
--- a/iptables-test.py
+++ b/iptables-test.py
@@ -33,6 +33,8 @@ EXTENSIONS_PATH = "extensions"
 TESTS_PATH = os.path.join(os.path.dirname(sys.argv[0]), "extensions")
 LOGFILE="/tmp/iptables-test.log"
 log_file = None
+# true if we run in a network namespace spawned by spawn_netns()
+own_netns = False
 
 STDOUT_IS_TTY = sys.stdout.isatty()
 STDERR_IS_TTY = sys.stderr.isatty()
@@ -41,6 +43,7 @@ def maybe_colored(color, text, isatty):
     terminal_sequences = {
         'green': '\033[92m',
         'red': '\033[91m',
+        'yellow': '\033[93m',
     }
 
     return (
@@ -507,6 +510,15 @@ def _run_test_file(iptables, filename, netns, suffix):
     f.close()
     return tests, passed
 
+def requires_init_net(filename):
+    '''
+    Return true if test file contains a '# requires: init_net' line.
+
+    :param filename: test file to inspect
+    '''
+    with open(filename) as f:
+        return any(line.strip() == "# requires: init_net" for line in f)
+
 def run_test_file(filename, netns):
     '''
     Runs a test file
@@ -520,6 +532,11 @@ def run_test_file(filename, netns):
     if not filename.endswith(".t"):
         return 0, 0
 
+    if requires_init_net(filename) and (netns or own_netns):
+        print(filename + ": " + maybe_colored('yellow', "SKIP", STDOUT_IS_TTY) +
+              " (requires init_net)")
+        return 0, 0
+
     if "libipt_" in filename:
         xtables = [ IPTABLES ]
     elif "libip6t_" in filename:
@@ -589,7 +606,7 @@ def spawn_netns():
 
     # sledgehammer style:
     # - call ourselves prefixed by 'unshare -n' if found
-    # - pass extra --no-netns parameter to avoid another recursion
+    # - pass extra --in-netns parameter to avoid another recursion
     try:
         import shutil
 
@@ -597,7 +614,7 @@ def spawn_netns():
         if unshare is None:
             return False
 
-        sys.argv.append("--no-netns")
+        sys.argv.append("--in-netns")
         os.execv(unshare, [unshare, "-n", sys.executable] + sys.argv)
     except:
         pass
@@ -625,6 +642,9 @@ def main():
                         help='Test netnamespace path')
     parser.add_argument('--no-netns', action='store_true',
                         help='Do not run testsuite in own network namespace')
+    parser.add_argument('--in-netns', action='store_true',
+                        help='Already running in a dedicated network '
+                             'namespace, do not create another one')
     args = parser.parse_args()
 
     #
@@ -646,9 +666,13 @@ def main():
         print("You need to be root to run this, sorry", file=sys.stderr)
         return 77
 
-    if not args.netns and not args.no_netns and not spawn_netns():
-        print("Cannot run in own namespace, connectivity might break",
-              file=sys.stderr)
+    global own_netns
+    own_netns = args.in_netns
+    if not (args.netns or args.no_netns or own_netns):
+        own_netns = spawn_netns()
+        if not own_netns:
+            print("Cannot run in own namespace, connectivity might break",
+                  file=sys.stderr)
 
     if not args.host:
         os.putenv("XTABLES_LIBDIR", os.path.abspath(EXTENSIONS_PATH))
-- 
glebfm

