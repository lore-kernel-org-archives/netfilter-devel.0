Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636993;
	b=QupleCq5wiEDW4IncLM4wJxNwYpZPFCcRMbTkEkUyyvk3jGC8wEQ9Rz6t9JplA6NNgpN
	 6rchWDPoeJxBmkBsqaF9pFxXhRhSS9W+CoY1RF5+B6alLXqlHuXIyDFl2M1YbPqKMkMa4
	 J+AWXeJB/vYaAFnUB0oUcY00yye3/boNBYgS8LTd+Pk5aN3nWTcD5R/NuuaoyC8sWjKyX
	 kC9wN6iKFqCLaGc9kSVYOumITxafENnTfM8pCE3uzducqEUET+9pG2fxB9NBAmhAkWIgZ
	 sHVFOOa6uTk/qqa2cUtZsH8myxcqcsSqsRYn1rC/jgp17hJqrq3+AIDBZl8trLXaPaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636993;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PRzsvYs2SeuMOeED5AD62txZR3G14uI85wpYS0gP+nE=;
	b=rgBQL+5JQqrzuNdGYvMdliya0XL8mcJSNvu2bIvmXJWRzYrPhUJ4CQ2df4ZKVrTVVU6p
	 dR52h8nWp64Knjc0SYWXEmz1ySSQwhx9jBQDez6fVrQ7M4X+/ZFKhiU8okOwtXBjcWRnc
	 4xKj/y2jmzOISsU+jxUNwUZHJ3dv4b75SYbnGXVwWiGJG2VUHt+KAaGzUHHA0+f5zrpTs
	 +Aige1kIgb5AlCyZWvH2NOlGzSscqBSEulrHeg+U0CSEFHYJjNFEF7Cvap6vSJ9vmwkHH
	 70mkizD2Yn8th2ZPnw3hgvE2MI1IHInEpDl6CVlHLHjw+2o8pQGj0Tl407oEl5eHw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6699F606A682
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6699F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9483C603C7; Wed, 30 Dec 2026 14:23:11 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 01/10] src: set_elem: unlink elements from list before freeing
Date: Wed, 30 Dec 2026 14:22:48 +0100
Message-ID: <20261230132257.26319-2-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230132257.26319-1-fw@strlen.de>
References: <20261230132257.26319-1-fw@strlen.de>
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

LLM finding:
 nftnl_set_elem_free frees each nftnl_expr from ->expr_list without calling
 list_del.

The entire struct is free'd immediatly after, so the dangling pointers
do not matter here, but lets just 'fix' this to reduce LLM finding
noise.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/set_elem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/src/set_elem.c b/src/set_elem.c
index fd8d03b910b5..268aa0259a9a 100644
--- a/src/set_elem.c
+++ b/src/set_elem.c
@@ -45,8 +45,10 @@ void nftnl_set_elem_free(struct nftnl_set_elem *s)
 	if (s->flags & (1 << NFTNL_SET_ELEM_CHAIN))
 		xfree(s->data.chain);
 
-	list_for_each_entry_safe(e, tmp, &s->expr_list, head)
+	list_for_each_entry_safe(e, tmp, &s->expr_list, head) {
+		list_del(&e->head);
 		nftnl_expr_free(e);
+	}
 
 	if (s->flags & (1 << NFTNL_SET_ELEM_USERDATA))
 		nftnl_mem_blob_free(&s->user);
-- 
2.56.1

