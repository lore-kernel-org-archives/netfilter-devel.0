Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951507;
	b=Xy938E4JcF6hpSMgWIK2/rsci7i9jst/zcrPkAcn4c5TwmLjqN7X7F0Ij5xFntM2Zr8w
	 /7k4CwdkDEbjgNBT+4K4OTx40+lGiZJ80XLiYZLF73Y7vqLSSW5SA02ECQhNV9Tbu0hmA
	 UkXrPpvAD0WdXu2ikXPczYzQz2nbPv/22xYRUfV5dnMTt6PKoJKowZE/MkQ2DGbdW7VhE
	 SDtOz/gRXPjbu0HLyEF2wpfQSHJOXjwBJO2mhvWwiOuaIpRI+XLweJADqsbdcSrQOMJTY
	 PHXdl7PvrQ2vAu4R8WrxsFfFTGkRbDZATBMvX6EgYM8k+/8WnPD+5G+QSV56esU2drQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951507;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=vEn2PEUBqWy25xogq/y/D6ZwGAnKYCRGZ8JmmOseNWs=;
	b=4RcI9gZqV01/hHUhhDolsNBeTPwQRra53rJ5v/xzojiTuBuQiHP/THYcL0gn8uINA53V
	 8ra7ijjViePI9TGEtxHSetnaMw9TzGcqfh0zcDVcKdwJ3omq05W92DTCAwmAalr2Jszs/
	 3R/Q7xSwB7rDtgPKBzJ97wSJQrazAr0HBnBaKSytuAoZV2OixbZGFRu0w0fW7j+L20fp2
	 RKofmaj7cuv++T+QZhRyr+MCAq+N4f8Z06u7GP94ra6vlgA3QxztGoujR95j0K5f4XZTg
	 f28Efy/gh4WUa/YF7pXGTAUuKHWos5uZMF/r7P+6nJ2/pvO8d8zFXVxA6lLR/pla6qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=DWBGq1vR;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 94D6C606A31A;
	Fri, 11 Dec 2026 01:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=DWBGq1vR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796951497;
	bh=vEn2PEUBqWy25xogq/y/D6ZwGAnKYCRGZ8JmmOseNWs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DWBGq1vR6mw+KtP83oOaX1EHL82LLVI6X3XhpbD9BCnAA9Yj8nzSqzDTw45jrDDaC
	 nhmt/qF7OtdHNjVXUT1RsaD+R4aiS7lxHgKycoS4fLtOPZPNGcP5/EYcUR9LkfyU7g
	 qr8aJ9QbEMLRSKMD22GHImNFDO91kCJ1zgKFZhTeK2aZj4jj6pJafjF4Ls9rq/66R1
	 HGWf1f893ieax6wguheYMaJ7vH6nb+M/QvTM4ygd/7oz5RbLUNfjSyOsxNPYUg2KE2
	 wSgSCBSac987K3H3Ss9M4Ql6Ubv94tKFh6LUA5xPx0/V+PmZqPplI7wfT2ebs9U3l2
	 XitOrdGRm0V1w==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3457D60092;
	Fri, 11 Dec 2026 02:11:37 +0100 (CET)
Date: Fri, 11 Dec 2026 02:11:34 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: ryosuke@ikotaslabs.com
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de,
	yudai@ikotaslabs.com, satoki@ikotaslabs.com, yuichi@ikotaslabs.com
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Message-ID: <axtNxp6WIfuV-BAi@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile>
 <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile>
 <axdAAx_O3td6Syw6@chamomile>
 <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
 <axiXHpAK8oAX9PTA@chamomile>
 <axiZTO_TLTLVof_x@chamomile>
 <CAN2NGG4zJG7t6VCUZM1UTYP_PFgbGQHoSOxrW8uJ-hoddRQERA@mail.gmail.com>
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
In-Reply-To: <CAN2NGG4zJG7t6VCUZM1UTYP_PFgbGQHoSOxrW8uJ-hoddRQERA@mail.gmail.com>

Hi,

On Wed, Dec 09, 2026 at 06:11:51PM -0600, ryosuke@ikotaslabs.com wrote:
> Hi Pablo,
> 
> > Plain IPv6 -> Fragment -> UDP. In old code, the transport header
> > equals the UDP header: Match. In new code, the transport_header equals
> > the network_header: No match, but it now behaves like the
> > Plain IPv6 -> UDP case.
> 
> That holds with RX GRO off, where unfragmented misses on both kernels.
> With RX GRO on (guest default), though, unfragmented matches on both
> kernels, while reassembled still matches on unpatched net and misses
> with your Dec 7 v2. (Tested with ordinary UDP sockets; an equivalent
> flower rule classified correctly in every case.)
> 
> > How popular is the combination of act_ct + ematch? I'm surveying LLMs,
> > they claim this is rare.
> 
> To be honest, an LLM was what originally suggested fixing this case.
> Checking again, I didn't see anyone using it in the public code and
> configs I looked at, so it may well be rare. Sorry about that.
> 
> > I assume this is again an ematch coming after br_netfilter.
> 
> Yes: br_netfilter/IPv6 conntrack did the reassembly, with only basic
> ematch at bridge egress. With dstopt, as you described, unfragmented
> missed on both kernels while reassembled matched on unpatched net (and
> missed with your v2).

You refer to the IPv6 + dstopt + fragment usecase that breaks for
ematch.

If you allow me make a suggestion, I'd follow a similar approach as in
act_pedit to make ematch matching on layer 4 more robust:

commit 6c02568fd1ae53099b4ab86365c5be1ff15f586b
Author: Max Tottenham <mtottenh@akamai.com>
Date:   Wed Jun 7 12:23:54 2023 -0400

    net/sched: act_pedit: Parse L3 Header for L4 offset

I would really prefer stop mingling with the transport_header from the
conntrack IPv6 defrag infra. I think nf_conntrack_reasm should really
do the minimal adjustment/update on the transport_header after the
fragment header is removed, as Dec 7 v2 does.

Adding a workaround to nf_conntrack_reasm so ematch transport_header
works for packets with IPV6 extension header seems fragile to me.
I think mingling too much with the transport_header as nf_conntrack_reasm
used to do is not a good idea. The transport_header is too important
for the local stack. Let this bug server as a proof of it.

Let me know,

Thanks.
