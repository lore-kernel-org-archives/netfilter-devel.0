Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110512;
	b=OIS2QmV+hOaFGvao6njrV3TTQLF34NYtWQK/Q8aPODDlUV7pkV7K7nvrOaQyTczlvABa
	 Tt74Nf4w6vTgeeT5qqkF47MhNNClcrrU/3Ro99ZX61YIPW/UZafiboCOX4E+T6qMBWttP
	 8TUpizc+khkgSgD2VTGHIoon5Wu3uLhJ1dcOAeYZV3kHx781oyXEoK3B5+05KreyxY7T6
	 0WQgchd9YITOBpdOStwnGohMI8yOXZm485JB+tuSOt7Bnv+X0HFYzV4wrBfoZR8yON5EM
	 Co/SNaUhTB3bMQEz4GfflQMsukebe3Ht0B3HD7/nTQs/QXNyBtGB0lqHQ1oUd+aA7gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
	b=YPymWfSVbOhFq+qylUZYSkiHk1ej3DWRZNC+RVtubeGYjGGhwkjGdqcGxtm01CeqavAk
	 6Kh+EklGj6vf+cE18l4A8VLRjf3adCabc47nAYPGnQ1MfPBGO1GqbIUnsz6K/R9j0eHmE
	 YwNFfrM9WKCyf2oNvn177Z+miIFjk9EIovGjP8Bw+nN1lKuY4PZNN84dUwWW3YO///bZG
	 cch7cSo9BhrhGc0kyrcGfDKN3f9GlfzcVsmzCn8+qzlH5iiPWghV/KGORKOk47csb9PJF
	 UXb7HJckGnLoowI+JdhdbtJLjKcLLBqyyaMq/h7hWf6ZPJFDrmv3wP3ytul458rctug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsIWmpJR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.74
