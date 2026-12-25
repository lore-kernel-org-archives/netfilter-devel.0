Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190693;
	b=GyoygN/J/ciaH6nPjAIn+12R24dzXEY+GI8VJgxx89h7OcFEDMRkXnVXUDtIhYMuPGXD
	 Os9T2TzulpRCtgR/N1ix6I0jZaW3ZHe2nvbyPW9VVUFIoYHe7aYl30r0vnAJpTa/NgOTE
	 r+MFdkoWCDVnuwpNffa1bfsSnlwkYUPSVHHPnt6wnPu6kVion8BBgHNdyhP8St0q0j6gl
	 N5bFjFq8KmrX5k7lW0rR3CA2HLlw4t57f+XD0OyHgkQtLBRrO0AixwxwMgfD1ur76XgcV
	 bD7DKLe/uL/n6tiLZtdpnNTJLP2qg6rvyvVUWYC2//Yc7qksCsFWbdgifJIkabMqzbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vd0MatzYYsS2/ZScufVmsybCN+lYKyWzsYIsvKNtST0=;
	b=KcMpAHps8JDPs5H4P2o+lU4vSpyU0aRwa64J2a0jaFcbaVq4u3Q3J6HPlm9EAQ8M3BNj
	 RtFkIf4UX0bBw6tkbJLsGCbTtntS1jJCQDqdV/+6wPk2YgRnAtWlyq/woK/XclgFjBCqU
	 HtuZVdR/LBiQySH6FbnonXOM0uVMw9alQF14IuDGUORAAL5zxDTBIezmDyZxcBYotjcBB
	 NnL9vjnwhgAm/RSx5til5dzZhmtHHxdVl5Y6h00gBHGu1MsC8W/dKllzmLT2lqA2LctBs
	 YwkPZDbT1Z/5B++Xz0ZVWv8MuVP6LJ/Qa9J36zmctSfrQZPSRfstGvIF7FRAfZPLACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=JQSmRfty;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23665606A31A
	for <netfilter-devel@vger.kernel.org>; Fri, 25 Dec 2026 09:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23665606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=JQSmRfty
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952c36154ceso340600185a.0
        for <netfilter-devel@vger.kernel.org>; Fri, 25 Dec 2026 01:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798190692; x=1798795492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vd0MatzYYsS2/ZScufVmsybCN+lYKyWzsYIsvKNtST0=;
        b=JQSmRftyZraqfRMYy/DHpkpGD+/d2HQaWIqSTQ1RdEDSfuILt243RJ0k01y6NkmQA8
         QZ9SZDYtIkqyiEz7fm2Pau8bzeh4LuN2g4GdQYUUjCJ8f8TxyfCeXay0hq0gDHJboslU
         jyHb9i0/dnkVhzighaoTFvxco5u+pv2ESSL6OcGW9wCOk9/jWi2GGuw5KnkWspLJnHQT
         Cgv1Qaf8VOGx7hqwq5/99LQqU9lb+lcxLlApHmWBR6M8qgi5AiN+fl496h62193kp0jH
         6ZTanix5mTaWC0CmwWwaSs8WAJWuzDrxOEPPFlN1b5k8fqoJgoyMkYmTWuiM2NQKcZsL
         g8zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190692; x=1798795492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vd0MatzYYsS2/ZScufVmsybCN+lYKyWzsYIsvKNtST0=;
        b=R6JPY69V12t9Ep5zkg+VIgl4wwzAm1zsroSmF/TITAudiQ4ANUB4WUzzTb6+KW4Ri3
         j15m2OiCCitcneyWdBcLb8NYfG9OvjRJT0vJRfNOQ+ptznS8AfWIiSZrjUGPuxHWPFKK
         +A+Zf8oErWi3Dz1n73tuUUKXmBNaaZob33FuL4nAKwRb4IJCJumADYCEH2yRGaid3sl+
         tEYgevt8GK6vcjEN+NJ8DMR+erOqz89y51OFVxe82AD+BkWB4h3DhB78r/xMo+oMn+lj
         tux6a6l8n/xIeCZSw1YEefpbcjlT0yl5frdOKZNVjC/j786fp/7Vqf4Y74cDwEbzFcKv
         l57A==
X-Gm-Message-State: AB4q+uFGyUdcO6XyTyAJ4iTC3chgBPiudwcxNrLG6oA/R7GcgASqbJj2
	EBx6+IR2tmVKhIxvBQ2PU5VM3Yy9O9++lmyR0Y/WhZT+m1XnP0jc5USD7zmlHh/XzgojdpYAcs5
	Yxo9TpjAcK3Q=
