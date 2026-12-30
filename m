Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.216.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668438;
	b=zs+a4wQ7NA5jhIfbDt2g19zdz9C1ko/+MGGc8nmmuan01dyYd7+iJw/PxqCJ4yIR8fz4
	 PQoXRH7VxdOpvwA6HDl+kUtv86Kv3TCAyJK1chi6+w07QzODguulzSYBcZOVa5WWSDe8G
	 ddyzAaCxvslEhW+iGmZwhIEHzw5/gxiTpGNCYIs283uWZeC2zB7J7t7n2TIWxT5qa5m3n
	 W+f41bavVI/A5pyyqenY41j7qLEVFIOeRaAWdb6QpC9N0H+ABWkfvRiQeEtik5LisOq2w
	 zOPKhN2VtPbrbqmSoJlpkNau5rYdZmq6D1DQJqq5flMmAg4BrcKB0t7aNtE7+6q92sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668438;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Cellar-Battle:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Analysis:
	 X-CM-Envelope:X-AuthUser:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WeuDJv+GVymMgMxpMcTpJJesjK50jdT0myiZhZC+qrA=;
	b=eFsIevBFv5HmYmIj8YtunYjvaKZmxsvvlXcVJ5KBsP2Slze+v1mF42MNNcxtety5k3L+
	 yTtKUwD310sGDYlaZNZkiRgO/1oToBv/Rmjur1B+YmLdziPJ/mrvsfnLWUq/7msadsbwX
	 /7TEpUrOHz3BAWq4t86UiPyZugoDgfI7nc6DbonoTrgoZTGzrQ5wdiLWNb4NOYYqC9jFL
	 6JH3q8xv7eMfLahxFCxZvhpd21UgtANYFLnwegiVFtvX934ilnBBBg7VsDXjUM+4FYAIO
	 9Hnr81MPU5IM1/5ClEIteS9zw9fpRgJFuAnuJogEQ1gLPtETKd6IzWFri2/K0QTovDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=g2zyDl0o;
	arc=none smtp.remote-ip=23.83.216.16
