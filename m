Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618696;
	b=SKq9uuet6IYip/8xIrHz0mQUQKpTo4S34409tNVeAP0CT6zIkH2vZmnHslldS4Ndpi1t
	 vurh2iMmCFQiaSfSRIisIqyTqCoz1alL3uAqikYmSbjkyiR8ysN7eFSgSGEbHj9pbIfgt
	 7x/4yu126sOq1KG1vvCg9dqLSWIiJ100rBfeJAHcHbVJrAp/eaZ4j8oP0XjAonndqx2Uf
	 goDE60YR74pDRFEUFPFGXdiIQYqjoNNf4HDZJD2KwQgZdxqesZR8T+EM+G6+QLu8IPkUI
	 fxBvBiCKMV1VA7GzmoC02UH1eHKHpU+hFL8lavtHe19Ky25cTnqkgBk/HqWOvnSJa9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618696;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=utmsxmHY82MtIE5Yd4drbu/wAURAzzb6e0azJIBaNf4=;
	b=4FSTiLG6OFUnu9nSHa+Y1v4b0USFxYwYUuR35irbKqQYZ4yGIE1qeQxC+ZIByiqkKYcp
	 SfgsFE17L1q/oeozhNEITGFfTXRf/INS9+xPPvEeEZqex6JDG7DNiytxDG85+u8Qc9Jlz
	 McPyRpBIixaO5EjIbQazxYHJ7+cCjQ12krcJmLgZ6K1lE5blA10E20HHNXBE7trgCuMHg
	 YVK6B2Uz83N3KE9d3gqyiv9AtT/MGnMMRBfh5zm4TaP/x8gehwukU5W8OH20mraS0AdHb
	 3P8HF0BVTgXRFBqdM0Ae2CdRHsWismQUxvqk6qrSZUSCmFWnu/ywqjdEumYxrGfWkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=QVwCqwdR;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6494F606A682
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 18:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6494F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=QVwCqwdR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=utmsxmHY82MtIE5Yd4drbu/wAURAzzb6e0azJIBaNf4=; b=QVwCqwdRC1U0Z8HLI2KwVehBuq
	/rMP47Fpp7/599C+rMcsG2zp5TCF9m2235rYuIuFXvriRHLvvZd9/CAfqWduBrA16p8L0Y328yosk
	b7d1XBHYouQqIkm/yJRwS5qqLB5TFEXFH0/9HCRq4c6bS7erPx9D0CpIcCwjqGC+cJJKrL2oNpKpH
	Ykt6nr1/2ugt1osCC5PWroTJzgQBID0KiRcjGO5kqESnyfln/SNS6BaCs8A2LsyjITWYe3OvlS0Xg
	p9M3xNc7fAA3jgpmTrH4EkAylhA1ye5ZTVhkD41g3vpYlnxpXZR6BiQOQk8vGZNxW650hVjHO2KBm
	kpI2AFvA==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xecjt-00000002BQh-0IjI;
	Fri, 18 Dec 2026 19:31:33 +0100
From: Phil Sutter <phil@nwl.cc>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org
Subject: [nf-next PATCH v2 2/2] selftests: netfilter: Add minimal VLAN test case to br_netfilter.sh
Date: Fri, 18 Dec 2026 19:31:27 +0100
Message-ID: <20261218183127.4149612-2-phil@nwl.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218183127.4149612-1-phil@nwl.cc>
References: <20261218183127.4149612-1-phil@nwl.cc>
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

Cover at least the bridge's ability to tag/untag packets and assert
oversize packets are fragmented again after being defragmented for
conntrack.

Also assert that 802.1Q packets may pass an 802.1ad filtering bridge
unmodified.

Signed-off-by: Phil Sutter <phil@nwl.cc>
---
Changes since v1:
- Check for bridge tool upfront
- Test both 802.1@ and 802.1ad protocols
- Sanity test for mixed 802.1q and 802.1ad use
---
 .../selftests/net/netfilter/br_netfilter.sh   | 65 ++++++++++++++++++-
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/netfilter/br_netfilter.sh b/tools/testing/selftests/net/netfilter/br_netfilter.sh
index 011de8763094..1fd0838a0a93 100755
--- a/tools/testing/selftests/net/netfilter/br_netfilter.sh
+++ b/tools/testing/selftests/net/netfilter/br_netfilter.sh
@@ -12,6 +12,7 @@
 source lib.sh
 
 checktool "nft --version" "run test without nft tool"
