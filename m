Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600767;
	b=jC+dTAwAkwjBBUF9mEWr1f5KZDhTVrVd/ew2axR5IXTNyRm3Z4rzgDdn+wcsvF2jJ7n6
	 7TJYt+tH/CjpE0dTlPQSaSn64Jrrs1Pe7y7Yi0EmwBZW6SYZ7dEXbOobE6SXL6aV7PZ2H
	 MlEhgL8So/AWgyF+lPBUYWwcY0io0shQxSlTFo7QipNAbGBljUTZP/4xENQiJej2FOhi7
	 wZ5nhTjpPfqppGeXqI7LnEOTp/pDvt1wlFd3Yc3+JkPFdX6oRIHyUJR6RWMy75Bx4ON+b
	 kajJLOKwSGF4Khce7HnACe6v6i6Fxv/JUl19mGK+wv/wMGKGCGNw00J6x0LLi9iLL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600767;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=d8vB4RkOnUdyH3efI/RatGZo6lR+R4tEF03IBhGsa1A=;
	b=nRrdSR6WsXS46CwnU4KAq76wpe6r2hURZgis/gxKi17rpbMYV8k+rVsh0v19ka6tihsa
	 pzk5hR9JnDNo/9LTOl6U0QXL/2nMPbpbciT1oNCN6ye9XqYuHsoggrNllDQ0fovdF8Yiy
	 ixxVPDLuHT0IgeOaXLK4M2QUrkly+kccMiLRx8xuHWn2wRGRIqlDMpaGT8q/qw7xM0HmB
	 mHTam5ydaOxzg+wrtVM4yxj6vjvJVwLPdEXJ9zexlahD2n1qfk0x8/1V0knOx53Zrh/8E
	 a90NqDtck+LH2UWlEXQ1QVXp2gAZ+xsW6TWUjtYr9gjoGb4ukbneEHW8aQrQvWuSh1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=LJiejICr;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131B6606A321
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 23:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=LJiejICr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796600764;
	bh=d8vB4RkOnUdyH3efI/RatGZo6lR+R4tEF03IBhGsa1A=;
	h=From:To:Subject:Date:From;
	b=LJiejICrUB7JDKFiF5j/AviHurE5xYmeAPehraJay04AADR6tXrGUzyduotp7KfuP
	 KWB0kHMmCWlwLrsqdtoRKYJUbtpgxKdZAhPst6q19/OGox4h/GXVhENUuNuW1ep0+2
	 u8nExVpck3Q+xwPPNAWEHv2EIH7i66tkKzjye/ggIF6HmiROfICsDrRuZyQm7hiaR2
	 D41LXgnv9i9w4madtqQWewF+Tsa9j4dI3PqkwcGMHvtHdf3VJBkgNX1Ka2Ux1ALPCB
	 HY1O0XhzyeEVNC0Xln9bwk9Xrn2Yckg6lR9k/BohMGdU4Xc4jF1pTEJSAeNf0hlgnl
	 haUEM+W5Tj8Cw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id A71C26005D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 00:46:04 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v2] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
Date: Mon,  7 Dec 2026 00:46:01 +0100
Message-ID: <20261206234601.1924578-1-pablo@netfilter.org>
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
Content-Transfer-Encoding: 8bit

find_prev_fhdr() is modeled after ipv6_skip_exthdr(), implement limit
checks here too. This patch is an extension of commit 3744b0964d52
("ipv6: Implement limits on extension header parsing") that says:

"The loops have no iteration counter, relying solely on the packet length
to bound them. For a crafted packet with 8-byte extension headers
filling a 64KB jumbogram, this means a worst case of up to ~8k
iterations with a skb_header_pointer call each."

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v2: use ++exthdr_cnt to stay in 12, not 13.

 net/ipv6/netfilter/nf_conntrack_reasm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index 599c49bf0a0a..d54e5a97ce0d 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -402,6 +402,7 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 	int start = netoff + sizeof(struct ipv6hdr);
 	int len = skb->len - start;
 	u8 prevhdr = NEXTHDR_IPV6;
+	int exthdr_cnt = 0;
 
 	while (nexthdr != NEXTHDR_FRAGMENT) {
 		struct ipv6_opt_hdr hdr;
@@ -414,6 +415,9 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 			pr_debug("next header is none\n");
 			return -1;
 		}
+		if (unlikely(++exthdr_cnt >= IP6_MAX_EXT_HDRS_CNT))
+			return -1;
+
 		if (len < (int)sizeof(struct ipv6_opt_hdr)) {
 			pr_debug("too short\n");
 			return -1;
-- 
2.47.3

