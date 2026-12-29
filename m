Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535550;
	b=MBXUSrr28UMdaM9Rib2NYUFiCfWkRXutjBznHFUPvjJ7tLzJmBf4rXB3Gb9L/HzXkdF+
	 cVFfqC3HLbHnmEncQO17RINRrBUKDt0nQmeJvfnn4FMMS/WxO8EE0mfr4lMcpReakkdM1
	 d2WyYD8B2hA6OdI4RxxW34hmMDjLMH67IYdi/7jnkftcWT9I4NyEME/YIBXzX/eTY8Jqe
	 gTCyBmreEoUy/6d47t3L8v9fPm+hcrLZdbH/uKbjHyUxRHPR9FPXQGF9HWSIljNDOgvTo
	 9/CjQjGaZE1INCMBkZVos+AMChDioszaC2tuyw/80vxV7YaygYZsZgZJYzES+apkSHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535550;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jkeTXAc75xLm6XIAKNwzVh70aqciX7jFSNwyFMZdMhU=;
	b=mIeZaKtW6Qc4C3awD7701P5abBpuO1dNIWqEYb5lGG8nwaw8KPIyEtB+fG7GjKOuWFSO
	 PzljRu1E7IOJZXo2YwCJx4rkEMKBvJO53MbGKMoyLXCH7yST5fmXKco3N6bQ9vFF1Y596
	 LMNMf/z0mXHh4ru4AEYNIlPuDOl+MmvCAqb0hrKKtc80nRAfb3ZrNDBh9vpZHlhieMsLT
	 FW8H5bu3117VGSzE32j10Y52MbSc1il+DYsoFKHlleL1ccg9scTbS4nYjo4qbBriY0fw/
	 mGja2t5dIVRzRse4oRijzauojvZXm2S0Z3fhCOaAYXKYVBbuIgNbQqqOEM73twpcC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=y4CgaTPi;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E08CD606A31F;
	Tue, 29 Dec 2026 09:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=y4CgaTPi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=y4CgaTPi3F6gUPoY8pXMIxaNFrN7rKQ3N8CDyRS68tfz/tmnS8wPEfWrDU0MPCigwi4TajV/PuCir
	 LVRrv4BGTZE/m4IMJN4+qo3Swf9Hreega6ZiZR9Zv+CgK/uU0G6CxPY+8oRqTzWLrydCSRAEHiLfe0
	 ff5a4mDBUPVvhDXI=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b337979c3a-833b2;
	Tue, 29 Dec 2026 17:12:26 +0800 (CST)
X-RM-TRANSID:2ee76b337979c3a-833b2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3379560e3-a1074;
	Tue, 29 Dec 2026 17:12:26 +0800 (CST)
X-RM-TRANSID:2ee76b3379560e3-a1074
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com,
	Florian Westphal <fw@strlen.de>
Subject: [PATCH RFC net-next v3 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 17:11:47 +0800
Message-ID: <20261229091148.1522972-5-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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

nft_payload_l4csum_update() open-codes the CHECKSUM_PARTIAL branch of
inet_proto_csum_replace_by_diff(): it applies the seed formula to the
layer 4 checksum field unconditionally, assuming the field holds the
uncomplemented pseudo-header seed at the offload target.

That does not hold for a locally generated encapsulated packet (LCO):
csum_start points at the inner transport header while the outer UDP
checksum is complete.  Rewriting the outer addresses through a payload
set with the L4 checksum flag then corrupts the outer checksum with a
delta of the wrong sign, and the peer drops the packet.

Under CHECKSUM_PARTIAL this function is only reached for a rewrite of
the network header (nft_payload_set_eval() skips it for transport
header and inner header writes), i.e. for a pseudo-header change, so
the pseudo-header flag is always set.

Delegate the CHECKSUM_PARTIAL branch to the helper, which updates a
complete checksum in place and leaves the seed update unchanged.  Pull
skb_ensure_writable() up so both branches operate on a writable pointer
directly, dropping skb_copy_bits() and skb_store_bits() on this path.
A disabled UDP checksum is still skipped by nft_payload_udp_checksum().

When an update of a complete checksum folds it to zero, store
CSUM_MANGLED_0 instead: a zero UDP or UDP-Lite checksum over IPv6 is
not valid and makes the receiver drop the packet, and over IPv4 UDP it
would silently turn a checksummed packet into a nocheck one.  The
non-PARTIAL branch already converts a zero result the same way in
nft_csum_replace().

Cc: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nft_payload.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
index 5b76af68b704..e353c214937d 100644
--- a/net/netfilter/nft_payload.c
+++ b/net/netfilter/nft_payload.c
@@ -720,8 +720,8 @@ static int nft_payload_l4csum_update(const struct nft_pktinfo *pkt,
 				     struct sk_buff *skb,
 				     __wsum fsum, __wsum tsum)
 {
-	int l4csum_offset;
-	__sum16 sum;
+	unsigned int l4csum_offset;
+	__sum16 *sum;
 
 	/* If we cannot determine layer 4 checksum offset or this packet doesn't
 	 * require layer 4 checksum recalculation, skip this packet.
@@ -729,27 +729,32 @@ static int nft_payload_l4csum_update(const struct nft_pktinfo *pkt,
 	if (nft_payload_l4csum_offset(pkt, skb, &l4csum_offset) < 0)
 		return 0;
 
-	if (skb_copy_bits(skb, l4csum_offset, &sum, sizeof(sum)) < 0)
+	if (skb_ensure_writable(skb, l4csum_offset + sizeof(*sum)))
 		return -1;
 
-	/* Checksum mangling for an arbitrary amount of bytes, based on
-	 * inet_proto_csum_replace*() functions.
-	 */
+	sum = (__sum16 *)(skb->data + l4csum_offset);
 	if (skb->ip_summed != CHECKSUM_PARTIAL) {
-		nft_csum_replace(&sum, fsum, tsum);
+		nft_csum_replace(sum, fsum, tsum);
 		if (skb->ip_summed == CHECKSUM_COMPLETE) {
 			skb->csum = ~csum_add(csum_sub(~(skb->csum), fsum),
 					      tsum);
 		}
-	} else {
-		sum = ~csum_fold(csum_add(csum_sub(csum_unfold(sum), fsum),
-					  tsum));
+		return 0;
 	}
 
-	if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)) ||
-	    skb_store_bits(skb, l4csum_offset, &sum, sizeof(sum)) < 0)
-		return -1;
+	/* Only reached for a network header rewrite, i.e. a pseudo-header
+	 * change.  The helper updates the seed at the offload target as
+	 * a seed and any other field (LCO, fraglist GRO) as a complete
+	 * checksum, which the open-coded update did not.
+	 */
+	inet_proto_csum_replace_by_diff(sum, skb, csum_sub(tsum, fsum), true,
+					nft_pf(pkt) == NFPROTO_IPV6);
 
+	/* A complete checksum that folds to zero is stored as
+	 * CSUM_MANGLED_0, as nft_csum_replace() does on the other path.
+	 */
+	if (*sum == 0 && !skb_csum_is_seed(skb, sum))
+		*sum = CSUM_MANGLED_0;
 	return 0;
 }
 
-- 
2.43.0



