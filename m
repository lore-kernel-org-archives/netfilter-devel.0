Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578045;
	b=zsKUeJT9IppiduoXgi+w0FlHepZHwhvNvLwGNU0koLydyV/5LZYBNqtSKFweGcbrwah3
	 N2yxlev/S2LinP2OLYVvhUi1yinreMohTIm116i3qWjW7O5+pyu1wTGO1ORtw+rcRWs9C
	 6FhvpYYVsfrDQobEy6OyooxErDXoiZe6GEkoYkJgV4gIL1iJ0bPwzzJrypUOfXnQOWIyt
	 tEpF0osZuGib5t3Jm7HTuzhh8rv3GRp/nrqAxTWR8RQxM/by+rcpqSdW+C7z4FwNyS+N5
	 ViBRH/THbu0U3DhrEa04vQdDedpgfTPQC8GixxPxewKO6aRY/0QSTyythGF9N/iXHZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0kjCBg6+H5S3T+VKS9DqbzSaW7Baf9p4O+iAC983HSI=;
	b=4SzI75l4HThBjdrnETffjAGsJZfMmmS0YIus2xB09aqgLMPKWdEQHrlBXshfNuScoopV
	 wegmhq62ktFJy/lcirOq2gHV+Z2FXqS53cf2C0cHHLrAIGKahI9d0eC2h7yviJV2TQ//D
	 J3NlTJ6V9v4v3OyPNbyJwyTZ8rI8NSBCxy1S03xDDqL/ERp+EBLJH7cUh/ystMQ4pIi5R
	 89gdxxyLEbbT7iVtcIK0MEkfu8fAH0DPZ1hNyf0733fa5b2HzPzQGzDep3jvOuzDEKTST
	 0Ecx4pXiVu2llhlKuUFOPzOKlJck3+xUQciBmYD+ev15uIO+sAvXeJxik8O0wK3K6Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZODLkzF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F964606A31F
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZODLkzF
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-91e7af9a67fso18714716d6.2
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 09:27:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578042; cv=none;
        d=google.com; s=arc-20260327;
        b=pvKPVa018CH89KDpPwJMFesqg2TPUlxI5ENm/SDNec/OEKB97hX0498Wk2i1/VEPhF
         9IyvDn+EJ20yTGCnJV7+ET/TPWV+U/BcNaPlO7VGdUNY9TCVCZjZajYX4woBCfGI6ST0
         Pp4usqZSm6T4XEG0qKmIPU/vhMfXrAkZulzSPxAPA0HC0OsmuliGht/WJFU2AGu0rmap
         K/KbLyDUopmB7Xagu7bgevI+pgVXRxfFZW6yScQ/TuGl3O75DFOCfReh1NUOoHs09dVz
         4jAssPrpYXIey3A3z9r6/yXQn7g4nOqSYQ5ic7s6K+7dALGUUg0eJPRc0THDVIsH0hJV
         EzsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0kjCBg6+H5S3T+VKS9DqbzSaW7Baf9p4O+iAC983HSI=;
        fh=LVY3djP5QU+isqwpcdHUBz99qmkBalzAn4eaEVPHKVc=;
        b=avYhrBsrOlGtum53pc+YEw3bdruPw92lDRT0SdBfw6xZfwwikCwbuCnqVjg2DcoA0k
         ibsH6iqpbUur/4PVnl0LLFn+/LjCWe1yHUOzXgi5M1/3bKnwmHeEWuogqJVuoAUsfHXf
         1D7nskGp51Rruo5YYk44qKclNqsJgE2PkHpIr0wlOt+FxCi4RTIPG71NvQmArdCXD91p
         BcE+fb9A2P6nvlU6Lln4dJjmQoU2f/z8ZI1zAGkVbTNcOSX/Jmw6EaU/nKzim6ZM4mRs
         oUJk5wWrqNZraraw8Zk5Ae53H+q8s/gSC6aEAvw2uau2pHAWtB9kDN6IlA181q/BwDEY
         MJwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796578042; x=1797182842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0kjCBg6+H5S3T+VKS9DqbzSaW7Baf9p4O+iAC983HSI=;
        b=iZODLkzFBzUTN/xt+ZUvS1HSMA56b1quVNJYRg8pXhVswa5Z/GM7ATQY5tpdeJ9Prl
         /wn/UyUA7Xf/E8rHKlmzDNVLMymoEpQTFsMfBoVSGDB9hQO59iGnl0SS5HD1zRTtVbg5
         2Q31J+CHzLK4pRlExA0EGHEVX1fWSohTLwvmexucBVADyArd+t+nZT8DGLWnWxtVk64a
         IiFDgL1/vcaQuZY0mWrkb8LFyFf+CrNyNXRgMdP+Z6uV8crrG9CUMdIQWggK7uzGriuO
         9wf0n+xuKTOm0uYBxTBe2dBsP2maKZPEjLoMgLqlTrqnk1vd9Z8z457DbwZR7L5scA5t
         cbfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578042; x=1797182842;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0kjCBg6+H5S3T+VKS9DqbzSaW7Baf9p4O+iAC983HSI=;
        b=rjZ3SdlQaaN2rVroo2pFdEus6MaQr8AuWyQFP6u19c/CaBkkz+Pvcm3/tR0UZ33ndS
         37lHf9aD6vRN43uWfGqLtuAaNHwVJhFT0Zv8hS4lfPh7aHFi9KD+WeJFA0qHc0uyEY9T
         t6jyRKB2e829OwWsBn5N+qazxufa/f6rVSAEguwp7Ob3VwaRVHycmufw+VQhM6l+j/pe
         TK6k3EPx5TbNtE3G1TtLZymYCjR6bBNPJATdWAhS26AiQe6afdMPVOVrkWTekA0lGFK9
         hm6pewQZU353mwMUF+gEe9JjiZTFRJxVFJq6MnFXLo4lgKtv8AIRvI7oniazGCHgY8/d
         8dUA==
