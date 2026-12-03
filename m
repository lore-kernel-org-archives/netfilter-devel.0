Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263919;
	b=BG6wQ/iD1prloFnesWg0iqZ+tpkgUHw4eYleEsuy7eybBk+MYRrqseNJiuAeLlb9eu5n
	 3tc+8oqETr4xzAgEraxxL512KQ3giBPsCdPdZNMdgmBMXit01c1OvsK3LGJZ59jhuzRem
	 kZha27PTcEmDj3mfBRsBIGRmVzc8zg/2uKJdJENg8xXHx7ICalugZzBPE7tBxfJkHYUPa
	 2KVyHgVq+ShvSOYdWf74vfTtT2abuxRB32E74vzYbqhRwSfpbh8r0qkwFborcGERq5uZ0
	 L47FeV8DuNfM+o7J7rbkmitH/cK5j86ZIZ5Tp6UTphSWfZVqGHACg1w2mMQCBXGgcMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263919;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=57kKBcydGO54UiP4YuEPnzAocY2xifuurBBUO3XZr/g=;
	b=vPuAFJkw8jRPXWcaHAP9nto+7JGRzVWOTJ3sn2nIAMEONMBCgDOjP2v7zx0AGUjfNbcy
	 BOstoXF+4H8NMY9eKR3xdoX5ZN4+3WzSlpDZxf7kX1NqBsoXhnxoRSsqfU9HEMPZ8LsLH
	 nqDh9Mw/NCIHoEv4q/+z7+++FOGhBunzKft5wL/soXA3XGxjg2Nxh7zBJAPUkYxzYfz0B
	 QdeNsm2oq7K84p+Yv3xB89m6dHiq5dSGGt9uOtrLO9UmuLWZx6+RbTqWoYUk1jftjDOXL
	 M9K51YZnCQhmNmHLtptx9JdNN7w5iMU+0QisQuG/9iLguLKRg7jKbW35+R96q5aA8cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=LgRsZtm7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943DE606A322;
	Thu,  3 Dec 2026 02:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=LgRsZtm7
ARC-Seal: i=1; a=rsa-sha256; t=1796263882; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=LweHkTe977B5rcoUURwc36C+HrZeR5vH5ufqtWR0LlBeJVftjvZi6AyxQ/sHTbbjppq5H0piECojL9TW+HhxJbpG2FoErp14m/revVXrIM5nGPWSfcVLIp+WvI7cNvm1fPN4ZynI9f16F+tsCNB+Vd2Cl8wphzazBYM692cnoDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796263882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=57kKBcydGO54UiP4YuEPnzAocY2xifuurBBUO3XZr/g=; 
	b=EHeM3KfhOu8eWS6DxYBQ+K6gqH57IjbvqhaXvb4WEBTBlfQuLcGTCIvnClhBFete6LkyvKEkHc6Fvl/JWfi14EZSuJm2opHAEYnA9QdNpqjZeLJB9e0PV8zfg21zHpyw/D0R2KkHhJR7UWEnmzQGVHE2F+YMKPzSXpoeFzg/JPY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=LgRsZtm7BbqPKui9kZWFxU1LJ+JxsLM6QDRpaQWVH5WPdU+pGGphmgP6ul5W0V0Z3YIrSURrPGBdIdr3rqnZ2X6EGV31qBuoLlXrODDEEiFSBLYteXdjwm0qXnNsNG8Wxg7c3YDTEYnudg+O7TvdvW9TtJ6/FoDrxqsUsYO0+4c=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=57kKBcydGO54UiP4YuEPnzAocY2xifuurBBUO3XZr/g=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796263879751384.7589633284905; Thu, 3 Dec 2026 03:11:19 +0100 (CET)
Date: Thu, 03 Dec 2026 03:11:19 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "alireza" <alireza@asgari.net>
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
Message-ID: <1a239aba43d.2c9fa36d694610.2215667971597376207@asgari.net>
In-Reply-To: <20261115-b4-nfqueue-memory-accounting-v1-1-b9cc30819997@asgari.net>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-1-b9cc30819997@asgari.net>
Subject: Re: [PATCH RFC nf-next 1/9] memcg: saturate deferred memory.high
 page debt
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

Hi,

I found this counter wrap while working on NFQUEUE reservations.
My KUnit test starts the task's deferred page count near UINT_MAX. With
the old code, the next charge can wrap the count to zero. With this
patch, the count stays at UINT_MAX so the pending work is still visible.

I haven't found a workload on an unmodified kernel that reaches that
boundary before the task handles the debt. Would you be interested in
a standalone memcg patch, or would you want an example of such a
workload first?

Thanks,
Alireza


