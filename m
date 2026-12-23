Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014561;
	b=PaBwo/a1qXg7Gvf1+e6Mw/yK8n3UvvQnJTbEHAYG9J6jjLIX5qAq8jR/IqnK5CWEf19x
	 SXQMSRPkieagxzIye00BwsfdyWKjQbJC6H6WwXaIAP8S2YqHXHi/LePC464vM2BC9GhsG
	 9baOdISLzgumhORuwqEk0ePA/kYif7lziM0rlB87t9LQOhw3OT98hMWq9fdoUqmJIqBFx
	 hbOf5NOx5crnzyvCcbQiOQFX71Hlegr2dx5awxGaayZCfvxu422a56DQNZAffFRe0bAUn
	 OnVkheTKAUrwaaSA+eyJmHeStDG5/pL/sh991zg1DXXjF9V9T4Zwu9yPsY+2TbS4rdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014561;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5gYoqD2/Bq3BmUxCazKQ7YYwdIA9pAYto6usO3+RiVY=;
	b=OezOi8gNj22j3xL6xr8R1IGFz+ONFzvH+QIKNlCsKGO1ftyVLfqoIcPL4hc+AL6kEfyT
	 pvt8Zjy6+MqeyTscaGjRxNDTLTVaSBSCOqFFjjuAEOg8goWtrnmOWwly88I3EPNYJT0iE
	 6OZikOEy8Bns+IiFgQ3m5WGumI7hgZ95+LNZQ95cWV41LmuEGwIiBHWm2HQWAdJQ5+QRT
	 bEFYU3pfhsms6PKheL8ClK1U9ctgAYGsEhzKivxOXKfxnZfZL95Xlk31bgvl9Bvhthbi+
	 0tzBf+x8wG6LJt9sagqcs9MqmQBr4PYGRrdgdIyRCLTYqO1PoFj/e9pPRKBX4xsm7JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7p2ihEq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFDD606A337;
	Wed, 23 Dec 2026 08:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7p2ihEq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798014560;
	b=g7bA7nGropfDOc/VbPdRcVFCbSLvkPNgOy82uKJHVjnVNe9WSxXyAYNnvW06A0y8gc+x
	 UmaricaA7/WtmFvPs4zNX8F69GKpRTjQ61ifdMs8YGbUnr5PQjmRxg3UnQLk2O53KASMe
	 a9yKULoPNJjg0Y5Utm3v0zxNO7TpE9mQZheDTswtsfku0qtvIDctFB2vn4EosWLcO5XDV
	 iju/lrSu/w9b0Ny4nQH/c2nikQy2ww9xMjd0BEIY5MYZ1NuL8PKzi6U6rU8VOGiRwRcvx
	 T/mv+h/Vow+aeWZGqAdzHzLWGAlfq4PmePUcppvrXzq2t0/HtCPKEx6xL+uUGC1QYzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014560;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5gYoqD2/Bq3BmUxCazKQ7YYwdIA9pAYto6usO3+RiVY=;
	b=iFAkerWizUh0DpweG8vC/4zJCgHL09MXTtDZyqH4PWDg6GpMxlf7w9meYFYZ5yBI07NS
	 LW4WpUPJp84the1wgnKYdz0RGpGifqYmcp7H03iOPlXgAsj+zkyZw2CegLa/AwyKzk9/9
	 WGQSgVpYpFZ9JESGUMmI656AwtZ/JEkhrJ0KtGqxIF/r/5T7KgZXccA3l+D1Nooei9WCh
	 DQSEYkMPs7AI1fk6VK355iAbqzGDOB3GoBm4pJVY6xWJz+9rUSlOB4K/3xTX0t8jDZkJY
	 rBO9C0/qAW6MwruJE0KpCJ2dl7L2ndtLCOTzYN/r4/5MFtIfJi7t1/grYxUKqBIiBjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19D631F000DC;
	Wed, 23 Dec 2026 08:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014560;
	bh=5gYoqD2/Bq3BmUxCazKQ7YYwdIA9pAYto6usO3+RiVY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W7p2ihEqzixkHG/X027jdbdjMkmHFBzetEPLibya/7m/Bkhm+cbfoB5DDKBVOdiZ7
	 9i702XxaWSPDqKF7CieISdLDafUgXSdiS5+Ox4KFOT91uT3VunUYs1tOXlBUvPCyKC
	 7heufhMMdluq5fvsrycwNZ8eq9hSkqoVtPtv/8pwvJ548oe3blM0wlylzssgHcr3YU
	 oL9+B8gFsDrRdyALWN81j+4QK4l+koM4SwuuC3Kr/YCf70g4UZAuniVPAQ1RrzyN2h
	 8oK82yAfUAi3L2aFQVveS5bBNAYIntVFJco9qgYUWWh5vb959JtKRz10bOGpgWqrKc
	 p1Az/LxPJH/DA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F85356E96;
	Wed, 23 Dec 2026 08:29:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 08:29:16 +0000
