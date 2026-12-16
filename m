Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421777;
	b=e1qYmr9KUzIMwie5mW/bf5kLu8XUBKatahcJz3gUZ+XqHhkOHsQndd+aJSTgK+WQ4bdF
	 pZUu6EdKa9T89dpYMTuf6GM9ho4SM5Om0i8dmqSK/k26vAwtIgQyPj9gsdQdfX+eE/WiY
	 bjuXdH2dKO5kqBajLCqjRXBRb7attH5TN1XU8JBQbytcT2w1JoQnTuWeFfVlmSpLaGF9V
	 5bY3ldyqm/82Bb9J0VxGK/nhJMxp/LwaaciDBLdGzJHsZS+cdwPCYcAcC2MOF6wAyx41L
	 ktQkuY+qdOBKzB/af54+ldRE1kKZ4W0leXd4ValtzWXjLH9nrDC1as/JoPbxhX+dpWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421777;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=sLZLvraMhmXvMTyB4qI58AGOpgiZchhWdecKFC44FTM=;
	b=YjDGNrEniVsYAw0c9uIIMALfZ9OdMZxcfHx81adK/cvGabGeEbAgIcuaiFCO0aOKvBwL
	 VAlNpPhSLRaRY3B4lQxYTHmo6xZ0C46Z/CXj7cwWn5kWRaHb1tIekQPyA1hTLlB2W4/8+
	 MBzDS20wFrW1WJKv2m0KdPAcBa7DlbPaP2k9MZsVDByjuf189nL13nI3BLjXHRzQeitC9
	 jDKFFiMqtK6aYbgkW490QFsUE6EgPKa5LJmJqutHENbh/VBQBic1e9AVjx8Mi6VNhdbBI
	 4EMWsgEuevrijrfXi5uWJJI9PRiIVSTGMu3zduaYhXRxJp6Zy0BO2fNTxdQc9gsFecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HSj9NS1O;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1F85C606A31D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F85C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HSj9NS1O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421775;
	bh=sLZLvraMhmXvMTyB4qI58AGOpgiZchhWdecKFC44FTM=;
	h=Date:From:To:Subject:References:In-Reply-To:From;
	b=HSj9NS1Ota5NLoL0RCQvXLks1zqnYRcSObi5Hrrhy2yG3qbf545k5p+TYXXj7OAiy
	 EN51dk9BU2ovhniyw7qLxaau4O23W/12cK2qPF5bkAiqGK2cILZMQmlGgsWsFuFFoM
	 fKmFhME0x0NkmJ0ATZa149UC3JraUBP7SEUUgPdzpJZfkjnU4+6hMBF40avyglRVQl
	 sIeTpv7KXqUwDDQaBeB2yYdE6TxeNjvEMGz7P29phpgiIFo5e359Xo3Usz+5Kal0TN
	 0ciTJNP7sXYJpRSGpZw4wp+s5gq39z4qfbTQGLyUbbB4d1F36Nam/5LFH5vbA3IgoO
	 MBCuBSvYENt/A==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 40DCA6005C
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:49:35 +0100 (CET)
Date: Wed, 16 Dec 2026 12:49:32 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment
 search at AH
Message-ID: <ayJ6zD3v0OTEPjqw@chamomile>
References: <20261216114830.3256632-1-pablo@netfilter.org>
 <20261216114830.3256632-3-pablo@netfilter.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216114830.3256632-3-pablo@netfilter.org>

This is duplicated, please ignore.

On Wed, Dec 16, 2026 at 12:48:26PM +0100, Pablo Neira Ayuso wrote:
> From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
> 
> find_prev_fhdr() looks beyond an IPv6 Authentication Header (AH) for a
> Fragment header. Reassembly there can change data covered by AH before
> IPv6 input processes AH.
> 
> Stop the search at AH. Conntrack still reassembles fragments when the
> Fragment header precedes AH.
> 
> [ Replace ipv6_ext_hdr() by explicit checks for HOP, ROUTING and DEST,
>   and remove redundant existing checks. --pablo ]
> 
> Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
> Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
> Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
> ---
>  net/ipv6/netfilter/nf_conntrack_reasm.c | 15 +++++----------
>  1 file changed, 5 insertions(+), 10 deletions(-)
> 
> diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
> index e8830a5d6bb8..5910596727d1 100644
> --- a/net/ipv6/netfilter/nf_conntrack_reasm.c
> +++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
> @@ -417,13 +417,11 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
>  		struct ipv6_opt_hdr hdr;
>  		int hdrlen;
>  
> -		if (!ipv6_ext_hdr(nexthdr)) {
> +		if (nexthdr != NEXTHDR_HOP &&
> +		    nexthdr != NEXTHDR_ROUTING &&
> +		    nexthdr != NEXTHDR_DEST)
>  			return -1;
> -		}
> -		if (nexthdr == NEXTHDR_NONE) {
> -			pr_debug("next header is none\n");
> -			return -1;
> -		}
> +
>  		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
>  			return -1;
>  
> @@ -433,11 +431,8 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
>  		}
>  		if (skb_copy_bits(skb, start, &hdr, sizeof(hdr)))
>  			return -1;
> -		if (nexthdr == NEXTHDR_AUTH)
> -			hdrlen = ipv6_authlen(&hdr);
> -		else
> -			hdrlen = ipv6_optlen(&hdr);
>  
> +		hdrlen = ipv6_optlen(&hdr);
>  		prevhdr = nexthdr;
>  		prev_nhoff = start;
>  
> -- 
> 2.47.3
> 
> 
