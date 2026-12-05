Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796449475;
	b=Eq8rt1Fy3ct8YORAuFFIq7nIeVQyQumjp1W+Xq/Q6g8KxwxvrtCTmm1OJIQB2cr+VtUP
	 lLElwwa6yadZ5/x3wo6OjRq7e6Sh9TikQF7FnFGHmfybEDoStxR0PvqmxQKKrJ1lfvOYF
	 qFFYv4XgKe6FlamX2VZCnCldJFoBaVR9ATsq+i4mRPz4akN0vXAut9rPbq/xV57OrbKIW
	 0CDD48Sm4hnNDCJkRZL+FgRQlA8uXwAF4RrVOgizN5vOJ8oSxzfGSRkOQzkmyXvFdVf0X
	 GXO6t3t2mmMQxeHAJ8K/2SjvNuxcMHshvb6sIvCeUArnRRugSZ1GUs2VBZYARdRlpdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449475;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=W6JK4ja/IaTsXRSzQJsMKBqkrnj12YUWptRaap+ayhM=;
	b=VL+4vnJ5HX5ke0TQrpY1lpExACW2LV1vB3iVZC6ZNWm7GtJFqXDa1wGbedRJNZd9sivB
	 0q6VEsVfhkHzwSdUpoQ+VY2PuMbzYJ8TqV55V6IeKdGLW4umlfSpa9jsU1koak6dJOVoE
	 djXZO5Tf1nXgfIZLY5BNIByKkBJ+Prx3UyyZjFr1UkuKLGLgk1fwXVlrtzdOoceY8acfa
	 Xi3boRJ4JS9Nirk27cw1mYdEJ/MgdPABtPg2jDPVI3gv7S/+QlPi7Gq0Q9akDkXQyoMkV
	 Z2EHyoQeNx7fm6anBLH6Ydua8dhhVgAkSaB82ujfUoeV/xN28ggp06Rr5V1hmqJE64g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=Ess55nQc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0255A606A322;
	Sat,  5 Dec 2026 05:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0255A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=Ess55nQc
ARC-Seal: i=1; a=rsa-sha256; t=1796449403; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BDJ1OhAW4Anljv2+PVHtmlWQSbNCaPFxmEIScAHUB+Fsvqxm0YMaPw9224LJd7gNYKtdu5ZREUrJBg+GD8ISOwAi519OBCuJju/6bf57vwfrKd89rEDDhuAqV+PdqZwMusAJSbipJRbE7MlCM4DGbhPUFBvXpmSu+sdxUhlIZV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796449403; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=W6JK4ja/IaTsXRSzQJsMKBqkrnj12YUWptRaap+ayhM=; 
	b=SUiJxaNEyOKL6D8yxlRHPbWmHfYgrRo6IYJibtelusj7Iqiqg2RCUoeMhhxIOilXhogQVajbBe1eZqGlB6DZOjsZ87sBjQOavncewxvyaBAa/ADiRUnO8NHparsUwL6+V2l5X7MJT/9YqRWwO2WSovdtpRsBAGZX+APGUgNSsnc=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=Ess55nQcmZ+ew9LhpiH77sAstt0VLvKicekSD1NwaIhxjqflJQeT/iR4FNeV97J8Sk8KuTP+KKluNKRSner9vfwR8IFUYPIVBCe61lnb4ERMuMfyb1hc0i3hoB6kHvO/UpiwFAvI9A/X+zJsDhF/sXudHFHnI9gyeGneuLOvJv0=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=W6JK4ja/IaTsXRSzQJsMKBqkrnj12YUWptRaap+ayhM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796449401487315.9165074620839; Sat, 5 Dec 2026 06:43:21 +0100 (CET)
Date: Sat, 05 Dec 2026 06:43:21 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Hui Zhu" <hui.zhu@linux.dev>
Cc: "netfilter-devel" <netfilter-devel@vger.kernel.org>,
	"linux-mm" <linux-mm@kvack.org>,
	"Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Florian Westphal" <fw@strlen.de>, "Phil Sutter" <phil@nwl.cc>,
	"Shuah Khan" <shuah@kernel.org>, "Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a244ba7a68.543ef1cd1003811.4782663425943345551@asgari.net>
In-Reply-To: <2dfe4f8e-e87d-444f-b3c6-a6acd615013b@linux.dev>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net> <1a239b2ca50.36a66e22694686.5140051424523797730@asgari.net> <2dfe4f8e-e87d-444f-b3c6-a6acd615013b@linux.dev>
Subject: Re: [PATCH RFC nf-next 2/9] memcg: bound memory.high delay
 arithmetic
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Hi Hui,

Thanks. I'll adapt the KUnit test on top of your v2 and cover both the
one-page debt case and the overflow example from patch 2/2. I'll send
the test as a follow-up patch once I've run it.

Thanks,
Alireza


