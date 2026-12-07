Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666281;
	b=f40xqkoy0aC/tOOgRObPX55xn11t6Glaa9Xg7EQnkIDUjVt5qndRvz0j2saS+4K9wAam
	 84N0d+R/c42bAsss7yKWqZJZvODy9uJe6pBkDfIqujm0rqBioOda1aBKSw+EK+56LfJ7Z
	 UVCPSDS04jRf3LaffAJZZDPuN5RyfWqIoKHH4JCHduqcux27jnMMG5SGsUGJl7IoAgJCP
	 ZBdQPzG4jwXChITk9IR/6zmlI+zHv4ek8e23PyYX04wHoG+pB8JsX+FVIMBeiHDRVL+GG
	 4vEF+FJ4LCwPQZU5VP5dmdJ0Eo0wRcC/3UV9BD212TWLHZhouKMBxoR9/ewi8yq7+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666281;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=K9GnyJygRCWVxk1y/z0l/FVw2sVBMChszGh4fHEeB/Y=;
	b=yRk52tXCiEZARgMVteqNHLfzll4LQ2wXw8MrFBQJLHHq5RuiR2k8aUO+R7xxfajdZuNU
	 +hsjcnUlhZl17NQld4kXwmNrD9+NAwuzGLegPQeTn7u7Rs/YRwGhze6YEDtRVoNdGaB38
	 gPZV7EZTcjcskNL/5VXxW1GPeQHvdGEoZQozOnbNPeH6KqFDNyZve5Vit1OXeSph/dfD0
	 +7EhsfrdySV12jqFSz9yHr/lUZ2NztBw1EHNLk8HxAVU4z7Q/Ejl6jNxeMNU7uhDqDSEM
	 sxgJHcEX7L1bZb4zaHegHnIxG2FCWIpGElDJomfV0gmnFBCgjuxCB+NL+52/RVbOJlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="aa7/kfAN";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26908606A31D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 17:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26908606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=aa7/kfAN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796666277;
	bh=K9GnyJygRCWVxk1y/z0l/FVw2sVBMChszGh4fHEeB/Y=;
	h=From:To:Subject:Date:From;
	b=aa7/kfAN36TSNqHOTEgGZx8GwzzO1D25Dq5qLnlm4FmAadx2eMliDB9cgIOviuiKd
	 e1F0CDzqpXhVfkNRYvnTfUm/Ls32IHZ17AsrumTLVVfkpSRfo5usRt4BTsVCTVS0P4
	 fB6B1lovdls7nuE3S8Dv6RpOUw1/e4CwGiT2aPUFP74SFKrNhqsMgOI1eWCGPiY2IF
	 WW2X6tJ32AEwMbF9Qw+uowFII6fMyCQw6r37oCFBP7YmOA15jEuSvOi7aPdmKA5Uoa
	 dkwVqtUzyAWse3l0iJ5U9KK/0SMUrvMLWyNPNZR6LCwGA3nDH+uRKTtoCPJqhAe+I/
	 IWEdxiNOIpulw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id A6D2A60078
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 18:57:57 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_conntrack_reasm: do not set transport header to fragment header
Date: Mon,  7 Dec 2026 18:57:54 +0100
Message-ID: <20261207175754.2086414-1-pablo@netfilter.org>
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

nf_ct_frag6_reasm() resets the transport header to the fragment header,
this is confusing the stack in case an IPv6 extension header precedes
the fragment header.

Do not use the transport header when dealing with fragments, simply
adjust the transport header after the frag_hdr is removed on reassembly
if it was set.

Heavily based on patch by Ryosuke Iwahashi.

Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
Just an iteration over original v3 patch posted on the ML.

 net/ipv6/netfilter/nf_conntrack_reasm.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a12a82..a326230b3f0d 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -320,8 +320,9 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 			     struct sk_buff *prev_tail, struct net_device *dev,
 			     int *refs)
 {
+	int payload_len, unfrag_len;
+	struct frag_hdr *fhdr;
 	void *reasm_data;
-	int payload_len;
 	u8 ecn;
 
 	inet_frag_kill(&fq->q, refs);
@@ -348,14 +349,18 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 
 	/* We have to remove fragment header from datagram and to relocate
 	 * header in order to calculate ICV correctly. */
-	skb_network_header(skb)[fq->nhoffset] = skb_transport_header(skb)[0];
+	fhdr = (struct frag_hdr *)skb->data - 1;
+	skb_network_header(skb)[fq->nhoffset] = fhdr->nexthdr;
 	memmove(skb->head + sizeof(struct frag_hdr), skb->head,
 		(skb->data - skb->head) - sizeof(struct frag_hdr));
 	if (skb_mac_header_was_set(skb))
 		skb->mac_header += sizeof(struct frag_hdr);
 	skb->network_header += sizeof(struct frag_hdr);
 
-	skb_reset_transport_header(skb);
+	if (skb_transport_header_was_set(skb))
+		skb->transport_header += sizeof(struct frag_hdr);
+
+	unfrag_len = -skb_network_offset(skb);
 
 	inet_frag_reasm_finish(&fq->q, skb, reasm_data, false);
 
@@ -368,8 +373,7 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 
 	/* Yes, and fold redundant checksum back. 8) */
 	if (skb->ip_summed == CHECKSUM_COMPLETE)
-		skb->csum = csum_partial(skb_network_header(skb),
-					 skb_network_header_len(skb),
+		skb->csum = csum_partial(skb_network_header(skb), unfrag_len,
 					 skb->csum);
 
 	fq->q.rb_fragments = RB_ROOT;
@@ -448,7 +452,6 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 
 int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 {
-	u16 savethdr = skb->transport_header;
 	u8 nexthdr = NEXTHDR_FRAGMENT;
 	int fhoff, nhoff, ret;
 	struct frag_hdr *fhdr;
@@ -477,9 +480,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 	if (!pskb_may_pull(skb, fhoff + sizeof(*fhdr)))
 		return -ENOMEM;
 
-	skb_set_transport_header(skb, fhoff);
 	hdr = ipv6_hdr(skb);
-	fhdr = (struct frag_hdr *)skb_transport_header(skb);
+	fhdr = (struct frag_hdr *)(skb->data + fhoff);
 
 	rcu_read_lock();
 	fq = fq_find(net, fhdr->identification, user, hdr,
@@ -493,10 +495,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 	spin_lock_bh(&fq->q.lock);
 
 	ret = nf_ct_frag6_queue(fq, skb, fhdr, nhoff, &refs);
-	if (ret == -EPROTO) {
-		skb->transport_header = savethdr;
+	if (ret == -EPROTO)
 		ret = 0;
-	}
 
 	spin_unlock_bh(&fq->q.lock);
 	rcu_read_unlock();
-- 
2.47.3

