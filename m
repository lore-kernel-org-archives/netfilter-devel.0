Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672029;
	b=Mt5S7pFvsS1RcGpjKGsY2CI7lh5H11S7alINKy5T50YGg4eEEWjrcoFDfGfj1Ku/bmMK
	 OVX1XYVLgW5L5tUlYSx8ayC0KEoTGQrSaqAE2M/TZJulMapylh318cK7vPTJ4wheAGpV0
	 gq4E4xLSaew2Ywll3o7MfyjyJ7GY0aEWE0BHOHQqQyrv7tMvt5tlT1cc/VWIGFez2oMcK
	 LKzNamseIPyp0VzkCttaoRxxJ/9vq3Iiztc6BnEPdk8ph9Vli6MthXq+gM14DIbQmCtXk
	 Ap+BZQMezd/fIvaJCsR6h8l8kgq34srFSfkCjP1i0WEwrFZtH9G6hXU+wGPnA8B6Tew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
	b=3NtZhu6KfLsNsaEzQdsToVPdRrWfFSzGqZ1C+fgG1gdRhynJydMnN+gZf1o3Sw7HcnOv
	 ZI/gAoydXwGwEINH3Kqi0zQvNobfvTkFVXhaqfF0OjUgf5p/hyJSYj2plnLbK1PX+tRP2
	 3guGAiwyzsRB82tydY2gFWDFQHHsi7UWU4TgmhlhzJQn5p4aFN69M8XMo4Rlk+6yf+oEf
	 g6Kbq8hh9UDyUfQ2w2jeoGSP6OX++fJNMLCKvfjga6hszityCgewlBd8hYUbAP6PYyXi3
	 hALuFOovr1OnbOdKKVCv2YTz1dqMbeNJC/C/unfQQcWBSPmcdCK9rJsZNuhYrMyVk3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EJr72IvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CF4606A31D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 19:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EJr72IvF
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57309bd40b1so1657510b6e.3
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 11:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672028; cv=none;
        d=google.com; s=arc-20260327;
        b=Wk6QKj9q+nQl2trmoVf9mF98atpUHnIrlHxw3n5w1UO03ATj1r0fWKo3G1z30OGCz5
         Qvrw550u3pdifIR0K08WW7omoZpGyXUwNeeA+YIxKteWuxwNoyi2p24sZiL5AbLfNcj9
         3U/z5TiINUeUN0bikfEDf69zTPUXTGvyazFgnT5wHRNuW1GFWGCZPYicT2mOHTsx5A8p
         oRGsr2q5VEw/BgC92Ml3W4Xtpd1bviyhaEUSV9PA0SVNoc+YjQDZWxsPlFqznn2Iv7oq
         8v1d9z9hSY1ETY8IvXWk/LHRdlGyGaPHyH5mlAZMZf5iX6WHYV0Jm/gWAhhIIP4UyOvJ
         6Baw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
        fh=dJa48G2FhYWD9dJ6yA+nJsAXqHCpX6wZEdreVQhuS00=;
        b=Xu+KIQUPhlixFyUTRtnPVkwr7CNWIJSnvmNEZ/PwsB9ygU54fw4lPU0FP4f2Wfo5Jj
         sXL9uQNCTEiUjX9inFmnUbbgX6MPCmxRxzvu0KG+FitfUNTMpoYcgNTqtyLyVTZWKU9J
         LateE7UFZ4LOw6NG5vfKh7aPGWjSpV4OWrLIbsllCj6jIEe2ZXOT2ZRpISFGclfH/B0G
         dxCyGmHf9WIzkjII2clAS0pQuyArt4AAE59LzGLuin5uE3KFe94o0XPdFYzNvQxDKSHB
         zeIMIZ+N+l0jKPfzEZeW6fTuyZJQkHuiQX8GxB9Aovt9aGgDmY2N7+OLIMO0NDMYrek0
         Y0xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796672028; x=1797276828; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
        b=EJr72IvF0/QGYibjy7CT5lW2iUVW33CX9V6jBzZ3H0JOT7CEws8bflnwn0fW953hcz
         36c+0Gt3Q8X2rQAk8VpLi7wihDKvWGOxMMA5ZVzOUOuZCBoeHq6l9bUmYBZLQJCArCKk
         TeSUC2n1JawlU7vKiQNvCeMl50LIzQsXjsOfHRvFdpcBdBvCf6pmEPBNIdUjfKb2RR4X
         bBWgTuWRZfleAVlTMEN7SdHSGYrvHLNAB4X6qwd3tqfgG5h+1kdR68of/tXL00wjnQSC
         4YNiXTwnOv8ZHq33dGrlFrg1kwWqTKw/dzRSORNPIlr35qwp315KrD+N8b36R7k8MXZJ
         P44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672028; x=1797276828;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
        b=JQBb88ibhOqwzADzdZjL35IsQrMAD6u4Pa1jEdRx48aGdk8EqxGS2rpk846zZJwMx2
         zG370pCxoRK3yiMFkp20zGU43jydElD2CN5qpr+z21E8+pyLoJa+fSkQ1jqBMQunmZD1
         kBxxj2dnqSx+0xlrGJ0p5ZpGFYnzIfzLTrPmvKJjmBCyXsrGcM/7YTqud43wD3lyUrOF
         Neo9UN0RPEEipF9tsAYynRTalZ8fGW8mIKNpVsnvJXjb/r75IuLW6xYq9kPfBeVq9vmM
         1Cl1V4Enm2Lcn6lrjF6J2+S41xOlzlImKGE8bmsLokvcLtBtFkmjRI/87dTwA65NPzSZ
         Hv5A==
