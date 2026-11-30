Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007375;
	b=KQ+EVDT634o8P2NgHYXmbu8jiuxg0DkzYbDXSTPpu9OM9ds3YNhumj+Pnws73NeT+2SN
	 RoRIzd/IX7sgYOW/3Xgo++Zu2ZQr06kzNvs6DZX+A+a6Jc1i/y4HeXpfABEjyqEfH+LCU
	 GLozFMuYqbuJwuDAxWcWIH8WcWzQfJz2npCXJVI5p6kOl+YNYLfAxhE+Q2bn8KDIYm7J4
	 etjjqOAhjjEfHj7wHuB77QuxUyH2jXRigpavvoZnwwFei2OB0Igjj6nHJNJipWd+lPcXj
	 1+sCMEhFtpmSV3/a+6lWcnwjIvddHmSoPGgraH3yUuYHI1+a/YTeReEz/Q8ZvHOFiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007375;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Fym/No24JiFgH8QbSs+98eU+NJfbNau7TRdHkftkvzA=;
	b=we/FUetZkibQiInXDku+auKO2fkf34MMK69ilvSzc6A+Ky5mhPuQS9NCHBFBFQtoj/gO
	 yzIoqix5hnP+7km36hp7v3vRWTNCTl5Hckyoyte/NR2r0JssUPtYiFI0b6oN9F41ndLEI
	 elvtJEZ17X0/Knao/HuHjsqY2WsT+88BI8Vswi12935inSS/rPF07SgN0/ewZ4f+E3MLZ
	 8JWCBVGMsNFTmKZim/FWcWzWiGSVpkdn1tUSWHWBeI9Clt2SDr85qGWzyv+0/e+m+ifF6
	 CnenqF676iOwKe0Fatuafk46M1cGdtUTfjDLRojIld8fL8jsxUO9ObUrCOzLQn5pm5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A26B606A31C;
	Mon, 30 Nov 2026 02:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A26B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz13t1796007362tdade6d67
X-QQ-Originating-IP: SnQFhlXZiEN4mSNuPdHXjepfzdmTN4nhmHnXUHPFAqQ=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 10:55:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5396362912099497669
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	David S. Miller <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] netfilter: nft_set_rbtree: clear stale rbe_end on unexpired
 start element
Date: Mon, 30 Nov 2026 11:55:58 +0900
Message-ID: <54EEAAE000DA2911+1796007358.199103-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: M8nXb4FaEokkAoKM++eZUUoJDziUIX8rFo2oGY2gVJK0l0OFnFBZ+pUB
	TAJIq5eEU4z03fNWyE2qM4h3tu6X5CfTMki6W/V9XrFTq1gmPYwEYsIf0Ex9S7iZRWcpmqY
	F4JyVjekQ313RdMUCcGOcSkTqmF6llDoPivLkUPuQ7x6xfa7Mr0dF5Co7swUReP0JNK7pgI
	GjLyE+zuUkf8eMPSZjz5/ICb6vTmSCwBWvv6evuNPYA3TJ96RI91ZMjXYFwinS7bzi2jR6L
	BlWM31szWdK0ho8AtgkVXA8s+VRPmu4exoD9ncB09cleu9Mzyu2gPJ9eCBFdAiD4mzA/Irx
	JU1vnENkq1CJ6oZLS2dlHGE9Q3R4aKY09XBqVTyqKVrFulTee9LqEReN19eP64FzkbzOl0U
	dWYG3GK1wECHIiimpxedgLvyMosMTy/1cLvYQZbBRXk/gVGaU9i2Nlm0eVkwLRZ+SWIZPBQ
	WE2GY9RSR8VTGF4VTtesCN/2BjJG9Yz5CxyvYylWRRceBAuVnNisoiUWJNqOEpXd7jW/k/M
	ZGy4VQoJRWfC3evXzhdBEzo/1KMH7Q7PcmMZo7Ib2jbzjjV7B61dNTNv015iXBaMObtTean
	BeT6EIRuLi1Rqv64OuOgO0DikDKD/LJDNnEjVavUnwOBQypfyUuqvQ9Hmswu7ymUJXzwEHz
	KpR/Z+zO9h5xKxBXr7xCFK7iQsar5JmpUm/s+J2jXrtRFx0cCFuCneli9ob1DFn7AJETZiV
	YaFWAHD3YdZoZ0LQFWfM0hGQxwA+WbHvIYG6yVU9iDHAoWo0DcNIRwKuS4dCsiwUDcqygvS
	25mwtJmLjJqIgpf/Dp0zOx4KIwf/TgH9BEkPH0O6wGPFFKpfKEIbGSWRiZeykWlPtANYI+D
	m+9gFi7ekOlrgqWx9fQMp+NuGBWGuZErhQYpyjFU9sppDuE5zuwCUuJzjVhWcddOrV9Trle
	xzOcfflqYOxaN12PzqdYXKnPtVmO4eaCj5IIWsG9/17dsOcfByGb4cClxV5V5GTW9QHqQrB
	+9eyv6BeTFvrHTwIrxpD+8bNeD6OY=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

nft_rbtree_gc_scan() iterates the rbtree from highest to lowest key and
records each active NFT_SET_ELEM_INTERVAL_END node in rbe_end so it can
be removed alongside its matching start element.

When the start element is not expired, the loop skips it without
clearing rbe_end. If a subsequent lower-valued expired start element is
not preceded by its own active end node (for instance, after its end
marker was separately removed via NFT_MSG_DELSETELEM), gc_scan()
deactivates and erases the stale rbe_end belonging to the live interval.

Reset rbe_end to NULL when skipping an unexpired start element.

Fixes: 8d8540c4f5e0 ("netfilter: nft_set_rbtree: add timeout support")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/netfilter/nft_set_rbtree.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
index 9d68589..2f7887e 100644
--- a/net/netfilter/nft_set_rbtree.c
+++ b/net/netfilter/nft_set_rbtree.c
@@ -911,8 +911,10 @@ static void nft_rbtree_gc_scan(struct nft_set *set)
 			rbe_end = rbe;
 			continue;
 		}
-		if (!__nft_set_elem_expired(&rbe->ext, tstamp))
+		if (!__nft_set_elem_expired(&rbe->ext, tstamp)) {
+			rbe_end = NULL;
 			continue;
+		}
 
 		/* end element needs to be removed first, it has
 		 * no timeout extension.
-- 
2.43.0

