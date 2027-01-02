Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850984;
	b=R34uFSC3X8gN0yRhFPwMLj4FWuvYi30jcm3jYpZPAWH4B8Jvp/QM6Qr7Wb/nTyw7e8Ny
	 URPzRtrdKAJBPjWFAOR9YV4E9w7N8TrI360gVtv5Jel6RPB59pFLSuEW+SM0Op1fGevEc
	 Tq4BFBQF2OThoITAQcTJVm2LejHHTRe7c9Eq5izhyZ/Z8azHy0myWpXRIWfpbz5Txc9/O
	 b8Qfc9L+ezFZRSOABopM0SzneMOxSwRtnRA28DGq1pAw+YuwifGyzL990pTPJd4rv/jUi
	 U86XQo19mZ40Zf/gb0tdn5ssay3Q3B6B/ZwIPA/C2S2WaE9Mo6RriBlbA6/+RpWiQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850984;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MWS/vx1xjKvbsf5HsQAJPK090hCxP2uAyrQ+PK0+Fio=;
	b=5r6l417UaXKsNQ4t3SBTwU7wW+1QvA+0cP+q4C+BzfKlmQE3YjVhIm81PYj54KOB+Pri
	 RonrkBwp+wnfho0ZKn0XA0eA6QdiK82ANucVynFefjWbu+fnSE4z8opkBiFEb+5XK1j6c
	 MnD2685MR1XBs/rNJNwyyDmK4024YEILSzPrRkrinJwI7l35OHpEhfUkpiA23ZMFOov8L
	 qxRjAiJjL03zdBugUAHLXyuCnlubanqCgGYGOmkXiRo77yK8FbqCZNNh5r9sSHRYHtz7E
	 31yTw1NbTc+Ob2s/RI5HxOvbEto8UcMSLlGLZqbQ62WP+7TCS+W3hRAfPvAANZ5/JTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=r1ch.net;
	spf=pass smtp.mailfrom=r1ch.net;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ED0606A683
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 00:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ED0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=r1ch.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=r1ch.net
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56bf0629c1so1469073966b.1
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 16:49:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798850982; x=1799455782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MWS/vx1xjKvbsf5HsQAJPK090hCxP2uAyrQ+PK0+Fio=;
        b=qY6kWojqbYWFnENBnGcTbW7XJqODPyGAC7KHH3weP0S9djlow7QN3KMzwM0E+2rxZU
         G4wJzRLyZRI4rc1uDPLzWFu/e8WG1LrZomKNRM42LatPj2+efYfkUcmsNNALivh9UQDu
         6vbji9WPL0K3Ga7rSV0h79aNGpiKnmO4yImruDHhCOx1vJj1RR0hnC7+nZbHbteTciT7
         SXez7VT+SJXLk7k1IMH6936nQk1f0gKHKCMfxPOL/e9q3QxtgYpPmn5Ak4nNqAwhGO2O
         aQPEWbKLlqFh2ETA+EcduhEQqn1Znfk815weLfgu2ns/ZjpWJK23z800v3hHgwdj4lRJ
         +fIA==
X-Gm-Message-State: AB4q+uFPPtyz4NbA193rj4DXOg3hYHYrF0RX9iYuAvp/hACBjL01N0lx
	Ftbd41I9PIyx111I4a530DL0JvZ4PMa9aKX9kensJmmvaudwnh3g9xpi4gCqhkj/kI+2Js4edo2
	4QsmCoqc=
