Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115745;
	b=cPVktna1BD/IFkdikFSNgta76mY6UCsHaE3UEBWJZ6qOj9UJRUvsseggYMHwWU0lg843
	 SINppSUG7RUxcTpFgTPCcP3ICYtnAfP7CKTXDSkVTHLYFsL8k0HRlW4QY3eHPKMisqUyw
	 j/teXYusIC2PSuSExq+sWKe3xGVeG/oaJ9EgqMbRkloo8w6KYhsKKSEgBxMiKyoIa6ypk
	 k3fnkOvN5sFaw8jinETawQwBTtxDRUbFHzEfhXBdtNEjOxPguJQ7mMcyHSa8E/LDvQUbH
	 Ong5uroPr6C4rtMpgtABPUNWN+I+qAF1MoWjHJ8vQRbQdwef2JC2dFqZwVYq7o9pZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sL37OI+fW7/naMTi+7AppvVUyo6nvx9cHdphRMAiohQ=;
	b=BtL31N8EaLvhZig+ce+e2LGMQMElfizSaRbwUwsLB6vXVcpr5Ch9p8QpwRPRXahiW8+V
	 3TZuqO35p4VipR/o4/NTE5BRgjnPNi17zGkZ8aSjSMliRnheKW1u4gljtCZiT2HE1xzEh
	 LP5xuV7q/1WPEXxdXG/OYm4FO9Nq1mThABbDcaKM1UvqykfgjDEKbXGxAAZO29YJFs9JT
	 nYvRiRrllbiLmfjlDIgpYpLWdj1enbWVPI1K2fupAhgBDpMdZNNW9FpPTC352/M4eJy+q
	 BTSGC2vPAuTqoN1t5BT1NuvG7ub3w/2WjXUWBgLJLmZLYTKj97JXeLqD9S3u6nCETng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/9y+p4A";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5C8606A320
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 09:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/9y+p4A
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so6784956b3a.0
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 01:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115744; x=1796720544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sL37OI+fW7/naMTi+7AppvVUyo6nvx9cHdphRMAiohQ=;
        b=k/9y+p4Am2XNh4NnGJVfT7/uFubpBSJDe+IBEf3MPTSYBFzFa+X4MG92TOKOhdU2Yo
         s06AqHxxr8fdWau9mqcCQPOMCbt+6XsDQULIwVqkqV9Iyx1IFF4YJYhf1LMj8OKoQnW4
         Hvg5Zj6DDAVMyWOZEkaMU8h7TYP9dSPrjkqDTIvSbUgvc5tyKX1rsbI2ag/DQrmNAE2Q
         hz066ubKxmC60QPKGlHQvnEXLTczHpjWWl0UqBAv6paoiXUNk7UkNzlckhJ90GYXAL1G
         w8VBmKvtw8KwublcTQQl2KHK6UEfvlBMGqQLLQbMjoot44BsZoZ0vGkuDOu6aEWXXO8q
         cPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115744; x=1796720544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sL37OI+fW7/naMTi+7AppvVUyo6nvx9cHdphRMAiohQ=;
        b=WYkdwuBKcc6KPRywZRlUa9qqHGAwJdhHE2UUoU61aEWGEIDYI4NeWnVaL7wuUxGi4U
         Trijoz4bLORi+q1LvPIWGUZf3mV60oPlP4wMaqIWGukmXzIrnlPkcgOnPXuL6QSMvTrP
         r+5JJJwk1UEfihGfGOet1Q35fayiJ2/pXpAmEQcly2FHqEPBYD6JIEzn9j3FgjjILnth
         6FkKBKkSK4ZwkqdbFjlRxBefL3vF0w85Dx4g5CBr1WOEDQ1XDrPyxH4k+tvpbzAirVm2
         wy1l672YDWaBO3sH6mzhB3j7gwiDUKsuII6RJQDYbRWwkvRxYvewnwa/aiwrIJfRLCKb
         R/XQ==
X-Gm-Message-State: APuU4Z8PYwVl10yWVxrZGUCobQAIHoT8MFo+tw2DXE0vyBjsirQMIxUb
	63Zv6MhRHT/SO6ZU/gcoRLblkQZGFb7wEKHm6BzVASRSKS/Tu4U2Q1Ak
