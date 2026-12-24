Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123962;
	b=Bv5JBwzZ7X0K39GcP1zzRb7BteMeuIu1o689qFJPCZcZKaLXyXNAoLtFsc0E7Jhqfj+u
	 Am+RTqxiAi9LKQrsZcYTrGGV6QJsZZoD6Tr3lEQ+Gg5wXEaCyDVIHP3Pr+6P3sve95g6m
	 9ys2nGbwH3WSuaPtHRkyBK76JDQSt+ra9EEWG6iKSK9jIqPimt2IsvyN673Y/ZY2hBndt
	 fuC9nAvpnbdQ+nA50v1AQ2dlAUdTYxvRzSU0FXm4e705L/+nTLeHMUdvniwYVhsE0SIzc
	 VlCmcXp2sGeY/ztE4TMO+6yHU8QLfBS+/WBfrxBXiaFYg/xwnf045hkosSmhI5C3y/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123962;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=wvOty0MbqvBh27NIdQKJSNbA7YoR/Y/NzyesWxG7V2c=;
	b=TH5g7sqRv1GXN9cNSuulQqBP5fi7pC+CPmyTix2Mtz5GiCWWjgdxlSp6SJH8+onDg7p+
	 vcm9jvesjwLVlww30+DmpqQynUdnFh+rVDINSQ2hXXfYPKpVYyG6flecok4EN743RatTW
	 BQxvJJmyQ9nnQyd2uMsBIFb7Kjv+Cs1wSodc+bNK4NFLTvOyFuqrJos4eUyXy0ekcKxeH
	 zC5ioIZORf3FlMvc+FthdaGMGtWycgwZyKHV4tbemy8uFkIo2bw6/xPat1xPqSQkY5G3l
	 ctaHGLPy5XxB/O5wwVIVIiS1SSv1QavdWLvbi1CyvtJQ6ujwVj0wHtU5T03QosyBF7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=hijJgSuL;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B89606A321;
	Thu, 24 Dec 2026 14:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B89606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=hijJgSuL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1798123875;
	bh=wvOty0MbqvBh27NIdQKJSNbA7YoR/Y/NzyesWxG7V2c=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=hijJgSuL0zrzVHLZTdUpYYsaJIRIiRjBLE91z4FHq/EPCGkjxGDxiJOLqm3uut6aB
	 l0/KWUiJ/+ENsaiHN5inHYM1Z+5ZLym7EvPyndA/weMuMDq3I5AvyYVbC1uJcHh3ah
	 gx/alE4LcQJ3mLRN14qRL/XNEc6xUUBWl7YlNWTE=
X-QQ-mid: esmtpgz14t1798123870t770c8656
X-QQ-Originating-IP: TAbGxZ8J5Ilmcs1JfxHGcAKM1x8e2t5gneVNbp4PGNY=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 24 Dec 2026 22:51:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12483243697949252016
EX-QQ-RecipientCnt: 7
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_tables: unbind offloaded chains in __nft_release_hook()
Date: Thu, 24 Dec 2026 22:50:47 +0800
Message-ID: <C1B67144849223C0+20261224145047.226785-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: Mn6sU2dhbGGPpEJbSdjlhw5yVpUuOlT1TtFnuHk2J26biOIW8i8dTFyE
	KWUVlBPRw5epmTI8SOMXjL6UOPSE2uk0mIz/wuraRKNXE+EteJRmFI2VaCkq/WmiLTlj6MG
	tespSWTltScCe5p5SZNlE66uIypdeF2ukIBAE51/ilGudBlnDISZsb6L4FGtMRaLcETDxNv
	mqvLTm311P1MumUUcMaV2Nq0ikr45SIbTkm8NCadIHsedDkwdjYJgQHIS82dx+Fp+elXNUO
	eRw7dfjlMsCzGPoEXnP0WotANs8n1upG/D0kCgoLAwckecDKE5FgKaGgTQyyNr/rIL4tAZL
	FcBT4qsqcB+QsRfNbflMymT6efwcQwYdV9xnix2hfeebWbWJnlwNTexxhm6qArHmZd4nrL0
	jfk5n1gL9jPDOcN7NLvABvwbqlpKxpMUzE3seVa7Y/fJA2dsc9HfYY4jz5vlOYt5WbHErva
	MnVPbyovH9SLb6Ws0fbsRTz3Aiy7vOpXBDASDFwS5xwA5HNgMxvMvyut4ouK6Xa5bgWAwRM
	Gp337tNCJQatKdJekhJ/huwB/qeeeXpsVbNBh0l/nW26iOU/0diw1GntdKNMx6HzD+bf5qA
	OEvagg5pCDPFO51BhJEVRktXk2vCsJeZuK6bhXVKAPIMksn0p6afS1PVUMicl0XUFKAZm3Q
	q/PWlQo+0shSVfBLucmo2BzigWGBaxgOHM3XDPrzo2iCLP0RIUFc0L0gnCKvMpWJq1TqDd4
	zg24IdWSB7HjJ1sJkO1RGVqLiz50bmp0RCM5Xs4D3MEiKJjjsDPU8VKgATUUTvkJlc10b4Z
	46p9kSdU0qkhD4uK8ai5DpzOaGTwfwS9Idwht4B06rQAKvVyZT7g3Bd5pi+MEazfJL6JH/1
	mPq3bgoDD71dyenUwt5rA5EUF8VsjLrk/mmN3E1C+YrO+jdN46vYNlsChWf+8rrt1evYsrY
	TMlSsJXvsa7RYVjWHRm92K2frSULkEByhqRLem/72kW5cPqcjx+jb546MjeHpTY2aD3ira3
	bOpALescyCwoQGrl2vhC6w6pa6k8m+OJkxZibYSCfqrKdKcp8Y
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

