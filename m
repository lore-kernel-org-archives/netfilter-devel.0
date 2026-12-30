Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623963;
	b=5MMsVg4Jf+0sTkWt7y3ZV4AqKnsQKy+s/gyo7Bo+Nw7l8ruIuC/1+Dnp/Ikfku8RTrm6
	 nct8W2pJb/VHw0rrWzF6JDs59NZJxJlNRO5uSvgYkFTGfsb8kat/pckNOQBQGjLCnWYxb
	 ksiH99J6cfH6q6UZJ2uZg0K19MTo1qmEwX3eOelCJM6qkUjW4VtRnQ3cIE9/KdZoHS6jS
	 DV06FLme1abKpjosv3FqrW+yI9m+xERWLwO1bD/xxfvsPoz/BxgDQ+xY2NBJTR2P+BfOv
	 C0CN4n00RZGGimy8mQAkCAhcibz3VcCZo3TTk/UY7PNhyHtL400v7gOqVPSqEMysyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VjfaDr31Z2DcqlvzMsTxTqIMGK2Cs6WBbEzwmEduW78=;
	b=VRO4jTFF78CmXDm1yw048DbVnPKUS8N5SapreePi4CnYzMEel0lPa27531MaA/2NQoyT
	 4Q43lAuNW8S54yLGZIgCFcazFQOh7uB4QBw+NcsEVO2ZCQajLU5S1YXtqnfLX7Fpg2PhU
	 +qTYivqNKWHP3MejWVvi62ooliPQvFnkMkuP7RcL409jb48zKv755t9q+COjVBdaQS25B
	 YaKUN5v4k7LlvXIi7lSAfuggSE/42uc3OrZscrJjk1V6gl4/BqlAsjtAU4A3EqqQikZzI
	 3ESCe+mKtxjer0S5Q96uwA/eIEfeG/XWagp8AbsEuOw3KVjEe9CkxblYK+rBLDNm43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=G6lXd8UG;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D528B606A69D
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D528B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=G6lXd8UG
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b909fde9a5so17185337b3.0
        for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 01:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798623962; x=1799228762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjfaDr31Z2DcqlvzMsTxTqIMGK2Cs6WBbEzwmEduW78=;
        b=G6lXd8UGwc7GTMGPBpwlcyWpBhlqhPztARb1jKFVMJswC7wj5G/BG58Tp/Bd5QujMt
         uoguHNQTqDhV6KUlbvEqfaG5t2ylOiRboNYvinUyAIivgRwLCDukkOv1+64w+t+dVh0D
         oiX92YgGHnv2cSxMFubiacS2gXqKT0AbYOwHzxsKmmFWgP/Kr/xScVnQJDuq6L7YDG/g
         0BzkNwBXgzzmK97crBPJdVoChYjmoaPdu6/s8/Y4pt/IY8BuZFdPaHrrJEYKHpK576Jh
         q9IoKXUV2uBavEMw0SxM3demNRW8zGRPqVCwCMuGKJ/B1Cykx7f3bgxH7hDJzqsB0zEa
         aOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623962; x=1799228762;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VjfaDr31Z2DcqlvzMsTxTqIMGK2Cs6WBbEzwmEduW78=;
        b=JfeWjlU8VAVQG/b+Zh+3ykc4Uax5p/3sBn6apnDMgUAVNZVb0isYieFS1csPNwrVkv
         lOSnZ/EUZJzZktmzMTYE0EZLNOqeurg/6L6BIDLBN8GQq8igjzamcVMtZoxnrigman2s
         pMX74DEHM3Yy4+wQ5RmPdSn36peQPO3Bx2yZs0lT58kVSU+A0/EPg9ahFsB9HSr3+vlC
         4wxGc+63WDTVMcYc02fdreFscxe2RVMGWXAch/1vT1wmI+DrdcL5d31Q8FbvG0kDlYrO
         /GN4/SNUGY47pTy3UTsjZUk4jA0YL533VRZnA6lCfO12RpeusedoLeIkGMCAou6WmxXS
         dqog==
X-Gm-Message-State: AB4q+uHijdAbV6tf4LSCxCS/fwXPQhOUkhCqV1KP4yOo2cBYf2EfohdL
	RqQ7Tv3/dK9SYjCSYsXIEuQE2oaYdiWRLm0JDiGvkpBawTy4huJiyOT5by02si3pt6FU
