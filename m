Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553587;
	b=5ilO8inLrz3AaSUKKt0dOuUiLGYyzCRQ1DHT3QfpMxBLeXVdtLafS+A85GHUWWlfWXvn
	 8F9haGb0bvAt8Qa2vWJp9NgrlEkcm+elYMyzSnhDNBFBkPGvWwvnIo/Th2/1czLKDBLgJ
	 NV9p/SXTfLCkao64eNVM6WS11yiWy3z5nsqun2eEFecU/GDbyRGgoXxhQg4NgWv8fDQmT
	 QPSzdh4XQsJylNOm8KZozLV7a4G6dIWKzq9M3zK76DcnLoTFCFxwloKnBkHWFNPIedG7V
	 dWTlqNd2hcNNOND4TOYLiFezjP7xxcY/aGScmQ1nfpYU2xsHHanMz64kj4KYctCWWIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553587;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=4eM1jpR5AZSPzbogozyC/KJiafsPommT4VK4zO5G5TQ=;
	b=Xoiz1ntlHKiZ622SV1xlT5ZKTsfxLS0vEG3KxbeaXNsZB52WDwTRUDUHigiz0Qi17fix
	 cqsJp4krFFCoVH7lYzXtj9GWj5/6v3wl8WEYqZHkJX0rTVf2nDw999pUxd951wofq4Niq
	 QLFKrklvDatoWjoXqcmUcRlKO7BSyDZSXCJfXE/xm1wkxokAbT5BL8cx5Mp8+WNcXOkVc
	 a3r3jPdgffFMKyfTNKc/wyZoTX8d+An72fdxORxMbpcFtcVN9iHlzuRW0MSWUwatkMqg9
	 xJ1XKphmk0eRc1iFjU1adH8sBQ9YWJJolxnhBK1SPbP9cFlcLrAeGCa6JWlLz+KQ+FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=SfzHEypQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD032606A335;
	Tue, 29 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD032606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=SfzHEypQ
ARC-Seal: i=1; a=rsa-sha256; t=1798553525; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=H+0Y9hQGeZyhHs8JG+Tm3MwJmieV16dc1+4RfUGCI5vnQjd36Je+VGodl+fX/J6zK7AmKbEuhHFXZ8wJrShht+HNhrzMgK2PSIDPGwjPvOBX3Bzq6QFkR99qKAoxegv8q4OmgY7VY67bWyKE8C6gpYSOJzFq8Ip5h9sBe3o+5OY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798553525; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4eM1jpR5AZSPzbogozyC/KJiafsPommT4VK4zO5G5TQ=; 
	b=QTx04VVdc61t73dICRsGznW359V9jGqfjeC9xtU6TBHv/xqVJSxxGw1aNjpo6WHaKyrMrjnYP67+Zhtld2O4Xp4q/Oes3IiG7bix5D+eIpEARcpvQNJwc3iTPXdRwE7oVPnnwBoDsq42vo+sSoYQ2cRZFv14Xt7WaS0WgYIBCg0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=SfzHEypQ7AXkcDuoCb4+gVtVjrsMtldA5EEnpz2Z8lemGclJ+eqF5TmKgLMU/DOCylsUPIgh5hHyc5p9ZJuNVAkKRH6VFEGehoYIR2R/6XRkiGtRiYpk8aNzG7Rs6BIxHh9ziMsjD37qAIC/Ou26sNtjj1ujoLlDpxf0PQ3/sWA=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=4eM1jpR5AZSPzbogozyC/KJiafsPommT4VK4zO5G5TQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798553521651177.06096957920965;
	Tue, 29 Dec 2026 06:12:01 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Oxunjon Ubaydullayev <oxunjonub@gmail.com>
Subject: [PATCH nf 2/2] selftests: netfilter: add a test for nft tcp header writes
Date: Tue, 29 Dec 2026 06:11:57 -0800
Message-ID: <10194e0c849076e81e41dde7818f45f14a0e6902.1798268583.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798268583.git.laveeshb@laveeshbansal.com>
References: <cover.1798268583.git.laveeshb@laveeshbansal.com>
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
X-ZohoMailClient: External

Add a test for nft writes to the TCP header. Writes that keep the data
offset must be applied. Writes that change it must be refused. Checksum
offload is turned off so that a connection only succeeds if the checksum
is right.

Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
 .../testing/selftests/net/netfilter/Makefile  |   1 +
 .../net/netfilter/nft_payload_tcp.sh          | 119 ++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_payload_tcp.sh

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index 1bc7f7a75f1e2..25cfe759d2362 100644
--- a/tools/testing/selftests/net/netfilter/Makefile
+++ b/tools/testing/selftests/net/netfilter/Makefile
@@ -36,6 +36,7 @@ TEST_PROGS := \
 	nft_nat.sh \
 	nft_nat_zones.sh \
 	nft_offload.sh \
