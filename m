Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.208.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668444;
	b=XdxT6urLrOM1JoVCBe1lCVRP5daB1bTUpbTt4/jMJTh8HVCZ76PEDlDDJngPXGM0h6TX
	 0JhH+usudj8WzAOm8x+xLB2u+j6Ss4+M16mU4sYEOfbLwqvPpQ+Xay4WW3qiBEiiSx4FS
	 YiLvcG7I5//uqo3xKSCceQ2CD4KiSf2ERrLG3QXM5d2vrRK9Hx5ca4m/XLz24Y63AzvF1
	 UGxOadB4gm+mfrKsXhgJvpTZqwsuxhzFHnSUhM7sf1KTwJbwJLcslJjfBqM56JqrNGKTW
	 68iT/RbaPujRg0P43IyX70ttbNkVezZmEX7hfdRZkoiL1NJeFNk/tQHEak3mtDroZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668444;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Arithmetic-Reaction:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Envelope:
	 X-CM-Analysis:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZnlX/dqQt52R2PuGMM8QkQ5YLZNGZc2iLW8/FbzJBLc=;
	b=DO9l37brgTmiIBtMFOTTvC1jBou+kap8FATGP4sB4XO5WyfCy1ct3KqgO3RlD/dwGSgv
	 5pvii/IOYRs/50CJ6OucaSUs/g0NwrhLDB9CksRHovu3fNCktxIX5pNKoVSt98DuEAvTq
	 UPiEQdXwvqYYAXrrFHVcO6EETLqfUl8w91pyBtYM/folMBNBL5PzWE3/siPUzTHo3HxS+
	 NHigUb4JB1Q+IuAi6XHMNbNGaTFBKYP+++V/+oo9B9d1tGySlbyrxftjQfVn48x0nA8GJ
	 M0tt30p4q5wGEb2/RTeBRSvSYm3RYcf2K4RqrGvLKqtZNBB0ZsYnYunfciqgIS3A6zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=qxVxbi0a;
	arc=none smtp.remote-ip=23.83.208.76
Received: from gray.apple.relay.mailchannels.net (gray.apple.relay.mailchannels.net [23.83.208.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31541606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31541606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=qxVxbi0a
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id A604D4E3522
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:17 +0000 (UTC)
Received: from fir1.relay.mail.hostinger.com (trex-green-0.trex.outbound.svc.cluster.local [100.103.61.80])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id C9FFB4E361E
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:12 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Arithmetic-Reaction: 1f49c05d29d40d6b_1798668437597_3998297781
X-MC-Loop-Signature: 1798668437597:3852518670
X-MC-Ingress-Time: 1798668437596
Received: from fir1.relay.mail.hostinger.com (fir1.relay.mail.hostinger.com
 [148.222.54.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.61.80 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:17 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9
	yZyIsInRlbmFudCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eU
	Bpb2FyeC5jb20ifQ==
X-Hostinger-Mail-Id: 5ca38fa6049d11f29926bc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5ca38fa6049d11f29926bc2411963110 for <netfilter-devel@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZnlX/dqQt52R2PuGMM8QkQ5YLZNGZc2iLW8/FbzJBLc=;
	b=qxVxbi0a2vZV6v0NfT2izn75mpaX8Q4kxwNW2R/QXDRifz4qgh89UVYFyX4T3iouwVg838
	cH9tvLpU9dC6b0/nD6xiA4Wk093xOXm/ZOpeBbucgGn3hqErfGGIuszSpI8TCAGO701CTe
	Rz0Q5haf4ymsO4Ek5la44FUa2Hqz7AIt0nj2J/uwjs+lrufjldwdsVTaCZjlM+N7wF/PJZ
	5ThsEWP5F+n8fZOzgZTuLes+ZLFFK4bHE7Zof/7w2vw494prhg5pOp5wtW+X9sGmSwqGJs
	03uxZIELnP/bms52Fw1v8me0Lly/kDgegl5jiivb7PPilHQV+TNGD7nuK4lvAg==
X-AuthUser: security@ioarx.com
X-CM-Envelope: MS4xfNS6fARhJ2+Q5rjH25Rc46X4pnVqfk5NODaXu2uWar0DV+FIN+6ivQnL6z/Yo02wW7ggB4F5i5is1UWI6bdsb71KHixtu5NMctrnlgiX+1Bap8MjQcW2 U+s0AVbjjn+fXbASowreTNHmN3prTL9OwlI+a33s2aXb2KHV0HIiP6EpaUyDWyn7rbGkiFBgyaM8hGEHrWS7Ug3S+oa3v01aWdFATpsZrj4FoENiuLDwQFBP d9BmdOeOyk9iqlPxApQQaElMLKvv23vNdnE3yAgGPV9UORng3F6GzopT/4pun61+CmqnKxx5zQ+VHsGUZQT5zH1OJPny/UCo/84qm2HtYhdnAx3VDO+d0NFt U/URG0hTcIi+SMxruijCCXa5TC1DdbQyw556ectdS/szRd/OvW/uAFmhuBoS0CxBdFcDi24d
X-CM-Analysis: v=2.4 cv=ZJmFmm7b c=1 sm=1 tr=0 ts=6b35808f a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=3HDBlxybAAAA:8 a=YyWad-C4AAAA:8 a=sof1Tq65SMVrRgeKqTMA:9 a=laEoCiVfU_Unz3mSdgXN:22 a=axF2gdSAH91XkHQ5xmYM:22
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw:T4
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:09 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 3/5] netfilter: nf_tables: set on dead bit when performing early element removal
Date: Wed, 30 Dec 2026 17:06:05 -0500
Message-ID: <20261230220608.3513-4-security@ioarx.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230220608.3513-1-security@ioarx.com>
References: <2026123035-synopses-famine-8586@gregkh>
 <20261230220608.3513-1-security@ioarx.com>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

commit 132a02beb46fc4d497c41c81ed0dda7956fa4171 upstream.

.commit call for sets is skipped if set->dead flag is set on, but this
flag is set on later in the commit path.

This also reintroduces the bug fixed in commit 7315dc1e122c8
("netfilter: nf_tables: skip set commit for deleted/destroyed sets").

Fixes: 1e3b9e1c77fe ("netfilter: nf_tables: call set ops .commit when building new ruleset blob")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Ali Mohammadi Ruzbahani <security@ioarx.com>
---
 net/netfilter/nf_tables_api.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 0d0d291d9e6f..27cc93bb0d85 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -10867,6 +10867,10 @@ static void nft_set_commit_update(struct nft_ctx *ctx,
 		nft_ctx_update(ctx, trans);
 
 		switch (trans->msg_type) {
+		case NFT_MSG_DELSET:
+		case NFT_MSG_DESTROYSET:
+			nft_trans_set(trans)->dead = 1;
+			break;
 		case NFT_MSG_DELSETELEM:
 			te = nft_trans_container_elem(trans);
 			if (!te->set->ops->commit)
-- 
2.53.0

