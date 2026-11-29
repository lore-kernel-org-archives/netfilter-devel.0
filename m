Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954026;
	b=1qD59udF2NTUco1oyzE4JpIHA3EGZxlYYOF99h8aqcqK1FoutfCnafHMUJZfLY76L/no
	 J97B7NkUNqXAWKDrZSvyd021FA5IWfrbalvn5TouPuNWWo8EJFBhDRtKsvqgRHopYimpP
	 mnNWciYVMFcFSRRbP1ihdFi38Z+wop1sp8MFu2SJ1e8n4uYCaJkaPZLfLbWtZqSDnlgAp
	 QOr7YlXYvodw8Ck9VwE4I42BV+mPlWqkU0HrW4GU8q0fWakqcBTNmYDWBr+bMufyuxX94
	 UpkCoBF20c2S7NUGWdgD0i1uxnQBXqnacT3ASwdpkeAgvOIdwhGrHP8Wlnh/2UZNMFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asN66qMDo9LtZK5uyLgr4ma1Dz89f3WgsYeIcfKkt7w=;
	b=iTN/zCsHOAsp0G22woP9yE4lXR5rvOKjl8gqTvxvfsJPdlTyoPEhSwBwczVjHNU/7fxn
	 0g8n9uKxR57dyAK5LTP96QD8uVrnIzbtO/OcsHushaS9RopdUZpeUZSWuxV0KGffCWyFP
	 S+Hle9OmKC0xGokgCrYzLJ0tR3iET/RF0Qrw+EQ1vUQF+3uUsxoLvTLKhGCQKTM4RAVUb
	 EhPMaGkOgOlqqKUWjyiehp+DDpGD5GaUdV2ibkoSsEyJbnsJ8OLqgq9sY4vLwlrvOGTom
	 JoiFc0klYjV5cBunnf6tH2+3ioSC2TTuurEKe9ncOeBOn6QHYZqZ0+47zEVT5R2HVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XM8WPqko;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B508A606A69B
	for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 12:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B508A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XM8WPqko
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c511c0e2826so1088953966b.0
        for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 04:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795954023; x=1796558823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asN66qMDo9LtZK5uyLgr4ma1Dz89f3WgsYeIcfKkt7w=;
        b=XM8WPqkoO3ZHE7Oc2+W3Au/Pgn7saTECAgnQSzgrxKhhrBBgaS6brHppECZ5vZTKu0
         Jz+o6e3n0lQxNptckgmP4+f5+fT6fV61BsDgrHNcbWusUbXiOlHY6Crwlyem3koKR15V
         vBNdWjvnsKIiN5q5u/pRA6aLlNlJEx43VhEk5K+Vyv2QHMDaRvWGCYyzJaU1KWz3CAXF
         oX2NJjqEioVLg3QRHKV47HBTu2WAS6LqRcCBRDEUar8v/RKSRe7zgWPG7Ek+LxDmMyoj
         LHT00RRdluTiEYE7JQmDFWhDcaWJU23NMl5reXdUq/osTIn/NR6n9+EsggpW+j8vuBCt
         bI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954023; x=1796558823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=asN66qMDo9LtZK5uyLgr4ma1Dz89f3WgsYeIcfKkt7w=;
        b=j/nOTbQ3xeiXR+cRLn0Th7hZOThNa84T/4jSD/XRZ/oH/4RMOjjAkAtyKqKTIc0da2
         ln5XRo2uMuWgzAKnGIbGvxM2sgw5X7g6vvCBxdx12ov4zqo6rQzk5sWZhR6V8KMdjXTg
         SCiuXj7UjeQH8T/BiRkaq4AaaT7OTdkPBgZtty19SIrPLTTbY9lkgC0u+z0ntevXs4e5
         hTcrV/GCcLd0RFi/oHhgny4dycL/yLRHBLjfJgDRlfHFk930H5jJrScnpJvk9uS3otvR
         a3BSLcUH4Ibp5o26Vp3cVwfXaXRsXX3ujQqleBOzrz0My0XBMHhhBRoR7mttOThIA/iz
         BXiw==
