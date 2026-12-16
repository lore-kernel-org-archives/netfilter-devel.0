Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416218;
	b=3L83cHEsOYEYefirYH1mulfEt6r9Ddvfn4XWDrOoLJdi9elO8If2ycNoHBTX2kdGGfJ4
	 XEFjYpiUhkWZGYvTuT81CCov6PekSlJF8eZkNmRfIEFrv8h+DfFK0Je2+ULpn7lNTAx0R
	 xw/0RA6u7KZ9AuSDyTZpGR8NSeeSNzgKykxXjfCm0YqgLbW1CVpvtyXuZXLSq2dlhWkIP
	 N0+gzz1RCLQn7gMq7tQo6aj1ioxzXDBdYUg8ophwFkDjGAtTSoXubttZ+zc5jdegmxyo1
	 wUSNfQJB+C5taiAYOKfWQl538CseAjymmJVAD089wKm7AR0b1obkqYOrHAUi7wJlxZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k8OhAxugntDiByU6OXFZM9az7Dbiaqmkb5lqgCsp8Kc=;
	b=uwToB6/qwONs73WYxR0gg5Y1otkdpHfwhQn/0Psmiu84OHtsQ4TeHjgD4oaQLgQI998O
	 wk0DIzS5fEn8NHfCRCDdMxd0uqswx3Ou9BWM4Cl5uuHJmL1xWxJn3IMD5NV6Qyh9W3uDc
	 2cnHuZ31wncZeHMGC+h6LDpPPn6cKm4hb7NVYBaRkquM+DF2qL6squyNr9m+O2KTj6WIU
	 Usy5InfJq8PzOAVC7vwgg79j9kXWxui90DMAd4GflBhDtwmlK4BTKmZCERuD8xcItWAye
	 53zQRMuTNxAcgXTUDUtVEEqLvjSOmvwL2MIniMEwByerbpOHVR9TUs0l7dA5e55bX9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9u9BD92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F599606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 10:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F599606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9u9BD92
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-980c4258105so862058241.2
        for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416217; cv=none;
        d=google.com; s=arc-20260327;
        b=iJ34pK7wRpCYrAmiWOoAi/pejtlxcwlV7kjg86+qNEGPtJF1zQznB5TWYbUvqokWWE
         r42HWjWmNK2+9OSpjAb3jQRkwDbUFL4R3yZe/og+LZ31+LVP1FoCVvTIM/XCuODY6Nr6
         kJq+Oqn7TYzILWMX7ljN2rdO7sgFvy7dJ0D1MR39t+U0pQH16ttxtFVHZ9GOyFLv77jO
         Bt5RrH5Cro0TQZt2IVp7r513Qm3rbW4qwsVUe/Og0S1DzQYSGuuARk7/SbMJP1DfOV7b
         quV9elUyO9noct3Xvn9dsRaXVTd9fKAglIYTwxf1AQ/C4E5u8I2UUiNR5RuvOGlb2eOq
         vhaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k8OhAxugntDiByU6OXFZM9az7Dbiaqmkb5lqgCsp8Kc=;
        fh=RyrZosgWaWfSBUhpAELpKTJn1ucDXR3lZMdPtm2ozd4=;
        b=lZog0egzeCHcwlbvdqk4+/7MXQFRZ4ytefnwmb2ARQzAOhQiJAHs4IjPq9icSYww3I
         L70TnDpZOJ41PvmSaFF9HdQ4JmiVbc88c9PpR4MYSl5c/De7JvkusgKg1yyLmr8IxtUI
         pDk/biYO+6kM1rC2lx/xn3eDteEPoh4Cnt0fFbGgsy8EW96h2RrwwjnKy/bEgzcUAuL/
         zCyjttL6IwDhWQcL/LgrvCu0Brzw9wemp14Kv+rj3TjFO1EUgrUri1ozFoGkazCdAzBW
         /VkEl4dnNe3RXyhy1PTkCYy8pzsXyAeESIIOdmoyZ6py6ByDZW5VRwI3F7T31QmNTD2a
         pXvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416217; x=1798021017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k8OhAxugntDiByU6OXFZM9az7Dbiaqmkb5lqgCsp8Kc=;
        b=a9u9BD92UOa3+38vlvstPfql+citUhxhRTxgmIn1Hc2JXoFERQOyR7XAB+4QVr3G1V
         rzUQOAMWVxGOLdBovhb/I4SyHFsQ9gxq9euGXPzNaMQv3qvczNbk6GtdFg1Eu/cFFCii
         kd23G5wxa8uIBn3rysAR0nwjSLWH8SpprYIxRscN8x5d8A5PdvVWzvCLLG0CHvtBSWr1
         aLEdow8qdvdO1GIVALEFcZ+Sw+0awqmVA3C8TSfJRStqr5HK4W39kMw4uiBRYtyZ80aZ
         a8YjuiyFlPGsEe6XwQXUO9nhM7o+KM8+4k16aNm8NNT+x+ttkZ0ZFtInwYA8UEe+1PSm
         TO5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416217; x=1798021017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8OhAxugntDiByU6OXFZM9az7Dbiaqmkb5lqgCsp8Kc=;
        b=bFzOHgsjSeTV33fdaIYHYCR2PvzBbvGFVAOEMCVHDpn/npxAy9SYBxzUOyLeakvgd2
         xocMB9sJsdizBO8tvvV0Fk5f3XTi69spNTztO147FS5V0caYHFvKPzUVjakhbz2m4sb1
         tgAKoj2RH0g5V3geb3BLVt5WF36hSYPsT51sZiBeJ0YkF/btNRq1byysYnc4xMohX6aK
         sg9bX34F09a7bvfYBVCLWbhEp7Aiqh3ksVyGts37w7oBM+TTI0c/k79uzqH16CFJQpFQ
         rA5uoRQTJS8SEqNGgcyc8vAnTxd8eQUc07/ZQ98y7xqGYeC8Qwo2+qGWXLl10EQs08cc
         InEQ==
