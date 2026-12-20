Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731465;
	b=xFoTgQFpFLoO0YPEZUmX42sy2XViA06wGpPmEEGqY9QLkSOh6fLyDkCp/aOFWnxSSewh
	 sRSEB4zEPf5Ftuv09dkhml1Aa10T+hF722djUY/gf+VODhwSwKexPB559msHyUzW6SOfT
	 yjSyiVapAt3aHn7r1GSBDPrF4kCOV+pxr4dnduATW7h+dC/rvnk84A28uufUWehTsVdjC
	 jik+wI3KIbkBhffrORZw+NNitLCRz1Dk/CGP1xOASaXk+ijIDCWBhL2SwpwGYd+vME3VL
	 jfncM0vbTiV4+3g7SpLad4kfF+Vq8SnrZK7pArb7uDj+mWvvu5amFMHX+RdqFQlikxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bc1F6al46TSfBBnNyIE2X2tB0qIEWb7bjHk2gtxMj5c=;
	b=RxT3YXKWToR8+ZKJ4rxO5LCpkrPlzdllauU3GDLFIncYSKnXG9L35DYpmzRT8JckmQhf
	 S6ArRJax/MF3B8l7kMsURLiGAKpQUf9u8+WEN0r52aiAW3MKDYRzHYi2NZjz1NdSuNyB8
	 QScCiTMaxppYAhFUz17m7zUiLWVYP42LMydxmTrTvSE8PtmUaZgrBJDQLpbVDGpEbaXO6
	 QqeCzR1GIUzhGSsQSeWoBWs5MYdR/5uOp11meKhMSEkR/YLg0pZvVuorYVV7LpmpA85CD
	 htV06POFjadFHljlfHZqpUhx3wJzuQ9ppajHHDi4K4cnDbx7uuRQgTngOcYRKGJ9UgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2vOoPFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3306606A338;
	Sun, 20 Dec 2026 01:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2vOoPFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028B41F000D9;
	Sun, 20 Dec 2026 01:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731464;
	bh=bc1F6al46TSfBBnNyIE2X2tB0qIEWb7bjHk2gtxMj5c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P2vOoPFYN41Ls5JEr9yjBMYxx5Ha0ajBg4HgvTSa6dI4My5dYfw8EaDHHZMf07fFr
	 jZYOa2wl10YT+FSOw9bFGnlfJ5TJOJ0c0x3d0Dhck4Ox3lNBQI1kw3ME20VUAS5ycb
	 KtuWSTI9SZ+snKvlqb+55WEaLyUxVUoUndUvbXK9H6YSgtYT7FUfmS8bqXs16CNQRU
	 VCpxE/odq8wp/vIB1+M4+/+tYQt6VUCzxY2xBubjVQD6Y8DOlBYLyWXKNwcY884BkO
	 VrlOdVGVnw/Nac8CSgpK73A3WL/6N2ab/fiqPLHfidZZ8JFT7IOFN4qXjaIoKBodSA
	 hzzUt30REMxBA==
Subject: Re: [PATCH net-next 04/14] netfilter: ctnetlink: support port filters
 for SCTP
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Sun, 20 Dec 2026 01:51:03 +0000
Message-ID: <179773146355.3147.7072905100193255755@kernel.org>
In-Reply-To: <20261219010440.3670534-5-pablo@netfilter.org>
References: <20261219010440.3670534-5-pablo@netfilter.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete because GRE has the same bug the patch
  fixes for SCTP.
- [Low] The commit message describes a user-visible bug that destroys
  state, yet the patch has no Fixes: tag.

--

netfilter: ctnetlink: support port filters for SCTP

This commit adds IPPROTO_SCTP to the protonum switch in
ctnetlink_filter_match_tuple(). With it, CTA_PROTO_SRC_PORT and
CTA_PROTO_DST_PORT filters are compared for SCTP conntrack entries.
Before this, those filters were accepted for SCTP but never compared, so
filtered dumps and filtered deletes matched every SCTP entry.

