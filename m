Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798517788;
	b=nw0DQ9Z3Y/uN1CgYsmrcmoC6PCc+ADqgugoP7tLd/XCxTVDXOUf8niy0lznD11CDQs/m
	 8Tkj8H+I0nsuFrstu2x38QI/IW3WuiN4ogHdCORQphcMgyoVPatPUlG759URc5KnyCSPP
	 XwprW3K6CPnj/1jy1cLRM2hExEPn4IRLG6yxDtJ3KVhumPpGzZc/aRDKbzF+cTL5BBgdg
	 c2VJ1VlD3p4P8VeCJQcOia+B72SdPgUwL9u4KklpRaRv07ZrYVUO1Ykrq9We8sIb1Affg
	 rYn5gw6N68VrErL+MrUyHsXzNx5N4JgtfRA/zqvkc9vPh7kuRMau8w5eLywr5GCKxYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
	b=yfgOprDSsJJQgCHOVXbydiEbEhThtHNnoTlHjfN0VqSTVs528sk5b+yBlJRp0uQqRKXZ
	 JytpcgAEEJNfHbpcWVS0oMjQmIN/rPYU2GYCUt7Rq+TM3K7Wddyzx4yMZdq+0RrnKOyN1
	 qXf2y5vuI4I7ByNea50nPq2Qeld5jWuKWQgbz/BcyQiHdBn0TRzHp2u6PZgg008LtsGIF
	 k3MjSvgQxRahmVw6zLZqqJVJfEUNobs8d5/Z2zMrwdhScl32ijMIS8obMn6b9KlXBTh+J
	 ju4BX/kE6R4bqT6yvHbbZDtX7h/ONO2o/bJfCvgjVjQ9xCvikW5oa+3Xht1zgiPDEVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd0BmITk;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2798606A682
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 04:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2798606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd0BmITk
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so1258687a12.0
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 20:16:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798517786; cv=none;
        d=google.com; s=arc-20260327;
        b=BQkILRd1kwjeHnGNoLDLmrR/E4a/+m6cvC7uJJj6qrtA73KNbtDW+OcijGMxAxxaF1
         iP0Q8G95HzM5C0ejou0dTVN7tJWy1ueQeWm23nNNy19DEtWs1rD/rQVRm7H6Ht2Xyeg4
         x9mjdThhlVQU3ETTduv5YEOXpP3LXexo3K6teqnpVqFGCsmQk7FtozBi1+wcMFqlaWPb
         cqMOsWckWliS79G1LKEWCmvycQqpdqdC3tr6C3Vpr9M0qbIqJK/UvBzDf8hHDLDjWApj
         5WDUWGZV5vKmYfoMvoRSvrurgM7xNxFj+X9lRycopnBr/fJLzANKLRFsv/GWUaaTI3uW
         Ph2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        fh=DveFswXYCse16sKHg5O71WgDzodr9jKJKUEcptChyN4=;
        b=dJugvzIQPCxboDK1oQTDLd3a/De3gDcLhlB/wo3F9qVO5NU4R5WlsJpEBiQ05Wet7o
         y92ctFXdh/SG0zlkNnWz7K5ghq9MVGSW+y23bo+beHCTTmg/XpvUwvcWecmXXtZJGQAO
         Hm/1xSuKvrIo0K7IVXoRVtYRTZL/VPQApZXNXbmq3bvPvX4xUPrRx0ziS/+18l6zQA2Z
         +jbMSnJfymEPHHHT5TKHOGSYgngf9l7v+rX+UqZ98Ci6VNsVclOYivaq9PFh2rGKojAz
         gN4pxjlnzE3siYrFRmsYAC+xtq8kXFOuj5kKKIiVnmXEAhHfkwSeBGODmi9irTQBAGzo
         m6BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517786; x=1799122586; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        b=Cd0BmITk5RKZNyams2cRPjMcKNXBPZhZu+dJ5GkF7Oa5sbIKd5rBiViE+E4AHcVb4r
         yYnjj4lsWD2W/FmFsfey4nW6hLTRhm/sw+TLpcUCf129SOlsxG+c7wxxUQ7/Xemn37ML
         XPP9I+9zvLmQo9KOpPJw6uz8h9OK6koGCwvMh1P2olTtJCSvIVziMdc1Rqc+/v4jkPeh
         cYYNYil6ko8KwZf/b6udPha8TEU8jSVMf+XGLEqt+NDUA0pmykY45Q1KYsXZXi/GTYAV
         uAr4eidD2b+009qovQcRjvXJA8C/G7aSYeWbVAoLvGERODRZ0OVPYFcc4eGdecEpiZXb
         sbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517786; x=1799122586;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        b=GRp4z8Ik6Zq8IdEZ57XFp9UZV7+qK9cWv/iz3YFwfDJyH06351je0wr4ZqKhYDSoUk
         ys5hKiK/lou8TplhZ+xFXnT5gK/leqcZ8Sr0EjWOFGFLSbK6cBgduSi/WjHUNFrT6li1
         2p0ijHh1xgVrihW0aa0BIoFbTlkL4X7ozMttBNL/IQbFhFyxb5cT2YGNUCRz5OiO6VuL
         rwDW96kPX/Rm7GqfRp3MJYD3q/IXvGRju44jT66JcOEy9nEzp/oNuFo3PLVtYhWVK3Qg
         Seea52BnNEnN4ZUAdcQ1M2u+mgxbbiIOa4TdXFv5oL+ofMkLCo5mGQN7d4vNdH+pfT0G
         KdsQ==
