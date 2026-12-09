Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812430;
	b=m5wqJyzjj+GYzv/V4bTU4n6kKZ1PvlZxh6p6sJTOI/4G/BRt4ZYtQqIy3T9Coo7iK7KZ
	 AhNkdt60eis1wbjyDzSq8dNMD3CeznhdMeEe36RhtoiygH50DwNvrbphU8uw375OYGjVn
	 LN6JhV5M7weFSr7f5sTORzczReoza6o7nvG4+YguKQFZW8xdHth+MzPgcEUKx/0Ab/8n2
	 cZos1pSOQhhU55mZU7x1hIUipxOU2hdzGIJnHtcL3vBxKdqXuMyl2T+PVQzPKMAHNBt3u
	 U7xhZh2szvx7RLtDg1fcg8UoX+8UYhqb1wQS+a8dHsqzfNBgu3+IFK1ZDXD3Z2H4Skw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812430;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3exKOzxZjnzryNM6DR6Yfw65BACNsASKhn4zNgPCv/I=;
	b=GLfzrNbaBY0oH53ob24+Nk1pqQVQob//WWpko+VroGLxGd/Jf2Yvpzd3P2vgV6qDvsSt
	 Acg0Ff68EJ27qhpIgsNfXfTHRjafG0wCUxpmVgh3cgqgbMO3uX5QSjk8dP36+EBMnj9OJ
	 E78uoS33a0Clw8vIetw2s2YPVWgQRUhoY4JqoW/5QvG1iFKYZfC0Dd9j8BKso4ktAkN6V
	 Z1tQSUDGWchrxCk6ag6yJ5SYzcKhY0+X39M2ff9C8tShQaRs6gvUnRX+XM9XXS3j3SnfS
	 6hKa+P79zNvAlesVkvL0rsrITuvvlmUYza/Br5K3AMLDG1DEBVmhX94gOcCjqA2JwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9470606A31D;
	Wed,  9 Dec 2026 10:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 0EE2760CC5; Wed, 09 Dec 2026 11:33:48 +0100 (CET)
Date: Wed, 9 Dec 2026 11:33:47 +0100
From: Florian Westphal <fw@strlen.de>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org, netfilter-devel@vger.kernel.org,
	davem@davemloft.net, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, ja@ssi.bg
Subject: Re: [PATCH net-next 2/5] netfilter: ipset: add rhashtable
 boilerplate stubs
Message-ID: <axkui5LLlkXEtKv6@strlen.de>
References: <20261208011540.2179355-3-pablo@netfilter.org>
 <179678039140.3148.17716738750070738045@kernel.org>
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
In-Reply-To: <179678039140.3148.17716738750070738045@kernel.org>

netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org> wrote:
> [Severity: Medium]
> Will the rhashtable bucket tables be charged to the creating memcg? The
> commit message mentions "one small, unaccounted initial bucket table per
> set". The concern here is how this develops later in the series.

No.  Doing so would require changes in rhashtable code; even if we would
charge this here, realloc is done asynchronously from work queue, with
no knowledge of the originating process/memcg.

> Can a container get past its memory limit this way? A user can do
> unshare(CLONE_NEWUSER | CLONE_NEWNET) and then send IPSET_CMD_CREATE for
> hash types. Each set gets an uncharged initial table of about 1 KiB, and
> one netns can hold up to about 65534 sets. Each table can then grow toward
> rounddown_pow_of_two(maxelem) buckets.

All rhashtables users have this 'problem'.
