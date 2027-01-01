Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836662;
	b=lYvosBMn932U2J49zy+Y+ls5wE5IXzP3S/KfH324xKUfqok9pOldzdw99gDzFp1KXBm8
	 M4m0mLFyk8VB78pr/hICDa0IITkLcddS6sohNGSmM7lXY3B8+kqucyxushhjaHFw7XdX0
	 O8Yqww3JUr/bHXGuh4RiP7epi2wDewc0KPHZkdMYHJtu4UW4bOUZLzJe7B6DPcPtQ5Nmp
	 eNRpU/389lzlYWMzH8zA33n9HXRbmGro76FS4/cMuYTwP92caippQpvD9CU2z7JpZtbQT
	 MrRy4yLtiwxk+xYGfxb1IX1o8XXISUV/1fQuj3xgb+lUKNnSmM/ArsaOQXaVgh9E1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUX6eyNIntv2aK+VMRP1BZpar2Y6uabw/5iem1hm0Js=;
	b=BAqhCagNL8UiUJm97otAyIJcONjkywCtexdRT9pZ13rvtiaD8bp5xS5wVxrEbR+GzBzf
	 owCMOJ5WPA45SEgAnEWdW/Rgmq05GloFe/QuX88oQCe3P7AGeNdWrwLI08aKo9JJXZYFJ
	 YO3Wf4nggHLcPIeDd3hcgk3VaZVKN8Ha7Snq12OuoyYAUgc1/dH3akeB7ArijOf53PJkP
	 qqVgSxq1vj7z6cRnG3eUTe0Pa9VxO7hl23EbMMQ6mgmYdxBFZjk/mLgx0SQQ9bmJ+YxIl
	 Xr7kKS2UbdS7vCWvPxIJ9ZtBu9RvQRgB3mNtE6a7RFIEKYFN3+J08jYa4ONbaTI94Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvnSJgOM;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7100D606A31F
	for <netfilter-devel@vger.kernel.org>; Fri,  1 Jan 2027 20:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7100D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvnSJgOM
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11973775c88.1
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 12:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798836661; x=1799441461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iUX6eyNIntv2aK+VMRP1BZpar2Y6uabw/5iem1hm0Js=;
        b=qvnSJgOMKveAXWQ/ZarIdD51rujnlO312cI0ZFysfIuUT+Hz+PzR8yNBVszgEeOET7
         sLUga9QuT74uz4SWpfhOOl34wOVTdCsgfFjW18HElyVgMPYrdeDdZ+f4cKL9XOAQlvJM
         188b+OJZ6NP7227yq3dk2kChoOhfzOqz2fZzCKeF5avZRVIdu1DVQA7/vuTPWuBu0gns
         T4uAdElfXAAwCIaQCAqiTBRa+jOUrETb3BONmI6qRFRDQg1xLA98MWSNTdtr5mmRvFKH
         lXkVwCW56loP+hGi4ajxwyBOmoeOqf9v7DSt45OYiktz+khr9C5n7WBPDQLoi3atBsOD
         wpIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836661; x=1799441461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUX6eyNIntv2aK+VMRP1BZpar2Y6uabw/5iem1hm0Js=;
        b=b+FoK8mtpqn1w5i3L0dUcIsgb9iUDRYd/dTyEvvR3qQ9a6Dhe5SelkRod56vxAkquc
         yk2EFO+cUos0vDiiQXLYKLwj6apWqSXM9HmD8nj7yGKxZiPSxW4wslmmyfyoiWkyYxZi
         i8XxPUsR9rKW+GwnsaDTa2XywXnMsr064gv3Et2zQDgBzhm1MALvwLP7dT5vew92g8lp
         scutnaxs8JHSKcGvBDicTsEgny3tNnBCWxySqswN5aHD4I8rdIeFImuKK/aX1eVV3szz
         8Bs+vvgKF4foa+dLMd/TWW9svHWQHypHcJhtk0ecfp64mjT6VBgkhpNAruX8MuFuoKER
         a90g==
X-Forwarded-Encrypted: i=1; AL+hErFnKZ3ZaSgDbmrwxWID7oZ1Mp4pQeZN7FpnGppj/KNOiasmOtPsDrmWKcSn+uQnSJh5u1wHn71mfN80qViFYu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO4l4BEaSb5MZD/goLYyNFE7fKPQNoILBhTQF/5ZfPRc80JSrI
	pPkZ6zwOQ11RkTflmZ1jiusj7ykTEcDHuqJKHNyMEPfQ9aVSaVfj3g6R7kQRuQ==
