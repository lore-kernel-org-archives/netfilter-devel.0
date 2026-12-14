Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297695;
	b=p4FEWjoHa6mKWZdX6HwhdbAJlq5bd6Oo9NW+Lru0k3E5zhpLfQmu38ug1pdsPoA+9cbp
	 t1DeBED6m+XT5bfjzHKWQ3VHSmju8HYtyVEubMRGr1fukNOhAzHf+2qomvDluG2BOUh3A
	 TcbUBGwrPn90kXnHyEIcQ0xN2Iv+Gn/pLyJ81RODUISz7DYUVSXawpV47Lfe8cifmKEQh
	 GCMg68fl8eGobxbMVxxDuQqcWIaiZOOSeIjjx3Xq6FJDLzgwPHn9RNUVIeuzvmn2toFMU
	 oAFDNzlUS5aPGl6Zz46pmnuvTg3iXTqDVJQ1+l0LhCu+i0fXlTQ7QI97Eewn7yjl+Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297695;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=98+BF6bRvb4J915mn2mukbBFrApw6DzJFoZBYuy9Z38=;
	b=oUBsZKTxMBG0ojVC6ILVvuyokAucyVLgvSQQKeXoFieXUYqx8BQU15EGrqp0AknTgHLS
	 +kZvUtQtFwzFFFqztxL2r+lLNu8XvqRjq2odReKWidEJOJ/+5W8ZjD5hzX1VcCSu528R3
	 CsQNH0LPqcGlvxPsMWeXpk9rzV4agpLW5aVSJT0E0flvJaSSGCAWjVOglFjqL9Cxugifz
	 B0yih4HQnEQuAjYyLwVlD+JenJQhvRswhtAIDt7btxmlSwXxYJ3otT/AXYjBJ4hVa6Lq5
	 2JjSflZsNcsx30PlDydUraQDwoJjzsFh8IMxFvshzDb5KVLvtNfQM2tgS4+uDe0hkzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=DD0pa85I;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A32F606A31D;
	Tue, 15 Dec 2026 01:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A32F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=DD0pa85I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=DD0pa85I/uWU9iaAczHjtdbEDeOPeoBZFQX7Tqm8IiYiSkX8/UmhRURbznebtFa9RE7dv7h29PBok
	 +N62b2mCalB2BX/CuoQEQaHA7a4gH3DMp+/3cRJAJmWs3D0PL36ji++LlluBldSf0xtEOODRvOq1tQ
	 osEQ0sIHf827yYgw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b209615b19-ccb7d;
	Tue, 15 Dec 2026 09:21:26 +0800 (CST)
X-RM-TRANSID:2ee36b209615b19-ccb7d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b20960ddcd-f4e9b;
	Tue, 15 Dec 2026 09:21:25 +0800 (CST)
X-RM-TRANSID:2ee46b20960ddcd-f4e9b
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu@cmss.chinamobile.com
Subject: Re: [PATCH] netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap
Date: Mon, 14 Dec 2026 19:42:35 +0800
Message-ID: <20261214114235.107717-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
References: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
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

Thank you for the review.  Both findings are legitimate and will
be addressed in a v2.

On the Medium (trigger condition): you are right, I got the
domain story wrong.  jiffies_64 starts 300*HZ below 2^32
(INITIAL_JIFFIES), so it crosses 2^32 about 300 seconds after
boot on 64-bit, not after 49.7 days.  From boot+300s on, the
zero-extended u32 flow->timeout is always smaller than the
64-bit lastused term, so the max_t() degenerates for every
64-bit host, and the damage only needs a stale hardware
lastused.  On 32-bit both operands are zero-extended u32 values
and the failure is the plain u32 wrap.  The v2 commit message
describes these conditions as they are.

On the High (zero lastused): also correct, and a worse failure
mode than the one the patch set out to fix.  Verified in the
source:

- nf_flow_offload_tuple() zero-initializes cls_flow and still
  memcpy()s the stats out when every callback fails, and the
  success count is discarded by flow_offload_tuple_stats(), so
  flow_offload_work_stats() cannot tell a failed query from a
  real report;
- the mtk/airoha/mlx5 stats callbacks return -ENOENT (mlx5
  also -EINVAL) before touching the stats, so any flow whose
  entry is not in the device table delivers lastused == 0, and
  flow_offload_work_add() leaves NF_FLOW_HW set when the
  install fails, so such flows keep getting stats queries;
- with lastused == 0, the v1 comparison passes whenever
  (u32)jiffies sits above 2^31 + T (half of every u32 cycle,
  plus the first 300 seconds after boot), pushing the expiry up
  to ~2^31 jiffies ahead; the 0.9*T stats gate then never
  reopens, so nothing corrects the value and an idle flow and
  its conntrack entry can stay pinned for weeks.

The v2 keeps the software expiry when the hardware stats are
missing altogether (lastused == 0).  Zero is never a real
jiffies timestamp on 64-bit; on 32-bit it can only occur at
the exact u32 wrap tick, where skipping the single update is
harmless.  The per-direction max already ensures one real
report from either direction is enough, so no return-value
plumbing is needed.

pw-bot: cr


