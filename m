Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687331;
	b=Mpv1SmJ4HU/hjVoFU8j6IQzuvEsr2vxR19Ty5uKQzrlFkEFPOfUWLAkfOP/INe1tyQKp
	 o/Q5DLJQR6XYoji4+/EUw4mcDmWcK3QTJn2h3588XE83NU/2j8TyODvflWwpN48mymVrw
	 n3Jo2oWN7AfcAm7cj6Yj0baYFKQPU3/HuWFEuzz1LlNmZC969yK22HMhpkS69FmIcfmvQ
	 uprlGtD3p5HYIwynZ1H5VkL4ID4JLmRV6E3bFrxlAqZa3aCHxrcdVRZNZuPOl6SrLOuQT
	 evrHTEdc2hKLLyTlvjvJ4TrRQJ5G9novVuzsD0B5JjomVo2yGmEmZXjA6lt/42Tan4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gn8ZTdJexdQm4n4nqABH504ONuqi1UYzJJl8cegXoq8=;
	b=n83+/6tCRu4JdGC+YB3lDrUOE36SZyP8HSx4C2cOINHg33rqW1m+1GzTfnQ4SJ1uH2GC
	 95VFmKb4J9ri/mGxqzYEHBv1aO7+3MzjaA2/r5ONKuOn5dTzjz8JLW+7JCoXS6NLvHBao
	 pb7AfLaanZAitnNrUS0cAD/8z7sH5xB/UpS13kfNbvsvMolXOfsnuor8c5ZbtITfqd1ef
	 32mHXbOOAZ0NGTLtmXabOhO0DtpET1R3gizEEVfIlgInIh2L5FCtATexxqLBIpvWKVy1W
	 jFoylYKw0LJfjZkWQq1rlwSaWnwyU0B190B4JqaNp5Qtkj8AaZTR+/vlKSgXO4YR9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+LTYuYD;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7582606A32F
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7582606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+LTYuYD
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56b64846dbso351446366b.1
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687329; x=1798292129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gn8ZTdJexdQm4n4nqABH504ONuqi1UYzJJl8cegXoq8=;
        b=t+LTYuYDj+Onalkuou+I/UxypDXChOk1yfpLRaeLUOurUTyELXG6DfJJLubEYjYs1v
         RLbpCsS2ADaej6+q0S0pvUk0VnWR0FTsEr1ZIjTcy3z+xWzRKzfrGQBaEMoKrC6tKfUx
         2tWrLlsqM3drhhKiBCnm21C4TWAeOlrhiJwV7ItmRkfFHsMcB/6yxhxDIfPIk6wmzq4k
         WHjNapGyiQbGW3ZvH5230aAtlAmWBOuNgQHxPN3qjaDbhZ+9SDMzx+8yvEpV5+/pzRsX
         WHOQeFIRFLLhtfBO5FZ+kWy17SBjPvHBMVhrVAXHexlSNJL4wQxJetIw0D4izZY1R2BF
         EbXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687329; x=1798292129;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gn8ZTdJexdQm4n4nqABH504ONuqi1UYzJJl8cegXoq8=;
        b=IC12K4eqfrRdz0HKWkh76Qbmhx2oPKZYs/Dw/29m9oy2mdJYnPj1PC+lGxdnR34tH9
         XG6Ic/jp4MykGgn+EbUUDHSRBbfTSl4v4Zw5nAierwIAcTEiPjB/xu6zzLahSF/OtEPN
         P91tWb9wYbRg9pz/KlA3P92/OI8PMqQ5CsESPpV4TtCgLujJH+QtdyE4agjhDFrmLVsG
         WZUYKlXDIY+XA8dCw/+TR5eXP5YyyZStBggqpTyOdYlilaevpBp+dLntao7MFEzkEuqL
         xe023gVOV3c29NonBChYqpSNUKwi2cxPW+LEtDFF68BGzFOugZ9MQnSAvKyOFpiSqmJL
         1B5Q==
X-Forwarded-Encrypted: i=1; AL+hErFaOICubjrTYfGi8Mih0YjaeW2+HgCxbs2vikV7yJJ7SGMNzdwnL8g1NLKw2SxdJCrJxWGIEQeS3tgPGimGPXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP8zN12S/tDgzzV8ZpcMqak6YDhllda4fMXC4O+R5rqDYxz1vO
	CMh1XGznOU5mPu7VtehBR3v3X91hM3TSAEqXzRKXsmowNcugo0V7zx9b
X-Gm-Gg: AZFdTZfmJge+DyFiXyQprks3FATM3HXkX4AwcLB/zin9gvf5g3c/h2kPxjcBAO7VJxR
	sp55rNCkKv0HsuUBhWhkk2y8rIZA/3iT+TlOx8+p0HnaY3w06Dikt1Ewk8wyEPqT6MOiEpmxG7I
	Y842zukh3hA6QMZXJKscnxaGQav6ILLDsIY/kDZgqi5MaJizyNh+KP+oTQar51Detr/daZkV5HH
	gI0V5FfVCu2MN/Qvh1sm6MGpuV/ZNHg6S/AHOiQfc+ee23QkHvWDXHGJ2pWkVKSXtvJBHV2zyvn
	DUyK5VDzJxqI39CFO+W3vW6X7lB3hrFDrz3rM1gztYjH4V79A8Q8rd9mBx/2xpv3J8wCxvUAx0i
	LN4pfTvrABUT53P2YxI1R1sJ07coAEqxS0Lo7YT6QC9GGFr7Wfi9cW7af4P8mf40dVE8WsC3tgl
	UHpxWbApEbpvUcc5A2rMtaIc7AzGAGFAyVeFtrRWFUC/KyzOJzO5oFvm2xFeGcxdDP4DKMk+C5A
	tY1Klo7VoRAlwYqZQX0tefRX57cAAdN0AE36NwTGTb4a8RbGrXr/qbfk9+Gp3YfCsahLoZt8XuR
	haXLZCD/GMmtrZUfhiKD4OQN4+NtVbHxqpx/f6mFds0WVDkzpLJdfzO6xw==
