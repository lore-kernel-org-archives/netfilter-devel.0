Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721719;
	b=bnvud79jH2060i38xPlKmTKKvH7xEPGYG69xuYaI03wFGTem0lGDeUQwcCQcoqjqMxEc
	 /ncmgfyAtzl1zNFmLH+nZR+irfNlLkazQzbA6b9DMSnBh3wVBBkzqal+JkxS9whW2MP8Q
	 2gU2WVhrgLSt0FCHNZc8sV7wGN1+kez3C/tB5CM1H3lfCyI7gPViPDFZhNGt1KTsIOqDv
	 bmQhzfuTpLbHQCjPg1S0Pir+GB9yFp7yq5Gm9/z708d1dCeeUTQnIKyaYanF/UiXTwEF1
	 YF3E9nZ+PUWfo9fyY6TJ2KBoCMF7uAQc7045hnFWli8VZlAOLfJ6lTIlcDbcxeEjSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=EweMQgRS80kajWIYy7V4Riuxrkge5iTx17iPgc88xpU=;
	b=452NmKxfSTza1RbN7lgd4Ck1AoKS87yOGYbGEhc3LFDTxr+AHQbSAbNJX2tIS8QDMaok
	 XmLNoTzCEZSXS9efLGMvpe3cItjiLFXPySuTWerQoXxNG4V7lJS7+K9Z08E6FZniOXtQh
	 4rWB4EgWlMU6weZKQRTRAqD/FrntgeQ6ILdE6MuJJl+DQKgnOvtX24bkC47UQS0g5lIi5
	 +fC3jqqiviRLDTQsBi7BEW6XSjrCGetwrqEVgsCAgvnGt9Sz1e+yyjUhd7gsCDVCRcY/S
	 VoUdZj1W3/g9w80evrOJUuU0U03FUuKrQN0VvyzxuhCg5uvFCjupNzwgajKPAANwcug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=ldrwd86H;
	arc=none smtp.remote-ip=188.68.61.107
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A8F606A31D;
	Tue,  8 Dec 2026 09:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=ldrwd86H
Received: from mors-relay-8405.netcup.net (localhost [127.0.0.1])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jkD4h5KMFz77lp;
	Tue,  8 Dec 2026 10:21:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796721716;
	bh=OXYB62ADMlXVGC0SiiAuclnx1ClOuMVfiu2A8icM0po=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ldrwd86HVV0Tq9VZlZdoKl4Bkhs3LqX55/C8RTqnPsBOdgMyWU1VwDDqbdWO/spSw
	 gLiR7b3yY60PzgPIRjWagC/Sxlqeydnu5bWhDUxLFfN4ESP6YjwDeWXAJKvoYIxHMn
	 JXnhhAdggUtDoYSNG8Ycmca2qMepRmqBKxteKIxyjuiIHkWutDVke/lq0VS656AYNv
	 eRMFvmzB415xdaJHzCfa4DGMRTA6uD4bavsOrVvPCaUH8wb5t7Xmb0cLu4EEqtaufK
	 5n5QMgGMLI7ChYT0exdJZukSAVlJmSOwXKOTPWgOSAK38+n2oHeXA6ivKuh+Qtt/mW
	 ZaSu9Snhsu5LA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jkD4h4ZwZz77fd;
	Tue,  8 Dec 2026 10:21:56 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.899
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jkD4f62Lqz8v3k;
	Tue,  8 Dec 2026 10:21:54 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 82F205FBC0;
	Tue,  8 Dec 2026 10:21:45 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <a41e4ebb-cee7-49f8-a4e6-85bb94492b17@leemhuis.info>
Date: Tue, 8 Dec 2026 10:21:44 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH nf] netfilter: flowtable: remove hardware flows before
 unbinding
To: =?UTF-8?Q?Paul-Louis_Charri=C3=A8re?= <plcharriere@gmail.com>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, netdev@vger.kernel.org, Jalen <jalen.lin@gmail.com>,
 Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: 
 <CAHqkChbVoGHrWtaFyGFaLQDiAunWw1qOpW-vKSgkKxWEfQ_tCg@mail.gmail.com>
 <20261026035651.40052-1-plcharriere@gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261026035651.40052-1-plcharriere@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179672170618.1760960.15122253684028174884@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 82F205FBC0
