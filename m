Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842697;
	b=d+cbFKl23NHPq/gRZLY18/ufrexraYmBQGmIMsHa6EHH8XmKoo6p+sqKfy+ydjBKgwcd
	 MKOonomCi8U+pJEQJ90xxw+JPF38qGgJWr7xEp3GhGWtAM+XM3LpfDlQyuUJKjORt9u7Z
	 Y/Wp63L+bLYPTVJzoJf+puaobpmUlQF/jL1zRusZrug5lf6XLwuf8h9WCShNXcbXmZdaC
	 BQ3+p1qF8OFZUR0c6oUhe077X4A17u9YHlIqZHt73gmxcN/axDAdgL1K8fjtDAL2X6Ikv
	 OdtJBRB1ItbY6we9QgwwKVHGr+NhyLmqHIhgXwkDhsLyOyLb0CmQJkYino8gCLOU3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842697;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=r3z7P9lYKwGkcOkdNnBfDozUdDW0Dv3bQsMaj28ucNs=;
	b=VvrbEOYbu4v8BZh2zDS7N5S4a4tfZCYp1t3hm9qYGEmJHvDtthGVNbPEyVHllaiwmTsg
	 74tu2a60uRPERIse2XADxZtRxK91K4/5YZRCO8yT2fUyqgOA7tv8BjKljlMXFklElxdMf
	 CTaUJvDslYohnA0t9C2ReAg5e39EDNI7M1E2BRj+NpgxBPsNlc5e31WZqCryr1Da5RCIL
	 KNwfKze9I916L11gQu1XRbyHJoYu/6K68KzyZ+zHNRDZjyKa39BhP90VLLEGf0KS7cXxJ
	 HFd9hVD3pUNKpdUTtJD4Z/FB5gN6xAndZ3KCJYkt/qaVBf3yENdGRtb4mYbaDnH6oYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RURmkIur;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F1865606A31A;
	Wed,  9 Dec 2026 18:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1865606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RURmkIur
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796842693;
	bh=r3z7P9lYKwGkcOkdNnBfDozUdDW0Dv3bQsMaj28ucNs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RURmkIurgTfMIXz4oVhkgTq41rzLcgfDZThceaGtki6i25m+OurxbDQLi4c2kaFZn
	 0sE7xrciPFTFOg252W7SKFsttPLkswBvcug3GbLQkzXs98ZY0KVlO7zH69Lbm7DZ1M
	 KzzzpdzOyz4dkyCALSdS8pfRF/MxO/8M4LcLpnPswD86/39xb5jbhn4tjdZTpt4hRn
	 owy6Z0WhxeDmEWhW2p0BaiwaVwb18bQHQYip/lsTfHNx5zTDVujOFEDinvgT/V5SZI
	 M5iO9i5HhgjBAH4U1+3/A7FYSzaJ72BB7GxMaByrqdJqSUZcIn+4Z6hQ/DD9sDkoov
	 +U4B7mwpTiquw==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 0876360052;
	Wed,  9 Dec 2026 19:58:13 +0100 (CET)
Date: Wed, 9 Dec 2026 19:58:10 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: pg.radadia@gmail.com
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, fw@strlen.de,
	phil@nwl.cc, stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock
 under nft_compat
Message-ID: <axmkwtYAsBVIdS5k@chamomile>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209164303.36486-1-pg.radadia@gmail.com>

