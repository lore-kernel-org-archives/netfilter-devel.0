Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835965;
	b=4O6wkKVFF0E6t+ycwCIGq0eYKzzmiPDqFYm3kxLJVgCx3r9Icu3ZHdNUPC6MOqRNBZ28
	 ZezRTw0f+9L1o5mJjEXzh1cHu/Po3+POpf82MpnL4DRS9oTOoEKQMdssyefJwFEwyHssV
	 agBaMdRWvl8Pn6sFsFhCHGFfJ86sPuDRMfAInX2F+0Zshuze2DMWoVd+7DLQMJxs5MWik
	 LRj/pnrj0ps7ZgnjT2grgl+2nhs7bVcJyUmTUgZrazlfiFfclWaVzDy/xZ286QXxt++Ty
	 JvH1PZf6Cgn+1WbxDmNe0U3zDHgZ1YvYPaebqHtRFb0PuDxC+rLQ/+HcrC3G4kekNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835965;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tdhF7iHcpRG1bamXgdgI/eGmG3e9e0T9b9LuqR2SLxE=;
	b=pckc/sVixhi+5Ti+z6cEd00e0jyP7sKVMA/Fde5rBmh2ITXj+OwkVm+TLeaK5LcLZ9K0
	 5Agn5jjc2qpyzjL3pwNFRpCzqczAbxUTOmhqOTqMhMdB+QOhFBmqN5+z5dOK5LyCE4z1b
	 vMxJryO2VUdvqHfespF/7UUbmc/VI8Z4/sIoSHonhvemDYvR1LXTOcSExVT6kQy6faAzV
	 yUs50X2klhtxF8Du4/YZAowKN70ordBv4BiBHT2MZ/pQKPU14IkrH9ru4NWD32OWINOqV
	 1irNzeXk4+ZXAh0npIHPGiMtnsW9RETOX4ob7vP06EzZvQVyU77FK0NrrVnVpxDN7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49AA606A31D;
	Wed,  9 Dec 2026 17:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DED4E60CC5; Wed, 09 Dec 2026 18:06:01 +0100 (CET)
Date: Wed, 9 Dec 2026 18:06:01 +0100
From: Florian Westphal <fw@strlen.de>
To: pg.radadia@gmail.com
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	pablo@netfilter.org, phil@nwl.cc, stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock
 under nft_compat
Message-ID: <axmKeao2a31oQ4Ic@strlen.de>
References: <20261209164303.36486-1-pg.radadia@gmail.com>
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
In-Reply-To: <20261209164303.36486-1-pg.radadia@gmail.com>

pg.radadia@gmail.com <pg.radadia@gmail.com> wrote:
> br_netfilter_init() registers a netdevice notifier, which takes
> rtnl_lock().  A concurrent netdevice event, for example a device
> rename, holds rtnl_lock() and calls nf_tables_netdev_event(), which
> waits for the same commit_mutex.  The result is a three-way deadlock:
> 
>   iptables-nft: commit_mutex -> request_module -> wait for modprobe
>   modprobe:     br_netfilter_init -> rtnl_lock -> wait for RTNL
>   rename:       rtnl_lock -> nf_tables_netdev_event -> commit_mutex
> 
> Let nft_compat defer the module request.  struct xt_mtchk_param gains an
> optional request_module_fn callback, set by nft_compat to a wrapper
> around nft_request_module().  When it returns -EAGAIN, nfnetlink aborts
> the batch with NFNL_ABORT_AUTOLOAD, which drops commit_mutex, runs
> request_module() and replays the batch.  The rule therefore becomes
> visible only after br_netfilter has been initialised.

Can you explain why you can't just replace this with
request_module_nowait() or with a MODULE_SOFTDEP() annotation?
