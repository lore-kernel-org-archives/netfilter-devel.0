Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687334;
	b=T61Ymrt1A5QgIwI+alpxhdHVprzTN7kwbz6fFyFRN7YYe/IMKhzWJ7bS5CWiQGrIciqe
	 aDABqqspevjwvsaWWq3wij7EcHV6Hpu8tQQ9BRhJ2qGCVD7DfcHYICJZDroH95qwsm3ED
	 1vc5QWBirZCb+GCYpoZh2zJGyakyEq9gdDi96REmf10bhGDANOze5/4DLBiwpxdbZp6Az
	 Ehlw6j5npzl++hfDZMGxsDkuzJHXdud2q/SycdToifs4++QQnYngAWxE+lKgpTNss+Lxc
	 30/Ik0g5BUBOsjh9MnK3pJF8oiEGWHHuXaC9c7etmR6WRb2NLoouUQ2LTvT3dKjl8WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ortIllCToWQ3xXo9EtF0yqg7RsARlY32E2nAvHw80N4=;
	b=qtQdYEB+MI3fo5DipHYW1ljdF5j0Badv28dIQbCBd+Ai0nc2Zy1WvGtj/b+FjeALv+ny
	 tOpGQnSiP1HQPr3sOEW/HZfE2xYneEjm78nln3pSN2yGcz2AJYycZ16ut4gGG/AZQOqOJ
	 l9pYIhhPuVmgvH1fmO98HHtR38laCyLaL446oqDRW4xOsPYvgnAhe23mPn+qfvyRUEqxm
	 5ra7UsqOgcmiLudEMUtARv3mekaWQQFdvB52DnYmkcgwJ5ltDneIzb1scUKXI1fUjkicL
	 2Wh4VhBK/i/EEiSp/mO0gXFeLafMgdu8h9xty6xBIKG840nJcvvW9uHmc4X0H6NAYlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efrpcR2D;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53B7606A32F
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efrpcR2D
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c599178442fso152604066b.2
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687332; x=1798292132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ortIllCToWQ3xXo9EtF0yqg7RsARlY32E2nAvHw80N4=;
        b=efrpcR2DWFqYMkXL2BJx0lbZCmKkLAz9GWMJLnF+HGp1tdIYwWpJs9+aW3v30DXtPj
         tCmjtVBch7mE7xiIbzEQYZo3iswfUfpL9MFXG/HRmiFcH98ET1T4noZ7AEmyxeuA5vOB
         BKvrhWgfAvHilR+SH3bWNV4Up3qDoJRQtd1fyQwX6tzDkN/hoTPS14Nw4FA9HklMCWtU
         mMz8HIoOEa01pzMfgEI7l+O+NVXEKx1Pq6pltP6p5BzLzllFIYmXvW6NGeeN7xTOjfYs
         IJP9UQzbXIvMyR95DKGwIykdezeYgMCH2m1FZydt/KQ4OfwL55EYN5mdrxfOQj9zN1U1
         pU7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687332; x=1798292132;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ortIllCToWQ3xXo9EtF0yqg7RsARlY32E2nAvHw80N4=;
        b=JWy+SS0ZH5N7t/F6xeN+Umnba8NiWyZtpeFo/O8V4iTKJ0Tm3sP9t1zeBQ95WWJZ+d
         4RsvVddS3asnd9u2AB+aAKeIbrebEoVoRAc5Jr6duU51hOiheXp+UbNo6Sx0+y6FHYtA
         JKMl6dkehbazE9ymC0VA97/yKKOhdq99WIZ3Opfm8Y8svApL2ogxjs8ltOsaRkFVtend
         PtmyyIA6B4pLvAV6yXvDoxliwGQoJqkSnXLxtblzW6Y3ZDgR/4vkK11LvKZ8xgV746dH
         6yzMsAepHOPFXFIZgkliBgF05i8UDfuZJkX1yUepqnqErW7cakGnQy3opICxsqMBo0EF
         XxGg==
X-Forwarded-Encrypted: i=1; AL+hErHfNcrsxEuKBTcQxJjK26Vc5AY3OuHiu2WceuaZLNfS9OprslTt7Np/3z9BZr8J5EoJx18AAMxNidYe8GMQFgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvLNRERaVtQH3bjkA6dxlNoawImCnj8faqoPsCCjexrvfxHG+Y
	KLLxkvWunMCz08fVgtNSx4/5yqO2CN7tzsM1j0NBgKWSXgHBIyf8ujiQ
