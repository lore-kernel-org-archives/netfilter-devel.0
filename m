Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413109;
	b=Syf1uCevSbXdTMyjFMf/s+drR8vUAW+1/71/BchbomoiyWsTLbLnM6SvdkdApC6idfDi
	 4crlzFf1kOcRlJrWewnGJgQ0925FOs+ZlafUmNHfEmIC3rpp8igCJbxRyZYSnzRHDNn4O
	 qA5o6otrDPF+iTK0d4NiD6gHM2FLZl5qrJsthP3bt10lbRdRIhiUY1HnYMFhjmIc4s0Xw
	 O3FNdk0/1X+IC5fOcv0TH51x65Jr8C9AhOSo8tghUL8tWBmXptj+DxFbnG9pTZTg4oAi0
	 qpNXwxrn6of7MrRrnSCNtWrWEaFnlvSNtq3s8bgV5FKyWJHTNfl1bDjHN3A3eJa1Y6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MsTnJiTboBmFOHFH735dFnBMfAeoDagS1FBBFoEtheg=;
	b=gMvQWpbxaJlAZxtlVNx9nlUl041+XFXf7Ekgit6ymLh02VhhNBNPVJedGQrWrqmA5YF0
	 dmdCM/uYy9SizqiVLviK2EkvdEfCGHYGDCRIX8QF5SCymMRyOYs41N6EUJ/W08mPggqdm
	 PklQLQA7lSF09SdrBmP74UannNpbWMOk5pzyxQ9b3d02xmRDBYLFYgZfZgRb0FkjKh9WM
	 eoAf82rGiBlfCwDVyQY+uBD7kC69HgI0ITxBTd5mIKkEsHNPDA9scjjZ1hkuryT/XyKXI
	 tDTA6sDs+d/qauvSS8jDoU7dQsIljFM9MzErRo1z4opmno3uF45E+Mo3YCunq7r2DcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E00l7LdG;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72F3606A32C
	for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 23:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E00l7LdG
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953314b4437so966209185a.3
        for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 15:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798413108; x=1799017908; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsTnJiTboBmFOHFH735dFnBMfAeoDagS1FBBFoEtheg=;
        b=E00l7LdGKhf+kvegKoxyfwyo+46dFU7Notrhfo4AWsHCn0qQs1Gl+Vc3GIvscgct+e
         cABwWSGpbik6oY7Spv1M5Jr3dUFH5j0ItyL/ok8bUCZNS2EshJslRSEw2tcORIOzf8uB
         r4ijx5b+PDnQ+dWo1lf9nMAjkGouD6LEd3pZLiBNoUXMma/Um+GzQ/UmSNoYFaZTkco/
         y8ufyYgCKQUHqv+TwgdzuWOl9rqfLJ3UfL64n2wVimxQ6hd+QXRiBYylWIrMYqrSKbeA
         12EnSGcxIOkuttjCUmv41FcrW9+EC+EDJxqZhzYNrVlOnt5rSg4LHnk8YGVRdFwxCDIL
         Gbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413108; x=1799017908;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsTnJiTboBmFOHFH735dFnBMfAeoDagS1FBBFoEtheg=;
        b=2LOEERr6knbzrTDndONYL/QQ609h6Gk/UR7KFUV5mpRZUlxktgNITGHRzasoz9PDRp
         ZW5iqlk/8d29uMdF6NXHrIJx2XsYBc/yO+5H++ti8zohXW1NSonj2OjmLl8Llmll32pM
         MADXzi3usu+NyUaXXfzLtOOE8ZjgAFJimh+rY5TvEXB32at7SDlepwuit+R+FRfsEiYc
         5qdxHU/yKIqYpDmacQBMF7/cxx5jcNN1sAWQLbvTthVOSGWmu0gNHjT+RkdPm5ODJmd7
         uusgUhJiWMY9wFwFOSgUoOrlaIF9VmzbK05WRwQQzZ6bS1+XeqKkdO5boZsJ1wTQFmuk
         T7RA==
X-Forwarded-Encrypted: i=1; AL+hErHniWy20WSP2GMxbRQwflZCg02oucKDzf9mbhNlUJKYQM2pQYjQ+nac6+2rKVlnShqmRVLaaomsdZPmWSs+U3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1XJmONtC8/EcQyc1FZE519kgYVyMhe+NDgUTCfseM0f3yWEoU
	SMyJmfFfcQkVFa22mu6OfzXh4dDWubJfWLS6WreiExK+V9UDGs1NxDZkGVdDazSlw0hnVxyVwyd
	VG7uMIfQcTA==
