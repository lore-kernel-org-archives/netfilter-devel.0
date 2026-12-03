Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291616;
	b=bW7ALiNsIEudJR4x/ei5H9hSdratWsOzW1BxS9JTtQgvqP7ifskTq9cfq1GVmJrJDSCd
	 mgzkE9jQleAIg1hveJKDgIFnNGO3/nQwGYb8Rw3izgRVNNTiSGU+AVJL/BfenGia3mh4A
	 cTTQhI8hhlmGc0SmYxkl9TUOKJtTdXBgM7pjwMQSY83tjWO5TKhqWUGY/fxnLHn8wSvAN
	 L43dHfxy8hAA0JIPwApyrNr102d82cmW4PUudoofeFDDoi0z7rEQVnO60DoDIdzo7hyYS
	 TjNl1g/fDvXHolnJFBHzofIwWR2fCQK2p5f7qAxxQ5dOQMNITKaUFC5ks+kjm9EjHlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291616;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GRhp3F3lQy6xLv7oKlkU2sq/utrUChRJr+WmtV3bO5g=;
	b=sP8qSggV5nE0QAH3Me3riVuulusGRy6vWs5LUEX/tLruEcQF4mnLzx9YBIx3ZiNjDWf3
	 eZJDx2TJrWUPACZGPinJHJjo7GXlDjklMLdcia57Ss6oYlhn21Kmwlyah5XeRx67hZvGD
	 tAvaXuWMq555XTQmKlIDdkSGlvBN6OIJm8QFlXNbLLqM8S0SYJYoTkp8iK/+KPGBl9uYW
	 bWw2kZVL1AqOJtB6o+GnWeCfBVtyLOMXGGfwQun354Fbfgni4//Icy8ox3UgPyh01G3AX
	 tcR8Rjw3xApICPhQ/p039edmGga6BHhfU/LBuPErB6SH1VHVeP+8RIn88Mc825NDu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wOdKFad0;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23CAD606A33B;
	Thu,  3 Dec 2026 09:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CAD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wOdKFad0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=wOdKFad04V1imDjr0+1PaAfjI23XEkPD0hJ8lUxNa7C9ceNow8E96MEsJWtCN8YQdEXH20jW/3d5N
	 xeNyA2liVxU0FMl+hm5/GCYSOt8TsdJlJDEk1SHQ+NVj1EIQJqlLctaEl53Zzsn4tumnkILubse1OT
	 O03dPa3FEEiDg93c=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b113c18136-9b9ce;
	Thu, 03 Dec 2026 17:53:29 +0800 (CST)
X-RM-TRANSID:2ee76b113c18136-9b9ce
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b113c0eb44-eefd5;
	Thu, 03 Dec 2026 17:53:28 +0800 (CST)
X-RM-TRANSID:2ee26b113c0eb44-eefd5
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH] netfilter: flowtable: update skb csum after pppoe header push
Date: Thu,  3 Dec 2026 17:49:01 +0800
Message-ID: <20261203094901.164422-1-lvjunyu@cmss.chinamobile.com>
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

nf_flow_pppoe_push() pushes a new PPPoE session header in front of
the packet data but does not fold it into skb->csum.

For CHECKSUM_COMPLETE skbs the checksum covers everything from
skb->data onwards, so after __skb_push(PPPOE_SES_HLEN) the 8 bytes
of the new header are not accounted for in skb->csum.  Any later
consumer doing incremental checksum updates on top of skb->csum
then starts from a stale initial value and can drop valid packets.

This is inconsistent with the sibling paths, which all keep the
checksum in sync: the vlan push path uses skb_postpush_rcsum() and
the vlan/pppoe pop paths use skb_pull_rcsum().

Mirror the vlan push path and use skb_postpush_rcsum() so the
pushed header is accounted for in CHECKSUM_COMPLETE skbs.  Call it
after the header fields are written, since it folds in the bytes
as they are at call time.

Fixes: 18d27bed0880 ("netfilter: flowtable: inline pppoe encapsulation in xmit path")
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nf_flow_table_ip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..a0b541b811b4 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -585,6 +585,8 @@ static int nf_flow_pppoe_push(struct sk_buff *skb, u16 id,
 	ph->proto	= proto;
 	skb->protocol	= htons(ETH_P_PPP_SES);
 
+	skb_postpush_rcsum(skb, skb->data, PPPOE_SES_HLEN);
+
 	return 0;
 }
 
-- 
2.43.0



