Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354333;
	b=yVHFwxMV1NeVHG4vl6rGOpu94CKLdHufV2uxJrPVSVVj25uYMVzM2hEfaoMIFVIiLn6A
	 VdcYPDNXpe89L0DBUcniA4UivwP2wL9nyJBSNzsJ8MX22qk+QdwmTegJSIwx4PXJXw38W
	 fodEHDrP5/Gg59CPMy/adufKzBYa/HB1dq8lkVahoX+fPOcF2N8DC4b38dZgmWCOXGtPC
	 RTRlXB74DDHq0NjQ+kJvrF4zoIqGcop0NdpM1K4Z/gQRk1kqMc5h03N/bBlBh47FIqOa2
	 T1FvRfWBhwluCpA52S8qLv9AcnJBVNGfKiiC58g/GdreO48zALniqgkis0TnQZyDuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354333;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YGM2XjdPOaS1W5VavEfUKhULX0aCIXtdtZMd0GDuEYQ=;
	b=yvcGeYJ0WsfJAwMnrOVt5reWUo4kqKGFsKEHsEjiobfi2kMRNXyhaUourDBT1jwfuCjA
	 0dcxUCYhQvpd6Jl2EkUgiHJ1Bpn8+xgaKz4HKYNQaJZEWs0X7KgB3XfNPdC/mgjUD4VQK
	 jhwwFRYhlRR5ej2lrV0rGTX6o12i5Y9fPJpT71zxSi1mUtML93Clhy0P1SPf+DP6LOBX6
	 oobIGnLFN8U9LxOT0YQxgEZcX85p+2erNifWwENtfKX8L4VRGEpQ+0hYjmosoYqPf5ZoT
	 m4OkA59vvzqx8dJbjWy59YVky85FifCqKhY+crF96DzEaU1pWApM4vPEV+eFC0ic9dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35457606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35457606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 6E881608D6; Tue, 15 Dec 2026 18:05:31 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 2/2] tests: shell: improve payload test failure diagnostics
Date: Tue, 15 Dec 2026 18:05:16 +0100
Message-ID: <20261215170516.11064-3-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215170516.11064-1-fw@strlen.de>
References: <20261215170516.11064-1-fw@strlen.de>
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

Replace the silent "list counter | grep -q 'packets 0' && exit 1"
checks with a check_counter helper that reports the failing mode,
stage and counter, and dumps all counters of the affected table so
it is visible where the packet flow stopped.

A counter that cannot be listed is now a failure too, instead of
silently passing because grep finds no match.  Also report errors
with context when setting up namespaces/links or loading the ruleset,
and make the bogus-mode arm exit non-zero (it used to exit 0).

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 tests/shell/testcases/packetpath/payload | 122 ++++++++++++++++-------
 1 file changed, 84 insertions(+), 38 deletions(-)

diff --git a/tests/shell/testcases/packetpath/payload b/tests/shell/testcases/packetpath/payload
index 7d7027ea0795..723beff2a791 100755
--- a/tests/shell/testcases/packetpath/payload
+++ b/tests/shell/testcases/packetpath/payload
@@ -15,6 +15,35 @@ cleanup()
 
 trap cleanup EXIT
 
