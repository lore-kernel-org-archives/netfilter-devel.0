Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354329;
	b=Mx1bGUIKUb5sDQ3oh7+YAp5DzatczWDM6zxqtq4F/D5v+dr4CN6axN3ZCrCpb9STYf0M
	 0bPFDmsV5mucerAwbmk6+RIpDFH6gdHu7rd5SotyfmBsx3a3Z+KO8ODV8ll19WIgYEjcn
	 MRBcjlQDRahvfSt6Nus1ytBfbkVaNae5E/jh6ULHlE5K7PIL/FXkCHN4VgJK/q2hZMPFq
	 cX6eptFDCFhLRSzyLXUnyJKEAaXdQKpI6PF9YhBK7EVwwItv3pyatl0Q/HXJUv/JLeNsk
	 h+cZ556U6jHynYUij+YsfFBnM7GVpRjIq59CmWrmcCgCccu70SMFOVINtQPl6MMBqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354329;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EGUWZOkP1fg98Vt2Kh6Yf1MlwW/mduo0XWwWn9w6CKs=;
	b=nIi2jEMSc7gsciB6cMIChOrSZXhVyzZNiKXXJCbpelg8kO6F6gfNusKUu3wTyGRqGseO
	 LFKfRr7S1b6qYHAMnHUsjQs5EOmyn4tmkyRR3xZNgiCuChJWPtqoPJGn1n8D3RFDc9Mix
	 lbPL2GWlq3CIcvHX/iR8gm78UfdbexHvz0sGm7TXgxNid6bTCImSWoY5fzbEwjA59Yd7s
	 EZZhI9WnpmMRaazeTf8duNLsM4UTtkBwjQ82KIQTTrRwY4e5YeA811YtAuf/UWknvIsBi
	 2226nc42rAl4ZD7lG0r9MkyI3p6XvOUBJDhSX9h90Ks8Fmv0xxyD0EjKPev84rErKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195A6606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 2A21360844; Tue, 15 Dec 2026 18:05:27 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fwestpha@redhat.com>,
	Claude Code <noreply@anthropic.com>
Subject: [PATCH nft 1/2] tests: shell: check IPv4 DF-bit removal in packetpath/payload
Date: Tue, 15 Dec 2026 18:05:15 +0100
Message-ID: <20261215170516.11064-2-fw@strlen.de>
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

From: Florian Westphal <fwestpha@redhat.com>

Extend the payload packetpath test to cover removing the IPv4 DF bit
from TCP packets and verify that the bit is actually gone after the
payload mangle.

The new tcp-df mode forces the sender to set DF (socat
mtudiscover=2), counts packets matching the mangled flow with DF set
before the mangle, and makes the post-mangle match require the DF bit
to be clear.  This is done for the netdev ingress/egress, inet
input/output and bridge in/out stages.

Co-Authored-By: Claude Code <noreply@anthropic.com>
---
 tests/shell/testcases/packetpath/payload | 99 ++++++++++++++++++------
 1 file changed, 75 insertions(+), 24 deletions(-)

diff --git a/tests/shell/testcases/packetpath/payload b/tests/shell/testcases/packetpath/payload
index 7c1fd43b1a48..7d7027ea0795 100755
--- a/tests/shell/testcases/packetpath/payload
+++ b/tests/shell/testcases/packetpath/payload
@@ -22,6 +22,14 @@ run_test()
 	cidr=$4
 	mode=$5
 
+	df_mangle=""
+	df_clear=""
+	df_set_ingress=""
+	df_set_egress=""
+	df_set_input=""
+	df_set_output=""
+	tcp_extra_opts=""
+
 	case $mode in
 	"udp")
 		l4proto="udp"
@@ -38,6 +46,19 @@ run_test()
 		udp_checksum=""
 		udp_zero_checksum=""
 		;;
+	"tcp-df")
+		l4proto="tcp"
+		udp_checksum=""
+		udp_zero_checksum=""
+		# make sure the sender sets DF, then check nftables clears it
+		tcp_extra_opts=",mtudiscover=2"
+		df_mangle="ip frag-off set ip frag-off & 0xbfff"
+		df_clear="ip frag-off & 0x4000 == 0"
+		df_set_ingress="tcp dport 7778 ip frag-off & 0x4000 != 0 counter name df_set_ingress"
+		df_set_egress="tcp dport 8888 ip frag-off & 0x4000 != 0 counter name df_set_egress"
+		df_set_input="tcp dport 7771 ip frag-off & 0x4000 != 0 counter name df_set_input"
+		df_set_output="tcp dport 8881 ip frag-off & 0x4000 != 0 counter name df_set_output"
+		;;
 	*)
 		echo "unexpected, incorrect mode"
 		exit 0