X-Gm-Gg: AZFdTZdf1yfge+qGqGWACBOpDsqxjUohwK0bAhbptez6RV0ZU/i1fliTMdDbwpe/Uoj
	l8xt6cP1EDEAWAxzYJ0RsC5ekqE0QkbIJoAiPhvaAyfZW/IJzOsNX1AQEwyqcAQb+H2hq+tqIU8
	Ck6nNAlvH5pFFmytWpq22Oxpev7XVaIiVKgznRpJxA4OemEJz665I786uYwRLya4EqTOXRgK+Jc
	UPHLi4zoSBriPubjhYIu1iogI5qb6IAKkPm25NO5Qp5VHTHsC7rmogE1QbAzw35fBuGgAkpgTlS
	wCmMx4KDL6U/hEZOnq8rntwUG229/Ata/DcFuZQyAWM55aj2S3msJPT859ADJrMz4IGn60/FFaE
	oCCLR49HaLT+t9s3JH1xeRK5u0Vg375jfhFmeWRJPasBiq/x5YYnYZxYVh89OfpqSSMbHi3tufb
	tAHPcJawSxL2U8L3JnmbDxlz12JxL9rM6YvdNMy/TriLFQMjsIC66U8xHmPsO//DaUtfGLUgU6C
	zvzes6TOU0R/wCOdRehSv4I0gtKkAhXbP2tNbSF9jKmffpIF/6X7OpHuOT/ouDAihnMb9d4c+sq
	hHxXo5lgY7+1/j8d30/wJRz1qmgw85dVd+HU3QkJK1Z0uA==
X-Received: by 2002:a05:701a:6999:10b0:1c3:2894:df36 with SMTP id a92af1059eb24-1c9b98bcde5mr30057774c88.21.1798836661272;
        Fri, 01 Jan 2027 12:51:01 -0800 (PST)
Received: from nix-loq ([2403:d4c0:a:536:42dc:6503:de87:4c29])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm108366522c88.4.2027.01.01.12.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:51:00 -0800 (PST)
From: Alwin Pramod <alwinpramodw@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [RFC PATCH nf] netfilter: flowtable: fix ethernet header mangle actions on big-endian.
Date: Fri,  1 Jan 2027 20:50:13 +0000
Message-ID: <20270101205013.373388-1-alwinpramodw@gmail.com>
X-Mailer: git-send-email 2.56.1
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

FLOW_ACTION_MANGLE entries generated to mangle the source/destination
MAC addresses in flow_offload_eth_src(), flow_offload_eth_dst() use
endian-dependent operations to build their mask/val, which makes them
incorrect on big-endian. This effectively swaps the first/last 2 bytes
of src/dst MAC in the mangled header on big-endian.

Update mask/val generation in flow_offload_eth_{src,dst}() to be
endian-independent.

Fixes: c29f74e0df7a ("netfilter: nf_flow_table: hardware offload support")
Signed-off-by: Alwin Pramod <alwinpramodw@gmail.com>
---
Found while developing a flowtable offload driver on big-endian. From
some rudimentary source analysis, most drivers seem to be affected by
this issue on big-endian. Only sfc appears to mitigate for this.

 net/netfilter/nf_flow_table_offload.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4279511c897b..a5f317c6820f 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -263,9 +263,9 @@ static int flow_offload_eth_src(struct net *net,
 		return -EOPNOTSUPP;
 	}
 
-	mask = ~0xffff0000;
+	mask = ~htonl(0x0000ffff);
 	memcpy(&val16, addr, 2);
-	val = val16 << 16;
+	val = htonl(ntohs(val16));
 	flow_offload_mangle(entry0, FLOW_ACT_MANGLE_HDR_TYPE_ETH, 4,
 			    &val, &mask);
 
@@ -330,9 +330,9 @@ static int flow_offload_eth_dst(struct net *net,
 	flow_offload_mangle(entry0, FLOW_ACT_MANGLE_HDR_TYPE_ETH, 0,
 			    &val, &mask);
 
-	mask = ~0x0000ffff;
+	mask = ~htonl(0xffff0000);
 	memcpy(&val16, ha + 4, 2);
-	val = val16;
+	val = htonl((u32)ntohs(val16) << 16);
 	flow_offload_mangle(entry1, FLOW_ACT_MANGLE_HDR_TYPE_ETH, 4,
 			    &val, &mask);
 
-- 
2.56.1

