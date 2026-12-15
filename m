Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323938;
	b=KqIzKLuBPV1Dd9oLhMc3w6ywqsEGw8FAullH7D1RCys9Qx+nMv3CH841TvvA3wjcDtOi
	 lbnxwx3OqCvSqewFGbhS0FAuun5n68XSGF+JLgh9kygqw8djgQvG66djSWs4u6Vn/DS+a
	 9Up5tY6U2HJk8OqmFZ0FkLkDM4MDeztcIkxdhZGrGbADAUgkZt/bENaZ4QvoKymdD9gJR
	 nPDpxo1mjmy/sp5MfdXf5bd1qYU9zj6iysJq1NuGW12ABSHxaPrOU7z3gyDYv6WBTPq2a
	 jkESWBxRIS2rVeQtYg1D+WUo2VRQZI5voZ5Y2KYuQPj6zO7t0ZOIXyY2URiPuLvShcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Id0/bykB1JpzPeM3IUdK5lRUwH/R7UZc8KZl9NCtpxk=;
	b=x/Fh7hsegi6XDeEeCyZ/2MoayuefjvF6p0Bh+DWO62mvzC8N7kLUQmKbe18rejuanKA5
	 wHUkoKiagcB4fCDog8KHtvoJIDIpVq5yJuVYOiQYP3N3cruneANWUsqMe193qW3B/VGsM
	 KD4GEUmFTlrlOnRTjaKXpRlm2Z5Gljf9Z+XuyMvg3ruxwgTRe3estJiwzRY7dXgN7owg9
	 7YPdzULpJHu+HatsAV8aC1GFvX9ZF3RSHbhl9FF0F3yWZUFKesAnXoCEYS3ZYWhLqA6zF
	 bu6pQLxjfY0YUXmumhLkspnTyaDQxvObI37ep07ZxHodaFd4F0CrnaIa3P6SLNlOZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK+KrkXD;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDFE606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 08:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK+KrkXD
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a18d15c4cso681911eec.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 00:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323937; x=1797928737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Id0/bykB1JpzPeM3IUdK5lRUwH/R7UZc8KZl9NCtpxk=;
        b=KK+KrkXDWnuXwe0Ek6jyLeaHW2rdJZgXJkZpRKEkViNH7XyEmwrX3wI2GWCLNtQJqt
         m6IFY1vSXrMgjxeRRgBr5ztnjnU8xPb4dkZ6AMK/PVzNOMhxoMbkZHo6So1nS75igpD4
         JayXTyBqfgY1B0BWbrMtUK5F7LiQ98P+8IUJYr/3GHi+CkIArsCZPERF3nIqmL6FWJIv
         KkUoBrYr723QH360BlmbyanPUsvfNWV5T7ZIPz4rg330T/F3bZ1LNXfKcvh83v8uodxe
         49xH9H6kmaSb3aYVPhs+s2SukQs2/nfh386SZ5jMO19h7kNDiXNRVhDoPnPVDThvY6Oa
         XFJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323937; x=1797928737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Id0/bykB1JpzPeM3IUdK5lRUwH/R7UZc8KZl9NCtpxk=;
        b=E5YefgkbGtL7qg08ZlRG/s1GLfhiq0Npk6NWdptxU0eNanRnssrq92ioRDT3FpnYub
         wDmd/fAOIG3BvXAgCqSowGRgaig5Sq/dtq4iyD2wUE5aNQE1OeaOQOkXpHt++IoXMHxU
         JBmGI1tEo4MyWLoiLHdgi331QQsuVQnDF4Bfey0vXhD+OhjCoN4k+p9PSerl7d/A8j8u
         TSnYmJaeadO6UQP8ilgeaG/9/Mu557HjGaqz6+S5oqd2+ETphREWxPX4TFnUuZB2Y3oD
         S9JM+wn+xsTHWPdllfB1Y7aBCnMhylJ+DGRAZ3eEDpiLJ3sXPMaIspCUbUg/7gtR3cZB
         tlVA==
X-Gm-Message-State: AB4q+uGBA2A4RuvnKFfzZdcIJXWMkV9U1hFlC+6g2BamSkkS7FGaHyWi
	Y/2Qw/KS9F3dxlUx5zxX3t/+rwZJPDuXa5QfWJQyyEH1M+wAXN+uorOaEa6vkgL4E4Q=