X-Gm-Gg: AZFdTZcuKE1IX48x0B1pnjlW2v37seZmMIbvUr9FhDtSJs/GEm3nFuBWesUwtgxoiJJ
	zpyupNRe+WjpUxR4X6grzDaFoMI0xc9Op/KamnFKKgSqi0oFuo+UKAeQ1KMA0iSj3aNbgrK60dY
	eFVLHFBk458Zas0qogAYo42HP45SktAhwYcxLa2kcUbzpeFufkASj9T/nwDKbX1RMOEHYb6pb2K
	yAHtN7STcfkDxdyT61dFhIk03V7EMnc5IL6GeORUWv/29gYvxcr4RkOBM3UEzzlUR74737b72cG
	sQsUfap+2tya5h8/VgJB60fOj2vf7I91H8xlddoxCufim4q2Jmn1xFmvtFmmlv1qOD7YG4CYfBf
	OJ1gff8VEe6r4g35of8HQfDrycrPZtfFK3MSVCWymeh5tSWO6ZuPQUqzUrVarM+uF1lpduBa0pX
	sRKKOKAeu/TrV4qJwE0JSsu7vIKHp4ifqYeoZbwvYThCR5Z4yDRiJLA5R/fY8FrqMtmGuZpW1XS
	AwCZfZiJAow2t5nsdlZzfAeOdcPGs9jCKlx4/Tzu1auB6PF6QZcjKs3/iwqqK8VCTHeYen8EPeG
	M1JzwUkNNyHwIucGgACzd/mAnPyqjJ4O98zKatMOFCIu4QCC4uQ7
X-Received: by 2002:a05:6a00:414e:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8c8796a7bb0mr34098830b3a.6.1796115743551;
        Tue, 01 Dec 2026 01:02:23 -0800 (PST)
Received: from [127.0.0.1] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19556360b3a.17.2026.12.01.01.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:02:23 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org
Subject: [PATCH net] netfilter: conntrack: serialize helper extension allocation
Date: Tue,  1 Dec 2026 16:58:14 +0800
Message-ID: <20261201085814.82573-1-alex000young@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Two CPUs can add the helper extension to the same unconfirmed conntrack
when shared skbs are evaluated concurrently.  nf_ct_ext_add() then calls
krealloc() on the same ct->ext from both CPUs.  If the first call moves
the extension allocation, the second call can double-free the old one.

Serialize nf_ct_helper_ext_add() with the conntrack lock.  The lock also
covers publishing IPS_HELPER_BIT and initializing the expectation list,
so a concurrent caller observes a fully initialized helper extension.

Fixes: 1a64edf54f55 ("netfilter: nft_ct: add helper set support")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---

Vulnerability report

Affected versions: Linux 7.4.0-rc5 at
  fe6ff8d5d675c01793b9f051d16055dd4aa75244; the helper-set path dates to
  v4.12.
Trigger conditions: CONFIG_NFT_CT and CAP_NET_ADMIN in the target
  network namespace. Two skbs must share the same unconfirmed conntrack
  and execute nft_ct_helper_obj_eval() concurrently on different CPUs.
  Existing accounting, timestamp, event-cache, or label extensions make
  the helper extension enlarge and relocate ct->ext.
Reproducer status: A QEMU KASAN harness forced two CPUs to enter
  nf_ct_helper_ext_add() on the same unconfirmed conntrack with a
  104-byte extension allocation. The unpatched kernel produced a double-
  free in krealloc_node_align_noprof. With the fix, 1000 synchronized
  two-CPU iterations completed without KASAN. The exact shared-skbs
  network path has not yet been shown without the test harness.
Reproducer material is intentionally withheld from this public message.

AI assistance: DeepSeek identified the issue and drafted the patch.
The submitter reviewed the code and certified the Developer Certificate
of Origin.

 net/netfilter/nf_conntrack_helper.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nf_conntrack_helper.c b/net/netfilter/nf_conntrack_helper.c
index c30ae3f203be..4d2dd88e74f3 100644
--- a/net/netfilter/nf_conntrack_helper.c
+++ b/net/netfilter/nf_conntrack_helper.c
@@ -184,11 +184,13 @@ nf_ct_helper_ext_add(struct nf_conn *ct, gfp_t gfp)
 {
 	struct nf_conn_help *help;
 
+	spin_lock_bh(&ct->lock);
 	help = nf_ct_ext_add(ct, NF_CT_EXT_HELPER, gfp);
 	if (help) {
 		__set_bit(IPS_HELPER_BIT, &ct->status);
 		INIT_HLIST_HEAD(&help->expectations);
 	}
+	spin_unlock_bh(&ct->lock);
 	return help;
 }
 EXPORT_SYMBOL_GPL(nf_ct_helper_ext_add);
-- 
2.56.0