When a base chain with NFT_CHAIN_HW_OFFLOAD is created in an
NFPROTO_NETDEV table, nft_flow_rule_offload_commit() binds a flow block
callback to each attached netdev at transaction commit, regardless of
NFT_TABLE_F_DORMANT. During normal deletion via NFT_MSG_DELCHAIN,
nft_flow_rule_offload_commit() invokes nft_flow_offload_chain() with
FLOW_BLOCK_UNBIND to tear down the offloaded rules and remove the flow
block callbacks from the driver.

However, unlike flowtables in the same function, __nft_release_hook()
only calls __nf_tables_unregister_hook() for each chain and never
unbinds hardware offload blocks. This path is reached when a
non-persistent table owned by a netlink socket is released in
nft_rcv_nl_event() on socket close, or when a network namespace exits
in nf_tables_pre_exit_net() for tables without an owner. The subsequent
call to __nft_release_table() frees the base chain while its flow block
callbacks remain registered in the driver. This leaks the flow block
callbacks and any offloaded rules, causes subsequent FLOW_BLOCK_BIND
attempts on the same device to fail with -EBUSY, or -EEXIST in drivers
that reject duplicate bindings, and leaves dangling basechain pointers
in indirect flow block callbacks and flow_indir_dev_list entries.

Make nft_flow_offload_chain() non-static and call it with
FLOW_BLOCK_UNBIND in __nft_release_hook() for NFT_CHAIN_HW_OFFLOAD
chains in NFPROTO_NETDEV tables before __nf_tables_unregister_hook()
releases the chain's hooks.

This bug was discovered by manual code inspection after observing
that syscalls expected to succeed kept failing during Syzkaller
fuzzing. The bug itself does not trigger a crash or warning that
Syzkaller can detect.

To reproduce:

  1. Create a netdevsim device via /sys/bus/netdevsim/new_device.
  2. Open a NETLINK_NETFILTER socket and sendmsg() a batch with
     NFT_MSG_NEWTABLE using NFPROTO_NETDEV and NFT_TABLE_F_OWNER
     without NFT_TABLE_F_PERSIST, and NFT_MSG_NEWCHAIN for an ingress
     base chain with NFT_CHAIN_HW_OFFLOAD on that device.
  3. close() the socket to release the table via NETLINK_URELEASE.
  4. Repeat step 2 from a new socket on the same device; the commit
     fails with -EBUSY, while another netdevsim device succeeds.

Fixes: c9626a2cbdb2 ("netfilter: nf_tables: add hardware offload support")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
 include/net/netfilter/nf_tables_offload.h | 2 ++
 net/netfilter/nf_tables_api.c             | 6 +++++-
 net/netfilter/nf_tables_offload.c         | 4 ++--
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/include/net/netfilter/nf_tables_offload.h b/include/net/netfilter/nf_tables_offload.h
index 14c427891..99547b8e2 100644
--- a/include/net/netfilter/nf_tables_offload.h
+++ b/include/net/netfilter/nf_tables_offload.h
@@ -103,6 +103,8 @@ int nft_flow_rule_offload_commit(struct net *net);
 	memset(&(__reg)->mask, 0xff, (__reg)->len);
 
 bool nft_chain_offload_support(const struct nft_base_chain *basechain);
+int nft_flow_offload_chain(struct nft_chain *chain, u8 *ppolicy,
+			   enum flow_block_command cmd);
 
 int nft_offload_init(void);
 void nft_offload_exit(void);
diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index b184c739c..426072616 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -12047,8 +12047,12 @@ static void __nft_release_hook(struct net *net, struct nft_table *table)
 	struct nft_flowtable *flowtable;
 	struct nft_chain *chain;
 
-	list_for_each_entry(chain, &table->chains, list)
+	list_for_each_entry(chain, &table->chains, list) {
+		if (table->family == NFPROTO_NETDEV &&
+		    chain->flags & NFT_CHAIN_HW_OFFLOAD)
+			nft_flow_offload_chain(chain, NULL, FLOW_BLOCK_UNBIND);
 		__nf_tables_unregister_hook(net, table, chain, true);
+	}
 	list_for_each_entry(flowtable, &table->flowtables, list)
 		__nft_unregister_flowtable_net_hooks(net, flowtable,
 						     &flowtable->hook_list,
diff --git a/net/netfilter/nf_tables_offload.c b/net/netfilter/nf_tables_offload.c
index 48b9e58e0..38391a9ac 100644
--- a/net/netfilter/nf_tables_offload.c
+++ b/net/netfilter/nf_tables_offload.c
@@ -497,8 +497,8 @@ static int nft_flow_block_chain(struct nft_base_chain *basechain,
 	return err;
 }
 
-static int nft_flow_offload_chain(struct nft_chain *chain, u8 *ppolicy,
-				  enum flow_block_command cmd)
+int nft_flow_offload_chain(struct nft_chain *chain, u8 *ppolicy,
+			   enum flow_block_command cmd)
 {
 	struct nft_base_chain *basechain;
 	u8 policy;
-- 
2.43.0
