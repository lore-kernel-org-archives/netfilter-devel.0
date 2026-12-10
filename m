Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796861513;
	b=ZEKhTsYUcqCPvZFV6HXnyGfxzJ6z54CWfsM+YGjt4d6zTRCfkkRUPtCHsHFCZDb2QVOH
	 xerkFUf3AfZsdLtjvGg5glUFQnRFy488NmPOXVrf4qz7teV5K/OG3mGLiw7yxMDKsV3j2
	 HZ13WltGW0EtwT5wGz8hJXNNuWkobB8iWcqd98hAXm9tIA988bf6TmFbPWL7Y2lo4sGbq
	 vPxxysEqTop5ALAQta7v8Ut4BM75EhxXz3CFwpTUuhkzrY8zKL4Xvv2c+sxYgNM2Wcj+8
	 SYBIQBM5fmJ1R4Zj4ov9fT5dwnF/p/NviFWhnm3Gdkg+zCQW8TsPLg1eGwBSToemLNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Received:MIME-Version:Received:From:In-Reply-To:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
	b=qmBf+AEzvjv60FSiDfix04f9TNhn7Cxv2RHUj5ptKo4vc/9wJju7HIWtMJDvW32oFH+u
	 kb2CXeJ7jjj+W9xAokTlffgVcMJHL2oCxgxNOqovKC730UlPbVUwHv2mkBmG7ubRncc9C
	 8KMbgIHTivdZQd45Zs5E5+5PTHcdHYbMifMhYaBiZYG+g38z04fLptUpaAkluLQwtx4G6
	 83PBdhIclcajCvJ76kg1Em+1UjVOlouX3fj9ZUL8HPdXWLGRdnzkrN5UmfaDu3DBFU09c
	 ESIR5StSN/K1oLIfbe1pU9KWD4OqnpzDEG0GPxADlQeE/k91aTrMltYXV0I5jo6Y+Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=YvlcaFKq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CBC606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 00:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=YvlcaFKq
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4e4a4d77e5bso301263b6e.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 16:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796861512; cv=none;
        d=google.com; s=arc-20260327;
        b=jss5knZx8/rPmU4tWOQUesYRMNg2EV9pwXR/yotQT9nauccgOlhSxXgcqkcPGNVi8x
         IIwyPRq9hi/7RLk1g90gEcSbA3LKpLxFEJf7fEMLZLym/yhrT8F68pbUkm+dB/N63FHr
         BXwfKPQc8ivcjxme4+lGjYiG2MZ19HgI+y+Gh0acBRiRLRhRtw//Gv214/pBg7ND8kj+
         xh7at5XQDWj0r8Sg02N0nFzpKFA3oONVnwBl93rEqGwcxYRgnOnMRiDtZrxYxNdvsawT
         lNmyRqsN3XXDmbX8NeOSCX9e1Xbwjf7qHxyK3DrgkxwUPfoAiC+tL3sF5Vx53/tFs6+M
         Fxtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
        fh=w/e8cLoG1WONlCvIM6fgZeAMYng11fAcDMaL3HEbQPA=;
        b=ORJ5f1te+ieSkXfMJO1WsTqUIa4i4aG+tifZg41rBFIlfKA/OqYgB4lGliaA8IpAJY
         M14du52RE2qXgNdn6BfOIGPWJ2fmv5BoUfeMcevz1/D1Q7GeVx8rUHMvzTcj3axOgtta
         ekjMOaOBCS40uwDa6enLwh1vrR3HVVr83hIhQK4IkvvDdSdJjZ21+C6MwTetHd1XOm2q
         xnsm4VNZcmefgJxLMOoZfWJ9TpiIMtwQSPjo0NeD20q5jcbt77ig0+N3Wv/SGQmot3IY
         N4quFtEwJWb22ze3ChENO/cI3FLG/a+XxD5GXMdYu+NSBPtKPjTwtipTB0WtMt2Q4uVn
         kzyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796861512; x=1797466312; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
        b=YvlcaFKqCOUMGhZtIO+baOg4d8HRNqnM9BasbU4ASYHB/W4W4gsAKkBXwuckLPVQ6a
         Pd2ow0AGUB5sK5liotNHqDUrgZuL4OhcdbnaCih5loDYK33E2PZX7gDO+xa/OjJ2tuYe
         VvwFF67QzfAliaT3r96fbDKFwDIO/+2mZ7B5gA85ze4JJk4rVeHL2NRcjQ2RGfJWr3IG
         hoEJYtjdJSr+X1MR2cv/OR/93Qco9pK+4U/rCYBHSWTkCtfEpociHWGiqm2WYgbOdW8v
         iGWgXwDl3+eDs7MdD3eXTm7oXM1HlltZulPWkjllHtYLT3djS3HNaGvW45SLZ8/Gm34/
         LTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861512; x=1797466312;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
        b=RDf7/n98/tgVumtjopnWd15egbqo4ppIF/PEv9nfXi5x3S5v5K2ugnH3wjHSO6XZIr
         6H0LYTs5c9svM2kuOGngJ5mqzrJ7hYGuDp/A9Px09Z/zLy27/eUCLOmASpbg9035mnCC
         2UhvR/ZiaRhfp/6555ymtoFGiWAhyHiQMRB0Xr2sQcTa99ZHEf3gRV79FpqVnXQh7kL/
         v1Paq+ZTXljmsJqzVDp7B6zc0mPn7bkpeia1Yd4w0xRIgh2Z9qWFd5mqjfbkJVi0WwaC
         Spd2EHju8JliyXWmnUPol0druzJQfzfu8p2yiOEVyrmWnhDTvTMXJIwSboHS/FJ0gAgR
         beJw==
