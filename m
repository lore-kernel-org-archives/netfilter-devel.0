Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008213;
	b=bqly19y9vjTE5FmBevZoXCYjcAPBgKe4eGb4+8Labt4bTMK9GqR4gYnDzg3hIFC/sp7X
	 akQKmdRVCOXVj3G7qqI3ncAZeaJmBopAmCDefE0LoatJmXbodjrUmb/I+Z/+qKQtgia8I
	 3sYitzUXaNjCNsT+YUYmSOzOkXs2ULU/0bQTWO27cMoUxeV8odzBdi96wghuQvJfcyrNK
	 4Kq5ozHkAZSWNSBj3sqKI/uyRLHMrrqN4EfseoObVjw7KPZejx/WPZBihPs+jninhsDVy
	 fZGoTHxfBWHkySrrIZ8vZoBUJlpp5TxHjbCLYqvoHHK2a/qk9tV5tl+f8FrsIG+kDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008213;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=gwOwRL0zza3lviymIPsGxwizqAGPcSwvjVp2+RjT3yg=;
	b=kUwJ8lYcREzbwfUaNK9PpPaOpRupalTynxIFEqdrc2IlrLV2kphXHhIzPEU9dbac9vbg
	 gyivebcy3HrhL4cgciENqMWVuSVfkhld3UTg6a3IQK13NmcgP4d2g8i9LB2QavYBMIIg8
	 4xSl3Qexdv//Eku+RfzSql8CqfXrvr81BwnKTDLR7cVPDZUJjpu6EHeP3m0BT8DsZc/Wp
	 CCC7lDh+p4bDto9linSfp4giOtXTSwl44sMMjNu+EA/WFLvGogGY4eSExkU7L6C3GuOAm
	 ARhtzaVTHDBaPjaLDWD6LGkqrwTGSXuEZyN/rGFPyggxhAeAutnkaZxqCf/hWQ4I3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2970606A689;
	Mon, 30 Nov 2026 03:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2970606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz4t1796008196t769c1590
X-QQ-Originating-IP: +00EK1Yoa7FTh5u5shlks12U3esHejU5kvqNanI7c8w=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 11:09:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15423179964704557128
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: netdev-bot+sinfo@kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] netfilter: nft_set_rbtree: clear stale rbe_end on unexpired start element
Date: Mon, 30 Nov 2026 12:09:54 +0900
Message-ID: <BD919C1CE4353D4C+1796008194.199402-sinfo-nft-huxinyao@kylinsec.com.cn>
In-Reply-To: <179600755431.3305.2560932631899691797@kernel.org>
References: <54EEAAE000DA2911+1796007358.199103-1-huxinyao@kylinsec.com.cn> <179600755431.3305.2560932631899691797@kernel.org>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NWwUqlpH66YHIheQK9wKvw88f4X9lhhwX226FIi6emhv5GrY1YAhgAxr
	NUvIgH1yUG2AbxKqbdfSn+mipU1JRih6Hr+JjFYnLWPakS7RUuDkEK7plNXkkToydEyM+8I
	nHZmbP68uH+ASMr4dxF4vItSdy76fKGYOua9Ju9yJttqNKyHzvhK7u1FFR69YXMclId7j0N
	OXLuJbhwN5+0/E/h2EK2NJ6yiyoHlH+dz4QC4seE0yWPJ0IkvNVUSj1u2RjVgeBK22qJaqh
	kqM1YOS9HEMtQh+s79pYcEp83VYW23UNrl58fuZSWANR4VyYNhvHNUdo8BOpFXwL3OI/ZC9
	pesxn251d+iucVyghj3kArIAhPGULQ2BTIIsEdAcwWW1MfIji85Bbmh0ScFNOtMaDwJgs30
	BWqrqgIBVyiKPrVC0bz1z4fCFG9j2olT/LC3xPLaH6YedzNW0aO70b0DbmXRg4vlOJvGQMq
	m1uwWCTdKhMHA6/0eQrH8HxbtdEjqeUFwf0VYt5Nbau/ySC387oVOxIpE0vMgt79zVPNGoO
	hqd9aX4XQb5QZRjAcMJ2jhh3mjhpSlOJ/n4sNFEfXSX0sZ+TYYtOsigw6SLHPvjUIffgYqv
	eD/61eWaeHTwYyZcehrkaJwXEzfSIXEyv50tPi6ExyJQeETByAoZKUP7wb4+UwnRyZDB5tl
	cw4WUdU6dzXMnEUclev/iqTkegY6pRXP3ph7bPWw5mFLWh7LGiSwOHgTVojF4ZsoBF9QXFv
	TA7BoLzldlLYD3oX2FneZZQS6Noh85yJj89dzExa7yBsMA6YGXAzxHx9mbRxMMYCx5Rvdh5
	q9UstP9WHdsS0FuhN4Kq935XnMneAeQUnukoOrlTI4NCmt359NHX7UvTfpRvLmasOJfZXh0
	1fblU6shqQKVYh+lGBcl8E3tTZW89p6CmfdncPY+haciUJCOafTO3z+TsMWAOsIWQo5mY6N
	gjV3/Guh9Pf1NLb1gab35zn1ZpLuuC97uUJhBzfbtIfnWSyEdWOwUwwdKOJvuUo+sNWYZjQ
	8lD9pWRiM72WwwxOfg2aooAP4x83YfncKSW3kJ+Of8HCsXrj93j9slTF1vHf+AEAYlPqCep
	A==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

On Mon, 30 Nov 2026, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

1. Discovery: Found during a GLM-5.4-assisted code audit of
   net/netfilter/nft_set_rbtree.c and verified manually against v7.3.6
   and mainline.

2. Testing: Compile-tested only (CONFIG_NF_TABLES=y with -Werror); not
   triggered at runtime.

Thanks,
Hu Xinyao
