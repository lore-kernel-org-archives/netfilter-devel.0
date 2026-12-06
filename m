Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598324;
	b=JcoMvE4F42vxE/3nnBU2Qyp1QlaRVnVt5gYL4psLS6XJuntrVHhKzLCx9s+t2DwlcUWB
	 KIcNC9x6zIx8UkjktOhygSAplQSM8vJjHgC548EV/RzBrkzm9N2g2yiHNC0hw5bnXxt6P
	 QdKwRcenMRt1DcQkEGcZsBL2dfc+cLiJ9yFCzSdJlQVjWcEp9oDAJzGv/d5cM/88fKArM
	 GuBqP6puOpgooInf0LbwDQ+adQTxuPY9sbxc/cYEAnmWpLNKKwuRUYovloBzRF9IFXOko
	 1F4FfRyN0KnixRCJkneGHNBBQWKxb4+EH5z3nDxaH1ob1AKh9zaNUKFJQwYdaotoQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
	b=Be57Inkg5gTo0ylC8T7EEilhD/j175V+KOjVeBUw7m3dLcnpdIP4AJ870gaRaaWVt5vm
	 lRYucys9+3wo7N8lrVqwvuxfxss2vyyhu7cPBLaxqY5aF1El5AirKCKLbB9+PVl1BD9aZ
	 g8Y0bFE2AAW0iHyq0zhJmbR33Q28NYHyoZfniQ2Jx/3TtZPo1uFiGZIyA0WAmDTt/JeDR
	 N9kMpRbtOiCZtFKCs8QUr/QMe0iE9IXcV1FYBYP3T9q8c+G7sJ+GVf2KlW8WuF5iGFJtN
	 q6bJcXAohnKZgBSsMtX7MXjW5TGuBrxAOTMEbFOefdk3PUQOIXgMFDOU1yZY4axOsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz7WONdk;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB11606BF46
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB11606BF46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz7WONdk
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c554de631e7so100643166b.2
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598322; x=1797203122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
        b=Bz7WONdkCs1TN8zEq+fp7Xr9VC0Sx53E3UtRM121YVgDgialuir+HXmrJjypAFhPMq
         6VWwvIEjUd4ckgs2pYLrFzh0MuOux4OG4+RLjiE2Wd3OoSrzBB/yyc9HEirS2lYvniL8
         /8RmpT0GtKycT9nOn4kXzEa6lA/U5TZGQEyOb0FmcTNct5/NPhKfznZUdIvp2Nh9x47B
         8vQsWMCyOg8ym7pGK9zlacUBSjqGubCeVA5sLZckp9BGQI8n61OVhpFJCp4QhoYt7+Hj
         YEM5p75vK8UISVXH9KN16AOKiuV9viAHYuCRKxaEm/VoiHGcwuiU5wQlEN7K4MvZ2uzH
         Fwdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598322; x=1797203122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
        b=v77WSu2nA6wAxgqYj3Xy/l0hzELk869tQKmTHbXf3t2L4y8kF5cgXER45JxT+fUtas
         ma8DEt6QnAwpWawVNB58w9yul6bkumi/94NDvYUxLje553OStCIAogCCv/sjEtItkS7i
         96ozzkKqqCQ3wZHLrSLbkYn46KpZIWFs0I2FpkdvepDM6I6Yg2uPcSlkl/aTEqYSSwxq
         RVWx1Lz6F2NZFUGWaNO9jRIIumpbtxW8u1SlyT+qlS1Cx4IQ5i/aweSvnT4SzYkdfsaM
         4GKtcsXsaMNF0k7atST21LIX5ZbqwZVFaoU+Kr2cixwRzonUHQKEoQh584ZrDVzP3N30
         9t+w==
X-Gm-Message-State: APuU4Z+w4GJFErnBfnv35aTQ8eNLvHjBddakop9/CwT16yMovVn6t+lq
	F+nh5vNWO6kJK6UIG1RfGwe33Np0Rt9XjpPs79Q0faP6ZaOOwdiCzv9Kx4wNq0aBdt7Ks4wbzer
	BtTrgAqbX
