Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642294;
	b=DvRZ+z0xJaC/+YPsJj0LPSTTJ5W6JHT2QM/qKrvhgyioe1jATLNc/EYaPYqrWC0m5b1b
	 bQGaogl5SARskb4CGiOQHINgIq7xPDa/APndrQdaH7ssnOSbfpvX1C1UAW70ZkjJ2dDdl
	 uqV/9F/SO2kIIara49MUpRrBFsj8Q2QMV/BYUD9/v18Xj32K9ajgcfWFySlaeQm0G9wSH
	 iZgOsD7mPxZYrD+iv18q+Y2dZjpuVj015EUCCwzqOG2PwVIkuWRkhlLiJ7+7b0Q/+yKok
	 1j/pfvmqgkvSrj4FnB1s0OjE4Mz+FSGoml+hWIdYZSH4l73NFrSU5bnGFZVt8HdY+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642294;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=PdPHH+gCcHeAkSmZ7wQr1JMSOcFfMNwSkjVlNXHVrEw=;
	b=o/FwuFMG1J/giyfHrPkFJua84D799g3EQBMmVSqlpYjDwkoQrW5IX+AV1MEyKM/7kvEJ
	 yiBLBaY0F2pRKUreLkvjg2dV5/lzM+1xRe78nB+0vWD33GSa/lk30oAWKSC/2x3NiZVYJ
	 qG0wQyn/QurEc+LcTlapFjYN9H5RC8mK6ezPOaIDka5P2cexVbRb1fwcBBlSoSGDC2xp7
	 jqYnaW3fhCBRYhrydysAZAqS+Kfs6B8SYMtFB6/cfqoDGuCH82G83MCbUVifEeydEi84X
	 hnppPF3K3En7BTg9b++/HmsSUgHZyul+5LXl/tjHNK4OaPjRRQm2SIb+4GgNIvcPSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="BU/XCA4m";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A089606A32E;
	Sat, 19 Dec 2026 01:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A089606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=BU/XCA4m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642285;
	bh=PdPHH+gCcHeAkSmZ7wQr1JMSOcFfMNwSkjVlNXHVrEw=;
	h=From:To:Cc:Subject:Date:From;
	b=BU/XCA4mEd5IKt7KdHPZ00lrEtav73g5JhXb4LAZqR5fhZVQr0dth0RnqJB3qt3P2
	 KspqOJOvfMshs9y/+iUlLugVQNJtIozNGC19Top3d9ctkAsMpCiAM5XmWth2mPbe4O
	 7mGgW5Y/n6snTZVbN1t9J8K1p5BakabQIyd8cig0qlElvReDdLpXipsWNsc8JR3CeM
	 u77L+EGDS6y1FKDtLLAPWhWDb7HDlj/pCS8cncofDgwh3i5GjqOYKb/KVZZaPe0jDV
	 cLoLz/06BFQoekDQYlTM0q6idy7Y+Rl81cXnGj2pcmyJ0Iez2Z1SMpXZTWFPP8ZGrH
	 yO0S86LV26/Ug==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 80604603AC;
	Sat, 19 Dec 2026 02:04:44 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 00/14] Netfilter updates for net-next
Date: Sat, 19 Dec 2026 02:04:26 +0100
Message-ID: <20261219010440.3670534-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

Hi,
 
The following batch contains a late Netfilter updates for net-next:

1) Patch 1 addresses a race in the nf_conntrack_buckets sysctl handler,
   that has been reported by LLM. From Fernando F. Mancera.

2) Two patches to use {WRITE,READ}_ONCE to annotate data-races on conntrack
   sysctl handlers, from Jiayuan Chen.

3) Support for SCTP in netlink dump port filtering, from Shashank Mohan Jain.

4) Do not schedule hw stats fetch for a flow that is in teardown state.

5) Remove NF_FLOW_HW_DYING since the PENDING bit has been generalized.

6) Make IPS_HELPER unchangeable through ctnetlink, from Florian Westphal.

7) Remove redundant ifidx in the flow tuple union that describes the tx
   path.

8) Skip unnecessary checks if flow is in teardown state from GC.

9) Two patches to validate if nftables expression is used from the correct
   chain priority. This is used by nft_ct zone validation. From Florian Westphal.

10) Limit ipset hashsize to 2^30 after rhashtable conversion, from Florian Westphal.

11) Remove unused ipset stubs after rhashtable conversion, also from Florian.

12) Consolidate device lookup in the flowtable tx path and use
    DEBUG_NET_WARN_ON_ONCE.

