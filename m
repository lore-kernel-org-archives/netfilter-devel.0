Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378000;
	b=ozismk73Xz6UTvZ1o+AHEDzKCuuxPICnhw0t+SNOA1Nl7NLCdCp1QIXMbXQZ5KqMEhnB
	 EQBmbZCcEdKNiPBHPeB1IvDgbRfymP4/GIucmFEapVT4uSn5RTPLArK6UqKemgjmNhqEO
	 oANrKK0iwTgmXiiHQbsu6M56cLpzs5cwVtM4ldV79gHWknenajjKzm5HD/C30hR96uLuK
	 7rwZITEv6Yo6MhGIxHuuEn9W7gcOgJzWUKNm/49r5r0zc2DOVlQbEYKNVf6AoLdgqHvgo
	 MXkGsjXz1wp47pCszWSUMd+zMLtDQFjWadEh2Jiick5zfQRdp+LxrX+SON/yMzFK1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378000;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=BfqN/9Bs3omlItU4gPYH9vaP12piT8TcGFdgWURNBZI=;
	b=NNTfe+DVPmzZjdXHBNcIqq3timDGrZJDL5bLOR5sdjFWefcEgsDZMABEpUrlLtt80eiI
	 3lhVQMKRwWsAu3/uLGUNoR7d1dBp2f1gPQNRIOwYRpQAODugzfzHrutUqeIM7nWXs0Epl
	 Jv/j3SFyJhiMBKEpoB0deexqYu8j0wGp22cAN78FNMPzSZND8sgZy0CBR6cNpYzGTQBqs
	 ZNYnTmP3dhtgi5Kn9ns/QaTw3ZHNjASpEfVXpNDAOn4Qgd+OhEV6OQa9qEDOy90PZfiOa
	 uGHKKUpkd+NoszfSTaVYH1NjHZGimg5G5OcZGWUBEaNuzseQS7O68+zmjYQ3J1yjjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=GIxmEbNo;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914C0606A31A;
	Sun, 27 Dec 2026 13:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=GIxmEbNo
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jy0c52m73z9wFT;
	Sun, 27 Dec 2026 14:26:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798377989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BfqN/9Bs3omlItU4gPYH9vaP12piT8TcGFdgWURNBZI=;
	b=GIxmEbNojcfCevS6us2LqEaa8nr2mAtuy9AS8rSROvmj9FoV52EHdF3vSJPeCmFzDILN+T
	jSwL40Q6mHdzyh2M4a2vHJnvAra1MWtspdEUu7J0ByaDEcf58qlYw0asVDODd29+J09epc
	O8uTCNaspu3gkRlsZwJmXl3Anx1d+fOP6KV7DEUQKFc34jGXNJ/jlFsOzFTax2Qvm1u4HW
	BTAYVOTZ4O1wkXSVa+f/T8WVfEBg82P1hcdkB+NhxDNjPGD/PNHeyBZOazgKlE4mtuFll3
	2s5Hm3UQy5V/ZyjnSf2hYijwOoKvuKf4YMe9Sl/kImsJrJnSKyMUzPctOFqafg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Xavier HSINYUAN <XavierHsinyuan@outlook.com>
Cc: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org
Subject: Re: [RFC net-next v3 08/15] net: ipxlat: add IPv4/IPv6 header and transport translation
Date: Sun, 27 Dec 2026 14:26:18 +0100
Message-ID: <20261227132618.330306-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TYTPR01MB110001AC298F26BC119CBA274CA24A@TYTPR01MB11000.jpnprd01.prod.outlook.com>
References: <cover.1796635693.git.ralf@mandelbit.com> <646773470bc0fd32535e2f19df038daf8abb0d16.1796635693.git.ralf@mandelbit.com> <TYTPR01MB110001AC298F26BC119CBA274CA24A@TYTPR01MB11000.jpnprd01.prod.outlook.com>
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
X-Rspamd-Queue-Id: 4jy0c52m73z9wFT

On Sun, 27 Dec 2026 00:49:53 +0800, Xavier HSINYUAN <XavierHsinyuan@outlook.com> wrote:
> Hi Ralf,
>
> Thanks for this series! I noticed a few issues, hoping these comments
> don't put a damper on your holiday. :)

Hi Xavier,

not at all, thanks for spending some of yours on it!