X-Gm-Message-State: APuU4Z8LcgyfW1kaicCU1/Y0aWzMKcLHmxdO2ZVJ7Hc7Gn4g+rzANcxw
	QbatRIhauK4iTqQ83El87lm9RCcjTfioP7xQ1sv7WfJ8ed1D0dfp/cjBI4XuATQ9YKq0o3+SxdA
	c4Og4tWic
X-Gm-Gg: AZFdTZe22hGTvHwIVCnMHNIaIZANhlzvynbthBi2UmbZ4PSdbYxHW7aHWLKaqKqPjyM
	q05a7+rUkwkKYLBIJOB9vmQR3u6NggsV1qYFEuyhHoNtjSm1PK1iZ8UsS+HDpxCdZ8NePgjhGiJ
	/ObNZa5hVTAisVEMi2/WoQK91PYlT5HdtQ8V2w6HGwS69udSKrjXagZ3MgMplYqcNd3lnVI5k3u
	QcVW3OyxWyVkvkQb8owbk0FHMAe5kZlMLjZM3CSIp/vlUui+vHNV3gaxT9hYs0Lajal+4qhRS+b
	XY4xTmtH7JWXjYydu8T610mJZnWBEkiCj+VKIvHNF+UAmAypPSnAwtqe4F5aXo0kk1SKZ730xpp
	efRg01jfcpE/WzChrTWfTxJJz+z5fv/r7MPjN6N2yxf6CpE+qrSkFI+Vkp2mlaWOF2oS8ENKOba
	VRd39AGcQ+LsmX684GB6HZU7nhurK0k9GJV1YIXIZBw6lrfp1Sn9juX+mxct+Q+L4nraZstrORu
	Ywre62uyzK90LNltpYVe8QhqM89jIuXLo25BGCbDOKE79CUn15JlUNBhzqK66/qrXmCfu0YomEX
	aPzLuLiuwHNFRrOvOhdduvUs4DI0LYwt1kWqLKvCAIRIKzdxLVcSOhkujI+H1Qspdw/+ckdZyR1
	nm2i+Y4cViWhvu9VslcwIgEjzY8mwv3MSs+wL1MgSRlMclzONF/aKfA/MhXmibF1IhpsAJu9InK
	W/HPZZNsamejungI2APQHMwemPJih8Ls+50lYpL7T5o8sXCATmkDarAC1/Knizq0CtGKDTcANWB
	N8vSXIoLTzmTsNiC5NBRn7fUnGFFn0sWkeR+t4hAG0hzgdR1t5lVa4+7E60TVfig1x2qLjG318/
	Euwhkl0Nzk+lKaIXtqqLwTQM455OUSL+SQGjC+EuhJA=
X-Received: by 2002:a17:906:3e1a:b0:c41:285a:46a9 with SMTP id a640c23a62f3a-c513ac9c0cemr1812950366b.46.1795954023051;
        Sun, 29 Nov 2026 04:07:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff7aa.dip0.t-ipconnect.de. [84.175.247.170])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1071426566b.2.2026.11.29.04.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:07:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 2/2] selftests: netfilter: nft_flowtable.sh: shape the ingress through ifb
Date: Sun, 29 Nov 2026 13:07:03 +0100
Message-ID: <20261129120703.708338-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120703.708338-1-julius@bairaktaris.de>
References: <20261129120703.708338-1-julius@bairaktaris.de>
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

Redirect the ingress of veth1, where the flowtable takes the reply
direction, to ifb0 with a pfifo qdisc, as an ingress shaper does, and
check that the flow is offloaded in both directions, that ifb0 sees the
whole transfer and that a netdev base chain on veth1 sees none of it, for
IPv4 and IPv6. Then forward veth1's TCP to ifb0 from a netdev base chain
instead, and check that the transfer completes, that ifb0 carried it and
that ifb0 does not loop the packets back to that chain.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 tools/testing/selftests/net/netfilter/config  |   5 +
 .../selftests/net/netfilter/nft_flowtable.sh  | 159 ++++++++++++++++++
 2 files changed, 164 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/config b/tools/testing/selftests/net/netfilter/config
