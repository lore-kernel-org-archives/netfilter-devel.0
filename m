Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654137;
	b=RBfF7/jlWlr3zC/qHrqRExKKHXfeQOtPe2tMtVvDNT/KHt0mBJasq4MiDwW7SKfSRAwO
	 EsDJ3vG1UMgwuMijubteUHxhn7js94oMtM8+KKzZjyKdetmQusrF5xKpiw+TeROmNanxo
	 1/isFxORUqj8tJJ6AEZ9sAcsLLog/8CIiuS64XfN2bkUkkI/TIvrouLYufncCRAfoa4kU
	 ZFiUfHrFsojYqMsB4TMxSLkqchnBe1IbleOh49EmC+k7FAwTWf8R/JMibZaxfsSSPhj4d
	 VldhWCiqJ3FDrrYlc9n1I3ydPsGmpY5d2uMVXVGt+KKpKMTiqWlTFB11w2JTUgvtoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654137;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=w8lYZEHiQdYtjt3fOEYebyq13F5thFBNsDajYGAwzuI=;
	b=WAjIXXEf6EpsSLSg1zH30c1fqO7ewJDIDjTpwjVB6XtXomH2ibvspKZGnMZPaZfohcm1
	 F21tr4RaQ97h7ltQHQ7LO+efWDG9SZI2+6UezEgswDBgZhNDZjK/3MGN99I8wQ6r+moy+
	 yupIXOb8W9CpD84QAP61+Z6P9ZKrj0Nqwsp8n5EsVwlZ4cP7EpC5zmOGbIDm8InqtrEGj
	 6YPQXHeJe24s5m4eaAHmiIey2LOL1ucecc1SUYakYTPY0Pp3rx/OM5r3QPeAg64qN11Cn
	 AHpGAsy+WxKlm0nSslxO1M0VKVpLAlEdFekSOIfbeaDfzY8m2kqVnPzeHHLJl6ZOs6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b="MN8JG/ly";
	arc=none smtp.remote-ip=93.77.172.5
