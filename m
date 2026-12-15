Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316777;
	b=rV3kPKoEmlJKAKN1FI9vNciz3IBsSBZS4QUn1NT54+QMe1ww5OyQHhbooyTs9CqIv+JJ
	 /LxTO2PMdNWt76Zn4zrVFuurLE+TdfIjyzux+5cAYc/kM9M25JFLuSh8Wq718HvnybAGv
	 be+Ud1Z7DdTx682vT1CnxlCY+F8JzoHuq0TEZi3b3Cny9JigxZ0w+UMb95xQ8FUccMkpD
	 WgWqqYSvZd+lgBL+5To2yVAhADkALZvvHZki/pvFvNgN3mBucmPsWqyeAY7MM2mTjujUB
	 /MkEpneB9/A/NT+92wDHHX53v8OjsXAQ3DLJG0Klas96pS1MnCNna4xhzKQ2lXqLZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wt0AZVOGRUnxAWMlFJ3nmaOwbAbvrNCBoJ6Ek5OlTvs=;
	b=Atj0V77/LplVug5Mdr1dHt0UoB3AsFfv5GMF23Q6W5BN/S1Ieflz1edauM/QWsEMhNdu
	 ETMr5jDH/1ajzRzSATQCsMAaGd5tIefGlS3XaR/hPCVpxioX4GVe/oTFT4A4p1EGIPujt
	 JvNZ8XhdK/dcsu4ewXi0ieD62WzZVnX5aLLFGWAGSFa2Cd6+lgCTrlRcm/RI+d6WU1Q/t
	 rE7Atzphxwl9QUrsfnal0+36UEwQbbgxrf80ceiB0UVGJBtAD0OZQBvSNFxjIpev+NDGM
	 pABpchhrWRTOqH/llID6Jr+Czl8Hf7+sHGftuRcAzdykQNGb/pAYp79h9XfL7Yh2yFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfwA9C7G;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A7A606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 06:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfwA9C7G
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so206846b3a.0
        for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 22:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316777; x=1797921577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wt0AZVOGRUnxAWMlFJ3nmaOwbAbvrNCBoJ6Ek5OlTvs=;
        b=JfwA9C7GjdjtXEzxnfijt2gSLxhTRmUrksL3oxBiYCxb4kJeLSE0C7151PruvzpBMk
         Ysop6x/S5SsxuZ8KSb9EUXncBt1JBH3zAbqipWy14wRKN3dDbd7ODPT6cs7uSrBeilRE
         91PpGGPIHqVlVLeff6DHl4GvJCT2mKcwNcsp/pdPqF8f8KRT3mW6ii3rcgLZbhYxTIeO
         86bwGGF3k5uEgUViGIvzHnhC5sb1NWSEh96aHmXR70vGjCITbVOw3VN/Gr0N3FjUppQ8
         azxii6KAtp9cKW8OrHOLMjav2ZwXKxCuA0aDzbfSyxQFrliViWk3x2l89igxKWaCMEHU
         SO0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316777; x=1797921577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wt0AZVOGRUnxAWMlFJ3nmaOwbAbvrNCBoJ6Ek5OlTvs=;
        b=rl2ojEPOFBPDnn2ebig7SMOWZFLXZt5cVvY14INziMo4cfizESm/+IicqpD+mtPOMv
         VvzhR01+Vix2A2XZNWblWNKk/IWqgidjoU6fj/8W+1cFFrBaUrFho/E8omdMyjq+IqoN
         ho31OfAjL+2Is+ixibQiiFsnWBf+mZfn3jgcUphWTTwkRqXfHDssA1n0V6o2a8IHLdU1
         ZC5rNzns2WEAwJYTRP5NwKj7nB/w7hoZnuVul5Prku646Ctr6IuNQs9oIzLAHwMNSyv6
         qbpQY2zO1jHHJoZHxkVWToK+/FOC6NWt/lnQS4N/SUDTlaaETMPm4G0cPj0SiYE+oYvN
         PBaA==