X-Gm-Gg: AZFdTZcwfg9emUQcO8b9W+1p8wI9t2OZCtFinVQcBfrbbRBcGhD64HzxzggxbKQCnPg
	nowRkV5g3xM+fwxOia07vnlP/3JyJ93FZhGw7oNzayT5SB40MoeIIRGahvmrgZoBw3i0s7TtKx3
	Q1NGz5GLaiwEKKdZXywyDb4pVuMHH20Fu0vV6HdKBukEFFaZIVY1HS0tx3urrxat5l99hvzb5bW
	Xo/sFhj6NO0U7tIeueKrGlGtzkbVMLgYViCwGzo7F1RZVIIf2DBGUQ+G3XkEqtv44L4GGbh4Ctx
	jOkA8pHNGdX2B8ZKpWaO8yNfYK0Z9GIKquRfDsQnkkLnyfEE4PSfzjnh8Cs5R6qor3GkfHGUMvB
	A7b1SvURB5exLGCibVGj4mMzPtK/IhxEPGQaGEdKfts1g/s+DEaaKiT2s7vn++yqyzWUlrTgr8v
	7NYZEQb9SxnzVOM/ktMG+ZM8frLBu65tFkPI8TKUNnUrJHU5BlwGg6pg/z1YkPbzklhd8oAz/N4
	/EIwPbQdjpmEf8/up6gf48SyV/JFvPylzZhpD6GS0TBXklR1w6NWl3RgNcAbIYHRAuwC76hl+JG
	NrRrLc8Rs1/o1b8nZA4c8b9uZOsMlTuP8l34stFYa8d1ydp/UYMFy7OJzlrzuRDIYljBEXj5AUe
	qf7C7k18frSzrZg8=
X-Received: by 2002:a17:906:c142:b0:c52:6c3a:58f2 with SMTP id a640c23a62f3a-c59ea7be753mr2266194266b.7.1798850982360;
        Fri, 01 Jan 2027 16:49:42 -0800 (PST)
Received: from DESKTOP-0G40N41.localdomain (81-204-149-92.fixed.kpn.net. [81.204.149.92])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm1235493766b.30.2027.01.01.16.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:49:41 -0800 (PST)
From: Richard Stanway <linux@r1ch.net>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	linus.luessing@c0d3.blue,
	Richard Stanway <linux@r1ch.net>
Subject: [PATCH nf 3/3] selftests: netfilter: add test for ICMPv6 MRD conntrack state
Date: Sat,  2 Jan 2027 01:49:20 +0100
Message-ID: <20270102004920.441300-4-linux@r1ch.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102004920.441300-1-linux@r1ch.net>
References: <20270102004920.441300-1-linux@r1ch.net>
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

Multicast Router Solicitations and Terminations (RFC 4286) are only
4 bytes long, which conntrack used to treat as truncated packets.

Send 4 byte ICMPv6 messages through a veth pair and check that
Solicitations and Terminations are UNTRACKED, that they are INVALID if
the checksum is wrong, and that other message types of this length are
still INVALID.

On a kernel without the fixes for these messages, two checks fail:

  FAIL: Multicast Router Solicitation is not untracked
  FAIL: Multicast Router Termination is not untracked

Written with the help of an AI assistant (Claude).

Signed-off-by: Richard Stanway <linux@r1ch.net>
---
 .../testing/selftests/net/netfilter/Makefile  |   1 +
 .../net/netfilter/conntrack_icmpv6_mrd.sh     | 126 ++++++++++++++++++
 2 files changed, 127 insertions(+)
 create mode 100755 tools/testing/selftests/net/netfilter/conntrack_icmpv6_mrd.sh

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index 1bc7f7a75..7aa692daa 100644
--- a/tools/testing/selftests/net/netfilter/Makefile
+++ b/tools/testing/selftests/net/netfilter/Makefile
@@ -15,6 +15,7 @@ TEST_PROGS := \
 	conntrack_clash.sh \
 	conntrack_dump_flush.sh \
 	conntrack_icmp_related.sh \
+	conntrack_icmpv6_mrd.sh \
 	conntrack_ipip_mtu.sh \
 	conntrack_resize.sh \
 	conntrack_reverse_clash.sh \
