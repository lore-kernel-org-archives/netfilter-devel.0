Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798402370;
	b=q/bSAIRXgr5IdN1ytTy6ZvrYbUeyZgaskHH8dQ97eJ8U7WP2HVs60MLMzjXDjFwyeffm
	 xeJQTzI0Npi1FSvYy4jJoJ/0lUTr9ZHm4ufhwjbk5a0Pqbtye8UDA8Rj5PzMwxfHQfg5b
	 6S/v6U33Rvr38UIvrQcjPB5SMG2mh6xsxgI09vtbnzgq2NZvJdwB+DMr/SmzBs4uFUoFr
	 8Ii5W6C/5hLYVJFQuLMFJD4NSayxa4CmaDEw3c0QQNPktt8tuQONm6Sg6Y3X2nYymntVH
	 OQlUpDlMNd1p6ZXZP2ZBG6m7cHJcD/B5vPODoCR7CRbevPZb3dQmwvyx+I/YwJoSFeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
	b=acsDH/SJapdzKTA9FnSblNO1hBmfDVksFAYDe73LMHr5ktZy/2odYMk16z2Ezu+DeNHC
	 AodcXI1IDFYG7XQqU88BfNFRAx4xck7+i/hmGcAdfESw6qs1YKqGGaSxZjuzCiObqbQeA
	 OMBHG9MiIEGxqxTaJ/FwnWVvQE8kCSoq/bg7SBQ/itBBEUZxSlr3rt/ctr/bV2REdx7+i
	 AmMGUnIJ5SvYuu/6Ra13UKckP31wKG2xmKjHmdGe24+aAX3bWhjJrRzVNVhbqkeRrLDyo
	 l9TAdIf/pL9k1pcBlJWPhQ8CM9fF9qq95TDpx2A3z4MFsfu9gQ9F+BbD2FQTEv6RDzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jCMiSn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64435606A320
	for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 20:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64435606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jCMiSn
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so1436705a12.0
        for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 12:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798402368; cv=none;
        d=google.com; s=arc-20260327;
        b=o+S/BI5a5PfOiHUAg8Stsap9p5W16mlR6zuoWm9I9O0VZx5+6mh7mBnVTtxxtikKA3
         Ht9KzFy16yEV1l/ifrP/7qwX3Uiue72TDg/ClCTowMGjc4dxHwOvy+bqFtiMhmat8zJ1
         hvvAaWouVIloGcy9Dj8k+XTzwBjBETGONu3R79G5PI+T8f2WMj9Xp9F0yupepe9wiHCm
         GfF6G7YyWN4FBLEfOHocPjhwlqdGtMWd6h4DiYoEEf62KWrpD4RrFWpMB/gAFCAxOm7g
         8q0EEVdjOdTsTZBkGCMZkE+/FOwJIAKYywZAos0exKxC/p2KBn1SKRgL4NfSYGzXFx10
         VTyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        fh=GAqUsmOClnBNTaZNLIquOpdH65deEC26SsXqyOu9Dgs=;
        b=T+aQXNHVc/qbrvE+uy0lQc3R/LG6yO3HJxXYjSm5AfDjyMeQdrTdr2sj96DBAZSxEz
         LtxE/sMu6w55vVh5KwCTJKogv1THR6Rdw+plu/Pdzz/n7zx5AvkvdxEE9APO9QXGsKl4
         onKtSjOYRLSe6B3GYobBoXK3uhGYOc1Yqq+8UBbHX0tbgY6Nc3enPhLDQYu2MrYIPoyY
         oQ1HXsgCQgur67WEhvdv7b0dH7+0fTIt9GHaQCIo9zWE3NK+ogs+s5wczjjLt4OmOEWS
         5huJWI8h03zUMr9mbu6vIzN5AwAhbgcoS/EiS12lXs7zVMhRJllgQhIVRbLAmBBIpwFO
         5e0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402368; x=1799007168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=q3jCMiSnredX+w1x1VXroO0BtnUIL05robUwu8gsFUZc1jiUx3ceGPWvPCA3A8vpqW
         tubDfDVI0Ys4kIy1p3IUdgKnImok5HWV15+1S1WHGFLmjVKMDkasw9vjt+yGiBzAfpx0
         MnPanhs3oedAC48tIZrPClJYOLQzrcHIXNGVC9oGL90zqIdEdHJ0e2fUUEj1YZWEj2c8
         oT6RoS+IsltCGFkiPebmrNjHiQgGXZmygMkFgeGQunlpxYOOxBr0DZi/FZ1PROnRT9Mq
         RG35kYjp27d2ykcW7pR+G0tp8Kjwwbp81zfITsdYxY5ARR+9vpqqJyMXUYt4ATLptfyu
         t/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402368; x=1799007168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=rz4Zg1NuS8mKcxrtjpx28zvLyD6BUC19EjiwHP6L/JCcNmtlML2NapgN+Nrgzcn1/s
         JnbXsFK6XE0VW1c7icNNudEsTbKBpSndElzEN7Nzn6WMIzSFNTxEmiW2g5DAPZDWkTxk
         +oaEWKsWvHufj4NeJk/OwgzDTpj4ioDPWkzN5CdXvUOlOMaEw3dQHPUYi4HeiwJOzHVm
         cCVsH7LcvUkU1aG/mRdJPBaxOsVEgJEl4bFqf4HL7YNGHaJbahIeXumRBwUoduKe0T+5
         cXulyS4tIRvWYanSX+0e6/CTNACc+H2EpMoUZUBbB+KnbvSJku4p8/PvnpsVdu37LlTN
         QI7g==
