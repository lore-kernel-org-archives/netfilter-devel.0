Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796261079;
	b=S7dQL3tQLbIsnSUL4LBKePW+eq4WfmNFlPUSydFv6br5MmHjmuosvD8bkJ4NmiaMh4wL
	 KQFEL3IJSEdIRLD7cLMfDiFhAswcGACE/U19Cdh5sUlbISCnAYLm0iYSFZY4+oz1DYGj/
	 UbtYsFtVL/8b1o/+TeAcWb0r9HwGtS5bjnDil4HLXfPhVjYP+sGr4K1TDSAL74jrCphwf
	 Z2dvHySaWiL6W58LWQmHKgAZi4wUKZ3jFNdlE748T6UZABR5O1jhWfKX6u6uP7Nzih4gK
	 3WEQUUsCzqyzfGbV6vefq3dvgZporV0mR81A3/P7bIeTvwubQAbK/bjpKDmBLXgJmyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261079;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=stOpbKJR9rvvJYXmo7eGoixQS75g8r1c4iRt5WfX2SU=;
	b=YY31cFcla3DOV4Jp5EFH4l7ugouSXmrf5BjWXSQ3TX+gb/j+dZQeFfWIWSeLRhCYNEBH
	 yGE/WRwPhBC1fEYDZSewnPkMiutEi9b0TwSUgEY5O+DJ4NIwUVUGpvAiLaQ0w0Y8i65fV
	 wn0mryVxn7+IKIHRj3k0vodw2sHJ1UzVNS7obqhP4MzJKbwg6Fe0RW0e94wcmwRhAe7P1
	 zLKXdNSvmh24+Y4PAhZoyHfD9U12CE25O5niWE2gO7h+W896PpAypsRpiTefz9MS3cwQA
	 flDA6J0u9hWldAQ+B630zhMyjVnTmA7LzxNp4GuwnPArKBBNtmGLvLICGXa+RBWw95A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=OoSyUpEM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9C2606A322;
	Thu,  3 Dec 2026 01:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=OoSyUpEM
ARC-Seal: i=1; a=rsa-sha256; t=1796261041; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BQAuN1EZOOLnatxn5I++rM3sU2WQoSNQwsvpoVvoQ/p05IyenJSNN052B96krmQ1NJFjYqUKw8PgU7SPC+qS+Ufp1OTnKDUm8gB9pG7cbabfFi5Ag94kPpxYJLuHca+k4DRlcqKXAFwIIjC1vQtSy/yO/BFuVS7csPT62y+yqV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796261041; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=stOpbKJR9rvvJYXmo7eGoixQS75g8r1c4iRt5WfX2SU=; 
	b=Cg/saayvuTsBWDeM/auHC7vqc6Slekmgjco9vWiMnIQiQRysac3a1VXO5fmUelKEeNFKOTfG2Ud91eoMtSvQvudC8LEYLPbbZnySxUNlN61sZEicGWMiwDV5F1wos4Ft+23tfefuqV25v9LnTyvVC2hpN2DtqANvw1/jESF2BKI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=OoSyUpEMoU9sr6x9q3oUU1tEpfL+7v73kwnWrBbogmRrkTc7nx6DFZgynEf5pQ/lvA4aybnRdLSw6EEk/1uPRmAO/pkd93heba/RYq48huTIcwzzaAvOpxFPE/QqI0etHyLsTtQSviz/JO907J0biUJytIk6HMD1jRZ8phtxqJg=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=stOpbKJR9rvvJYXmo7eGoixQS75g8r1c4iRt5WfX2SU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796261040407239.82189989196013; Thu, 3 Dec 2026 02:24:00 +0100 (CET)
Date: Thu, 03 Dec 2026 02:24:00 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Chris Down" <chris@chrisdown.name>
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
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a23980510b.3d4752d5694007.6472714936139772114@asgari.net>
In-Reply-To: <av0dwzvTBXXLqWCa@chrisdown.name>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <av0dwzvTBXXLqWCa@chrisdown.name>
Subject: Re: [PATCH RFC nf-next 0/9] netfilter: nfqueue: account queued
 memory and reserve capacity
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

Hi Chris,

