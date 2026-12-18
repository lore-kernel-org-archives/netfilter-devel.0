Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633770;
	b=gZfmwEnAbBvtMK9v5RhF3SUDlHheTbHfr12JJzwYJSzt+LMl+mMBkq8blLmifnfqvxuS
	 raowrfccvWoARGV6/o7WLTNxZ3AYSodx7xomYFe5ghYv79+soCPBl++BEdsHkoi3COrgB
	 YvzBOfVVqXQ4rfUodk8zpvTd03W7ts54oSAFvQNtq7lYeaeiegffPSlVEPUGYC6GUvBSE
	 5dZLhyIUrZJVEpa7h+5pKhjJo6uENCqmi4IAepki07AoCUW3hyhpNy4S9QAXFvzLfqm4j
	 P4/aTlYbaT5cSS4h6VzV++GIOo8MoLiuU05sLs65TOELuz2saMxMwQBdzlouCG9Vt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q+vjH5VSYKRwFvGBSKUZFH6ebUHebpCEgVNdyfOW4DM=;
	b=DIF7qUjzHReXcDR6CfsJGnK+oFx8ayN0SJf3UFcb19a64naxCORorndSpuuGYJMr55DO
	 4hyao5CvphsI9HGBw5tUIlFnCHe0FLbBUssxE2kY9Xit8WlMY5vp97Fn6V4l0wdzN5jJ+
	 uW+7nRCMFDu2un86Th7pqv+c/Wbg0A6Kx5falfNplz2xWa4vX+KOgrauk8m9ViXLebRJR
	 9/NUbrFB6Wf8PXNhm265xrLnkA/th1CWMmhFLERWDLTxPLlWr+2XYFtnGxFAoHiAmpPIQ
	 10pJngXOHA8Q8Euc8PlBFd8H85W6xo9cwTAIexRmvnGezMhztkyszYA3QK72EPunaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGdFh2Di;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EC5606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 22:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGdFh2Di
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c567956a12fso442172266b.2
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633768; x=1798238568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q+vjH5VSYKRwFvGBSKUZFH6ebUHebpCEgVNdyfOW4DM=;
        b=tGdFh2DioAKFVE9wnBCH6wNCzwMGH4MIibrOuSkhSM5FO9SzoVQZibiVCNN7MtnpIZ
         B3sfVl9vxlzgM9VBVfL/UeMSz1j32ryHeH0jYeObn21WJE0iSBNIxHPn/I2gmHpd6H7j
         OvTmGqc9UXdfWIETRgWHiKyHKwcYszhfPXD8skEFzld+ng35e7nkFbXi5A3hO8wTAZOG
         lHfOj/J8PmETrltHXWnJVxb2x/Xwx8T/cmW+09k7niczDRXS3ccoABsAiBHmTA7xtesk
         /57Nu9/XxIZ+fMAWVrXvOlWcp0K6TRS3RJIzzrCDFcv0jFyQYQWXhsZbY2Rzjf2wnCUv
         vYAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633768; x=1798238568;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q+vjH5VSYKRwFvGBSKUZFH6ebUHebpCEgVNdyfOW4DM=;
        b=R/VGhf/vgK2ltI8RItTUVgskGf2rFZIgI8AsKV9RRSVUFIu/5rBm61i+510NeVPZXt
         Y0UCBh26DQVxraP69/l8cLPA+BuJFl7Xc11sofJp2MoK5+k56aQSiZtmnRTU/8trbQ/v
         KneTZ+SPP/DO7gvN6zp7PhvSLpaeZie0lDnuwk8n1GHqDF88i6NECDSW36jBzFT5GY2K
         SALX2vp1RG6NeR0/qHcgoa+kZlVgCa6zy4Qkshk5PWEeRlqc2gq6xJR0bvru1YYhqWPH
         uzueqY/NmuWy3SJL1hqvbRnV0lACDPOmXdnSmsJzn2a51t0g/0vw65FCQ3dji9q/JOng
         nI2A==