Subject: [PATCH RFC nf-next v5 2/2] selftests: netfilter: check source MAC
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
Message-Id: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-2-e66747d525dc@gmail.com>
References: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-0-e66747d525dc@gmail.com>
In-Reply-To: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-0-e66747d525dc@gmail.com>
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798014558; l=5978;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=sGxbb72SpMd1ncu9pySTbdyga7C6GtwuTBVYLcKxh88=;
 b=kZkR/W0jsVt4lrSrGIJWdjgWnnr6CWyOaHKlNAqr88+nUxqwoDxZJSiiLqQR4YGAkzTBnPJPi
 AnfP2t//2m1COtwIGdhZ8yBMCHBlvtGlr0qReiAW4iWrFwVuHInuMGJ
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Add the bridged source address regression to nft_flowtable.sh. Route a
TCP stream through two bridges and change one bridge address while the
connection is offloaded. Update the peer neighbour entry, then check
the Ethernet source address at the receiver and the forwarding counter
on the router. Both directions use direct transmit so a cached dst in
the opposite direction cannot conceal the bug.

Repeat the test with a VLAN upper on the bridge. The VLAN device
supplies the source address in this case.

The old source address counter continues growing on the unpatched
kernel. It stops with the fix, while the new address counter grows.
Use the existing test script and avoid a conntrack userspace dependency.
Record skip and failure status and let the remaining subtests run.
OpenAI Codex (GPT-6) assisted with the test and QEMU runs.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../selftests/net/netfilter/nft_flowtable.sh       | 152 +++++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947..9378254f4fd5 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -29,6 +29,158 @@ log_netns=$(sysctl -n net.netfilter.nf_log_all_netns)
 checktool "nft --version" "run test without nft tool"
 checktool "socat -h" "run test without socat"
 
