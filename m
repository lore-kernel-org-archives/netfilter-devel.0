Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858259;
	b=lqwUtE3+3nAix1Y8NAbWjSkIavZb5KlsJttsCj+HuuYo5HAaRR1JqJljnsoVynZh+cqN
	 sTesv3woiLDv0UMKxAfIN4xssM/0LKjL+PrcYxz8ev/k2w2DWGsO6iKJcFcH+T6TC4SHq
	 nr6CwwSdpGRaExdPbhnh0b1i5pwkIaQKW84FYLN5Nmef9IFUDkefTaswuxQVabLYbVemi
	 /t0fv54LYZ/UVPBdIl8Yf90Wxw2o/DkAmCiu3iHqQQC3KHYzFvG6f4g5Du1saIMpVITUw
	 SxrujeXd7u7ziuL5G/z3WTCXpi4LB8DtJOWaM0qkXhR2YXUnaFzxEeauMpjiyYIod3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858259;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=EWqlfBqEuNu48CkOOOfXPUesJXczjAcL9CBIu94SBzE=;
	b=Mn9kZ0sXuGmE3sJIez+GKn+Ve6MmrFwvHs9uIq3ph9py1BIvkcTtsLwe/Sddys48KOPk
	 +7ZxEtVwyRPwWZ0Z9P94qlTTq+1K/OtyGEoYDCFwPGAqaiv8auAJZUpRiuikBIrXqsi7m
	 Pa7LQkwrtGWYPOOAwc5QQhmZpFehRIC13imuk3ewujfuOzxlOqbyMCcMZqsod66+u9F5N
	 j+JHvQsshBanaPdhz1gGVhI61Deql4cSbACPCILH/jFNSdHiAgvj4BNLbKOyg2f+N8bGt
	 0Ul0+XMAXEbAA451vOx8gUAy0lhNM+ujW4d4oEYxaLjQn55qyub7k/nVTfhO3MzKZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Im9OvbXm;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DBA4A606A680
	for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA4A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Im9OvbXm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797858250;
	bh=EWqlfBqEuNu48CkOOOfXPUesJXczjAcL9CBIu94SBzE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Im9OvbXmazM4+olc9D531pDmyr7dVvKlUHZKrKTYw/ZVmvwlzxvBvuN54CKkYar6c
	 muGeHlt9U79xLy79MFnbuuWVoIBm1em8B23dVkKhvjHLfrBbs2F3KFvlPQOXklapX+
	 YdiaUo9DTv2FQMDzHu/u2PNfzhfaImW8Jx5HAChTpZsZCIbPh3j3UfZ84rhUEvKs64
	 Y/LlLwblCWec2KNM4oMGVNRQsWLYOiMKC5jPqRjEmqd6sTLUgJaSw900kQmYMvxwf7
	 FsIO2lBaLRnQgwYcMj2W9d/XnuRcEE73BqzQdT/+VLxST4uf6YlWY8XybtlsFnzAkt
	 avK6jz6x2Qbog==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id CDE156005A;
	Mon, 21 Dec 2026 14:04:10 +0100 (CET)
Date: Mon, 21 Dec 2026 14:04:07 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: =?utf-8?B?5YiYIOemuemTrQ==?= <liuyuming918@outlook.com>
Cc: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [REPORT] netfilter: nft_inner: stale per-CPU parse context
 across different flags/hdrsize
Message-ID: <aykjx-MUWubbwSYd@chamomile>
References: <MW4PR20MB53982CB2625AFB43919C64589D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>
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
In-Reply-To: <MW4PR20MB53982CB2625AFB43919C64589D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>

On Sun, Dec 20, 2026 at 10:52:38AM +0000, 刘 禹铭 wrote:
> Hello netfilter maintainers,
> 
> I found and dynamically reproduced a packet-classification logic bug in nft_inner (Linux 7.3.9). I have sent a CVE request with the full reproducer and logs to cve@kernel.org; a concise report is below for upstream review.

Good, that request will be directed to /dev/null, read below.

> Root cause
> nft_inner caches parsed inner offsets per CPU and reuses the cached context when the skb cookie matches and priv->type equals tun_ctx->type (nft_inner_parse_needed(), nft_inner.c:274-287). The cached parse result also depends on priv->flags and priv->hdrsize, which are not compared. nft_inner_parse_tunhdr() adds priv->hdrsize and nft_inner_parse() uses priv->flags to choose L2/L3/transport parsing. A second inner expression with the same tunnel type but a different valid configuration therefore consumes offsets computed for the first expression.

This is a nothingburger, keep reading below.

> Dynamic evidence on 7.3.9 #1 (KASAN/KCOV, x86-64 QEMU/KVM)
> I installed genuine NFTA_INNER_EXPR expressions through NETLINK_NETFILTER using libnftnl. One 128-byte IPv4+UDP packet to loopback:4789 contained an 8-byte VXLAN-shaped prefix, X=11 22 33 44 at wire offset 36, inner IPv4 saddr=10.0.0.1 at wire offset 62, and Y=de ad be ef at wire offset 70.
> 
> Expression configurations:
> - A: type VXLAN, hdrsize 8, flags HDRSIZE|LL (0x3); nested payload reads network+12 (10.0.0.1). Successful A parses inner Ethernet and IPv4 and sets inner_thoff=70.
> - B: type VXLAN, hdrsize 8, flags HDRSIZE|TH (0x9); nested payload reads transport+0. Fresh parsing gives inner_thoff=28+8=36, where X is stored.

Userspace *never* generates bytecode like the one above, ie. different
flags with same type.

And this report is a duplicate, someone else already came to this
desk reporting this and we disregarded.
