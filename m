Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533976;
	b=c6XYqyUkj52AKVRvbZ5SIShFtKfYZy0F54vfmG3ywOD1u16C/QpVHzvW1dGYL/Js63sk
	 7ureDYZJsWhMhS++I54VlT/e7i0HRA8Y8rYWdQNb2m8CQ5bTEVKTJ5cbn0T9MBLYzKJb1
	 ZKEIDLEiaW+AJrOPzeNH0hwE3Nt/h46jWmCNnCewmjr7/B/DOdVa0+3DbPg8RwL85gftn
	 fI3L1v3e6oIv44c60BK9FLfqeMFUPd2QNw8zmTBsCbhwCdb2aUFKgXBeIIknNjk/kkpJ7
	 A2btZRfxkOkCp5YHY/Drh/SqWqAHbwVDlgjK398mRGb7ju9rxnhfov4mxxAnhpSgxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
	b=BwNLSRovTp8Droc53SjEFH5JFC9QCVdwTUnsgCr2fko2TW0L8eMMAREqHflFO35lME1N
	 NhyGXGWnTYsyDxh5+oUuSiTJmotmSTKXT+aCwgWtE13uM937m1SvEaeXKJBZs0kbZkpoh
	 jFbUobLh6guNo/Cen5N8lbwloLRyQyEJOiYbj8LZvmYnxYstT7+JmHRobf2ZD94s+D/mv
	 EAbdjPZeMjXQen6mqUQjzwGIdPoXJ3uiTeczQpU/S+MG834lu+jbAy8D2pFvDSGZ3Au1l
	 0CH7VvDCafP6RMlB5EcqfgQhnodANf7Cv2bHB5LxbJiZM81d+9w5U1cXKMUE1ScSI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adKYqUTn;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38184606A335
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38184606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adKYqUTn
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7369591eec.1
        for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 00:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533974; x=1799138774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
        b=adKYqUTnvYoFx4AOGgHY3QOEwhuOpmUl/cUy0xV9Hs1QV/feAlaLJylttSQ/jZ8d8r
         JPQdPk3UebWL6IjQQkjAhKMcMIumkI6P47FnkW5dcY+d45WQqa4+fNfENchfIzihxOKg
         gXgXVwczDYLa6J0FRK3LOlzJckc9tDfcdG3vegigoJ6VakEvP5+IcctTNtGqok3Yt0/o
         JGuj3efVm5LjT4GLD3rbQW/LFYeNt8lmn9QU9Efk30tYK3C0iWTu+5rUCOAEQBtQpgqj
         c6Gn6kSORjkABPeu6doDKObXb2zwu3DS3QwtVdMjj8Cucjbx5gdcapDloun10X88Gbmt
         fJYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533974; x=1799138774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
        b=ybB1BiwrkZBg8MvCDnYDnLkLTJzy4fYgnI5SpedCFUuttcXmk/SbJAO2d6jWbS9dmH
         PyrTL8I6y7MbpUxZhwlqHtp2ItXfIKdHFgsoPoek/Z6YHEf+z3fPCeBjGJ3EBoFLUeVc
         CibR6THXBqxQEETYh2cw2Js2uPEXDVPwTr+e6vD6bRkK1EMkbFrz1SgjLAHJyreHQLdZ
         cGIQUtXzly6d69FpDByFo+xv98zK/TofELS2vgCng8Em95jRMZfcdsZEGD9Pp6ZPRp9Z
         seM7ypfP5Up84fCpwdleI9Yg8vZ9dDun90aaSnSZaP3OF7zOSInM6U61N4qRaxIFrPIk
         Fzfg==
X-Forwarded-Encrypted: i=1; AL+hErG3JVDT8hiN++4peS7leuPDIBqG26Tc0VTPJqT9THBPHXFqZOmI0GToMP469Csn4rgbK8MEWJ/xkOdVPpyFzdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqKVSQC4Hat/ANivexI2YU7f5dvjaVAyIfn4K2ru4PPbokkZ6h
	baltUumxy/Cie6v7UF7I5jIYZfQ2XEu7rIH3vQd2/daMdQv5QnngRDr2
X-Gm-Gg: AZFdTZefMsAu1M6zAY+6Kq+blcRcLBbIbN+LlihdmcNepZxsUFmNdUeh5KLtJqjD291
	TSn4EqqVsexMuVlGgpN4HFDFKieBWFXYxomiViESv+XPPWupOAvoEIKPxxAZMEw5vOHYfvQ51kc
	zND9Ix3NoMnTZtjx8eqxqexE425qvn5JtKo8uhb+3uIaNwpbHdW4rTqFbKcUee1as0DfvF4b5at
	ilTZkO6dDvOkvUXNnXO7nswyJj2BLTcCRVH8hRt8dp7VuPq8owzA2FcqehXvQ5QEDXagDjmeNp7
	6cF7Bu1dswP4zDFvzNarUhv7bqhbdktq4w0fb2mJfmJ0E1Obu2tKbaleSL3g1jozFXQNY8ZqQgN
	gXDUfCEuxR0CJwWK0KeAqQ/40Ca/BRsNMYsLim5sVA2LJrey+s4Vi9AOi1ygGvAlpFksgoJEcNY
	2pHZ3aTDlyfiDO4gyWdiQSiNdQp4IQocti6qcokhu+YeJWzRjiOcZ4vVPgqVCjbCBE7VK2ivGkt
	f0uX1AE5p1tqJ+Lh5kvo5qAISr5Kupbi2GvofTo/+LhgxpeKGS2UPdVTer1A7GbG7p7L3y3PQaa
	vF/aEP3tuSdCRIZiFjs6Qytj55gQ2tcmB3yEgTzMPyt7Frer6dNOmeM=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr31991455eec.31.1798533974064;
        Tue, 29 Dec 2026 00:46:14 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm73427816eec.3.2026.12.29.00.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:46:13 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: flowtable: trim packets to declared IP length
