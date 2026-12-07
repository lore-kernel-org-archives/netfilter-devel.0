Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671256;
	b=Dq6lek7lMYz6kZH9ZK/sj4jfU7Ua1s7/4U+rNw4e7EH00EqDTI7YtJIK1cnOJ1ZdNkgu
	 Hgb1LMUjqGCbBpfbP0DRl5AlClrpwDvfe2kV58sHuqLQ3AJMOdNCKrv15sLK+vz51RFt0
	 IBMIbOMo2ZiTu/hBYbt6DrfWFC/ESpEH361bSXj+HfTXO9VpB4RICvybFMWMMLgVT5mHW
	 66q+ud/fJ5R3G0e21xw7SHdD//LN774k7asZVpD0bnDib6et71EpVqS4v9YhIX0KVZFqz
	 FYSDocgsop0OobfDbjlx9wuGM1Tp65ojgNaMPrHW5AWryQ1H/JLtdG5XFZRlpO9t+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fCyGNwIi6hfoo48anNDCrfojCcck3vCNFTR6z37QoEY=;
	b=x0rXRBQs2iECCVfWbrV5cXMtpuyZlBaXDwA43w9tlHRrYnwJbsm/tAq9Sukz5YlGsYss
	 g9aXQ3mU1WptCglZit19A8b0ppwHxUwXsTUBb4SIipb9c16yTFjSzTyHF2TSJdkhbRSv/
	 T19kPvc/3SsjkxQTLCkeLryvdCb63uWui8vnLHWnTE8JitXIcIj0Bzy09cnhUVlFbVGB8
	 W4x+MloxAhZDz2iiO/9PXSjek0eI5lMRRBINtf0HQdOMYZrcOVnRRwH+BW4BmV/xj1xHK
	 Eie8uFrAEWYpLmA8RMHN970pk1DiSeuKN4asCveralV+xtcyriiRIyhDcd1RCggOLqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1bMdL4t;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39452606A31D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 19:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39452606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1bMdL4t
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so29187985e9.3
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 11:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671254; x=1797276054; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCyGNwIi6hfoo48anNDCrfojCcck3vCNFTR6z37QoEY=;
        b=D1bMdL4t4uoy7lJ8gC+5yAwiVUpwktMFa6G7cJMfdUGJVaQ+3ObU7EqIHapLSF8E/9
         1DyTHj6Fx6M8CJXnTtqpEJuyCwXti1IXVRTbU6rdZUH4uSUdTNkKUbqhcvKlC31hKW8Q
         5Z0SbXzKnOasI4OdZKLN1EUMN1O4kR/IzEqtqHDBF6DBqglf+ZHjNaB8nx1ac7dB+IAU
         b5cwCTDt4s129VOU1p9zMW8asF/fG28KoR649UOIEbWoJutPe9A+GuwEvcmNUUxQzjsj
         BEQmsD99eRgbZdRBDVoCLbzgCsU0BLrk6KwDHc/9Ta1RACu2ToKSJ1WTj9KPMKPLbhaP
         mH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671254; x=1797276054;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCyGNwIi6hfoo48anNDCrfojCcck3vCNFTR6z37QoEY=;
        b=Izh4NMtV0p1YNQKMLCwfXza54nyuhN8uV1rl76aCvR+4YZhFx7LYAKGuMe93Pp8i2s
         YkXAlqMGgaI8oEXmrDGhGX1sXNvDVPvr72XmIkWiz2CWwfK54n3ereCMzylPJcnMPVj9
         dEjLTyJTS0TpHnSlyHTTq8eqnufE+NidABs8vD7rH34AC9ign7WmXrNjt9H5f6SXKlRH
         xzijPIK/2whaCh9SGSXvFui/VbZ/h/hKGxVD2LD4T+4QxkkIJDM7iJqUHJz3/WFOeCD/
         07u731Gg0XnhW/Fe3oexnyQPp7YtjT64bxgxdlG/Alx4RV3XmowS2pN13+CEmTSiVo81
         6ATg==
X-Forwarded-Encrypted: i=1; AL+hErHDTQG7nTM/KRq6CzdHTHeHHBnBj461YPJ/6KF6qP8gVP1Jlh5ZKYi1LmHkzzWo0nzV75eG8HkablSmN8C+o8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M5Lf2RlfIac5dSq/rnoGkZIk3MI1iWSixmmJLhIHo0FIrWuJX
	DQflrnMTLzOQXzHp9Puntxm/1ubwKi9phtH+YxQxXQuZjFl1Nrt6Z9sU8Frfc85Ji1o=
