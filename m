Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540378;
	b=JQaxBi0sfluIWK4JY/2jmR+1tsMzV7EqM+KSKFFEakPCtcH7NDtgz3geRszf31TccpUP
	 wdmf11IoR2oUYPVF2GoBWj8EWHY9Sk+Vpb5vZIMJ/K00v2TX8edI+FGSivp7X8AVAkz0s
	 NcJQ1SqmckM409/JDLKw3o+5vXinUm+RnAipJYZl+HHslYxrBuMy5X98jviMzanFkuraH
	 Gqdf/SBt++11cz+ksswjrYSqTtukQIVzfz1uE71p6W8lNdn4ULOUxQrpgUuIR7CP74VuY
	 bl6D29YIdzWiq8gVq1dqoCVhVpMgxKDhI13KUvOv//nlEDB9m7sPhH4qv0+gilaPv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540378;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=j1tta1QNySZUIuEyDW4ivafXnML9LPcyNkWPNetkqvc=;
	b=RZaFRTgUPeCDe6tDCHbWwoNRbF19L+3MX856u2Quetd3fwRcTeK4h6Etfg++uFSsD5sb
	 RWV+eF9VhCz+5O+OJ2aZgxwXLI54qkKzRlTr7VojMxqq2/GQwnc1dnyhed9eePJPwFrIy
	 O5yCPLRuO7i3Xn2+SIcDwXwvozI/HmpzUIAxKCKnOVcx/RyCpFvNO7BRLl8X6NP25UukP
	 DkvHrL8iihzN63UNz2KMGEk/mSmoMRm+PK9ETfP3MGlKfRJjhx2S6ZOUrJhJIIONYg0vV
	 mC/qb//z9ZH1duG45POJKpykMlROolsRzkDVDzOEMe5D64cCE3oCGM3iQZ0fZkMjxYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="i/Sva7vN";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 17A86606A323
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 20:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A86606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=i/Sva7vN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797540375;
	bh=j1tta1QNySZUIuEyDW4ivafXnML9LPcyNkWPNetkqvc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=i/Sva7vNArpyD21TEjKn6UD43EhmX/V/SW5+0S5uJ+pdWTjimJoz6Nvxxe+8EQKd1
	 bZ+u5dxIZuBEserbSkYFmduqdeawIsoUGlaDowGggtxble7OwojZ2b32rF7ITbmNLq
	 +dDSVYs4C908V4c+g7Kinlnkg1FzIe/xfPMOHSpkZHbMakUGiRPXHHm6xDvNuWHg+r
	 gYUDInaUETqvZaSdi4X9cZ6VgaHKoB0XVk1yKpU/T3Lu1luL+NdcUPDwoBkXPLJtzB
	 75zt1xzo4ub0GGp23trn4Y7lej+Do+VhimO/qHlsIudedB5EK0iuiKUJCWWEo+4IY6
	 7Swkqgqc/4CvQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id BD1A26007C;
	Thu, 17 Dec 2026 21:46:15 +0100 (CET)
Date: Thu, 17 Dec 2026 21:46:13 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Ran Johnson <johnsonrano@gmail.com>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Lorenzo Bianconi <lorenzo@kernel.org>
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
Message-ID: <ayRKFa0zncpZr51_@chamomile>
References: <20261217004214.3393410-1-pablo@netfilter.org>
 <20261217004214.3393410-3-pablo@netfilter.org>
 <179751081706.6107.14132563313416466562@gmail.com>
 <ayPZzYq-K0964Bwf@chamomile>
 <CAJobxikNqyuP36uH3BbmY_984JTURwxO6S3255q3j_QQ2he-8w@mail.gmail.com>
 <ayRJXrXVSai5YqA6@chamomile>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="xSneaHKFP0JPLOw7"
Content-Disposition: inline
In-Reply-To: <ayRJXrXVSai5YqA6@chamomile>


--xSneaHKFP0JPLOw7
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

On Thu, Dec 17, 2026 at 09:43:14PM +0100, Pablo Neira Ayuso wrote:
> On Thu, Dec 17, 2026 at 10:30:15PM +0900, Ran Johnson wrote:
> > On Thu, Dec 17, 2026 at 01:47:09PM +0100, Pablo Neira Ayuso wrote:
> > > The tweak to force FLOW_OFFLOAD_XMIT_DIRECT with NF_FLOWTABLE_HW_OFFLOAD
> > > should be removed IMO.
> > >
> > > With this 3/4 it should be easier to make so XMIT_NEIGH can be used
> > > for offloaded flows, it will be just a matter of setting h_source when
> > > XMIT_NEIGH and FLOW_OFFLOAD_XMIT_DIRECT. The nf_flow_table_offload.c
> > > will need an update too.
> > 
> > Thanks. Will you fold this into this series?
> 
> That's one possibility.
> > 
> > > The issue you describe happens with the beginning of the IPIP support
> > > in combination with hardware offload.
> > 
> > Removing the tweak depends on 3/4, so it cannot go to nf. Should nf get
> > the one-line !info->num_tuns check as a stopgap, or would you rather
> > leave nf as is?
> 
> See attached patch, untested. Since _XMIT_NEIGH contains the same
> information as _XMIT_DIRECT, there is no to force _XMIT_DIRECT.

