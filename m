Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943612;
	b=xlAdHa9CUPrTUSiGw30UQUtpy3/kVGra2tOqyUTh7JpWkiIkGPFZZQ002r1GYSv2U7CR
	 HgfHLG89ODNd8i+/FVOGEA7/IA1m3/WY5HPjDRWjKfaxCJ4uggDzYaKHrx6DbVV27VJSz
	 EMLBLFtGBaFGijxaDhFgRVISWrUSAVOiDAMW7Cp87Lces8Vw7SQAvGvJ09QQKqjfMN+fq
	 uBrnCclh8Zkoa8EORvzhzvzrE7WGWvATWIXPLDCw3JuARQeExU5cUYM7Lm9ooX6tWNg7p
	 Ze1zxapiPJ8ts6bkGAlIOForGesYf9vYvXx61m/1IZmGiZd6iBnpYnCpFv5gqTpWbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xbx8zYdzuAWPjZjZzCDR8+aKDoeTm8QoLA26QMnjjdg=;
	b=EhT7QOiX5hWzx4xw70RcZYD9sLdQYksR3z9fc8bRhoJTKso5ExdFDb9b2esOEH0+Jknh
	 G8n0n0DE9zwBzxaunXPf0ZqAfdwPmzinYbsSF+ISO7cBM9Gt0HTQVcVak3spBLdDIuZTg
	 yfMgZrrLqCqTi2t7U8mOR9CR5DuvDNXK776THZBivlWJolYL6mZSkiC0Mm4PCRqruPFDH
	 JZRQVy7zbsLq9txtmhVuNE3fLHiIaGy8IjZrp471c6oPfBjKdeFlh1z+Iz47LH0LKezbM
	 ZgHd/utnSDNTmYW4wrJNhiKuAMVIgIeUTZzbEPTfA5dgUPQDfHAU5qxzR5uZw8w4Zng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AlwAsJWn;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F28E606A31A
	for <netfilter-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F28E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AlwAsJWn
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SqZJ37ci9w1i//XsLxQ6NZLOLbTzrxUc92+Y+XwrRqE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797943608; v=1; x=1798548408;
 b=AlwAsJWnoZYeFRHN9Hb/GqWAZS1Vl8iYuUfwpk/RrofN+jLs+ZYHHRmyLa6wg/rnUza8ZYGb
 iWuQCqyYPGfnsDFpPDsvQ4NKvRwDUYA2JFiLVqeOGsh1zpgUJxXOE7rwYFPyg8V/C0JWtdq634l
 cpstsjGka5Zi9zDeYI5k/aPQ=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4b17a74b77f84825;
	Tue, 22 Dec 2026 12:46:48 +0000
X-Mizu-Trace-ID: 4b17a74b77f84825
X-Migadu-Flow: FLOW_OUT
Message-ID: <692a166e-249e-485f-a2cd-15937a3da706@linux.dev>
Date: Tue, 22 Dec 2026 20:46:46 +0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH nf] netfilter: nft_exthdr: fix reading past the end of an
 IPv4 option
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netfilter-devel@vger.kernel.org
References: <20261222122003.85994-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261222122003.85994-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/22/26 8:20 PM, Jiayuan Chen wrote:
> An IPv4 RR option looks like this:
> 
>    0      1        2         3..6     7..10
>   +------+--------+---------+--------+--------+
>   | type | length | pointer | addr1  | addr2  | ...
>   +------+--------+---------+--------+--------+
> 
> "ip option rr addr 10.0.0.1 drop" is expected to compare addr1 with
> 10.0.0.1. nft_exthdr_ipv4_eval() gets the start of the option from
> ipv4_find_option(), adds priv->offset (3) and copies priv->len (4)
> bytes from the skb.
> 
> However, an RR option with no address at all, e.g. "07 03 04", is
> valid and __ip_options_compile() accepts it. In this case the 4 bytes
> are copied from whatever follows the option, so the rule is matched
> against bytes that do not belong to the RR option.
> 
> All the options handled here carry their length in the second byte.
> Check priv->offset + priv->len against it before the copy, like
> nft_exthdr_tcp_eval() already does.
> 
> Found by an LLM while reviewing an internal commit that uses
> "ip option".
> 
> Fixes: dbb5281a1f84 ("netfilter: nf_tables: add support for matching IPv4 options")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>  net/netfilter/nft_exthdr.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
> index 861bab93f435..a2f85a75b489 100644
> --- a/net/netfilter/nft_exthdr.c
> +++ b/net/netfilter/nft_exthdr.c
> @@ -144,6 +144,7 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
>  	u32 *dest = &regs->data[priv->dreg];
>  	struct sk_buff *skb = pkt->skb;
>  	unsigned int offset;
> +	u8 optlen;
>  	int err;
>  
>  	if (skb->protocol != htons(ETH_P_IP))
> @@ -156,6 +157,11 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
>  	} else if (err < 0) {
>  		goto err;
>  	}
> +
> +	if (skb_copy_bits(skb, offset + 1, &optlen, sizeof(optlen)) < 0 ||
> +	    priv->offset + priv->len > optlen)
> +		goto err;
> +
>  	offset += priv->offset;
>  
>  	if (nft_skb_copy_to_reg(pkt->skb, offset, dest, priv->len) < 0)


