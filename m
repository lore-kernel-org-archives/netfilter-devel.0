Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353867;
	b=UQtnrOzn/8PzaXtLPegXt0SDziP2ZRR2qVBfKMUeASb9TV4Qh+tqPKO5x5fasm6rt1cr
	 F7wPY4F5GWFuL2ghX32oIvCYkl8HiQyf/eIxAmHdnFATjQlA+8uLoG1kHxgDnx+3eTeQZ
	 NGB1n7wHS098nfvkiMGh2ScVSEMGYoFw9mcg8dM/IY6lU+uSWaMqJwh09HbOumJNx2Rc1
	 jZoMyUVMHsMbU2F2DqZwZ8VKA0c93zy5dJfTSpnCktkFmywrclJCjELZT0fmRKW+dZX9g
	 ZvOVUHgtv1r+OEKK/airjhCmwgE/cljLMtcyKlIht4wo2hg6XDM26ZtEApBu4D5TQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353867;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wfsHE8s4KklVv0Y5evKUDXRVfoojCeYPyvLveC2NPKw=;
	b=wJQ6KGRmQ4MivTQPrPFnQ84LVZYKrKTUgJLqdgFZozNXM110I+vfi9AtkdYFgtgT+J1w
	 Kbq7/Qetk0QUUPyqShiBTPxblXa+QE40a2+lGeRKFyPLGfRANiUVJPzIIsSS8md0YwoXG
	 S7+Z6bznXjPJdZ765OIq/+QCQ27zg+E78vrBy1ETeF3KN+b5rXxePdDCQq7nbpW1eVb8g
	 eTJhuxP60UJLXAY5MXIe3FRIevAGLjKU7SgzUYmy23jMp0fqwfdCpMXE2hZHjURNIjr/i
	 r8QAeJuOIbwi3YXWUuRY6oZyoaQRrLLrSjamUO1UTSRSKK95bjgRmUCu23BgjfG390g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A8F606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id A0B0160844; Tue, 15 Dec 2026 17:57:43 +0100 (CET)
Date: Tue, 15 Dec 2026 17:57:43 +0100
From: Florian Westphal <fw@strlen.de>
To: =?utf-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	netfilter-devel@vger.kernel.org, phil@nwl.cc,
	coreteam@netfilter.org, katrina.xiaorz@gmail.com
Subject: Re: [PATCH nf v2] netfilter: nf_nat_sip: try the next port pair on
 -EALREADY
Message-ID: <ayFxhyvixGQGNW2F@strlen.de>
References: <20261215083850.2124079-1-quan.nn24022000@gmail.com>
 <ayEixfohr8fMmCCc@chamomile>
 <CAPdv2cuCRYOqW8F1FwcWAE22bxckC0Wz7geCNyEV5ZyVwPqzeQ@mail.gmail.com>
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
In-Reply-To: <CAPdv2cuCRYOqW8F1FwcWAE22bxckC0Wz7geCNyEV5ZyVwPqzeQ@mail.gmail.com>

Nguyễn Nhật Quân <quan.nn24022000@gmail.com> wrote:
> Patched, the INVITE of phone B leaves the router with m=audio 4002 and
> both calls have RTP in both directions without loss.
> 
> I can send a v3 with this information in the changelog if you want.

Yes, please include this information, we are flooded with AI generated
patches and its often impossible to tell which ones are hallucinations
and which ones fix real, observed problems.

v3 needed, see:

https://sashiko.dev/#/patchset/20261215083850.2124079-1-quan.nn24022000%40gmail.com

Can retrying on -EALREADY turn colliding SIP packets into an unbounded
softirq loop over nf_conntrack_expect_lock?

(there are more AI comments in the link)

Thanks!