X-Gm-Message-State: AB4q+uGXx0BPDEzbTBmSOUrXhbQZztMWQx+1crfd852eKHceu2IGsoeM
	vScUkM2LHHWkC7+dGdVKsHO7oHnBnqUfKoFczP45F96Dlp+e7P829ag23hOT2x1QVt9SATE6XX9
	8wB0xXLPmd/koo/4cMHDW/66aO4Nnaj5RTJ+9L5Q=
X-Gm-Gg: AZFdTZf+WhpgttvcWftv0i8fW7QF6JrjSRvj7BsgMEcFT9aGS01qXnVrsbvqinKulr9
	N+mDAirdVO2DpHh7I6h/i2Y7gwxdCdGk7L4WsyXVoFFNVT5BGi1550AS8X6krgDUE9TS5jNwDgH
	GM01p6etHw+q61+tI/T7AmT2DA1gGOFQFEcoJdIYHDQULh3N65SMIPuAteeDQhFNoR/80XnR6Ib
	FixbnmRT0w/08Q/khrcZ8dxG9z3yrS+A5zZqqTIRlQx3bu12x0GoNBNsb7zw95X0pjx4rTw2YR/
	NfbftjVRS79Rldt1wyeHb9+nHT2107xH4pGipHmCu19KZWPOdeu2TNKW4r495LcrCNm1X5gaLml
	fDO2qLhkJc8Ean+H81T+h8vmqjSJgP2AgkcTMIeuN8dic4a115RtSwOzer100wuFzcHF1Pjb22t
	LNUe0th8Wqg3r0drifPO+X2w==
X-Received: by 2002:a05:6214:acb:b0:921:b8ca:a064 with SMTP id
 6a1803df08f44-921e2684603mr122259446d6.47.1796578042403; Sun, 06 Dec 2026
 09:27:22 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206171737.2174019-1-wouldgo84@gmail.com>
In-Reply-To: <20261206171737.2174019-1-wouldgo84@gmail.com>
From: Dario Andrei <wouldgo84@gmail.com>
Date: Sun, 6 Dec 2026 18:26:46 +0100
X-Gm-Features: Aa3M54qArSxm_FIAtGgUveBXPnByMaLlq7CLhB_aMOzEFiuEaML9Cf4kzM6Bt7Y
Message-ID: <CAFvKsFLGjoTHpVTNGkUVUg6gTd5PienthSXWQ7emgy+GJ+-Q2g@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: flowtable: fetch hardware counters before
 removing an offloaded flow
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, wenxu@ucloud.cn, 
	coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"

Sorry for the noise: I missed Pablo's "netfilter: flowtable: retrieve
stats on flow deletion", which is already in net-next and fixes the
same problem in a better way. Please drop this one.

Dario