Received: from forwardcorp2e.mail.yandex.net (forwardcorp2e.mail.yandex.net [93.77.172.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F6B606A684;
	Wed, 30 Dec 2026 18:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F6B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=MN8JG/ly
Received: from mail-nwsmtp-smtp-corp-main-80 (mail-nwsmtp-smtp-corp-main-80.yp-c.yandex.net)
	by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id 009C0C01E7;
	Wed, 30 Dec 2026 21:08:55 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-80 with ESMTPSA id r8swLg1YA8c0-VaWsmNrn;
	Wed, 30 Dec 2026 21:08:54 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654134;
	bh=w8lYZEHiQdYtjt3fOEYebyq13F5thFBNsDajYGAwzuI=;
	h=Cc:Message-Id:To:From:Date:Subject;
	b=MN8JG/lyjQwItWB3nCaPhWm5YX6JY6nont6+cSV5s4f4d43Z96ZsBp+9Vimcjxjjo
	 Dokw+v3XMvKSBQo6Dp4nmUhgYGGDHUaLFui61Y8vCo8pzZ8acL+CglWsif4CqZOoeG
	 HAht4XqoM+APn/yVjAQW4taXwu8JABksSCYX8mjA=
Authentication-Results: mail-nwsmtp-smtp-corp-main-80; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 30 Dec 2026 21:08:41 +0300
Subject: [PATCH 6.12] selftests: net: move wait_local_port_listen to lib.sh
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-b4-stable-6-12-selftests-netfilter-v1-1-7a1683345253@yandex-team.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNzQrCMBAGX6Xs2ZVmU+LPq4iHpv2ikRAlG0Uof
 XejHmcOMwspSoTSsVuo4BU13nMDs+louo75Ao5zY5JenBHbsx9Y6+gT2LERVqRQoVU5o4aYKgr
 LwQ4yY2fdHtRCj4IQ37/JidzWCJ3/Vp/+hql++7SuH9/PkjKMAAAA
X-Change-ID: 20261230-b4-stable-6-12-selftests-netfilter-29342de7368e
To: stable@vger.kernel.org
Cc: Hangbin Liu <liuhangbin@gmail.com>, Florian Westphal <fw@strlen.de>, 
 netdev@vger.kernel.org, netfilter-devel@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

From: Hangbin Liu <liuhangbin@gmail.com>

[ Upstream commit d9d836bfa5e6e255c411733b4b1ce7a1f8346c54 ]

The function wait_local_port_listen() is the only function defined in
net_helper.sh. Since some tests source both lib.sh and net_helper.sh,
we can simplify the setup by moving wait_local_port_listen() to lib.sh.

With this change, net_helper.sh becomes redundant and can be removed.

Signed-off-by: Hangbin Liu <liuhangbin@gmail.com>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20250526014600.9128-1-liuhangbin@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

[6.12: Remove the net_helper.sh import from netcons_basic.sh instead of
lib_netcons.sh. Omit the hunk for the absent busy_poll_test.sh.]

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
Please apply the attached backport to 6.12.y so nf_nat_edemux.sh can
wait for the socat listener on TCP port 5201 before connecting.

Already backported in Linux 6.12.54

  selftests: netfilter: query conntrack state to check for port clash resolution
  upstream e84945bdc619 -> 6.12.y a794af484367

The backport added a call to wait_local_port_listen(). Upstream had
already moved that helper into net/lib.sh, which the test loads through
net/netfilter/lib.sh. On 6.12.y the helper is still in net_helper.sh,
so the client can race the listener.

Running the imports and wait call in isolation on 6.12.124 reproduced
the following error.

  nf_nat_edemux.sh: line 75: wait_local_port_listen: command not found

Missing upstream prerequisite for 6.12.y

  upstream d9d836bfa5e6e255c411733b4b1ce7a1f8346c54
  selftests: net: move wait_local_port_listen to lib.sh

This move is already in v6.18. It also makes the helper available to
amt.sh and fcnal-test.sh, which source lib.sh and call the helper.

The backport moves the helper unchanged and updates the imports and
installation lists. It handles netconsole directly in
netcons_basic.sh and omits busy_poll_test.sh, which is absent in 6.12.

All modified shell scripts pass bash -n. In a scripts-only netfilter
install, sourcing lib.sh now exposes the helper. It detected a TCP
listener in a loopback check with the namespace wrapper stubbed out.
The full NAT test skipped at the iptables prerequisite check.
---
 tools/testing/selftests/drivers/net/Makefile       |  1 -
 .../testing/selftests/drivers/net/netcons_basic.sh |  1 -
 .../selftests/drivers/net/netdevsim/peer.sh        |  2 +-
 tools/testing/selftests/net/Makefile               |  2 +-
 .../selftests/net/ipv6_route_update_soft_lockup.sh |  1 -
 tools/testing/selftests/net/lib.sh                 | 21 ++++++++++++++++++
 tools/testing/selftests/net/mptcp/Makefile         |  2 +-
 tools/testing/selftests/net/mptcp/mptcp_lib.sh     |  1 -
 tools/testing/selftests/net/net_helper.sh          | 25 ----------------------
 tools/testing/selftests/net/pmtu.sh                |  1 -
 tools/testing/selftests/net/udpgro.sh              |  2 +-
 tools/testing/selftests/net/udpgro_bench.sh        |  2 +-
 tools/testing/selftests/net/udpgro_frglist.sh      |  2 +-
 tools/testing/selftests/net/udpgro_fwd.sh          |  2 +-
 14 files changed, 28 insertions(+), 37 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/Makefile b/tools/testing/selftests/drivers/net/Makefile
index 39fb97a8c1df2..8bee2e94049b2 100644
--- a/tools/testing/selftests/drivers/net/Makefile
+++ b/tools/testing/selftests/drivers/net/Makefile
@@ -1,7 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 
 TEST_INCLUDES := $(wildcard lib/py/*.py) \
-		 ../../net/net_helper.sh \
 		 ../../net/lib.sh \
 
 TEST_PROGS := \
diff --git a/tools/testing/selftests/drivers/net/netcons_basic.sh b/tools/testing/selftests/drivers/net/netcons_basic.sh
index 06021b2059b71..3c275a9f107e3 100755
--- a/tools/testing/selftests/drivers/net/netcons_basic.sh
+++ b/tools/testing/selftests/drivers/net/netcons_basic.sh
@@ -39,7 +39,6 @@ NSIM_DEV_2_ID=$((512 + RANDOM % 256))
 
 # Used to create and delete namespaces
 source "${SCRIPTDIR}"/../../net/lib.sh
-source "${SCRIPTDIR}"/../../net/net_helper.sh
 
 # Create netdevsim interfaces
 create_ifaces() {
diff --git a/tools/testing/selftests/drivers/net/netdevsim/peer.sh b/tools/testing/selftests/drivers/net/netdevsim/peer.sh
index aed62d9e6c0a4..1bb46ec435d45 100755
--- a/tools/testing/selftests/drivers/net/netdevsim/peer.sh
+++ b/tools/testing/selftests/drivers/net/netdevsim/peer.sh
@@ -1,7 +1,7 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0-only
 
-source ../../../net/net_helper.sh
+source ../../../net/lib.sh
 
 NSIM_DEV_1_ID=$((256 + RANDOM % 256))
 NSIM_DEV_1_SYS=/sys/bus/netdevsim/devices/netdevsim$NSIM_DEV_1_ID
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 2c4b6e404a7c7..0891b19b2340c 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -105,7 +105,7 @@ YNL_GEN_FILES := ncdevmem
 TEST_GEN_FILES += $(YNL_GEN_FILES)
 
 TEST_FILES := settings
-TEST_FILES += in_netns.sh lib.sh net_helper.sh setup_loopback.sh setup_veth.sh
+TEST_FILES += in_netns.sh lib.sh setup_loopback.sh setup_veth.sh
 
 TEST_GEN_FILES += $(patsubst %.c,%.o,$(wildcard *.bpf.c))
 
diff --git a/tools/testing/selftests/net/ipv6_route_update_soft_lockup.sh b/tools/testing/selftests/net/ipv6_route_update_soft_lockup.sh
index a6b2b1f9c641c..c6866e42f95c8 100755
--- a/tools/testing/selftests/net/ipv6_route_update_soft_lockup.sh
+++ b/tools/testing/selftests/net/ipv6_route_update_soft_lockup.sh
@@ -69,7 +69,6 @@
 # which can affect the conditions needed to trigger a soft lockup.
 
 source lib.sh
-source net_helper.sh
 
 TEST_DURATION=300
 ROUTING_TABLE_REFRESH_PERIOD=0.01
diff --git a/tools/testing/selftests/net/lib.sh b/tools/testing/selftests/net/lib.sh
index 32230e3508b99..c456c02c34b60 100644
--- a/tools/testing/selftests/net/lib.sh
+++ b/tools/testing/selftests/net/lib.sh
@@ -154,6 +154,27 @@ slowwait_for_counter()
 	slowwait "$timeout" until_counter_is ">= $((base + delta))" "$@"
 }
 
+wait_local_port_listen()
+{
+	local listener_ns="${1}"
+	local port="${2}"
+	local protocol="${3}"
+	local pattern
+	local i
+
+	pattern=":$(printf "%04X" "${port}") "
+
+	# for tcp protocol additionally check the socket state
+	[ ${protocol} = "tcp" ] && pattern="${pattern}0A"
+	for i in $(seq 10); do
+		if ip netns exec "${listener_ns}" awk '{print $2" "$4}' \
+		   /proc/net/"${protocol}"* | grep -q "${pattern}"; then
+			break
+		fi
+		sleep 0.1
+	done
+}
+
 # Check for existence of tools which are built as part of selftests
 # but may also already exist in $PATH
 check_gen_prog()
diff --git a/tools/testing/selftests/net/mptcp/Makefile b/tools/testing/selftests/net/mptcp/Makefile
index 4524085784df2..4d971caf734d0 100644
--- a/tools/testing/selftests/net/mptcp/Makefile
+++ b/tools/testing/selftests/net/mptcp/Makefile
@@ -12,7 +12,7 @@ TEST_GEN_FILES = mptcp_connect pm_nl_ctl mptcp_sockopt mptcp_inq
 
 TEST_FILES := mptcp_lib.sh settings
 
-TEST_INCLUDES := ../lib.sh ../net_helper.sh
+TEST_INCLUDES := ../lib.sh
 
 EXTRA_CLEAN := *.pcap
 
diff --git a/tools/testing/selftests/net/mptcp/mptcp_lib.sh b/tools/testing/selftests/net/mptcp/mptcp_lib.sh
index 1fa926036cee3..759170e26698f 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_lib.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_lib.sh
@@ -2,7 +2,6 @@
 # SPDX-License-Identifier: GPL-2.0
 
 . "$(dirname "${0}")/../lib.sh"
-. "$(dirname "${0}")/../net_helper.sh"
 
 readonly KSFT_PASS=0
 readonly KSFT_FAIL=1
diff --git a/tools/testing/selftests/net/net_helper.sh b/tools/testing/selftests/net/net_helper.sh
deleted file mode 100644
index 6596fe03c77f4..0000000000000
--- a/tools/testing/selftests/net/net_helper.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-#!/bin/bash
-# SPDX-License-Identifier: GPL-2.0
-#
-# Helper functions
-
-wait_local_port_listen()
-{
-	local listener_ns="${1}"
-	local port="${2}"
-	local protocol="${3}"
-	local pattern
-	local i
-
-	pattern=":$(printf "%04X" "${port}") "
-
-	# for tcp protocol additionally check the socket state
-	[ ${protocol} = "tcp" ] && pattern="${pattern}0A"
-	for i in $(seq 10); do
-		if ip netns exec "${listener_ns}" awk '{print $2" "$4}' \
-		   /proc/net/"${protocol}"* | grep -q "${pattern}"; then
-			break
-		fi
-		sleep 0.1
-	done
-}
diff --git a/tools/testing/selftests/net/pmtu.sh b/tools/testing/selftests/net/pmtu.sh
index 8fd5e46c63990..870386e8f59b6 100755
--- a/tools/testing/selftests/net/pmtu.sh
+++ b/tools/testing/selftests/net/pmtu.sh
@@ -205,7 +205,6 @@
 #	Check that PMTU exceptions are created for both paths.
 
 source lib.sh
-source net_helper.sh
 
 PAUSE_ON_FAIL=no
 VERBOSE=0
diff --git a/tools/testing/selftests/net/udpgro.sh b/tools/testing/selftests/net/udpgro.sh
index 799dbc2b4b01c..b17e032a6d752 100755
--- a/tools/testing/selftests/net/udpgro.sh
+++ b/tools/testing/selftests/net/udpgro.sh
@@ -3,7 +3,7 @@
 #
 # Run a series of udpgro functional tests.
 
-source net_helper.sh
+source lib.sh
 
 readonly PEER_NS="ns-peer-$(mktemp -u XXXXXX)"
 
diff --git a/tools/testing/selftests/net/udpgro_bench.sh b/tools/testing/selftests/net/udpgro_bench.sh
index c51ea90a1395f..acea60b272c6c 100755
--- a/tools/testing/selftests/net/udpgro_bench.sh
+++ b/tools/testing/selftests/net/udpgro_bench.sh
@@ -3,7 +3,7 @@
 #
 # Run a series of udpgro benchmarks
 
-source net_helper.sh
+source lib.sh
 
 readonly PEER_NS="ns-peer-$(mktemp -u XXXXXX)"
 
diff --git a/tools/testing/selftests/net/udpgro_frglist.sh b/tools/testing/selftests/net/udpgro_frglist.sh
index 17404f49cdb68..e0f025521f4c6 100755
--- a/tools/testing/selftests/net/udpgro_frglist.sh
+++ b/tools/testing/selftests/net/udpgro_frglist.sh
@@ -3,7 +3,7 @@
 #
 # Run a series of udpgro benchmarks
 
-source net_helper.sh
+source lib.sh
 
 readonly PEER_NS="ns-peer-$(mktemp -u XXXXXX)"
 
diff --git a/tools/testing/selftests/net/udpgro_fwd.sh b/tools/testing/selftests/net/udpgro_fwd.sh
index 550d8eb3e224c..c4f16ab0d6b48 100755
--- a/tools/testing/selftests/net/udpgro_fwd.sh
+++ b/tools/testing/selftests/net/udpgro_fwd.sh
@@ -1,7 +1,7 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
-source net_helper.sh
+source lib.sh
 
 BPF_FILE="xdp_dummy.bpf.o"
 readonly BASE="ns-$(mktemp -u XXXXXX)"

---
base-commit: 09a2004a91529cb0d1d87b7b0b10c9c344595113
change-id: 20261230-b4-stable-6-12-selftests-netfilter-29342de7368e

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