X-Gm-Gg: AZFdTZd7yMdCp2ibt3+PAAWUFF4fkJP+b+aHBM7xMTgTRt0k6NgxAPKC3zAttNYTRcE
	vfcq849JQeQH4xRt+esrdLsbpQunwOnXEsS2KyL6wE1Q5Y6Nqq+lJ57qalMlGS/+WIwUwW1UTx1
	YhOt3HkTle4mQZKZwQUExsZQPhxygQfCiFiUQDsKBMXxkW3f/H8sjE4jA4QxAJNRWMwbzFp6LKT
	EtA+zl3HJC94gqR3OIvwzcpi/iOZv44jhl/LHbJC1it31+yXLAhOd4p+TxUdG6jTlqDMOy0zWA7
	OrUoXSvyHz6Rgh7tImVJz+0RaSPCCT4jb/oHuOxYE26/o3gJTnxAVKw8LtITQUBJIc2ZRxeWUMN
	JHiI5LWadi1NGIUnUpLmZu41n1FC2wYrh7y3ToL87UOLrq6TEDftbgnnO5Z+ac+NLmIO3yaWX6A
	+WRESLkHUHlSZh1nRXNXJkZF5hxc9aA0zg5XmjFsCZo7cHNQdPkaX5JPSzPSHrsRdAFm/pHQ7qI
	X7VsghGmPl9ZDh77i+DZFlUZD/uYkJb59flYuykB4APPLnvYM1WNrXpPrY9WfPqC97TsgbiaSf2
	+hre6iQtmJ8xSpfzDdgvbKwhjC2uHWoZcGmKO9eJ4dDCp8oVjBI4aRf11sztk77bH6MpeA==
X-Received: by 2002:a05:690c:9:b0:8b4:ed94:df25 with SMTP id 00721157ae682-8b91932683fmr86648617b3.36.1798623961446;
        Wed, 30 Dec 2026 01:46:01 -0800 (PST)
Received: from [10.147.101.252] ([63.195.233.244])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31fc2bdsm147732047b3.44.2026.12.30.01.45.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:46:00 -0800 (PST)
Message-ID: <bdca7e50-9c8d-4945-9dbd-0a056aa576ff@nebusec.ai>
Date: Wed, 30 Dec 2026 01:45:57 -0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH nf 1/1] netfilter: conntrack: reject sequence adjustment
 for non-TCP
To: Pablo Neira Ayuso <pablo@netfilter.org>, Ren Wei <weir@nebusec.ai>,
 zzyy19904204639@163.com
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc,
 kaber@trash.net, davem@davemloft.net
References: <cover.1798024634.git.zzyy19904204639@163.com>
 <3f20a5aacdbd38db9cbba9e277d56626ff3385af.1798024634.git.zzyy19904204639@163.com>
 <azJPDVSWVlGSJcOs@chamomile>