Il giorno dom 6 dic 2026 alle ore 18:17 Dario Andrei
<wouldgo84@gmail.com> ha scritto:
>
> With hardware offload and the flowtable counter flag, conntrack
> accounting is only updated by flow_offload_work_stats(), which the gc
> queues once 10% of the flow timeout has elapsed since the last refresh,
> so roughly every 3 seconds with the default timeout.
>
> flow_offload_work_del() removes the hardware entries without asking the
> driver for its counters one last time, so whatever the hardware
> forwarded since the last refresh never reaches conntrack. A bulk
> transfer that closes right after the last byte loses up to ~3 seconds
> of traffic, which at line rate can be the whole transfer.
>
> On a MT7622 router (mtk_ppe with accounting, 6.12.112), a 100 MiB HTTPS
> download that is closed as soon as the body is read ends up in
> conntrack with ~40 KB in the reply direction. The same download kept
> open for a few seconds before closing is accounted in full.
>
> Fetch the counters before removing the hardware entries when the
> flowtable has the counter flag.
>
> Fixes: ef803b3cf96a ("netfilter: flowtable: add counter support in HW offload")
> Signed-off-by: Dario Andrei <wouldgo84@gmail.com>
> ---
> Notes (not for the commit message):
>
> I tested this on a Xiaomi AX3200 (MT7622, mtk_ppe with accounting)
> running OpenWrt 25.12.6 with kernel 6.12.112, nft flowtable with
> "flags offload" and "counter". The test downloads a file from a public
> mirror through the router and compares the reply bytes in conntrack
> with the IP bytes received by the client (rx bytes minus 14 per packet).
> On 6.12.y the patch needs a small context change, since
> flow_offload_work_del() does not set NF_FLOW_HW_DEAD there.
>
> conntrack reply bytes / IP bytes on the wire:
>
>                                          before    after
>   100 MiB, closed right away (x5)         0.04%    101.2%
>   100 MiB, 8 s idle, then closed (x3)     101%     101%
>   60 x 10 MiB, 6 at a time, closed        0.3%     101.2%
>   100 MiB, 40 s idle, then closed         101%     101%
>
> No new kernel messages, no PPE entries left behind after the tests.
>
> The extra ~1% is the L2 overhead the PPE includes in its byte counters
> (Ethernet + the VLAN tag on my WAN port). It is the same with or
> without this patch, and it is what Daniel Golle's RFC about the byte
> counter semantics deals with.
>
> One thing to know if someone tries to reproduce this on OpenWrt: its
> mtk_eth_soc carries an out-of-tree accounting patch for L2 flows that
> returns stale cached counters once an entry leaves the bind state, and
> counts idle flows several times over. With that bug this patch alone
> makes no visible difference, so the "before" column above already has
> the driver fixed:
>
>   https://github.com/openwrt/openwrt/pull/27266
>
> As far as I can tell mainline mtk_ppe reads the hardware counters on
> every request and is not affected, but I could not test a mainline
> kernel on this device.
>
> Ahmed Zaki's series "Update (DSA) netdev stats with offloaded flows"
> also reads the counters in flow_offload_work_del(), for the netdev
> stats only. The two should not get in each other's way: if that series
> goes in first, I am happy to rebase on top of it.
>
> I can share the test scripts and the raw numbers if they help.
>
>  net/netfilter/nf_flow_table_offload.c | 24 +++++++++++++++---------
>  1 file changed, 15 insertions(+), 9 deletions(-)
>
> diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
> index 4365859220e6..a233fbabd969 100644
> --- a/net/netfilter/nf_flow_table_offload.c
> +++ b/net/netfilter/nf_flow_table_offload.c
> @@ -989,15 +989,6 @@ static void flow_offload_work_add(struct flow_offload_work *offload)
>         nf_flow_offload_destroy(flow_rule);
>  }
>
> -static void flow_offload_work_del(struct flow_offload_work *offload)
> -{
> -       clear_bit(IPS_HW_OFFLOAD_BIT, &offload->flow->ct->status);
> -       flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_ORIGINAL);
> -       if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
> -               flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_REPLY);
> -       set_bit(NF_FLOW_HW_DEAD, &offload->flow->flags);
> -}
> -
>  static void flow_offload_tuple_stats(struct flow_offload_work *offload,
>                                      enum flow_offload_tuple_dir dir,
>                                      struct flow_stats *stats)
> @@ -1034,6 +1025,21 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
>         }
>  }
>
> +static void flow_offload_work_del(struct flow_offload_work *offload)
> +{
> +       /* Fetch the counters that the hardware accumulated since the last
> +        * FLOW_CLS_STATS request: they are lost once the entry is removed.
> +        */
> +       if (offload->flowtable->flags & NF_FLOWTABLE_COUNTER)
> +               flow_offload_work_stats(offload);
> +
> +       clear_bit(IPS_HW_OFFLOAD_BIT, &offload->flow->ct->status);
> +       flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_ORIGINAL);
> +       if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
> +               flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_REPLY);
> +       set_bit(NF_FLOW_HW_DEAD, &offload->flow->flags);
> +}
> +
>  static void flow_offload_work_handler(struct work_struct *work)
>  {
>         struct flow_offload_work *offload;
> --
> 2.56.1
>