X-Received: from qkkk26.prod.google.com ([2002:a05:620a:7fa:b0:94a:cf62:b883])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1788:b0:94d:6c7c:f990
 with SMTP id af79cd13be357-9562b3666c6mr3397668685a.27.1798413107419; Sun, 27
 Dec 2026 15:11:47 -0800 (PST)
Date: Sun, 27 Dec 2026 18:11:46 -0500
In-Reply-To: <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
 <willemb.3230431235903@google.com> <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
Message-ID: <willemb.2ff2257b5b6f8@google.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
From: Willem de Bruijn <willemb@google.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>, Willem de Bruijn <willemb@google.com>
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
Content-Type: text/plain; charset="utf-8"

Juan Agustin Niccolini wrote:
> Willem de Bruijn wrote:
> >
> > Juan Agustin Niccolini wrote:
> > > A packet can carry a route of the other IP family, because code that sets
> > > the packet's type does not drop the route it already has.
> > >
> > > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > > and ovpn.
> > >
> > > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > > user namespace. There are both reads and writes.
> > >
> > > Fix this by dropping a route whose family does not match the packet's
> > > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > > and wherever the type changes on a path that can send the packet without
> > > going through there.
> > >
> > > Link: https://github.com/agusnicco/very-confused [1]
> > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> >
> > This combines a lot of code in a single fix.
> >
> > Can it be split up, a patch per root cause.
> >
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> >
> > > @@ -6299,6 +6300,9 @@ another_round:
> > >
> > >       __this_cpu_inc(softnet_data.processed);
> > >
> > > +     /* A device may have changed the type of a packet that has a route */
> > > +     skb_dst_drop_wrong_family(skb);
> > > +
> > >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> > >               int ret2;
> > >
> >
> > This patch introduces checks in the hot path. It is preferable to detect
> > and address issues at the root. I think the patch includes a few of those
> > already, such as in OVS.
> 
> I don't think the same mistake in 14 different subsystems has 14
> different root causes. The root cause fits in one sentence, it is in
> the commit message. It looks like one flaw with no clean fix to me.

There are a discrete number of causes of a previously correct
skb_dst becoming stale

- tunnel devices that decap but fail to drop the cached route
- TC actions that rewrite
- BPF programs that do the same

These should drop the cached dst. The skb->protocol no longer
matching is a strong hint.

The exact number and locations of these possible spots is indeed
hard to establish.

But we try very hard to avoid adding tests in the main hot path
like __netif_receive_skb_core, adding cost to every packet, for
such extremely rare edge cases.

One option may be to keep such a test, but on if CONFIG_DEBUG_NET.
For instance in a DEBUG_NET_WARN_ON_ONCE.

Or instead where these structs are being cast, e.g.,

    #ifdef CONFIG_DEBUG_NET
    #define dst_rtable(_ptr) ({                        \
        const struct dst_entry *__d = (_ptr);                \
        DEBUG_NET_WARN_ON_ONCE(!IS_ERR_OR_NULL(__d) &&            \
                       __d->ops->family != AF_INET);        \
        container_of_const(_ptr, struct rtable, dst);            \
    })
    #else
    #define dst_rtable(_ptr) container_of_const(_ptr, struct rtable, dst)
    #endif

> Also, is the code diff really that big? It adds a new function and
> puts it in a bunch of places. It does touch a hot path but it is only
> 4 extra instructions on the common case, and I tested L1 or L2 cache
> hit rate to be 99.9%. It is not the most elegant, that's for sure.

It's less the size than the precedence of adding a branch to the hot
path for a rare edge case. That is death by a thousand cuts. We've been
here before and usually can find a way to avoid it.

> A serious option I have been thinking of is to add some quick and
> dirty padding to rtable so it is the same size of rt6_info. This would
> reduce the impact of most of these into a crash at most. I have been
> finding these type confusions all around.

Interesting. Yes everything I wrote above is only _detection_.

> > Additionally, the current checks only detect type confusion when the L3
> > protocol switches between IPv4 and IPv6, which is a subset of the class
> > of bugs of stale routes.
> 
> True
> 
> Let me know your thoughts.


