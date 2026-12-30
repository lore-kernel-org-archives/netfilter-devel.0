Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636193;
	b=UPQKKooGqEMWttJKOkXxQur+t5+kr9YqlsThBDQ8Ud9GXeZS5NgnTQf0NtqiB6ywjmhI
	 LjXPqH4zIDLeQsESOCu3Nft7xFWy8Xc/5pNxV2NuU1XGUT4R6wdUsd0DKaOJpdGXGJfIh
	 RZDNilB2vqoYJhQOPfUO7v64SwqGuVnK85OgalS6gfvGO+et9DkWEnORwgJBFDAMDw10A
	 Uek2E+N65z/mQ6uQooUfs4n4rBwAat07kGQj9I1vs/apyND2bk5rt+4jKLOBoI1cJK6nD
	 Jnlw5A1DWOezla3rCwt3M8P9ou2Y9XIHoFH6d6M4g8Eiv3afs91z9PMzz/YkufCHPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636193;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CboEjWI3G5XRGXRYFyfkndneAkS30RNSda3wzW3e+wE=;
	b=aX59Ya5iGlXxINeLnp644KIGC0fG2YnYVm2MxfZjnbkINMIYL6skTK6u0ZCU/HvwSgMV
	 dp6R08W+47eaQOtSw8C6xlixThALyG1fjHwVJITE7xSVQ6llNkbGvsrub9PBeGzC+Ap1V
	 EvchKv4A2qPzu+U3d2ffMvsgNTo1WBcWISWPRN9o9PYu8L6PO8lsrke7xbiNZqli89aJb
	 rjt6rOtrHRYsP9WVjlqwh/in5cAwV2DO4++jnK5RXxbJA1wuAVY7DauBbMhY/V3JiEk+q
	 YxfLxheFwBLviZUAmOycDTztBgARrE4CkdjfToVBei0qhZINR7A5do87UxIggeS/jfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67907606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67907606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id D39DC603C7; Wed, 30 Dec 2026 14:09:47 +0100 (CET)
Date: Wed, 30 Dec 2026 14:09:46 +0100
From: Florian Westphal <fw@strlen.de>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nft 4/8] mnl: verify that received netlink messages came
 from the kernel
Message-ID: <azUCmgLKqscDZA_T@strlen.de>
References: <20261230123223.19004-1-fw@strlen.de>
 <20261230123223.19004-5-fw@strlen.de>
 <azUA9U0oBD6Fg_Gi@chamomile>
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
In-Reply-To: <azUA9U0oBD6Fg_Gi@chamomile>

Pablo Neira Ayuso <pablo@netfilter.org> wrote:
> On Wed, Dec 30, 2026 at 01:32:19PM +0100, Florian Westphal wrote:
> > Netlink also allows userspace-to-userspace communication: a process
> > with CAP_NET_ADMIN over the network namespace can deliver arbitrary
> > messages to the netfilter socket, and nft parses them as if they came
> > from the kernel.  The event listener in particular dispatches them
> > without any sequence number correlation, and the request/reply paths
> > only check the sequence number and port id stored in the message
> > header, which a userspace sender can forge freely.
> 
> Can we agree to fix this from libmnl? _USERSOCK is the only legitimate
> user-to-user bus in netlink.

Sure, I only chose to not do it from libmnl because I was worried
about compatibility.  Doing it from libmnl is better as it also
fixed direct libnftnl users.
