Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762889;
	b=vcLLLakxmIDpBCvj9lkpZY+L6tlyQkG0zkFqsXh5ygsghAGmkECY/Ui6GTrDGOWkKsDG
	 HtOwxN1XdAFQ11B+eQORWzD7N3N3BiQZUtxv5vglMd5RMY66fkb1AtZUfHrYUJgdrjKc9
	 4QolpTSH6zb3j1rhcBEU9LZ4LY/LeadxZnkZMD/xLE/UazkQabermrv1Ksj4YSMebji4n
	 vn7C/WCOiCdIUJs/DXk5l6JzU5DoAYIu9J2PV78YG9OUX8v6wIhD2RsZ8rGcnu+W4D4WH
	 /VpA2ML9VdJPGi3roHOatRboLnw48u2Cp3XQvviBnIndUOp7f52b8RPYUqE0pw5qK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762889;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=4gvu7U+Iq4LZkqZFqRHZSbVJt7IF4VW5y4gNHOBhx3c=;
	b=bIgjLnqNRSbdtdQIZb1gaS+bsc42NApR41sCRVU8fxLQrqcQ9sOwDPwbcQVRRtUFFQ5C
	 WV4xDqG1pxctMPhmCW9Kg4o0w5C/z7syb/syc0x6lWaYp1d1wLCVRJyVkgw+UKwGBEuTj
	 16GauhlWqn4o3PG7whVLmMhA+4lx2cDouTpUc4d6yRfssNzeZIAfL72dUzTMMpAuM3NCw
	 r2MT3TU/gFMPO1qQ8KvpU4TDWp4K76vPARVfKbcFup+EzyTsH9R8j7dpe73kpkvTbw/QD
	 d5fmTJEIdmtqSiCwpjXYdqTcYcT94OsiwSmobcH8BDDZ8AhHKKw6Wn/ZxIasWQOmYaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=XlvE19FQ;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328CE606A335;
	Tue,  8 Dec 2026 20:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=XlvE19FQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796762887;
	bh=4gvu7U+Iq4LZkqZFqRHZSbVJt7IF4VW5y4gNHOBhx3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XlvE19FQB/fGWSlBjuk1J30X9hLeUpE0Xg0EuMq5+acM4+Ccl1iBEH8veGhi1MZgX
	 TRLxvZ2SZ75IAKJrahIoY1cLo5wsrO81bFH1yY2cTolvH2VkomhzQ+dgdaLuHauXXz
	 CoWVX/WvEJSdLdGXcyPFWi9XuMB98g8EUTOTyjK5RGFyL59+XU7fVCmtiABuuwOAHd
	 z76M3GBPPEqhzPoS2iILf2bEZx2a2xVM2A7uS9jcNq25j4xYpFKKVGG3qTUdQF5yLj
	 c68IKBSg9IVRxshiiufXPA2SkwE4dcGXQuLkMiS42MdpDuXGo/mGQaj7xI0a9LfaEu
	 tqtu2LGNZapCA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id D8FFD6018A;
	Tue,  8 Dec 2026 21:48:06 +0100 (CET)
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
Subject: [PATCH net 2/3] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
Date: Tue,  8 Dec 2026 21:47:58 +0100
Message-ID: <20261208204759.2493808-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208204759.2493808-1-pablo@netfilter.org>
References: <20261208204759.2493808-1-pablo@netfilter.org>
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

find_prev_fhdr() is modeled after ipv6_skip_exthdr(), implement limit
checks here too. This patch is an extension of commit 3744b0964d52
("ipv6: Implement limits on extension header parsing") that says:

"The loops have no iteration counter, relying solely on the packet length
to bound them. For a crafted packet with 8-byte extension headers
filling a 64KB jumbogram, this means a worst case of up to ~8k
iterations with a skb_header_pointer call each."

This bug has been found by code inspection.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a12a82..b129cb4b385f 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -405,6 +405,7 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 	int start = netoff + sizeof(struct ipv6hdr);
 	int len = skb->len - start;
 	u8 prevhdr = NEXTHDR_IPV6;
+	int exthdr_cnt = 0;
 
 	while (nexthdr != NEXTHDR_FRAGMENT) {
 		struct ipv6_opt_hdr hdr;
@@ -417,6 +418,9 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 			pr_debug("next header is none\n");
 			return -1;
 		}
+		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			return -1;
+
 		if (len < (int)sizeof(struct ipv6_opt_hdr)) {
 			pr_debug("too short\n");
 			return -1;
-- 
2.47.3

