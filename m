Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459162;
	b=JpHr4p+DVEio6l3I5S037iDsvh3GxQXi8n/zlV1fe0nxr1Ltoa3MHXdIoQxqthDpMHOF
	 /QMUry4GahdA9pabw+VW4K4gAEG6CwXR5MpS/xOYRHQk4ULCBkJbZvy9KgSkvyapi0VaZ
	 sOFozv9DhOOd/SHNGMVY+eWaCahsPdBlAICUtKbYmIBGjkT1gcc0LBmc7x0Fn8mNPL62l
	 LwbS8Mfnv34NZRXlab0g0v12I5EU2MAq1du/9384DJWYz4fY1poAuVQ/8pYY/p5BX7d2V
	 nNexg//YuPNb1zz5rA8iEaOFnl7DhbRJkXkCeunvnUHS4rWN79lN7/BbR4u78cD7z3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459162;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=oduW+VAv8H1KE3o8blkuwh3+da0jIYH5IRm7gp+P0O0=;
	b=Xm0dKEIWI+3+O+nPPW4XWmIfHBk5aHGIutHHubqtwfa8VmZJvAbZzcnINOqipY92Qq1I
	 2eJrs0UiYLUHXSB6ZmDls1O4gXQ6BEDLBl0FWKD1935aZSmwV8Hl9MKJVNCDiI+XyjNCZ
	 Ty6g28Y3TYwX839+saNt9XbSUjYsZzq1Iqus0hni7j+PNbI5ALBmS4if2ofKM87KUSou2
	 uT69J7qgPUgJsfCnks3gxXdFNAMrIg+yt1krNLAocWdONchZt/qwl9NYpzUCH9ir8/GM4
	 biw5ImoY00Q5QXbwMEP2KiSwWNGv9qMpVVCzv1NdlDzMrywoS/nY3/qgWYIBLPCWZjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RvcUS4iR;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EC44E606A682
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 11:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC44E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RvcUS4iR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798459152;
	bh=oduW+VAv8H1KE3o8blkuwh3+da0jIYH5IRm7gp+P0O0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RvcUS4iR6D7G/pcG+Xx3cZfNYM+AEemDDqprj8mIezhgNLydRxRqhwbmAJDeM7ZaB
	 maEK0PE6kBhNCRyZpwqrZS44kBL6RttyzTmILcuiaEtx1gnMXxmApQT9QzClyIV8d7
	 tFMQO1rdBbgtwpReKfFyzisrQdORyhU/544pAVZWxf7M4EfEp9sA8N3RxjlcRKhRLY
	 qlCvxAlnM0aWe+DwHbKsI1m+FBFxOFk5Zn+VozUsJW68POpMe9BW/WPiyuAJXcpp4N
	 SvJ+Nggyv58Tzxwj0yQkK0Yh53d7hmp6hOK/uq5hfV6gllDu2QzaK3guEqg83LVZhu
	 jEX8l+VrT+/tA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 2CF316005F;
	Mon, 28 Dec 2026 12:59:12 +0100 (CET)
Date: Mon, 28 Dec 2026 12:59:09 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Ren Wei <weir@nebusec.ai>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc,
	kaber@trash.net, davem@davemloft.net, vega@nebusec.ai,
	zzyy19904204639@163.com
Subject: Re: [PATCH nf 1/1] netfilter: conntrack: reject sequence adjustment
 for non-TCP
Message-ID: <azJPDVSWVlGSJcOs@chamomile>
References: <cover.1798024634.git.zzyy19904204639@163.com>
 <3f20a5aacdbd38db9cbba9e277d56626ff3385af.1798024634.git.zzyy19904204639@163.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <3f20a5aacdbd38db9cbba9e277d56626ff3385af.1798024634.git.zzyy19904204639@163.com>