+fail()
+{
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+# check_counter <family> <table> <counter>
+#
+# Fail with a message that identifies the counter (and dump all counters of
+# the table) if it did not see any packets.  A counter that cannot be listed
+# is also a failure.
+check_counter()
+{
+	local family="$1"
+	local table="$2"
+	local name="$3"
+	local out
+
+	out=$(ip netns exec "$ns1" $NFT list counter "$family" "$table" "$name" 2>&1) ||
+		{ echo "$out" >&2; fail "$test_name, $stage: cannot list counter $family/$table/$name"; }
+
+	if echo "$out" | grep -q "packets 0"; then
+		echo "$out" >&2
+		echo "---- counters in table $family $table ----" >&2
+		ip netns exec "$ns1" $NFT list table "$family" "$table" >&2
+		fail "$test_name, $stage: counter $family/$table/$name did not see any packets"
+	fi
+}
+
 run_test()
 {
 	ns1_addr=$2
@@ -22,6 +51,10 @@ run_test()
 	cidr=$4
 	mode=$5
 
+	test_name="mode $mode, IPv$1"
+	echo "=== $test_name, $ns1_addr -> $ns2_addr ==="
+	stage="setup"
+
 	df_mangle=""
 	df_clear=""
 	df_set_ingress=""
@@ -60,8 +93,7 @@ run_test()
 		df_set_output="tcp dport 8881 ip frag-off & 0x4000 != 0 counter name df_set_output"
 		;;
 	*)
-		echo "unexpected, incorrect mode"
-		exit 0
+		fail "$test_name: unexpected mode \"$mode\""
 	esac
 
 	# socat needs square brackets, ie. [abcd::2]
@@ -75,18 +107,24 @@ run_test()
 		addropt=
 	fi
 
-	ip netns add "$ns1" || exit 111
-	ip netns add "$ns2" || exit 111
+	ip netns add "$ns1" || fail "$test_name: cannot create netns $ns1"
+	ip netns add "$ns2" || fail "$test_name: cannot create netns $ns2"
 
 	ip -net "$ns1" link set lo up
 	ip -net "$ns2" link set lo up
 
-	ip link add veth0 netns $ns1 type veth peer name veth0 netns $ns2
+	ip link add veth0 netns $ns1 type veth peer name veth0 netns $ns2 ||
+		fail "$test_name, $stage: cannot create veth pair"
 
 	ip -net "$ns1" link set veth0 up
 	ip -net "$ns2" link set veth0 up
-	ip -net "$ns1" addr add $ns1_addr/$cidr $addropt dev veth0
-	ip -net "$ns2" addr add $ns2_addr/$cidr $addropt dev veth0
+	ip -net "$ns1" addr add $ns1_addr/$cidr $addropt dev veth0 ||
+		fail "$test_name, $stage: cannot add $ns1_addr/$cidr to $ns1 veth0"
+	ip -net "$ns2" addr add $ns2_addr/$cidr $addropt dev veth0 ||
+		fail "$test_name, $stage: cannot add $ns2_addr/$cidr to $ns2 veth0"
+
+	stage="netdev/inet"
+	echo "=== stage: netdev ingress/egress + inet input/output ==="
 
 RULESET="table netdev payload_netdev {
        counter ingress {}
@@ -146,7 +184,8 @@ table inet payload_inet {
         }
 }"
 
-	ip netns exec "$ns1" $NFT -f - <<< "$RULESET" || exit 1
+	ip netns exec "$ns1" $NFT -f - <<< "$RULESET" ||
+		fail "$test_name, $stage: cannot load netdev/inet ruleset"
 
 	case $l4proto in
 	"tcp")