Received: from mail-lr2-f10.google.com (mail-lr2-f10.google.com [74.125.230.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F69606A691
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 07:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F69606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsIWmpJR
Received: by mail-lr2-f10.google.com with SMTP id 38308e7fff4ca-3acdab5afe2so53513181fa.0
        for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 23:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110510; cv=none;
        d=google.com; s=arc-20260327;
        b=q41k289Q1Z6sILE9CTrYtpPe9VsMTn/oFKcUVlpu0mxsAuNLjwZklNH+JKSo5hLasG
         6YOCtzzCgURBuYzd9vYqw2lf0t6yXCmyjh1tSG6WhMhaaU7AmuZX7KxHcU6Q8A91uKji
         sVBJIIKCynvJS2hDc3YOvQzco7FuiCXYB1Je33J8nWE1pp+5t8ptO7K4Z0Oz/W0pHI4u
         lI1F6aaN7hOtnI2hR2AfFQs1jNTNv/yhImlI2xs4hlJfu8V32AbGyTMkxeK5xazBRwUc
         Jn9Fl2+cW3K0pe6w3whW0qtnqld/61rAxyjoGOIJhwKM01oeIm/J/OdV2rOhCrDQxXeF
         7tKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        fh=raYVykyUbdZQxwtwBy6oiWOD4BgWmAFht6LxU2XhJA0=;
        b=Emme0OZk1aNaKvgy7NO4tfniudmi6xiJWSHzBOeOdidBhvG2+8MS9RfdDKv0s4FPpB
         g7nGz6/4qoRRgs7gkU6+SH570BFDkfLt9PNM0BhE8HjeqgTOXXbijh4p904F3quRP93d
         eiE6LhzmgtUP9Ivi+B6junmlDz4xXQcJ2P9HXx9uIO015sJGac9rRJGxPkg1B7ugYhka
         3Phh0mLgTLIagAxQLIQmODydOsxco2dW1M2xO9cTZ0rN3oHgNJjhcJR7Yp61Mft3Nci6
         hBHTrbfg30g/IjnvD/GBmJfPWrOj1adxBuel/KkECWt1pNEYZ4cqBHwIoUDoqe1edHN7
         twVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110510; x=1796715310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        b=DsIWmpJRkMK96skEJK2rzXGbMFyaJte97fb4oJWbVs3YrnkZevIYmVcP4XD7yQnAQ6
         aSitn675+xvoWhViCt5YKBqCFQIOt3eM3gkrNkqfyFcx/unOkIIvS4ZK0IVGqsxVQJt6
         Y//ojxCtk5/tV0vxxdM/dHyiEZ4vqnhYVxLHuYmD4QaN26ybHCcvGgckyVskGf3d8uHn
         3F4d/EyHupL0x4jP3v/CmkIRXahtC0HtmeqHlNgRWxi49VmS/32/q0OSpWIMHVyAkWyM
         WUeKa05KLyvLm4yDAMnl2/UwtTR7XbGsR9NBsA3ZZp1pe/RzhDRvnSC0MfX2BgBOhtHd
         jFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110510; x=1796715310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        b=IxcYljxQ+lwFQHhZPNkp1XlW/F+sNLwuTG1J3e/Ldzp/aBbUguaCyK0m+pcqWkpljM
         ZNGN36XbLYYEXO7dBU36kViUbPuDMPvv4XEfoljW3cyNfnY6bzXNK6my35GdcZy+8ZUl
         r+mwx7PHiL193sXBtwTWGqlPCFXbR2FKvzFw+QSn6g+Les2XlWMq5+uy4Uk2S31FhjmA
         7tWWaNK1a8clprZnKfA4oPspVZimsHGYyQpU0mWn1aPblsoV7ucfenY3yQ89OnLJ+dqq
         1duSlOKou1kC/4HC4bLCzOFrVGcOJk5c4f4uwaBhdEMVDlpMv4g+9zXTGq37te5jKpa2
         2l5Q==
X-Forwarded-Encrypted: i=1; AL+hErEIhk1Afgr6ZRlPcc05MuUspr5P5s3zQQMlBoKdihYNLozgawyNqE1y/uL6SVzt/7nlj72tdQm0DenABj+VHWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TSK3d44TRjBPrzFM4XTiG+e7z0n3OabI+IJa7+gWd9jYLnj2y
	MItCxnBZxA6vW8rXMJ9BBvM5qRNXyaumHraUsSFjtrflqXN53crQ99YKn898yoatMOYj/6EwqtV
	51Eka2xAXYNa2fJW5+xBNmnU0nrQ1N8U=
X-Gm-Gg: AZFdTZcY8UemVUDPB0OLhJBqN1DmDnAGS+Bb+lJN+ahr5z/+n19R/RtlG73dwMV51bo
	zAgeMy2/Ev2Pwy8OxdbEa9RNHMpne4pviLRKo0MsMvIx2cMpNitqzcw+x9QpQPR1ootDFMpQlLc
	+7EGGH4LP0B1O7tpP8FbEYn+vxAwzqjaF2V08QEMX7HZFla7/9AqHtmlQ+p3HYYMJ/IGGjy5tRd
	pN2lJtHhq/g1OOj2D3Y1UXWdKwxyhRzyekcKq9QOvY0B9dXiGlvrRTtK6/XlEJSD6d0OhdJ93Hu
	mKFbWMHE1TBtZQvC6qvPBwxHIUW6s0btiWzp9ZhTiYqQlIJ/3MgDBljrj75H7WN8xpU4tXzerJ6
	O+YCiBZuNLUHK6EL0OAWLjqCmidNThmK9W3lvbGo=
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr5517569e87.27.1796110509843; Mon, 30 Nov 2026
 23:35:09 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128143710.811389-1-bsdhenrymartin@gmail.com>
 <CAEnQdOpWPRRjNepc4zoL56hQqPFr32UoUbuaGmHKj8TPRkADjg@mail.gmail.com> <awtP0lW3xmefK1Ol@chamomile>
In-Reply-To: <awtP0lW3xmefK1Ol@chamomile>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Tue, 1 Dec 2026 15:34:58 +0800
X-Gm-Features: Aa3M54qRhnKyD7F-rWxmWImDvrDg6txzMlUMBIFcHG3Hg_tvLVrePI2xdeJG9I8
Message-ID: <CAEnQdOrbc=hkgtq=Xg9_wfZof+yba-nciuemnKV0hPc9NLfVJg@mail.gmail.com>
Subject: Re: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment reassembly
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Florian Westphal <fw@strlen.de>, 
	Phil Sutter <phil@nwl.cc>, Peter Oskolkov <posk@google.com>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Pablo Neira Ayuso <pablo@netfilter.org> =E4=BA=8E2026=E5=B9=B411=E6=9C=8829=
=E6=97=A5=E5=91=A8=E6=97=A5 06:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Nov 29, 2026 at 01:04:26AM +0800, henry martin wrote:
> > Sorry for the noise - this posting is a duplicate of
> >
> >     https://lore.kernel.org/netdev/20261128144437.819730-1-bsdhenrymart=
in@gmail.com/
> >
> >  Please disregard this copy and follow up in the other thread instead.
> >  The patch content is identical in both postings.
>
> Yes.
>
> We're now see a flood of duplicated reports from "security AI folks"
> that do not follow the mailing list.

Agreed on the noise. Would you mind taking a look at the bug itself when
you get a chance =E2=80=94 that one-byte controlled OOB write looks like it=
 might
be usable for privilege escalation.

Thanks,
Henry
