Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797683377;
	b=PEw3Qin+9zFKonbVt7Hjzqxw7pZlIHHTJ3/aP29yni8xkvLnrbDEHfnNbXuk16wpik+e
	 E3xGa6JNKLrfIfd8/AAdIl43/wcHBlcaCAKwGO3li2VGIWQtO3giI6zYpRKGYu34q313z
	 bIp+gEK/VdLbszLZXuYnVIFwarHDYw7mwufaBOByiru86+4Of6uZiwS80TThojdOhFoSL
	 mpNvUzJpJjQXA5kTGr4am4+hCtsQmvT2o5cAm/Oh1deZsFNbU3xY05wQa06RF37I9FDwT
	 ziPn/TGNZ6qkKn2xKktsh+1HgNIG6nUlKO73VeBUZx6uMx/ox+D101zVI4aORoimEaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683377;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c74Nbb9q9po+JoPT7oiImxHaGsNEfcsT5lTRiQDqjEk=;
	b=Qk12XrxXmdADUuGqd3Isz7Pc6diSX/7F0pj53pdn6mqtHYx7xs45u76IsFCpux2nlDpH
	 GEZEw6j7HO8u3DcVeNxFU9tuz6W/XJqVpP5AtRbLv0jjbbFVjjRmVVmuIc59KQBR47Xs3
	 6x+BpQgXSJKwGt3f/6Em8WH4Epf1DcmGaXmeZJGmSBAeu+fwP9Y2R+rxTUtX5yimT4cCT
	 0rbN6penvmdzhrf1Xj/Uy5kvRG/RdIXicZBPCWCMt0iXayA8TFwq4fq9kluZS2R7zkMDn
	 jdSgPlkjYtcXIaWGay7MaW7A7KCGDiNtCI0cqlnKW707CA3Pfilq3hfluA6V7J0a13Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fhi7JEIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFAD606A33F;
	Sat, 19 Dec 2026 12:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fhi7JEIB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797683377;
	b=ucto3F8hNUrIjrp2LvS90wvNvwWGBMkf5M+5RcszPIHQ5OJ9+o2iNUDHERQ6f7c1neEW
	 iZFnvuGAsF1wSEpZNg55UUJYrydL/GfFG4Kr+cymrvjbehaWz4SNcHE+IA3HvxiLx/mbI
	 7JT+Beg4eAR2IZ4mH+fgUZ01Q+CZDZzy8lUiQR9i2J0AfrBDcES4uLqpbEZWjMqllkGG6
	 hp1pC+ewP9kA2ij4ZFf3dGxH/YaW5bMS9obL1jNuzYmE6o8gOkFYWiHAm4gBjt1Q4E6+0
	 WRiO/89NjeV1dLuoeitjDJFp3FyCLP6KB8m4Q2vAEURrGpcVWNDIOzny+QgrinRaD+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797683377;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c74Nbb9q9po+JoPT7oiImxHaGsNEfcsT5lTRiQDqjEk=;
	b=An5hqlnNg66P8NtMnbHM3zpw9yaRz0laivcn8kws/kdpLwrofqYZaCoCxN8P1FVTKeI0
	 pHVS78FudpFARRV00qXMK5NcNMm9ifM8TNbZKeKCRNGAKI2ALzAO1UlwlDFtZcnbyX5B2
	 nVRcv7Jyi08tisYWFis3i+72eCWE2SiRMkwo+RDL6RrJtRR7Lz0OGBnQwAiyEr47HQ/Dy
	 WToYrUcZFm+TRTRJlmmlw2ibKHnHqUfs6p2Y5WWK/pyE8Mf/4nYCd+Tnjf4FNZuLrhvLC
	 uzX2j0IneOiKDEMoYTL126r0t64b909HUD1w82FcDW448zFklytgeefr7SrTwNDRkeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 873A71F000DB;
	Sat, 19 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797683377;
	bh=c74Nbb9q9po+JoPT7oiImxHaGsNEfcsT5lTRiQDqjEk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fhi7JEIB1C40zmQFEaYOo4397cvbeXWd9jJFnVXsY+5EoVKbsYEypSVXs0dXme1nR
	 IPtu4rSDK0a4wCjEt2hqM1v1IaouqJzhpXxjBkt/eQnugxQUbv+JDEpIk+TDlzxfD4
	 PLHY8SPgzMEBsNHTyibPOEIxvxlY9XdZrTIz0DVCVthASyMoEciVjkLkxkMYDaAMK0
	 ioBtr06A5r3sG0yAiqopn0xwNfZqCpL3bA7XbuAyIgTPWL22uwrcCOwt+FdYBWZw7g
	 Iw9Oq05wNnfo5BjILZ/dSN8bG4nPkxJeto0IuTeOQM2KI3pZaynfM73ybznDAusWNf
	 esEp+2qjKz0rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 148A655895;
	Sat, 19 Dec 2026 12:29:36 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:29:34 +0000