X-Forwarded-Encrypted: i=1; AL+hErHOY0gQwQL+uBTqJxrJWsX2GyPLmfd8A6Mzp2wGe2fK4ibkb00BuBC9mKhvxRXC/mMErlflu6rT6nDSPG8OzXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z83rof9jLDag4W/OAjZEw2fOkSdLuPdHToipiIwtG/EfyFiD6WU
	toVMavvZkYtGJYZmNAt5/AN60M8gU4XZE315KFx5vOLKjQHokflOoAcb9w8QXHG1pupFeanSiPU
	CgllQlnGEt26hYEaEZoXVBrcJYOdpp94WTDbcqigUI7M=
X-Gm-Gg: AZFdTZcQRLuhrwtGgWlYLfDZQWxWKc8SFKk0wbeZUsofgBCmxineKpgcRdOW5bXGods
	ggJY+ytxnf8VvdhaxovOM8D4Ra1GSk02usU+gCSjiajyVQ6K9FzdlhdhdIQw/rcbjUZHfBXmwHX
	sXmjTyAydHmoe9qfU7N3X9DZ0Cf0pef4Lo27Xrz/w5ZI1KoGuNhQBrOoIllPlnHUw8If5vo1CIJ
	dbxgKqHdhlCraoWAU4oJAIIA5qiFebP1I5XlBlmmZcbnNKEwNvwZlI0uz60vd8DlbAbQMUTyKoo
	WQ9QGWCwmj/Av8YS8dKU8oSgz6O+uz/DawmEWvrgex3H3YZ9vUeocVYGSoJQHW2ZY8fIVHIG9dV
	2FSTKJSvRn3V2b3q0CH1ibjpODxluoRUJ7hKDTAjb0bKesCBYjqAv/jm60e3TiDf6/RmZTsVM5D
	d1mbwdimdOp1a7jmhzJD3ijrxcpCexDx3qYZXSkTeXp5DWyHHFWnrzA1KC/cs9c51llMRyb8adT
	q61LTNJ2AFK
X-Received: by 2002:a05:6808:14c5:b0:50d:26fc:e6d3 with SMTP id
 5614622812f47-57fab0e2a18mr884295b6e.43.1796861512496; Wed, 09 Dec 2026
 16:11:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 18:11:51 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 16:11:09 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 16:05:51 -0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 16:05:29 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <axiZTO_TLTLVof_x@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile> <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile> <axdAAx_O3td6Syw6@chamomile> <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
 <axiXHpAK8oAX9PTA@chamomile> <axiZTO_TLTLVof_x@chamomile>
Date: Wed, 9 Dec 2026 18:11:51 -0600
X-Gm-Features: Aa3M54rN1J0rKk-zkaQ-z1l9vAzbmyeeY4y5CK26y0PkMZutDI-NhNVGmI8XpzY
Message-ID: <CAN2NGG4zJG7t6VCUZM1UTYP_PFgbGQHoSOxrW8uJ-hoddRQERA@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com, yuichi@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

> Plain IPv6 -> Fragment -> UDP. In old code, the transport header
> equals the UDP header: Match. In new code, the transport_header equals
> the network_header: No match, but it now behaves like the
> Plain IPv6 -> UDP case.

That holds with RX GRO off, where unfragmented misses on both kernels.
With RX GRO on (guest default), though, unfragmented matches on both
kernels, while reassembled still matches on unpatched net and misses
with your Dec 7 v2. (Tested with ordinary UDP sockets; an equivalent
flower rule classified correctly in every case.)

> How popular is the combination of act_ct + ematch? I'm surveying LLMs,
> they claim this is rare.

To be honest, an LLM was what originally suggested fixing this case.
Checking again, I didn't see anyone using it in the public code and
configs I looked at, so it may well be rare. Sorry about that.

> I assume this is again an ematch coming after br_netfilter.

Yes: br_netfilter/IPv6 conntrack did the reassembly, with only basic
ematch at bridge egress. With dstopt, as you described, unfragmented
missed on both kernels while reassembled matched on unpatched net (and
missed with your v2).

Thanks,
Ryosuke