X-Gm-Gg: AZFdTZcg/7wtHWlyed0Np/fvacNz+X6jRbtaaLZNxxahBxBW1gAHwcLl99ZJYn+D3ws
	CIDyirjRc9bJiHPFoTAFFuZiHdAX128KjZGyPS6GOWL7rpWRLnlVm57a2+KhWCSXozFqa5gMnQ3
	6YrREgOpJgsPj/0/dZ5B0YPu2UIXJZ8sPQEkMrWF69+60zov8spE1Y2DJnu6DgDeQQUNjyj7sts
	Hz/lvtvTd7vkcJD4AmqSbdTDcY9UwaovTLzW3BY+OGLy5CgQ0yv32WkYM11jqYb7fJDABT7cir0
	pDwX1+wLyvlabXDylMern0DrZiHhzhZvzFJ/1UibMzSOwYzRkgO0vIrpccHfazyz907Qzx0F8de
	fh0Az9rTQBqYNCBNuGjkq2htotg5VCW7ip8vAGcra5c6dhMsLV81dHuG2lSSF85IvMvz+XKttlP
	1QdJJ6VVbN5bilZHoAmXaGrOCwOlWpTWLECSHzh0joITmzaWvFqzU1b/LWGD1GjrH5sGCiJ0vUB
	VzisFsByxeRX7xu20BUJGJ4AVLM6UagQWue7CJJge1m/zeHokzks4gktVPpYgT3P9m9JbGsIWSS
	9PNbQbJGKlMqYZZBdsDkvosCReuuM8r2frVODT7jCOa7TqDMfCeN/BJ+qUgYsn+VH44=
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr1945195eec.12.1797323937135;
        Tue, 15 Dec 2026 00:38:57 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm3488612eec.9.2026.12.15.00.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:38:56 -0800 (PST)
From: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	katrina.xiaorz@gmail.com
Subject: [PATCH nf v2] netfilter: nf_nat_sip: try the next port pair on -EALREADY
Date: Tue, 15 Dec 2026 15:38:50 +0700
Message-Id: <20261215083850.2124079-1-quan.nn24022000@gmail.com>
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

nf_nat_sdp_media() looks for a free pair of ports for the RTP and RTCP
expectations. It moves on to the next pair on -EBUSY and gives up on any
other error, in which case the packet is dropped.

Since commit 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation
clash"), __nf_ct_expect_check() returns -EALREADY instead of -EBUSY if an
identical expectation exists for a different master conntrack. This is
what happens if two phones behind the same NAT use the same RTP port and
talk to the same server:

  phone A  INVITE, m=audio 4000  -> expect 4000/4001, forwarded
  phone B  INVITE, m=audio 4000  -> -EALREADY, dropped

The second phone cannot make the call, although port 4002 is free.

The same happens if a single SDP message uses one port for two media
types, e.g. m=audio and m=image. This case returns -EALREADY since
commit 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP
expectations"), which only handled it for connections without NAT.

The existing expectation belongs to another media stream, so it cannot be
shared here. Treat -EALREADY like -EBUSY and try the next pair of ports.

Reproduced with SIP traffic through masquerading on User Mode Linux:
without this change the INVITE of the second phone is dropped, with it
all phones receive their own RTP and RTCP.

Fixes: 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP expectations")
Fixes: 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation clash")
Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
---
v2: fix the email address in the Signed-off-by line, no code change

 net/netfilter/nf_nat_sip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
index 8c412bcf6cff..b8f51fb4305c 100644
--- a/net/netfilter/nf_nat_sip.c
+++ b/net/netfilter/nf_nat_sip.c
@@ -634,7 +634,7 @@ static unsigned int nf_nat_sdp_media(struct sk_buff *skb, unsigned int protoff,
 						NF_CT_EXP_F_SKIP_MASTER);
 		if (ret == 0)
 			break;
-		else if (ret == -EBUSY)
+		else if (ret == -EBUSY || ret == -EALREADY)
 			continue;
 		else if (ret < 0) {
 			port = 0;

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.25.1