X-Forwarded-Encrypted: i=1; AL+hErHAtyH7qzxMl4xVQLkM9I+wA3RUbh/vAW+Y/sbZQLRBVMo2XXN9GYWIf+/AMgrAQw6WJg/cCdVYDnkLWtjkQRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JSTVHCo9kU8sXVG/UUOqJ2R7UJ+nVck4A/kzsREQVqASAMxDb
	uClr7Z5CbukcwTnlRcj/V4Z7iiEPZzxAh8ONWaHtXW3P3XBPdx5hlcSeoyo04HEQO/X+I9UAp9J
	LtsC9xvvk0EtzLDc1V2I6E1lUvwojgYkMMKuQYTMSpdc=
X-Gm-Gg: AZFdTZc7ILNEwVtpjsdfgLaF4ivfqYzPH/cttCQVSwR/kdULOoeOD/RbZJCTOqTPsxA
	eqg8vGt87TVqR000fN971Gtl0W91APyKTdvV27trWT+5839rAcHaf94ixz+NBIEsnVnIlVxmxRb
	jw+jZpLwcLzFZUeO6/jxFOwnxZnuzdRqyBKy4Q9yGU+L4jeqgR7LkuDsXjw5fvzsLSjCnNUn6rM
	ybAPDXeRNu3VoNPeaYTGELgrtWdW5bDEJrYv8d9+Itv6qpsw1j3yD9kSQORTzaElefa3U8qOaMx
	iulKY08gXg5DoJ7CJ6b89PeXxs4W2QUQwDqA8y2GzRWC9tff2NmRI9PgLyaCk5saiR/z/4e8DMf
	BlFvuUYSvAoLP5W1p2fmj3BcIcEvGbHdEEROvKhV/gxzD3oW4xU8vz0jip96XAvSBoWI0S1Imkh
	Be+ZvWTTQBw0N5iOxSDFIqgbfZRJiPoAoVoMG3PqnXtLjkK62W+7Ob
X-Received: by 2002:a05:6808:1811:b0:567:c9d6:b2b2 with SMTP id
 5614622812f47-57f20806496mr9520324b6e.47.1796672028384; Mon, 07 Dec 2026
 11:33:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 13:33:47 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 13:33:42 -0600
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
 Mon, 7 Dec 2026 13:33:28 -0600
From: ryosuke@ikotaslabs.com
In-Reply-To: <axacyZjVlwiXcSE1@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com> <axacyZjVlwiXcSE1@chamomile>
Date: Mon, 7 Dec 2026 13:33:47 -0600
X-Gm-Features: Aa3M54oemB05c46U3dzBH_0iegSO-ebSKmKpoAZYW4J_iO6E3CBxkaGWa8RHeRA
Message-ID: <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: fw@strlen.de, Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

On Mon, 7 Dec 2026 12:47:21 +0100, Pablo Neira Ayuso wrote:
> Would it be possible to stop mingling with the transport offset?
>
> ie. just adjust if it is set, to remove the frag_hdr.

Not touching skb->transport_header would definitely be cleaner, so I
tried two local variants along those lines, but both ran into issues.

> if (skb_transport_header_was_set(skb))
>         skb->transport_header += sizeof(struct frag_hdr);

Always adding sizeof(struct frag_hdr) when skb_transport_header_was_set()
is true left transport_header at 48 instead of 40 for IPv6 -> Fragment ->
UDP on OVS, since memmove() only shifts bytes before the Fragment header.
OVS re-parses the packet so delivery still works, but the offset is off.

    if (!skb_transport_header_was_set(skb) ||
        skb_transport_header(skb) < (u8 *)(ipv6_hdr(skb) + 1))
            skb_reset_transport_header(skb);
    else if (skb_transport_header(skb) <= (u8 *)fhdr)
            skb->transport_header += sizeof(*fhdr);

Limiting the shift to when transport_header is at or before the Fragment
header, with a reset fallback, fixed that OVS case, but caused port-match
misses on egress tc (act_ct) for IPv6 -> Destination Options -> Fragment
-> UDP, where transport_header stayed on Destination Options instead of
UDP. I also saw port-match misses on a Linux bridge when Destination
Options or Hop-by-Hop preceded Fragment.

For the same IPv6 -> Destination Options -> Fragment -> UDP packet,
native IPv6 input needs transport_header to stay on Destination Options
after reassembly, whereas egress tc (act_ct) expects it on UDP.

Would it make sense to keep the caller distinction from v3 and
simplify the offset handling, or do you have another approach in mind?

In the v4 changelog, I'll also credit Artemii Mashanov for reporting the
v2 Destination Options regression, as his name was missing in v3.

Niko, thanks for testing v3. Since v4 will have code changes, I'll drop
your Tested-by for now, and I'd be glad to add it back if you get a
chance to test v4.

Thanks,
Ryosuke
