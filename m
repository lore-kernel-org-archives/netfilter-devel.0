Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721626;
	b=cBknkHTstxr8KieUCTlmJf2UgjuA4MNVVjZnvVq17IHM8WKO1bg6fEzksFagh/xCVirr
	 uwRfO/xfVZUjT+bJlndCL12roeK5vkJ8SXk1smYoAmCb/7pCMo0FSxqviVX4oFA1atl9Z
	 ecOqAatY51/4z4oyDWKziA9R7QSBQh1fUw5W4Sd/GESu88wsXuDSam8nHNG4c9Wn9wrOC
	 zULUixHin8UOI2Uf4nDJb+ZAQFNFM3ND4Zx1flUjQpKJEsqFy/gNU8Ib8IGs1xnxSH1tN
	 roKZmzMAZjLHlm2bGIua4tZs9L6E0BiURDGWB+9Tt/RG6x9yruPn1h+i9EHiiWhji4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721626;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eQDgWKquLiQkFvJ6lJmmjdP7BreeRoun6KbDtY+H8+g=;
	b=1xxWupinQiFSP6cMl0sY5E2GEn2r4Q+ruqN3waIMfupruJSELU7tQtlmBTbhzKzI1Q0C
	 SPQlpoQHzMhFudUG09m8siDPFd3++ybJX3DH9DSn+ukRy1mKYgoY9br62yQeBwVSvePLf
	 tWdrAujVBwfYrKXOFrjWYhM1Y8t2Y4s6v1S6NQdDzLHn3VXye8xX2udqO5m+mDRbLryLe
	 eKrGcE7wC/YU1jFW0sBGM10L2uhRi4/2z9ipiYxlyVmZl4Pw2UZwAdqFIJCBYNbmQpLrm
	 LqeJFt66WjXyzTI5fJqUmbpHwgbcMBcE1aujTN4asyPoREXfwch/anrTFi7etRcQtrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50001606A330
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50001606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id A1D6460324; Tue, 08 Dec 2026 10:20:24 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 2/2] netfilter: nat: reject mangling outside of the packet
Date: Tue,  8 Dec 2026 10:20:09 +0100
Message-ID: <20261208092009.27088-3-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208092009.27088-1-fw@strlen.de>
References: <20261208092009.27088-1-fw@strlen.de>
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

mangle_contents() computes the memmove() length as the difference of two
pointers, from match_offset and match_len provided by the helper.  If the
range lies beyond the end of the packet the length wraps to a huge value.

Helpers parse the payload and do not normally pass such values, but a
parsing bug would turn into a heap overflow.  Check the range before
touching the packet and let the callers fail the mangle.

LLM finding, no bug report exists and I did not find a single helper
that can pass such incorrect offsets.

Fixes: 5b1158e909ec ("[NETFILTER]: Add NAT support for nf_conntrack")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nf_nat_helper.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nf_nat_helper.c b/net/netfilter/nf_nat_helper.c
index c6f275672713..5db5b92734f9 100644
--- a/net/netfilter/nf_nat_helper.c
+++ b/net/netfilter/nf_nat_helper.c
@@ -21,8 +21,10 @@
 #include <net/netfilter/nf_nat.h>
 #include <net/netfilter/nf_nat_helper.h>
 
-/* Frobs data inside this packet, which is linear. */
-static void mangle_contents(struct sk_buff *skb,
+/* Frobs data inside this packet, which is linear.
+ * Returns false if the range to replace is not inside the packet.
+ */
+static bool mangle_contents(struct sk_buff *skb,
 			    unsigned int dataoff,
 			    unsigned int match_offset,
 			    unsigned int match_len,
@@ -32,6 +34,12 @@ static void mangle_contents(struct sk_buff *skb,
 	unsigned char *data;
 
 	SKB_LINEAR_ASSERT(skb);
+
+	if (dataoff > skb->len ||
+	    match_offset > skb->len - dataoff ||
+	    match_len > skb->len - dataoff - match_offset)
+		return false;
+
 	data = skb->data + dataoff;
 
 	/* move post-replacement */
@@ -61,6 +69,8 @@ static void mangle_contents(struct sk_buff *skb,
 	} else
 		ipv6_hdr(skb)->payload_len =
 			htons(skb->len - sizeof(struct ipv6hdr));
+
+	return true;
 }
 
 /* Unusual, but possible case. */
@@ -106,8 +116,9 @@ bool __nf_nat_mangle_tcp_packet(struct sk_buff *skb,
 	tcph = (void *)skb->data + protoff;
 
 	oldlen = skb->len - protoff;
-	mangle_contents(skb, protoff + tcph->doff*4,
-			match_offset, match_len, rep_buffer, rep_len);
+	if (!mangle_contents(skb, protoff + tcph->doff*4,
+			     match_offset, match_len, rep_buffer, rep_len))
+		return false;
 
 	datalen = skb->len - protoff;
 
@@ -156,8 +167,9 @@ nf_nat_mangle_udp_packet(struct sk_buff *skb,
 	udph = (void *)skb->data + protoff;
 
 	oldlen = skb->len - protoff;
-	mangle_contents(skb, protoff + sizeof(*udph),
-			match_offset, match_len, rep_buffer, rep_len);
+	if (!mangle_contents(skb, protoff + sizeof(*udph),
+			     match_offset, match_len, rep_buffer, rep_len))
+		return false;
 
 	/* update the length of the UDP packet */
 	datalen = skb->len - protoff;
-- 
2.56.1

