Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798557812;
	b=ffGOjlVX5gqqOWweTqnt2nKXmqrwJacKHAoeRS9dliU0kDKdkam3chGJQYmLAz2qUeqN
	 +hO8NZsnEvbdXqZdl6iQQmvr0dHL47ovAqmpdMgM7c9jBjRokBleJOE1ZJAOl/i8TJ2PJ
	 HaV9ksemCad3J/RzSqwS9gpjfX+11YI1xT0WxvU/XoVnq0EKxOipZjc9lZZq+bPm1kfkc
	 oXuFSf7PYEackckjoFjRbcFpb5VujSpahMqwwjBdGOFQ4xfPnfGNsh8KQuaOdjVDaPR30
	 mq0H2R0Z4/H/VGrF/JD2cm3j5CSSmNdFEb52K3hu50waiFh2VMQqcQcLRtvhku3trxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557812;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=bgH7WQQmx6MfTnIHLXIhACgxK4/meuXhEsipFcrWrL0=;
	b=A4Qfk2YVGVKZZBINWub3VRpXAxIySoORC1FB72pWUUn9ZueKY7Se+HR+3eeQP53HFtwM
	 WhyBDXKZ0aXWJ5xNiGXy960gEADAzUvmVnpn9JCQ4AZMBUgNrIB2zi8hIIg7K+wBBkXQe
	 txVh2zKgFkl8fIyDsivXTmtmShI+NnH0wooI/ApkFBpoBkGH02vzV9WQFVJrIZ5JWhH5X
	 em+mXLa9uyOV+yJB6werFgmEWfVR5/lokoGJb167gi+xu5o2NacsGNuptpQJR2/cJwmyz
	 7nlnWNemUU81rqlRU/E/V47WSCK1Y2wp+Tq3r18Y5CSeY8mYKXFsBKE+zX4bBws1z2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=FcZoYRUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C07606A335
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 15:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C07606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=FcZoYRUM
ARC-Seal: i=1; a=rsa-sha256; t=1798557803; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZEeVA2hje8uQfC8QQ+pKYp8w7DlqZOba5BsJv2+2MzFXQnYuzOdXuPXarUq+t0W3w2j01K6j7u78bkAp3rAHmMnoBj7vHVTbikNSaLGFTk5dABnJk8+8MXuy6jWEEkrha7uOld78C/9ANU4Gb7G14KwCVhwtCcHDkZs0Rbwf2Ew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798557803; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bgH7WQQmx6MfTnIHLXIhACgxK4/meuXhEsipFcrWrL0=; 
	b=DnVgLNyUSpWMH6EJ8W6DlqhZNGu36JsAmHXo6y0CPV7DYRfX8Bd2BktUENSMOTSkTFHxZzBSYsE2sLjwtzHXV7cOXdvKB0YtKWUJ0bmKj412l5wSBZYhby4Jr8s667ueHUn/ICmuYoSwlsznku/WXZFhQp2eFUzk/pagYlUG0Hs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=FcZoYRUM/x3cLGJwsQQNYXFPGvYsaS4px7oZR1cE9np8tqqPxmHNCiqYOwJy0l7oWJOBNalESBUsQxx5b4ELdUsemg7a4HRsBOEF81cn9laooR8VohoEcW7vBNNmeZbsmvrQUjftYiaR7bdOI8oftbtRpuaoMN2ar+QDK6yGZzk=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=bgH7WQQmx6MfTnIHLXIhACgxK4/meuXhEsipFcrWrL0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798557800843910.8487089069255;
	Tue, 29 Dec 2026 07:23:20 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v2 1/2] netfilter: nft_meta: do not set pkt->ethertype if validation fails
Date: Tue, 29 Dec 2026 07:23:11 -0800
Message-ID: <20261229152312.7907-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208013130.2183800-1-pablo@netfilter.org>
References: <20261208013130.2183800-1-pablo@netfilter.org>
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

On Tue, Dec 8, 2026 at 02:31:29AM +0100, Pablo Neira Ayuso wrote:
> If PPPoE and Q-in-Q inspection fails, then do not override
> pkt->ethertype which is set to skb->protocol by nft_set_pktinfo_unspec().
[...]
> @@ -347,18 +348,24 @@ static void nft_meta_pktinfo_may_update(struct nft_pktinfo *pkt)
>  	nhoff += skb_network_offset(skb);
>  	switch (ethertype) {
>  	case htons(ETH_P_IP):
> -		if (__nft_set_pktinfo_ipv4_validate(pkt, nhoff))
> +		if (__nft_set_pktinfo_ipv4_validate(pkt, nhoff)) {
>  			nft_set_pktinfo_unspec(pkt);
> +			valid = false;
> +		}
>  		break;
>  	case htons(ETH_P_IPV6):
> -		if (__nft_set_pktinfo_ipv6_validate(pkt, nhoff))
> +		if (__nft_set_pktinfo_ipv6_validate(pkt, nhoff)) {
>  			nft_set_pktinfo_unspec(pkt);
> +			valid = false;
> +		}
>  		break;
>  	default:
> +		valid = false;
>  		break;
>  	}

On a double-tagged frame whose inner ethertype isn't IP, say ARP or
LLDP, this default: case now reports 0x8100 (skb->protocol) instead of
the inner one. "meta protocol arp" stops matching such traffic.

I think that's intended. sashiko's review of v1 already flagged that
with ethertype set to ARP and nhoff 0, a bridge ARP write could go
somewhere unintended. Just wanted to check before assuming so.

Thanks
Laveesh
