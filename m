Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439229;
	b=ofygNCvf589QeikmY2y0p8Pugcaj2bz4CaRmAS22he9zDKXz2z4VThbEp2fK7zzUgqb7
	 HgJf1ej+EHT19F/cVVTL4EgiAK3K3ZQF9BJSQkFmQG+IIyiooj5fUIiKcFIkhm6vGJB9U
	 yitovWQdTWqI6OQShFOzVhZRuia3Gph0P/VUt3h9Glxrzuoi1iuM243XvcB0p2GX4ZAmq
	 CaXuY/XNWYYxsTKheI1MEABtOOVMYTF7XssL/GNHnb6i2D3ZxeDJO1CuBH8tX2Y16yRkP
	 1QqgqyHiOGGfhRlkigepmNJzTwYqeLhPc27r5atBH7IN+Tzp7k48Fy+ZDAhpcEIQsEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439229;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BpskJN80QBztJr0AJXu0rT2IiwG7c8oi3K/rWxuYx1M=;
	b=LNNrPmjeW3Kni6LMjcqM7zcJ/d8EV57leLiZXwF+nUu4oM+1LcodMSNE180GYBXI5Oat
	 LcppqshzJT+LX043dpKX6/o96jIwvTNP8LlfPSOeUuFDH9X4vjBwzadUgM4irdtVB3Lyk
	 16iZYZujja+cmM+QVyirxk2LrxyMwiKI1XNQPpxqfS7VircoP+MSqypBWRHfprhX7HtmD
	 bqfTrLDDXVNC29WUa62tLUmfsrdlPrDSkSek7qSacKZ4JXlkl8ggiIsK+zvEdY9zocAPN
	 nxvKubZ2SGoXFsVVFJCYjJkiO88SJCtOugFbZQ9aFAzqvUTZM12EllgMcj0JKm10fKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq6LC8pO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E06606A334;
	Wed, 16 Dec 2026 16:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq6LC8pO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797439229;
	b=oEl0wgBXnBlkaPJDkU/ovYh842tNWxVt4MQd5bdNTAp+BSWigCQWObn34V/dVsgMCFE1
	 k+mCcc/MADhe3uH0EanDQgZuGmEpzhoQdCzUkElI4om29GH3ardlwdOmzfReM0bpSLajg
	 gG5uUgKYVrk08TeFqUcRFtRcdSz+rJ1zO/yR7XPbl/RMH6CDefyWny1t/u5YX9IX58KcZ
	 /cEtPpcA2Pp2YZFsW9W0iPT0goE+M5klT+1Y564IJMDJ7wD/70zKUF6ir6s8hQClTiKqx
	 SZeD0dglV+yXkSUhp/dahVJKKNW3orJDvWDx4ZXBNqDzirQdiTYWM8Z/xaV49RnN6FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797439229;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BpskJN80QBztJr0AJXu0rT2IiwG7c8oi3K/rWxuYx1M=;
	b=mNyfGg9uxhtmNkfEXyShnJuzk6xcLng1P50JQVkIcuPrvpwToMPFEM7P9Z+Bxq3FMBAL
	 //7/d8De8ybDaIALAcnC9CQXOejjpSfQpfnfxg+YUPUjKfmvQkK5arzdUHPg1nAKAQ3SA
	 ldzeYoy35h3yEqBKvzG5B3WfVNa5m8vVcOiIWhQxhM5Ci9LQ81CAppwXejyrA5yRSsBnW
	 VGCeW1x9oSJVrbIh4UHYPWwvuoSIep6oybl7TXgZJzxeiQxxclDEukJmKO1gqoiCNGF/u
	 zb6gDj/qin3Oat3DnTs7UXs6UekdEUumYDB+hmarktMTyHoX6TKf0tL8nY7d14sUFJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50B6C1F00936;
	Wed, 16 Dec 2026 16:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439229;
	bh=BpskJN80QBztJr0AJXu0rT2IiwG7c8oi3K/rWxuYx1M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nq6LC8pO3vM5cUXraZyukoGjFX37dmKA7sJlTyULI8eAURIfIlWGZfQ8mp2y7UIu8
	 /g/NfjFytMIuJjdR8hJ6W9ypfcF1StDWH9g7fGd+xKPmBy4nwHuy5jJDpvgTLzEtq/
	 O3x5beceMOZE9TNguwCdpnJI8pJaEWkGKz3EspBzopGFxP2zBrNS8/uB8Royn0VjVZ
	 X9SKUKN7HvNO5NNZFw5E7GV11LXSLjQFHgq/jxngY27sg8VaVJbrduTDgsxrCrvTuF
	 ppqWZh6NpfSOECmfk5BrM+idy0Pjb0ypHBiDNDXQ6Y1iM42G3LH8Lkv3liF5DBjjoe
	 UA6Wm3MEqBWxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1C8254818;
	Wed, 16 Dec 2026 16:40:27 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:40:26 +0000
Subject: [PATCH RFC nf v2 2/2] selftests: netfilter: check source MAC
 changes on a bridged flow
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
Message-Id: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-2-8d22e89fbdce@gmail.com>
References: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-0-8d22e89fbdce@gmail.com>
In-Reply-To: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-0-8d22e89fbdce@gmail.com>
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797439226; l=4512;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=UKjf602fQf9fpdwWsgU07Lqtb8KwxwgzwuNeIZI0vdg=;
 b=/9hOx9R5+baVsl93QS2H77APhH/JhXbKBb2vMFYIXhkr2f+69HKkyCihnfFnwyVEJxrmVNCU5
 eQ+ABDNcTS8DhWMz+1Ziy6qDuSGSsdxT8Ri/Qdp8wqHSJn4ZUHu7fiQ
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Route a TCP stream through two bridges and change one bridge address
while the connection is offloaded. Update the peer neighbour entry
to keep the return path working. Check the source MAC on packets at
the receiving endpoint and confirm the stream is still offloaded.

