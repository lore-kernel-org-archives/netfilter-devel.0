Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899454;
	b=nq3s/UKRAJf/jsMSplh5gwN7LBj87kR04/L8DBKgcKNsLOVhqnupIyJA9uek7moeMeN2
	 wDlYNRi5OJdoBkxmmX6+wkzf268ZrkBAtZf2x7OXeA88yMD7MegmBq5hRMb4OE3GuU7nE
	 HP3VuCYdWWuOz0w+CS0ZvJqT//vK2vExHQWa+iF8CBwOLgkrwsfhVMGvY/YWRk6Wiutau
	 dtJrnUu56h75If71u+KN5Ibinic1ks+LfCibhxf1gQZL/haklTsXRR+7OBYzVYlZGOIqp
	 gFTOPPfqkL6iQ3q7KF74bt/kHeHU3hOhVVF752y3+9FYpNGeqGxGKc0fE1etfH2md+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899454;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WPewhtNpgxmbkc3w4CAy5kNLcbV8Dl8UJGBPNG5Aabo=;
	b=ak4tsh1fUr3veNi0qL0mmG38ezinwRDNzb7JmAdDI9uXsG+Ixc42RlxUHo0x01w7/di0
	 bTpoeizbF5XO4Po/kpyaElvBV6qeFBjzBOcMQQZy8NJrKVia1TLvk1kxo7lFxuHYQ8VDc
	 XKQNRIuOFUuRSCkMZfcP+xU7PGzFDS83nysbgbbfKrxxH8aEuRPg0aAIXRzkJ+i+a9FJ6
	 Z7Zj/TAOk01ioMeOZtsYYr+zekhj6R7Ls8R8ZPp5S20nAqMqchr6NSmsjacfNv2iNEbx+
	 UY8GSdHFYWAOYh+DHboRFTve6wOVyTpfvLQyRatznNHf8nV+7vvNmrrjPgK9Wrk45Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81853606A32F;
	Thu, 10 Dec 2026 10:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81853606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 1694060286; Thu, 10 Dec 2026 11:44:11 +0100 (CET)
Date: Thu, 10 Dec 2026 11:44:10 +0100
From: Florian Westphal <fw@strlen.de>
To: pg.radadia@gmail.com
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	pablo@netfilter.org, phil@nwl.cc, stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock
 under nft_compat
Message-ID: <axqCemVzNU6gMov2@strlen.de>
References: <20261209164303.36486-1-pg.radadia@gmail.com>
 <axmKeao2a31oQ4Ic@strlen.de>
 <20261210034518.19646-1-pg.radadia@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210034518.19646-1-pg.radadia@gmail.com>

pg.radadia@gmail.com <pg.radadia@gmail.com> wrote:
> Hi Florian,
> 
> > Can you explain why you can't just replace this with
> > request_module_nowait() or with a MODULE_SOFTDEP() annotation?
> 
> request_module_nowait():
> 
> It is __request_module(false, ...) -> modprobe with UMH_WAIT_EXEC, so it
> returns once modprobe has been exec'd, not once br_netfilter_init() has

[..]

I know.

> run.  The rule is committed and usable before the module that provides
> nf_bridge_info exists, and -m physdev silently takes the "no bridge
> info" branch: a non-inverted --physdev-in/--physdev-out rule stops
> matching, so bridged packets can be dropped by the default policy.

I think thats fine.

If you do want the hard ordering guarantee - rule not committed until
br_netfilter is live - then look at what xt_LOG already does. Its tgcheck
returns -ENOENT when par->nft_compat is set and nfnetlink_log is not yet
loaded, rather than calling request_module() inline. nft_target_init() in
nft_compat.c catches that -ENOENT, calls nft_request_module() and retries the
operation.

The same shape would work for a match too, __nft_match_init() would need
small extra test to handle this.

The current patch is not wrong, but it adds a new callback just for one esoteric
case.

I would much rather extend the existing -ENOENT / nft_request_module() pattern than
grow xt_mtchk_param or any other xt data structure for this.