+	nft_payload_tcp.sh \
 	nft_queue.sh \
 	nft_synproxy.sh \
 	nft_tproxy_tcp.sh \
diff --git a/tools/testing/selftests/net/netfilter/nft_payload_tcp.sh b/tools/testing/selftests/net/netfilter/nft_payload_tcp.sh
new file mode 100755
index 0000000000000..a618c9157f26e
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/nft_payload_tcp.sh
@@ -0,0 +1,119 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# nft payload writes to the TCP header: writes which keep the data offset
+# are applied, writes which change it are not.
+#
+# ns1 ---- nsr (forward chain, policy drop) ---- ns2
+
+source lib.sh
+
+checktool "nft --version" "run test without nft"
+checktool "socat -V" "run test without socat"
+checktool "ethtool --version" "run test without ethtool"
+
+trap cleanup_all_ns EXIT
+
+setup_ns ns1 ns2 nsr
+
+ip link add veth0 netns "$ns1" type veth peer name veth0 netns "$nsr"
+ip link add veth0 netns "$ns2" type veth peer name veth1 netns "$nsr"
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev veth0
+ip -net "$ns2" addr add 10.0.2.99/24 dev veth0
+ip -net "$nsr" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr" addr add 10.0.2.1/24 dev veth1
+
+# no checksum offload, so that nft has to update the checksum
+for dev in "$ns1 veth0" "$ns2 veth0" "$nsr veth0" "$nsr veth1"; do
+	read -r ns name <<< "$dev"
+	ip -net "$ns" link set "$name" up
+	ip netns exec "$ns" ethtool -K "$name" tx off > /dev/null
+done
+
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns2" route add default via 10.0.2.1
+ip netns exec "$nsr" sysctl -q net.ipv4.ip_forward=1
+
+# SYN with ECE and CWR set, and MSS as the only option (doff 6).  No ECN
+# fallback: a retransmitted SYN without ECE and CWR would hide a bad checksum.
+ip netns exec "$ns1" sysctl -q net.ipv4.tcp_ecn=1 net.ipv4.tcp_ecn_fallback=0 \
+	net.ipv4.tcp_timestamps=0 net.ipv4.tcp_sack=0 \
+	net.ipv4.tcp_window_scaling=0
+
+ip netns exec "$ns2" socat -u TCP4-LISTEN:12345,fork,reuseaddr /dev/null 2> /dev/null &
+wait_local_port_listen "$ns2" 12345 tcp
+
+ret=0
+
+# $1: netns, $2: counter which must have seen a packet
+counted()
+{
+	ip netns exec "$1" nft list counter ip t "$2" | grep -q "packets [1-9]"
+}
+
+# $1: statement, $2: match which ns2 has to see, empty if the write is refused
+check()
+{
+	local stmt="$1"
+	local match="$2"
+	local connected=false
+	local passed=false
+	local syn="tcp dport 12345 tcp flags & (syn|ack) == syn"
+
+	ip netns exec "$nsr" nft -f - <<-EOF || exit 1
+	flush ruleset
+	table ip t {
+		counter before {}
+		counter after {}
+		chain forward {
+			type filter hook forward priority 0; policy drop;
+			$syn counter name before $stmt counter name after accept
+			tcp dport 12345 tcp flags & (syn|ack) != syn accept
+			tcp sport 12345 accept
+		}
+	}
+	EOF
+	[ -z "$match" ] || ip netns exec "$ns2" nft -f - <<-EOF || exit 1
+	flush ruleset
+	table ip t {
+		counter seen {}
+		chain input {
+			type filter hook input priority 0; policy accept;
+			tcp dport 12345 $match counter name seen
+		}
+	}
+	EOF
+
+	ip netns exec "$ns1" socat -u /dev/null \
+		TCP4:10.0.2.99:12345,connect-timeout=2 2> /dev/null && connected=true
+
+	counted "$nsr" after && passed=true
+
+	if [ -n "$match" ]; then
+		if $passed && $connected && counted "$ns2" seen; then
+			echo "PASS: applied: $stmt"
+			return
+		fi
+		echo "FAIL: not applied: $stmt"
+	else
+		if counted "$nsr" before && ! $passed && ! $connected; then
+			echo "PASS: refused: $stmt"
+			return
+		fi
+		echo "FAIL: not refused: $stmt"
+	fi
+	ret=1
+}
+
+check "tcp flags set syn" "tcp flags == syn"
+check "tcp reserved set 1" "tcp reserved 1"
+check "tcp doff set 6" "tcp doff 6"
+# covers doff from an odd offset, writes back what is there
+check "@th,88,16 set 0x0060" "tcp doff 6"
+
+check "tcp doff set 7" ""
+check "@th,96,8 set 0x70" ""
+check "@th,88,16 set 0x0070" ""
+
+exit $ret
-- 
2.43.0

