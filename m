Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458183;
	b=n+Wta/+KvOr9B0rPgHK/h9iqF+0I1onJPzzWHm1hja+nQcIRgAo0f5l9d+k8C0aK+NiS
	 RmGhrXmoxe4HbBMfKaRsQqHK5brlyRiI0vFa+pQXOObkXBcLKZj4rucn5Dyq4HIzA+0i+
	 xDTI7Mj+sQCCm70xH+AVNMyC20NURBleKOjDB0oc3LBasUc7zzCygzfqDzyNpje/OVb6c
	 LuIQhkP2HZbHXgpUMR2ZaOFJEO795+j9eJIarbORT7CwntvOE8CuZnzvvfY5fSm1nrrSA
	 9NRMIwTjcIp5P/QVNzWYvtLGKyn0oozs3o359iM9sCOror6C8qKhT6radABaGFzpbCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458183;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=7Cmx/mWxpTe2Eqq3gEkjtF49kLgtDhhmnMRuwz9oOXE=;
	b=VWZS7wKmxfmkvEC4dVGuwKKOe3Q12fnwZS0kz2Jop6VqpTrlQDv+ty7/4+EftZI0iuod
	 6P028NycvtOdCa4etSLRoCPnRtQyA7Ugst4bQtE72RLPjL8eCdg+kOccVyLn7BJR4y+pK
	 eU807/iCmMH5h2GA8UZC1NWU4tIi/wH6kEPeLmxG8NjBor9JJ8ozwXOtvcx8dDGTzJrES
	 toWY8lvEuM5iarPnz7TW3KfXK+x/AEl8PFMozkQIRSaRVpPosmBXbkHHh7txCtOpnBJ1y
	 V9zWQQBepGmC/sMZun7jgrjBUA5HLyToOjlz1TRZbHLnq7s6qfa3bKA56FQ6FW88VPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=BwcGgkCG;
	arc=none smtp.remote-ip=57.103.90.213
