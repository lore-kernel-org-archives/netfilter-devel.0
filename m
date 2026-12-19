Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679655;
	b=I1aawZikxFhQQiqox7ipmSUPIqgzfNo0iiMg3lPpA9s738uNGk/+aDO04tYqnHlMwDTO
	 SGWutSuaprp87vdXBG0jzcrC0hbHDatmU7mOq2rSyH9b2LAGb0PiYq+f6zqHVpJ3fHzUa
	 7loNo3fglGX/wo0/NzgNcUzV/YLqv2KsKMJHLmLHmPcJzmMwCa7XxaYN2TcRBVtQ+I6o9
	 CXY/lhBxTb1BABTAjcddeEmp/l0YryHNzVkYW32om1aQFESURyx3GOhvWv+F0hPD8eknV
	 3HuhhIx0jET5vfiQRPVIdT8AMkoQHD3YhcCcL73b1SkdSAKj7MckLZrRSsZltXnRhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
	b=Pa3eXeQUQfmHobfNQHbUk5XvWMQM3Wk41OFhMENXivu/8iLEnGnQdyIwBN0/5UwTa9K/
	 FN2Flp6rX8yJ9I+YsXy/wVkq6OO4QraDay7d7Ng1pVWvTd4UiMxAQQVgDU8ICyUaFt2hP
	 p0toUQf74AfclaAL/W2G9LffokD0QqbLEwpyusDA2QJ2eJGe+da5n5waBsSz5CVTUssVr
	 hrXRQHucIJzCth9PFBafUxOgIpwRkcBGWcLwk0mmTufTGMLgCEUXPhT9LEe3+0ivXdJ3f
	 t7gdCJb5z3zAbEn2sOybZR4dHDplX9C+tRaaY3hFhhacj/uw0LZC1GSYfAHzUVsXj9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kK1BbD47;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D71606A682
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 11:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D71606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kK1BbD47
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3483912a12.0
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 03:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679653; x=1798284453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=kK1BbD47HesasBZCe7Sc5WhU5oRp4dCwUoMXfE1O9x0SpazGrIoRd3Wmwsdrs4ZPjB
         3H73B/VzVXF4v3sOhz5k+kOxjvgVpyQFs5fQdWOYrO+RcH0CNPg1NSHsm3Jc14FSnxjN
         Sw3NqvCya278EQzcmrXLa4SbADi+l2kPBELfRYvc0pIzPBRlhjb4rhveGXpRvf0/kSyC
         WSue6hLDYi/1acmWx19Jk59Lrc7Z8AoCBIAraZf2Mif79eQlzyl/7sZaRV/kEHRWxghw
         yK+5ymH7zhGQjKBRnK/RY8HFf+9hfwjejichDL+l1MOLqSUXNrfOV0rqlOng1xHD5QVT
         M07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679653; x=1798284453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=uC5exv+1GA00U7JTY4oXYU8N/H8UPYZPRIJMg8PCpcqrC+ydWffVIWwvpLHv99Pdnd
         XyDKadfnim23rFJ4PLcoHWJn1BNaromkH/YrsmnrO4mtRiCGb0/m/2IlACZxIppjTU3W
         XJLvytUOJ5MnwkA4X4IN4Rev2DzRJ4d9FntDSQ5d4RFlNsKDsF9LvKgyu4KsFV9uRzVq
         nscxL93k9BRuW+/Yvrgd73wGe2gTQ+DfBUjXvrmNlCbzT6MQBzeyIkL36+gjIz6eQ0NS
         u9K3wk0TUTrNIhGmxDPMQ1yth80L4GLVuuZ3+TvDy2pcfjFZqW4SyDbDVIdv8LwG5A3C
         pZMA==
X-Gm-Message-State: AB4q+uEwHdpuZHMVh+111huQ0NRRaF9IO0LF5Gp1ejqe4UtyddspRM2U
	Pj3KPbDOgQGTTh22oDf8/rL3WKU5P8uxnLeUKDn+0rsWdFzUfpopPtNjt8hfj+MsGreobsL1Zll
	dLxn8npRZ