Thanks for looking at this, and sorry for the slow reply.

> They would just need exporting.

I'll try obj_cgroup_charge() and obj_cgroup_uncharge() on the objcg
captured at BIND. On my base, the helpers take a size_t but use
unsigned int for byte counts in the per-CPU stock. I'll check the
largest charge and refund, and what happens if the owner cgroup is
removed while the queue still holds a charge.

> most of that memory could be reclaimed.

Agreed. I'll try allowing reclaim during queue configuration and check
that a failed resize leaves the previous configuration usable.

> the excess doesn't have to come back as the queue drains.

Yes. On shrink I'll keep enough charged for the larger of the new limit
and the bytes still held. If those packets drain, the surplus can stay
charged until the next configuration change or queue destruction. That
lets me drop the refund worker.

Thanks,
Alireza




From: Chris Down <chris@chrisdown.name>
To: "Alireza Asgari via B4 Relay"<devnull+alireza.asgari.net@kernel.org>
Cc: <netfilter-devel@vger.kernel.org>, <linux-mm@kvack.org>, "Johannes Weiner"<hannes@cmpxchg.org>, "Michal Hocko"<mhocko@kernel.org>, "Roman Gushchin"<roman.gushchin@linux.dev>, "Shakeel Butt"<shakeel.butt@linux.dev>, "Muchun Song"<muchun.song@linux.dev>, "Andrew Morton"<akpm@linux-foundation.org>, "David Hildenbrand"<david@kernel.org>, "Pablo Neira Ayuso"<pablo@netfilter.org>, "Florian Westphal"<fw@strlen.de>, "Phil Sutter"<phil@nwl.cc>, "Shuah Khan"<shuah@kernel.org>, "Tejun Heo"<tj@kernel.org>, "Vladimir Davydov"<vdavydov.dev@gmail.com>, "Zhang Jiao"<zhangjiao2@cmss.chinamobile.com>, "Song Hu"<husong@kylinos.cn>, <cgroups@vger.kernel.org>, <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>, "Alireza Asgari"<alireza@asgari.net>
Date: Wed, 18 Nov 2026 04:38:43 +0100
Subject: Re: [PATCH RFC nf-next 0/9] netfilter: nfqueue: account queued memory and reserve capacity

 > Hi Alireza, 
 >  
 > Alireza Asgari via B4 Relay writes: 
 > >3. Whether the proposed bulk reservation interface is an appropriate MM 
 > >   interface for this use, including the explicit restriction of charged 
 > >   growth to 64-bit kernels. Is this compatibility tradeoff acceptable for 
 > >   the initial interface? 
 >  
 > Hmm, I don't think this needs a new interface. obj_cgroup_charge() and 
 > obj_cgroup_uncharge() on the objcg you take at BIND already deal with root 
 > ownership, reparenting and the kmem statistics, which is most of what patch 
 > 4 reimplements. They would just need exporting. 
 >  
 > >4. Whether non-reclaiming reservation growth is the desired failure policy. 
 >  
 > I don't think so. A long-running cgroup usually sits at memory.max, mostly 
 > with page cache, so resizing the queue would fail with ENOMEM even though 
 > most of that memory could be reclaimed. 
 >  
 > >Increasing capacity obtains the additional reservation before publishing 
 > >the new limit. Failure leaves the existing configuration intact. Shrinking 
 > >preserves queued packets and retains page-rounded backing for the greater 
 > >of the configured allowance and outstanding saved charges. Excess capacity 
 > >is refunded as entries drain, with refund work serialized against resizing 
 > >and coordinated with queue destruction. Refunds settle the actual memory 
 >  
 > Keeping the charge at the larger of the limit and the bytes still queued 
 > makes sense. Otherwise one could shrink a full queue, charge the refund to 
 > another queue, and leave the old packets uncharged. But, unless I'm 
 > mistaken, the excess doesn't have to come back as the queue drains. 
 > Configuration already runs under the nfnl subsystem mutex, so if the excess 
 > is released at the next configuration change or when the queue is 
 > destroyed, it looks like mem_work, mem_mutex and mem_stopping can all go. 
 >  
 > Thanks! 
 >  
 > Chris 
 > 