Forgot attachment to consolidate XMIT_DIRECT and XMIT_NEIGH in the
flowtable offload codebase after this series.

--xSneaHKFP0JPLOw7
Content-Type: text/x-diff; charset=utf-8
Content-Disposition: attachment; filename="untested.patch"

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6..dd6e35a6b4cc 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -236,7 +236,7 @@ static int flow_offload_eth_src(struct net *net,
 {
 	struct flow_action_entry *entry0 = flow_action_entry_next(flow_rule);
 	struct flow_action_entry *entry1 = flow_action_entry_next(flow_rule);
-	const struct flow_offload_tuple *other_tuple, *this_tuple;
+	const struct flow_offload_tuple *this_tuple;
 	struct net_device *dev = NULL;
 	const unsigned char *addr;
 	u32 mask, val;
@@ -249,15 +249,8 @@ static int flow_offload_eth_src(struct net *net,
 
 	switch (this_tuple->xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		addr = this_tuple->out.h_source;
-		break;
 	case FLOW_OFFLOAD_XMIT_NEIGH:
-		other_tuple = &flow->tuplehash[!dir].tuple;
-		dev = dev_get_by_index(net, other_tuple->iifidx);
-		if (!dev)
-			return -ENOENT;
-
-		addr = dev->dev_addr;
+		addr = this_tuple->out.h_source;
 		break;
 	default:
 		return -EOPNOTSUPP;
@@ -286,13 +279,9 @@ static int flow_offload_eth_dst(struct net *net,
 {
 	struct flow_action_entry *entry0 = flow_action_entry_next(flow_rule);
 	struct flow_action_entry *entry1 = flow_action_entry_next(flow_rule);
-	const struct flow_offload_tuple *other_tuple, *this_tuple;
-	const struct dst_entry *dst_cache;
+	const struct flow_offload_tuple *this_tuple;
 	unsigned char ha[ETH_ALEN];
-	struct neighbour *n;
-	const void *daddr;
 	u32 mask, val;
-	u8 nud_state;
 	u16 val16;
 
 	if (!entry0 || !entry1)
@@ -302,24 +291,8 @@ static int flow_offload_eth_dst(struct net *net,
 
 	switch (this_tuple->xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		ether_addr_copy(ha, this_tuple->out.h_dest);
-		break;
 	case FLOW_OFFLOAD_XMIT_NEIGH:
-		other_tuple = &flow->tuplehash[!dir].tuple;
-		daddr = &other_tuple->src_v4;
-		dst_cache = this_tuple->dst_cache;
-		n = dst_neigh_lookup(dst_cache, daddr);
-		if (!n)
-			return -ENOENT;
-
-		read_lock_bh(&n->lock);
-		nud_state = n->nud_state;
-		ether_addr_copy(ha, n->ha);
-		read_unlock_bh(&n->lock);
-		neigh_release(n);
-
-		if (!(nud_state & NUD_VALID))
-			return -ENOENT;
+		ether_addr_copy(ha, this_tuple->out.h_dest);
 		break;
 	default:
 		return -EOPNOTSUPP;
@@ -587,7 +560,7 @@ static int flow_offload_redirect(struct net *net,
 				 enum flow_offload_tuple_dir dir,
 				 struct nf_flow_rule *flow_rule)
 {
-	const struct flow_offload_tuple *this_tuple, *other_tuple;
+	const struct flow_offload_tuple *this_tuple;
 	struct flow_action_entry *entry;
 	struct net_device *dev;
 	int ifindex;
@@ -595,13 +568,10 @@ static int flow_offload_redirect(struct net *net,
 	this_tuple = &flow->tuplehash[dir].tuple;
 	switch (this_tuple->xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
+	case FLOW_OFFLOAD_XMIT_NEIGH:
 		this_tuple = &flow->tuplehash[dir].tuple;
 		ifindex = this_tuple->out.ifidx;
 		break;
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		other_tuple = &flow->tuplehash[!dir].tuple;
-		ifindex = other_tuple->iifidx;
-		break;
 	default:
 		return -EOPNOTSUPP;
 	}
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 8374116eeac1..6a21bda23266 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -200,10 +200,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 		}
 	}
 
-	if (nf_flowtable_hw_offload(&ft->data) &&
-	    nft_is_valid_ether_device(info->dev))
-		info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-
 	if (info->xmit_type == FLOW_OFFLOAD_XMIT_NEIGH &&
 	    info->dev->header_ops != &ip_tunnel_header_ops &&
 	    !nft_is_valid_ether_device(info->dev))
@@ -280,6 +276,9 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
 		route->tuple[dir].xmit_type = info.xmit_type;
 	} else if (info.xmit_type == FLOW_OFFLOAD_XMIT_NEIGH) {
+		if (nf_flowtable_hw_offload(&ft->data))
+			memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
+
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
 	}
 	route->tuple[dir].out.needs_gso_segment = info.needs_gso_segment;

--xSneaHKFP0JPLOw7--
