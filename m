Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907208;
	b=MRDrCkO+fgIgVPapx6uVyoQgfA9rqkV9n6BNGVuyNs0Bstqby1CP2I9mOTOqLOZO7Dae
	 IqUqdCz69zDjzwd+5Irm2Kk2vqi47zaeV6lBBFQqAToA6jm89JwpjqVHIOa9wxocmUwAj
	 tKg60dTYXlUiczmoPCnSi5Kk8cKxBfid1Hq16ZHPLccVDrdmjhDW+dMFJYJckV8Lo2CsR
	 8Tq4AVWV+OXwiPTxIK+TpUs7MbDIg1F+qmO+faGFdMstrl2YPS0BBL4lm+RC+BdC+1H+u
	 BFU19+zmvSsfSWjvvsvqVEkRBUviEhaHVnM9QzZHua4Zk0GjiNASqmXqZ0DBKDkD7og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907208;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bgXNTvcBsz7UBXLzel55Ent4Vg8hwC7tLHrHUXFack8=;
	b=46ABdXNGv4LyJUwPeukjOuZCuLq9ntZXhUC9uENGhdNJJWYY0y0IDhegYo6SS0TF0FU+
	 orPZ9zpe/nH8OmTQEaVeaolY02/5GxIXdHkIyqnzW8VplJGA8du7/5HvsY3flfbAF7BOv
	 JpBZgTAD0KprKa2XSeofJpOvB92TTWlKF3h+MF1ibhZZoqN7OMW75gn59I+eF+m+gfQMt
	 iXRIY+kvXrr4HVRpl3y8lmPPuVYw36kvhY4yx7PJspMvSwWd7z+eAoIJ3PwWczpnivx5G
	 Y8G1DbC+lXrH+LLh/BY5OtYg6hklRdH/O8Sawg0TY+YH8M9FxrK7ErF8NH5dS7SefzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd8aHg+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16517606A684;
	Tue, 22 Dec 2026 02:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd8aHg+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A511F000D9;
	Tue, 22 Dec 2026 02:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907207;
	bh=bgXNTvcBsz7UBXLzel55Ent4Vg8hwC7tLHrHUXFack8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nd8aHg+TwHZt1kYao/zrMGtQGrkOOg6MAPsQBZ9NNjrdSXPgxSlWFIukosdPSYqWo
	 U0DgwD2aLG+9Zovy0KAhVS/8LFnNgmOC3INRI8GS949cFeQpmrwaEAMbqvmeos8B58
	 0X/5AjYZCRjjsw4MtGLLOSlfPz3sQeG2+BgZ6clwXoRJkUDCB16ecq/peUckOQQPva
	 6gGI6qXYJEpuLyIJVz5EXfZPXHfOeo+5itVYS5bQBJSGURLdOMScIa/pW30ExzOtWB
	 FfKAsFeh6vaRIS8wzAz9Ln8ncvgbTaUM3QmMP5AG0SqQVJhPnv4hgEg13WvP5zPygU
	 94ALQ8pYwR7uA==
Subject: Re: [PATCH v6 2/2] netfilter: nf_flow_table: Fix stale outer UDP
 checksum in the fastpath
From: netdev-bot+sashiko@kernel.org
To: lvjunyu@cmss.chinamobile.com
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org, stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 22 Dec 2026 02:40:06 +0000
Message-ID: <179790720681.3133.18163077065428019053@kernel.org>
In-Reply-To: <20261217112931.303806-3-lvjunyu@cmss.chinamobile.com>
References: <20261217112931.303806-3-lvjunyu@cmss.chinamobile.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The applied commit "netfilter: nf_flow_table: Fix stale outer
  UDP checksum in the fastpath" has no Signed-off-by line.

--

netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath

This patch adds the LCO checksum fix, already applied to
__udp_manip_pkt(), to the flowtable fastpath helpers
nf_flow_nat_ip_udp(), nf_flow_nat_ipv6_udp() and nf_flow_nat_port_udp().
A new nf_flow_skb_lco() predicate detects when the UDP check field is not
the CHECKSUM_PARTIAL offload target, and ip_summed is then set to
CHECKSUM_NONE while the checksum is updated. The update now runs only
when uh->check is nonzero.

> Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
> Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
> Fixes: ac2a66665e23 ("netfilter: add generic flow table infrastructure")
> Cc: stable@vger.kernel.org
>
> ---
> Changes in v6:

[ ... ]

> v5: https://lore.kernel.org/netfilter-devel/20261214110255.103097-1-lvjunyu@cmss.chinamobile.com/
> v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
> Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
> ---

[Severity: Medium]
The Signed-off-by is placed after the first '---' separator, below the
version changelog. git am drops everything after that separator.

Because of this, the applied commit has no Signed-off-by. Its stored
message ends with:

    Fixes: ac2a66665e23 ("netfilter: add generic flow table infrastructure")
    Cc: stable@vger.kernel.org

The first patch in the series, "netfilter: nf_nat: Fix stale outer UDP
checksum on VXLAN encapsulated packets", has the same layout. Its stored
message also ends at the Cc: stable line with no sign-off.

Documentation/process/submitting-patches.rst requires the author's
Signed-off-by. Could both patches be resent with the Signed-off-by moved
into the trailer block above the first '---', and the changelog left
below it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217112931.303806-1-lvjunyu%40cmss.chinamobile.com
