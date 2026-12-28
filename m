Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475142;
	b=Mqkv14oltC8mvBzpxy8sWrTxAFyEhhS0vLDcOjKUAIJ3vgzL1Z8ckP7H3QBT2PsC4bny
	 KSXoqoW33dvqPzu185iY/S8MG0kHh9N2UiLIDiSVp/ofs40derKuFwSs9G1rdtwqHlRPh
	 mss7k+RDef8UBHX2eJycx5pVW2tKBloE0Qz7a1eH86QnBfiP2pXtZhDSTxhILmMd7iVAh
	 Qr7hMLtNXaSiez6yGwZQb8h+67RZ/32ewEVZJVh95MjEA2T18gbafZ1ND27xZ9Uut2uxB
	 yyhBSmqCcGccSBsjag3QHC2ZhSgEvGefWRcx7zEbQ/mN5SAWA8QapjzgW4HyenavVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=nAshybuBXg4KSTXl/8UWekgfAtUJqSz1O0bCV+gQuRY=;
	b=Dl67HLftdA6aQILFd89mnhGr8GbVn5QYuzOm795g3SpDdI/esHlHA73f/U0cRVkub2fD
	 8PfBFOrsSWWWtJcXOfkLrpeATA+y1YG77mjg9A/8TWrlsjBxxRgogLh7kdjzEXUeJdPO2
	 rlDvZwKKIi0fdsIfxfVt/wD/djWAUOOr71lzJUTg8/UPOab84rHEAVugC8k351lSGbmfZ
	 VSgB/14ikzzPhsoTg7oMpA4OVPU8z1kKKTMI9tbbBT7fOhswy36hWEJ/QAiYKwuijZHl4
	 Ya9zDuM6EKCFWEYKjfbo81moUJwrpaf8/9PKneZcMmeF6+Vyj15H3Bnk5SCQqYEOLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LlL4MHdW;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A551A606A31F;
	Mon, 28 Dec 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A551A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LlL4MHdW
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jyhXD3kCFzFr1T;
	Mon, 28 Dec 2026 17:25:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798475132;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nAshybuBXg4KSTXl/8UWekgfAtUJqSz1O0bCV+gQuRY=;
	b=LlL4MHdW7lukUX1qKRKv62qsrumezVebhTjAHEhTbMg/pvGrRdqw83CN1LW8I9dMPtwqRi
	cuYusOsZY0w/KUZwKVh4noqz4sYTvFqyfg2b2rKAqLYhsvCJakW9ayDWPuLuN2CNXC2/Vm
	5j9D+QGoSJdC7T0IvZXmqkfFbOY7aDiqzZ68ZE82fcYXWBKm15J2ffS9pGdgRcrUXtiacq
	eslrY/NA9mO98ZPduNC1t6h3vSEU9VeBhVD0tPsNibdLG+7IDf+CKlI9bMpT/jXmYguVKa
	c+BiyY2NnPArIZdvNhnqzMsconObRotfdFr/EL5YFY23PhCrjk17jWkO2Ghn2g==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Goetz Goerisch <goetz@goerisch.eu>
Cc: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org
Subject: Re: [RFC net-next v3 15/15] docs: networking: add ipxlat guide
Date: Mon, 28 Dec 2026 17:25:21 +0100
Message-ID: <20261228162521.802059-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5db2e431-4f63-4aeb-ab00-3d7d16010a29@goerisch.eu>
References: <cover.1796635693.git.ralf@mandelbit.com> <023c678a7edc75fc3fbea2fb253f193e1b99e11f.1796635693.git.ralf@mandelbit.com> <31c3a87e-d061-4ea6-bf7e-f2b510dc0d11@goerisch.eu> <20261227131114.296414-1-ralf@mandelbit.com> <5db2e431-4f63-4aeb-ab00-3d7d16010a29@goerisch.eu>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jyhXD3kCFzFr1T

On Mon, 28 Dec 2026 15:01:51 +0100, Goetz Goerisch <goetz@goerisch.eu> wrote:
> [2] updates WKP prefix handling to:
>
> - CLAT MUST translate non-global IPv4 addresses using WKP unless there 
> is a configuration option.
>
> - PLAT MUST translate unless disabled by configuration option.
>
> Having the filtering separate from ipxlat for PLAT use case, is fine for 
> me, as long as for the CLAT use case it is always translated.

Yes, that's precisely what I was thinking. With the check removed,
ipxlat translates non-global IPv4 addressed under the WKP like any
other, so a CLAT gets that without any configuration, and only a ruleset
that adds the drop changes it.

> Please note that an update [4] to RFC7915 is also underway.
>
> >> [1] https://datatracker.ietf.org/doc/draft-ietf-v6ops-claton/
> >> [2] https://datatracker.ietf.org/doc/draft-ietf-v6ops-nat64-wkp-1918/
> >> [3] https://datatracker.ietf.org/doc/draft-ietf-v6ops-6mops/
> [4] https://datatracker.ietf.org/doc/draft-ietf-v6ops-rfc7915-bis/

Thanks for the pointer, I'll go through it for v4. The Node
Identification extension it adopts for errors from IPv6-only sources
looks relevant to the dummy source limitation in the guide.

Cheers!

-- 
Ralf Lici
Mandelbit Srl