Content-Language: en-US
From: Nebula Security <vega@nebusec.ai>
In-Reply-To: <azJPDVSWVlGSJcOs@chamomile>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/28/26 03:59, Pablo Neira Ayuso wrote:
> On Fri, Dec 25, 2026 at 05:24:37PM +0800, Ren Wei wrote:
>> From: Darong Lu <zzyy19904204639@163.com>
>>
>> Conntrack sequence adjustment stores TCP sequence and acknowledgment
>> number offsets. ctnetlink currently accepts sequence adjustment attributes
>> for all L4 protocols, and entries created through ctnetlink get the
>> sequence adjustment extension unconditionally.
>>
>> Reject sequence adjustment attributes for non-TCP conntracks. Also make
>> the common adjustment routine ignore invalid state on non-TCP conntracks,
>> so it cannot treat another protocol's transport header as a TCP header.
>> Check the packet protocol as well: an ICMP skb can be attached to a TCP
>> conntrack during NFQUEUE reinjection, and must not be passed to the TCP
>> adjuster.
>>
>> The helper refactoring series adds protocol and header checks around helper
>> dispatch, but the NFQUEUE reinjection path still reaches
>> nf_ct_seq_adjust() from nf_confirm_cthelper(). Keep both checks in the
>> shared adjustment routine so this path is covered as well.
>>
>> Fixes: 13eae15a244b ("[NETFILTER]: ctnetlink: add support for NAT sequence adjustments")
>> Cc: stable@vger.kernel.org
>> Reported-by: VEGA <vega@nebusec.ai>
>> Link: https://lore.kernel.org/all/20261203155812.8873-4-fw@strlen.de/
>> Link: https://lore.kernel.org/all/179553117043.3135.12759318924641866063@kernel.org/
>> Signed-off-by: Darong Lu <zzyy19904204639@163.com>
>> Signed-off-by: Ren Wei <weir@nebusec.ai>
>> ---
>>  net/netfilter/nf_conntrack_netlink.c |  6 +++++-
>>  net/netfilter/nf_conntrack_seqadj.c  | 14 +++++++++++---
>>  2 files changed, 16 insertions(+), 4 deletions(-)
>>
>> diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
>> index 30428d520e43..62e6ad7079d6 100644
>> --- a/net/netfilter/nf_conntrack_netlink.c
>> +++ b/net/netfilter/nf_conntrack_netlink.c
>> @@ -2080,9 +2080,13 @@ static int
>>  ctnetlink_change_seq_adj(struct nf_conn *ct,
>>  			 const struct nlattr * const cda[])
>>  {
>> -	struct nf_conn_seqadj *seqadj = nfct_seqadj(ct);
>> +	struct nf_conn_seqadj *seqadj;
>>  	int ret = 0;
>>  
>> +	if (nf_ct_protonum(ct) != IPPROTO_TCP)
>> +		return -EOPNOTSUPP;
>> +
>> +	seqadj = nfct_seqadj(ct);
> This LGTM, but given no crash can happen, nf-next is a better target.

Sorry about Darong's previous html email. He didn't follow the doc and
his mail provider doesn't support plain text.
Now I am forwarding his reply. Sorry about the noise.
Darong next time you can use gmail.

I agree nf-next is a better target. Do we need to resend the patch?

>
>>  	if (!seqadj)
>>  		return 0;
>>  
>> diff --git a/net/netfilter/nf_conntrack_seqadj.c b/net/netfilter/nf_conntrack_seqadj.c
>> index b7b166a8ad58..55815af760e3 100644
>> --- a/net/netfilter/nf_conntrack_seqadj.c
>> +++ b/net/netfilter/nf_conntrack_seqadj.c
>> @@ -187,14 +187,22 @@ int nf_ct_seq_adjust(struct sk_buff *skb,
>>  		     struct nf_conn *ct, enum ip_conntrack_info ctinfo,
>>  		     unsigned int protoff)
>>  {
>> +	struct nf_conn_seqadj *seqadj;
>> +	struct nf_conntrack_tuple tuple;
>>  	enum ip_conntrack_dir dir = CTINFO2DIR(ctinfo);
>> -	struct tcphdr *tcph;
>> +	struct nf_ct_seqadj *this_way, *other_way;
>>  	__be32 newseq, newack;
>> +	struct tcphdr *tcph;
>>  	s32 seqoff, ackoff;
>> -	struct nf_conn_seqadj *seqadj = nfct_seqadj(ct);
>> -	struct nf_ct_seqadj *this_way, *other_way;
>>  	int res = 1;
>>  
>> +	if (nf_ct_protonum(ct) != IPPROTO_TCP ||
>> +	    !nf_ct_get_tuplepr(skb, skb_network_offset(skb),
>> +			       nf_ct_l3num(ct), nf_ct_net(ct), &tuple) ||
>> +	    tuple.dst.protonum != IPPROTO_TCP)
>> +		return 1;
> This is just being defensive? Can this really happen from packet path?


Reply from Darong:


Thanks for the review. I took another look at this path.
The important case is that the conntrack tuple and the current skb can
have different L4 protocols: nf_conntrack_inet_error() can attach an
existing TCP conntrack to a related ICMP/ICMPv6 skb.

After an accepted NFQUEUE verdict, the skb goes through:

  nfqnl_reinject()
    -> nf_conntrack_update()
    -> nf_confirm_cthelper()
    -> nf_ct_seq_adjust()

The existing guard checks only nf_ct_protonum(ct), which is TCP here.
nf_confirm_cthelper() does not verify the skb's current L4 protocol
before calling nf_ct_seq_adjust(), so the ICMP header could be treated
as a TCP header. This does not require an NFQA_PAYLOAD rewrite.

The additional tuple check parses the current skb and sees ICMP/ICMPv6,
then returns before any TCP header access or skb modification. It also
protects the other callers of the shared adjustment routine.


>> +
>> +	seqadj = nfct_seqadj(ct);
>>  	if (!seqadj)
>>  		return 0;
>>  
>> -- 
>> 2.53.0
>>
