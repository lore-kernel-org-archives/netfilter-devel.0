Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687326;
	b=ujmW25p/lddKnWy9drJ7fZqugW/ZKq4bWZIjahMq3uefCBdA9NuDVjzb9GNlSH+QH4gB
	 OKb6IJ9OUGJFHXVQoJ2caWKpXwWVzZCdu2Pyub9ithnqIfoxlAq2VSqeSwjG75byXUqiE
	 /hP5gXFpdJMsi556kaoBnFvjnUqabJbhVBlCVcaaOYT3cAwXGs+de9fM5rfPmpv1nUti+
	 iWl0slW71Ny2uQRt50qwPVdO427+5OGl1KTqxmxOcu5xdd6FG1MMu8+OVZ7+R705lRaxt
	 uim2ZV1dblFzpuF3gBng/NJ6NfZUksngJVvmzCcAtd4NxPTA8ccDG4eONG7Q8yn0cuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=81+Dlh/4or32l7prJw+AfInbPQFv/KGruMnDI+w3tWE=;
	b=g+Ppry8Xjrwq564PSb/TPxaQ+HJAoEWNInpcj4QdhHf+2YslK2ygTAky1XoAYgb7B2Sz
	 w7ryij+R1dIG+JmSYoHFjTX0hitAjK2Rp18+8uUu6Wbq5ZR1QXQoiijkLGRpgiVIlyY/6
	 uKlw2y33N/8Zmp2zdpJdBX/u8A0A8nTXBs9hW3MCkafbfafAYvRcx8PwzE52/72GWKQvh
	 vzW4KpyHmwW4fFqEPMZ5x7ZjrLoQKaS9zXbTerto2YJGdgb6lW6hCWLlsZJ6yUUuFUmPm
	 4kby3Oza13dse6oo9Or4VRsI4F7l8bh6kTrwd8aC0+96xtMJf3y8mKgd2e5SBZ2QF4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TRL+m/6u";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F95606A32F
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRL+m/6u
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566b9e2899so496458266b.0
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687325; x=1798292125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81+Dlh/4or32l7prJw+AfInbPQFv/KGruMnDI+w3tWE=;
        b=TRL+m/6uie5+LEsm+upNwkQsXiAv4Zv51a2KZwP2PLLMksy3khtZR9zB2klMfJue/i
         y9L1BfpcvGai9sMqhNgg3cKIQIYbbFvlCuDGx7eZqugg2KHZWAaAIgvJQ0teymsiQExf
         DnSs9Df5TT+nNxKBVUCIMzMbau/VZK8h4C2f9N1QCY70+Xm7rU61XuEINxDkytWNz8PS
         cCK9CWmmQtvTZ7vJyXe/ZicEvlBDRaA7ww8+lZX84sxuhNqFm8xMn5fPSz2SFX50GLUr
         h2Ko9o99PBjMYot3MSiIAPV7SCYF3W0QIrPY37xxeAJtO8oRGUcTfqAX7/Yu+VCPAsec
         oL1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687325; x=1798292125;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=81+Dlh/4or32l7prJw+AfInbPQFv/KGruMnDI+w3tWE=;
        b=IIPzNZUfvoFgXcFGWh0huJ81/HiLIcwiDYPwwhk8n/6VxJ1Crx8fOTFSlCUHD4HQyv
         mIYvFTCGOVxH2WSdF0sor0UfwkdtjWxbS97/YzZOXmPA6k7G3gOYZVbaaiU8A+XYzIqu
         onp6sY3Km0Z0NInD56dd+LqP1wFlXinqZmiRvrXLiWV8r/HWvU0CDjXxH8a5z6l41hSs
         lWSpCNyTAwhSSwJnMvY2+ZI6/5sQddqhH34fnDOQzqb5p0KKMlc2dsPB5zud9ngLKmgG
         Lp5/nY6fT08rmaMYRnsdToSORel5cXXJ4XRT8TXmTxgpdsAAiCBBWbA+MIe0YJGsRgnF
         Ns4g==
X-Forwarded-Encrypted: i=1; AL+hErHR3D6DAz3ClsGZQQpWDbjforq5yb0nIKMGSMthLyQ1TGRZFDAjjvxG6NFkGs4ehBNu6fC4/g9llcO4bDaq0/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBierYC6jSnqv5CCsX3pQIYKsoTVb87TRjlqPl6tFpwMondDbW
	78WMvWMu3AKdCXRj13HqaIp0BeQxdc9ndwn6av+MPfFH2JD0P0tYTRKC