@@ -179,28 +218,28 @@ table inet payload_inet {
 
 	ip netns exec "$ns1" $NFT list ruleset
 
-	ip netns exec "$ns1" $NFT list counter netdev payload_netdev ingress | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter netdev payload_netdev mangle_ingress | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter netdev payload_netdev mangle_ingress_match | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter netdev payload_netdev egress | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter netdev payload_netdev mangle_egress | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter netdev payload_netdev mangle_egress_match | grep -q "packets 0" && exit 1
+	check_counter netdev payload_netdev ingress
+	check_counter netdev payload_netdev mangle_ingress
+	check_counter netdev payload_netdev mangle_ingress_match
+	check_counter netdev payload_netdev egress
+	check_counter netdev payload_netdev mangle_egress
+	check_counter netdev payload_netdev mangle_egress_match
 
 	if [ -n "$df_set_ingress" ]; then
-		ip netns exec "$ns1" $NFT list counter netdev payload_netdev df_set_ingress | grep -q "packets 0" && exit 1
-		ip netns exec "$ns1" $NFT list counter netdev payload_netdev df_set_egress | grep -q "packets 0" && exit 1
+		check_counter netdev payload_netdev df_set_ingress
+		check_counter netdev payload_netdev df_set_egress
 	fi
 
-	ip netns exec "$ns1" $NFT list counter inet payload_inet input | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_input | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_input_match | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter inet payload_inet output | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_output | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_output_match | grep -q "packets 0" && exit 1
+	check_counter inet payload_inet input
+	check_counter inet payload_inet mangle_input
+	check_counter inet payload_inet mangle_input_match
+	check_counter inet payload_inet output
+	check_counter inet payload_inet mangle_output
+	check_counter inet payload_inet mangle_output_match
 
 	if [ -n "$df_set_input" ]; then
-		ip netns exec "$ns1" $NFT list counter inet payload_inet df_set_input | grep -q "packets 0" && exit 1
-		ip netns exec "$ns1" $NFT list counter inet payload_inet df_set_output | grep -q "packets 0" && exit 1
+		check_counter inet payload_inet df_set_input
+		check_counter inet payload_inet df_set_output
 	fi
 
 	#
@@ -213,12 +252,18 @@ table inet payload_inet {
 	# bridge
 	#
 
-	ip -net "$ns1" addr del $ns1_addr/$cidr dev veth0
+	ip -net "$ns1" addr del $ns1_addr/$cidr dev veth0 ||
+		fail "$test_name, $stage: cannot delete $ns1_addr/$cidr from $ns1 veth0"
+
+	ip -net "$ns1" link add name br0 type bridge forward_delay 0 stp_state 0 ||
+		fail "$test_name, $stage: cannot create bridge br0"
+	ip -net "$ns1" link set veth0 master br0 || fail "$test_name, $stage: cannot enslave veth0 to br0"
+	ip -net "$ns1" addr add $ns1_addr/$cidr $addropt dev br0 ||
+		fail "$test_name, $stage: cannot add $ns1_addr/$cidr to $ns1 br0"
+	ip -net "$ns1" link set up dev br0 || fail "$test_name, $stage: cannot bring up br0"
 
-	ip -net "$ns1" link add name br0 type bridge forward_delay 0 stp_state 0
-	ip -net "$ns1" link set veth0 master br0
-	ip -net "$ns1" addr add $ns1_addr/$cidr $addropt dev br0
-	ip -net "$ns1" link set up dev br0
+	stage="bridge"
+	echo "=== stage: bridge input/output ==="
 
 RULESET="table bridge payload_bridge {
        counter input {}
@@ -249,7 +294,8 @@ RULESET="table bridge payload_bridge {
         }
 }"
 
-	ip netns exec "$ns1" $NFT -f - <<< "$RULESET" || exit 1
+	ip netns exec "$ns1" $NFT -f - <<< "$RULESET" ||
+		fail "$test_name, $stage: cannot load bridge ruleset"
 
 	case $l4proto in
 	"tcp")
@@ -270,16 +316,16 @@ RULESET="table bridge payload_bridge {
 
 	ip netns exec "$ns1" $NFT list ruleset
 
-	ip netns exec "$ns1" $NFT list counter bridge payload_bridge input | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter bridge payload_bridge mangle_input | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter bridge payload_bridge mangle_input_match | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter bridge payload_bridge output | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter bridge payload_bridge mangle_output | grep -q "packets 0" && exit 1
-	ip netns exec "$ns1" $NFT list counter bridge payload_bridge mangle_output_match | grep -q "packets 0" && exit 1
+	check_counter bridge payload_bridge input
+	check_counter bridge payload_bridge mangle_input
+	check_counter bridge payload_bridge mangle_input_match
+	check_counter bridge payload_bridge output
+	check_counter bridge payload_bridge mangle_output
+	check_counter bridge payload_bridge mangle_output_match
 
 	if [ -n "$df_set_input" ]; then
-		ip netns exec "$ns1" $NFT list counter bridge payload_bridge df_set_input | grep -q "packets 0" && exit 1
-		ip netns exec "$ns1" $NFT list counter bridge payload_bridge df_set_output | grep -q "packets 0" && exit 1
+		check_counter bridge payload_bridge df_set_input
+		check_counter bridge payload_bridge df_set_output
 	fi
 }
 
-- 
2.56.1