Please, pull these changes from:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git nf-next-26-12-19

Thanks.

----------------------------------------------------------------

The following changes since commit 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b:

  ppp: retire BSD-Compress (2026-12-15 10:12:28 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git nf-next-26-12-19

for you to fetch changes up to d0d3b08e29cba02a8816d3e1e6091d80ac2aa244:

  netfilter: flowtable: consolidate device lookup in xmit path (2026-12-19 01:51:28 +0100)

----------------------------------------------------------------
netfilter pull request 26-12-19

----------------------------------------------------------------
Fernando Fernandez Mancera (1):
      netfilter: conntrack: prevent nf_conntrack_buckets race condition

Florian Westphal (5):
      netfilter: conntrack: do not let userspace clear IPS_HELPER
      netfilter: nf_tables: take chain priority into account for validation cache
      netfilter: nft_ct: validate hook and priority for ct zone set
      netfilter: ipset: limit hashsize to 2^30
      netfilter: ipset: remove obsolete data_next stubs

Jiayuan Chen (2):
      netfilter: conntrack: annotate data-races around conntrack sysctls
      netfilter: conntrack: annotate data-races around timeout and tcp sysctls

Pablo Neira Ayuso (5):
      netfilter: flowtable: unify hardware offload handling in GC worker
      netfilter: flowtable: remove HW_DYING bit after new pending bit
      netfilter: flowtable: remove redundant ifidx field in tuple output union
      netfilter: flowtable: GC skips dst check for flows in teardown state
      netfilter: flowtable: consolidate device lookup in xmit path

Shashank Mohan Jain (1):
      netfilter: ctnetlink: support port filters for SCTP

 include/net/netfilter/nf_conntrack_acct.h          |  6 +--
 include/net/netfilter/nf_conntrack_timestamp.h     |  2 +-
 include/net/netfilter/nf_flow_table.h              |  4 --
 include/net/netfilter/nf_tables.h                  |  4 ++
 include/uapi/linux/netfilter/nf_conntrack_common.h |  7 ++-
 net/netfilter/ipset/ip_set_hash_gen.h              |  9 ++--
 net/netfilter/ipset/ip_set_hash_ip.c               |  5 ---
 net/netfilter/ipset/ip_set_hash_ipmac.c            | 13 ------
 net/netfilter/ipset/ip_set_hash_ipmark.c           |  6 ---
 net/netfilter/ipset/ip_set_hash_ipport.c           |  7 ---
 net/netfilter/ipset/ip_set_hash_ipportip.c         |  7 ---
 net/netfilter/ipset/ip_set_hash_ipportnet.c        |  7 ---
 net/netfilter/ipset/ip_set_hash_mac.c              |  6 ---
 net/netfilter/ipset/ip_set_hash_net.c              |  6 ---
 net/netfilter/ipset/ip_set_hash_netiface.c         |  6 ---
 net/netfilter/ipset/ip_set_hash_netnet.c           |  6 ---
 net/netfilter/ipset/ip_set_hash_netport.c          |  7 ---
 net/netfilter/ipset/ip_set_hash_netportnet.c       |  7 ---
 net/netfilter/nf_conntrack_core.c                  |  8 ++--
 net/netfilter/nf_conntrack_ecache.c                |  2 +-
 net/netfilter/nf_conntrack_expect.c                |  2 +-
 net/netfilter/nf_conntrack_netlink.c               |  5 +--
 net/netfilter/nf_conntrack_proto.c                 |  6 +--
 net/netfilter/nf_conntrack_proto_gre.c             |  4 +-
 net/netfilter/nf_conntrack_proto_icmp.c            |  4 +-
 net/netfilter/nf_conntrack_proto_icmpv6.c          |  4 +-
 net/netfilter/nf_conntrack_proto_sctp.c            |  4 +-
 net/netfilter/nf_conntrack_proto_tcp.c             | 39 +++++++++--------
 net/netfilter/nf_conntrack_proto_udp.c             |  8 ++--
 net/netfilter/nf_conntrack_standalone.c            | 18 +++-----
 net/netfilter/nf_flow_table_core.c                 | 43 +++++++++---------
 net/netfilter/nf_flow_table_ip.c                   | 36 ++++++---------
 net/netfilter/nf_flow_table_offload.c              |  1 -
 net/netfilter/nf_tables_api.c                      | 51 ++++++++++++++++++++--
 net/netfilter/nft_ct.c                             | 42 ++++++++++++++++++
 35 files changed, 191 insertions(+), 201 deletions(-)