index 629b2b29ed1a..49dfdbc14042 100644
--- a/tools/testing/selftests/net/netfilter/config
+++ b/tools/testing/selftests/net/netfilter/config
@@ -38,8 +38,11 @@ CONFIG_IPV6_TUNNEL=m
 CONFIG_IP_VS=m
 CONFIG_IP_VS_PROTO_TCP=y
 CONFIG_IP_VS_RR=m
+CONFIG_IFB=m
 CONFIG_MACVLAN=m
 CONFIG_NAMESPACES=y
+CONFIG_NET_ACT_MIRRED=m
+CONFIG_NET_CLS_MATCHALL=m
 CONFIG_NET_CLS_U32=m
 CONFIG_NETDEVSIM=m
 CONFIG_NETFILTER=y
@@ -59,6 +62,7 @@ CONFIG_NET_L3_MASTER_DEV=y
 CONFIG_NET_NS=y
 CONFIG_NET_PKTGEN=m
 CONFIG_NET_SCH_HTB=m
+CONFIG_NET_SCH_INGRESS=m
 CONFIG_NET_SCH_NETEM=m
 CONFIG_NET_VRF=y
 CONFIG_NF_CONNTRACK=m
@@ -90,6 +94,7 @@ CONFIG_NFT_FIB_INET=m
 CONFIG_NFT_FIB_IPV4=m
 CONFIG_NFT_FIB_IPV6=m
 CONFIG_NFT_FLOW_OFFLOAD=m
+CONFIG_NFT_FWD_NETDEV=m
 CONFIG_NFT_LIMIT=m
 CONFIG_NFT_LOG=m
 CONFIG_NFT_MASQ=m
diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947..f2ac48081558 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -847,10 +847,169 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Bytes the root qdisc of ifb0 has sent.
+ifb_sent()
+{
+	ip netns exec "$nsr1" tc -s qdisc show dev ifb0 root |
+		sed -n 's/.*Sent \([0-9]*\) bytes.*/\1/p' | head -n 1
+}
+
+ifb_add()
+{
+	if ! ip -net "$nsr1" link add ifb0 type ifb 2>/dev/null; then
+		echo "SKIP: ifb not available"
+		[ "$ret" -eq 0 ] && ret=$ksft_skip
+		return 1
+	fi
+	ip -net "$nsr1" link set ifb0 up
+	ip netns exec "$nsr1" tc qdisc add dev ifb0 root pfifo
+}
+
+# An ingress shaper redirects $dev's ingress to ifb0, which hands the
+# packets back after its qdisc: the flow must be offloaded and ifb0 must
+# have seen the file.
+ifb_shaper_run()
+{
+	local dev=$1
+	local fs min sent
+
+	ifb_add || return
+
+	if ! ip netns exec "$nsr1" tc qdisc add dev "$dev" \
+		handle ffff: ingress ||
+	   ! ip netns exec "$nsr1" tc filter add dev "$dev" parent ffff: \
+		matchall action mirred egress redirect dev ifb0; then
+		echo "SKIP: could not redirect $dev to ifb0"
+		[ "$ret" -eq 0 ] && ret=$ksft_skip
+		ip netns exec "$nsr1" tc qdisc del dev "$dev" handle ffff: \
+			ingress 2>/dev/null
+		ip -net "$nsr1" link delete ifb0
+		return
+	fi
+
+	# The base chains are above tc: they do not see what tc redirected,
+	# neither before ifb nor after it hands the packets back.
+	ip netns exec "$nsr1" nft -f - <<EOF
+table netdev ifbcount {
+	counter seen { }
+	chain c {
+		type filter hook ingress device $dev priority 10
+		meta l4proto tcp counter name seen
+	}
+}
+EOF
+
+	fs=$(du -sb "$nsin")
+	min=${fs%%/*}
+
+	for f in 4 6; do
+		local addr=10.0.2.99
+
+		[ $f = 6 ] && addr="[dead:2::99]"
+		sent=$(ifb_sent)
+		if test_tcp_forwarding "$ns1" "$ns2" 1 $f "$addr" 12345; then
+			check_counters "IPv$f flow offload, ifb shaper on $dev"
+		else
+			echo "FAIL: IPv$f flow offload, ifb shaper on $dev" 1>&2
+			ret=1
+		fi
+		sent=$(($(ifb_sent) - sent))
+		if [ "$sent" -lt "$min" ]; then
+			echo "FAIL: IPv$f ifb0 saw $sent bytes," \
+			     "expected at least $min" 1>&2
+			ret=1
+		else
+			echo "PASS: IPv$f ifb0 shaped the ingress of $dev"
+		fi
+	done
+
+	if ip netns exec "$nsr1" nft list counter netdev ifbcount seen |
+	   grep -q "packets 0 "; then
+		echo "PASS: base chain on $dev did not see the" \
+		     "redirected packets"
+	else
+		echo "FAIL: base chain on $dev saw packets tc redirected" \
+		     "to ifb0" 1>&2
+		ip netns exec "$nsr1" nft list counter netdev ifbcount seen 1>&2
+		ret=1
+	fi
+	ip netns exec "$nsr1" nft delete table netdev ifbcount
+
+	ip netns exec "$nsr1" tc qdisc del dev "$dev" handle ffff: ingress
+	ip -net "$nsr1" link delete ifb0
+}
+
+# A netdev base chain forwards $dev's ingress to ifb0, which hands the
+# packets back: they must not reach the base chain again, or they loop.
+ifb_fwd_run()
+{
+	local dev=$1
+	local fs sent
+
+	ifb_add || return
+
+	if ! ip netns exec "$nsr1" nft -f - <<EOF
+table netdev ifbfwd {
+	chain c {
+		type filter hook ingress device $dev priority -10
+		meta l4proto tcp fwd to ifb0
+	}
+}
+EOF
+	then
+		echo "SKIP: could not load nft fwd to ifb0"
+		[ "$ret" -eq 0 ] && ret=$ksft_skip
+		ip -net "$nsr1" link delete ifb0
+		return
+	fi
+
+	fs=$(du -sb "$nsin")
+	fs=${fs%%[[:space:]]*}
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		echo "PASS: transfer with nft fwd to ifb0 on $dev"
+	else
+		echo "FAIL: transfer with nft fwd to ifb0 on $dev" 1>&2
+		ret=1
+	fi
+	sent=$(ifb_sent)
+	if [ "$sent" -lt "$fs" ]; then
+		echo "FAIL: ifb0 sent $sent bytes for a $fs byte file:" \
+		     "nft fwd to ifb0 did not redirect" 1>&2
+		ret=1
+	elif [ "$sent" -gt $((fs * 4)) ]; then
+		echo "FAIL: ifb0 sent $sent bytes for a $fs byte file:" \
+		     "redirect loop" 1>&2
+		ret=1
+	else
+		echo "PASS: no redirect loop through ifb0 ($sent bytes for $fs)"
+	fi
+
+	ip netns exec "$nsr1" nft delete table netdev ifbfwd
+	ip netns exec "$nsr1" nft reset counters table inet filter > /dev/null
+	ip -net "$nsr1" link delete ifb0
+}
+
+# Another test:
+# Shape the ingress of veth1, where the flowtable takes the reply
+# direction, through ifb, as an ingress shaper does; then forward it to ifb
+# from a netdev base chain instead.
+test_ifb() {
+ip -net "$ns2" route replace default via 10.0.2.1
+ip -6 -net "$ns2" route replace default via dead:2::1
+
+ifb_shaper_run veth1
+ifb_fwd_run veth1
+
+ip -net "$ns2" route del default via 10.0.2.1
+ip -6 -net "$ns2" route del default via dead:2::1
+}
+
 test_ipip
 
 test_bridge
 
+test_ifb
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