With direct transmit in both directions a stale cached address can
survive the route invalidation that would otherwise mask the bug.
The old address counter keeps advancing on the unpatched kernel.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 tools/testing/selftests/net/netfilter/Makefile     |   1 +
 .../selftests/net/netfilter/nft_flowtable_mac.sh   | 108 +++++++++++++++++++++
 2 files changed, 109 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index df3c20c90f5d..7c2867e8acf7 100644
--- a/tools/testing/selftests/net/netfilter/Makefile
+++ b/tools/testing/selftests/net/netfilter/Makefile
@@ -30,6 +30,7 @@ TEST_PROGS := \
 	nft_fib.sh \
 	nft_fib_nexthop.sh \
 	nft_flowtable.sh \
+	nft_flowtable_mac.sh \
 	nft_interface_stress.sh \
 	nft_meta.sh \
 	nft_nat.sh \
diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable_mac.sh b/tools/testing/selftests/net/netfilter/nft_flowtable_mac.sh
new file mode 100755
index 000000000000..f30085d2d26e
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable_mac.sh
@@ -0,0 +1,108 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Both directions must use direct transmit. Otherwise a cached dst in
+# the opposite direction can invalidate the flow on a route change.
+#
+# ns1:eth0 --- port1/br1 --- router --- br2/port2 --- eth0:ns2
+
+source lib.sh
+
+checktool "nft --version" "run test without nft"
+checktool "socat -h" "run test without socat"
+checktool "conntrack -V" "run test without conntrack"
+
+old=02:00:00:10:00:01
+new=02:00:00:10:00:02
+
+setup_ns ns1 ns2 router || exit $?
+trap cleanup_all_ns EXIT
+
+setup_link()
+{
+	local ns=$1 i=$2 mac=$3
+
+	ip link add "port$i" netns "$router" type veth peer name eth0 \
+		netns "$ns"
+	ip -n "$ns" link set eth0 up
+	ip -n "$ns" addr add "10.0.$i.2/24" dev eth0
+	ip -n "$ns" route add default via "10.0.$i.1"
+	ip -n "$router" link add "br$i" address "$mac" type bridge
+	ip -n "$router" link set "port$i" master "br$i"
+	ip -n "$router" link set "port$i" up
+	ip -n "$router" addr add "10.0.$i.1/24" dev "br$i"
+	ip -n "$router" link set "br$i" up
+}
+
+offloaded()
+{
+	ip netns exec "$router" conntrack -L -p tcp --dport 12345 2>/dev/null |
+		grep -q '\[OFFLOAD\]'
+}
+
+packets()
+{
+	ip netns exec "$ns1" nft list counter ip test "$1" |
+		awk '/packets/ { print $2 }'
+}
+
+set -e
+setup_link "$ns1" 1 "$old"
+setup_link "$ns2" 2 02:00:00:20:00:01
+ip netns exec "$router" sysctl -qw net.ipv4.ip_forward=1
+ip netns exec "$ns1" ping -c 1 -W 2 10.0.2.2 >/dev/null
+
+ip netns exec "$router" nft -f - <<RULES
+table ip test {
+	flowtable ft {
+		hook ingress priority 0
+		devices = { port1, port2 }
+	}
+	chain transit {
+		type filter hook forward priority 0
+		meta l4proto tcp flow add @ft
+	}
+}
+RULES
+
+ip netns exec "$ns1" nft -f - <<RULES
+table ip test {
+	counter before {}
+	counter after {}
+	chain input {
+		type filter hook input priority 0
+		tcp dport 12345 ether saddr $old counter name before
+		tcp dport 12345 ether saddr $new counter name after
+	}
+}
+RULES
+
+ip netns exec "$ns1" socat -u TCP4-LISTEN:12345 OPEN:/dev/null &
+wait_local_port_listen "$ns1" 12345 tcp
+ip netns exec "$ns2" bash -c '
+	exec 3>/dev/tcp/10.0.1.2/12345 || exit 1
+	while printf "%4096s" x >&3; do sleep 0.05; done
+' &
+
+if ! slowwait 5 offloaded ||
+   ! slowwait_for_counter 5 5 packets before >/dev/null; then
+	echo "FAIL: no offloaded traffic with the initial source MAC"
+	exit 1
+fi
+
+ip -n "$router" link set br1 address "$new"
+ip -n "$ns1" neigh replace 10.0.1.1 lladdr "$new" nud permanent dev eth0
+
+if ! slowwait_for_counter 5 5 packets after >/dev/null ||
+   ! slowwait 5 offloaded; then
+	echo "FAIL: no offloaded traffic with the new source MAC"
+	exit 1
+fi
+
+last=$(packets before)
+if ! slowwait_for_counter 5 5 packets after >/dev/null ||
+   [ "$(packets before)" != "$last" ]; then
+	echo "FAIL: stale source MAC after flow replacement"
+	exit 1
+fi
+echo "PASS: offloaded TCP flow uses the new bridge source MAC"

-- 
2.53.0