On Fri, Dec 25, 2026 at 05:24:37PM +0800, Ren Wei wrote:
> From: Darong Lu <zzyy19904204639@163.com>
> 
> Conntrack sequence adjustment stores TCP sequence and acknowledgment
> number offsets. ctnetlink currently accepts sequence adjustment attributes
> for all L4 protocols, and entries created through ctnetlink get the
> sequence adjustment extension unconditionally.
> 
> Reject sequence adjustment attributes for non-TCP conntracks. Also make
> the common adjustment routine ignore invalid state on non-TCP conntracks,
> so it cannot treat another protocol's transport header as a TCP header.
> Check the packet protocol as well: an ICMP skb can be attached to a TCP
> conntrack during NFQUEUE reinjection, and must not be passed to the TCP
> adjuster.
> 
> The helper refactoring series adds protocol and header checks around helper
> dispatch, but the NFQUEUE reinjection path still reaches
> nf_ct_seq_adjust() from nf_confirm_cthelper(). Keep both checks in the
> shared adjustment routine so this path is covered as well.
> 
> Fixes: 13eae15a244b ("[NETFILTER]: ctnetlink: add support for NAT sequence adjustments")
> Cc: stable@vger.kernel.org
> Reported-by: VEGA <vega@nebusec.ai>
> Link: https://lore.kernel.org/all/20261203155812.8873-4-fw@strlen.de/
> Link: https://lore.kernel.org/all/179553117043.3135.12759318924641866063@kernel.org/
> Signed-off-by: Darong Lu <zzyy19904204639@163.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>  net/netfilter/nf_conntrack_netlink.c |  6 +++++-
>  net/netfilter/nf_conntrack_seqadj.c  | 14 +++++++++++---
>  2 files changed, 16 insertions(+), 4 deletions(-)
> 
> diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
> index 30428d520e43..62e6ad7079d6 100644
> --- a/net/netfilter/nf_conntrack_netlink.c
> +++ b/net/netfilter/nf_conntrack_netlink.c
> @@ -2080,9 +2080,13 @@ static int
>  ctnetlink_change_seq_adj(struct nf_conn *ct,
>  			 const struct nlattr * const cda[])
>  {
> -	struct nf_conn_seqadj *seqadj = nfct_seqadj(ct);
> +	struct nf_conn_seqadj *seqadj;
>  	int ret = 0;
>  
> +	if (nf_ct_protonum(ct) != IPPROTO_TCP)
> +		return -EOPNOTSUPP;
> +
> +	seqadj = nfct_seqadj(ct);

This LGTM, but given no crash can happen, nf-next is a better target.

>  	if (!seqadj)
>  		return 0;
>  
> diff --git a/net/netfilter/nf_conntrack_seqadj.c b/net/netfilter/nf_conntrack_seqadj.c
> index b7b166a8ad58..55815af760e3 100644
> --- a/net/netfilter/nf_conntrack_seqadj.c
> +++ b/net/netfilter/nf_conntrack_seqadj.c
> @@ -187,14 +187,22 @@ int nf_ct_seq_adjust(struct sk_buff *skb,
>  		     struct nf_conn *ct, enum ip_conntrack_info ctinfo,
>  		     unsigned int protoff)
>  {
> +	struct nf_conn_seqadj *seqadj;
> +	struct nf_conntrack_tuple tuple;
>  	enum ip_conntrack_dir dir = CTINFO2DIR(ctinfo);
> -	struct tcphdr *tcph;
> +	struct nf_ct_seqadj *this_way, *other_way;
>  	__be32 newseq, newack;
> +	struct tcphdr *tcph;
>  	s32 seqoff, ackoff;
> -	struct nf_conn_seqadj *seqadj = nfct_seqadj(ct);
> -	struct nf_ct_seqadj *this_way, *other_way;
>  	int res = 1;
>  
> +	if (nf_ct_protonum(ct) != IPPROTO_TCP ||
> +	    !nf_ct_get_tuplepr(skb, skb_network_offset(skb),
> +			       nf_ct_l3num(ct), nf_ct_net(ct), &tuple) ||
> +	    tuple.dst.protonum != IPPROTO_TCP)
> +		return 1;

This is just being defensive? Can this really happen from packet path?

> +
> +	seqadj = nfct_seqadj(ct);
>  	if (!seqadj)
>  		return 0;
>  
> -- 
> 2.53.0
> 
