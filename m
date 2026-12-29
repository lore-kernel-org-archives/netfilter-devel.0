Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509135;
	b=pu7OMo4u3ywXZNIq5auD0da94UUsBq6iDmzCaEC0mYxrtOwg1P80YeMqNz6wmxhRAPh2
	 QLXYRfsdrXTTzCT6aZYOWVjHVkgAtLfezV8gdeNai3eRzgR0oU9uRclTvWa9bwSn572hX
	 Z2CdOOpKwXnPBlJ9rnFqISUjSP1ujjFdET/B+XpeY4bJn1lwwm/rT7V8+Y5QPeF3Z3gi8
	 2HD56esCZiBXVKgFEZSm2AeTZo4SoSrGAWl1cbVy7AawkdIiwf2t3HxzaZUPh4IGZqtHf
	 k+yCcHDxplLPS7VLtUTON1SB/DW3sGhE1Tp+IgsC4J0nnQG4mSUlGJuWTyNocI+7NPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sIemsWa0TS8U04xwu/5IGneaoIPQyQ3Nsmq2BA/LjQ0=;
	b=vE3zfgTTgHzte8QgDYvh7CWkx1oNegfT1jnCCyJSk+NfKsfaoKFD6FY7VGD6iM/hJ4q/
	 k22ADzZihK3zJO9182tV2GgwtMu508XlYmS9rJ3cVpdf6Q8E6+QoJU7ESw/U/hWnCjRRI
	 oAjjGkPtPb37ujG4i5JsMR0oixXDqILisqV+b8fE1YUOgq/6QZcxGYUeIUl8TGtzDJo9D
	 XMrunQ+4KC+u0sC/JW+eESNstLXqHJceZKjeYMUmvcayqNUxs7XpwKxLB3SwNuS0gazqj
	 kfYh/xOGG9WPTA8bDAhCgMnb7evXLdo7Fe88hEzEA0yMBUKNC2KaYS7n1N0pU1sJIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Kdgv9T;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F58606A31F
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 01:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Kdgv9T
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2397156b3a.1
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509135; x=1799113935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIemsWa0TS8U04xwu/5IGneaoIPQyQ3Nsmq2BA/LjQ0=;
        b=J3Kdgv9Tz/ctnXmWMx0OW4tnGJazMx0j7OfkKx2O38giF7x2VGiP7h6IoSF00eAB+w
         G+6xll24pagMwFTcgSOhLH21zlen3A66XBzYPdBIbZ+Aki2ddobjICsSMm4gQdSkA5/Y
         J/BMNknlEEh7x26K6ZiDsiL2Hb8+E8MdFPy97Gli+plUpY5p6+AXGpCfz3ak47Qg/FY9
         vg8ISTHg5ljEFin5Mux8+co4t4XYg1edqazSBwJdEwFoUDdjbXHAyRHwKLumbuUCpUp3
         x4mLjNm6oFOxvoV0PDDPOkqjhkd+B0/upudkyVC5aWpsEJP3c/XQWHPKmv5LIl8hgnIu
         wlYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509135; x=1799113935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIemsWa0TS8U04xwu/5IGneaoIPQyQ3Nsmq2BA/LjQ0=;
        b=trG3FBb9yaG9E4eMbjzq8Aos4NdgayeM+H7fdawinGq8d2jfdfiA890DR9ChfutuT8
         0E+faYv4kbKqMSDaLYZdBEB/YeftPCInytYDkn8LuRdDFAW4lCx7bs+lAqXYSDH0p3Zu
         GnypUL0g56hhYTvgf9W2A5aif2ec+Fmatr9gibALErVhOilpOkjEAs4RTLBpkmJVxSMN
         rnRyFLzUDI85WsHzI2e3NYFoxkb+ATBw/MS5m0pkFczhb1W03AxKj4seo+Oz5pZPb/Wr
         I+HHYI2JWen9X5mHWJK1s496hRTIB4wQrnuwt7G3zjJb6Dcfbs+BXpxXWiPMdYsiNIHG
         4Gvg==
X-Forwarded-Encrypted: i=1; AL+hErFdDKyh1xQsJ23yc+Ed8SJ3A9G6hUNZPPhx8l80A74V7C5jvBdjoyhhqeZOAJkO4PcjHamPnHMqK5zpCHB2OyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1flTJM7W1kW6UxXSjcGBN02suaXnOggsbrxrfTEpghlfPZN3X
	qdYF1yb04YBtI/0AVh8/DpJfYQ4mgIds+0Nu/tzT2zmUOUAb5hCXr4F+