X-Forwarded-Encrypted: i=1; AL+hErGySK4fN+DyuTZWXYekXTZ2rJ3EBjn3qghTAytqT4Qh1NKVfmWDJTe7Gj98PnAsuA+Nfx8PXQTQGJRMKgzye9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCqTVcJp+O6sDqlWIdMDr06IrUYGza0+F05iDP24NJ25LsD6l9
	Aa2FM8ixuV5utedOnVuVHsOBQ122/uu61XaexAvIo6+SDuFer2BF33LJ9EdkawyRU3fLBEh0YzR
	1gyP9ZPmSiL9OMnNthAUobkPhlOGT3UQ=
X-Gm-Gg: AZFdTZe+GJi5uEyMl/rpwWtLjB9EgrKx8Nwkn7DGy020P0cKo/ZgYzuPFOK4LZJVhG9
	IkaYzPHKgMeRxXsmOkpiZTen/OjySzTt5T9Dss2LIY/S0uFvjRWpV662+02K6EDEvU0YFi/zq2U
	svUkvb7aTp0/lEQXgedDV4NSZtWzYWAxbO6UYMycWQoJjGS1GQ/2YUOfOP8LR/3WZjxdga5fdJ4
	l0mWMLBzRRx3kEpma4kQOhUgZ+EoUy1lswQDIT9sS4bGxAA7CZZnv4sGyLSrlwIllyEeP3ix75k
	PRkxng7EFrmaZoS627sgibtr6zIGvvpKQrj71UbB/JFEmrzjv98APL+tHf/TE41aCPwIKL+khzD
	xqy/NVc1KX4OhsFR43Z6KUQLzN7BRasulMlJAOahQQmz2HwQ3Hbn5WKtw2Hk=
X-Received: by 2002:a05:6402:3646:b0:6bc:ab23:9871 with SMTP id
 4fb4d7f45d1cf-6d2ff9c74bcmr8795877a12.21.1798402367354; Sun, 27 Dec 2026
 12:12:47 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com> <willemb.3230431235903@google.com>
In-Reply-To: <willemb.3230431235903@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Sun, 27 Dec 2026 15:12:36 -0500
X-Gm-Features: Aa3M54pMzTXijYWHHbTV8IS6j4mbg3npIIoHju7mOsq-uxyZXer-Wy73HmIeYBs
Message-ID: <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
To: Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>
Content-Type: text/plain; charset="UTF-8"

Willem de Bruijn wrote:
>
> Juan Agustin Niccolini wrote:
> > A packet can carry a route of the other IP family, because code that sets
> > the packet's type does not drop the route it already has.
> >
> > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > and ovpn.
> >
> > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > user namespace. There are both reads and writes.
> >
> > Fix this by dropping a route whose family does not match the packet's
> > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > and wherever the type changes on a path that can send the packet without
> > going through there.
> >
> > Link: https://github.com/agusnicco/very-confused [1]
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>
> This combines a lot of code in a single fix.
>
> Can it be split up, a patch per root cause.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
>
> > @@ -6299,6 +6300,9 @@ another_round:
> >
> >       __this_cpu_inc(softnet_data.processed);
> >
> > +     /* A device may have changed the type of a packet that has a route */
> > +     skb_dst_drop_wrong_family(skb);
> > +
> >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> >               int ret2;
> >
>
> This patch introduces checks in the hot path. It is preferable to detect
> and address issues at the root. I think the patch includes a few of those
> already, such as in OVS.

I don't think the same mistake in 14 different subsystems has 14
different root causes. The root cause fits in one sentence, it is in
the commit message. It looks like one flaw with no clean fix to me.

Also, is the code diff really that big? It adds a new function and
puts it in a bunch of places. It does touch a hot path but it is only
4 extra instructions on the common case, and I tested L1 or L2 cache
hit rate to be 99.9%. It is not the most elegant, that's for sure.

A serious option I have been thinking of is to add some quick and
dirty padding to rtable so it is the same size of rt6_info. This would
reduce the impact of most of these into a crash at most. I have been
finding these type confusions all around.

> Additionally, the current checks only detect type confusion when the L3
> protocol switches between IPv4 and IPv6, which is a subset of the class
> of bugs of stale routes.

True

Let me know your thoughts.