[...]
> >+	/* replace outer L3 area: drop IPv4 hdr, reserve IPv6(+Frag) hdr */
> >+	ipxlat_replace_l3(skb, old_l3_len, new_l3_len, new_l3_len);
> >+	skb->protocol = htons(ETH_P_IPV6);
>
> ipxlat_replace_l3() moves skb->data back, and then writing the IPv6
> header will overwrite the old L2 header and possibly part of the XDP
> metadata before it. However, skb->mac_header and skb_shinfo(skb)->meta_len
> are left unchanged.
>
> This could surprise callers that still rely on that stuff after
> translation. For example, in IPv6 PRE_ROUTING, nft_payload_eval() uses
> skb->mac_header for NFT_PAYLOAD_LL_HEADER, so an `ether saddr` expression
> would read bytes from the IPv6 header instead of the original source
> macaddr.
>
> Since ipxlat seems to focus on the network and transport layers rather
> than the L2 (and XDP), could we unset the skb's L2 and XDP metadata here?
> This would help expose callers that still depend on the original L2
> headers or metadata, without requiring the translation engine to preserve
> or update all this stuff during translation. Would this be a reasonable
> approach?

Yes, agreed, the translated packet shouldn't carry any L2 or XDP state
from the original one. Sashiko flagged the stale mac header as well, but
missed the metadata.

For the mac header I'd rather reset it to an empty one at the network
header than unset it, as the IPv4/IPv6 tunnels do on receive, since some
receive paths assume it is set. For example, tcp_reqsk_record_syn with
TCP_SAVE_SYN == 2 uses skb_mac_header and skb_mac_header_len without
checking skb_mac_header_was_set. nft_payload and xt_mac handle an empty
one just fine. So v4 will do skb_reset_mac_header, skb_reset_mac_len and
skb_metadata_clear (like lwtunnel does) once the outer header is
replaced, which also takes care of the stale h_proto you mention below.

[...]
> >+	/* replace outer IPv6 header with IPv4 in-place */
> >+	ipxlat_replace_l3(skb, old_l3_len, new_l3_len, new_l3_len);
> >+	skb->protocol = htons(ETH_P_IP);
>
> For 6->4, a large IPv6 exthdr chain after defragmentation can grow
> headroom enough to overflow the skb->{network,transport}_header
> in ipxlat_replace_l3().
>
> How about also checking whether the new skb header offsets would be
> truncated and rejecting the translation if so? That would catch this
> before the skb is reinjected into the IPv4 stack.

Good catch. The validation bounds the offsets relative to skb->data and
ignores the headroom, so a shrink by a long enough chain wraps them.
Defragmentation makes this reachable on ordinary links, since chains
longer than the stack's 12-header limit escape the first-fragment check
and can continue into later fragments.

In v4 the header walk will stop at IP6_MAX_EXT_HDRS_CNT like the stack's
own parsers, which bounds the chain by the first fragment, and on top of
that the translation will check that the new offsets fit and reject it
otherwise, as you suggest.

> Separately, for ethernet packets, h_proto is still 0x86dd after 6->4
> translation, so issues mentioned for ipxlat_46_translate() should still
> apply here too.

Right, covered by the above.

[...]
> >+	ipxlat_64_build_l3_hdr(net, iph4, &outer6, tot_len4, frag_off,
> >+			       l4_proto4, pi->saddr4, pi->daddr4,
> >+			       outer6.hop_limit, frag6,
> >+			       max_t(u16, 1, skb_shinfo(skb)->gso_segs));
>
> For skbs with SKB_GSO_DODGY set, skb_shinfo(skb)->gso_segs can still be
> zero here (for example, on skbs received from virtio-net). In that case,
> only a single IPv4 ID is reserved when DF is unset, even though TCP or
> UDP-L4 GSO needs one IPv4 ID per segment. As a result, different packets
> may end up with the same IPv4 ID, which may confuse the receiver's
> reassembler if they get fragmented after translation.
>
> How about computing the segment count before reserving the IDs for
> SKB_GSO_DODGY & ~SKB_GSO_UDP? Legacy UFO still needs only one IPv4 ID
> since all its fragments belong to the same UDP datagram.
>

Agreed, I forgot that gso_segs isn't trustworthy for DODGY skbs. v4 will
compute the segment count from gso_size in that case, keeping a single
ID for legacy UFO.

Thanks again for the careful review!

-- 
Ralf Lici
Mandelbit Srl
