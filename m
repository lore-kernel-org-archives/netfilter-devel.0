Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796260676;
	b=tkUrv+YxMVD2b5n/2sgO1Je/t2QB1n5We5RrJ76sowXvqjp8x+bgktft3GYTjHTdQuNm
	 dzBqFQCFb9uVu6sQW2NJTk2g0XFbzZgqtX4qlhC5iPp49ISk7NOcN2j83cv2ifWFhCUxh
	 0fZprwd0GDfe+0JBUJ5BSAo7iVp59lMuIBOvu95aae+JwFW18XPX8AiQ+IfaAVoaMG+Ii
	 IWOFz5bUWcLiWnWdJ3jHLHN24tMIAiZOL9KinkLcc6pWFUb+ds5tNHA4CWE28exDOEjLp
	 HIr2Rsjl55Ktnli1P3dcVLrs17nH9O5j+KO5V9GpfD/GWFCk719nCLIuE+oIqQ7KuCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260676;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=uX/7lejOsHs1DK8otvS27iPzCLb9j0eamWEngzyiyz4=;
	b=Kx31rw2Heiptta8kvqg37/zXQWIjlq0CeP9+VxQtd6N/szNoBZmlGBRQWoJi0uEnaW7S
	 PyqW4gPLeY8Bk/1U42dbeSzXrp42TZ8mdG9wnsQU8Zm0qY1sWIZJO5eIBIOPbjE4jMZhc
	 kNXF4re4cySebsbSfrK+rsSjmK1gtkzIs0xqfJ2z/ZQn7bMZKgAeiOHORNRfKFrMp7rlH
	 RhdNa2U4dauGdeTtr7azSF1PzNn80f/1yvEpR6ILXdCBffoavxbQsRBn3DNj+HWZXFPpo
	 9UAafw4Ess0B2pU/ygmPut0GwxpMIQFwjTrKYWZRYF4NWtry+rLfljHa85TP03jwF8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=biGXOHBj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFB4606A322;
	Thu,  3 Dec 2026 01:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=biGXOHBj
ARC-Seal: i=1; a=rsa-sha256; t=1796260639; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=A4gaFi/7rU6uRSIb+jO5FXVschEcs1wzkQZNI9JaoafPllTOTYUvBHv5+3jH1c3+c1m9lqCJ1xR/XOMt/DuDlHxTk0yEzxG5xhYS+nkkqPzwENP0C2HguTb1/8MS507NH9FqrXxlJeUSj3awnkHY2xDQA+RkRuldnrCH4JKGJLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796260639; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uX/7lejOsHs1DK8otvS27iPzCLb9j0eamWEngzyiyz4=; 
	b=NlmVKbDM+BguvHdXzbkTw3k5TAcYEsheY4wQ3o/CSy5M7pn4QIqS0PoH9PSeHCZyWp7J1v6EF+A1HPNLArf6vQHmdL/mOqWC8oNYuFyIKho6wlOKpDxceyr0GbGv5YxPXZjvCnE+sns8/j2XqZrkGTb8CxwBSfhxAMH/de/vZRU=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=biGXOHBjPvaFv8ao9OvbQKuwBD8wemHNsxsG92Bw5mgKw1kQziuAdXGv/NBAwLO/w+wkIEjhc37eZeAwFHNmM8DzovTfE9fadh9BWFwN7zWSEBMlbLucgWtUj1XkZKENSSWSki1IAgg9A1krWL3/gFRlu5wmPbZ7WdJyZTnUPWs=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=uX/7lejOsHs1DK8otvS27iPzCLb9j0eamWEngzyiyz4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796260636804531.3011633421801; Thu, 3 Dec 2026 02:17:16 +0100 (CET)
Date: Thu, 03 Dec 2026 02:17:16 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Florian Westphal" <fw@strlen.de>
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
	"Phil Sutter" <phil@nwl.cc>, "Shuah Khan" <shuah@kernel.org>,
	"Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a2397a2879.65ff3e1a693887.7059125950252366825@asgari.net>
In-Reply-To: <avuO9UUriolRoRg8@strlen.de>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-7-b9cc30819997@asgari.net> <avuO9UUriolRoRg8@strlen.de>
Subject: Re: [PATCH RFC nf-next 7/9] netfilter: nfqueue: reserve capacity
 against the bound owner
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