@@ -74,21 +95,25 @@ RULESET="table netdev payload_netdev {
        counter mangle_egress {}
        counter mangle_ingress_match {}
        counter mangle_egress_match {}
+       counter df_set_ingress {}
+       counter df_set_egress {}
 
        chain ingress {
                type filter hook ingress device veth0 priority 0;
                $udp_zero_checksum
                $l4proto dport 7777 counter name ingress
-               $l4proto dport 7778 $l4proto dport set 7779 $udp_checksum counter name mangle_ingress
-               $l4proto dport 7779 counter name mangle_ingress_match
+               $df_set_ingress
+               $l4proto dport 7778 $l4proto dport set 7779 $udp_checksum $df_mangle counter name mangle_ingress
+               $l4proto dport 7779 $df_clear counter name mangle_ingress_match
        }
 
        chain egress {
                type filter hook egress device veth0 priority 0;
                $udp_zero_checksum
                $l4proto dport 8887 counter name egress
-               $l4proto dport 8888 $l4proto dport set 8889 $udp_checksum counter name mangle_egress
-               $l4proto dport 8889 counter name mangle_egress_match
+               $df_set_egress
+               $l4proto dport 8888 $l4proto dport set 8889 $udp_checksum $df_mangle counter name mangle_egress
+               $l4proto dport 8889 $df_clear counter name mangle_egress_match
        }
 }
 
@@ -99,21 +124,25 @@ table inet payload_inet {
        counter mangle_output {}
        counter mangle_input_match {}
        counter mangle_output_match {}
+       counter df_set_input {}
+       counter df_set_output {}
 
        chain in {
                type filter hook input priority 0;
                $udp_zero_checksum
                $l4proto dport 7770 counter name input
-               $l4proto dport 7771 $l4proto dport set 7772 $udp_checksum counter name mangle_input
-               $l4proto dport 7772 counter name mangle_input_match
+               $df_set_input
+               $l4proto dport 7771 $l4proto dport set 7772 $udp_checksum $df_mangle counter name mangle_input
+               $l4proto dport 7772 $df_clear counter name mangle_input_match
        }
 
        chain out {
                type filter hook output priority 0;
                $udp_zero_checksum
                $l4proto dport 8880 counter name output
-               $l4proto dport 8881 $l4proto dport set 8882 $udp_checksum counter name mangle_output
-               $l4proto dport 8882 counter name mangle_output_match
+               $df_set_output
+               $l4proto dport 8881 $l4proto dport set 8882 $udp_checksum $df_mangle counter name mangle_output
+               $l4proto dport 8882 $df_clear counter name mangle_output_match
         }
 }"
 
@@ -121,17 +150,17 @@ table inet payload_inet {
 
 	case $l4proto in
 	"tcp")
-		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8887,connect-timeout=0.1 < /dev/null > /dev/null
-		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8888,connect-timeout=0.1 < /dev/null > /dev/null
+		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8887,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
+		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8888,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
 
-		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8880,connect-timeout=0.1 < /dev/null > /dev/null
-		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8881,connect-timeout=0.1 < /dev/null > /dev/null
+		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8880,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
+		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8881,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
 
-		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7777,connect-timeout=0.1 < /dev/null > /dev/null
-		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7778,connect-timeout=0.1 < /dev/null > /dev/null
+		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7777,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
+		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7778,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
 
-		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7770,connect-timeout=0.1 < /dev/null > /dev/null
-		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7771,connect-timeout=0.1 < /dev/null > /dev/null
+		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7770,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
+		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7771,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
 		;;
 	"udp")
 		ip netns exec "$ns1" bash -c "echo 'AA' | socat -u STDIN UDP:$nsx2_addr:8887 > /dev/null"