X-Forwarded-Encrypted: i=1; AL+hErG/eHreqH3gAgCeUSHpG/+ps98lDYf9auw0UucTPrMiPwWJV2GPGIfgzLqMYjtHlEJ/jGZa+X/nZK6mXUg8pNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYFTqLsG08/e3X4D2uC88zM8tOk77rRBby21xJBbZ8own+xShy
	hhnTrJX06cHOXl8mzIk+5NzIQ7Ej1A3RkCb0+tKpNREaepPYHgCDJR+V
X-Gm-Gg: AZFdTZdBmwVOAwFVbaV6Xd3kPQR/MoEt9+jCVXLfhz1ghcAnKWIuygN/CVfL5l+pScx
	KoAN/rO50T20NJtiJ2VP6+ZITvfi/gyzNBSUYKO2EjfXCXpeoVfgdq5wURmimYv98E9+oXBpSlx
	sHQkDmSBhaOGWs4gzVYDg37mDT5kQUiTV6I5DCFN+ZyzdKa8Ozq9adA/XqdbQ9IXEt/ADjd8yWC
	tF5DylYN1Iwa4En3sXdSUHbCXAuPwJ4avR/gf43d4x2RdY33nyQKgxe3ZGU3daRi5Icm6yclwsc
	uGQdbF05oQFdkhaUD+fA78k+sCquFABLgro+Iel/7D+qhf4f670ISzVb4hKBmNNP0N34+TZwlJy
	P8zLhIWNN7KGawlVYAr2S1FMxLhdJQg5DZhJuzQvKVd8+/ncKxQ20VuDl3qsenfNt4q4jKycsQK
	yNtyRDOliCmJTIX4qtZ+il2cnZy+5rKwqTZYlyQ2EM4gVsevJBLnWgV9FfxgcUXwHACLu270AyZ
	FozHkKcwg4S3fuQU5Q4sxN9QpKKFZzROPUi6xjhflEEgXV9lg4wGsbcgprXm2EoHL6TE1+3D575
	i7tWsCA+/8fsqBdg3QW9E7r3DOct/gLqZeQkJ5mTTYEErZ/Na86vCXbCIg==
X-Received: by 2002:a17:906:7944:b0:c55:930d:ff34 with SMTP id a640c23a62f3a-c56a378b5cemr535306066b.44.1797633768088;
        Fri, 18 Dec 2026 14:42:48 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.224])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16683sm292019066b.87.2026.12.18.14.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:42:47 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	steffen.klassert@secunet.com,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: flowtable: check the inbound xfrm policy
Date: Fri, 18 Dec 2026 22:42:37 +0000
Message-ID: <20261218224237.3839932-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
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

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
Tested with IPv4 and IPv6, adding IPsec policies during a UDP flow, on nf
main (7.4-rc5) in UML, also with the flow in a VLAN, and as a backport to
6.18 on a Banana Pi BPI-RV2: the plaintext packets are dropped now, as
without the flowtable. A real tunnel in both directions and
disable_policy still work.

Not covered:
- Packets that the hardware forwards. A flow whose outbound route goes
  through IPsec is not offloaded to the hardware, but one that only has
  an inbound policy can be.
- For flows in an IPIP or IP6IP6 tunnel only the outer addresses are
  checked.

The patch does not depend on my other series ("netfilter: flowtable:
notice route and policy changes with hw offload") and applies with or
without it. The tests were run with both.

 net/netfilter/nf_flow_table_ip.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..c2453a3b1c59 100644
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
@@ -502,6 +503,13 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	/* Leave it to ip_forward() to drop the packet, which also knows about
+	 * disable_policy. The policy check looks at IPCB.
+	 */
+	memset(IPCB(skb), 0, sizeof(struct inet_skb_parm));
+	if (!xfrm4_policy_check(NULL, XFRM_POLICY_FWD, skb))
+		return 0;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
@@ -1131,6 +1139,12 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	/* Leave it to ip6_forward() to drop the packet, which also knows about
+	 * disable_policy.
+	 */
+	if (!xfrm6_policy_check(NULL, XFRM_POLICY_FWD, skb))
+		return 0;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
-- 
2.47.3

