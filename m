Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679849;
	b=5D4tCKrRk6SB/MMEVp7nS8EEVvCTHrEBStomUa/qHu5i8HCMD/OBKrsh64ncpg5zAqU3
	 Ttxiyymjc1vgJkZW2ODZpJPem55eeG9IVwM7YTQlMvg8QlVzyE3QSsg1ebTbwGhT9SfTh
	 TsMpcuJaUp0qp2ZrR2jchFa7ACGnmbKnYrYUGN8MH1FGjDRN7aAM15tCxCXSM7CPUU2Ov
	 brMqpAfVGbmAiroq20wF47aKF8D22X2uBeRIl0Oaq8OX7tK0oy3mchMelAPJ9b2RWTSI6
	 txzEe1ohnvj/+xfOhlmAW5DPATa0EbaGgn++ayHACqSVFI/le4EuclHw9MlUmpJjefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9zxNhnwIGHTUM4riZKumMUN4R0YY/hqaGCcNl5AsmrI=;
	b=RXw9uZ3d35Ltb3BHv92zVkTOC78gFoasKsEd+FxkVLndatk+dMx2NFLFI8qqof3DIFdW
	 r4SBEFXvXAI03Zw5xYage0t9q1S5EOMpuZJBSq5pokY09BIy4aDcj3Fuxy8+BUekk68/w
	 2pcWuSy5NxMD4vsG+v7kOWJmjhjhbpQPVLKgKFTopvt5aGp3IXnkPPwOivUvet7m63jC/
	 Bl1+1tzT+D6nKod1FLLx8GGupTP/qFQP8q2S9zznszs86ZH8T2fHdfHt2SACuELubKSGg
	 szok8/oD0OAY8lAfRLqQY8ruhit2vuUEmCqT7bLsDSqMZ6lOcuJawkIxjXAUNQZGr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kos2hZi5;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75DB606A339
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 11:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kos2hZi5
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59a3761303so14272466b.3
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 03:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679847; x=1798284647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zxNhnwIGHTUM4riZKumMUN4R0YY/hqaGCcNl5AsmrI=;
        b=kos2hZi54zQxNk1gUMVMWG6Jx8rKwhEikr9t/09VD2v7lp4WNodIsUZE1+RwNKzq8j
         6zOfXijgAhRWMfeUyr33chm8+IxKIUe2fGt6Ah77icqHMbpDgGbvyJfPc+ZF8FWb4aHv
         AfvAS9/UPBWiVLoI9IRbuXQ/1vHYBzzwPLa2s5j3TuHWhoSsvTx+mzFYsarkxYIn6QzF
         vcQc3GQoDWLvI8ltbSkHdVLHYQ12fbcGWWqqmk+Lsm0nWh32FHz0eOw1ZAFBhIkreIvN
         UqDAkDn3nAnEUlg8CaPODnD4V1VmPGYXirsuAG2PdwdeB1vZpGyTR8agYtEAApYqbLDW
         MteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679847; x=1798284647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9zxNhnwIGHTUM4riZKumMUN4R0YY/hqaGCcNl5AsmrI=;
        b=2X0/J/e/Y2gZWvAEEO/dugoam+50U+iqSnVrSyI8bkKTqDelwZoouQ/Ko5m1frFTuQ
         ir70iMxrKmccd+u2OAzUYRfXtZAN6rthiiLjgY1eIP97rUZBPDNGbvMvPq6e7I5JEMfu
         JQjpHlgqV7Qj8Arv+/RZCE7uvsdKWV/Uw5jGQz5lY21hnIdACrzC5TKZPWpKbsaJZFUp
         ry3t+wUKZE+66WSFSQJ9IwWDGRd6li2qzh+0b0ArSjHbduD85r90FXbJphSf4tW30lsY
         DSB6hVKPB1Q2vZr3I7hhbel3tp8GR7pcN27QBQ1FSKgopo7JI3Ta4S4zy/p+/E3vMqRV
         FTHA==
X-Gm-Message-State: AB4q+uFX6VwLiUWkeTCkK+M4I8G94HwE/K3dJa1I3TGAPu8Pniph9Fwl
	kebelyzTyOCBl9wdf0ezNrY64cdIFniQ0cl30b8ng24mELG+eizyMjNWYKak7J6d+qnn2k5KlK6
	ToWQo9OPU