Received: from outbound.ci.icloud.com (ci-2006i-snip4-2.eps.apple.com [57.103.90.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F45D606A685
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 11:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F45D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=BwcGgkCG
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id 5F9DE18001D3;
	Mon, 28 Dec 2026 11:43:00 +0000 (UTC)
X-ICL-RepId: 01a2bc76-0306-7a59-bbb7-2307222a9749
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798458182; x=1829994182; bh=7Cmx/mWxpTe2Eqq3gEkjtF49kLgtDhhmnMRuwz9oOXE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=BwcGgkCGPM3+uuDjWGUrISKvHkPCqHj40ALRcl7BqBtzXqTXxmHAVqoaG2KgYTXv2KVxk9OXXGWrT0P/q9EhfNw16pzG6cEO8STu59smWqC912gq4TCefpgJXtVkzjsxa+SXf/+Hxu517MVmEY8Zmc3F/87/ojM+WmEAlg8jnOz0mt56VE7EXOT1htW9Bl1m24mTOlsUlSN5uHPioVRy2Gorwj3+AvPg2fkwmv/pcFQe193eaKbQIORTrtDUyVf3E2nKvmuRy/LXv/JP2J5uGvF9nN2oMx6HfrxR78R3jBvr1IKf/U/iDDsFJylpnpcbVrZQ8XphfmNJo9CHRQpP8A==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id A81ED18000AD;
	Mon, 28 Dec 2026 11:42:56 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-hardening@vger.kernel.org,
	fmancera@suse.de,
	jamessawyer@outlook.com,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH nf-next v2 2/4] netfilter: nf_conncount: check last_gc before taking list_lock
Date: Mon, 28 Dec 2026 14:42:29 +0300
Message-ID: <20261228114231.35807-3-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261228114231.35807-1-deliran@verdict.gg>
References: <20261228114231.35807-1-deliran@verdict.gg>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX+smF6gcLglkF
 csZ2A6pgh5x0gfXohT6poIln5+PesOCjPkUCODIcCyCZnXYJZ+EqokqgcGyfQVQ2UceIJBEsnau
 3PoJvUrSqmg7jyG4X6AkvQsIOGRtmdQ=
X-Proofpoint-GUID: FzU0r6Mb3s29wbwNfg7Qlg7UukAbueuw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfXy1kbZpnORnlw
 QZAxOnOJ0BydWBTkI2TEPw8QFozlWFrmVYO4Bk3SebLTMjIxF8aY8uaHiyuE2wl22S2D9A8p1ku
 e1brVVy9zXf/v18ouRJealEFpPUl8FEXuNj41uoPRoviCjZk4PgvbnZ6q4CM2HOm2BLWTlBdmo+
 zuFPdISsKjZmk7y4DVGopYKLFkdyr9Lx2ohRXpmIfs5pl5vYD7ExoyRtWtSr42mv2IU5yOrrTdk
 zirk9E91XEcDc0ebnIl2TrFPaCsFshil8m3plcIl8wP/PZdHb0kaR3yQZZsOkmKjnC0vyeJsECI
 GLF2o5rBsrkCSFCV2A88UnP5/je5qO0DnI28ljL1cySRfndnRyWQ1rcZGX44cg=
X-Proofpoint-ORIG-GUID: FzU0r6Mb3s29wbwNfg7Qlg7UukAbueuw
X-Authority-Info-Out: v=2.4 cv=BLsmP1QG c=1 sm=1 tr=0 ts=6b324b45
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=RwuFXZ2R_MmAvR3-S1nW:22 a=zwKVlooL4n4o8D_LtwUA:9
X-JNJ: AAAAAAABoTUQHO7vq0gDi+62rfOyHE9YUF9ffh5jv1f6oiep5DRpp2zIwy55mmeZYpJEBc
 Va90aqTK5U2vYS5fDNXqYo3x9BYKnp0t85seeUoiXAfiH3OSjhz6SFKJebSIIXTR6vZYUA
 9cGeyxuQBQWf4XJJ2v4hsE22zRbDoQsfMx7DXXsECIShLiQ4GjP8pJdWudiT9XGuVVsKgZ
 GV2FJOPauHwBHOE5kOlcN6EFbJC9kySdLqTFIa33IJGecTHNWMz3+jhURW09oqdCZJB3a4
 ed2iW/bTw25KiNh+TfwZIZIarVQBUjneNJvnd89bN3/MNfT8BwdODWazE8kBtHC7vSZzfS
 3lYJVUurDxzEYEszO9SmTwwah2T5atj6vgH9ga0ZU0ircp8dW8XkVz/4TR52BH8W8XbZ/F
 ThqlGFEnbF6QQ5mIejpQ2YstTZHMnNit4ecqB7o+3oVFm8maf6pYBcdeBt65DJ28Dzfmwg
 rJpLM/ZS0BVaq+FRjaOWcNZrPsO/zfLU9YwE4ETMv/aoqu144ytB20k6hykkuVz0ZsT6Sb
 osLJp9gs7NA8WIY1K1i6NJxFLW/ivVy63pVzv7Ry62stfKKLJToQ1rUb6u4571wX39axxM
 6I+rwm6rOb+1wR0xOKLEvTDnlW+7a4e7RSk4sVGDsl5kmKjctoX/gyHY/fcyF4X7DQLUfB
 Xg11XukvG8Pn5UbmvCQt36s/jlB6MYRargNqunK6ZglTPVSAlFSyZPNT62TCb84GCql8mg
 012oKzNxIbzeuFTBaQ271/1AXR6p7Sfe+HNBsHdh6fmNlY2iCVe2yk76yzPmkP/vfjMqdS
 Crvn6CG5JmrYHxhXR/3IuEMnb9/v5CYGvWt8zLZCc+7jUyRaqDmSXUJM+ckwGpg2YbdlX7
 +c8oMQIkweVJhpyckj6IfODMDRaRyZEkXWnd9SsjltCk4AiFvB8ON8YLcu7ymuwyRLIFXK
 khmLWmsf/N40I7alhQxXKDJH2KaCmN+xNV570vmtzVw=

When several CPUs query the same count, each tries to take list_lock
even if another CPU has already run GC in this jiffy. The trylock
itself causes contention on the count-only path.

Check last_gc before the trylock and keep the check under the lock
for CPUs that race to start a pass. Pair the lockless READ_ONCE()
with WRITE_ONCE() at both sites that update last_gc on a live list.

Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 net/netfilter/nf_conncount.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_conncount.c b/net/netfilter/nf_conncount.c
index 240885c3810d..b8c232c3c9bd 100644
--- a/net/netfilter/nf_conncount.c
+++ b/net/netfilter/nf_conncount.c
@@ -275,7 +275,7 @@ static int __nf_conncount_add(struct net *net,
 	}
 	if (!dedup)
 		list->gc_next = &conn->node;
-	list->last_gc = (u32)jiffies;
+	WRITE_ONCE(list->last_gc, (u32)jiffies);
 	list->last_gc_count = list->count;
 
 add_new_node:
@@ -378,7 +378,7 @@ static bool __nf_conncount_gc_list(struct net *net,
 
 	if (!list->count)
 		ret = true;
-	list->last_gc = (u32)jiffies;
+	WRITE_ONCE(list->last_gc, (u32)jiffies);
 	list->last_gc_count = list->count;
 
 	return ret;
@@ -389,6 +389,12 @@ bool nf_conncount_gc_list(struct net *net,
 {
 	bool ret;
 
+	/* Avoid contending on list_lock when GC has already run.
+	 * Recheck last_gc under the lock in case another CPU races us.
+	 */
+	if (READ_ONCE(list->last_gc) == (u32)jiffies)
+		return false;
+
 	/* don't bother if other cpu is already doing GC */
 	if (!spin_trylock_bh(&list->list_lock))
 		return false;
-- 
2.56.0

