Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687337;
	b=aETMeayr3+ToD70Uu1BSFZBkUIak4EyJa7OGr2ZeuOyUtjQZkpofVhH8NADvQZHVZ3MU
	 UYJngCONM/zlWaA9mOxuD8i8dIaxbv6sa6XpXa72y0IGX4/de4a6Y6875fBmng4WPNWPp
	 eOfqS0tFYRl/ab8N8urlKMFxlB90QMSsnzE6lvJRp2mrPBWvR2VHLfHBWhaYxAWeGH2Od
	 BIAp3UNECX2NCGxKDorPeVuraz1RnovOr0opYjQAkcFC6HjJDDUePhEVcSaKAOEuvzRXH
	 xLtjie2DOIYRgzvVMskB7RWSjIAinqVgzxY7/04TfpwziiHiY66gqDXb3jXICR9p/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4/MbVLJy5yqxdyQvCdJbSt4kIc+aGhDJPtZbtMKl+pg=;
	b=v97IzpYaEpn25MGlB9i4WzNRZUOC1WUnH5GFdStIBq/XK6Pxms8UzHEdEXiITTdc946G
	 /bpsPCZOtrFVlzjK4JcLhPOpH3UxQkYQWbjpSZRV0HyZT7vG7yG9Uv9B5IseNqNIJaMfK
	 BTsrfwfmbl6pRdu00E2zt4Aeyg+xct7JzA0AzAVv/4K+CuZq+6JfKGZ/Ntx+CbOptREwX
	 oZsB9i45TUP5ROAyXaC1S6dna3ckV9/L3RIOl15pfvgx3+GotPGD7BkUwVecaj0o9lQXP
	 ikQgyJgFDLGpFATsq26e1Rd9sMFsANveDhxDJ/sN2oA50pNUyTw9/ODb5LZJEUsKE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBxypgG6;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0CA606A32F
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBxypgG6
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c599d98db65so41132766b.1
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687335; x=1798292135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4/MbVLJy5yqxdyQvCdJbSt4kIc+aGhDJPtZbtMKl+pg=;
        b=fBxypgG6llnk5+NJdKInMlqgYWo9o/QA5qCHfAiB6aWcRlZ1Wdjo2z8fAyjXFkTGRn
         8JnVpzgyHn4Z+ewLY7uyMebRDdZGHC8ft22Emr+tFMpnwSikzM6UpOgXGVPXXMfyHiTA
         MbcGI/OpB8oTpdJgTjV1yXh2kSw86SjfyBU1r94+3ewsIra9XI8HGjkRzORtjvAwEBZU
         h8M/Hc9yp764wrWwyLvT5kqnNDxYPWkbi13EX+1dl9QHnbQAz+QgX1FUjDiywUh/baeb
         yyb2WGIkgc7J1U7dw6/PAsQSxPol8yDb6GekgHPspYLh6uz8VmX4DdtsKfqKZiGv6ZPA
         I8Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687335; x=1798292135;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4/MbVLJy5yqxdyQvCdJbSt4kIc+aGhDJPtZbtMKl+pg=;
        b=XxP3ODnahxk41eZRrXFFeldpBxdMseg4Iw4haV7BxrfNFpfmeoLxvr0hdngsDfIK43
         fqA5XCZyqxJvBbE1VJHTUMKAjYhqywGwynGTa9WRkIoLthWY0iXUhvVos7oTY3CeJK3y
         myKo9eEA8ton1ZxtdC5oN63A9ikAc16rq/sVU/OC1vT8gtp+zsmPR82TTN+SfK1HFzhV
         cLNHofZtkiFkRpuDpnZrdCDbVCU6fTl4e7J8VyX0ym68peeL62pa9KCatcmevdGu4DCI
         7qJcr5nXVIo8N6BJS1TyHHhqIdAv/VUSeLgaadch4TiaZI9xUXnqWs2m+SfAyR1W8KeN
         CexA==
X-Forwarded-Encrypted: i=1; AL+hErG3I4yT0vj7F4bWOrnTBajGriF33sHuBLs1p7FZ+OvSCtAWCmLuyRYlCUMvslcX241fHu9CG/PcniuSMoKm9mA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHhIL5YIYCczKggCjCQL6CWYjk00ZYA+e8GDHKqUto9E/Cc6V9
	/yizD94eYINqAC5tXIiZpZPyus1W9rC2GipJvVYADAB39AxRTLfl0EDN
