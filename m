Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642632;
	b=kTpLg3hxCx+kUlPJmq6xlRuNqe/c5cSAqbgJPuGp0klN9FT4bLOKrfmpipMjjNl7oPPT
	 SvKPPcI42BPq9roM12iEvpdSz7VNxSQ/DoiEzTFtAs6eCKv7ErVN9quulLd9N7V9QHnGG
	 jbiZKGSmY6YaqdwZ9DgJu1F19HrJYibeXup5gKut9HGFeXE9tq0NU2gZNz2ZPu1zFzeeF
	 RwEExYJUBYHOudXv6Dhq/YHQx5JwPEI3a2LwYpXSKGPQNPwCgA5t32WtyaHR+3/ZUIOLk
	 QjC07ewaNm6QrOKDjFtHSlORHNQugLIozzvgJIOA+i8yBeZ7oAo25pEv+W+T8LOgBGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642632;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=EQ9w1ooN4pmCdHgXpQdDj7sF2llAWvuj9U91BcIGuOY=;
	b=frVXVH+DXkHdHImfeoRG629KHiQdo5ys+SqU7hmKzlfN7zIdRFIIKLTKFkIYFUtpCyiG
	 gUhfgdOrkV+BJ5bZcAbNpJpVvI5tqNbMpQ1V/eV8NVzgqQ3r8g/NrXp1geSAE3ZP34PNK
	 bLLVyURkz7pSzroMrofRng0/xkf4kouZ558mQes2DU4IWFAXG7KvnpsLj7Q3MnEQQwKp6
	 l37CQHYHbtRZGQz8h8DxUgRs13cSw0RUn6FyzssaH6GI5GeJaKI4EHhRK2ZK2c9zuhTOX
	 ytjCnoFxRReaHlTt0RLupYuw+Rx7oIQFVPyxfY8huC/pylAQNliI6eS1IwAYNkksS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="pO/y5ZYB";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C0A63606A68B;
	Sat, 19 Dec 2026 01:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A63606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=pO/y5ZYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642629;
	bh=EQ9w1ooN4pmCdHgXpQdDj7sF2llAWvuj9U91BcIGuOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=pO/y5ZYBAcgd8woLOt5PZxbbgl8p4euARZWBPA5zSmgApAuV3kBkn+O1CesxcCJQl
	 WFecgU4IQPgvPXBwD+1cVszyTWbmLKRhC8VLzGKGT1IDB+CFtZM99HIi95I9O7GGTm
	 wGcCbMBKgTG0V4gzP2xQY9KWJ8PQbow1OcafmR5T1xy4OMqAok5y7pmnPCFksqR66r
	 pXGcfNgtrmYO4ZaBgo5x7fwviNSe29MwF2ogNUKgnAV2lQ1y/8z8z1rabNDrrtVTGZ
	 3mNmOVDXWMFm8g33RbDHmthWWj5TTrKt1z35y4uM3sOiPlXI+VhmKYvRpzUbceJa5M
	 Uxa24KBX3D90w==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id D061660074;
	Sat, 19 Dec 2026 02:10:29 +0100 (CET)
Date: Sat, 19 Dec 2026 02:10:27 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
	netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
	edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net-next 01/14] netfilter: conntrack: prevent
 nf_conntrack_buckets race condition
Message-ID: <ayXZg3w-YQsBZTw5@chamomile>
References: <20261219010440.3670534-1-pablo@netfilter.org>
 <20261219010440.3670534-2-pablo@netfilter.org>
 <179764252205.382735.16300426550211612776@kernel.org>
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
In-Reply-To: <179764252205.382735.16300426550211612776@kernel.org>

On Sat, Dec 19, 2026 at 01:08:42AM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is nf-next pull request containing assorted patches.

This set aims to be uncontroversial for this late stage, let's see if
I picked the right set.

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