X-Forwarded-Encrypted: i=1; AL+hErFJOTt/J4Nv2QH8bp2iajCaRz3jjm6qQH6bdYDySSR/xbRCbyVdW4QlSLw45+ovjO0Sy38qeMWS92mWgI6w1UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZCZQ5g/wDonZ3K4/txUzJjxFAw2iOQa3UCEV4kLYK60BiIPUh
	J0EH5T7CwqJo9YhAXgGT0DaL0mUPKLWd4BR9M84/1NzRUNTHbCYcrNrb7T0MQOdL4IYXFSovZW/
	aTeF/vf4hBRIrNcOPedEHYYerTcKfHlo=
X-Gm-Gg: AZFdTZf7K/ZhxXzuUxJt63CDxeaeJuFpt+AkN43tRn1LQW/tGfY6r2weje7wXZlkkgF
	Vqsh50d69gm/BR9F6NdE1R7DyEPXSMmCExRzWJ9Xdwp4gakWfUmRQtCUiItxqkGVEWMPKT14fKa
	ywEPRsIDawnPlxcESwTQjX9cz7hFp8NqzCPZerfR6R+MmLuO3vlFjzVSinFBngXYvGge4zIZHRL
	nEmajagoSnx4uXXHvwzEXGsvkvZ5Psh9sSjk/6SCMloLkRp6l1jpAImcLjPdurrJQdLohohBhu0
	hv6UZvxQxnZQGW48em8VS06Goo3uCUS3GK/F+YjF8l4zhnXzXHrSwjbDIxplf9JBCwJSUa1jjzz
	szG76cppV5DB/KkR1AuSfA8Q7MBnf3cc79GOe53F4QTztE65LuQfebDC14jc=
X-Received: by 2002:a05:6402:1f06:b0:6d6:bf01:e293 with SMTP id
 4fb4d7f45d1cf-6d6bf01e600mr6085366a12.37.1798517785806; Mon, 28 Dec 2026
 20:16:25 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
 <willemb.3230431235903@google.com> <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
 <willemb.2ff2257b5b6f8@google.com>
