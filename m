Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849993;
	b=OjiTPGQ9DSkgjshKVdigiXSpnBBOWR/KtO9QilzvBNk+4C/K4ibeP749/SlwHd/TdSbu
	 z82YxA7uKXjAJoC5leuwXE6dn2aRHj5Fv6UnJVtzI5sIaSoQzuFIVmBbaWHH1MY9TJaqU
	 igM3I/QWEITYsGs4VXAxyno6x4Nqjk0DKM87LSKGtwEiFCtnmF0atPMopso7Gvm5LmMJF
	 i0JryJivnqRQQlfiPounbYbNoJGnNh3JtXeSNMWh7fJAIxZKkn6sMc8saFY5d6Y1y6cCX
	 g3HFRHukkqdbpA/Lfh9Y3j9F/F6I3yY7T30NP0PABx5zY9idD9Mmhiw635MrgdiOjDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849993;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8XRToFaFKjdjh+F/UJmb4QIJyUVZVbDQiMOUTG++avo=;
	b=ex3XFTU9HamSLQNoHSh+j86LFaUQHT/YmO/WDyjNVCFvvYdx/Adt/DCt2m6hBKKow+2A
	 TW4MNg/bDn9IKtYFieTSTagcLjANkpZaifZeMTzC6SYDoOwfF/8XBXordXCGK6f98U0t3
	 o01NMOnKQfi0mthPGHeOzM0P2BQC9SwgGRVk0q8CTM69a/nnmeUJTxugbzV+ZoWUaow4b
	 fb/YGPbjJSEUhlcjtMDAisPK6THoX4+1lGUyOkZe2jHhU4YJYIbihQxHrQPJfgVq3Gv09
	 kxa74uSK02IGKst0ApYw2fy2Nn+Y3OzLuv52Nv2ywl32SP0bLBaLjp/1ItPUMcmf8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=okhsunrog.dev;
	spf=pass smtp.mailfrom=okhsunrog.dev;
	dkim=pass header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=RuZudrXE;
	arc=none smtp.remote-ip=93.77.172.64
