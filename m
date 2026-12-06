Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598321;
	b=w9zTk800WTqOgo+AnmHlBnVfFhuEM13wXjShi+fxl3HXBHLpBoAWkXBhPEJCLfTQM51e
	 7PS3OgtvBvv38JWz41NtKHeXFKizJgPq2LXPOziLy6EMM8fzN7fziEwnduevDJLz37SZu
	 imvKSy4ILAIr5uZ7A2IoJfpWeV/UcrRFa0b3rl+DK4DKms0ibN/xb8oq7W2t+jHCQs22i
	 y2fMMEe2tbD/BwAS0Iv+0Srq+hoaxZrtVukrOpW7vezUdjVRYAUbLPkw+1EG4RUv2BBRV
	 5EopMDLme8+1ezWK9f/ByoEQUKGw0c6KL6DpqGpWkYLZTocoQBlc8/pObdu7LJqXlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
	b=tmv2pKUanKaK4NmpqwJlaWwWFVXof7hqfPS+P2gnx7lfGzxZ/aDDEPKc8EVEhcsLXnCt
	 ZLLEV6WP9WOFzzjLy8tz5TgTRTySMahCEtQ9s/UBQIysgVb9MQVnpc4Ts+aDRFhkt8GyT
	 0WKQFvM2Il7vgZhLFnwRBUrxKH++f/8Q2rQbRRxwnSub+5AZIEdK072nf4VVqEiGRwv7d
	 6OZRIXNSM8Y97khJpzOXco2pX7nDwxIhpzK8XRFHybrqeZ+A6gx1xZB7o+0FquCgFoM1U
	 3aAe6ysXDAG7kzHPHA5UF1z/izxAmuXlZD3w0CR2iWr9xp7zQLvwtOldY/zt8ZFcuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="E/QR1hpp";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A49660A6F73
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A49660A6F73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E/QR1hpp
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so6008302a12.1
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598320; x=1797203120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
        b=E/QR1hppjsib9L2cb8qBCEQVkxqeJGpU4VX014FQjmM2VRlxoYa7Ljemz7fa08oQu8
         NR7vdXMtsbwPe/g+If1mgUkNvzcSpz91ncX0VB0U+rl7OMLZ2IqNLKRxV7NTfsmoUlVS
         O8D0wxx3NEnM5+TvsSZTqI4vzBnd0m5yqhQmz4SEyQ1tYhweKuuVFgbkZA9PFgCxO7C5
         gohONxV1Mtywf+0eB3+e+c6A6AhneJEnE1lG4/eQQxaaOdsmR4ZT+5HP5SSOYGYuBc9y
         F7Oy4wKYJLF78gMUTN25AkGCrMUaqa8Ch4jBDM8XGUvIS3WQvWQ3da7RnQAzUlBsCvxT
         HStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598320; x=1797203120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
        b=TQtwKZY7rbAo9UmfXPFm+Ghz3F+n4eZ44+FejYBM79gy2pe45j4nJI5OkF8b7QT1pC
         4jq/c0vnT5Va7bZ81HX+hRlsG8oBjbQt5Onxlsxf+G6oAHMHcO+WL4iSouP8vZFgpwfE
         85iY2cfdLzGpRRkwVPr4shnvoC2Jc6G/VewKBRgeirUSfGC39AZVHgDGnmnpwohI9iI6
         7xhHM8mmoSlioLZUZUu02UehjF6cLc6pYsZX3hG7pqptEoHENAW/T/PzfLbIoPYSAhnz
         0OLpZlqPGaHMDJFGq4wuwejwhZrcCKuNyLZKQZjV7ywQMEb1PS2HqWSgOptT8h+qu/FO
         B4mw==
X-Gm-Message-State: AB4q+uHYjO3YOZ5AjHnBJvMvVk3CGONDx2vl29MjLHmLe4Z9QKcdRuL0
	j3nVpF7fto1xXdrVwEhHW0LXkX0KDNNk+SF9fPkDSfKXSvklXqGssOIv74BLTaJiWNENnRKyjqc
	vgtLP+yU+
X-Gm-Gg: AZFdTZf3x6siWlFv03kX2aBNQUJ0BLF7Hk6TqmHudvEbgZnnZaIkF/8WRmiyASPq0kD
	ir8bvuyUvYNhLsYA4tqL6CDUHuoHrZI6Vn2Xu+b2Rv62Vkxd/FAZxsMkjqNOT1I3IXk43aH/Oec
	G7/QYkoqxAkQJdXd7Rgq+adZrjY8tJHYceXHb/w4JVcdkGyP0FH8jKNGN4QTbUzvcfwgkcKE5Ap
	3tZx0icN+ovyr6lCi5G/Y88WY4Tc0fxd5m48Xha3/IZCQBVdIXPXcg04f1mUksNF4d5Cb87xVgl
	5DC0d7+ldcsfwxLvJeWZd374+4CNYPTJU8KtNccGZGa9PVhM9NHvQBn/00BXXyGJWjyi8EiTGE5
	6SAd/KK5IGvrgmSpNXhU0PD7kheU7PXugWB8WN9RY7fMjKFJ+LOQzr4Odj4VU4zxU5P4yJQSuUl
	CXhmf9mes9cF/ylm79JIv8vnvqZz240uWoPinL+FH1LDioVBllICVMDSlFb5EFfSPaszsMyxKCS
	SvVaNQI4VhmrOp68SoQo5si/+cAjp4lSCOedeVVCiPMcDTP5XVZKCfcD7mO18Wb+zpGjeaYXZE0
	YhKknxS6EnHSA6rZuxMxK+/v7TrbgdXTqxryV6ZPmCbwJlU7ZMEH6ZCfeV4OhaS0D/OZozHYyTB
	SEEMR2SdxE+Ppqc74NHSO5ffWwcJVYTrJBstbsNtpEds7yIo7O39wzyVgiTB/E/PFbwgpAs0LKz
	GRp7iehvjnluRUDtwTcRfw4sbxjeMTFYyCfE/ASRQusw5QXsrNjugEar0dY4UlypwtK8UY4TY51
	vkWfn4h5Z6DTovZgMC8ksjJDm6QHlhVJy1iSbsNCqnKkiZsOolsIiMr7uHO6LidvDUD7901xVi4
	B8ZNnl/XHVci3PGMa6q511U7wg5SmSER3EL+KLVXOcY=