Date: Tue, 29 Dec 2026 00:46:07 -0800
Message-ID: <20261229084607.887461-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The ordinary IPv4 and IPv6 receive paths (ip_rcv_core() and
ip6_rcv_core()) validate the declared IP length against skb->len and
strip trailing link-layer padding via pskb_trim_rcsum(). The software
flowtable ingress hooks nf_flow_offload_ip_hook() and
nf_flow_offload_ipv6_hook() bypass those receive paths and forward skbs
without trimming.

This was discovered at runtime when forwarding wired LAN traffic through
an nftables flowtable to an ARPHRD_NONE TUN device used by EasyTier
v2.7.2 on Linux 6.18.68. With the 14-byte Ethernet header removed from
60-byte minimum Ethernet frames (excluding FCS), 40-byte IPv4 TCP ACKs
without TCP options arrived with skb->len == 46 (an IPv4 total length of
40 bytes plus 6 trailing zero bytes) and were delivered untrimmed to the
TUN device once offloaded. Because EasyTier v2.7.2 rejects packets whose
buffer length differs from the IPv4 total length, it dropped the padded
ACKs in the affected transfers and stalled TCP downloads after ~50-110 KB.
By code inspection, the same omission can also affect 44-byte IPv6/GRE
packets over Ethernet when CONFIG_NF_CT_PROTO_GRE is enabled, and
untrimmed trailing bytes can also be included in outer header lengths
written by nf_flow_pppoe_push(), nf_flow_tunnel_ip_push(), and
nf_flow_tunnel_ip6_push().

Validate the IPv4 total length or IPv6 payload length of the IP header
selected for forwarding (accounting for encapsulation headers in
ctx->offset) before pulling transport headers in nf_flow_tuple_ip() and
nf_flow_tuple_ipv6(). Keep the full skb when the length field is zero on
a TCP GSO skb, and fall back to the slow path for invalid lengths or
other GSO length mismatches. Trim the skb with pskb_trim_rcsum() after
the forwarding eligibility checks and before skb_ensure_writable() and
flow_offload_refresh().

Runtime-tested on hardware running Linux 6.18.68 with the equivalent fix
and software/hardware flowtable offload enabled: packet captures on tun0
showed 40-byte IPv4 TCP ACKs instead of 46-byte padded packets, and
previously stalled EasyTier v2.7.2 TCP transfers completed cleanly.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
Notes:
- Rebased onto netfilter/nf main (commit 4fce10a18a46, where
  net/netfilter/nf_flow_table_ip.c also matches netdev/net main
  commit 38541e187605).
- This rebased nf patch was compile-tested with W=1 KCFLAGS="-Werror"
  under both CONFIG_IPV6=y/CONFIG_NF_CT_PROTO_GRE=y and
  CONFIG_IPV6=n/CONFIG_NF_CT_PROTO_GRE=n; runtime hardware testing was
  performed with the equivalent fix on Linux 6.18.68 (not directly on
  an nf.git kernel).

 net/netfilter/nf_flow_table_ip.c | 34 ++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e..8ff2e8364 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -150,6 +150,7 @@ struct nf_flowtable_ctx {
 	__be16			ether_type;
 	u32			offset;
 	u32			hdrsize;
+	u32			pkt_len;
 	struct {
 		/* Tunnel IP header size */
 		u32 hdr_size;
@@ -213,6 +214,27 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 	}
 }
 
+static bool nf_flow_may_pull_l4(struct nf_flowtable_ctx *ctx,
+				struct sk_buff *skb, unsigned int base,
+				__be16 len, unsigned int needed)
+{
+	unsigned int end = base + ntohs(len);
+
+	if (unlikely(end != skb->len)) {
+		if (skb_is_gso(skb)) {
+			/* BIG TCP may leave the IP length field zero. */
+			if (len || !skb_is_gso_tcp(skb))
+				return false;
+			end = skb->len;
+		} else if (end < needed || end > skb->len) {
+			return false;
+		}
+	}
+
+	ctx->pkt_len = end;
+	return pskb_may_pull(skb, needed);
+}
+
 static int nf_flow_tuple_ip(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 			    struct flow_offload_tuple *tuple)
 {
@@ -253,7 +275,8 @@ static int nf_flow_tuple_ip(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 	if (iph->ttl <= 1)
 		return -1;
 
-	if (!pskb_may_pull(skb, thoff + ctx->hdrsize))
+	if (!nf_flow_may_pull_l4(ctx, skb, ctx->offset, iph->tot_len,
+				 thoff + ctx->hdrsize))
 		return -1;
 
 	switch (ipproto) {
@@ -502,6 +525,9 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	if (pskb_trim_rcsum(skb, ctx->pkt_len))
+		return -1;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
@@ -1065,7 +1091,8 @@ static int nf_flow_tuple_ipv6(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 	if (ip6h->hop_limit <= 1)
 		return -1;
 
-	if (!pskb_may_pull(skb, thoff + ctx->hdrsize))
+	if (!nf_flow_may_pull_l4(ctx, skb, thoff, ip6h->payload_len,
+				 thoff + ctx->hdrsize))
 		return -1;
 
 	switch (nexthdr) {
@@ -1127,6 +1154,9 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	if (pskb_trim_rcsum(skb, ctx->pkt_len))
+		return -1;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
-- 
2.43.0