X-Gm-Gg: AZFdTZem4jiBh6OkjiDtDGm9rDR83ecnfU3BPKKuc9388E9PuzYReki0/xP4/lla5QE
	HkvagB97XNblSJ//lDQL6VZTdd3o+HVKCMws91JpRp2JDCbuIdJ6jcsTgM28bGLqgnOqndyIcUM
	901XyOYWxPaIJ/2XSif1hcUzMQg5ndwfQ+Qe2FvzdvuzKzrXq4X+YyOeYYduXiCZ1O4nyOSw5vu
	Sw/1RM7kRoP3skbVobH4u9mn68dCH/YFYU7QeRdTKqvqsQ7I9FvS0+cs5aA3iFjNg6Jd2zm93dw
	3+7As7kFTH1MObBzh4rkSMrzckGiEa/4QdrQ+dHU9LN+vSEXU8irh35Aa5BZXExH7/8+WAfcdfo
	gtHidv06g7tRbo4wAWNXDPJE/qSjFTrQ/uekRCC7vqHbqmgtAylBl8bNDthiV5SfsmgeSNl2+qf
	x/0vfU9a9ZAMXUHKN8lsboXT0A4aIgef/9bNgS65cAQDhjuKFRNwrw/nqUTCGVTiE5fZ61ph/g3
	Xk55UOutW1aFOwycepzsvsDDPXUqP4uLeB5WCTlKKNncbJbZu9QWd5YgtiKJ99G0KjKYj89S/eq
	Cheia8ianCgoH98UP5muUMEG8ye8sSZfQLCYGS9kRuGhwjTSnos6kp7r/S7OrCpnqi/JarRxByZ
	qKpN4gPPGgRsCrWOZLF10jzaW2WgwEy03a4g02qLm2vQtLytWnh6XE3/kB8itsXf7LxiAxdN42A
	rT+gJ/VQcWRNR1LwYgWOxAH/YEVihAZeJ7INHuYDK+x0wPuxYQJuQFiBRz/koloOKpzvHjCIgGJ
	cSjboCUg6fnm5al3KU4wDrrPWV7hWBZnKGgXUe/5kksNFdFiguRC1KIcrjZIJCQLuAcFnc/RUs9
	TYRZG2oJ4OPxTMQHRaBX+UcyDXkgng9/WA==
X-Received: by 2002:a17:907:9687:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c599c6ff0cfmr81046266b.43.1797679847005;
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 2/4] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Sat, 19 Dec 2026 12:30:39 +0100
Message-ID: <20261219113041.2591059-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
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

Last, move the address to veth0.10, a VLAN device on the port itself,
which receives the tagged frames before the bridge: that flow keeps
VLAN 10 and has to be offloaded.

All cases run for IPv4 and IPv6.

check_counters() takes "slow" for the cases that must not be offloaded,
and test_bridge_xfer() runs the IPv4 and IPv6 transfers of a case.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947d..5b3d0c92a5727 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -239,6 +239,7 @@ make_file()
 check_counters()
 {
 	local what=$1
+	local slow=$2
 	local ok=1
 
 	local orig repl
@@ -253,6 +254,19 @@ check_counters()
 	local max_orig=${fs%%/*}
 	local max_repl=$((max_orig))
 
+	# no flow: the forward hook sees the whole file in both directions.
+	if [ "$slow" = slow ]; then
+		if [ "$orig_cnt" -le "$max_orig" ] ||
+		   [ "$repl_cnt" -le "$max_repl" ]; then
+			echo "FAIL: $what: counters $orig_cnt/$repl_cnt," \
+			     "expected both above $max_orig" 1>&2
+			ret=1
+		else
+			echo "PASS: $what"
+		fi
+		return
+	fi
+
 	# flowtable fastpath should bypass normal routing one, i.e. the counters in forward hook
 	# should always be lower than the size of the transmitted file (max_orig).
 	if [ "$orig_cnt" -gt "$max_orig" ];then
@@ -847,10 +861,123 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Transfer a file from ns1 to ns2 over IPv4 and IPv6 and check the forward
+# counters: below the file size when offloaded, above it with "slow".
+test_bridge_xfer()
+{
+	local what=$1
+	local slow=$2
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "$what" "$slow"
+	else
+		echo "FAIL: $what" 1>&2
+		ret=1
+	fi
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 $what" "$slow"
+	else
+		echo "FAIL: IPv6 $what" 1>&2
+		ret=1
+	fi
+}
+
+# Another test:
+# veth0 is the untagged pvid member of VLAN 10 of a vlan filtering bridge,
+# the address is on br0.10.  ns1 sends frames tagged with VID 10 and gets
+# them back untagged, like a switch that tags the frames it hands to the cpu.
+test_bridge_vlan_pvid() {
+local vid
+
+if ! bridge -V >/dev/null 2>&1 ||
+   ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0 scope global
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+
+ip -net "$ns1" addr flush dev eth0 scope global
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
+	if [ $vid -eq 20 ]; then
+		# veth0 sends VLAN 20 untagged, but its pvid is VLAN 10: an
+		# untagged frame from veth0 is not in VLAN 20, so no flow.
+		bridge -n "$nsr1" vlan add vid 20 dev veth0 untagged
+		test_bridge_xfer "bridge vlan untagged, other pvid" slow
+		break
+	fi
+
+	test_bridge_xfer "bridge vlan pvid, tagged from ns1"
+
+	ip -net "$nsr1" link delete br0.$vid
+	bridge -n "$ns1" vlan del vid $vid dev eth0
+	bridge -n "$ns1" vlan del vid $vid dev br0 self
+done
+
+# A vlan device on veth0 itself receives the frames tagged with VLAN 10,
+# the untagged pvid of veth0, before the bridge does: that flow keeps
+# VLAN 10.
+ip -net "$nsr1" link delete br0.20
+bridge -n "$nsr1" vlan del vid 20 dev veth0
+ip -net "$nsr1" link add link veth0 name veth0.10 type vlan id 10
+ip -net "$nsr1" link set up dev veth0.10
+ip netns exec "$nsr1" sysctl net.ipv4.conf.veth0/10.forwarding=1 > /dev/null
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0.10
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0.10 nodad
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid
+bridge -n "$ns1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$ns1" neigh flush all
+test_bridge_xfer "bridge port vlan device, tagged from ns1"
+
+# restore test topology
+ip -net "$nsr1" link delete veth0.10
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