X-Gm-Gg: AZFdTZed33ijAbNwNECXZXqGL5m1cPkW1256PRilYCBOEIgN2VxrBjOEgWRbpSRsUus
	QKHTKIGo1XENtrGLbd/hwpV2vXlCQepEvL4UsZrCktZsgZSKMrrGW+VCYaP4g+T5CRLgCTwQ67T
	fPbKhKdqdCwGwdMVkMCHkICe81283YUK+HxjLjS0tbM7FKdsDMYWiXo1o4maQfbLmC//ZBkLVOw
	y2/4tjLY9r49Mo0abeJ+trAdVH7o7Tkl3U6Z+zYuiW/YbV9pMp6Tj5MytNm4ceCPJcicjA4DSzg
	Hl6/N5ZRSPZIsSwPrbKg6DRj+gTqKqiZ4ocVSq81lWdtXEfbfT7/JXlPb4mpINPWnF57LnbXFqr
	uCMC2GMBkGATsrkqtpRC8F8wj+BBIRSnN/4mb83kP02iI2gVKNtr++5Yq7eBjZW9FdBNWbmKYV4
	p7IdXbgyw13mRdh4DPfwzdp7WSRnrlAcC1o9hW9PSQhMGLJFtwLZV7ycgIvD8hRm+ct73F0jdh/
	DSzQSz5wrP3gVsltO6mT5rpFl/PIJcqR+4r7CHyMFd0WxoqgS2Fttcrapx/KnKbB6p2GjRBngnB
	L+tOXkQVNSs/wVsE1Az32D3Nu82yTjox6mEOhMQvflR87VrwdY1tDRrzfBzkKZulZAVLle57J8e
	akjj6UTuualE936dOTLWeQxSYAZbSvht7neQSG9w29056ifnFUKi0b13aAztJOk3RXBKJUakUgY
	J4ea6BoST/yDDj1YDS4sgCtEoDh0+vGtZzQJwoUYOZBUjcJXvYNXQ0uPcFtYO3lcGAYode/7EhH
	GwIt04Tpo2mlzIoYm1AJNOJPcItWc5Yw87PWqYEVF8K3/ObrOCMFjcA2XrHDVaHIMcs2cecsxC2
	pVvhFK32LedeOvHlV7n1uAMFRX1lhle+s2qbAY0zJCk9
X-Received: by 2002:a17:907:f506:b0:c52:6c3a:58e4 with SMTP id a640c23a62f3a-c526c3a659bmr444076066b.10.1796598322452;
        Sun, 06 Dec 2026 15:05:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 4/4] selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on a port
Date: Mon,  7 Dec 2026 00:05:16 +0100
Message-ID: <20261206230517.631458-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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

Add a case with the address on the vlan filtering bridge br0 itself,
whose PVID is VLAN 10, and veth0 an untagged member of VLAN 10. ns1
sends its frames tagged with VID 10 and receives the replies untagged.

With VLAN 10 the PVID of veth0 as well, the flow is offloaded. With PVID
20 on veth0, an untagged frame from veth0 belongs to VLAN 20, so the
flow must not be offloaded and both forward counters see the whole file.
Once br0 has VLAN 20 untagged as well and ns1 sends untagged, such a
frame reaches br0 untagged and the flow is offloaded again.

All cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 22b5a7b888c62..ae38745f73082 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -977,12 +977,125 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Another test:
+# the address is on the vlan filtering bridge br0 itself, whose pvid is
+# VLAN 10, and veth0 sends VLAN 10 untagged.  ns1 sends frames tagged with
+# VID 10 and gets them back untagged.
+test_bridge_self_pvid() {
+local pvid
+
+if ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$nsr1" addr add 10.0.1.1/24 dev br0
+ip -net "$nsr1" addr add dead:1::1/64 dev br0 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+
+ip -net "$ns1" addr flush dev eth0
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid
+bridge -n "$ns1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+for pvid in 10 20; do
+	bridge -n "$nsr1" vlan add vid 10 dev veth0 untagged
+	bridge -n "$nsr1" vlan add vid $pvid dev veth0 pvid untagged
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+
+	if [ $pvid -eq 20 ]; then
+		# veth0 sends VLAN 10 untagged, but its pvid is VLAN 20: an
+		# untagged frame from veth0 is not in VLAN 10, so no flow.
+		if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+			check_counters_slowpath \
+				"bridge self pvid, other port pvid"
+		else
+			echo "FAIL: bridge self pvid, other port pvid" 1>&2
+			ret=1
+		fi
+		if test_tcp_forwarding "$ns1" "$ns2" 1 6 \
+				       "[dead:2::99]" 12345; then
+			check_counters_slowpath \
+				"IPv6 bridge self pvid, other port pvid"
+		else
+			echo "FAIL: IPv6 bridge self pvid, other port pvid" 1>&2
+			ret=1
+		fi
+		break
+	fi
+
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "bridge self pvid, tagged from ns1"
+	else
+		echo "FAIL: flow offload for ns1/ns2 with bridge self pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 bridge self pvid, tagged from ns1"
+	else
+		echo "FAIL: IPv6 flow offload for ns1/ns2" \
+		     "with bridge self pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+done
+
+# br0 has VLAN 20, the pvid of veth0, untagged as well: an untagged frame
+# from veth0 reaches br0 untagged, so the flow is offloaded.  ns1 sends
+# its frames untagged.
+bridge -n "$nsr1" vlan add vid 20 dev br0 untagged self
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid untagged
+ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+	check_counters "bridge self pvid, port pvid untagged on br0"
+else
+	echo "FAIL: bridge self pvid, port pvid untagged on br0" 1>&2
+	ret=1
+fi
+if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+	check_counters "IPv6 bridge self pvid, port pvid untagged on br0"
+else
+	echo "FAIL: IPv6 bridge self pvid, port pvid untagged on br0" 1>&2
+	ret=1
+fi
+
+# restore test topology
+ip -net "$nsr1" link delete br0 type bridge
+ip -net "$ns1" link delete br0 type bridge
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route add default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+ip -net "$nsr1" link set up dev veth0
+}
+
 test_ipip
 
 test_bridge
 
 test_bridge_vlan_pvid
 
+test_bridge_self_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