X-NC-CID: o4NFAJB9FkaOekqvg1RDtPsp9pvCmVfXhGJLCsCjsDRhGvW3PPs=

On 10/26/26 04:56, Paul-Louis Charrière wrote:
> Since commit 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable
> binding"), FLOW_BLOCK_UNBIND is called when the flowtable hooks are
> unregistered, in the commit phase, and nf_flow_table_free() only tears
> the flows down later.  Their FLOW_CLS_DESTROY requests then find no
> block callback, so the rules stay in hardware: the flows keep being
> forwarded, and drivers such as mtk_eth_soc and mlx5 keep their entries
> and reject a later flow with the same cookie with -EEXIST.
> Commit 5acab91458ce ("netfilter: nf_tables: unbind callbacks from
> flowtable destroy path") had placed the unbind after nf_flow_table_free()
> for this reason.

Did this change and the report from Jalen (linked below in the quote)
fall through the cracks, or will this be addressed by one of the various
patches from Pablo that are trying to address problems 13210fc63f35 caused?

https://lore.kernel.org/all/?q=13210fc63*

Ciao, Thorsten

> Remove the flows of the device from the hardware in
> nf_flow_table_offload_setup() before unbinding it, as
> nf_flow_table_indr_cleanup() does for indirect blocks.  The GC run that
> nf_flow_table_gc_cleanup() waits for may skip flows with pending offload
> work, or have started before the teardown, so queue the GC work once
> more, wait for it and flush the delete work again.  A direct
> nf_flow_table_gc_run() would race with the GC worker.  No BIND or
> UNBIND call is added.
> 
> Found on a router with mtk_eth_soc flow offloading, where each firewall
> reload left the flows of the old flowtable bound in the PPE.  Jalen
> reproduced it on mainline with mtk_eth_soc and mlx5 and tested this
> change on both, see the report.  Build-tested with W=1 and sparse on
> arm64 and x86_64.  In an arm64 guest with lockdep and KASAN, with TCP
> flows through an offload flowtable on netdevsim ports, the delete work
> of a deleted flowtable now runs before FLOW_BLOCK_UNBIND returns instead
> of after it, and nft_offload.sh passes.
> 
> Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
> Reported-by: Jalen <jalen.lin@gmail.com>
> Closes: https://lore.kernel.org/netfilter-devel/CAHqkChbVoGHrWtaFyGFaLQDiAunWw1qOpW-vKSgkKxWEfQ_tCg@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Paul-Louis Charrière <plcharriere@gmail.com>
> ---
>  net/netfilter/nf_flow_table_offload.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
> index 4365859220e..3844a23af5b 100644
> --- a/net/netfilter/nf_flow_table_offload.c
> +++ b/net/netfilter/nf_flow_table_offload.c
> @@ -1279,6 +1279,19 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
>  	if (!nf_flowtable_hw_offload(flowtable))
>  		return nf_flow_offload_xdp_setup(flowtable, dev, cmd);
>  
> +	/* Hardware rules are deleted through the block callbacks, so delete
> +	 * the rules of this device's flows before unbinding it.  Run the GC
> +	 * twice: the first run may skip flows with pending offload work, or
> +	 * have started before the teardown.
> +	 */
> +	if (cmd == FLOW_BLOCK_UNBIND) {
> +		nf_flow_table_gc_cleanup(flowtable, dev);
> +		mod_delayed_work(system_power_efficient_wq,
> +				 &flowtable->gc_work, 0);
> +		flush_delayed_work(&flowtable->gc_work);
> +		flush_workqueue(nf_flow_offload_del_wq);
> +	}
> +
>  	if (dev->netdev_ops->ndo_setup_tc)
>  		err = nf_flow_table_offload_cmd(&bo, flowtable, dev, cmd,
>  						&extack);
> 
> base-commit: 734bef548a96e8774d6eef5dfa2026c6edc4e80b