@@ -157,6 +186,11 @@ table inet payload_inet {
 	ip netns exec "$ns1" $NFT list counter netdev payload_netdev mangle_egress | grep -q "packets 0" && exit 1
 	ip netns exec "$ns1" $NFT list counter netdev payload_netdev mangle_egress_match | grep -q "packets 0" && exit 1
 
+	if [ -n "$df_set_ingress" ]; then
+		ip netns exec "$ns1" $NFT list counter netdev payload_netdev df_set_ingress | grep -q "packets 0" && exit 1
+		ip netns exec "$ns1" $NFT list counter netdev payload_netdev df_set_egress | grep -q "packets 0" && exit 1
+	fi
+
 	ip netns exec "$ns1" $NFT list counter inet payload_inet input | grep -q "packets 0" && exit 1
 	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_input | grep -q "packets 0" && exit 1
 	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_input_match | grep -q "packets 0" && exit 1
@@ -164,6 +198,11 @@ table inet payload_inet {
 	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_output | grep -q "packets 0" && exit 1
 	ip netns exec "$ns1" $NFT list counter inet payload_inet mangle_output_match | grep -q "packets 0" && exit 1
 
+	if [ -n "$df_set_input" ]; then
+		ip netns exec "$ns1" $NFT list counter inet payload_inet df_set_input | grep -q "packets 0" && exit 1
+		ip netns exec "$ns1" $NFT list counter inet payload_inet df_set_output | grep -q "packets 0" && exit 1
+	fi
+
 	#
 	# ... next stage
 	#
@@ -188,21 +227,25 @@ RULESET="table bridge payload_bridge {
        counter mangle_output {}
        counter mangle_input_match {}
        counter mangle_output_match {}
+       counter df_set_input {}
+       counter df_set_output {}
 
        chain in {
                type filter hook input priority 0;
                $udp_zero_checksum
                $l4proto dport 7770 counter name input
-               $l4proto dport 7771 $l4proto dport set 7772 $udp_checksum counter name mangle_input
-               $l4proto dport 7772 counter name mangle_input_match
+               $df_set_input
+               $l4proto dport 7771 $l4proto dport set 7772 $udp_checksum $df_mangle counter name mangle_input
+               $l4proto dport 7772 $df_clear counter name mangle_input_match
        }
 
        chain out {
                type filter hook output priority 0;
                $udp_zero_checksum
                $l4proto dport 8880 counter name output
-               $l4proto dport 8881 $l4proto dport set 8882 $udp_checksum counter name mangle_output
-               $l4proto dport 8882 counter name mangle_output_match
+               $df_set_output
+               $l4proto dport 8881 $l4proto dport set 8882 $udp_checksum $df_mangle counter name mangle_output
+               $l4proto dport 8882 $df_clear counter name mangle_output_match
         }
 }"
 
@@ -210,11 +253,11 @@ RULESET="table bridge payload_bridge {
 
 	case $l4proto in
 	"tcp")
-		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8880,connect-timeout=0.1 < /dev/null > /dev/null
-		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8881,connect-timeout=0.1 < /dev/null > /dev/null
+		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8880,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
+		ip netns exec "$ns1" socat -u STDIN TCP:$nsx2_addr:8881,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
 
-		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7770,connect-timeout=0.1 < /dev/null > /dev/null
-		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7771,connect-timeout=0.1 < /dev/null > /dev/null
+		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7770,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
+		ip netns exec "$ns2" socat -u STDIN TCP:$nsx1_addr:7771,connect-timeout=0.1$tcp_extra_opts < /dev/null > /dev/null
 		;;
 	"udp")
 		ip netns exec "$ns1" bash -c "echo 'AA' | socat -u STDIN UDP:$nsx2_addr:8880 > /dev/null"
@@ -233,12 +276,20 @@ RULESET="table bridge payload_bridge {
 	ip netns exec "$ns1" $NFT list counter bridge payload_bridge output | grep -q "packets 0" && exit 1
 	ip netns exec "$ns1" $NFT list counter bridge payload_bridge mangle_output | grep -q "packets 0" && exit 1
 	ip netns exec "$ns1" $NFT list counter bridge payload_bridge mangle_output_match | grep -q "packets 0" && exit 1
+
+	if [ -n "$df_set_input" ]; then
+		ip netns exec "$ns1" $NFT list counter bridge payload_bridge df_set_input | grep -q "packets 0" && exit 1
+		ip netns exec "$ns1" $NFT list counter bridge payload_bridge df_set_output | grep -q "packets 0" && exit 1
+	fi
 }
 
 run_test "4" "10.141.10.2" "10.141.10.3" "24" "tcp"
 cleanup
 run_test 6 "abcd::2" "abcd::3" "64" "tcp"
 cleanup
+# ipv4 only: sender sets DF, check that nftables removes it
+run_test "4" "10.141.10.2" "10.141.10.3" "24" "tcp-df"
+cleanup
 run_test "4" "10.141.10.2" "10.141.10.3" "24" "udp"
 cleanup
 run_test 6 "abcd::2" "abcd::3" "64" "udp"
-- 
2.56.1