X-Gm-Message-State: AB4q+uFdETqiIS9DXikBqh81gCjP2kl8SMqUTXOvmNTi/+gir6o+FvOJ
	Nu/qFIWopO1v3kp27Xsb6yA1TFNDZ+tFAhDyRZgYSAlrPRq+27u6JU2mStAvzIK1c13lOawU1xv
	eAr9qxAoXXpTbBCZIAZx7KYIwcHXIXTVxNH1qg1JMKWUq
X-Gm-Gg: AZFdTZfFHtN8Fqvv2FXxppa3inwYmgiPpzyqLh8GCZYWmpiIF1McLo0EFxxGU+wB6Dv
	FIXy0baIdKHpMlLdc9ERhewvbcz4OjdI3ocSwKzK0ZOWNYxqmkbrymjB+34Ue+XWV9mpptcfqzu
	JfAW7QDVEBNnGUzl6B0l/Uu/vI0S6XHAv/f5z1ln9MWANlAPTlIwdtqN9Nw0JzFf//kKOpCQMVh
	aiKhobK6J4dxGPMBhGrs4TXXuqiBqLfIx8auztGlFZUvpECgoUSt9GairVlt5WUTtboX5c1MPmx
	x4hy1R5zvZ52bJfGbikfC9kRj0tfSzIJ7rpqjxB/6KrCMG95G9xomSURkyjAwnCdk5XPXZDKyBe
	B6OkUVrBa+PKwLuKtPsf/Ns/ivkxRCnetKT2xBuyOzTrCnRusgRqJKxLLwsW8oPveSW2YHJna1d
	9EdWdhmnJ8i5qp76r+EsOQp5c8cL4BM5q4xECE5/YZuPbSXQqgJvr+pP4lNB1RyGlleC+4/Q4=
X-Received: by 2002:a05:6102:8682:10b0:7cb:fd69:4155 with SMTP id
 ada2fe7eead31-7dbcfe644ecmr842311137.5.1797416216973; Wed, 16 Dec 2026
 02:16:56 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215114051.1219-1-sid753855@gmail.com>
In-Reply-To: <20261215114051.1219-1-sid753855@gmail.com>
From: =?UTF-8?B?7IaM7ZiE7Jqw?= <sid753855@gmail.com>
Date: Wed, 16 Dec 2026 19:16:43 +0900
X-Gm-Features: Aa3M54pLeL0o0ApyDvMxU9dx2qV72P1uYib1W3WcohwhsVpmFJbZKFWp6mrLG84
Message-ID: <CAEV3vCQYO9eyPm7b2gYbYf9-+P8U1XWwFCZXkzg3TihcX=Aoeg@mail.gmail.com>
Subject: Re: [PATCH nf v2] netfilter: nft_immediate: fix chain->use double
 decrement on PREPARE_ERROR
To: pablo@netfilter.org, fw@strlen.de
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This patch is invalid. The reference counting is actually balanced:

  +1 nft_verdict_init (nft_use_inc)
  +1 nf_tables_bind_chain (nft_use_inc)
  -1 nft_data_release in deactivate (nft_use_dec)
  -1 nft_immediate_destroy (nft_use_dec)

Net: +2 - 2 =3D 0. The fall-through to nft_data_release() is correct.
I should have tested with a reproducer first. Please discard.

Hyeonwoo So

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 8:40, =
Dangel <sid753855@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> nft_immediate_deactivate() for NFT_TRANS_PREPARE_ERROR unbinds the chain
> and marks it inactive, but then falls through to nft_data_release() which
> calls nft_verdict_uninit() and decrements chain->use.  Later,
> nft_immediate_destroy() also decrements chain->use because chain->bound
> is still set (nf_tables_unbind_chain() only clears the transaction's boun=
d
> flags, not chain->bound itself).
>
> This results in chain->use being decremented twice for a single
> nf_tables_bind_chain() increment, causing an underflow that triggers
> WARN_ON_ONCE in nft_use_dec().
>
> Fix this by returning early from nft_immediate_deactivate() for
> NFT_TRANS_PREPARE_ERROR, so that nft_data_release() is not called.
> nft_immediate_destroy() will handle the single chain->use decrement
> via the chain->bound check.
>
> Fixes: 0a771f7b266b ("netfilter: nf_tables: skip immediate deactivate in =
_PREPARE_ERROR")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
> ---
> v2: Use real name in Signed-off-by tag.
>
>  net/netfilter/nft_immediate.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/net/netfilter/nft_immediate.c b/net/netfilter/nft_immediate.=
c
> index XXXXXXX..YYYYYYY 100644
> --- a/net/netfilter/nft_immediate.c
> +++ b/net/netfilter/nft_immediate.c
> @@ -177,7 +177,8 @@ static void nft_immediate_deactivate(const struct nft=
_ctx *ctx,
>                 }
>         }
>
> -       if (phase =3D=3D NFT_TRANS_COMMIT)
> +       if (phase =3D=3D NFT_TRANS_COMMIT ||
> +           phase =3D=3D NFT_TRANS_PREPARE_ERROR)
>                 return;
>
>         return nft_data_release(&priv->data, nft_dreg_to_type(priv->dreg)=
);
> --
> 2.43.0