+# Both paths must use direct transmit. A cached dst in the opposite
+# direction could otherwise invalidate the flow on a route change.
+test_bridge_source_mac()
+(
+	set -e
+	local client_dev=eth0 router_dev=br1
+	local vlan=$1
+	local old=02:00:00:10:00:01
+	local new=02:00:00:10:00:02
+
+	if [ "$vlan" = vlan ]; then
+		client_dev=vlan10
+		router_dev=br1.10
+	fi
+
+	local client="" server="" router=""
+	setup_ns client server router || exit $?
+	trap cleanup_all_ns EXIT
+
+	skip()
+	{
+		echo "SKIP: $*"
+		exit "$ksft_skip"
+	}
+
+	setup_link()
+	{
+		local ns=$1 i=$2 mac=$3
+		local upper=br$i bridge_mac=$3
+
+		ip link add "port$i" netns "$router" type veth peer name eth0 \
+			netns "$ns" || skip "cannot create veth pair"
+		ip -n "$ns" link set eth0 up
+		if [ "$vlan" = vlan ]; then
+			ip -n "$ns" link add link eth0 name vlan10 type vlan id 10 ||
+				skip "cannot create VLAN"
+			ip -n "$ns" link set vlan10 up
+			bridge_mac=02:00:00:30:00:0$i
+			upper=br$i.10
+		fi
+		ip -n "$ns" addr add "10.0.$i.2/24" dev "$client_dev"
+		ip -n "$ns" route add default via "10.0.$i.1"
+		ip -n "$router" link add "br$i" address "$bridge_mac" type bridge ||
+			skip "cannot create bridge"
+		ip -n "$router" link set "port$i" master "br$i"
+		ip -n "$router" link set "port$i" up
+		ip -n "$router" link set "br$i" up
+		if [ "$vlan" = vlan ]; then
+			ip -n "$router" link add link "br$i" name "$upper" \
+				address "$mac" type vlan id 10
+			ip -n "$router" link set "$upper" up
+		fi
+		ip -n "$router" addr add "10.0.$i.1/24" dev "$upper"
+	}
+
+	packets()
+	{
+		ip netns exec "$client" nft list counter ip test "$1" |
+			awk '/packets/ { print $2 }'
+	}
+
+	setup_link "$client" 1 "$old"
+	setup_link "$server" 2 02:00:00:20:00:01
+	ip netns exec "$router" sysctl -qw net.ipv4.ip_forward=1
+	ip netns exec "$client" ping -c 1 -W 2 10.0.2.2 >/dev/null
+
+	ip netns exec "$router" nft -f - <<-RULES || skip "cannot set up flowtable"
+	table ip test {
+		counter slow {}
+		flowtable ft {
+			hook ingress priority 0
+			devices = { port1, port2 }
+		}
+		chain transit {
+			type filter hook forward priority 0
+			meta l4proto tcp counter name slow flow add @ft
+		}
+	}
+	RULES
+
+	ip netns exec "$client" nft -f - <<-RULES || skip "cannot set up MAC counters"
+	table ip test {
+		counter before {}
+		counter after {}
+		chain input {
+			type filter hook input priority 0
+			tcp dport 12345 ether saddr $old counter name before
+			tcp dport 12345 ether saddr $new counter name after
+		}
+	}
+	RULES
+
+	ip netns exec "$client" socat -u TCP4-LISTEN:12345 OPEN:/dev/null &
+	wait_local_port_listen "$client" 12345 tcp
+	ip netns exec "$server" sh -c '
+		while printf "%4096s" x; do sleep 0.05; done
+	' | ip netns exec "$server" socat -u STDIN TCP4:10.0.1.2:12345 &
+
+	# shellcheck disable=SC2329 # called by the wait helper
+	slow_packets()
+	{
+		ip netns exec "$router" nft list counter ip test slow |
+			awk '/packets/ { print $2 }'
+	}
+
+	# A growing receiver counter with no new forwarded packets in the
+	# slow path demonstrates offload without relying on conntrack-tools.
+	# shellcheck disable=SC2329 # called by the wait helper
+	offloaded()
+	{
+		local start
+
+		start=$(slow_packets) || return 1
+		[ -n "$start" ] &&
+			slowwait_for_counter 2 5 packets "$1" >/dev/null &&
+			[ "$(slow_packets)" = "$start" ]
+	}
+
+	if ! slowwait 10 offloaded before; then
+		echo "FAIL: no offloaded traffic with the initial source MAC"
+		exit 1
+	fi
+
+	ip -n "$router" link set "$router_dev" address "$new"
+	ip -n "$client" neigh replace 10.0.1.1 lladdr "$new" nud permanent dev "$client_dev"
+
+	if ! slowwait 10 offloaded after; then
+		echo "FAIL: no offloaded traffic with the new source MAC"
+		exit 1
+	fi
+
+	last=$(packets before)
+	if ! slowwait_for_counter 5 5 packets after >/dev/null ||
+	   [ "$(packets before)" != "$last" ]; then
+		echo "FAIL: stale source MAC after flow replacement"
+		exit 1
+	fi
+	echo "PASS: offloaded TCP flow uses the new $router_dev source MAC"
+)
+
+if [ "$#" -eq 0 ]; then
+	for mode in bridge vlan; do
+		test_bridge_source_mac "$mode"
+		rc=$?
+		if [ "$rc" -eq "$ksft_skip" ]; then
+			[ "$ret" -eq 0 ] && ret=$rc
+		elif [ "$rc" -ne 0 ]; then
+			ret=$rc
+		fi
+	done
+fi
+
 setup_ns ns1 ns2 nsr1 nsr2
 
 cleanup() {

-- 
2.53.0


