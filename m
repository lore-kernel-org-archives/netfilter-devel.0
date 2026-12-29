Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506029;
	b=aKe4Kue0dz2kW1MSBmtZ/AAqHVRb9GOuasOepiyUWtE15+ViflDd+Kqe+dySH+Vvy2LM
	 LYWStFcH/OQG8z5TM7TEpZffMC2f9NlXdT3zXBYDNLQUFw9YvWqKKzfdi/j9f4aVX3Vy5
	 WiT7JA827a8bVfRtIJONabI0iG7cvyjieVq8oPIhVtQNjIKHdxGqq81sBz0JqxS+VnOxD
	 rGLedd9kZotJtZPpS8Vl4WrFdSTY4EcVuiazv7wnMqSqUUziwHnH7aTpk11IWYQtpEm9N
	 ed6CMpQOQTOFNvioQkwHF92+fmsnhrLE0chxW8+2hankLaaDQHWpxjSc3MDQn2WaYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506029;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qMJX4K0YJlF/nVD4XJCzuPNkNmP2kCdrvnbJQ9LbnPw=;
	b=OcAPhMiXwG1CdRtA82vCuG/UHFEr74nmFgH4077SjXOZ2MZWvaPZYHMArl2F9G27Kb5W
	 InkAPZ6jhHMupIbtznPHp2XM88cX4Tt+26PLxWmVgA7YDrOKIqiZvqnSFGsXNNjxS7QR0
	 NqPee5yJrP8gbkKnUPEKbTdxuNr6UjOVUqmA5PraAqWFC7emJzApSjlibbVNfmU01QOKb
	 bQm+bgp+pTxZbile2muv36q1hxDnElqEw5+b5ugEycHVZBt/g6VILRWRd5ZUqFvs0Jm7m
	 Z9OGsiqfMlnCTOi9PZn8AolZttbMBPGUGg/60wj9WClADZNkq/7H/LCmOJY5JFWLbFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=okhsunrog.dev;
	spf=pass smtp.mailfrom=okhsunrog.dev;
	dkim=pass header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=egkCoxyz;
	arc=none smtp.remote-ip=51.250.60.162
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE23B606A685;
	Tue, 29 Dec 2026 01:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE23B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=egkCoxyz
Received: from mail-nwsmtp-smtp-production-main-55 (mail-nwsmtp-smtp-production-main-55.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id 5CE54C01A4;
	Tue, 29 Dec 2026 04:00:21 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-55 with ESMTPSA id E0aNXujYjiE0-fqxWmf7g;
	Tue, 29 Dec 2026 04:00:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=okhsunrog.dev;
	s=mail; t=1798506020;
	bh=qMJX4K0YJlF/nVD4XJCzuPNkNmP2kCdrvnbJQ9LbnPw=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=egkCoxyzQY1cMRYBRO8F77io4SRRO2gxSX2dB2olJl0QzXPlCMLtO3ild3gfRHfnY
	 AlnNMKD7z5+OZ3L/cdpy4dWJtiqCDg7z/HzVIWVP1E5M/v/ne98TImR5d99qpqPZ26
	 s32VXhNEJRVFSSUV7YtxQVmddYkmqbAp/UdXjfzU=
Authentication-Results: mail-nwsmtp-smtp-production-main-55; dkim=pass header.i=@okhsunrog.dev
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
Subject: [PATCH nf 2/2] selftests: netfilter: add IPv4 route UID selftest
Date: Tue, 29 Dec 2026 04:00:14 +0300
Message-ID: <20261229010014.897129-3-me@okhsunrog.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229010014.897129-1-me@okhsunrog.dev>
References: <20261229010014.897129-1-me@okhsunrog.dev>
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

Signed-off-by: Danila Gornushko <me@okhsunrog.dev>
---
 .../testing/selftests/net/netfilter/Makefile  |  1 +
 .../selftests/net/netfilter/nft_route_uid.sh  | 92 +++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_route_uid.sh

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index 1bc7f7a75..dd908a2f9 100644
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
diff --git a/tools/testing/selftests/net/netfilter/nft_route_uid.sh b/tools/testing/selftests/net/netfilter/nft_route_uid.sh
new file mode 100755
index 000000000..d3b5248ed
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/nft_route_uid.sh
@@ -0,0 +1,92 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# A mark change in an OUTPUT route chain makes ip_route_me_harder() look up
+# a new route.  The lookup must use the socket UID, not UID 0.
+
+source lib.sh
+
+checktool "nft --version" "run test without nft tool"
+checktool "setpriv --version" "run test without setpriv"
+checktool "ping -V" "run test without ping"
+
+trap cleanup_all_ns EXIT
+
+setup_ns ns
+
+nft_ns()
+{
+	ip netns exec "$ns" nft "$@"
+}
+
+fail()
+{
+	echo "FAIL: $*"
+	exit $ksft_fail
+}
+
+ip -n "$ns" link add app0 type dummy
+ip -n "$ns" link set app0 up
+ip -n "$ns" link add root0 type dummy
+ip -n "$ns" link set root0 up
+ip -n "$ns" addr add 192.0.2.1/32 dev app0
+ip -n "$ns" route add 198.51.100.1/32 dev app0 src 192.0.2.1
+ip -n "$ns" route add 198.51.100.1/32 dev root0 table 100
+ip -n "$ns" rule add pref 100 uidrange 0-0 lookup 100
+ip netns exec "$ns" sh -c "echo '0 65535' > /proc/sys/net/ipv4/ping_group_range"
+
+nft_ns 'add table ip test'
+nft_ns 'add chain ip test output { type route hook output priority mangle; }'
+nft_ns 'add chain ip test post { type filter hook postrouting priority filter; }'
+nft_ns 'add rule ip test post ip daddr 198.51.100.1 oifname "app0" counter'
+nft_ns 'add rule ip test post ip daddr 198.51.100.1 oifname "root0" counter'
+
+probe()
+{
+	local uid="$1"
+	local rc=0
+
+	# Dummy devices have no peer.  Only the outgoing echo request matters.
+	ip netns exec "$ns" setpriv --reuid="$uid" --regid="$uid" --clear-groups \
+		ping -4 -n -c 1 -W 1 198.51.100.1 >/dev/null || rc=$?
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

