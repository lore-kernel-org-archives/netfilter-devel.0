Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855046;
	b=tRycIAqZgW4acmI8H68PhHkngu36lMDEivDpTt361q4bezFbQYuatAXfAH1IG9KFg5Po
	 jir9cItBN6/K9R4FXSa8wDItyng05rclRsMJ1QZfYOOaUswbPvIU9vAH6WNUiBAcd5/py
	 GMheZ8xyxl65h57vFhsQj+8XI/nUpjtryly7YORoGvENmcN+/Vmwxd8oJlTSW/fuF/db+
	 woooPX97XLs48kgo/Ga0ZQ989V+2WxYReuytTUFykxeyawbKQqt4a1OYUosaX3JCoTGeg
	 USCxN2uW4ireHg3DwrgyRKX4ssYI5OnL3kC6AfEE7xL4pHRcdufGAM2bii42DK4r9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855046;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VP7YiSvCuu78lbXjrre9Ofrwb1bWPnLLHtLU79prirY=;
	b=tTE/j57JtV1ncD6ugza+zJzp92/Es2zjnTXCXxVNDH+ln22cXO60ZZU3TlbE6X0oOfDh
	 qAqL2BuV6vqdLeSP+BbI+n+nNcho3eAk/R0oFTiBLxfxQCurlSx59NnBF4s1w1qmqiOSE
	 ztdCO8t2NO6bo88jPyE/8byZ5ufKtnaGX7sI+7KS0YXMsEDml460CwzIwZAFnkpPK7xDR
	 GAvQBMiZqAVaiXrA0CO5n9oc+IqQSN0pa/rCCyfx2/ncNuEFCp/qWabYWhvrtyaJFrqjh
	 0fm0zNf3oPlbrHuwELJLiIWAb9tymeOsU2e5C44lBhO4L3G2s989kWzOfC9B2no+DDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jYwasvH7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870AE606A685;
	Sat,  2 Jan 2027 01:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870AE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jYwasvH7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=VP
	7YiSvCuu78lbXjrre9Ofrwb1bWPnLLHtLU79prirY=; b=jYwasvH7cGsppf/cmb
	HZLmV1/ZbPMLUN42XCADuv5aw6uur8/4bFlOwO1desRuvvbE41SvHSaz6i+Zgsx9
	DwTXzJvZbfuRG2rwyDgpBmERfxjCi2c4nzk61n7J8A8IqoGLI9mHBwQ1aNNOwZuY
	Xrxu4Ilj/pQMuoPsaTmbzNb44=
Received: from kylin-pc.tail4fe88c.ts.net (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXcJ9SWThru_AEPQ--.36819S3;
	Sat, 02 Jan 2027 09:56:36 +0800 (CST)
From: luoqing <l1138897701@163.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 2/5] netfilter: nft_socket: prefer hook socket on LOCAL_OUT
Date: Sat,  2 Jan 2027 09:56:31 +0800
Message-Id: <20270102015634.119841-2-l1138897701@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270102015634.119841-1-l1138897701@163.com>
References: <20270102015634.119841-1-l1138897701@163.com>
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
X-CM-TRANSID:QCgvCgBXcJ9SWThru_AEPQ--.36819S3
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFWDtrWrCr4UXr1kAF4kXrb_yoWfJrX_Cr
	92kw4rKr4fArZ0kFZxursrJryDXr92gFySvry2q3y7Ca48Gr1FkrZ7urn8A347u3yDCFy7
	A39YgFn7t347ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0hiSPUUUUU==
X-CM-SenderInfo: jorrjmiyzxliqr6rljoofrz/xtbC3hRUmGs4WVRqbwAA3d

From: Qing Luo <luoqing@kylinos.cn>

Prefer nft_sk(pkt) over skb->sk when available so LOCAL_OUT uses the
actual sending socket and avoids a redundant lookup.
---
 net/netfilter/nft_socket.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_socket.c b/net/netfilter/nft_socket.c
index 6435f64e8948..be1c09fd4c07 100644
--- a/net/netfilter/nft_socket.c
+++ b/net/netfilter/nft_socket.c
@@ -115,10 +115,13 @@ static void nft_socket_eval(const struct nft_expr *expr,
 {
 	const struct nft_socket *priv = nft_expr_priv(expr);
 	struct sk_buff *skb = pkt->skb;
-	struct sock *sk = skb->sk;
+	struct sock *sk = nft_sk(pkt);
 	bool refcounted = false;
 	u32 *dest = &regs->data[priv->dreg];
 
+	if (!sk)
+		sk = skb->sk;
+
 	if (sk && !net_eq(nft_net(pkt), sock_net(sk)))
 		sk = NULL;
 
-- 
2.25.1

