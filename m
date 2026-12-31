Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729727;
	b=hjKJ1Yvcv5omrqlr+B4dzWDnfpIjeCaJ9VvlOXps0SZUYvTX7ko79iM+SusDedlenVZ9
	 zsDk+6Q0aDLLOBdsC4TgsFRKrK4kLkbHWxB4E748ygbI2hHr3dzoqFrgUTNHOhirdCFzg
	 viHejcVg6RjNssAZDJn+h+FVJscaJgsb+sXw2jvoOWmBVKz2EhQyDNq/2WejkbChDTfgO
	 sqU+eQ4eymWRzFp4tCvaCU0VEtcsNyVRFyTF8saYGwg/vP8Zs7U67qj81bFuynIbfbXOg
	 3ETFqrDs0TFe3yzUXb8KXL+IU7ApT11OPUUdhZxb/vnea3zwp6RQFXWwVpcWcY4FwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M5a6kjv/ESg9A0uopHYkP0dtUli87pwjILt0i/Omjyw=;
	b=GgK5O1NW5c/Orv4L5FxK4C0mkPjwQQzLKG6L+woQZkJoAmjh7+ekp/gLAN5gMRHrl+Zd
	 hX0AitxN3aXjLTslJMb7VA0S4XoUKanZ0KT8K6JPjizgjURYw2WZsccIOQKrNKTugv8Hz
	 8PFBeJx9I5K+NmiRBdex3noNAhMItfOM/J3TfU9ueCswS8MWu+RpEfgdA+Fgx+7BmEeyS
	 fwQBChsUtoN0reeMd9fp1kvVuYGC3NXrloiuj9gGNh/znSs5lRgYORiSQkT+ODhaRhTvh
	 /r6kqqFAyJjjNgZpUDJYSIzGS0Tfg89OlZucHqN5WO29nYW4iHJcxLwtHLtfObbA8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQTKaIKO;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3BC606A683
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 15:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQTKaIKO
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6471223f8f.3
        for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 07:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729725; x=1799334525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5a6kjv/ESg9A0uopHYkP0dtUli87pwjILt0i/Omjyw=;
        b=jQTKaIKO1Cm9Iv/6fxQh9PbigcngK0C6kkTCPD3mhl0by5wWQ/pn2egG6et91S/mnm
         V9AFZGZaKiVJjUMHzq/rdaDE9UFeXCsQbyhPgnbfbA1e/SP/lodtb8nVGByWHkIolSPR
         12ZjQ7KuIHMhlaytjc2cJDjKGvoWJFj+BqgdWTTIO7lpqrdnnDRiXEdCTXIs9A+iQMVH
         T/noy2rW3w72z3EY5eUY3lDZ2vWwHYWRtzuqZBJ4HRGFFly8aCEmuseDAs/5KKDsPzej
         RJ8CKMFwdYnZD3IT4PidHfb9CLtjX4fDGcq2ej7X0ovqBFftWotFBnOTU3LSSNlbIHGh
         XOFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729725; x=1799334525;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M5a6kjv/ESg9A0uopHYkP0dtUli87pwjILt0i/Omjyw=;
        b=BO35zUontDE5bmpr8dgEKx19czAPYoAiCjzd6jPf6vMbA+hpM45fIHvqJfj2J8MGuN
         NcuMSuECTjqPssbZ/5fl9So/88U4YFtROzHYQPSU6IEhzktUbXptDhxFuDIy8whdH4dQ
         MYV+wGGDtbKZi2yX1ChMU5Fad89VDmY8c639cZhJ/7mJcsmfZI/EgESyBoreIpjb8O/O
         ZScXLdplKRk9lvRFUPCeYNS8IhRtjswGAmPUq2ipSlG/yIDQjxA3aC8bmAj5+pElKnnO
         e9cZX47OrmFdQbqpcMCLtNRN+84VrODP0ix2PAmFOPQ+drwY+LWmkGbuAarCygL4a9eH
         S/4Q==
X-Forwarded-Encrypted: i=1; AL+hErGdrIlRDEr1c7dU3MCsIQNNizHbW87XUlSKIBayMXbZsglf64WzJLz+dwb5hMyKvNak5mKqruX30wktKiI0u0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEwIl62P2rubLVWQZbPWdXhO7G7Rc2K977QOLJn+KHmqeZ72nd
	Bi7eh9AQpSHgul6gvJdDJMP4nvKWCxbDACE1nLOMToyrHdpNwG1amEcA35icy8//b+7UzNwx