+checktool "bridge -Version" "run test without bridge tool"
 
 read t < /proc/sys/kernel/tainted
 if [ "$t" -ne 0 ];then
@@ -33,9 +34,10 @@ do_ping()
 {
 	fromns="$1"
 	dstip="$2"
+	shift 2
 
-	if ! ip netns exec "$fromns" ping -c 1 -q "$dstip" > /dev/null; then
-		echo "ERROR: ping from $fromns to $dstip"
+	if ! ip netns exec "$fromns" ping -c 1 -q "$@" "$dstip" > /dev/null; then
+		echo "ERROR: ping${@:+ $@} from $fromns to $dstip"
 		ip netns exec "$ns0" nft list ruleset
 		ret=1
 	fi
@@ -163,6 +165,65 @@ bcast_ping "$ns3" 10.23.0.255
 # same, this time via veth4:macvlan4.
 bcast_ping "$ns4" 10.23.0.255
 
+# test vlan filtering
+# veth1 -> trunk
+# veth2 -> pvid 2
+ip -net "$ns1" addr del 10.0.0.11/24 dev eth0
+for proto in 802.1Q 802.1ad; do
+	echo "Testing VLAN filtering with $proto"
+
+	# tear down interfaces, switching VLAN proto is not supported
+	ip -net "$ns0" link del br0
+
+	ip -net "$ns0" link add br0 type bridge \
+		stp_state 0 forward_delay 0 \
+		nf_call_iptables 1 nf_call_ip6tables 1 nf_call_arptables 1 \
+		vlan_filtering 1 vlan_protocol $proto
+	for i in $(seq 1 3); do
+	  ip -net "$ns0" link set "veth$i" master br0
+	done
+	ip -net "$ns0" link set br0 up
+	ip -net "$ns0" addr add 10.0.0.1/24 dev br0
+	bridge -net "$ns0" vlan add dev veth1 vid 2
+	bridge -net "$ns0" vlan del dev veth2 vid 1
+	bridge -net "$ns0" vlan add dev veth2 vid 2 pvid untagged
+
+	ip -net "$ns1" link add link eth0 name eth0.2 \
+		type vlan id 2 proto $proto
+	ip -net "$ns1" link set eth0.2 up
+	ip -net "$ns1" addr add 10.0.0.11/24 dev eth0.2
+
+	do_ping "$ns2" 10.0.0.11
+	do_ping "$ns1" 10.0.0.12
+	# make sure defrag'n'refrag work
+	do_ping "$ns2" 10.0.0.11 -s 1477 -M dont
+	do_ping "$ns1" 10.0.0.12 -s 1477 -M dont
+
+	ip -net "$ns1" link del eth0.2
+done
+
+echo "Testing 802.1ad bridge to leave 802.1Q frames alone"
+ip -net "$ns1" link add link eth0 name eth0.2 \
+	type vlan id 2 proto 802.1Q
+ip -net "$ns1" link set eth0.2 up
+ip -net "$ns1" addr add 10.0.0.11/24 dev eth0.2
+
+bridge -net "$ns0" vlan del dev veth2 vid 2
+bridge -net "$ns0" vlan add dev veth2 vid 1 pvid untagged
+bridge -net "$ns0" vlan add dev veth2 vid 2
+
+ip -net "$ns2" addr del 10.0.0.12/24 dev eth0
+ip -net "$ns2" link add link eth0 name eth0.2 \
+	type vlan id 2 proto 802.1Q
+ip -net "$ns2" link set eth0.2 up
+ip -net "$ns2" addr add 10.0.0.12/24 dev eth0.2
+
+do_ping "$ns2" 10.0.0.11
+do_ping "$ns1" 10.0.0.12
+# make sure defrag'n'refrag work
+do_ping "$ns2" 10.0.0.11 -s 1477 -M dont
+do_ping "$ns1" 10.0.0.12 -s 1477 -M dont
+
 read t < /proc/sys/kernel/tainted
 if [ "$t" -eq 0 ];then
 	echo PASS: kernel not tainted
-- 
2.56.1