X-Gm-Gg: AZFdTZe1DDlOklRfetkCqrrNrsM7aSPtu4gIeYb6pwbmQ9iB7MUd6GQNZkYP8GzxjKc
	teM4fuZ1w0F593+x6Q26sRmJEUo3KwPXQ5jIDuawlTtZ2VAstzOBR2gFu9wofMfV7h1Gtqr0Lha
	TMC1U6EzkbEklt3SDV9mnq8vJ3DMABOVaXCKl7O2jFtSRSFuuIo7wjNea1ovPj6ZfGxQR0XJgyF
	W2DdxV/gxmsOEQGReUIyoQDrRroUixYwUaPA8XMcS1/y5MSPCmM8JnrUGpLRFYwQkkD6doVDjZJ
	GPxXNFUdwRbnRKm4Ya5ESBcnPUlXXv20GxlFXenMAdENBBvCv4gAHLbDMjN0xWvqsuFlUVLClO5
	gMswCvI7HlEvwMkOfDWX9FuKiMM6L4/9iO+XoD9eWIMKRMmwLe5CNYV1fwTd6V8SLZFbO5oNLzo
	f1eZ8023Q2UMtD3qiPgUuDmWa/WoR2lsMTCWUpZuH5SCbNxDvmrLzb31ovRxoU9dYUWoYI+wLqx
	4ATxI+eWDUX8ijvD8+LZ1nx+7DQoVRboV+wSlf4ndSj0+jarBXYLojwvcvM2p1F4O8ZfRDRAOiX
	GMQSMk6Zd1UHRT7kR7ahJuTC5AwwXdQcO40bD4Kqp/vJgv34kEUZ76jsxwM=
X-Received: by 2002:a05:620a:318a:b0:94b:c678:2882 with SMTP id af79cd13be357-9562c5d1e65mr2046918285a.73.1798190692042;
        Fri, 25 Dec 2026 01:24:52 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([202.8.105.119])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm1324881085a.37.2026.12.25.01.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:24:51 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	kaber@trash.net,
	davem@davemloft.net,
	vega@nebusec.ai,
	zzyy19904204639@163.com,
	weir@nebusec.ai
Subject: [PATCH nf 1/1] netfilter: conntrack: reject sequence adjustment for non-TCP
Date: Fri, 25 Dec 2026 17:24:37 +0800
Message-ID: <3f20a5aacdbd38db9cbba9e277d56626ff3385af.1798024634.git.zzyy19904204639@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798024634.git.zzyy19904204639@163.com>
References: <cover.1798024634.git.zzyy19904204639@163.com>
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

From: Darong Lu <zzyy19904204639@163.com>

Conntrack sequence adjustment stores TCP sequence and acknowledgment
number offsets. ctnetlink currently accepts sequence adjustment attributes
for all L4 protocols, and entries created through ctnetlink get the
sequence adjustment extension unconditionally.

Reject sequence adjustment attributes for non-TCP conntracks. Also make
the common adjustment routine ignore invalid state on non-TCP conntracks,
so it cannot treat another protocol's transport header as a TCP header.
Check the packet protocol as well: an ICMP skb can be attached to a TCP
conntrack during NFQUEUE reinjection, and must not be passed to the TCP
adjuster.

The helper refactoring series adds protocol and header checks around helper
dispatch, but the NFQUEUE reinjection path still reaches
nf_ct_seq_adjust() from nf_confirm_cthelper(). Keep both checks in the
shared adjustment routine so this path is covered as well.

Fixes: 13eae15a244b ("[NETFILTER]: ctnetlink: add support for NAT sequence adjustments")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Link: https://lore.kernel.org/all/20261203155812.8873-4-fw@strlen.de/
Link: https://lore.kernel.org/all/179553117043.3135.12759318924641866063@kernel.org/
Signed-off-by: Darong Lu <zzyy19904204639@163.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/netfilter/nf_conntrack_netlink.c |  6 +++++-
 net/netfilter/nf_conntrack_seqadj.c  | 14 +++++++++++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
index 30428d520e43..62e6ad7079d6 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -2080,9 +2080,13 @@ static int
 ctnetlink_change_seq_adj(struct nf_conn *ct,
 			 const struct nlattr * const cda[])
 {
-	struct nf_conn_seqadj *seqadj = nfct_seqadj(ct);
+	struct nf_conn_seqadj *seqadj;
 	int ret = 0;
 
+	if (nf_ct_protonum(ct) != IPPROTO_TCP)
+		return -EOPNOTSUPP;
+
+	seqadj = nfct_seqadj(ct);
 	if (!seqadj)
 		return 0;
 
diff --git a/net/netfilter/nf_conntrack_seqadj.c b/net/netfilter/nf_conntrack_seqadj.c
index b7b166a8ad58..55815af760e3 100644
--- a/net/netfilter/nf_conntrack_seqadj.c
+++ b/net/netfilter/nf_conntrack_seqadj.c
@@ -187,14 +187,22 @@ int nf_ct_seq_adjust(struct sk_buff *skb,
 		     struct nf_conn *ct, enum ip_conntrack_info ctinfo,
 		     unsigned int protoff)
 {
+	struct nf_conn_seqadj *seqadj;
+	struct nf_conntrack_tuple tuple;
 	enum ip_conntrack_dir dir = CTINFO2DIR(ctinfo);
-	struct tcphdr *tcph;
+	struct nf_ct_seqadj *this_way, *other_way;
 	__be32 newseq, newack;
+	struct tcphdr *tcph;
 	s32 seqoff, ackoff;
-	struct nf_conn_seqadj *seqadj = nfct_seqadj(ct);
-	struct nf_ct_seqadj *this_way, *other_way;
 	int res = 1;
 
+	if (nf_ct_protonum(ct) != IPPROTO_TCP ||
+	    !nf_ct_get_tuplepr(skb, skb_network_offset(skb),
+			       nf_ct_l3num(ct), nf_ct_net(ct), &tuple) ||
+	    tuple.dst.protonum != IPPROTO_TCP)
+		return 1;
+
+	seqadj = nfct_seqadj(ct);
 	if (!seqadj)
 		return 0;
 
-- 
2.53.0