X-Received: by 2002:a17:907:9403:b0:c55:5ed1:4583 with SMTP id a640c23a62f3a-c555ed14c42mr77438066b.7.1796598319833;
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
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
Subject: [PATCH nf v2 2/4] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Mon,  7 Dec 2026 00:05:14 +0100
Message-ID: <20261206230517.631458-3-julius@bairaktaris.de>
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

Add a case with a vlan filtering bridge: veth0 is the untagged PVID
member of VLAN 10 and the router address is on br0.10. ns1 sends its
frames tagged with VID 10 and receives the replies untagged, like a
switch that tags the frames it hands to the CPU. The flow has to match
the tagged frames, so the forward counters stay below the file size.

Then make veth0 an untagged member of VLAN 20, keeping PVID 10, and move
the address to br0.20. An untagged frame from veth0 belongs to VLAN 10,
so the VLAN 20 flow must not be offloaded and both forward counters see
the whole file.

Both cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 132 ++++++++++++++++++
 1 file changed, 132 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947d..22b5a7b888c62 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -847,10 +847,142 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+check_counters_slowpath()
+{
+	local what=$1
+
+	local orig repl
+	orig=$(ip netns exec "$nsr1" \
+		nft reset counter inet filter routed_orig | grep packets)
+	repl=$(ip netns exec "$nsr1" \
+		nft reset counter inet filter routed_repl | grep packets)
+
+	local orig_cnt=${orig#*bytes}
+	local repl_cnt=${repl#*bytes}
+
+	local fs
+	fs=$(du -sb "$nsin")
+	local max=${fs%%/*}
+
+	# no flow: the forward hook sees the whole file in both directions.
+	if [ "$orig_cnt" -le "$max" ] || [ "$repl_cnt" -le "$max" ]; then
+		echo "FAIL: $what: counters $orig_cnt/$repl_cnt," \
+		     "expected both above $max" 1>&2
+		ret=1
+		return
+	fi
+
+	echo "PASS: $what"
+}
+
+# Another test:
+# veth0 is the untagged pvid member of VLAN 10 of a vlan filtering bridge,
+# the address is on br0.10.  ns1 sends frames tagged with VID 10 and gets
+# them back untagged, like a switch that tags the frames it hands to the cpu.
+test_bridge_vlan_pvid() {
+local vid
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
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+
+ip -net "$ns1" addr flush dev eth0
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+for vid in 10 20; do
+	bridge -n "$nsr1" vlan add vid $vid dev br0 self
+	ip -net "$nsr1" link add link br0 name br0.$vid type vlan id $vid
+	ip -net "$nsr1" link set up dev br0.$vid
+	ip netns exec "$nsr1" \
+		sysctl net.ipv4.conf.br0/$vid.forwarding=1 > /dev/null
+
+	ip -net "$nsr1" addr add 10.0.1.1/24 dev br0.$vid
+	ip -net "$nsr1" addr add dead:1::1/64 dev br0.$vid nodad
+	bridge -n "$ns1" vlan add vid $vid dev eth0 pvid
+	bridge -n "$ns1" vlan add vid $vid dev br0 pvid untagged self
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+
+	if [ $vid -eq 20 ]; then
+		# veth0 sends VLAN 20 untagged, but its pvid is VLAN 10: an
+		# untagged frame from veth0 is not in VLAN 20, so no flow.
+		bridge -n "$nsr1" vlan add vid 20 dev veth0 untagged
+
+		if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+			check_counters_slowpath \
+				"bridge vlan untagged, other pvid"
+		else
+			echo "FAIL: bridge vlan untagged, other pvid" 1>&2
+			ret=1
+		fi
+		if test_tcp_forwarding "$ns1" "$ns2" 1 6 \
+				       "[dead:2::99]" 12345; then
+			check_counters_slowpath \
+				"IPv6 bridge vlan untagged, other pvid"
+		else
+			echo "FAIL: IPv6 bridge vlan untagged, other pvid" 1>&2
+			ret=1
+		fi
+		break
+	fi
+
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "bridge vlan pvid, tagged from ns1"
+	else
+		echo "FAIL: flow offload for ns1/ns2 with bridge vlan pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 bridge vlan pvid, tagged from ns1"
+	else
+		echo "FAIL: IPv6 flow offload for ns1/ns2" \
+		     "with bridge vlan pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+
+	ip -net "$nsr1" link delete br0.$vid
+	bridge -n "$ns1" vlan del vid $vid dev eth0
+	bridge -n "$ns1" vlan del vid $vid dev br0 self
+done
+
+# restore test topology
+ip -net "$nsr1" link delete br0.20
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
 
+test_bridge_vlan_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

