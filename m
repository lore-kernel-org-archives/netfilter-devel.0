Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673073;
	b=hzovj37mkKMN2YJITsvufro7b2cVPwb1rZYH8dUmSykeTauvAALaS6s3N4uDpzRxB1Y6
	 NaPfDtalgaxPBAAlRQGR3gmHWUc6aRMBFeAR9Vp18ZS7trOLVg0OpTcq8V9S34XW0KsRm
	 KD5yFS7M4H7COFSN4/OC3Rltgewj/eBGhqt2cyPYNNGvGoaoKBL54/emsaZ4HOAqbwvgG
	 5Fkt/nCPKbzpxsNulzQBivkd23J7K+Br1RqoUj1sUPRwdefFjjGOXV79pSup6trZmDg6o
	 K9U+E7Lj4+j7wylWDMD2VdU8NQi/aZfiSUyZf2jfDf3omSL9MkmIWBESDBJsGCyBtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=oZiea8/Mv0vj6uSCUQBQNQvfDjplO8QXa4TJ3fea3WY=;
	b=UnnQl77rNlu/PYLwZOznDrxm5bHWzNSAR17ial2BdfRVLjZzLXLjR72Q/03DOCEAURsv
	 b98ogt2E+CP57RAJWEVijZNjLV4WVwEgcMv24eikYyBtgs8hkbMK6vzNp+AxCmcolNgte
	 7sUshdFvXfnAld0znbNLQSiA4dRRnVe84M+lRlKWBwXOxTN59OvxADY3Q3uI155TOl5Dw
	 3FOY9Za/1DY2DLsnUM7ose+DfZMPar/XOuS+oQGJ7gRC8hQ0d+ZstrtoNkgxkPO9xcwTF
	 0An9ywh8ThW8vHEkDnhn45KgFnvO9ikneg2oeifEi6ZkZrGBnZHJIpRDQzd37fkczAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=DaF5JWf7;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2985D606A69A
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 19:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2985D606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=DaF5JWf7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796673069;
	bh=oZiea8/Mv0vj6uSCUQBQNQvfDjplO8QXa4TJ3fea3WY=;
	h=From:To:Subject:Date:From;
	b=DaF5JWf7dLNLelZM5d+ijLpCwh6oJegPLNg1DEWVTlqJ1o+z0Y84FNEgnUAF47FOd
	 GDiCLRSG2lDsNiCBtu63rHrgk+g1s5FjPyMOeA5haannzh3YpuOEbh0UQMwG2sWbTq
	 d/CTR73Ny3ozqiXydvqxmh/yyYWL7F48VzmPaHEId+E4GrIiOrJ0i3OKiWOuTdNPQs
	 aWepmslmOgbXUpO7RAaRlmO9HhehKl1qpeYFo/fiGI2QpXh4nJi3IqrFtwbEYSF9oV
	 rsrDFYpBtA3EHDxNo5qCZ1kb6fVgM2+uwVK03FjrrKRStiyInI9ECIjnOkWR+RmXIt
	 KmASfVljHt/WA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 6CDCE60057
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 20:51:09 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v2] netfilter: nf_conntrack_reasm: do not set transport header to fragment header
Date: Mon,  7 Dec 2026 20:51:01 +0100
Message-ID: <20261207195101.2101823-1-pablo@netfilter.org>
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
v2: restrict transport_header if it points to the area that has been memmove'd
    to remove the frag_hdr struct per sashiko.

 net/ipv6/netfilter/nf_conntrack_reasm.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a12a82..d74c06c8d16f 100644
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
@@ -348,14 +349,20 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 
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
+	/* Adjust transport_header if it points to the memmove'd area. */
+	if (skb_transport_header_was_set(skb) &&
+	    skb_transport_header(skb) < skb->data)
+		skb->transport_header += sizeof(struct frag_hdr);
+
+	unfrag_len = -skb_network_offset(skb);
 
 	inet_frag_reasm_finish(&fq->q, skb, reasm_data, false);
 
@@ -368,8 +375,7 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 
 	/* Yes, and fold redundant checksum back. 8) */
 	if (skb->ip_summed == CHECKSUM_COMPLETE)
-		skb->csum = csum_partial(skb_network_header(skb),
-					 skb_network_header_len(skb),
+		skb->csum = csum_partial(skb_network_header(skb), unfrag_len,
 					 skb->csum);
 
 	fq->q.rb_fragments = RB_ROOT;
@@ -448,7 +454,6 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 
 int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 {
-	u16 savethdr = skb->transport_header;
 	u8 nexthdr = NEXTHDR_FRAGMENT;
 	int fhoff, nhoff, ret;
 	struct frag_hdr *fhdr;
@@ -477,9 +482,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 	if (!pskb_may_pull(skb, fhoff + sizeof(*fhdr)))
 		return -ENOMEM;
 
-	skb_set_transport_header(skb, fhoff);
 	hdr = ipv6_hdr(skb);
-	fhdr = (struct frag_hdr *)skb_transport_header(skb);
+	fhdr = (struct frag_hdr *)(skb->data + fhoff);
 
 	rcu_read_lock();
 	fq = fq_find(net, fhdr->identification, user, hdr,
@@ -493,10 +497,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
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

