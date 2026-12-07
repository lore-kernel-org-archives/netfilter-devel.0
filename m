Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636027;
	b=r5UDJrgQm6I9mWNIbcLQRvru2dXKRNmtOkP4McAV11iiCR4ahp3TWP4KPfe9MHY9l29z
	 5cg+ekgbrDr7O0+Sb4YeZrSAjvRqByJVJl0Ke/nUCMECVSJh1z/Czbddohe8mB8nHPXHu
	 ocGr2EDXJMML3PTvlIY8igwD0iv8e+UNoa2YeWtqRRguAHu/kWqVl2P6ej7C8sw0lgwK5
	 kmQFy9kotfveLHmgyibn5lkkBh9KH8oOdMkOQZK06iuHFnZtTM39N/HSjao67CVhYdGdn
	 U3hHaTeEAmX5iRQ+FbvCA/kH5MZtbV1AWZvlWsNH46Z0WD/128EnatmSO63y+QOFk9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636027;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=sdk3td5DiLKeKfMvFKrBB6Rs1IKkuDMx4vmotoIKIA0=;
	b=kBpAx8VTzQgEmtj7C7q6fQ8vhVHk57d9AICMIRQyihkpmfVJfh3GAk3qTxDkoSGS5fAI
	 HofnLfyatrjq8Ku6E91cvWfS5gTz1dPMWbKRYCWJNbsuh1QUOc4am70SLoBYy8rmkojrz
	 zqm2Bc6MeIMIsdgwb1+MgO8mRBSUP9EjOXRfIFOSg+cNN9+eDKn7kwhFYMTefK4kJm0Vm
	 SFGruvDcA8FJEgX0RRhipvf12qaC4hHfk8Wd/9j275Fyw+gY1n9tH/tNyB0lMV8z/Z2B1
	 e1hOaVmGIq0JJSZ+p2RFAcuvbsHkgjsMdIKNhYs6SxvOPBoR9m+Ni2xcPxsV0W2n3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=SW2N2PZi;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53D8606A322;
	Mon,  7 Dec 2026 09:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=SW2N2PZi
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jjcNd1XX5zLlxR;
	Mon, 07 Dec 2026 10:33:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636017;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sdk3td5DiLKeKfMvFKrBB6Rs1IKkuDMx4vmotoIKIA0=;
	b=SW2N2PZi7pzv3qgbeD0pN3PUG+lOwx5+R8pNa5tVOsIlUko1ZhXnpHWHuT/wvDkxKCGGtL
	mtcUh5oO5veCqWswkoTyIbAcZzCghCyNPimci43tf0nnUM2M7/Mxq4JXnWz3Znx0501FWu
	yWNK9Mao/un6tUIUx3RdDKX4o45M2o2pecEmrzwza4YclV98e+TI38glQ2qX6MxE3VsePw
	9rJXAzTr4v8uCQ+bCfe+5ZrAbFBHRY4RPTuafj/u81Br16VDiVpS2Zmv3jOb5AAOhheGSF
	X1Z98gPYgRHDeKclBZHIZbQNQmpMyLaJnCn+s97w1VQvxXJPp8s8tOktSIlfmw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org
Subject: [RFC net-next v3 03/15] netfilter: preserve IPv6 refragmentation state across reassembly
Date: Mon,  7 Dec 2026 10:33:09 +0100
Message-ID: <828f59576aa3676d691ede9339db44da2f17fd57.1796635693.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796635693.git.ralf@mandelbit.com>
References: <cover.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNd1XX5zLlxR

IPv6 conntrack reassembly records the largest received fragment in
frag_max_size, so that output never emits fragments bigger than the
ones that arrived. When every fragment was built by the local stack and
marked with IP6SKB_FRAG_SOURCE, that size only reflects an earlier
local decision, not a path constraint.

Remember whether all queued fragments carry the flag. If they do,
restore it on the reassembled packet and leave frag_max_size unset, so
IPv6 output fragments the datagram for its actual route. The new field
fits in existing padding of struct frag_queue.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/ipv6_frag.h                 |  2 ++
 net/ipv6/netfilter/nf_conntrack_reasm.c | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/include/net/ipv6_frag.h b/include/net/ipv6_frag.h
index 41d9fc6965f9..df0a6309b342 100644
--- a/include/net/ipv6_frag.h
+++ b/include/net/ipv6_frag.h
@@ -26,6 +26,7 @@ struct frag_queue {
 	int			iif;
 	__u16			nhoffset;
 	u8			ecn;
+	bool			frag_source;
 };
 
 #if IS_ENABLED(CONFIG_IPV6)
@@ -36,6 +37,7 @@ static inline void ip6frag_init(struct inet_frag_queue *q, const void *a)
 
 	q->key.v6 = *key;
 	fq->ecn = 0;
+	fq->frag_source = true;
 }
 
 static inline u32 ip6frag_key_hashfn(const void *data, u32 len, u32 seed)
diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index 019f6669015d..55e45ffbc3e6 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -272,6 +272,8 @@ static int nf_ct_frag6_queue(struct frag_queue *fq, struct sk_buff *skb,
 	fq->q.tstamp_type = skb->tstamp_type;
 	fq->q.meat += skb->len;
 	fq->ecn |= ecn;
+	/* a single fragment from elsewhere clears it for the whole datagram */
+	fq->frag_source &= !!(IP6CB(skb)->flags & IP6SKB_FRAG_SOURCE);
 	if (payload_len > fq->q.max_size)
 		fq->q.max_size = payload_len;
 	add_frag_mem_limit(fq->q.fqdir, skb->truesize);
@@ -363,8 +365,16 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 	skb->dev = dev;
 	ipv6_hdr(skb)->payload_len = htons(payload_len);
 	ipv6_change_dsfield(ipv6_hdr(skb), 0xff, ecn);
-	IP6CB(skb)->frag_max_size = sizeof(struct ipv6hdr) + fq->q.max_size;
 	IP6CB(skb)->flags |= IP6SKB_FRAGMENTED;
+	if (fq->frag_source) {
+		/* use the output route MTU instead of the old fragment size */
+		IP6CB(skb)->frag_max_size = 0;
+		IP6CB(skb)->flags |= IP6SKB_FRAG_SOURCE;
+	} else {
+		IP6CB(skb)->frag_max_size = sizeof(struct ipv6hdr) +
+					      fq->q.max_size;
+		IP6CB(skb)->flags &= ~IP6SKB_FRAG_SOURCE;
+	}
 
 	/* Yes, and fold redundant checksum back. 8) */
 	if (skb->ip_summed == CHECKSUM_COMPLETE)
-- 
2.56.1