In-Reply-To: <willemb.2ff2257b5b6f8@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Mon, 28 Dec 2026 23:16:14 -0500
X-Gm-Features: Aa3M54pF0x0i1VWDujSRkRTvn52u45UQsFPHK5wSYHoF76f6HlfDWM_GpGpPOHo
Message-ID: <CACQ4Acg=Hc51VHeqMJtY49mVMVs8HKKU6QzohjBduMuJJfW2QQ@mail.gmail.com>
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
> > Willem de Bruijn wrote:
> > >
> > > Juan Agustin Niccolini wrote:
> > > > A packet can carry a route of the other IP family, because code that sets
> > > > the packet's type does not drop the route it already has.
> > > >
> > > > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > > > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > > > and ovpn.
> > > >
> > > > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > > > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > > > user namespace. There are both reads and writes.
> > > >
> > > > Fix this by dropping a route whose family does not match the packet's
> > > > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > > > and wherever the type changes on a path that can send the packet without
> > > > going through there.
> > > >
> > > > Link: https://github.com/agusnicco/very-confused [1]
> > > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > >
> > > This combines a lot of code in a single fix.
> > >
> > > Can it be split up, a patch per root cause.
> > >
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> > >
> > > > @@ -6299,6 +6300,9 @@ another_round:
> > > >
> > > >       __this_cpu_inc(softnet_data.processed);
> > > >
> > > > +     /* A device may have changed the type of a packet that has a route */
> > > > +     skb_dst_drop_wrong_family(skb);
> > > > +
> > > >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> > > >               int ret2;
> > > >
> > >
> > > This patch introduces checks in the hot path. It is preferable to detect
> > > and address issues at the root. I think the patch includes a few of those
> > > already, such as in OVS.
> >
> > I don't think the same mistake in 14 different subsystems has 14
> > different root causes. The root cause fits in one sentence, it is in
> > the commit message. It looks like one flaw with no clean fix to me.
>
> There are a discrete number of causes of a previously correct
> skb_dst becoming stale
>
> - tunnel devices that decap but fail to drop the cached route
> - TC actions that rewrite
> - BPF programs that do the same
>

I think that works. I will go with something like this on v2. I am
thinking of a 3-5 patch series covering everything.

> These should drop the cached dst. The skb->protocol no longer
> matching is a strong hint.
>
> The exact number and locations of these possible spots is indeed
> hard to establish.
>
> But we try very hard to avoid adding tests in the main hot path
> like __netif_receive_skb_core, adding cost to every packet, for
> such extremely rare edge cases.
>
> One option may be to keep such a test, but on if CONFIG_DEBUG_NET.
> For instance in a DEBUG_NET_WARN_ON_ONCE.
>
> Or instead where these structs are being cast, e.g.,
>
>     #ifdef CONFIG_DEBUG_NET
>     #define dst_rtable(_ptr) ({                        \
>         const struct dst_entry *__d = (_ptr);                \
>         DEBUG_NET_WARN_ON_ONCE(!IS_ERR_OR_NULL(__d) &&            \
>                        __d->ops->family != AF_INET);        \
>         container_of_const(_ptr, struct rtable, dst);            \
>     })
>     #else
>     #define dst_rtable(_ptr) container_of_const(_ptr, struct rtable, dst)
>     #endif

I had not thought of that. syzbot may be good at hitting these edge
cases and flagging them.

>
> > Also, is the code diff really that big? It adds a new function and
> > puts it in a bunch of places. It does touch a hot path but it is only
> > 4 extra instructions on the common case, and I tested L1 or L2 cache
> > hit rate to be 99.9%. It is not the most elegant, that's for sure.
>
> It's less the size than the precedence of adding a branch to the hot
> path for a rare edge case. That is death by a thousand cuts. We've been
> here before and usually can find a way to avoid it.
>

That makes sense. I can see how adding small checks can add up.

> > A serious option I have been thinking of is to add some quick and
> > dirty padding to rtable so it is the same size of rt6_info. This would
> > reduce the impact of most of these into a crash at most. I have been
> > finding these type confusions all around.
>
> Interesting. Yes everything I wrote above is only _detection_.
>
> > > Additionally, the current checks only detect type confusion when the L3
> > > protocol switches between IPv4 and IPv6, which is a subset of the class
> > > of bugs of stale routes.
> >
> > True
> >
> > Let me know your thoughts.
>
>

Thanks a lot for the feedback
