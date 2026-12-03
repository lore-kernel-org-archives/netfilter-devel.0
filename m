Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313539;
	b=UaG2WE9jr2ZeiWNPkC5VKKki75apXwU1+LcV8lehh2+1cNyHqNWppuPeDrH7cwAK9Elv
	 O8GkvXyO0mXWQW9ynHNfRK4K7euguQcOzWSk4jE+IRvY4D+1kicojN3LiiyqL2b4L9giL
	 pcnTpDtqCDxlL42mLu6O1tzJMQcqJWR04PSJdaEDehBFMhTSSlK9Ka6uUy4URBoiAyGZO
	 wbIhMUrv+KfLCmTySvppNp5evFLkAjN+hotAxZ8Uibqn6n+un1xJylXStCtNe9eTuxUjr
	 0x3u/+N1/D8wUxgBFh29J332GPTvoj22Q2O5OlGjp+LyLOckWEJkpyyhyKaHFU0/w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313539;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tEReytntFiDWWOjw2n3zSHkNI8Xf0YWJ6yX0tGuD0Yc=;
	b=10H0bOoa9nA30QNNFlnaiTs2fIo25kRkXEiRW5VE6mRowhdh5IXW43gOzOBAlbI3MLFJ
	 1HP2iO1Zojek4UCKwMSGfico8eRTnfiLMTucejrFYJDsvQ4LsNoDTtMi974Krsl4/bWd4
	 UHQIoQ3QhPRbuTY7n38AyLpibXJuWtfqMTGQkUdahiDk30DDGfpz90qOS3A56yqzXei03
	 Upc1lVGGwEULEtIgCVjNmuLnxDWB/YYRokEd+8zZNEBebmD57cVMG27DkoRRhl1rh12c2
	 tDLQJCgcjp5WJwfdPCEzHNDvPUdTskjR+l9bIPepYeriQpti/Yt7v8yT1f4zBP/cnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479D0606A322
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 15:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9B14E60538; Thu, 03 Dec 2026 16:58:57 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH nf-next v4 8/9] netfilter: nft_ct: validate timeout object protocol
Date: Thu,  3 Dec 2026 16:58:11 +0100
Message-ID: <20261203155812.8873-9-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203155812.8873-1-fw@strlen.de>
References: <20261203155812.8873-1-fw@strlen.de>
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

nft_ct_timeout_obj_eval() only compares the timeout object protocol with
packet metadata. A packet header can be changed after conntrack attaches
an entry, so this metadata does not necessarily describe the entry.

Timeout objects contain protocol-specific arrays. Attaching an object for
a protocol with fewer timeout states to an entry for one with more states
lets the conntrack tracker read beyond the object.

Require the object protocol to match the conntrack tuple protocol before
attaching it. This mirrors validation by named timeout policies and
nftables conntrack helper objects.

Based on original patch from Kyle Zeng, who also authored this commit
message.

While at it, switch nft_ct_helper_obj_eval over to the new helper as
well.

Fixes: 0434ccdcf883 ("netfilter: nf_tables: rework ct timeout set support")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nft_ct.c | 50 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 7 deletions(-)

diff --git a/net/netfilter/nft_ct.c b/net/netfilter/nft_ct.c
index 5a8db5592036..598063ed87e3 100644
--- a/net/netfilter/nft_ct.c
+++ b/net/netfilter/nft_ct.c
@@ -839,6 +839,34 @@ static struct nft_expr_type nft_notrack_type __read_mostly = {
 	.owner		= THIS_MODULE,
 };
 
+/**
+ * nft_ct_get_safe() - Return nf_conn with extra checks
+ * @pkt:     nftables packet information structure
+ * @l4proto: The expected Layer 4 protocol
+ *
+ * Returns the conntrack entry only if it is unconfirmed, non-template and
+ * the L4 protocol of its tuple matches the expected L4 protocol.
+ *
+ * This does not look at pkt->tprot: the protocol of the conntrack entry is
+ * what the objects attached here depend on.
+ *
+ * Return: Pointer to the &struct nf_conn if all checks pass; NULL otherwise.
+ */
+static struct nf_conn *nft_ct_get_safe(const struct nft_pktinfo *pkt, u8 l4proto)
+{
+	enum ip_conntrack_info ctinfo;
+	struct nf_conn *ct;
+
+	ct = nf_ct_get(pkt->skb, &ctinfo);
+	if (!ct || l4proto != nf_ct_protonum(ct))
+		return NULL;
+
+	if (READ_ONCE(ct->status) & (IPS_TEMPLATE | IPS_CONFIRMED))
+		return NULL;
+
+	return ct;
+}
+
 #ifdef CONFIG_NF_CONNTRACK_TIMEOUT
 static int
 nft_ct_timeout_parse_policy(void *timeouts,
@@ -879,14 +907,24 @@ static void nft_ct_timeout_obj_eval(struct nft_object *obj,
 				    const struct nft_pktinfo *pkt)
 {
 	const struct nft_ct_timeout_obj *priv = nft_obj_data(obj);
-	struct nf_conn *ct = (struct nf_conn *)skb_nfct(pkt->skb);
 	struct nf_conn_timeout *timeout;
 	const unsigned int *values;
+	struct nf_conn *ct;
 
+	/* Timeout policies hold per-protocol state arrays: attaching an
+	 * object to a conntrack entry of a different protocol makes the
+	 * tracker index past the array (e.g. a UDP policy on a TCP
+	 * connection).  Normally the packet and ct tuple protocols cannot
+	 * drift apart, so this pkt->tprot check would be sufficient, but
+	 * the header can be rewritten after conntrack attached the entry
+	 * (tc, BPF, nft payload mangle), so nft_ct_get_safe() revalidates
+	 * the ct tuple protocol as well.
+	 */
 	if (priv->l4proto != pkt->tprot)
 		return;
 
-	if (!ct || nf_ct_is_template(ct) || nf_ct_is_confirmed(ct))
+	ct = nft_ct_get_safe(pkt, priv->l4proto);
+	if (!ct)
 		return;
 
 	timeout = nf_ct_timeout_find(ct);
@@ -1115,14 +1153,12 @@ static void nft_ct_helper_obj_eval(struct nft_object *obj,
 				   const struct nft_pktinfo *pkt)
 {
 	const struct nft_ct_helper_obj *priv = nft_obj_data(obj);
-	struct nf_conn *ct = (struct nf_conn *)skb_nfct(pkt->skb);
 	struct nf_conntrack_helper *to_assign = NULL;
 	struct nf_conn_help *help;
+	struct nf_conn *ct;
 
-	if (!ct ||
-	    nf_ct_is_confirmed(ct) ||
-	    nf_ct_is_template(ct) ||
-	    priv->l4proto != nf_ct_protonum(ct))
+	ct = nft_ct_get_safe(pkt, priv->l4proto);
+	if (!ct)
 		return;
 
 	switch (nf_ct_l3num(ct)) {
-- 
2.56.1