> netfilter: ctnetlink: support port filters for SCTP
>
> The kernel side filtering of ctnetlink compares CTA_PROTO_SRC_PORT and
> CTA_PROTO_DST_PORT only for TCP and UDP entries. The SCTP l4proto parses
> these attributes into the filter tuple, so a filter such as "protonum
> SCTP, src port X" is accepted, but the port is not compared and every
> SCTP entry matches. A filtered dump then lists all SCTP entries, and a
> filtered IPCTNL_MSG_CT_DELETE removes all of them.

[Severity: Low]
Should this patch carry a Fixes: tag?

The commit message describes a bug: a filtered delete meant for one SCTP
port removes every SCTP conntrack. The subject reads like a new feature,
though, and there is no Fixes: tag, so stable trees may not pick this up.

The TCP/UDP-only switch in ctnetlink_filter_match_tuple() comes from
commit cb8aa9a3affb ("netfilter: ctnetlink: add kernel side filtering for
dump"). That commit limited port filtering to TCP and UDP flows. It did
not reject port flags for other protocols whose l4proto parses them.

Would something like this fit:

Fixes: cb8aa9a3affb ("netfilter: ctnetlink: add kernel side filtering for dump")

Or would the later commit that added CTA_FILTER support to the flush path
be the better reference?

> diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
> index 3faa8f0f8f35e..a553102745ed6 100644
> --- a/net/netfilter/nf_conntrack_netlink.c
> +++ b/net/netfilter/nf_conntrack_netlink.c
> @@ -1127,6 +1127,7 @@ static int ctnetlink_filter_match_tuple(struct nf_conntrack_tuple *filter_tuple,
>  	switch (ct_tuple->dst.protonum) {
>  	case IPPROTO_TCP:
>  	case IPPROTO_UDP:
> +	case IPPROTO_SCTP:
>  		if ((flags & CTA_FILTER_FLAG(CTA_PROTO_SRC_PORT)) &&
>  		    filter_tuple->src.u.tcp.port != ct_tuple->src.u.tcp.port)
>  			return 0;

[Severity: High]
Does GRE have the same over-match that this patch fixes for SCTP?

In nf_conntrack_proto_gre.c, nf_conntrack_l4proto_gre uses the same
shared port helpers as SCTP:

	.tuple_to_nlattr = nf_ct_port_tuple_to_nlattr,
	.nlattr_tuple_size = nf_ct_port_nlattr_tuple_size,
	.nlattr_to_tuple = nf_ct_port_nlattr_to_tuple,
	.nla_policy	 = nf_ct_port_nla_policy,

So a CTA_FILTER request with protonum IPPROTO_GRE and the PROTO_SRC_PORT
or PROTO_DST_PORT flags is accepted along this path:

ctnetlink_alloc_filter()
  ctnetlink_parse_tuple_filter()
    ctnetlink_parse_tuple_proto()
      nf_ct_port_nlattr_to_tuple()

nf_ct_port_nlattr_to_tuple() stores the value in src/dst.u.tcp.port,
which aliases gre.key, and then returns 0.

The switch in ctnetlink_filter_match_tuple() still has no IPPROTO_GRE case
and no default. GRE entries therefore skip the comparison and the function
returns 1.

That would mean a filtered dump for "protonum GRE, port X" lists every
GRE conntrack. A filtered IPCTNL_MSG_CT_DELETE would delete every GRE
conntrack in the netns, through this path:

ctnetlink_del_conntrack()
  ctnetlink_flush_conntrack()
    nf_ct_iterate_cleanup_net()

The commit message's reasoning about the same offset also holds for
gre.key. It is a __be16 at the same offset in the union. Nothing else in
the series appears to handle GRE.

A related case is a protonum that resolves to an l4proto without
nlattr_to_tuple. One example is the generic l4proto, used for GRE when
CONFIG_NF_CT_PROTO_GRE is disabled. There, ctnetlink_parse_tuple_proto()
neither parses nor rejects the port flags:

	l4proto = nf_ct_l4proto_find(tuple->dst.protonum);

	if (likely(l4proto->nlattr_to_tuple)) {

Those filters are silently ignored as well.

Would it make sense to add IPPROTO_GRE to this case list too? The other
option is to reject proto filter flags that ctnetlink_filter_match_tuple()
cannot handle for the given protonum.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219010440.3670534-2-pablo%40netfilter.org
