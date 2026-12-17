Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475835;
	b=q214dCsvGqLMBAGUJ320jZrWZm42f3bUKc2kDOkjBs+WNa/1/vC5kMzg6SKEE+C3xElP
	 UAXyOXg10qxNEsn+KM5SOMO4GwdG/flQajAeLDn1gpcx0aS/s3wCIfCHQQATLVCnU6ACW
	 7JWr+pNETiRYrdaW5oAEqXVpc+JoyKqSzYt94bMom1Rq4b9zUPhJzDgSET7ei63tgSZLT
	 I1ky4n+fHixYCHkxwGMMlnIppihBUTpc+E06O5yQdqpVSvziHxUlBdXUqixEIuudhL82y
	 9bSmSn7yFcw3yRXZd8+l997yCa0UBOAt0KemL7BxWSJxbEjrNlo51fiWyBiOOsE/Rpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475835;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lmaz9cNGBHSFcUxprIX3wnC/rmJrLhenEDX1OywjWtE=;
	b=T+JfqH93ksoPpLZ75mBJptr8tCUEvO2KHRilrbLPik7nQH9U1CDTnwUjDBcn1x55lVJs
	 OUNkp+RvV2Rt6RnFOkskCHuU1zOJmtgOoXMS7lX3mtRC6pLOfJzbZDqwi00CasCi+jfFq
	 OeDRs7p78gFN2XlZwbdYk9yN1rQGHXoTwqB7lGyyG/pLrSUXURXq8Ki0ewM/+M24qAXYH
	 vjaupd+pCSnyY3eIWcMHyfBQ+JBJX3mNji1ytN+gVMZfIntm8AvkfndkBTrAQDE9udIqz
	 R4Aqp3ZvL7gD/3iwbcIBwaAsB6yPjDQy8yMEnxUUMPD0RjgXt7UOvGRsm4BUr1kU+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VAVIBK/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45EE606A322;
	Thu, 17 Dec 2026 02:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAVIBK/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A25E1F01568;
	Thu, 17 Dec 2026 02:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475835;
	bh=lmaz9cNGBHSFcUxprIX3wnC/rmJrLhenEDX1OywjWtE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VAVIBK/KOFbjNxrf9Ey7ewYKdFjbm+PzPbDinjPff9xk2CFYI8HsAntHo0EPpo2qE
	 lANuecFFncPjjMPn5Gb4C8qt4LdjbkW4Gx/MWdKXOCBS9HqJksdi5YVOrWk3S8Na5k
	 cFXHaL+AK9EDTEOJZK/9yVTVePwje1vvzp2eyRQVNTgq7KbzqUZmWQOj2cDiur8XG7
	 NtOwavCZg+OfQP3HPYABMdJzjB7iXUd9rqTfEyTTGKCaQJ0Lk1J9D7SCM7xMtLrXQP
	 oBLctWklkOL013DO9/22oc4iiI9usYwV65hjj7SIWI0x2JpGTdWrl6MZBjkPM1wzvv
	 HwL13tFusm2Xw==
Subject:
 Re: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment search at AH
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Thu, 17 Dec 2026 02:50:34 +0000
Message-ID: <179747583482.3147.13315542055987519410@kernel.org>
In-Reply-To: <20261216015355.3183366-2-pablo@netfilter.org>
References: <20261216015355.3183366-2-pablo@netfilter.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes find_prev_fhdr() in
  net/ipv6/netfilter/nf_conntrack_reasm.c accept only HOP, ROUTING and…

--

netfilter: ipv6: stop the conntrack fragment search at AH

This patch limits the extension header walk in find_prev_fhdr() to Hop-by-Hop,
Routing and Destination Options headers. The search for a Fragment header
now stops at AH, so conntrack no longer reassembles a datagram whose Fragment
header comes after AH. A Fragment header placed before AH is still
reassembled.

> diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
> index e8830a5d6bb84..5910596727d17 100644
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

[Severity: Medium]
With this change, the defrag walker and the conntrack L4 parser no longer
cover the same headers. Can this let unreassembled fragments into
conntrack?

Take a datagram laid out as IPv6 -> [HOP/DEST/ROUTING]* -> AH -> Frag -> L4.
find_prev_fhdr() now returns -1 when it reaches NEXTHDR_AUTH.
nf_ct_frag6_gather() turns that into 0:

    if (find_prev_fhdr(skb, &prevhdr, &nhoff, &fhoff) < 0)
        return 0;

ipv6_defrag() then maps 0 to NF_ACCEPT:

    return err == 0 ? NF_ACCEPT : NF_DROP;

So the fragment is accepted without reassembly. It also skips the RFC 8200
check in ipv6frag_thdr_truncated().

Conntrack itself still parses past AH. nf_conntrack_in()->get_l4proto()->
ipv6_get_l4proto() calls ipv6_skip_exthdr(). That function skips AH and also
skips a Fragment header with offset 0:

net/ipv6/exthdrs_core.c:ipv6_skip_exthdr() {
    ...
            *frag_offp = *fp;
            if (ntohs(*frag_offp) & ~0x7)
                break;
            hdrlen = 8;
        } else if (nexthdr == NEXTHDR_AUTH)
            hdrlen = ipv6_authlen(hp);
    ...
}

Because of this, the first fragment is classified and tracked as a complete
TCP/UDP/ICMPv6 packet, although it holds only part of the payload. TCP window
tracking, NAT port rewriting and helpers would then all run on a partial L4
payload.

Every later fragment fails this check in ipv6_get_l4proto():

    if (protoff < 0 || (frag_off & htons(~0x7)) != 0) {

nf_conntrack_in() then increments the invalid counter and returns NF_ACCEPT
with no ct attached. The ruleset sees those fragments as ct state invalid,
and NAT is not applied to them.

Before this patch, both walkers handled the same header set: ipv6_ext_hdr()
plus ipv6_authlen() for AH, with the same IP6_MAX_EXT_HDRS_CNT limit. Any
datagram conntrack could parse was therefore reassembled first.

Now a sender can skip netfilter IPv6 defragmentation by putting an AH header
in front of the Fragment header. Transit nodes do not verify AH, so the AH
does not have to be valid.

The commit message only says reassembly still happens when the Fragment
header comes before AH. How should conntrack, NAT and the ruleset treat the
AH-before-Fragment layout?

Should ipv6_get_l4proto() or ipv6_skip_exthdr() also stop at a Fragment
header that follows AH? Alternatively, should such packets be dropped or
explicitly marked untracked, instead of having a ct entry built from the
first fragment alone?

>
> -		}
> -		if (nexthdr == NEXTHDR_NONE) {
> -			pr_debug("next header is none\n");
> -			return -1;
> -		}
> +
>  		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
>  			return -1;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216015355.3183366-2-pablo%40netfilter.org