X-Gm-Gg: AZFdTZcWBR7DRlIDgcQ2eT376B4kB2ObvCpDQHqd/apb1f++DPY9SYMHfv/s409/7t5
	vQltYbyNf3Hdl5Wx0Ms2v6Mw7CMnUUmqLXvSfv9JvwHv/8n+n3i9BGMNn9g0AhCrbtDFl2HNklN
	ldquXzzwcOL/QG5Q2g8Qojzn2AeJYbzG0E15Ml6z9NatAOzkVbhi99aWJgqZL/PQv3SYKD6Gn3t
	lbxrc6xNY8tWhgwhe+CH4c5CHtmCAHpyidFEYuXqf0dAtZavt6ImpZvJS0jZ08b69E+pIKR2MZ1
	d7VrF0hT0xHaB54ANntZbqbbE7YYDF3YnIJWGNyki0n0rlaQFRHqJK+RboTOT0tN4Kdt1Qth8s4
	SptoDZCFH0ETPN6JqTitm3F6KCyS/BZfPE0ps6niONF4hkuarilNmm8WJlQr+ubIKUyY03cDy45
	f8IwGdOQxM6y9Ah9Gp1fLJ1CLXzAn0BETxFBlgWVtWN3yk+6BW8QidWU4PPyl3B1mFPFiQj2yGX
	2pjTLFTQk9OnS1FPMHGx2Iyxj9zit86oJb+WV8aowDcC9qHk5joOhuvyJ3NW/CpAY62FbxWxyFG
	KsjvN/cZP6yZCjZM88a55B8jcqiHLrVjYymAk4lcp2kqGNYtmQPXhtutnMX5nLiJvBUUJ41tjMM
	4uA6liIpIHt9DlzDJF2hfueW9kOE4HXr/3zZFwV8A8isF8QdPdVs7ULV3ajz8rrRZBQHKejRq5Z
	3OI6YIc+XaRYVXge7/IukEIZE+ykHGwvPm44mF646Tg1QUanGZNR84kFnB5ja90rYWX1BaG9tr4
	ZU+4zvwY3Oe45jYLDLloYHIimxSoY593FfarpCfs7NkUitkokPNJdxAdLK+iYWDhC8vsXSarJ8f
	eXYKGMM2vlyLdNvUoheNMvmIBS/VRyOMew==
X-Received: by 2002:a17:907:660a:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c599c739334mr68127666b.35.1797679653034;
        Sat, 19 Dec 2026 03:27:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 1/3] net: bridge: fill a forward path only to a port that forwards
Date: Sat, 19 Dec 2026 12:27:28 +0100
Message-ID: <20261219112730.2589380-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219112730.2589380-1-julius@bairaktaris.de>
References: <20261219112730.2589380-1-julius@bairaktaris.de>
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

br_fill_forward_path() resolves the destination port from the fdb and
checks only that the vlan exists on it. A port in STP blocking, learning
or disabled state, or an MST vlan that is not forwarding on it, still
gets a path, so the flowtable transmits straight to a port the bridge
itself does not deliver to (should_deliver()).

Add br_port_forwards(), the port and vlan part of should_deliver(), and
fill a path only to a port it accepts.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/bridge/br_device.c  |  2 +-
 net/bridge/br_forward.c | 26 ++++++++++++++++++++++++++
 net/bridge/br_private.h |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59a4d4..f5860e88dbe95 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -402,7 +402,7 @@ static int br_fill_forward_path(struct net_device_path_ctx *ctx,
 		return -1;
 
 	dst = br_fdb_dst_port(f);
-	if (!dst)
+	if (!dst || !br_port_forwards(dst, path->bridge.vlan_id))
 		return -1;
 
 	if (br_vlan_fill_forward_path_mode(br, dst, path))
diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e63495548c..3015b28905bd4 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -31,6 +31,32 @@ static bool should_deliver_vlan(const struct br_fwd_dst *fwd,
 	return br_allowed_egress(nbp_vlan_group_rcu(fwd->port), skb);
 }
 
+/**
+ * br_port_forwards - whether a bridge port forwards a frame in a vlan
+ * @p: the destination port
+ * @vid: the vlan of the frame, 0 without vlan filtering
+ *
+ * The port and vlan part of should_deliver(), for a frame filtered at input.
+ * Called under RCU.
+ *
+ * Return: true if @p forwards a frame in @vid.
+ */
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid)
+{
+	struct net_bridge_vlan *v;
+
+	if (!br_mst_is_enabled(p) && p->state != BR_STATE_FORWARDING)
+		return false;
+
+	if (!br_opt_get(p->br, BROPT_VLAN_ENABLED))
+		return !vid;
+
+	v = br_vlan_find(nbp_vlan_group_rcu(p), vid);
+
+	return v && br_vlan_should_use(v) &&
+	       br_vlan_state_allowed(br_vlan_get_state(v), false);
+}
+
 /* Don't forward packets to originating port or forwarding disabled */
 static __always_inline bool should_deliver(const struct br_fwd_dst *fwd,
 					   const struct sk_buff *skb)
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 4125289f72648..6e184fdf0f552 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1054,6 +1054,7 @@ int br_dev_queue_push_xmit(struct net *net, struct sock *sk, struct sk_buff *skb
 void br_forward(struct net_bridge_dst dst, struct sk_buff *skb,
 		bool local_rcv, bool local_orig);
 int br_forward_finish(struct net *net, struct sock *sk, struct sk_buff *skb);
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid);
 void br_flood(struct net_bridge *br, struct net_bridge_vlan *v,
 	      struct sk_buff *skb, enum br_pkt_type pkt_type,
 	      bool local_rcv, bool local_orig);
-- 
2.53.0

