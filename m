Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909044;
	b=oPG2IWD9k8CGAPsGhG4b34YGBXfoXJ/5Bz2TemkzFo/7IjSV+QUBnHH8g89BXa6+lkJM
	 BEBvBx0OzLT+gGMZJEVrI1h+SB+7eS3mUxAm79sheXdlHNWoDydcx4Grpqom7b5Y87Yuj
	 wL3pweiGe87ZugBuQcgkIVmoPOOa1TghZrb2mzanSc8dXQZQYYEKYHzc6Qwna7sEGCrip
	 CjwZ8m2O/AjjxxNqwRsAhGMH0LKIzaVAtNpRFJmAYvl0EmY3nKIOmq/IBx+p7j8miKHyx
	 FrPyQww4lhpPb84vJR2kK1EZzqh0emEyh1U45i4qtM0G9bPStNSEJqfyBBcbIycWoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909044;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Wa5vCJ2v69WrrdAGxAC6nlx3fiYZMDVv4rtYSZJa9Q8=;
	b=VcQ30fbXrPVuELPMkm0g08epec4FxEr0soFcepK4C31Us/N9xU41g/gvRhx+ug56nJgt
	 D0A1AL735YTbdsf7eaqbw9hPXAhd3qC5/k5U5CK+RlU9WkHC0QUhMF/RApWUa1yfIbcLP
	 1Y6pCpQ+4NQlMd9G1cTFJoMbgEgUbXTnON7jCSMs49dXEqHLBVpweWigU7rZWuT3pnhhx
	 eDiWkxtDyknpFOFuSurcN8Jj6kidMoy5JzE02NggnSGMKsjQJPILobwuxcG+W9zwTXKu9
	 SMvTANO6+V563OmbC65y69efDRt5xm1/pu/vmNmoJkcyxvUdDH4JfmOMHITHx6Cy4Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=spkE3l6r;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5927A606A31F;
	Sat,  2 Jan 2027 16:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5927A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=spkE3l6r
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4k1n0T1Q5qzKnQk;
	Sat, 02 Jan 2027 17:57:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798909033;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wa5vCJ2v69WrrdAGxAC6nlx3fiYZMDVv4rtYSZJa9Q8=;
	b=spkE3l6rGierrXpqyAc5ePLZ5KbWM9EqBRqI5+3rAYiqolom6lyiUIUg4y4Ez+9sRl0eVT
	j8TGEKjB572/0o0kvhVjsHqrpSDUo114uqMry+UcYmnl9cSJ6V0iHD3JFLCemI+Zq+JCh6
	MVuR5t5CBKoeEmNJdRQVcaJa1KJLSeuRtpWGuo5Mn4KgWPrRTWYpwQUhJ5KGQXRNIpum5E
	7LWvivjFr9f4sQtgsUOzF+mYzAYkUD9kFFw72RgnIWXgaaws/KyiH4ejKuzb/ZHDt80q/Y
	Rfebab0AXuUhuG4rvmTQPOqDMMUVYtbvK2ZTmbqfelXtaoJmqic77RBf/laUgw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: =?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>
Cc: Cooper Lees <me@cooperlees.com>,
	XavierHsinyuan@outlook.com,
	antonio@mandelbit.com,
	bgalvani@redhat.com,
	coreteam@netfilter.org,
	davem@davemloft.net,
	david@hardeman.nu,
	dsahern@kernel.org,
	dxld@darkboxed.org,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	ipv6@lists.monostack.org,
	jool-list@nic.mx,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	lorenzo@google.com,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	toke@kernel.org,
	willemb@google.com,
	ydahhrk@gmail.com,
	Goetz Goerisch <goetz@goerisch.eu>
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6 translation
Date: Sat,  2 Jan 2027 17:57:00 +0100
Message-ID: <20270102165701.725936-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CANP3RGcPf-aUK178MZfbJSZdL-znO8Qqz160jkmUTLKDz=hVdA@mail.gmail.com>
References: <cover.1796635693.git.ralf@mandelbit.com> <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com> <20270102090313.90460-1-ralf@mandelbit.com> <CANP3RGcPf-aUK178MZfbJSZdL-znO8Qqz160jkmUTLKDz=hVdA@mail.gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4k1n0T1Q5qzKnQk

Hi Maciej,

On Sat, 02 Jan 2027 14:10:45 +0100, Maciej Żenczykowski <maze@google.com> wrote:
> I keep on meaning to look at this, but it doesn't look like I'll ever
> actually have the time.

Thanks for chiming in anyway, and if you find the time to take a deeper
look, your review would be much appreciated.

> In the meantime I'll ask an important question: what is the plan to
> enable this automatically on kernel processing of a received RA with
> the appropriate PREF64 option?
>
> I was really hoping we'd have a solution for 464xlat somewhere in the
> routing stack so RAs could just correctly configure routing for
> ipv4...

There's no plan for it in this series, but the engine is independent of
the nf_tables object, and the continuations it provides should also work
behind a route. In fact, v2 attached ipxlat as an LWT route, but we
moved away from it mainly because of problems related to forwarding
(conntrack confirmation, NAT ordering).

Since a host CLAT doesn't forward, though, a route harness translating
locally generated IPv4 at xmit could be clean there. That'd be
complementary to the nft object for routers.

The harder part is that it would bring quite a lot of new policy and
state into the kernel (what the claton draft spends most of its text on):
the CLAT IPv6 address, when to enable or tear down CLAT (coordinating
with DHCPv4?), PREF64 lifetime, renumbering, picking a non-conflicting
192.0.0.0/29 address across interfaces.

So I understand the appeal of a zero-config host CLAT (the IPv4
equivalent of kernel SLAAC basically), but I guess we'd need to map out
how much policy can realistically be moved into the kernel.

I'd be curious to hear what Android would need from the kernel here, and
what it would rather keep in userspace.

-- 
Ralf Lici
Mandelbit Srl
