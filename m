Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264378;
	b=du3UNPh4HiDxRvDZFLOy3WgaRcHPc+jmQZ+N4OUcevNaKKI6qm6ks3qHv6ICxwOojrQ0
	 4LC3KdzsSyK+bLKj12GxluqF/7foHU5eot6zU2Ve0qMzmWVVCCZW6nJYjYNhK2+OZK6at
	 BV4/7xxv4ctBSrs7hX7jSEQdym43PVcAL9BsKaaiXontUUsLhD1pwc5jNidIz+AZl+AUq
	 czzc96Z499xl6r+3LkZD7U4tgoZQnASMVQG957m0wl2jrJOadr13VbytInNVbor+FOjnV
	 Z6QeinjOf5+XYqLoW6ig1wBi6dQgFZFtbywdFdcu0nTuWZv9EboxpEtUsKJYt850ivg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264378;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=sv032rBcpQfRtNDAdgYh7e98yeXNXymFsY8Okrr3Kic=;
	b=lLsE8Yhh1O8n4paruqbv2P93VQcz0gHRD4+b3iZ218nUxzc73GdB/akVqxvHG7ckGtzd
	 ciyS3hKB1PbNarwqPc/opK/7MdZpPHuYAdJgBXcvVDb0d0P5sevgIw+zU3mk3Ozwyr3NO
	 1WbUcIw95luU9s0bVqco5ghIICGMA0FSMa+5dGo/VFtlmEfbggNy21d2VjUOqb3wcMaYh
	 Ue+pRMDRUSr0XGorlKrIcNypwt4qM+dUC82GcVEzWmpNAPv6m8JeZbsFbtNj0NpJYHscR
	 vJ60yiwlwkabFk+j5kDSNf2r2eGGQZvHImB9J+FdAbqftSz7ji0vWZmdSjaghoSVfRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=QIRucv3J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52671606A322;
	Thu,  3 Dec 2026 02:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52671606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=QIRucv3J
ARC-Seal: i=1; a=rsa-sha256; t=1796264348; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HRkP69oSiZm96TeQKKpRHAzmv6eZDACNJCYie6LemYEQ7S109r0/TvpKA9ot1TWbhVBE152pX/iBTV3nVEqbiPebzFLlwwea9p2aVRGoHXOVePaMMcBiXWn6hSmtM5W50o0XmlgWzBiv88FIOaZAaYll4x4NHna1nOTKi4QE5GU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796264348; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=sv032rBcpQfRtNDAdgYh7e98yeXNXymFsY8Okrr3Kic=; 
	b=CJ+v2aRSTTXq4C2ahkvvR4l/zvGOL8n0xGKuJ/of852OX1TZyZCFaa0n8jgnNZZVZL+66WkPCETZ48tTz4vxAL8iDdAANvP+HXvn2rDqCc/4He6pMvj7xKp5l6+l88B62XDjFqMUe1PHKu5t7FBMUp/vLLRTvdOXJgIrChXowsQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=QIRucv3Jn7c44A2goUg1s3rVzoVbSsr/5tpWaFllKgzFb/W5PShDvBfwi9ZR1LJW6ZAu2i+hgiWRcOviv1wdfHtPfuG8vaJwPVWja5DkDFc4cMh6Y9/H7rZm/tglWqWGmsi7tD9nGAM9lBbrRjg2Twnyw+qPDm0YPOcYwsNP1NE=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=sv032rBcpQfRtNDAdgYh7e98yeXNXymFsY8Okrr3Kic=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796264348253560.0219917246263; Thu, 3 Dec 2026 03:19:08 +0100 (CET)
Date: Thu, 03 Dec 2026 03:19:08 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "huizhu" <hui.zhu@linux.dev>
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
Message-ID: <1a239b2ca50.36a66e22694686.5140051424523797730@asgari.net>
In-Reply-To: <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net>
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

Hi Hui and Zhang Jiao,

I saw your discussion about combining the memory.high fixes here:
https://lists.openwall.net/linux-kernel/2026/11/18/558

I worked on the same delay calculation in my NFQUEUE RFC. One case
that might be useful for your combined fix is a task with one page of
deferred debt when usage is three times memory.high. At HZ=250 the
expected delay after the final clamp is 500 jiffies (two seconds).

The case is in memcg_high_test_delay() in patch 3 of my RFC.
https://lore.kernel.org/all/20261115-b4-nfqueue-memory-accounting-v1-3-b9cc30819997@asgari.net/

Would it be useful if I adapted that test for your series?

Thanks,
Alireza