X-Gm-Gg: AZFdTZd77lb7F0cVP0JOJVBQJrla5P6Jhj/rgBaOsrgthossX1Q3iCEae9CKSqsWRTA
	lc1zwQUOycWVlnOZ7l6a2s17uCe8rITQNnVDsb9ALtyxWPYqkjL3LxqnFoNFO6BYps9NwO/glZ8
	glT8qBkPVgteIDNtLtUjgUGd9FrAkTXskS7c+n/v2hfsgm8TOeJtrRiKxakFclVYUCV2NFS5Pw8
	8ud46L2Q9Xaf/hkybV6UNftX/yIx0BZt28TO7Ht+Mz4/r1ssFPAjq+UfHCaEHupCkAq77VASnVI
	t8U/pSHuuywhA9Bsrn7ixaK3ZTjiWl08JWz0RTzsuobO7GWCogDqKxIvKhYn9RvdmWjvYK5FqTB
	H7Oy6bL6C0YqqSJLCxr9xubYFiBhLRRSsMMneL4HlpfZtGsMyuYSqP54WRPhOkoZHNRWjEBHS7y
	G3pWRPrKVbLW5AcUz1YLWkMiQUW850K0NMBegTKThvox2jo8hjYVMZm7UE32i4XjyR2kGVxSQ8R
	QbG9hs2QSv1dUVk5smMbROEd2/xRKuxGqYpQ8jOhaYM+czvJlqjdG0D65Wl+SCnsNi8Kvd5xI9g
	qbrInKewGPoUtng1V3bMZM0dUPBGi/Y2FsIGHuZwXN3++SwRGezloInn4A==
X-Received: by 2002:a17:907:7287:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c599c6da5ccmr96757966b.33.1797687324679;
        Sat, 19 Dec 2026 05:35:24 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.230])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm40854266b.50.2026.12.19.05.35.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:35:24 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	steffen.klassert@secunet.com,
	anzaki@gmail.com,
	florian.fainelli@broadcom.com,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf v2 0/3] netfilter: flowtable: follow the xfrm policies and route changes
Date: Sat, 19 Dec 2026 13:33:32 +0000
Message-ID: <20261219133335.1600025-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This puts my two submissions from yesterday together, and adds a fix for
a third problem, the most serious one: if the outbound xfrm policy
matches only after NAT, all packets after the first ones leave in
plaintext (patch 1). This is the normal case on a router that is an
IPsec client with the LAN behind the tunnel address. Software offload is
enough.

Patch 2 lets flows notice route and policy changes with the offload flag.
Patch 3 drops plaintext packets that should have come through IPsec.

v2:
- Patch 1 is new.
- Patch 2 was 2/2 of "netfilter: flowtable: notice route and policy
  changes with hw offload". Patch 1/2 is dropped, because Pablo's "GC
  skips dst check for flows in teardown state" fixes the same.
- Patch 3 was sent alone. It now also handles policies for one output
  device.
- Links: https://lore.kernel.org/netfilter-devel/20261218194245.2895380-1-matjss3346@gmail.com/
  https://lore.kernel.org/netfilter-devel/20261218224237.3839932-1-matjss3346@gmail.com/

Tested on nf main (7.4-rc5) in UML with UDP over IPv4 and IPv6, with and
without the offload flag, and compared with the same traffic without a
flowtable: policies that match before or after source NAT, destination
NAT and a changed source port, blocking policies, tunnels in one and both
directions, xfrm interfaces, flows in a VLAN or through a bridge, and
policies and routes that change during the flow. nft_flowtable.sh passes.

On a Banana Pi BPI-RV2 (6.18 backport) as an IPsec client, 3998 of 4000
packets left in plaintext before, and TCP did not work. Now all leave as
ESP, and TCP is faster than without the flowtable (about 300 and 250
Mbit/s against 238 and 198).

Not covered:
- Packets that the hardware forwards are not checked by patch 3. A flow
  whose outbound route goes through IPsec is not offloaded to the
  hardware, but one that only has an inbound policy can be.
- For flows in an IPIP or IP6IP6 tunnel, patch 3 checks only the outer
  addresses.

On top of Pablo's pending series, patch 1 conflicts in the list of
includes only.

Patch 2 overlaps with work in progress:
- With Pablo's draft that stops forcing XMIT_DIRECT for hardware offload
  [1], patch 2 is only needed for flows through a bridge. Without it, such
  a flow still kept the old path after an IPv6 route change.
- Florian Fainelli's series [2] also keeps the dst in these flows, but for
  validation by the driver only: nf_flow_dst_check() skips it. From
  reading the code, it does not fix this, and it changes the same lines.

[1] https://lore.kernel.org/netfilter-devel/ayRKFa0zncpZr51_@chamomile/
[2] https://lore.kernel.org/netfilter-devel/20261217192457.2164510-4-florian.fainelli@broadcom.com/

Mateusz Trzesiński (3):
  netfilter: flowtable: look up the xfrm policies after NAT
  netfilter: flowtable: hold the dst in all direct xmit flows
  netfilter: flowtable: check the inbound xfrm policy

 net/netfilter/nf_flow_table_core.c | 12 +++---
 net/netfilter/nf_flow_table_ip.c   | 33 ++++++++++++++
 net/netfilter/nf_flow_table_path.c | 69 ++++++++++++++++++++++++++++++
 3 files changed, 107 insertions(+), 7 deletions(-)

-- 
2.47.3