Received: from beige.pear.relay.mailchannels.net (beige.pear.relay.mailchannels.net [23.83.216.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0129C606A684
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0129C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=g2zyDl0o
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 1FB81643335
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:11 +0000 (UTC)
Received: from fir6.relay.mail.hostinger.com (trex-green-8.trex.outbound.svc.cluster.local [100.103.62.29])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 44B76643325
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:06 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Cellar-Battle: 14db816b65237373_1798668431032_2926898986
X-MC-Loop-Signature: 1798668431032:843094816
X-MC-Ingress-Time: 1798668431032
Received: from fir6.relay.mail.hostinger.com (fir6.relay.mail.hostinger.com
 [148.222.54.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.62.29 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:10 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9
	yZyIsInRlbmFudCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eU
	Bpb2FyeC5jb20ifQ==
X-Hostinger-Mail-Id: 588dfad4049d11f2984abc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 588dfad4049d11f2984abc2411963110 for <netfilter-devel@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668423;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WeuDJv+GVymMgMxpMcTpJJesjK50jdT0myiZhZC+qrA=;
	b=g2zyDl0okh2bJsFUBsiCQ5DuO3JT71wrILbzK+c/083VWaURwAXw/QwbNZpVTxo/EwLDF0
	DBhFkOVLwJOBXAdPcFIhmMBH+U+i2uiUyqXBPHAIabovT5MPZ++0F7EvayySDu68TvMV1N
	OJbjUtTRE4XWoYuwiIzzu8jlZViEOG7d9lcoPYrn/0cs8vymRwH78MJxKkQwn4U534aFV4
	eh/bSeyay162gCTMMDRxPczSyfxZq6BrE9d38RdnUUWpTjqe2WHd1COlZD8/DAEY7zdovR
	I5iEOCRvViduheYmU+0mXmzajpLeCfziyXxXQQAXsEja2BpTywy8sN6cKaaUHg==
X-CM-Analysis: v=2.4 cv=CoDtcW4D c=1 sm=1 tr=0 ts=6b358087 a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=VwQbUJbxAAAA:8 a=ZLGELXoPAAAA:8 a=YyWad-C4AAAA:8 a=izpzUSb8Rxtlb_d75voA:9 a=CFiPc5v16LZhaT-MVE1c:22 a=axF2gdSAH91XkHQ5xmYM:22
X-CM-Envelope: MS4xfC6fSFqJRBkXl5oj2gpZ58FOGJsqx/ukqBqjiY8HKNv31PvFu7tyJNHGffGOeUSHps9MqZbfOUqMHbOtOM3+yAVOwrYFvgAQkQpPN77+YUSv21XFQXAV xe1VTBNxsKmVdVFqG19QsxxLbBaUzOmwy9EAtDB8eMOjnBuPxcBloNj9/bwHo8UqMZhTxv26LS5e8tb2se27j2fBMA3/J9Y/UXGKQ+eEvDJcuzZ+RyM8xF0X kwsSgn0FTAuJ6jWUCsZoqU2Me8Go3voabNxxf0B/+JY8lPLVc7/AHmZ4Uek7mt/xJ60dIPcsj+JxY7qvMwAqvIcNkPCh4LovYiKfiPeqgpKsUnW8uU3Ew7r2 63Tgm2/KmYlVLBNEskyBv1EvsCv4/JgOhl8hZTqIKFxqlQqoQvNvbaPZvKKjssw5yDf2eIRG
X-AuthUser: security@ioarx.com
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:01 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 0/5] netfilter: nf_tables: backport interval set regression fix
Date: Wed, 30 Dec 2026 17:06:02 -0500
Message-ID: <20261230220608.3513-1-security@ioarx.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026123035-synopses-famine-8586@gregkh>
References: <2026123035-synopses-famine-8586@gregkh>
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

Please consider these five upstream commits for 6.18.y. Greg requested a tested, signed-off backport for review [1].

We reproduced the interval set regression on v6.18.71. When one transaction recreates an interval set and replaces the rules that use it, the new rules can briefly see an empty set. Some packets were dropped even though both rulesets allowed them. In separate tests, packets reached the receiver even though both rulesets would have dropped them.

For rbtree sets, the regression appears to date to 36ed9b6e3961 ("netfilter: nft_set_rbtree: translate rbtree to array for binary search") in v6.18.14. The lookup started using an array built by the set's .commit callback, which runs after the generation switch. Adam Tulinius reported the issue in July [2].

We cherry-picked the five commits onto v6.18.71 in upstream order without conflicts or changes to the upstream code. Patch 1 prepares for patch 2, which publishes the set contents before the generation switch. Patch 3 handles deleted sets and patch 4 removes the unused list left by patch 1.

Please apply all five together. Patch 5 fixes a use-after-free in rbtree garbage collection introduced by patch 2.

The first two diffs contain 147 and 100 lines of changes and context, respectively (166 and 110 including diff headers). Please consider an exception to the 100-line limit so we can keep the upstream commits intact.

Testing
-------

We ran additional tests after the original request. The results below are from those new runs. We built the kernel after each patch on x86_64 with GCC 15.2.0 and saw no compiler warnings. We tested in a QEMU/KVM guest with four vCPUs.

Each case sent 20,000 allowed and 20,000 blocked UDP datagrams over three seconds during repeated ruleset updates. The default case used IPv4 addresses and 1,500 unrelated rules. Each number represents one run. Patch numbers are cumulative.

Kernel and test case                   Unexpected drops   Unexpected passes
v6.18.71, default                          56, 60             85, 57
v6.18.71, 6,000 rules                     183                139
After patch 1, default                     52                 63
After patch 2, default                      0                  0
After patch 3, default                      0                  0
After patch 4, default                      0                  0
Full series, default                        0, 0, 0            0, 0, 0
Full series, 6,000 rules                    0                  0
Full series, IPv4 addresses and ports       0                  0

With KASAN, PROVE_LOCKING, PROVE_RCU and kmemleak enabled, the default case showed 1,388 unexpected drops and 1,141 unexpected passes on v6.18.71. Both counts were zero with the full series. We saw no KASAN, lockdep or kmemleak reports.

Each test had the same outcome on both debug kernels. We observed no new failures with the series.

Test suite                              Passed    Failed    Skipped
nftables 1.1.6 shell tests, quick          447        10         12
Nine skipped tests run separately            8         1          0
v6.18.71 netfilter selftests, 29 scripts    17         4          8

We tested intermediate steps only on the normal build. We did not exercise the specific use-after-free fixed by patch 5.

We did not run conntrack_dump_flush, nft_queue, br_netfilter_queue or nft_concat_range_perf. Our setup lacked iptables, ebtables and bridge netfilter. We did not test other architectures or physical network hardware.

[1] https://lore.kernel.org/all/2026123035-synopses-famine-8586@gregkh/
[2] https://lore.kernel.org/all/589d243b-3d88-4138-9786-1bbb4347e79d@app.fastmail.com/

Regards,
Ali Mohammadi Ruzbahani
Chief Technology Officer
IOArx Inc. | Calgary, Canada
https://ioarx.com

Pablo Neira Ayuso (4):
  netfilter: nf_tables: move set_update_list to nftables per-netns
  netfilter: nf_tables: call set ops .commit when building new ruleset blob
  netfilter: nf_tables: set on dead bit when performing early element removal
  netfilter: nf_tables: remove leftover set_update_list

Weiming Shi (1):
  netfilter: nft_set_rbtree: skip transaction elements during GC

 include/net/netfilter/nf_tables.h |   1 +
 net/netfilter/nf_tables_api.c     | 106 ++++++++++++++++++------------
 net/netfilter/nft_set_rbtree.c    |   2 +
 3 files changed, 68 insertions(+), 41 deletions(-)

-- 
2.53.0