X-Gm-Message-State: AB4q+uGo+yACMqv3Uzrk7OUiLYqRVRhzEHnFj1YUt2P+LX/B8veeX65y
	HwbQuZE7Q4Nz6C0kuKkMEnuF9Wt+er03UJ3gDGoMeDNzJqJ670KuuT+rSRu92Vrv3eE=
X-Gm-Gg: AZFdTZfGvuPJjsSjY5QP9caaQVNCdXUxoRQ09jRHDxdtfHQURKkIRIJljqHlQGGtVeL
	EKnciWYQ6IGk4JpvmHQxvxnT/BUfwHwDOAWXp6ZX4kc5CB8wUrbRcmC8xXEc+LuakPdjXdXiaG1
	1eWlu7cp635NpfaOxPtjHr5jgu7XY33tG0Ih1jEw3WEvmBEqemNzVzKv51tkUABNEXkjXWhLFI8
	8kG8AfELcLwwuKOR+9u49nY/YflmWNapL9UvcE1ruM5Bz760/ozo5NjDXKEnUREu73N9ZGClLh5
	Tk0XQbAo6cEFvVsfWelAxJlOFqFWcq63fMnmX1RHGvPFhn+t64qiOe8TMjInLlnIRqE/A/S2ZdK
	UQ0qVeZEvg+Jo9gI7rEtmlDz07kINd0VAQuG9azUSbPhCHjM9kH+sKyGPGs/N8EWqu9Po9LU/j0
	bibkhpj86xi3UfKFcWp7Jjp5r9gbkywdetbIF9hv6/8IWielodgNpXOw8x+xIisF/y1/KKj65zG
	IxV/SP6kvwYFOcDJV+wmZXGhuBrctx1fbWJcAEepTbTaruLJvfu+6FA39lFJx9PYvBHu1Zc2Skf
	30PpMIzaI45bWuznEae9BP3sV+RkKWlcY4wEbx0gc4J57VQ9kaZ5el3VdPzQz5YVEnjS
X-Received: by 2002:a05:6a00:2190:b0:8e1:1e0e:aee7 with SMTP id d2e1a72fcca58-8ef3def24ddmr827650b3a.44.1797316776566;
        Mon, 14 Dec 2026 22:39:36 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm877537b3a.53.2026.12.14.22.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:39:36 -0800 (PST)
From: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations for both directions
Date: Tue, 15 Dec 2026 13:39:26 +0700
Message-Id: <20261215063926.845750-1-quan.nn24022000@gmail.com>
X-Mailer: git-send-email 2.25.1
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

process_sdp() creates an RTP and an RTCP expectation for every media
description it handles, including "m=image" (T.38). The expectation
policy of the image class only allows IP_CT_DIR_MAX (2) expectations
per master conntrack, which is enough for one side of the session
only.

When the SDP answer is processed, __nf_ct_expect_check() hits the
limit and evict_oldest_expect() removes the expectations that were
created for the SDP offer, e.g. for a re-INVITE switching an ongoing
call to T.38:

  re-INVITE  m=image 4000 -> expect 4000, 4001  (2 of 2)
  200 OK     m=image 6000 -> expect 6000, evicts 4000
                          -> expect 6001, evicts 4001

With NAT, the evicted expectations are the ones that translate the
UDPTL stream sent by the answerer to the public address advertised in
the offer back to the offering endpoint. If the answerer starts sending
first, its packets no longer reach the endpoint that requested the
switch to T.38.

Audio and video already allow 2 * IP_CT_DIR_MAX expectations, use the
same limit for image.

Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX support")
Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
---
 net/netfilter/nf_conntrack_sip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..c2b344ee6f5a 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -1782,7 +1782,7 @@ static const struct nf_conntrack_expect_policy sip_exp_policy[SIP_EXPECT_MAX + 1
 	},
 	[SIP_EXPECT_IMAGE] = {
 		.name		= "image",
-		.max_expected	= IP_CT_DIR_MAX,
+		.max_expected	= 2 * IP_CT_DIR_MAX,
 		.timeout	= 3 * 60,
 	},
 };
-- 
2.25.1