X-Gm-Gg: AZFdTZcFPeo5q1IgS3bsCanaSj3Zp1F+Y7xVGHrB72PGIjr0H8H4eYkASl6HuGHP0Y4
	dKri9ILu8g1t8hv+4FO1GSrf5GFL+KNkCqDjZt8nZbi+2l7XeThmDGlQcscweMpsFSHq759JZgw
	WofxkEweIMAwRWko6bUZM57WEbMizftdfE7IsxFswCyb2KjZOsldg8BTnIZWdRX2MJRJfkVmetc
	D7/4H6OAlEowXNcdJOdd95GlxE0l4GPSAWczqdWTb1ChMrcOy3SlAwLEPMwk98keCaaGv8AOvcd
	EK7bFsf0UK/V0aYIG2Xi/0Q3ax/rM//5CLOq4amjPQXELORqfXY/GhRW9iR+YV1605qwH8wbkHl
	UAEnjLuBgmnptjKBUiWCeHZnoAhxXnCSDcR+FCJmP++BT/yv1tD96puWUKEIOn4Km6u4lPYTE9T
	oKR+vall5E5WUZF/FxzPvQsZRP09D+PXA+0TqdZ74Y092OXjf20vL1vh+FjGVOuN4zzMIYsvJW5
	h5j6fnMFaLAxzOfJQDORq7hD8/O2VvFBiAHnQAKkgKRDBMMKxXyg2Ex+xaA6hvWCjP9xayFpjeD
	OA0gtqlNUpj9Oqkwpkdj2eZHgbxNKM0XVYGgszFwFJ3uIar+S8i7OdOkow==
X-Received: by 2002:a17:906:9fc8:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c599c739937mr97717166b.48.1797687332118;
        Sat, 19 Dec 2026 05:35:32 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.230])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm40854266b.50.2026.12.19.05.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:35:31 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	steffen.klassert@secunet.com,
	anzaki@gmail.com,
	florian.fainelli@broadcom.com,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf v2 2/3] netfilter: flowtable: hold the dst in all direct xmit flows
Date: Sat, 19 Dec 2026 13:33:34 +0000
Message-ID: <20261219133335.1600025-3-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219133335.1600025-1-matjss3346@gmail.com>
References: <20261219133335.1600025-1-matjss3346@gmail.com>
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

A direct xmit flow does not keep its dst, unless it goes through a
tunnel. So neither the packet path nor the gc can notice that the route
or the xfrm policies changed. If the flowtable has the offload flag, all
flows to Ethernet devices are direct xmit flows. They keep using the old
gateway, and bypass a new IPsec policy, for as long as there is traffic,
no matter if the hardware took them. Without the flag both changes work
at once.

Commit edd51a233438 ("netfilter: flowtable: tear down flow entries with
stale dst from GC") added the check to the gc for hardware offload, but
it has no dst to check for these flows.

Hold the dst in all direct xmit flows. A flow in hardware is then torn
down by the next gc run, within a second, and the next packet sets up a
new one.

Ahmed Zaki pointed this out when that commit was discussed.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Link: https://lore.kernel.org/netfilter-devel/CANczwAFH_GFK+uTTcpOoogQ8LuY6MRRwe0Q76=rP=F-9bY953g@mail.gmail.com/
Suggested-by: Ahmed Zaki <anzaki@gmail.com>
Fixes: 73f97025a972 ("netfilter: nft_flow_offload: use direct xmit if hardware offload is enabled")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
 net/netfilter/nf_flow_table_core.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..d8fd49e3df59 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -127,13 +127,11 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 
 	switch (route->tuple[dir].xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		if (route->tuple[!dir].in.num_tuns) {
-			flow_tuple->dst_cache = dst;
-			flow_tuple->dst_cookie =
-				flow_offload_dst_cookie(flow_tuple);
-		} else {
-			dst_release(dst);
-		}
+		/* Not only tunnels need the dst: the gc checks it to notice
+		 * that the route or the xfrm policies changed.
+		 */
+		flow_tuple->dst_cache = dst;
+		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
 		memcpy(flow_tuple->out.h_dest, route->tuple[dir].out.h_dest,
 		       ETH_ALEN);
 		memcpy(flow_tuple->out.h_source, route->tuple[dir].out.h_source,
-- 
2.47.3