Hi Florian,

> This is rather complex, do we really need all of this extra machinery?

I added the worker so a queue that was shrunk while full could return
the excess charge as its packets drained. I agree with Chris that the
refund can wait until the next configuration change or queue teardown.
That would let me drop the refund worker and its mutex. Verdicts would
just update the queue's byte count.

I'd keep v1's choice to capture the owner at BIND and take the first
charge when the queue is enabled. That lets userspace bind a queue
and set a smaller limit before it has to pay for the default size.
Does that fit the lifecycle you had in mind?

Thanks,
Alireza




From: Florian Westphal <fw@strlen.de>
To: <alireza@asgari.net>
Cc: <netfilter-devel@vger.kernel.org>, <linux-mm@kvack.org>, "Johannes Weiner"<hannes@cmpxchg.org>, "Michal Hocko"<mhocko@kernel.org>, "Roman Gushchin"<roman.gushchin@linux.dev>, "Shakeel Butt"<shakeel.butt@linux.dev>, "Muchun Song"<muchun.song@linux.dev>, "Andrew Morton"<akpm@linux-foundation.org>, "David Hildenbrand"<david@kernel.org>, "Pablo Neira Ayuso"<pablo@netfilter.org>, "Phil Sutter"<phil@nwl.cc>, "Shuah Khan"<shuah@kernel.org>, "Tejun Heo"<tj@kernel.org>, "Vladimir Davydov"<vdavydov.dev@gmail.com>, "Chris Down"<chris@chrisdown.name>, "Zhang Jiao"<zhangjiao2@cmss.chinamobile.com>, "Song Hu"<husong@kylinos.cn>, <cgroups@vger.kernel.org>, <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Date: Tue, 17 Nov 2026 00:17:09 +0100
Subject: Re: [PATCH RFC nf-next 7/9] netfilter: nfqueue: reserve capacity against the bound owner

 > Alireza Asgari via B4 Relay <devnull+alireza.asgari.net@kernel.org> wrote: 
 > > +static void nfqnl_mem_refund(struct nfqnl_instance *queue) 
 > > +{ 
 > > +    u64 pages; 
 > > + 
 > > +    lockdep_assert_held(&queue->mem_mutex); 
 > > +    spin_lock_bh(&queue->lock); 
 > > +    pages = nfqnl_mem_pages(max(queue->mem_limit, queue->mem_used)); 
 > > +    spin_unlock_bh(&queue->lock); 
 > > + 
 > > +    if (pages >= queue->memcg.pages) 
 > > +        return; 
 > > + 
 > > +    /* Shrinking cannot fail. Keep the packet-path copy conservative meanwhile. */ 
 > > +    mem_cgroup_reservation_resize(&queue->memcg, pages); 
 > > +    spin_lock_bh(&queue->lock); 
 > > +    queue->mem_reserved = pages; 
 > > +    /* A final drain may have happened while the refund was in progress. */ 
 > > +    if (!queue->mem_stopping && 
 > > +        pages > nfqnl_mem_pages(max(queue->mem_limit, queue->mem_used))) 
 > > +        queue_work(nfq_cleanup_wq, &queue->mem_work); 
 > > +    spin_unlock_bh(&queue->lock); 
 > > +} 
 > > + 
 > > +static void nfqnl_mem_work(struct work_struct *work) 
 > > +{ 
 > > +    struct nfqnl_instance *queue = 
 > > +        container_of(work, struct nfqnl_instance, mem_work); 
 > > + 
 > > +    mutex_lock(&queue->mem_mutex); 
 > > +    nfqnl_mem_refund(queue); 
 > > +    mutex_unlock(&queue->mem_mutex); 
 > > +} 
 >  
 > This is rather complex, do we really need all of this extra machinery? 
 >  
 > I had hoped we could do the memcg equivalent of 
 >  
 > vmalloc(4 * 1024 * 1024, GFP_KERNEL_ACCOUNT); 
 > on queue creation / instantiation, and vfree() on instance destruction. 
 >  
 > The only minor inconvenience is queue limit reconfiguration.  But that 
 > also happens from process context, so it should be enough to just 
 > do the equivalent of vrealloc; or, if memcg precharge cannot easily 
 > support that, just vmalloc, then vfree(old). 
 > 


