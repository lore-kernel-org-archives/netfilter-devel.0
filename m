Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762890;
	b=MnFp2iF9cHrnfx6vJBh7Dr1HP2CxuVosLMv8/StP2fHAkuEGpUQVMemocVpFCtMLMd3h
	 yMmWt7j055OZdiQIzrtqOrP57b5PDdynDcox9pStjhnE6xGSHDbArH5EXCl9VSAfxRAOA
	 3YwXEWclDbEmZbaWfLvKv0D0nkxPVf3lv8sHzSPfb9OgFgkpFlo0by8AiKr+3+nLA2SFu
	 839IZeRPnfPyBC2J5ilRSRSo32BCzzRGAilMscFs9qMFs8sl4gRJA7pwq2DcygaQOcpt8
	 NrANXY2hsh6nM0lOO1ddqRhNlNfPgN4MGVlwcg5EkXm6ISxVVdxcQCObuRbXWntNxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=LztOALz/6DCkSKatr84ZiEZ6eXtI5Hcyy82pm15FMjY=;
	b=qWaRjvSw5pbSzArizz6lpXRjQdEeSjS/KhchF/OwttUp+pkvkFbFwOtM49x/ohZnMveZ
	 ugtJ4UXFviKczAh+DFi5ErtHNrsYqMPG4ghgBWCih0XF7j/2ZHWR2Lztl98MsfGz88fDG
	 6PPkKy4AopQ9y/lBvBo/VPCA3el0c9jV1TNM5n0e7TgCgCjf/EeOJrgOHCgvnbfOz9ASX
	 o9NtCxRf5npEC/2abemiGlZQJQ0Jekn3JDxOKRkkBZfXHBjl0gRxmHNuyjeY+rkvrJS6L
	 aGvwN4TJvXISNyDv79zsnGvpFw1ZE84S1xXrEtDN5p+EjU7pxgOqgwGdKfywVoDno/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=PCYONK+x;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B2606A693;
	Tue,  8 Dec 2026 20:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736B2606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=PCYONK+x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796762888;
	bh=LztOALz/6DCkSKatr84ZiEZ6eXtI5Hcyy82pm15FMjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PCYONK+xf97C+GDxqXCqI5IEVZ5993RNXpJh3pPqzqoqtZYi/eISKx3JJinABlvbP
	 1mx4hIRG9aCAAATCTRplNwIYP16ugcpZguBxdMZwJBh0qki4ifJMQPTckF8Wd9ETpX
	 mPGcPx2GL/6Gap3c4Ov4ONonjAsjKZLhB8mVbMuBg1fqxnq02QJP37k5XxQ2u2uBSc
	 +OmdR8Loawm9dgdwxJNjxkB3nv5r3zzi06kVHr3iit5Wk0KdbR15q/+T6sG2XmciFo
	 V4XTkx7N/UJeXBCT60Yohu25atdr/GdllD4xfXRWFeOheVhNrpSl7g4CXgdz6WaUnM
	 IabDWe6hqDAfQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2352D6005A;
	Tue,  8 Dec 2026 21:48:08 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net 3/3] netfilter: nf_conntrack_reasm: do not set transport header to fragment header
Date: Tue,  8 Dec 2026 21:47:59 +0100
Message-ID: <20261208204759.2493808-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208204759.2493808-1-pablo@netfilter.org>
References: <20261208204759.2493808-1-pablo@netfilter.org>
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

Reported-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Link: https://patch.msgid.link/d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com/
Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index b129cb4b385f..e8830a5d6bb8 100644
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
@@ -452,7 +458,6 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 
 int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 {
-	u16 savethdr = skb->transport_header;
 	u8 nexthdr = NEXTHDR_FRAGMENT;
 	int fhoff, nhoff, ret;
 	struct frag_hdr *fhdr;
@@ -481,9 +486,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 	if (!pskb_may_pull(skb, fhoff + sizeof(*fhdr)))
 		return -ENOMEM;
 
-	skb_set_transport_header(skb, fhoff);
 	hdr = ipv6_hdr(skb);
-	fhdr = (struct frag_hdr *)skb_transport_header(skb);
+	fhdr = (struct frag_hdr *)(skb->data + fhoff);
 
 	rcu_read_lock();
 	fq = fq_find(net, fhdr->identification, user, hdr,
@@ -497,10 +501,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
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

