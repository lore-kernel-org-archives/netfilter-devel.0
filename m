Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644047;
	b=2fRDchmIP6LUJjnN4ShwqjlI6PFv8Q+7xEWD4JDCtCJr8Pyl8/8HGbVBtQZhAgVrU1IB
	 sBiZRSBK3CFORyUdLo4KLjortyD65bFs9R33t1F77eJlQ72VYtfOdXW7jui+0Ll08w8Sz
	 zIX0NgTAj0H7Px59TSu7Rt669BzG3ITRpDJfXO+InXwYvddsy+t+a1blDce+0I9V1tobg
	 7sl0ezfDfqjhWv8ThW9/ShGVeCUQiBnzYl+NiZ95IiEqHbkHYn4Zys0uoiUE+FwRwUe0d
	 pOfCszgMx1vo/cS/te7jqRHCNkunFjrJ6pwPHkMEAu7PyaT3xT+/WNUUnC93c3Pbpaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644047;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=m3EMmSEdtCRyzauehB09sYdc1pEez8FjQK60Oc7zJAY=;
	b=2hN6a34O5YdHtwpZADV4TXTdk3vYAuKizkH0df+63VfZrhN+MmYINZt6IrEAz/n7EdWF
	 H9DIkhclxsUlDiTziHQIsfF0N3Z6a8u484EA4aDgDpLsPrW5DVYGsPBK0P6xJV9Wzvlip
	 HxqPmUi1ke1FZVwz5Q4N14SQQErZcshI7ocU2NBQW/XjKjtA7Qmh8k0RxSzk5tx/7OkHW
	 VlEw9Dvne1WLLSGBzHoTtW507NmY9Oxx/CB2y4cN886ZmQSkr4fJh8+XQgUNM3MtRNdeG
	 S6Um58Lhayys2LDuGFisAUJWcUITW/2qbnCJ7/tiqkrt0bE1uopLNXtkbzxrHww6v2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=u2qVfTdd;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B7866606A31D;
	Mon,  7 Dec 2026 11:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7866606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=u2qVfTdd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796644043;
	bh=m3EMmSEdtCRyzauehB09sYdc1pEez8FjQK60Oc7zJAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=u2qVfTddcNVStvHk/qtkytKJwNkNQ7iHurM2UIcSPVEwh9cm8jVB7AypU3ABmTFs8
	 hKc50Pli3q8L7kUyDehKJOacU7n4wLkdoLzslAn8wGdQIGZRVT1lwMzRZs7jgeF6dF
	 6xvqwO32PDKh91NyGWGdRNlyRZ8rbKnnStU5sf52NN68aRLkzk6DNt644b0DN+zArS
	 MCTRyqCieM+7jym32qhhqQqBaiFpCOAujx20vT3jhG/eWzfr6WsxH1FK0z1vVNt+l1
	 VgY51ACogjYN8xcVjH+2UiRsqUpyKj6kOfwym2EpW7L0wdWs7fD0PD9pYfYNyW912B
	 1rXZWJw4JtBXA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 9207260076;
	Mon,  7 Dec 2026 12:47:23 +0100 (CET)
Date: Mon, 7 Dec 2026 12:47:21 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: fw@strlen.de, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	stable@vger.kernel.org, n.fellner@logics.de
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Message-ID: <axacyZjVlwiXcSE1@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="GbcG46xF7egDUwi/"
Content-Disposition: inline
In-Reply-To: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>


--GbcG46xF7egDUwi/
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi,

On Mon, Nov 23, 2026 at 01:40:07PM +0900, Ryosuke Iwahashi wrote:
> nf_ct_frag6_reasm() resets the transport header to the bytes following
> the Fragment header. If Destination Options precedes Fragment, the Next
> Header field at IP6CB(skb)->nhoff still selects the options handler,
> which may misread the following UDP header as options and drop a valid
> packet.
> 
> On native IPv6 input, preserve the transport offset and use fhoff to
> locate the Fragment header.
> 
> The UDP test datagrams dropped on the unpatched kernel are received
> after the fix, and the ipv6_fragmentation and ip_defrag selftests pass.

Would it be possible to stop mingling with the transport offset?

ie. just adjust if it is set, to remove the frag_hdr.

--GbcG46xF7egDUwi/
Content-Type: text/x-diff; charset=utf-8
Content-Disposition: attachment; filename="fix-ipv6-conn-defrag.patch"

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

--GbcG46xF7egDUwi/--