Received: from forward100e.mail.yandex.net (forward100e.mail.yandex.net [93.77.172.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D5F606A691;
	Sat,  2 Jan 2027 00:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D5F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=RuZudrXE
Received: from mail-nwsmtp-smtp-production-main-68 (mail-nwsmtp-smtp-production-main-68.yp-c.yandex.net)
	by forward100e.mail.yandex.net (postfix) with ESMTPS id C3F93C0359;
	Sat, 02 Jan 2027 03:33:03 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-68 with ESMTPSA id wWAhU5TR8W20-Qw2e0DNc;
	Sat, 02 Jan 2027 03:33:02 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=okhsunrog.dev;
	s=mail; t=1798849982;
	bh=8XRToFaFKjdjh+F/UJmb4QIJyUVZVbDQiMOUTG++avo=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=RuZudrXEKlxLb1sxnbiD9CZhpfuFlWJnQDcmKve/nHIRq2USmV68Xo3rhUlnlDp57
	 lij6bZxgBLMAwhxIJgsg+NLOaTe9xmpIR2R/GbfUH+UWx+pxU2sjI4ptnQ4kBnYZ4H
	 Icne6IaTRsUhwaO1xcWlhDWDudE/RG6xKakf7CP8=
Authentication-Results: mail-nwsmtp-smtp-production-main-68; dkim=pass header.i=@okhsunrog.dev
From: Danila Gornushko <me@okhsunrog.dev>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danila Gornushko <me@okhsunrog.dev>
Subject: [PATCH nf-next v2 2/2] selftests: netfilter: add IPv4 route UID selftest
Date: Sat,  2 Jan 2027 03:32:57 +0300
Message-ID: <20270102003257.1267715-3-me@okhsunrog.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102003257.1267715-1-me@okhsunrog.dev>
References: <20270102003257.1267715-1-me@okhsunrog.dev>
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

Check that an OUTPUT route chain which changes the mark keeps the
socket UID in the route lookup done by ip_route_me_harder().  A UID
1000 socket must stay on the default app0 route after the mark change,
while a UID 0 control socket uses root0 through a uidrange 0-0 rule.

Enable the IPv4 policy routing options in the selftest config fragment
and skip the test if required tools or kernel features are unavailable.

Signed-off-by: Danila Gornushko <me@okhsunrog.dev>
---
 .../testing/selftests/net/netfilter/Makefile  |   1 +
 tools/testing/selftests/net/netfilter/config  |   2 +
 .../selftests/net/netfilter/nft_route_uid.sh  | 126 ++++++++++++++++++
 3 files changed, 129 insertions(+)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_route_uid.sh

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index 1bc7f7a75f1..dd908a2f9c0 100644
--- a/tools/testing/selftests/net/netfilter/Makefile
+++ b/tools/testing/selftests/net/netfilter/Makefile
@@ -37,6 +37,7 @@ TEST_PROGS := \
 	nft_nat_zones.sh \
 	nft_offload.sh \
 	nft_queue.sh \
+	nft_route_uid.sh \
 	nft_synproxy.sh \
 	nft_tproxy_tcp.sh \
 	nft_tproxy_udp.sh \
diff --git a/tools/testing/selftests/net/netfilter/config b/tools/testing/selftests/net/netfilter/config
index 629b2b29ed1..ebcf8742a24 100644
--- a/tools/testing/selftests/net/netfilter/config
+++ b/tools/testing/selftests/net/netfilter/config
@@ -25,6 +25,8 @@ CONFIG_IP6_NF_IPTABLES=m
 CONFIG_IP6_NF_IPTABLES_LEGACY=m
 CONFIG_IP6_NF_MATCH_RPFILTER=m
 CONFIG_IP6_NF_RAW=m
+CONFIG_IP_ADVANCED_ROUTER=y
+CONFIG_IP_MULTIPLE_TABLES=y
 CONFIG_IP_NF_FILTER=m
 CONFIG_IP_NF_IPTABLES=m
 CONFIG_IP_NF_IPTABLES_LEGACY=m
diff --git a/tools/testing/selftests/net/netfilter/nft_route_uid.sh b/tools/testing/selftests/net/netfilter/nft_route_uid.sh
new file mode 100755
index 00000000000..52434cd630b
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/nft_route_uid.sh
@@ -0,0 +1,126 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# A mark change in an OUTPUT route chain makes ip_route_me_harder() look up
+# a new route.  The lookup must use the socket UID, not UID 0.
+
+source lib.sh
+
+checktool "nft --version" "run test without nft tool"
+checktool "ip -V" "run test without iproute2"
+checktool "setpriv --version" "run test without setpriv"
+checktool "ping -V" "run test without ping"
+
+trap cleanup_all_ns EXIT
+
+if ! setup_ns ns; then
+	echo "SKIP: could not create network namespace"
+	exit $ksft_skip
+fi
+
+nft_ns()
+{
+	ip netns exec "$ns" nft "$@"
+}
+
+set_ruleset()
+{
+	nft_ns 'add table ip test' &&
+	nft_ns 'add chain ip test output { type route hook output priority mangle; }' &&
+	nft_ns 'add chain ip test post { type filter hook postrouting priority filter; }' &&
+	nft_ns 'add rule ip test post ip daddr 198.51.100.1 oifname "app0" counter' &&
+	nft_ns 'add rule ip test post ip daddr 198.51.100.1 oifname "root0" counter'
+}
+
+fail()
+{
+	echo "FAIL: $*"
+	exit $ksft_fail
+}
+
+if ! ip netns exec "$ns" setpriv --reuid=1000 --regid=1000 \
+	--clear-groups --no-new-privs true 2>/dev/null; then
+	echo "SKIP: setpriv cannot switch to UID 1000"
+	exit $ksft_skip
+fi
+
+for dev in app0 root0; do
+	if ! ip -n "$ns" link add "$dev" type dummy 2>/dev/null; then
+		echo "SKIP: dummy netdev not available"
+		exit $ksft_skip
+	fi
+	ip -n "$ns" link set "$dev" up
+done
+ip -n "$ns" addr add 192.0.2.1/32 dev app0
+ip -n "$ns" route add 198.51.100.1/32 dev app0 src 192.0.2.1
+if ! ip -n "$ns" route add 198.51.100.1/32 dev root0 table 100 \
+	2>/dev/null; then
+	echo "SKIP: IPv4 policy routing not available"
+	exit $ksft_skip
+fi
+if ! ip -n "$ns" rule add pref 100 uidrange 0-0 lookup 100 \
+	2>/dev/null; then
+	echo "SKIP: IPv4 uidrange policy routing not supported"
+	exit $ksft_skip
+fi
+if ! ip netns exec "$ns" sh -c \
+	"echo '0 65535' > /proc/sys/net/ipv4/ping_group_range"; then
+	echo "SKIP: could not set ping_group_range"
+	exit $ksft_skip
+fi
+
+if ! set_ruleset; then
+	echo "SKIP: could not add nftables test ruleset"
+	exit $ksft_skip
+fi
+
+probe()
+{
+	local uid="$1"
+	local rc=0
+
+	# Dummy devices have no peer.  Only the outgoing echo request matters.
+	ip netns exec "$ns" setpriv --reuid="$uid" --regid="$uid" \
+		--clear-groups --no-new-privs \
+		ping -n -c 1 -W 1 198.51.100.1 >/dev/null || rc=$?
+	case "$rc" in
+	0|1) ;;
+	*) echo "ping failed with exit status $rc" >&2; return 1 ;;
+	esac
+	nft_ns list chain ip test post
+}
+
+check_counters()
+{
+	local counters="$1"
+	local app0="$2"
+	local root0="$3"
+
+	echo "$counters"
+	echo "$counters" | grep -q "oifname \"app0\" counter packets $app0 " ||
+		return 1
+	echo "$counters" | grep -q "oifname \"root0\" counter packets $root0 " ||
+		return 1
+}
+
+before=$(probe 1000) || fail "could not run unmarked UID 1000 probe"
+check_counters "$before" 1 0 ||
+	fail "unmarked UID 1000 packet did not use app0"
+
+nft_ns 'add rule ip test output ip daddr 198.51.100.1 meta mark set 1 counter'
+
+after=$(probe 1000) || fail "could not run marked UID 1000 probe"
+nft_ns list chain ip test output | grep -q 'counter packets 1 ' ||
+	fail "OUTPUT mark rule did not match"
+check_counters "$after" 2 0 ||
+	fail "marked UID 1000 packet did not keep the app0 route"
+
+# The UID 0 rule must still be active for a root socket.
+control=$(probe 0) || fail "could not run marked UID 0 probe"
+nft_ns list chain ip test output | grep -q 'counter packets 2 ' ||
+	fail "OUTPUT mark rule did not match the UID 0 probe"
+check_counters "$control" 2 1 ||
+	fail "marked UID 0 packet did not use root0"
+
+echo "PASS: ip_route_me_harder() preserves the socket UID"
+exit 0
-- 
2.56.1

