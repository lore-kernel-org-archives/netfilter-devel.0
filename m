Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505601;
	b=ubb9FcS55/DptjLIUItkEhDpI3GJp41Vgn5LfaqOR6USGMM+LI6Aa18lAAFMpfsRMgKp
	 Ou6W+E4zabkEy0nmbQkGjQvE7DPXS506O1w/jKaVRlhkGo7pXb/Z1XKYCjtibUerB2G39
	 INJI/B/R/PzLzq+LW+p1nQkdMmRjbecvjS4dA4JFj8wblJoBeSaDhoDFWHqwSrq1EUHqa
	 p7cXB0nlCzIJOBy6ie6x8q076M85GqVj0XGg5Pf63i2u5FvDOrxwBxOITA5Hxeb4Xm6hf
	 iLYgoBt/Zy0U6WfBNRxObeQ1RgHXw+MqBGUIC5QrVX79afGU7vWDWVILydDBOTdg2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eNdjqI5WLvXprb4J4uh2QpHMi96eMbGQDQqP8RXqUCc=;
	b=zKWgs859L4jUQq2gOf/ZK3k3w4VBVs0iQ2x0AC0kpByJhkYVQ8PVZcXxqyflcydtV9py
	 Qw1mkSiPqPF2rzAazQcJebdZPjFIzYyjS/j8olk8O/O+RJ1NNBo113ifp2GnqQPPgbiDA
	 xVaUJGJZKof73H/4FOehTzmJEVeUWjvOrBCOp4Hf318S+Pow9W9k9bnmO6VqNg+WPEy/f
	 MLVtAEn93dNccU5sjGv60AW7iTdCIABnP8mFPVJrR2dsFatHoVd6z8OCVrMLPTbgOHz7+
	 g6FCjF8XaB/fBQTelQPeAkzPjeEl5+Wh1L5susW1P4+LOrG6CmKGszpYv931qRk/HPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uaeKy3el;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB2F606A686
	for <netfilter-devel@vger.kernel.org>; Sat,  5 Dec 2026 21:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB2F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uaeKy3el
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c523a954b36so303864566b.3
        for <netfilter-devel@vger.kernel.org>; Sat, 05 Dec 2026 13:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505599; x=1797110399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNdjqI5WLvXprb4J4uh2QpHMi96eMbGQDQqP8RXqUCc=;
        b=uaeKy3el4FxZt1+PWkEVExRgwLrxvpxus4MyoEaq1QXN2uoU27sv0ox/fZWS2zDKbX
         DvUxyGoTygYfQYXIIOpDaoXbrQLcGFh5oqpRuVAA/uXIJQEgjil6GoOg7Qr5HmVEfyKp
         kJwy1g/fSQx/wHnSaXFq1A2VbPMZSwHsvX7z3eqM8xof3eAXCCfjFmIpo71D4/hVM5KN
         OBosOjlcUqPquWFxMgXFVj+MqCg4GzDAvWR2CuDDTvZTKN9vhsnpIqdsa+1NuMhs0bEl
         qogw1/2U2nZBuf3cD5oaX7xDjSaowaMZIyzXghJQ4TzQPFNmWc2Q26SY/DNK0vye5jxZ
         Jp9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505599; x=1797110399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNdjqI5WLvXprb4J4uh2QpHMi96eMbGQDQqP8RXqUCc=;
        b=x6YSfxfcJsB1qtoGE+/JshbcVU+nveIc93AJ4huHFYFl8ZT87PaUql0eWYrhcwMm/e
         XntfuPhlvX5AC4l2SZgyKjUjwbIICyyLMlYMaTntP+HAt5vCP1GN/jQrVfs38hPfIUh4
         SSxnI6+VMasEVIKg2Qn5ohnOQIwlqpw3zPvK/i6dkRYz371eCGZc26u0CWZ+L7J39MQb
         F/ckFTJ40/8hQ68CvHeAphzRrfGxhTtoFDj0boVaxpi6C27VuVVwrTB1ZBG5Pvv2rUGX
         pnljxcl8dg5RiYu4NtPu+CznR5NwcuY5WKEMFOZWJqxa/qrqrU92Xk63+1wjbVQUQshV
         X+xQ==
X-Gm-Message-State: APuU4Z9FdkiD5S5oZc42LYEc4lBbe2GQoNN/CZYkeK7a1cqCh/v9mOH9
	3q38rGkirLmA7s53jD6qOp07ZQ4au1FFZrXgY/rM0TZOP4sF7Wc6Vw5t1Q4FOIoQN0Jz+kj73ND
	NVBN5zRiO
X-Gm-Gg: AZFdTZcyt9jr/yFLUfOwoot6m232EuHp+dt9FUECVGqAHj34x1ohre2AmFZaICX+zNW
	8a6AuBd5jM+EpWKsIB2JRt77UCtw2xeH9lqEeKMGmjPlV72GJC64Jzlig4RHbk3+1dYYoezfg2K
	UAvglWxXsj4PZhsSz+dXrQmvkaW/tHU1FEP6NBW9yj5waBsOmyw3lIS2s8jlcpitd7bfkF7VlLh
	tiPRrdOnrSXxmsK35LTNGDpQyDKT+0tDXsWM03/30rTBindkgDYVfTXhZqxtJzpR7W6ZbImPfGd
	/Xrjs5V8k8TLiXa6ydW50su9AlB7plYTpKlZZdrVzyQbX0x+id2w5LAXgmrTzP1Hz88x+5wLgBG
	5j1QLW1CzFP9/C73RoDKmP/GMD6tSUFZo701MSpa6bTcPdcK8RTBGZzc/iKuKDXs3royNOaUQFs
	oMret25du3vgPm1/d5LHXQekAeA6XznCJCeWIWi0p7RDEzDVzNd+5V/3ONdl8OwrFIYHchQ+hg1
	3MMCVYYh+Nq0Bh4fr3WkAbkh2RNy3azihW1kRBWbm6oVYk6DVFN3xKF5CSU14Ntz52lGFiB1BHh
	0lvhX3u7/IajhtGyKPO5X7ULtKmQFwn0wxGKH29bSKyleQzQGVWvCoVHqo8Rje4ihv7CNx/3Dnj
	grWAU/Ek+U0i2nuRHueyS6xtd7p7ZSxFBVcf7Nxoyycxk1FmCPWcJ0eG37qcp0SMqC4h6tOT0Dr
	J/mufgmgRp4oqnP5vRnxutAZOIOXg1uKwaxMc0bTQVuMIXjXvw0o943IKK99nnx7TUx8JzRNPxB
	xWL+JsXsc13zLz+drFpjJh9A33SOJoBMpIVyrVm6pT8a1BzbLC30eqy6aCxQkfrZtQ0rbEu62Zx
	rXnv/Co2zsMH
X-Received: by 2002:a17:906:9f87:b0:c2d:c247:5400 with SMTP id a640c23a62f3a-c52624bf6aemr380757066b.27.1796505598996;
        Sat, 05 Dec 2026 13:19:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm282593966b.75.2026.12.05.13.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:57 -0800 (PST)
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
Subject: [PATCH nf 2/2] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:19:54 +0100
Message-ID: <20261205211954.22155-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205211954.22155-1-julius@bairaktaris.de>
References: <20261205211954.22155-1-julius@bairaktaris.de>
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
index 449c518bd947..22b5a7b888c6 100755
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