X-Gm-Gg: AZFdTZcjAKpU1u0bE4Ga0jQOLMLrDYivhPJ32Haq70qFnS6wAYCRMBICI1Hq2CRlvAu
	y6DrDRR26iyE1qkhsN48DqJr6mkbksDOVYwxT3byddaf9WIvQfM+B9lqR7Jfs4WxzScwAVsCSQh
	bAknb8mqiZrG2a9MIpJBy62sfkdSb0JDqNpVREY4VsuEpOqk5EtVG3d3TiXTACf8JSt1VK6rNCs
	LP0K1h7m2kchyIn4UYZzMW2wZjn/zu2GDBmEup7BY/eTszeyNGfvYuCwS8pev4q/nKnB+Oau7Qp
	VJob+kYwSBDFOOVFbq5K5aN/15nXkwMCLdapMQxFAm0+txvJXSWInd41X/ftf8to81CWGf01JHU
	k2E2jJmWr2dR7W/O/90144zb2qsA2COfZkbiE+K8U/Fr2sPhcBUQ5Fc/tpeTx5SvB7X4aJLQFgT
	Wm/SCQciZ9hdjSyMprrb/phh61ZZQbpKjn/feQVmeJgaY1TX/esXUrKV90g0qB78IdugqsMoi59
	Qqg4u1d8CT2VtGw8JuGDpC0ffxOTs+snxFo+UaB/zkcyEd9aoDXOtEY0x4dDLe+X+S2rNTB7pZU
	JTv16zNbkAGlM+WkDNlCEC5h/FelsL0i4yx+vYOrYTcgo2abQ9MilpgsxP0hEc+g
X-Received: by 2002:a17:90b:5344:b0:3bc:97c2:463c with SMTP id 98e67ed59e1d1-3bc97c247e7mr2932446a91.36.1798509134635;
        Mon, 28 Dec 2026 17:52:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm21411802b3a.8.2026.12.28.17.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:52:14 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_dup_netdev: fix double free of shared conntrack extensions
Date: Tue, 29 Dec 2026 10:52:09 +0900
Message-ID: <20261229015209.291-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

nf_dup_netdev_egress() clones the packet together with its conntrack entry.
If tc act_ct attached the entry at ingress, before the nftables ingress
hook, it is usually still unconfirmed. netfilter treats an unconfirmed
entry as owned by a single packet: nf_ct_ext_add() moves ct->ext with
krealloc() and takes no lock.

If the duplicate goes to the loopback device and RPS moves the original to
another CPU, both packets can add an extension to the same entry at the
same time. The old area is then freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
  Free of addr ff110000084f6c00 by task swapper/1/0
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x284/0x16b0
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

Mark the duplicate as untracked, as nf_dup_ipv4() and nf_dup_ipv6() do.

This is the same problem as in commit 3b06e1686f15 ("macvlan: drop the
conntrack entry of source-mode clones to fix a double free") and in
commit 81da8512a8c6 ("macsec: drop the conntrack entry of delivered clones
to fix a double free").

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 502061f81d3e ("netfilter: nf_tables: add packet duplication to the netdev family")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
Pablo asked for the untracked part in an older thread about the route of the
duplicate: https://ratatoskr.run/netfilter-devel/2026/09/17542624
 net/netfilter/nf_dup_netdev.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_dup_netdev.c b/net/netfilter/nf_dup_netdev.c
index 918716629c1..85401ba72a9 100644
--- a/net/netfilter/nf_dup_netdev.c
+++ b/net/netfilter/nf_dup_netdev.c
@@ -12,6 +12,9 @@
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_tables_offload.h>
 #include <net/netfilter/nf_dup_netdev.h>
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+#include <net/netfilter/nf_conntrack.h>
+#endif
 #include <net/netfilter/nf_recursion.h>
 
 static void nf_do_netdev_egress(struct sk_buff *skb, struct net_device *dev,
@@ -64,8 +67,15 @@ void nf_dup_netdev_egress(const struct nft_pktinfo *pkt, int oif)
 		return;
 
 	skb = skb_clone(pkt->skb, GFP_ATOMIC);
-	if (skb)
-		nf_do_netdev_egress(skb, dev, nft_hook(pkt));
+	if (!skb)
+		return;
+
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	/* An unconfirmed conntrack entry must not be shared by two packets. */
+	nf_reset_ct(skb);
+	nf_ct_set(skb, NULL, IP_CT_UNTRACKED);
+#endif
+	nf_do_netdev_egress(skb, dev, nft_hook(pkt));
 }
 EXPORT_SYMBOL_GPL(nf_dup_netdev_egress);
 
-- 
2.43.0