On Wed, Dec 09, 2026 at 10:13:03PM +0530, pg.radadia@gmail.com wrote:
> From: Pragnesh Radadiya <pg.radadia@gmail.com>
> 
> physdev_mt_check() calls request_module("br_netfilter") from its
> ->checkentry() callback.  nft_compat runs that callback with the
> nf_tables commit_mutex held, so this synchronous request waits for
> modprobe while holding the mutex.
> 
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
> 
> The legacy ip_tables, ip6_tables and ebtables paths are unchanged:
> they zero-initialise struct xt_mtchk_param, so request_module_fn is NULL
> and the synchronous probe is kept.
> 
> Only -EAGAIN is propagated.  Other failures still let the rule be
> inserted, matching the previous unchecked request_module() call; this
> also covers CONFIG_MODULES=n, where nft_request_module() returns
> -ENOENT and br_netfilter is built in.
> 
> Tested with a QEMU reproducer against 7.4.0-rc4 and netfilter/nf.git:
> without the change three tasks deadlock, with it the batch replays and
> commits once br_netfilter is live.  The legacy ip_tables path was also
> tested.  CONFIG_MODULES=n was compile-tested only, and only the
> NETDEV_CHANGENAME event was used to trigger the inversion.
> 
> AI assistance: the bug analysis, reproducer and patch draft were
> produced with an AI coding assistant (DeepSeek V4.1 Flash Free via
> OpenCode), starting from the Bugzilla report and the netfilter sources.
> The submitter reviewed and tested the result.
> 
> Fixes: f102d66b335a ("netfilter: nf_tables: use dedicated mutex to guard transactions")
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221013
> Cc: stable@vger.kernel.org
> Signed-off-by: Pragnesh Radadiya <pg.radadia@gmail.com>
> ---
>  include/linux/netfilter/x_tables.h |  6 ++++++
>  net/netfilter/nft_compat.c         |  6 ++++++
>  net/netfilter/xt_physdev.c         | 24 +++++++++++++++++++++++-
>  3 files changed, 35 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/netfilter/x_tables.h b/include/linux/netfilter/x_tables.h
> index 25062f4a0..63e3bc733 100644
> --- a/include/linux/netfilter/x_tables.h
> +++ b/include/linux/netfilter/x_tables.h
> @@ -80,6 +80,11 @@ static inline u_int8_t xt_family(const struct xt_action_param *par)
>   * @family:	actual NFPROTO_* through which the function is invoked
>   *		(helpful when match->family == NFPROTO_UNSPEC)
>   * @nft_compat:	running from the nft compat layer if true
> + * @request_module_fn:	optional non-blocking module request.  When set, the
> + *		checkentry callback must use it instead of request_module():
> + *		it queues the module request and returns -EAGAIN, so that
> + *		nf_tables can autoload the module after dropping the
> + *		commit_mutex and replay the batch.
>   */
>  struct xt_mtchk_param {
>  	struct net *net;
> @@ -90,6 +95,7 @@ struct xt_mtchk_param {
>  	unsigned int hook_mask;
>  	u_int8_t family;
>  	bool nft_compat;
> +	int (*request_module_fn)(struct net *net, const char *name);
>  };
>  
>  /**
> diff --git a/net/netfilter/nft_compat.c b/net/netfilter/nft_compat.c
> index 88ddaf47f..4ea475fe3 100644
> --- a/net/netfilter/nft_compat.c
> +++ b/net/netfilter/nft_compat.c
> @@ -481,6 +481,11 @@ static const struct nla_policy nft_match_policy[NFTA_MATCH_MAX + 1] = {
>  };
>  
>  /* struct xt_mtchk_param and xt_tgchk_param look very similar */
> +static int nft_compat_request_module(struct net *net, const char *name)
> +{
> +	return nft_request_module(net, "%s", name);
> +}
> +
>  static void
>  nft_match_set_mtchk_param(struct xt_mtchk_param *par, const struct nft_ctx *ctx,
>  			  struct xt_match *match, void *info,
> @@ -521,6 +526,7 @@ nft_match_set_mtchk_param(struct xt_mtchk_param *par, const struct nft_ctx *ctx,
>  	}
>  	par->family	= ctx->family;
>  	par->nft_compat = true;
> +	par->request_module_fn = nft_compat_request_module;
>  }
>  
>  static void match_compat_from_user(struct xt_match *m, void *in, void *out)
> diff --git a/net/netfilter/xt_physdev.c b/net/netfilter/xt_physdev.c
> index a388881c6..cbec74c20 100644
> --- a/net/netfilter/xt_physdev.c
> +++ b/net/netfilter/xt_physdev.c
> @@ -133,8 +133,30 @@ static int physdev_mt_check(const struct xt_mtchk_param *par)
>  #undef X
>  
>  	if (!brnf_probed) {
> +		/*
> +		 * The nftables compat layer runs ->checkentry() with the
> +		 * nf_tables commit_mutex held and hands us a non-blocking
> +		 * module request helper.  Waiting for modprobe there
> +		 * deadlocks: br_netfilter_init() takes rtnl_lock(), while a
> +		 * concurrent netdevice event holds rtnl_lock() and waits for
> +		 * the same commit_mutex.  Deferring the request lets
> +		 * nf_tables load the module with the commit_mutex dropped
> +		 * and replay the batch afterwards.
> +		 */
> +		if (par->request_module_fn) {
> +			int err = par->request_module_fn(par->net, "br_netfilter");
> +
> +			/*
> +			 * Only -EAGAIN asks for a replay.  Other failures
> +			 * must not prevent the rule from being inserted,
> +			 * same as the unchecked request_module() below.
> +			 */
> +			if (err == -EAGAIN)
> +				return err;
> +		} else {
> +			request_module("br_netfilter");

Maybe move this to physdev_mt_init?

> +		}
>  		brnf_probed = true;
> -		request_module("br_netfilter");
>  	}
>  
>  	return 0;
> -- 
> 2.43.0
> 
