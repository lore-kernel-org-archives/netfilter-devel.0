Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798557818;
	b=aQC0c7S2xARKZJMUBc34QQtksl0QpCEOIMgQ9C56ZCVnFDM3WhM7CcR2O0LXG4H5mbc8
	 tQPDJw0Jb4DtniUW/gFFWJNBFBp6SCqmUTxKt61UR96D2rzX0uJreLlze0Hzr+haseB5H
	 /p+I1csajlBd1hHaqkeLK41Yc1ZVlTofsiJq6mPLrHQPcsmmQVIWodprNlrveAK5whoLo
	 Lllvg1UKxeuBoVZ9HJdwrDIKRsJpcATFbFM0SLv6yWpvbDpG5NmeivGfXhzEKSNMr1tDn
	 MThoezwTTJCeg3+v2Wg9SGDox1CgRjTRk3s3phvpnJ9uNkuU5XywxA1f97X22wPJnqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557818;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=+D5J5K2h04JxXmdX0bGKdY39P6PJKh4527rGDVYBQdc=;
	b=bTWEpte8mtkSQpyyE3QY6blY0Prg7fw5SQI55Nji41HJkYJMC45pddFqLiCcMAqHrhXy
	 /3prHAc/EycawIvLloQRCzjd1bzXYyVyvm78h+uLzxv0aZi5m84C83f+oZQ0XxUmRnAiY
	 ZjAhvJs/JCx/ZHfnHctbd5xGCXfXK84/s/p7PjYrOBlZCr3qx4zIHSLBJ508t8PyRvSDZ
	 q94Dm6m7bqjGLd6R2iEaL4PaURWPh23evYIVFCOEnedCWBI1Wy/zf4wKaVkN5+pcthTHH
	 xBAEgYpJ3libJi7ZbVxJUzBdBAdtmGGAiNhkO0iL6oC9qWff9lDcwdlmGebhDXKCfkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=XQuU39vs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FA6606A31F
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 15:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=XQuU39vs
ARC-Seal: i=1; a=rsa-sha256; t=1798557807; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LzhtvdPrbC0ecANKR/RpljLl2EOVSNUPv0YAs9G0NHxeqee8fsH2mfzmxCJObCuTuXLPgGS5fLYKhggfRywkujXBCn4JZZX1mmezApAzxYeq9MmuD3gYr113je46WNh18JNydBO6R7dBQsCBPQlK/+URrv0nq55ibD577RUcx2s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798557807; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+D5J5K2h04JxXmdX0bGKdY39P6PJKh4527rGDVYBQdc=; 
	b=lGSByfE8Qx1dHNl12zpsznIO93mZhGxUsneuMskWd2rRGZ3nKC6iA7N7+Z4Zd4jChWN53Ah4CmmRirUIHS28uf6DPgL+mi+ljD0z6EQFligBHZsVnw7S+mGkZuNKc3WF/66j7vUXX/H+1V3ppMUxzam4fJRrBTzCfPdfegqDPUw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=XQuU39vseMPtd2/q6dSL8UE9cHqtMxyPOqMhHXMOTVZFamnBr1PuKRWzmMBoE/A3ddZqeaToQkkJ3JoM02OZgZ4uuAlLBl+D45XTivMWJtOAiuZ3TCv7rYAxYNFqAk/3rIsgCgNGXlUXbTUJvCtwmjAwYglbtyu3TMdhf4rvPN8=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=+D5J5K2h04JxXmdX0bGKdY39P6PJKh4527rGDVYBQdc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179855780588471.2610053802232;
	Tue, 29 Dec 2026 07:23:25 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v2 2/2] netfilter: nft_exthdr: skip truncated IP headers
Date: Tue, 29 Dec 2026 07:23:12 -0800
Message-ID: <20261229152312.7907-2-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208013130.2183800-2-pablo@netfilter.org>
References: <20261208013130.2183800-1-pablo@netfilter.org> <20261208013130.2183800-2-pablo@netfilter.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On Tue, Dec 8, 2026 at 02:31:30AM +0100, Pablo Neira Ayuso wrote:
> Update nft_exthdr to check if the packet has been fully validated.
> Checking skb->protocol is not sufficient because the packet might
> contain a truncated IP header.
[...]
> @@ -52,7 +52,8 @@ static void nft_exthdr_ipv6_eval(const struct nft_expr *expr,
>  	unsigned int offset = 0;
>  	int err;
>
> -	if (pkt->skb->protocol != htons(ETH_P_IPV6))
> +	if (pkt->skb->protocol != htons(ETH_P_IPV6) ||
> +	    !(pkt->flags & NFT_PKTINFO_L4PROTO))
>  		goto err;

One scenario broke for me. I sent a fragmented IPv6 UDP packet with a
destination options header after the fragment header. On ip6, inet
and netdev -- an "exthdr frag exists accept" rule under policy drop
now drops the later fragment instead of accepting it.

Flip it to a drop rule and the datagram is still blocked, only because
the first fragment is dropped -- the later fragment now gets past that
same rule.

I also loaded a ct rule. IPv6 defrag runs first then -- so ip6/inet
never see the fragment header and the break doesn't show up there.
netdev still sees it.

Thanks
Laveesh
