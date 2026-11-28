Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903295;
	b=Jkm7So1/YUAdEgHwm57dB7uzMUOhEmanYZhx2udlUZhBJ5IxGnPUpGgSeyr66IzehoQa
	 HA4nFT+gsBWKajk+FnGlWmIa3uobVTod99mqLc8+xlaNiIi/puzym3ErYAjhirPQsb4Lz
	 k6H3b5mQ8l05hH+NarVJ3a2udwP4g0h5phXSGQsMgvO09yDld5kTu4XHUWvlb13rlWG/c
	 VV7OiSA02eK2zQw4RKjsqIFvXfzBHu/VhqCr/la/9RW+lUwBGFn5S8Y0m18aKZrSi9c2l
	 xYzxbWSEObmMUTYzwqoNwA6iC6S+Dso3+CEMafyryAfOr4BMmQcCkcVwLU/KdLuziAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903295;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=wX6tqAErPM4RaIjTMPbqE+6F2jXHq+6feDiEc1vIdNA=;
	b=JgOzzdmlbv53hmZoFC2/R7oIslRGlZGSZikfJ7IyKeR0/HEQKOEvIhAC39mER16kCJMi
	 uAA+kgA3jLI7+Qu+KO65c+fNQ/sHFQk8s5us0bVzv0aUpjxCIVz/aKVmqOE793hhlU9Qv
	 szfXDXxQSJCetQUHfQM6PtjIL46Xjy7YO47fK2dgs89twrzfgehAJqqAGn1n0YUmZA8xF
	 kZQWpLdcQC0BlG5DEsszCe6Bf2HFbrhSi8ACMUU+x9I3VNlFnieyqZ+8Jgs34VPMRDZ5E
	 h7GV5vxZa/ZwQCt1CaAy+eMiz7gnRvugdEBfcs+KO7lGydeda94KrD8C06lVyNgQ+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="hteQ/DVV";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 434F4606A31C;
	Sat, 28 Nov 2026 22:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434F4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=hteQ/DVV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795903285;
	bh=wX6tqAErPM4RaIjTMPbqE+6F2jXHq+6feDiEc1vIdNA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hteQ/DVVe0TQvXwTkEfkCuENdYpEvqqd8b6POGeMgiXYGK6DN0f1nl489QojoZJks
	 9afsa0oxMej7apaYStc3Qf+w+xqS671AG6/HC6fHnpoP1QW/pA4ma0FZM6VxZ9tYup
	 +H2IULKSMDI85JxAAzrQ045PrN2CRPbhr/7AWMGH1o4OgpMDID61OrE2V1XytqJQOx
	 KXZvyiuHPN1RyxOaEag083C2s80TPKex6haaUI9oTSFEsh61U20hs4a++ICkiyvi/T
	 uWCemptoECYG360kfi3jXX4LNwLfaSS6Am2DyQ7f6afCDcK7PoDxFHM7mtfz2e2dVI
	 zEf5WKIsM5AyA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 4CEC36007E;
	Sat, 28 Nov 2026 23:01:25 +0100 (CET)
Date: Sat, 28 Nov 2026 23:01:22 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-bugs@googlegroups.com,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Florian Westphal <fw@strlen.de>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>,
	Fernando Fernandez Mancera <ffmancera@riseup.net>, horms@kernel.org,
	phil@nwl.cc, syzbot@lists.linux.dev
Subject: Re: [PATCH] netfilter: nft_synproxy: only handle a plain SYN or a
 plain ACK
Message-ID: <awtPMiZD8FDDwuC1@chamomile>
References: <4feea54c-bd91-4ff1-aae5-9ba4bb835449@mail.kernel.org>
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
In-Reply-To: <4feea54c-bd91-4ff1-aae5-9ba4bb835449@mail.kernel.org>

On Fri, Nov 27, 2026 at 10:50:14AM +0000, syzbot wrote:
> From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> nft_synproxy_eval_v4() and nft_synproxy_eval_v6() check tcp->syn and
> tcp->ack without excluding other TCP control flags, unlike the xtables
> SYNPROXY targets. As a result, a SYN+ACK (or SYN+FIN / SYN+RST) packet
> reaching nft_synproxy is misidentified as an initial client SYN and
> triggers another SYN+ACK reply, while FIN+ACK and RST+ACK packets enter the
> client ACK branch and can be dropped with NF_DROP instead of continuing
> through the ruleset.
> 
> On loopback, when an nftables input rule evaluates nft_synproxy, a local
> SYN causes it to send a SYN+ACK back over loopback, which hits the same
> rule again and matches tcp->syn. This creates an infinite SYN+ACK feedback
> loop in softirq context that saturates the CPUs, starves tasks holding or
> waiting on rtnl_mutex, and triggers hung task warnings (such as "INFO: task
> kworker/R-ipv6_:60 blocked for more than 143 seconds" in
> addrconf_dad_work).
> 
> Fix this in nft_synproxy_do_eval() by returning early when tcp->syn ==
> tcp->ack || tcp->fin || tcp->rst before dispatching to
> nft_synproxy_eval_v4() or nft_synproxy_eval_v6(). This ensures nft_synproxy
> only handles a plain SYN or a plain ACK (without FIN or RST), while valid
> TCP segments outside the client handshake such as SYN+ACK, FIN+ACK, and
> RST+ACK—as well as other segments with FIN, RST, or neither SYN nor ACK
> set—continue through the ruleset unchanged with regs->verdict.code left as
> NFT_CONTINUE.

This patch is a duplicate, there is a patch to address this in the ML.

> Fixes: ad49d86e07a4 ("netfilter: nf_tables: Add synproxy support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+55141a0ffa0d17f01c71@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=55141a0ffa0d17f01c71
> Link: https://syzkaller.appspot.com/ai_job?id=19d80d6e-8025-483e-ac1b-da92f0b2dde3
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> ---
> diff --git a/net/netfilter/nft_synproxy.c b/net/netfilter/nft_synproxy.c
> index 554a96a00..aa8dea698 100644
> --- a/net/netfilter/nft_synproxy.c
> +++ b/net/netfilter/nft_synproxy.c
> @@ -137,6 +137,9 @@ static void nft_synproxy_do_eval(const struct nft_synproxy *priv,
>  		return;
>  	}
>  
> +	if (tcp->syn == tcp->ack || tcp->fin || tcp->rst)
> +		return;
> +
>  	switch (skb->protocol) {
>  	case htons(ETH_P_IP):
>  		nft_synproxy_eval_v4(priv, regs, pkt, tcp, &_tcph, &opts);
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> The person who has signed off on the patch is responsible for
> addressing comments.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