X-Gm-Gg: AZFdTZdcOZ+3Cq4dpMM4Ta5ry4GaN/Hp9SDVwb6TMcXKxpCz/zF59DP5xuzYAGRMV6w
	LDpQubi/e+0mGpo+G9gIYNnWQNFMSsr0eXnZPK+JssUO4r1egAY5oNfnRdHMz3WsRxTIzRijhPS
	xmKTcl/d6I2GrPDlUfiE+aqeCGN8W8XFM9YE22Y6+i9SdGTiJ0JL6uga6rTj70C9sKY2SWwbmT5
	A7Vyc7UBAo3n726ZWl9t6cC4I4S9K9VXbmoNhLrtxtTqoNYpggx7yKO2rIX2EuLBGN0YxeZwpLh
	IYb7PfR5bCoKD/kOeo/8ajoSilQhMlOdLSNpS3O5IiITPtm4NTcfDDJuGhidFidGYdoE/MOeSyR
	u41goU2D+vWi6U6gib1rdGjrDsl7LVdk0ZDohk/rmBaSmCkUyCeL2Y8etpCJpHQ0Cy9//ReCarv
	RXZQCsmXp3i5BsnxhXTRaPpRZ5MZ2cwA4SFgYA+du9vS4hEsgjpzwdbxiemfJllg7flmz3DHAxg
	cmX7k3JQcWGqfsQOe8EwlHuVU+k4rk3gfTq+QPdL2AKLrmABDD6jk8XrzB6P5/uYC4NMAyp9Bn1
	yBZyv6lafwekqKaflAz+2kQdSsxYxXgc9WemRQVXOiuQURTBDqUFisKzyuFmuXqPitRSZA==
X-Received: by 2002:a05:6000:40dc:b0:4f1:5e3c:7eea with SMTP id ffacd0b85a97d-4f15e3c8767mr31619417f8f.51.1798729724883;
        Thu, 31 Dec 2026 07:08:44 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm82982642f8f.56.2026.12.31.07.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:08:44 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: stable@vger.kernel.org,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: ipset: restore lookup key before cidr walk retry
Date: Thu, 31 Dec 2026 18:07:09 +0300
Message-ID: <20261231150825.382864-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

mtype_test_cidrs() masks the lookup key in place while it walks the
prefix lists.  When the seqcount check fails, the walk is restarted with
the already masked key, so longer prefixes are missed and entries for
the network address can match by mistake.

mtype_data_reset_elem() does not help: it is only used by types with two
networks and restores the second address only.

Save the key for all types and restore it before restarting the walk.

Found by Sashiko. Tested in QEMU with 2 CPUs and
a hash:net set that holds 11.0.0.0/8 and 10.0.0.0/32. While one CPU added
and deleted a /16, 38 of 42900 packets to 10.1.2.3 matched the set,
although no entry covers that address. With this patch, none of 30100 did.

Fixes: e80456d79ec8 ("netfilter: ipset: remove need to allocate memory on delete operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: loop add/del of a /16 in a hash:net set with 11.0.0.0/8 and 10.0.0.0/32 while sending to 10.1.2.3; no packet may match.

 net/netfilter/ipset/ip_set_hash_gen.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 9fd689085ad5..a849040625a1 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1501,9 +1501,9 @@ mtype_test_cidrs(struct ip_set *set, struct mtype_elem *d,
 #ifndef IP_SET_HASH_WITH_MULTI
 	struct mtype_rht_elem *e;
 #endif
+	struct mtype_elem orig = *d;
 #if IPSET_NET_COUNT == 2
 	struct net_prefixes *nets1;
-	struct mtype_elem orig = *d;
 	unsigned int seq1;
 	int ret, j, k;
 #else
@@ -1558,12 +1558,15 @@ mtype_test_cidrs(struct ip_set *set, struct mtype_elem *d,
 	ret = 0;
 check_retry:
 	if (read_seqcount_retry(&nets0->seq, seq0))
-		goto retry;
+		goto restore;
 #if IPSET_NET_COUNT == 2
 	if (read_seqcount_retry(&nets1->seq, seq1))
-		goto retry;
+		goto restore;
 #endif
 	return ret;
+restore:
+	*d = orig;
+	goto retry;
 }
 #endif
 
-- 
2.43.0