X-Received: by 2002:a17:907:394d:b0:c55:7294:38b3 with SMTP id a640c23a62f3a-c599c53e807mr89965266b.4.1797687328979;
        Sat, 19 Dec 2026 05:35:28 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.230])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm40854266b.50.2026.12.19.05.35.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:35:28 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	steffen.klassert@secunet.com,
	anzaki@gmail.com,
	florian.fainelli@broadcom.com,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf v2 1/3] netfilter: flowtable: look up the xfrm policies after NAT
Date: Sat, 19 Dec 2026 13:33:33 +0000
Message-ID: <20261219133335.1600025-2-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219133335.1600025-1-matjss3346@gmail.com>
References: <20261219133335.1600025-1-matjss3346@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If NAT changes the source of a packet, nf_xfrm_me_harder() looks up the
xfrm policies again with the new addresses and ports. nft_flow_route()
does not: it takes the dst that the packet has in the forward hook,
before source NAT, and for the other direction it only does a route
lookup. So the flow gets a plain route, and all packets after the first
ones leave in plaintext.

This happens for example on a router that is an IPsec client, with the
LAN behind the tunnel address: the outbound policy matches only after
NAT. It also happens if the first packet that reaches the flowtable
comes from the other side and did not arrive through IPsec.

Look up the xfrm policies for both directions when the flow is set up,
with the addresses and ports that the packets leave with. Flows that go
through IPsec then use FLOW_OFFLOAD_XMIT_XFRM as before. If a policy
blocks the packets, or there is no state yet, leave the flow to the
normal path.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: a3c90f7a2323 ("netfilter: nf_tables: flow offload expression")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
 net/netfilter/nf_flow_table_path.c | 69 ++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 841f099434d9..e19ca8689ff9 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -10,6 +10,7 @@
 #include <linux/netfilter/nf_tables.h>
 #include <net/ip.h>
 #include <net/inet_dscp.h>
+#include <net/xfrm.h>
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_tables_core.h>
 #include <net/netfilter/nf_conntrack_core.h>
@@ -269,6 +270,62 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	return 0;
 }
 
+/* Look up the xfrm policy for the packets of this direction as they leave the
+ * box: with the addresses and ports after NAT, like nf_xfrm_me_harder() does
+ * for each packet. Consumes the reference on dst.
+ */
+static struct dst_entry *nft_flow_xfrm_lookup(const struct nft_pktinfo *pkt,
+					      const struct nf_conn *ct,
+					      struct dst_entry *dst,
+					      enum ip_conntrack_dir dir)
+{
+#ifdef CONFIG_XFRM
+	const struct nf_conntrack_tuple *tuple = &ct->tuplehash[!dir].tuple;
+	struct flowi fl = {
+		.flowi_oif	= dst->dev->ifindex,
+		.flowi_mark	= pkt->skb->mark,
+		.flowi_proto	= tuple->dst.protonum,
+	};
+	struct dst_entry *path = dst;
+	union flowi_uli *uli;
+
+	if (dst_xfrm(dst))
+		path = ((struct xfrm_dst *)dst)->route;
+
+	switch (nft_pf(pkt)) {
+	case NFPROTO_IPV4:
+		fl.u.ip4.saddr = tuple->dst.u3.ip;
+		fl.u.ip4.daddr = tuple->src.u3.ip;
+		uli = &fl.u.ip4.uli;
+		break;
+	case NFPROTO_IPV6:
+		fl.u.ip6.saddr = tuple->dst.u3.in6;
+		fl.u.ip6.daddr = tuple->src.u3.in6;
+		uli = &fl.u.ip6.uli;
+		break;
+	default:
+		return dst;
+	}
+
+	switch (tuple->dst.protonum) {
+	case IPPROTO_TCP:
+	case IPPROTO_UDP:
+		uli->ports.sport = tuple->dst.u.all;
+		uli->ports.dport = tuple->src.u.all;
+		break;
+	}
+
+	if (path != dst) {
+		dst_hold(path);
+		dst_release(dst);
+	}
+
+	return xfrm_lookup(nft_net(pkt), path, &fl, NULL, 0);
+#else
+	return dst;
+#endif
+}
+
 int nft_flow_route(const struct nft_pktinfo *pkt, const struct nf_conn *ct,
 		   struct nf_flow_route *route, enum ip_conntrack_dir dir,
 		   struct nft_flowtable *ft)
@@ -308,6 +365,18 @@ int nft_flow_route(const struct nft_pktinfo *pkt, const struct nf_conn *ct,
 		return -ENOENT;
 	}
 
+	this_dst = nft_flow_xfrm_lookup(pkt, ct, this_dst, dir);
+	if (IS_ERR(this_dst)) {
+		dst_release(other_dst);
+		return -ENOENT;
+	}
+
+	other_dst = nft_flow_xfrm_lookup(pkt, ct, other_dst, !dir);
+	if (IS_ERR(other_dst)) {
+		dst_release(this_dst);
+		return -ENOENT;
+	}
+
 	nft_default_forward_path(route, this_dst, dir);
 	nft_default_forward_path(route, other_dst, !dir);
 
-- 
2.47.3

