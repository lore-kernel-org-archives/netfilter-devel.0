Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333713;
	b=G+ZXE+dpqTLPOjtIuiP1KPVfCcxGxSK/ZAf3tm6ZBROXZ9Vi4H8cw9RFkc9B1j5E4bWh
	 XXUWaMgnlap84hTQUb9mHxOLQuyDRd+rmRbDpiKO8zLlb8lmQXHiXRQejcujwRwYZfAIr
	 UD2IOHxs/HQ7x+Qt3dEUNIQfO6TFGqdXyNVJ4Ryvz6pLcICLNCEHEsEOM0iDOjEbp7FsN
	 ntHD4OjhNCpZSLP42Z3kGjJsJ/a9q0uWotnJn9fIp1WgHY3sjgGaSxhWaiFaUihwFgLlc
	 MZ2VfQMAU4W4w2L8qx6iKZEZEGy1v2j3ZZO2fuAkIa9Q+YZPAvNBEn3tyChOC1Agpog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333713;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=IKzwbacLO7tJw6kZaVmtPN9m39/KUMYMKl1+6RERurI=;
	b=GJOO4Q5ihH/TnjDJt1NyAtI4m6wbkUGL77ZSc+vdyjeGcVABrCDDcqzXEz/KHZXR7pQG
	 7PBlxVyFRV1Q/ed9bDJYA/IvPQJbLxwZl1tTOCfBsY+uxAK5b7af2LE6kjdx3npqQogtb
	 SabXb0jUXjMOeW6yQgB5GHyCPIkkauAXXJJs/YdgxElvjmEfeC5B348XlHyg+NsJlshnB
	 rCNeMErNuaRdnQiIFDY9nzgyv+YCo1RoLIcvCOdtvU8y+SEShKlCN0RcFQM5Bs84QyMUK
	 vVeGYcuFY3P2N/hThxEU7sUaOBXJKoah9M32V6hCed2TKdN+KysgaeKWVFQL2tnz0WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=LdSj2aFH;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BF2EF606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=LdSj2aFH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797333704;
	bh=IKzwbacLO7tJw6kZaVmtPN9m39/KUMYMKl1+6RERurI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LdSj2aFHuNVlJV2o3Etnhwzt1JrA4anC/2MEIMQPTgZtIfSR54HeHOsptd4NJZxaq
	 ttxA33/Ok8xemxsbFIJF/rYJW/OiVvxMPwUgSlirXKkkLs1ukQCCWUxRMsOtbC2mXG
	 EgrOhITshZTUPNJ5PNahDeNB0b+Sss//N/r8K07+DydeUWXmy+fjq2KgeaRCXZFmMS
	 GmWpfOQCyNZmNqPGwxSq8q1mY2MyrWm2ZMpi8erMQDk/chTyAk5oCFijJvzSarYAwJ
	 w+YvmTLruAREmIwWAOe4FgVK5luSv+IkTU+0SawF+3yui0/OHAl/RGv03AP0RvBSEM
	 VMR0RGo9K38rQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id BFD2B6005C;
	Tue, 15 Dec 2026 12:21:44 +0100 (CET)
Date: Tue, 15 Dec 2026 12:21:41 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc,
	coreteam@netfilter.org, katrina.xiaorz@gmail.com
Subject: Re: [PATCH nf v2] netfilter: nf_nat_sip: try the next port pair on
 -EALREADY
Message-ID: <ayEixfohr8fMmCCc@chamomile>
References: <20261215083850.2124079-1-quan.nn24022000@gmail.com>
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
In-Reply-To: <20261215083850.2124079-1-quan.nn24022000@gmail.com>

Hi,

This is all theoretical, right?

Are you running a SIP server in production or your LLM is just telling
you this is wrong?

On Tue, Dec 15, 2026 at 03:38:50PM +0700, Alexander Nguyen Nhat Quan wrote:
> nf_nat_sdp_media() looks for a free pair of ports for the RTP and RTCP
> expectations. It moves on to the next pair on -EBUSY and gives up on any
> other error, in which case the packet is dropped.
> 
> Since commit 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation
> clash"), __nf_ct_expect_check() returns -EALREADY instead of -EBUSY if an
> identical expectation exists for a different master conntrack. This is
> what happens if two phones behind the same NAT use the same RTP port and
> talk to the same server:
> 
>   phone A  INVITE, m=audio 4000  -> expect 4000/4001, forwarded
>   phone B  INVITE, m=audio 4000  -> -EALREADY, dropped
> 
> The second phone cannot make the call, although port 4002 is free.
> 
> The same happens if a single SDP message uses one port for two media
> types, e.g. m=audio and m=image. This case returns -EALREADY since
> commit 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP
> expectations"), which only handled it for connections without NAT.
> 
> The existing expectation belongs to another media stream, so it cannot be
> shared here. Treat -EALREADY like -EBUSY and try the next pair of ports.
> 
> Reproduced with SIP traffic through masquerading on User Mode Linux:
> without this change the INVITE of the second phone is dropped, with it
> all phones receive their own RTP and RTCP.
> 
> Fixes: 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP expectations")
> Fixes: 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation clash")
> Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
> ---
> v2: fix the email address in the Signed-off-by line, no code change
> 
>  net/netfilter/nf_nat_sip.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
> index 8c412bcf6cff..b8f51fb4305c 100644
> --- a/net/netfilter/nf_nat_sip.c
> +++ b/net/netfilter/nf_nat_sip.c
> @@ -634,7 +634,7 @@ static unsigned int nf_nat_sdp_media(struct sk_buff *skb, unsigned int protoff,
>  						NF_CT_EXP_F_SKIP_MASTER);
>  		if (ret == 0)
>  			break;
> -		else if (ret == -EBUSY)
> +		else if (ret == -EBUSY || ret == -EALREADY)
>  			continue;
>  		else if (ret < 0) {
>  			port = 0;
> 
> base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> -- 
> 2.25.1
> 
