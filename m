Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858318;
	b=eAmnqNi3bYYSgVlf+CJQFwYQGBJJJLoQHm+D/4bHZPFyQ0JtaOLYaTTYCl1Tq4Dh6mFL
	 LMUTj/TIEcF3kbGkgaZvC2T/gBV/yDF4iBiszdqx2QjJzLfkB3gBNJbSMmVamaj7KV5tv
	 VuVUFLi2BLv874PNifflvWiFJtICyO6EvJwU2DItfBJlyms2fllrhbsjV/2CcFS9/Snis
	 mI3yMVCPmjGJfWZSSrt/ayeCR0LcbZlP39NGphXLfNQPmA8pdAy+wBGwnJo6opgAvw44Y
	 BTCzWpxLgoaBYnyBrjOSfUpw0AZ7Iwa3JDOZ55o/mJCbGyI1UaA/dAQKPb5xMHPpf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858318;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=cDXrvwqkjg6w9KMsQsxmu8ORDblRGGx0kb7XQbf8GLs=;
	b=vQN+cQTL7xHkWSGL+pSqG1sfThmhUzBnuVqSg/BRzJsE2ddDmO6X+kUP5Mgo8g28cqGK
	 eJalT1esUZknpN0enAm+As4OPQazvXkVDH3B3cxCSrUXmigxkO8/Roda68rCHQzNCVuED
	 zmU6Re7ol7UtpGdblUFIesDUxMrnPoFlXXXFL0zAF8QK6MTZEJgs5iu6w9rFs/ReMkW2t
	 SfogejO0uHmHI+MCSC3kpDxPSlteaSUBzvd6cSoOZ5I6w1tLK+6p+M8fk1RLTryRwBXF2
	 Z4UVFN7/d57crxHQTZ7370rKWASKsn8CltkegroBxHoATmSxNEg9HwQwYYpK/0zWeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=vLMvRvyq;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1143D606A31A
	for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1143D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=vLMvRvyq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797858316;
	bh=cDXrvwqkjg6w9KMsQsxmu8ORDblRGGx0kb7XQbf8GLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vLMvRvyqKfDelGXBwF8ZTUKhsyWSGZIUa3NkGn2Vx7lJs72EeRLOzho/3sUMBMb9B
	 3/gLIzofMjQRVf0HfNBFP3CyGvZMaY1Z93M7cGNl/+F4Of7RLqbe2CCNwiX5d/GuyD
	 I9r3/qbGAXg8K8Am8j5Zpa4wC0nlW7wp4ZtlJs9F/ZI+PTdSPEqM0yxyUVExNcviXR
	 iVvpuK3zWU2lQevDtY+Hal5L8fjlhSLSXwBDKCfVvmCEH+db1+FXaSFe6N8ucigv/O
	 9XWTbNfEcU9haDLqdVUHeFXuqoPWpymemMuOuybmwXJRLkguGSnbqnSqn00zui5cCS
	 NQtlKD5RsGhyQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 4741C6005A;
	Mon, 21 Dec 2026 14:05:16 +0100 (CET)
Date: Mon, 21 Dec 2026 14:05:13 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: =?utf-8?B?5YiYIOemuemTrQ==?= <liuyuming918@outlook.com>
Cc: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [REPORT][UPDATE] nft_inner stale parse context: DROP-rule bypass
 demonstrated
Message-ID: <aykkCV4qcZ3L4ZNE@chamomile>
References: <MW4PR20MB539807932554E6DD17095B569D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <MW4PR20MB539807932554E6DD17095B569D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>

On Sun, Dec 20, 2026 at 10:58:26AM +0000, 刘 禹铭 wrote:
> Hello netfilter maintainers,
> 
> Follow-up to my earlier report today, "[REPORT] netfilter: nft_inner: stale per-CPU parse context across different flags/hdrsize". I extended the dynamic PoC to use a real drop verdict. The stale cache can bypass an intended nftables DROP rule, not merely produce a counter mismatch.
> 
> Same 128-byte IPv4/UDP packet as before; X=11223344 at wire36, Y=deadbeef at wire70, inner IPv4 saddr at wire62=0a000001. Rules were accepted via raw NFTA_INNER_EXPR attributes and ended with counter drop:
> 
> 1. ABDROP: A(type VXLAN, hdrsize8, flags HDRSIZE|LL=0x3, reads network+12==10.0.0.1) followed by B(same type/hdrsize, flags HDRSIZE|TH=0x9, reads transport+0==11223344), then drop.

Please, stop filling up nonsensical reports.

>    - A-only and B-only each match this packet when evaluated freshly.
>    - With A before B, B reuses A's inner_thoff=70 and reads Y instead of X, so B's cmp breaks the rule.
>    - Observed: rule counter 0 packets/0 bytes, sendto did not return EPERM, UDP receiver on loopback:4789 printed RECEIVED=100 wire_len=128. The packet should have been dropped but reached user space.
> 
> 2. ASDROP positive control: A followed by a second expression with the same flags0x3/hdrsize8 reading Y at offset70, then drop.
>    - Observed: counter 1 packet/128 bytes, sendto returned Operation not permitted, receiver printed RECEIVED=0. This confirms the drop verdict and receiver path work when the parse configurations agree.
> 
> Thus an administrator's multi-condition inner DROP rule can fail to match and allow a crafted packet through when a prior same-type inner expression uses different flags/hdrsize. The cache key omission is the same one described in my first message. Prerequisites remain CAP_NET_ADMIN/raw netlink to install those differing inner configurations, and the final payload read is still bounded by skb_copy_bits; this is a filtering-logic bypass, not a memory-corruption claim.
> 
> The full updated archive (source for ABDROP/ASDROP, UDP receiver, logs, English report, SHA256SUMS) has been sent as nft-inner-stale-context-submission-v2.zip to cve@kernel.org with the supplementary CVE request. I can send the source attachments to the list as well if preferred.
> 
> Regards,
> Liu Yuming
> liuyuming918@outlook.com
