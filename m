Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811549;
	b=kO3IO2V2yXB+tj1F/TtG6D6R0LgCmABBTT0MTb/M25VfiprLu774pvQF1fUUADcg45gM
	 JBUsXLvDE12WmOQLdVy4+Jpf2Gnvd4hIIAXh4jMFUVZbmO5eNLrHNg41SVFM0BMpZA1Dw
	 AVVlrfw4uR5E97p69W0sozf9+N7xG/lXNCuMdxq2uN3syziMhKDTywIE/sA3dYxxUf6eP
	 gWXqmzwWdB+BGUv/5W4tSlRcbfKp40Ist7UjnAHG4VvXigE1K8CgmruEsklJLVPJdFltH
	 QIfUern59gDrUgfrvKE15XQaCLMj65W0MSDp8TJs3YpE3qtOUTvh7CimhYxSozlmPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811549;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CFhuR838QOemcoNcK6KFUWDtV/TYObiA2WkCuWz/O8I=;
	b=TODrNgmKcdrBT+fmXj2mXdv43HVC2UDOP4vnVKUDljH78Q4JtLEi2Lf51vnNCDWJ73r+
	 1dPumS+uKqm4l5Us3NezPlY/RnL/Fcqqkjc9nD+vzx7V7dYi7Cc1FxHEe9f0JCrVe3bV1
	 vVID+Agc7GOihd0zWVYqLO0zzU07CT9d2LJ6xFZzdRrO5GiMGMAPMHhLvP38nGcyc1Scu
	 U+ipT07P1Ctn3t7IEcQBH9/hMewILbxg13H6oCQU6HHRAoGZ6vJr9gyNiIROvlevPqVCf
	 vHz+csMxhw5VFtGVzH3ExYUvO+fyApljfv5uVbXFIdqjGApE34ugbtqLxQzCdGfRfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EAA606A680;
	Wed,  9 Dec 2026 10:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EAA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 205FA60CC5; Wed, 09 Dec 2026 11:19:06 +0100 (CET)
Date: Wed, 9 Dec 2026 11:19:05 +0100
From: Florian Westphal <fw@strlen.de>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org, netfilter-devel@vger.kernel.org,
	davem@davemloft.net, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, ja@ssi.bg
Subject: Re: [PATCH net-next 4/5] netfilter: ipset: re-add
 IP_SET_HASH_WITH_MULTI support
Message-ID: <axkrGdvPuHJF8_nK@strlen.de>
References: <20261208011540.2179355-5-pablo@netfilter.org>
 <179678039398.3148.144256481688638146@kernel.org>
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
In-Reply-To: <179678039398.3148.144256481688638146@kernel.org>

netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org> wrote:
> Can packet and byte counter updates be lost here when an existing
> hash:net,iface element is re-added?
> 
> In the IP_SET_HASH_WITH_MULTI branch, old is replaced by e with
> hlist_replace_rcu() and then grp->lock is released. Only after that does
> mtype_add_replace_old() merge the counters, and it does so with a single
> snapshot:
> 
> net/netfilter/ipset/ip_set_hash_gen.h:mtype_add_replace_old() {
>     ...
> 	if (ext->packets == ULLONG_MAX)
> 		atomic64_add(atomic64_read(&old_c->packets), &new_c->packets);
> 	if (ext->bytes == ULLONG_MAX)
> 		atomic64_add(atomic64_read(&old_c->bytes), &new_c->bytes);
>     ...
> 	kfree_rcu(old, rcu);
>     ...
> }
> 
> The packet path only holds rcu_read_lock_bh() and never takes grp->lock.
> A reader that found old before the replace can still update old's
> counter:
> 
> mtype_test() / mtype_test_cidrs()
>   mtype_group_test()
>     mtype_data_match(&e->elem, ...)
>       ip_set_match_extensions()
>         ip_set_update_counter(counter, ext, flags)
> 
> Any increment that lands on old after the atomic64_read() snapshot goes
> to an element already queued for kfree_rcu(). It is never carried over
> to e, so the counter ends up too low.

I'm stupid and cannot find better ways to do it.  AI could never propose
a patch to 'solve' this problem either.

We can't synchronize_rcu here, and doing the update from RCU callback
(when counters would be stable) requires costly re-lookup of the
new element, else we'd add a fresh UaF write.

Snapshot was the best I could do here.