X-Gm-Gg: AZFdTZc4mQQYRvNncLMoJ7gPi6i7M6ZQZNAVEttL3kJzbmhUxl1nBIirpCAyr0Bnj5p
	JTBfb3QadEKZua6eQOkmU/BYW/alCUniwXTyX81H9ieLDLcY2GLruYjUA3oDTHwXvJNVrtVfd1k
	ydR/yqxN0f0OrlfsqfH7vQzU8ynP1yxfm7HM2AFBx7WZ6cnM+eJYyg8urD3Iih7ZkRPn1jydFu8
	Vc5KOFq9QfnmUADPCW5ILWqk9KTD10zBBKTbbRdVuFftfJ8RWGK0tTDSTgZyFsw7W1r9thqBVqT
	BkpjrXl754zEfLbXkt5wEjBA/CTlZLU1/dICxe5HqfPxfoCxSM3FDrVHib1xF9STXG0H6/F/MYv
	k6hFEOcOtZywGG2kEb4uzAsriC1FMIyoa/ECkVA1YcacoGpQFOT+ZHzn0e8DEgFegSgoSlZlUgJ
	PcgmiIRbPZ8Xuzvhgevq4dRm2dgM2SauHwXVo2XSBidazrZJUUOMvoWFq+4mpmrFz1AMnCv+qUO
	5nCj523wodSQk26c/alXcPvWGmr9akfbmJTcIYNHpV1lwSBbHthz7pOuu3xQHex6Jobhx8XbQZR
	P56ygHG+EpWv5yl+FpqkYFlw6TVUUGO5ZNKWbeo9GZkgutgfujs=
X-Received: by 2002:a05:600c:8b67:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbeb8d3704mr247489445e9.22.1796671254331;
        Mon, 07 Dec 2026 11:20:54 -0800 (PST)
Received: from EVA.localdomain ([88.247.131.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc074551d8sm3203925e9.4.2026.12.07.11.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:20:53 -0800 (PST)
From: Sergey Pavlov <spavlov@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_conntrack: set IP6CB->nhoff after IPv6 reassembly
Date: Mon, 07 Dec 2026 22:20:49 +0300
Message-ID: <179666957685.1368136.9488083205276593049.nf-ctfrag6-nhoff-patch@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Since commit 951dbc8ac714b04c ("[IPV6]: Move nextheader offset to the
IP6CB") IPv6 local delivery takes the type of the next header from
skb_network_header(skb)[IP6CB(skb)->nhoff], and ip6_frag_reasm() stores
the offset of the byte it patches for a reassembled datagram.
nf_ct_frag6_reasm() was not updated: it removes the Fragment header and
leaves the offset at the nexthdr field of the IPv6 header.

Delivery then takes the header type from the first header of the
unfragmentable part while it parses from the place the Fragment header
occupied, so a reassembled datagram that carries an extension header
before its Fragment header is parsed with the wrong header type, and
conntrack and the netfilter hooks have looked at a different transport
header.  A legitimate [Destination Options][Fragment][UDP] datagram is
dropped by delivery instead of being delivered.

Use the offset conntrack recorded for the first fragment, as
ip6_frag_reasm() does.

Found by running fragmented datagrams that carry an extension header
before the Fragment header through a conntrack ruleset, and by comparing
nf_ct_frag6_reasm() with ip6_frag_reasm().  Tested in qemu/KVM guests on
v6.18.65 and on a 5.15.193-based tree, with and without this line: with
it such a datagram is delivered with the header chain that was sent.
The function is the same in mainline v7.4-rc6, where this line was not
built or run.

Fixes: 951dbc8ac714b04c ("[IPV6]: Move nextheader offset to the IP6CB")
Cc: stable@vger.kernel.org
Assisted-by: OpenCode:GLM-5.4
Signed-off-by: Sergey Pavlov <spavlov@gmail.com>

---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a..708dbec 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -363,6 +363,7 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 	skb->dev = dev;
 	ipv6_hdr(skb)->payload_len = htons(payload_len);
 	ipv6_change_dsfield(ipv6_hdr(skb), 0xff, ecn);
+	IP6CB(skb)->nhoff = fq->nhoffset;
 	IP6CB(skb)->frag_max_size = sizeof(struct ipv6hdr) + fq->q.max_size;
 	IP6CB(skb)->flags |= IP6SKB_FRAGMENTED;
 
-- 
2.25.1

