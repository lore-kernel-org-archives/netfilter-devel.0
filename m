Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642993;
	b=0sdKtRLX788pQz3DybZShq0keqQzDw3seH5J5HpOnvLFzqALNCapQBHgog9q/q50in5K
	 2CZmt5e9NwYNwg9dSHha+rZ1gEpNs9Tr296/fp+Utt65hWhFWsDlqBNVPRzeNcI8zEZcX
	 e96i9yZ4Mlu4st8/tWzA9bcQ9Hwz9KtdYFrHnUIzbOU95hZqOvoeu9aUb9AtXblnaxfXA
	 Zb/AcsOyGqrrLf/6q+Zf+aIYAd2pC/gUMHlEs3QmwaSFGubmMeQSCnA8E+u6Mi5Q//LJT
	 vVbwEaeqE+lpJdu4MX5nRQrVifMqIAxSX58d9PvyzBMfTkKqvkOUmU1eFimU8EtjXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642993;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dnl0eB70D/FBaz783oN/V4fT3TwoI6IUrkCYKBaiZa8=;
	b=YSk4heklC7bsTYAtzcRhY1FBXk9skSRyu4B9sokggpgEa4QFyNPC1P0G1DEMAK0hGhHa
	 4V30BgriX3Dqti2+JfzcLeN6wpKk2gTG54UOS0L24Co8KUyg5JebupAJwpPvNxhVqv08d
	 50ltFMkUiKK5wvEV1GoU78s9gje0nddnor3OvBvLbw/yGPKzItczOe0rf+HyWCQ3QsIz8
	 dC2xjHaaSTBKa+6vyleuM2X1+AxqrLt0aHESJQCX/NlPGPPNOf3mArygew2S7ypthQxb8
	 7RXP/dR8uoQwC32Mr7NsXx1fEXFXn7zh5AAkR+N0ar3Zbji+DdVq/Urg6J4/dMY6/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EDB606A31F
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 11:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id C26E26028A; Mon, 07 Dec 2026 12:29:49 +0100 (CET)
Date: Mon, 7 Dec 2026 12:29:48 +0100
From: Florian Westphal <fw@strlen.de>
To: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf-next v4 0/9] netfilter: harden conntrack vs ingress
 pipeline rewrites
Message-ID: <axaYrDq5om_cVjsr@strlen.de>
References: <20261203155812.8873-1-fw@strlen.de>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203155812.8873-1-fw@strlen.de>

Florian Westphal <fw@strlen.de> wrote:
> Many chnages since v3:
> 
> Had to drop the original first patch, there are corner cases,
> e.g. fragemented ipv6 on loopback, that require exceptions to not break,
> rendering revalidation there moot.

AI finds more drive-by issues. I am withdrawing this patch set,
its now too large.

I do not see a way to get past AI review.

I will send a new series only with the unrelated drive-bys.
I will re-send this series some time in 2027.
