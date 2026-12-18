Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567208;
	b=deJ8sm707s/W10lX737keDDxyidxmpI2paAoHwQhri2mMwwTmcFYJ4a/RniNbFb7Gurb
	 jQvIH1Apo6jF113Xa36ohJfEJrf28qW+4Mnn45IFap3nkgDhT1ebLKNumcPLBN+ayHy9J
	 ubq4ILWLc1BCSrDjFkHomTe9y4Wcv0+n7DY/h9Xx1FeBrHtCz5+fjnlkfr5e3X0YopYqG
	 0iuOSceOTNq6dXA60v0qN1d0JJGWZ93bTHl74A/6G9cmPpmel5A0zS3jsD+bybfXp0XhC
	 6bmjW39Vfo72aU3gcIbyeTxP24CfnSZAsAduCNjCbkR89ZeqxWMcMaGwsOZHJELqSQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Quj3nmiHetExnVJXlSUUFw6umdjhaqTCQPaLqvOED4I=;
	b=TDWfBqgZNqtgtCvWP/ESlfXC8/8Wtvftw/zy5ZMhSK7zch2yfCx9xAKZKWmy5eSa2/wM
	 PDEEf6AycBbVU7QVGMlzTV6B9SuI5NrvDFiUoAbULw8GYr4gdQIHgZ6OhuZkqTmXOtGHS
	 lAV3GG2dzmN2OufT1hbyywr7YzFrkOuOY4WLvpVCZYPQC0Ag89gr3/K83oAj7oDmOWQh0
	 pF3hKIkslmVAzjUjRIVntRu8HX2yoMQ8xT+AKX/l+txKk0Tj46I2DCbOcjg7wBDYw6GJN
	 FZBaE8uNSOuArgKVANXxIacJijR/p3iGQHISDteH3EEHuVM3P9HsvFa4gJsScVM11RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYp1K3F1;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F39A606A31D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F39A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYp1K3F1
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so2101256c88.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 20:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567207; x=1798172007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Quj3nmiHetExnVJXlSUUFw6umdjhaqTCQPaLqvOED4I=;
        b=oYp1K3F1woVy6ITUk6dY+QigiQGy1zkJjGMZn1sjK+ISK2xHmiLfKSxooR+ubP690O
         0cK+f2zOCwzwJVJUpDAZGqiwYFUkdgjoSpprtKkdKY5ydXKC1AlhDrAdnQgEdk5Ny/IE
         actORW3mesQx5pNgxHNU0dcMsEwT0PntT9VL/2235PoimQjUK5QU/651PrF9fXPp00ra
         Otm0oY8NBuZ4/MyMPx8rm4+y18mlxVoBr8NIBwud+nM/y76RZxM/GevI2Khg3W84Z0Ae
         x9F/TEJ2NS8BPQwhqm4XlcTO27myZCg/6oP+AqEf1mht3gJMPR4gJA0yBVCCLqSXRpkr
         Tn0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567207; x=1798172007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Quj3nmiHetExnVJXlSUUFw6umdjhaqTCQPaLqvOED4I=;
        b=UwobS0dC+XUUHYXaeYYHMVm9c7aOOIHdQ81rBQZHV31MSGUZ0sshqKu/rIcrDTKRpm
         OiPX8nGcS6iLKnyH03LQdP/dkvcIK6j9hZlBgFXys+qYair27j3xkOAi20Kjpkqxq+cP
         Zqpw6xbnjk0x4wZyrnhRTWL+zEOEKzsIMYx/dRIjGCuZ54R8wZvBw+Pa2g7w2GZaDnnt
         vDXhhbLAIdZMAP8PsHfbu3EM0weXAdW85RL1ZXgG5n04+wz6ED2ZHKkYgkjIg/iUn+Bp
         yjb04bIlRJGoUiUGvofsmG/FlqPbGy+NxaVlEWlyKmTcbMJHZD/DtPkoZnOglbdwo0o3
         cDAw==
X-Gm-Message-State: AB4q+uF/W2cfOJ/8ml0rCZ/4507tjsQuuhJ2gKFlTmgM98Roc2lkgiVS
	HNhbyhYcjm+6nfd4NoP4EzFecWxI3aRgeHLZV3c5LnhZfJ4VTb3n1JaXz2r5qw==
X-Gm-Gg: AZFdTZf0HMoc+wGqzk4GYPSTimtRtvHIhp/rCoSOumdXk/2iztHuHH3lCysbuquvih6
	tNoIsmAchlaN5z29QcRQvPIOsIIOqqDxXRO+Y7hmMzrDxjJomHc1gCvZ63osXZQ9hZbOjc+qZTX
	bqRzgHmKXPFwjWdHuUW4P2M4FQL4LwnbXO1OqVPpj4M79IELbsfas/e2s+iVeuEkLibuj9TYoAE
	vMDQhYkI8+2apIwFUVwxVkeZ5pQTmDfXJr+0yak+/hcY4CBQnBbKTD3gSzSU7TdlHLbt3mkcj76
	RB4O+xz/tvqN+ERnB5wBmJZC2pgIz0+1gaeGzeCw3ghenVjfFeG0v3eeWSF5seQ3f0kDXUbT2JH
	KS4Nt9SD4aHlkbpZbcurtnRInF8n+ZHQxLWLpNMNKu3v1X6LcJLBKAM65gYWMG2pkEnuwz2K82O
	w5aoUJ8pT2ZAtUPIpxS57daP9VbgjZRh/nnhu4AQfVQlgPLd8RSLVIsLphjrgYCvE2vEQrd4i2y
	b9nuTEWEMQqpwY4UAthMOGcq0XanQFK6KTigSbV3j4laSlXk9GQjslLGTtm4HwxHKOymz4N3WQ0
	LBw0wHAkPujbLxktUrIxomuBS97SPkFqw6C7fzuyBJtxAQu4SBwdCiJGB40+mA4TDWbxrSQr2aF
	TkAOtuFLlb2Bs3y5KXDjYao++enlXWN9W7c//IHI00d8VpyTm
X-Received: by 2002:a05:701a:8153:10b0:1bb:de30:194b with SMTP id a92af1059eb24-1bc0a6fb995mr3411457c88.13.1797567207188;
        Thu, 17 Dec 2026 20:13:27 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm23245059c88.7.2026.12.17.20.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:13:26 -0800 (PST)
From: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org
Subject: [PATCH nf-next v2] netfilter: nf_conntrack_sip: allow T.38 expectations for both directions
Date: Fri, 18 Dec 2026 11:13:22 +0700
Message-Id: <20261218041322.408542-1-quan.nn24022000@gmail.com>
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

The bug was found by an LLM assisted review of the SIP helper, not from
a report. The fix and the changelog were also written with the help of
the LLM. It was reproduced with nf-next on User Mode Linux, using a
script that sends the SIP and UDPTL packets. The phone is behind a
masquerading router with "-j CT --helper sip" and the answerer sends the
first UDPTL packet:

              expectations after     first UDPTL packet
              the 200 OK             from the answerer
  unpatched   6000 6001              does not reach the phone
  patched     4000 4001 6000 6001    reaches the phone

If the phone sends first, it works with and without this change.

The results are the same on a CPE with a 6.6.47 kernel that enables
the SIP helper, with network namespaces on the device as the phone and
the answerer, and with this change applied to the module of the CPE.

Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX support")
Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
---
v2: - target nf-next instead of nf (Pablo)
    - describe how the bug was found and tested (Pablo)
    - no code change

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

