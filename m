Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615394;
	b=BNx65k+hhzidx5rdj7YZZaXNobuRFcWK3G651KVNnpHg+WI5nA59byppP3X88CLQGFRk
	 8eb5qfIf5sFC9COavtlFlYTUn0u9kvf3TPU4lc30Gplpp1CnZ/woaqnyxxlF7OssRAIDv
	 sqJl7CfAcJYcoUU/LrEiYYhlrBljRE9a4QzkEKawAR5pH+99MU41/hns1oltwDmhXYg6+
	 dN+H5PhelGaY0OLuQ5wJIfRQ5czOPrhobKxnfNLrL4uRdbyH+3BtiS0Wf10BpmJ00Jhz/
	 YLW3oSwDO8NPbvX1neNIWGvgnOQ/ynUBkgjt9DmdJjMQy46hy9f3J/xX3fL1ANrCY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615394;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pE0bs+JOQXbD78RNR575fU6AJakfv2QTdav4dH2jMaU=;
	b=KuQ/bckeWL3exlOgV3x5KbnU8pYWhrguHnYJRTlP21PmCwmEJXmzcf1ASEQIdZ7BfgPQ
	 DuCzcGKuQCCGLT4fO2k+n3nPBfxnFGyBSFGO7IRmlADqDt2vxXa5z2VeKWhgKH7IDwcjo
	 rbnSinKOBpLwVDopug7OY1MtBX3VmX+oM4WBkbSU6eLMhKXJNgjeOfwPtNqFlF6v0a1ta
	 MySkXOCFKiqxfzMop/Id6GmrX/Nc1J0d53NNroVpXkrnsUlt2twgKdt+kCNdmEKOwUoxL
	 Y0iuUujc4jKdbbMzmc+uXAyktkh6Gvf/zjKUCN6gsQFB9rBLkQnJwQnGFHdJfXOWccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=GOHe98kQ;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E4D606A32E
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E4D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=GOHe98kQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797615382; x=1797874582;
	bh=pE0bs+JOQXbD78RNR575fU6AJakfv2QTdav4dH2jMaU=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=GOHe98kQ6DGyMVj/6wO/HahC7D3SW3vPwLc4Hh2diXDaaGAVtdfNOWXMDk5DmYwxZ
	 fKv3DAvmFYpRem1/8uVn6KS9sePI7MO+CGRvxXH/LcXwXGq5IFrMHLHW0XJzEuoylq
	 PDnn8tIDhSJR/ZuZG/pdmUeX/gmaFBPHGkPXQaj9RPUqZwfQD6w3PkiQo2N0JxFhnZ
	 W6zk+ipPnS3Oj5eNaRc21VTKr2zkg+FcrXSBUSHK38tMs/vRvjb1DYivBxRm5xer25
	 SlkC1QRQdkXH2HD2WlfPQYsCmlkAMZlSPrRiO9E5oLac/NgGyYtgj0LjTYmHEmE1O/
	 JBsD0DUZMr57g==
Date: Fri, 18 Dec 2026 17:36:18 +0000
To: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
From: CLS Labs <cls-labs@protonmail.com>
Subject: [PING] [RFC] nftables: Irreversible ruleset lockdown until reboot
Message-ID: <GU_4oHCpG4KRgWwbjGOCAUBqKyDOJAgwAZP0i7ZYTZIhhU4zKRbMhnrELnimPygg0YiTEbMCYzCxPP3n5vBY7k_FbtpzQnno87QTxmic1-w=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: 07496e0991db2849aeac7db8c331c3e03d718014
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
Content-Transfer-Encoding: quoted-printable

Hi,

Following up on this RFC submitted on December 11 [1].

Could an irreversible ruleset lockdown mechanism be
implemented in nftables and considered for upstream inclusion?

I would like to encourage a technical discussion on this
proposal, including potential implementation strategies,
design considerations and the next steps towards integration.

Regards,
CLS Labs

[1] https://lore.kernel.org/netfilter-devel/6AAtjtjRQQfT7abOHBd0W98W5tV0yNG=
Dl-ExUxgt_gXHJp1JsxP4dxnGEiNK0dNYyOhlTjHZJyRTls7JnGIdyEdYBg3NKRRy30uyJfuu_G=
A=3D@protonmail.com/