Subject: [PATCH RFC nf-next v4 2/2] selftests: netfilter: check source MAC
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
Message-Id: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-2-2a13a3149ca8@gmail.com>
References: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-0-2a13a3149ca8@gmail.com>
In-Reply-To: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-0-2a13a3149ca8@gmail.com>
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
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797683374; l=5083;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=EedS3mzKIVG64h6snGPM2X8bHB4Ki2lhRlCiGbTmYuM=;
 b=0/UK67egdLH5W3G8yzPQAAM8Ir0zFnuvmvDlhPpXIWRgKYs7aS8cabJiYugHeI8g5YfdhWWis
 D35cURpSc2BCEahXSrKq0xHg5rmqD+abhA4IJ6kOFVZ/EGTmFznuY9U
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

The old source address counter continues growing on the unpatched
kernel. It stops with the fix, while the new address counter grows.
Use the existing test script and avoid a conntrack userspace dependency.
OpenAI Codex (GPT-6) assisted with the test and QEMU runs.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../selftests/net/netfilter/nft_flowtable.sh       | 128 +++++++++++++++++++++
 1 file changed, 128 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947..b062d735a480 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -29,6 +29,134 @@ log_netns=$(sysctl -n net.netfilter.nf_log_all_netns)
 checktool "nft --version" "run test without nft tool"
 checktool "socat -h" "run test without socat"
 
+# Both paths must use direct transmit. A cached dst in the opposite
+# direction could otherwise invalidate the flow on a route change.
+test_bridge_source_mac()
+(
+	set -e
+	local old=02:00:00:10:00:01
+	local new=02:00:00:10:00:02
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
+
+		ip link add "port$i" netns "$router" type veth peer name eth0 \
+			netns "$ns" || skip "cannot create veth pair"
+		ip -n "$ns" link set eth0 up
+		ip -n "$ns" addr add "10.0.$i.2/24" dev eth0
+		ip -n "$ns" route add default via "10.0.$i.1"
+		ip -n "$router" link add "br$i" address "$mac" type bridge ||
+			skip "cannot create bridge"
+		ip -n "$router" link set "port$i" master "br$i"
+		ip -n "$router" link set "port$i" up
+		ip -n "$router" addr add "10.0.$i.1/24" dev "br$i"
+		ip -n "$router" link set "br$i" up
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
+	ip -n "$router" link set br1 address "$new"
+	ip -n "$client" neigh replace 10.0.1.1 lladdr "$new" nud permanent dev eth0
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
+	echo "PASS: offloaded TCP flow uses the new bridge source MAC"
+)
+
+if [ "$#" -eq 0 ]; then
+	test_bridge_source_mac
+	rc=$?
+	if [ "$rc" -ne 0 ] && [ "$rc" -ne "$ksft_skip" ]; then
+		exit "$rc"
+	fi
+fi
+
 setup_ns ns1 ns2 nsr1 nsr2
 
 cleanup() {

-- 
2.53.0