X-Gm-Gg: AZFdTZcO1fKS6dCj9RW7KAIFR3NuGDlxlOdDpctXk/f3QfR4EKNkelA9ya6yarP2NQX
	omDSQrB2mc/wqZtFdp2avGDgHeG0L9WgIipOJxbYvE6fpH0XJA5r98FW2rrAI4CVM0qZMo9rqLq
	z3rXjHx9pHCf2SBtDEtP+ma0EazKRNuhJYQkEK0pKba/vr8DgEiY37Bj/jRX7Ga3jSMcVoyD+SY
	h3eFeJGOC52O2FrwKIGgexzJk+JeuwGBtyciEuDr8ugnBBxmsyX4iiIaaW3h6Tuha/FCPTNZkRg
	EkdH5FlGa4PPSF9LgfircuY+ZkJYN0QtWuUg4xNglmtEZpqdVJtic6t8c7h3/k6evrA2xSwckyv
	m4qneorqOFBsF1vGx3kxtA0jC9vDkZz2FARTRaPLv57LQPYCN36mlhGzgzZ2/s0yxr8NQx4lAr0
	XvXAhrsBBpYTX1JJS/HDsREDTZGHgKaYT2tRsIBQA72ufna4T2Ns6Du2SEQy/xqJlPQPAGfU6gN
	EHA5gZUdTvtuEM2Nvbw/Z2KF88ouTNFHK99ATVxrysNlhk8f2tFG5KIp0iAlFTPvCn6vs0PmfCk
	qeYvc4bkLdNoz0UC+A65AzP7ZcwTZkph2W6sQxY0CZUPcNw5a8E4pb9wsQ==
X-Received: by 2002:a17:907:3e8c:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c599c6558d3mr90824466b.15.1797687334732;
        Sat, 19 Dec 2026 05:35:34 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.230])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm40854266b.50.2026.12.19.05.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:35:34 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	steffen.klassert@secunet.com,
	anzaki@gmail.com,
	florian.fainelli@broadcom.com,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf v2 3/3] netfilter: flowtable: check the inbound xfrm policy
Date: Sat, 19 Dec 2026 13:33:35 +0000
Message-ID: <20261219133335.1600025-4-matjss3346@gmail.com>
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

ip_forward() and ip6_forward() drop packets that should have arrived
through IPsec according to the inbound xfrm policies, but did not. The
flowtable does not check this, so it still forwards plaintext packets
that match a flow.

Check the policy before the flowtable takes a packet. If it fails, pass
the packet on to the normal path, which drops it, or accepts it if
disable_policy is set on the interface. Do it before the flow is
refreshed, so that these packets do not keep it alive. Decrypted packets
have a secpath and pass. Without xfrm policies this costs no lookup.

A policy can be for one output device only. Attach the route of the flow
for the check, so that it sees the device, as in the forward path.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
 net/netfilter/nf_flow_table_ip.c | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..27ab4208df7c 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -16,6 +16,7 @@
 #include <net/ip6_route.h>
 #include <net/ip6_tunnel.h>
 #include <net/neighbour.h>
+#include <net/xfrm.h>
 #include <net/netfilter/nf_flow_table.h>
 #include <net/netfilter/nf_conntrack_acct.h>
 /* For layer 4 checksum field offset. */
@@ -472,6 +473,25 @@ nf_flow_offload_lookup(struct nf_flowtable_ctx *ctx,
 	return flow_offload_lookup(flow_table, &tuple);
 }
 
+/* As in ip_forward() and ip6_forward(), where the packet has its route: the
+ * policies can be for one output device only.
+ */
+static bool nf_flow_xfrm_policy_check(const struct flow_offload_tuple *tuple,
+				      struct sk_buff *skb,
+				      unsigned short family)
+{
+	bool ret;
+
+	if (!tuple->dst_cache || skb_dst(skb))
+		return xfrm_policy_check(NULL, XFRM_POLICY_FWD, skb, family);
+
+	skb_dst_set_noref(skb, tuple->dst_cache);
+	ret = xfrm_policy_check(NULL, XFRM_POLICY_FWD, skb, family);
+	skb_dst_drop(skb);
+
+	return ret;
+}
+
 static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 				   struct nf_flowtable *flow_table,
 				   struct flow_offload_tuple_rhash *tuplehash,
@@ -502,6 +522,13 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	/* Leave it to ip_forward() to drop the packet, which also knows about
+	 * disable_policy. The policy check looks at IPCB.
+	 */
+	memset(IPCB(skb), 0, sizeof(struct inet_skb_parm));
+	if (!nf_flow_xfrm_policy_check(&tuplehash->tuple, skb, AF_INET))
+		return 0;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
@@ -1131,6 +1158,12 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	/* Leave it to ip6_forward() to drop the packet, which also knows about
+	 * disable_policy.
+	 */
+	if (!nf_flow_xfrm_policy_check(&tuplehash->tuple, skb, AF_INET6))
+		return 0;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
-- 
2.47.3

