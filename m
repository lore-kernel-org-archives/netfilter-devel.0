Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513316;
	b=ngtQWX/ksfTsOZMYqsADhT0KfPdT3b/7mVmT0oYwtXDJxhKez5mDmR9fnGGq5Ta3dxrO
	 VYivxgzb7z3xlHs5ktxUHkMkoY4XUFGDg9k093/hON2lqlMcMycvpnEYxxyC4+9adoqGP
	 lBEaqna8uD/DPmmFdGLNQpGosY7gRnETM5+InCX1YQJwEbJNK8PHB5rBNyAry5nFVX6Fh
	 HppSPhPm/3BsQhqymhpf7sTmGOT1YqVA4pcDH+DH23WVnscmKAFHPeWXbh8GqqMab7XJF
	 aIX/QaT1R3bZkUlMqz4jtifwxFVwVdMRJmwbxsKPWsPlB1j6wdus87yP8kocZxSQShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513316;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=Dq1zvDj12SZWJrcwtn386EEXYNwOtcz5L5w5SLyWUlE=;
	b=dO7RizIACSdI5C5WnVpZLu/afUSQSh8TEMiO0zwZGParkB6oAUua5hzTbWRz1QrNHBDq
	 CrtTaPimAvo2kVZ8vHq0S5vvdDt9r9l+PGGXwetRtryV5MIn+H3w6zbtsr0RuRq7ehQvI
	 qV/PCoF2fOaS8B7s/FwFhxJXuxWzA46rAAQ5KKVdrLkHCd3CFp8m6jOJjkiJ9ihEQg76z
	 oO88wB1No5z6wmcKxaEIaq6UGWJ4IubiPW2ax8IjKcct+tJDRE6vgu8+9X/X9sK56B4p6
	 Qw6sAohzwTCdKLdNNp/E4uRQxYk1BkFnu40ZHzjlnwiNR9RTZTcDZ8T94CZkVwqmISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Mv+CoHOU;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DE964606A32C
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 13:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE964606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Mv+CoHOU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797513313;
	bh=Dq1zvDj12SZWJrcwtn386EEXYNwOtcz5L5w5SLyWUlE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Mv+CoHOUiJwgrVnMYXllko+/YVsocM8nG0MMcp5NyrXLxQgrDjcD86KQ8GuUruFXj
	 fSAYcQ5W89ldqrllJ6Sp3KgYUMfj85X9A53GY8vitjmk/3F0KnHUHctAMDR0FFQ/XF
	 uYOPoJKlaRwAxXM7U8JAutpzm2ER+1dRbYDRCLyBjGvH0D7XyPlKo6S0wOXmEX+KBA
	 XHrKcixPfnEFNQOvtAoscCfu2YSI4fzE2DZd+Ax66+OWXJV9kNfDuJVWLJfg950qbK
	 cBGgiShO06VRGQlIkSbZhA1ykstIQaCul6QhvRSlXKE37Vlw4D1O2CnlPx5dXjLeJy
	 KQhE4lSzPeRag==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3E932602B5;
	Thu, 17 Dec 2026 14:15:13 +0100 (CET)
Date: Thu, 17 Dec 2026 14:15:10 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: =?utf-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc,
	coreteam@netfilter.org
Subject: Re: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations
 for both directions
Message-ID: <ayPgXkzPJDktaFyZ@chamomile>
References: <20261215063926.845750-1-quan.nn24022000@gmail.com>
 <CAPdv2cvH5KOguFbQkiq_XHwqxW0YpBw8pUup3ShzYAZg3PN9Mg@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPdv2cvH5KOguFbQkiq_XHwqxW0YpBw8pUup3ShzYAZg3PN9Mg@mail.gmail.com>

On Thu, Dec 17, 2026 at 08:12:46PM +0700, Nguyễn Nhật Quân wrote:
> Hi,
> 
> Gentle ping on this patch. Is there anything I should change?

Maybe this can qualify as nf-next material.

It is a longstanding issue.

How did you find it?

> Thanks,
> Quan
> 
> On Tue, Dec 15, 2026 at 1:39 PM Alexander Nguyen Nhat Quan
> <quan.nn24022000@gmail.com> wrote:
> >
> > process_sdp() creates an RTP and an RTCP expectation for every media
> > description it handles, including "m=image" (T.38). The expectation
> > policy of the image class only allows IP_CT_DIR_MAX (2) expectations
> > per master conntrack, which is enough for one side of the session
> > only.
> >
> > When the SDP answer is processed, __nf_ct_expect_check() hits the
> > limit and evict_oldest_expect() removes the expectations that were
> > created for the SDP offer, e.g. for a re-INVITE switching an ongoing
> > call to T.38:
> >
> >   re-INVITE  m=image 4000 -> expect 4000, 4001  (2 of 2)
> >   200 OK     m=image 6000 -> expect 6000, evicts 4000
> >                           -> expect 6001, evicts 4001
> >
> > With NAT, the evicted expectations are the ones that translate the
> > UDPTL stream sent by the answerer to the public address advertised in
> > the offer back to the offering endpoint. If the answerer starts sending
> > first, its packets no longer reach the endpoint that requested the
> > switch to T.38.
> >
> > Audio and video already allow 2 * IP_CT_DIR_MAX expectations, use the
> > same limit for image.
> >
> > Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX support")
> > Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
> > ---
> >  net/netfilter/nf_conntrack_sip.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
> > index b05dc8858d09..c2b344ee6f5a 100644
> > --- a/net/netfilter/nf_conntrack_sip.c
> > +++ b/net/netfilter/nf_conntrack_sip.c
> > @@ -1782,7 +1782,7 @@ static const struct nf_conntrack_expect_policy sip_exp_policy[SIP_EXPECT_MAX + 1
> >         },
> >         [SIP_EXPECT_IMAGE] = {
> >                 .name           = "image",
> > -               .max_expected   = IP_CT_DIR_MAX,
> > +               .max_expected   = 2 * IP_CT_DIR_MAX,
> >                 .timeout        = 3 * 60,
> >         },
> >  };
> > --
> > 2.25.1
> >