diff --git a/tools/testing/selftests/net/netfilter/conntrack_icmpv6_mrd.sh b/tools/testing/selftests/net/netfilter/conntrack_icmpv6_mrd.sh
new file mode 100755
index 000000000..afee52751
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/conntrack_icmpv6_mrd.sh
@@ -0,0 +1,126 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check conntrack state of ICMPv6 Multicast Router Discovery messages.
+#
+# Multicast Router Solicitations and Terminations (RFC 4286) are only
+# 4 bytes long: type, reserved and checksum.  They must be UNTRACKED,
+# unless the checksum is wrong.  Other ICMPv6 messages that are cut off
+# after the checksum must be INVALID.
+
+source lib.sh
+
+checktool "nft --version" "run test without nft tool"
+checktool "socat -h" "run test without socat"
+
+ret=0
+
+cleanup()
+{
+	cleanup_all_ns
+}
+
+trap cleanup EXIT
+
+setup_ns ns1 ns2
+
+if ! ip link add veth0 netns "$ns1" type veth peer name veth0 netns "$ns2"; then
+	echo "SKIP: Can't create veth device"
+	exit $ksft_skip
+fi
+
+ip -net "$ns1" link set veth0 up
+ip -net "$ns2" link set veth0 up
+ip -net "$ns1" addr add dead:1::1/64 dev veth0 nodad
+ip -net "$ns2" addr add dead:1::2/64 dev veth0 nodad
+# packets sent to this address get a bad checksum
+ip -net "$ns2" addr add dead:1::bad/64 dev veth0 nodad
+
+if ! ip netns exec "$ns1" nft -f - <<EOF
+table ip6 t {
+	chain output {
+		type filter hook output priority 0; policy accept;
+		ip6 daddr dead:1::bad icmpv6 type { 152, 153 } icmpv6 checksum set 0x1
+	}
+}
+EOF
+then
+	echo "SKIP: Could not load nft ruleset"
+	exit $ksft_skip
+fi
+
+if ! ip netns exec "$ns2" nft -f - <<EOF
+table ip6 t {
+	counter untracked { }
+	counter invalid { }
+	counter other { }
+
+	chain prerouting {
+		type filter hook prerouting priority 0; policy accept;
+		ip6 saddr != dead:1::1 accept
+		icmpv6 type { nd-neighbor-solicit, nd-neighbor-advert } accept
+		meta l4proto != icmpv6 accept
+		ct state untracked counter name "untracked" accept
+		ct state invalid counter name "invalid" accept
+		counter name "other"
+	}
+}
+EOF
+then
+	echo "SKIP: Could not load nft ruleset"
+	exit $ksft_skip
+fi
+
+get_counters()
+{
+	local name
+
+	for name in untracked invalid other; do
+		echo -n "$name "
+		ip netns exec "$ns2" nft list counter ip6 t "$name" |
+			sed -n 's/.*packets \([0-9]*\) .*/\1/p'
+	done | xargs
+}
+
+packet_seen()
+{
+	[ "$(get_counters)" != "untracked 0 invalid 0 other 0" ]
+}
+
+# send a 4 byte ICMPv6 message, the kernel fills in the checksum.
+test_msg()
+{
+	local type="$1"
+	local daddr="$2"
+	local state="$3"
+	local msg="$4"
+	local expect="untracked 0 invalid 1 other 0"
+
+	[ "$state" = "untracked" ] && expect="untracked 1 invalid 0 other 0"
+
+	ip netns exec "$ns2" nft reset counters table ip6 t > /dev/null
+
+	# shellcheck disable=SC2059
+	printf "\\x$(printf %x "$type")\0\0\0" |
+		ip netns exec "$ns1" socat -u STDIN "IP6-SENDTO:[$daddr]:58"
+
+	busywait "$BUSYWAIT_TIMEOUT" packet_seen
+
+	if [ "$(get_counters)" = "$expect" ]; then
+		echo "PASS: $msg is $state"
+	else
+		echo "FAIL: $msg is not $state: $(get_counters)"
+		ret=1
+	fi
+}
+
+test_msg 152 dead:1::2 untracked "Multicast Router Solicitation"
+test_msg 153 dead:1::2 untracked "Multicast Router Termination"
+test_msg 152 dead:1::bad invalid "Multicast Router Solicitation with bad checksum"
+test_msg 153 dead:1::bad invalid "Multicast Router Termination with bad checksum"
+test_msg 151 dead:1::2 invalid "truncated Multicast Router Advertisement"
+test_msg 128 dead:1::2 invalid "truncated echo request"
+test_msg 131 dead:1::2 invalid "truncated MLD report"
+test_msg 133 dead:1::2 invalid "truncated router solicitation"
+
+exit $ret
-- 
2.47.3