Looking at this again, there are more problems in ipv4_find_option().
It calls __ip_options_compile() with skb == NULL, which is the
setsockopt() mode:

- CIPSO and unknown options need ns_capable(net->user_ns, CAP_NET_RAW).
  This is checked against current, which has nothing to do with the
  packet, so whether "ip option ..." matches such a packet depends on
  the task that happens to be running.
- LSRR/SSRR need pointer == 4, so "ip option lsrr exists" does not
  match a packet whose pointer is 8 or more.


Stop using __ip_options_compile() here and walk the options with a small loop.
We can also drop the ip_options copy and the switch on opt->srr/rr/router_alert,
so the code gets smaller


Something like below:



diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
index 861bab93f435..ac41a338a4d3 100644
--- a/net/netfilter/nft_exthdr.c
+++ b/net/netfilter/nft_exthdr.c
@@ -79,15 +79,13 @@ static void nft_exthdr_ipv6_eval(const struct nft_expr *expr,
  * If the first fragment doesn't contain the End of Options it is considered
  * invalid.
  */
-static int ipv4_find_option(struct net *net, struct sk_buff *skb,
-			    unsigned int *offset, int target)
+static int ipv4_find_option(struct sk_buff *skb, unsigned int *offset,
+			    unsigned int *optl, int target)
 {
-	unsigned char optbuf[sizeof(struct ip_options) + 40];
-	struct ip_options *opt = (struct ip_options *)optbuf;
+	unsigned char optbuf[MAX_IPOPTLEN];
 	struct iphdr *iph, _iph;
-	bool found = false;
-	__be32 info;
-	int optlen;
+	unsigned char *opt;
+	int optlen, i, l;

 	iph = skb_header_pointer(skb, 0, sizeof(_iph), &_iph);
 	if (!iph)
@@ -97,43 +95,30 @@ static int ipv4_find_option(struct net *net, struct sk_buff *skb,
 	if (optlen <= 0)
 		return -ENOENT;

-	memset(opt, 0, sizeof(struct ip_options));
-	/* Copy the options since __ip_options_compile() modifies
-	 * the options.
-	 */
-	if (skb_copy_bits(skb, sizeof(struct iphdr), opt->__data, optlen))
-		return -EBADMSG;
-	opt->optlen = optlen;
-
-	if (__ip_options_compile(net, opt, NULL, &info))
+	opt = skb_header_pointer(skb, sizeof(struct iphdr), optlen, optbuf);
+	if (!opt)
 		return -EBADMSG;

-	switch (target) {
-	case IPOPT_SSRR:
-	case IPOPT_LSRR:
-		if (!opt->srr)
-			break;
-		found = target == IPOPT_SSRR ? opt->is_strictroute :
-					       !opt->is_strictroute;
-		if (found)
-			*offset = opt->srr;
-		break;
-	case IPOPT_RR:
-		if (!opt->rr)
-			break;
-		*offset = opt->rr;
-		found = true;
-		break;
-	case IPOPT_RA:
-		if (!opt->router_alert)
-			break;
-		*offset = opt->router_alert;
-		found = true;
-		break;
-	default:
-		return -EOPNOTSUPP;
+	for (i = 0; i < optlen; i += l) {
+		switch (opt[i]) {
+		case IPOPT_END:
+			return -ENOENT;
+		case IPOPT_NOOP:
+			l = 1;
+			continue;
+		}
+		if (i + 1 >= optlen)
+			return -EBADMSG;
+		l = opt[i + 1];
+		if (l < 2 || l > optlen - i)
+			return -EBADMSG;
+		if (opt[i] == target) {
+			*offset = sizeof(struct iphdr) + i;
+			*optl = l;
+			return target;
+		}
 	}
-	return found ? target : -ENOENT;
+	return -ENOENT;
 }

 static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
@@ -143,19 +128,23 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
 	struct nft_exthdr *priv = nft_expr_priv(expr);
 	u32 *dest = &regs->data[priv->dreg];
 	struct sk_buff *skb = pkt->skb;
-	unsigned int offset;
+	unsigned int offset, optl;
 	int err;

 	if (skb->protocol != htons(ETH_P_IP))
 		goto err;

-	err = ipv4_find_option(nft_net(pkt), skb, &offset, priv->type);
+	err = ipv4_find_option(skb, &offset, &optl, priv->type);
 	if (priv->flags & NFT_EXTHDR_F_PRESENT) {
 		nft_reg_store8(dest, err >= 0);
 		return;
 	} else if (err < 0) {
 		goto err;
 	}
+
+	if (priv->offset + priv->len > optl)
+		goto err;
+
 	offset += priv->offset;

 	if (nft_skb_copy_to_reg(pkt->skb, offset, dest, priv->len) < 0)
--
2.43.0

