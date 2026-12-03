Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364954;
	b=dP2RFe5Zki4r+WYxdM4qK05D4gV0qP//4zr0ix6/e9NUMQqta9xH5JiZIhKBca+pzr4i
	 s7Dsk5sU8un7wghezsNsOysapuMJQFzXnXswCGaESB8p8AMq18hJAQRsGeete3mk3NkaH
	 BuguX0PRdcK5UGmO0k97Z+Uvey1t8m5zbjoDQmfhX8x1GurytCQz8ellXROYbWkmm/hgq
	 Mj5vJ636PSBk2rUrq/W+Lv54GXRBPVV1MY6EoyVFP7h1gcuDyLtxMnWEcQJqNrNaL+M1m
	 Z55QiRAL7YFCQgdmw7gixqGgIOziyC6zVeQU55DDWuFEt8sivuqZ4bJenFSk8Wt0tkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364954;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Kty5aNeH4sMLe+k8qdIJrn9e+qom94BIRWCuiS9OKk=;
	b=fxt2ipO+K4GWpxrjjXXPDH4O77Sskv7jXCqdO9PnsMBclqQIjBu2ZPkZum1ZRZSGTNds
	 I8xNclHXGLPdMrYtM950CgXV08JntPg4HfZb7EWtBA5Iw37TM8AO0ThKukupxy3hx1DB2
	 mCCiCXLnDi4KY2YKpmA8GtZR7ej4+R8i3bfAVPfQ0LfBxcBhmdBqx0ZVC28GTrRSuzftk
	 oTjU1chZZJSOj4vAff+ZCnldkNowmzs1T96MmUDFS7OyGbrfBLTSLdA/R84qi73dL8D3X
	 DyFjRDKL3WKP3zqsXXhdxMP/TalhliquqQycjN8t4zmIy63fC3uY8lIBFLiZckVWTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nyG31XaO;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8642606A330;
	Fri,  4 Dec 2026 06:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8642606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nyG31XaO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=nyG31XaOWOlDlIyxg8lebqnsVA1QAlsTYRcAodtEc9GgmdR9Gb2ag8ajCJNmSbJdQKYix3ubqlxA1
	 R0vP6VJ15QS9wHjnEJmgiRBwM2mZf+B9+z3tbGZnwbeL1mL/HjWkIjdAvzgE5l1MyRBPB4X/ehwF/f
	 l71EGyS+suZd0XAQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b125a9507c-ddf83;
	Fri, 04 Dec 2026 14:15:49 +0800 (CST)
X-RM-TRANSID:2ee26b125a9507c-ddf83
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b125a7b4aa-8c651;
	Fri, 04 Dec 2026 14:15:49 +0800 (CST)
X-RM-TRANSID:2ee46b125a7b4aa-8c651
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu@cmss.chinamobile.com
Subject: Re: [PATCH] netfilter: flowtable: update skb csum after pppoe header push
Date: Thu,  3 Dec 2026 21:51:45 +0800
Message-ID: <20261203135145.191790-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203094901.164422-1-lvjunyu@cmss.chinamobile.com>
References: <20261203094901.164422-1-lvjunyu@cmss.chinamobile.com>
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

The issue was found by manual code inspection and has not been
triggered at runtime yet. Details for both questions:

How the issue was discovered:

While reviewing the flowtable encapsulation paths in
nf_flow_table_ip.c I compared nf_flow_pppoe_push() against its
sibling helpers. Every sibling path keeps skb->csum in sync when
it moves skb->data:

  - nf_flow_vlan_push() calls skb_postpush_rcsum() after pushing
    the vlan header
  - the pop path (nf_flow_encap_pop()) uses skb_pull_rcsum() for
    both vlan and pppoe

nf_flow_pppoe_push() pushes the 8-byte PPPoE session header
(__skb_push(PPPOE_SES_HLEN)) but never folds those bytes into
skb->csum, so for CHECKSUM_COMPLETE skbs the checksum stops
covering the bytes from skb->data onwards. Checking the history
(cgit, commit 18d27bed0880) shows the call was missing on the day
the helper was introduced, so this is a defect since the first
version, not a regression of a recent refactor.

Whether the issue was actually triggered:

Not triggered at runtime so far; the defect was established by
source inspection, so the runtime evidence is an impact analysis
rather than a trace:

with a pppoe-offloaded flow and a CHECKSUM_COMPLETE skb, every
later incremental checksum update on top of skb->csum starts from
a stale base (the pushed 8 header bytes are missing from it), so
downstream consumers can compute a wrong final checksum and drop
valid packets. The fix mirrors the vlan push path and only
touches the pppoe push path, so the change is limited to keeping
the existing invariant on one more path.

The patch is build-verified against mainline tip (nf_flow_table_ip.o
compiled clean) and checkpatch-clean.


