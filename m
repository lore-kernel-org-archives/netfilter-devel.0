Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286797;
	b=RxI/NyRJuZrvSIuRLZkLMqLVijsuKqQx1HupKwaeVs4R8+hXcEbgrTUr+QSbrOwz8Xq1
	 gMvLusBQnbqvxSu73gxHraar8qeBhgB8LI8Dx/usqSjy8p7lEaECiF9NCmb34cwaPME+e
	 guEMzlbibwAYzKrVCr8lwsFqf+gEBmtuMbTX3CU51fe4gCYcrsmgN8/TSw+CcdoJmG97q
	 8SbsqC3NVy9/cTUJh2qFMPluTFRxVXauaP7fI8ZJdGNcVQZC8ghKXLynOV8PTs6SqwA8/
	 497IbzVLOpm4cXZd3UifpKBG8hXSV8BlYrIcwvnnqNd+Lj1TQm/6syWDgrOrd2Zt33Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286797;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	b=Gwh5a90xTQCEyGlOv/Ub1tyhDbu3fmBTZAcgGXptjL6EH2CBZFrURo/0+mev4io5x5UN
	 gaJ7PZeyL5rvb0vvBtv4I28oJxBAvAeatNFtjb5sAOy9Z41+BLs07RIQ6LeQPL8sLfMHo
	 SeZAAzW5/s6hV9xWx0JKEKCQePFNtCn6OE1yRichsusYzOB55GFRO5Qg181gFzwC4AUvD
	 +PPtR3y4S4Gad6RomT+4qqli7yNlkCPl/oMDefC2kiMSAWfhcf0MGEkXLFKlZWpIZRaxG
	 ++IP36jcqNJeRADXnVO6gOtyVuvGGIZfec24dHdkrDw875bIbBa00Z3ldUnxRV+CQoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG97oMav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00207606A336
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 08:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG97oMav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2F81F0089B
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 08:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286796;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BG97oMav1Z+bPca02aZqWRTTuzy5XOwmt2PWdmvBWsludgLLkRTyCYLG3qFYLS+m8
	 0ZsoBH9Bn+YdqQC8MGN+w6t4SfH6krblIiBO8q+jvZlkiDXNZuuuCvoUgJTxIUtS9d
	 6rH1Ww3oMNX1MH1NAsMUNoxjjEMvA95r2Y6gJ6A6CtzGkTzIdmiVQ3wyGugsDOgBwE
	 qrR0fBZVZHQ64TUPOVy9jagKWVYwE6jilChRMk5XQ9dRbm2LOGwiuQXBB/GZgHGnuh
	 9XffEl2U8o6ylMSMpRsSBwDkMs7FfUF9ERO/fhZA2RhGzm4Uk2CuJV4077HmO6fJ1m
	 9DU81lqIifiUg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3683264fcso1926262e87.2
        for <netfilter-devel@vger.kernel.org>; Thu, 03 Dec 2026 00:33:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHul9PKs2aHByTrQyOWjTPJeW5n/x4RBZ2w4AoHILtVmOA/i2INHuFSz2rlvNmCGVRw4+k7ck8iNKzd8VNSBLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wlcdyek2nnct0QfPcjD7DcvR1MXrQczlVgSFiW2pe33RfwzwM
	3luYceA3nkQ+n4eUYIXAmI3KKYUpc/1rlmMsdpOMOlabhyNaZ8M4wlwI8K75EkQpTGfEd9abMBK
	2D0JiceCYcUVwIxJAUqCWTBLFvRjfTmc=
X-Received: by 2002:a05:6512:1193:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c1bc80fd63mr12170083e87.35.1796286795561; Thu, 03 Dec 2026
 00:33:15 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:33:03 +0100
X-Gmail-Original-Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
X-Gm-Features: Aa3M54qs6TD_yIsrxitpTYGFNFfn_sPVRNWewOA9bc71rnkFKR-CFuP3Hoe31QE
Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/7] dt-bindings: net: dsa: allow the QCA
 four-byte tag protocol
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

>      enum:
>        - dsa
>        - edsa
> +      - qca4

Why should this be selectable in the device tree?

dsa-tag-protocol is documented as:

"Useful when a device supports multiple protocols and
 the default is incompatible with the Ethernet device."

So when does this situation occur? Does this device
*really* support multiple protocols??

Yours,
Linus Walleij
