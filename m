Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392384;
	b=3JmoAm+vpBkykz8UAsOGlDm18oD+KFf8i2LaHSxNvi0bCBdYwcqJxl1RTz+K6LYUIFuw
	 WohApkHN3V7/FwqgPhl27orHdU4w7Pb5N4bGfe8iI7RJ3U8+//TwJR1clOTTGwidIJl3Z
	 ca3OY+/z6tD5kQsSjQXZ6WAmpHbm5DMZXNUubfU8p7i4TzmIVozjhJJp62WZg9VVzUAi4
	 zMnEM+9t+3MB6jLg5HsAvzbDtw9FheP0Wgy6fY0/2kY389NU5JLnboAsZgsMcc9XyUvxc
	 32O+ghpdzriUciGterv9TS+VA2SYYMs2cfyuFJ9C9Ne1vUiz1tUot2yQL4bc66QL8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g4JeFZNVgd+rVTz/nBrFroDvQtjh5NUsYrJHZAjyLQc=;
	b=nuYk38lunIAB50cwU5O4ZHBjmYefigTCuAgD/A0Cc1kkEVGIYU3HkrlxUepRmnSLu42y
	 M18AS2qZI9u5dQKzuyremAxxOUAVrhHSKo4dmP3enc/PM55Yl67XC1L1J2gJH1OcI+Jc3
	 paqjPJBe6EaIKQfyLqrEiN/rhux2Arr3iMR6M+SgsH6RIRv/mgSzTfjuPChaLlMWeBcFX
	 SaSNpgM+Ik9unURHHjJ+N4qbXANFNyGPR7N++DA9pnaIKCYOWnJYoHczqIx/jjGq9mMAz
	 RhkFuX3RQKA88eRiZ06KnFp078FF6TkvqOnQxtXV8GU1EmsRLdu7XoervouJb/YTSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PybWGzIy;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B802606A31D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 03:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B802606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PybWGzIy
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so1979118eec.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392383; x=1797997183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g4JeFZNVgd+rVTz/nBrFroDvQtjh5NUsYrJHZAjyLQc=;
        b=PybWGzIyRdmB0sDHD1rRiCY5qj3Lkj1IPZjo7NIRzl8qvPtP2Fc4yAd+awXvnCeVYC
         HP3qc4Y8Lvxclc+kOfrtOark7z6Mqt37F5kSyR61nge5MQnKZ0fPCpkjGxXSwTPkDZ1g
         1cK20gEiG9T3vygrgKN+yLsww/lnCvXVHRgtaIuRs2WBUapJw8ErW88oYDkiKay/Rit5
         LbKUn0ihyQvzIwTUQSG6BS5YwgC7geM0UEHwvhh1Lkof9Rn6J6HCEVTJNV46MdRUWvJC
         GEfdFhdHssMM6QofjqO6ls7rCWSF/alqy0cWbVCSRt7grgABme3ikXMs0/u4GRtx/Gxz
         Bf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392383; x=1797997183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g4JeFZNVgd+rVTz/nBrFroDvQtjh5NUsYrJHZAjyLQc=;
        b=jMEHRcAkxXPNWcrB9YMjbDEpg7mD2lcEefAx/KkfDgWKLcQ0jf2eHhsKMBVNfCrJWi
         8dsIVJoXodUabQb6sGHe/IcMN0LyHFBBCyiIByeDuvA71jP9r1HmD2/smNYKxV7/pSBT
         I7uHa/3MrdBdPGlPlpQ5pxpSHJrI5TIkDuakY/ZKMoYqmRcb4oxBcICH3PRMo4Ek71An
         lwH348RnoJmIXBHcdjz8Pi/NUUt0kDTUxHKdGJKZ1ERChVS1TAIQOjXZn1B8WEdvujtw
         smpsjYQT/t1DqFx0fBRvdPD/l253UUvzS6hwfVttKXiIya0Pny11brYaxO5Hm9rcdpsi
         NJYw==
X-Gm-Message-State: AB4q+uGhQ4nTJ5uWdNWs880H81R6eBCNFg7kxKyp5TKqBTavWJpczXL0
	RmlILlguaCheDdkXikhZe0iQevqSs/hnZRb9FbYAV9hERaTT+iKqplwBP/+4iUteshA=
X-Gm-Gg: AZFdTZdKZ8CrqqOBFT4KhRApNu5l8Deqf+LQ1bATAonSV+vjfj7Y2khXqhgxBDFPALD
	dly+ErVOKHuVC2+DGR0fva8/4nuyhbh//EdvMDm/g6nO7YIR6O+5tbxM/7ZLm5lmOE72CnFWw8n
	BnpUD5KL5pNjPYGL6PcnJVWZqF51KzqC8dqsxK8HFSfe6WXAonoCWZ2wXruzJtLD0cXhGqmfd1N
	NfIpHuN96GVzR++G11l80EuhXzUH4WtXGw67QQBFP1zKmR3UwoYzoPV5KPdnu+mYDt2Sf0uEdTM
	FHye1GrVouYgH6skJJH/wqGbdGls6NfjxxZSjtdJu6hARFugGCIU38sMvhMJunAzeCLtvgbRfVE
	4DSNVg1v8bn6m2eraM+v8PFQJr2aXpBOcDABw9qVn7rYnhIeWOIXfD1CbnxHZujBQfxgJZtfAsi
	PsadJJkijuCrlIfPMfWxrOG+WgC4GhgZ7sUWCPfbJpgTke0+F/rX/W/mutWWo918d1PCYb/EdTu
	Ff2lrXiLNaZ+jtqOZOA2sqBy/xdCd4N8QyviNl+gxCQeVsCcXjP0wKi8YumdHAF5zOIMQk5gUE9
	5dpoQdawcPR7pGNJthgmie0IwDDkrmdYkvPoGwAd5V9I1fnKmVzM19cD3BIvuFx4u/0=
X-Received: by 2002:a05:7300:7313:b0:38a:36b7:a2b9 with SMTP id 5a478bee46e88-38a53f8f20amr2000714eec.9.1797392382940;
        Tue, 15 Dec 2026 19:39:42 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm3928405eec.19.2026.12.15.19.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:39:42 -0800 (PST)
From: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	katrina.xiaorz@gmail.com
Subject: [PATCH nf v3] netfilter: nf_nat_sip: handle -EALREADY when picking media ports
Date: Wed, 16 Dec 2026 10:39:29 +0700
Message-Id: <20261216033929.3746020-1-quan.nn24022000@gmail.com>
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
expectations. It tries the next pair on -EBUSY and drops the packet on
any other error.

An identical expectation of another class or another master conntrack
used to result in -EBUSY, but is now reported as -EALREADY. Only the
code path without NAT was changed to handle this. With NAT, the second
of two phones that use the same RTP port with the same server cannot
make a call:

  phone A  INVITE, m=audio 4000  -> expect 4000/4001, forwarded
  phone B  INVITE, m=audio 4000  -> -EALREADY, dropped

An SDP message that uses one port for two media types is dropped, too.

On -EALREADY, check where the existing expectation forwards to:

 - Another endpoint: the port is taken, try the next pair.

 - The same endpoint, e.g. two media types on one port, a dialog that
   moved to another conntrack, or the SDP of a server that is not NATed:
   keep the port and share the expectation, as it is done without NAT.
   The media stream already uses this port, so the SDP must not announce
   another one.

Limit the search to 128 pairs, like nf_nat_exp_find_port(), because each
attempt takes nf_conntrack_expect_lock. Keep it linear, so that a phone
whose port was changed before finds its own expectation again.

The bug was found and the fix was written with the help of an LLM. It
was then reproduced with three Asterisk 21 instances on User Mode Linux,
two phones behind a masquerading router with "-j CT --helper sip" and one
server, with both phones set to RTP port 4000. This was not tested on a
real device. Without this change, the INVITE of the second phone is
dropped, both on nf/main and on the 6.6 based kernel of a CPE that enables
the SIP helper by default on some models:

  helper sip dropping packet: all ports in use for SDP media

With this change on nf/main, both calls have audio in both directions.
The shared port cases and the limit were tested with a script that sends
SIP and media packets.

Fixes: 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP expectations")
Fixes: 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation clash")
Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
---
v3: - limit the number of attempts (Florian, sashiko)
    - do not change the port if the existing expectation forwards to the
      same endpoint. v2 also changed the port of the server and of a
      second media type on the same port, which broke media (sashiko)
    - NF_CT_EXP_F_SKIP_MASTER is kept, it is needed to tell an identical
      expectation from a clash
    - describe how the bug was found and tested (Pablo, Florian)
v2: fix the email address in the Signed-off-by line, no code change

 net/netfilter/nf_nat_sip.c | 42 +++++++++++++++++++++++++++++++++++---
 1 file changed, 39 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
index 8c412bcf6cff..4ce4d420f356 100644
--- a/net/netfilter/nf_nat_sip.c
+++ b/net/netfilter/nf_nat_sip.c
@@ -586,6 +586,41 @@ static unsigned int nf_nat_sdp_session(struct sk_buff *skb, unsigned int protoff
 	return mangle_content_len(skb, protoff, dataoff, dptr, datalen);
 }
 
+/* An identical expectation of another master or class can be shared if it
+ * forwards to the same endpoint.
+ */
+static bool nf_nat_sdp_can_share(const struct nf_conn *ct,
+				 const struct nf_conntrack_expect *exp)
+{
+	const struct nf_conntrack_expect *i;
+
+	i = __nf_ct_expect_find(nf_ct_net(ct), nf_ct_zone(ct), &exp->tuple);
+
+	return !i || (nf_inet_addr_cmp(&i->saved_addr, &exp->saved_addr) &&
+		      i->saved_proto.all == exp->saved_proto.all);
+}
+
+static int nf_nat_sdp_share_pair(const struct nf_conn *ct,
+				 struct nf_conntrack_expect *pair[])
+{
+	int i, ret;
+
+	if (!nf_nat_sdp_can_share(ct, pair[0]) ||
+	    !nf_nat_sdp_can_share(ct, pair[1]))
+		return -EBUSY;
+
+	for (i = 0; i < 2; i++) {
+		ret = nf_ct_expect_related(pair[i], NF_CT_EXP_F_SKIP_MASTER);
+		if (ret < 0 && ret != -EALREADY) {
+			if (i == 1)
+				nf_ct_unexpect_related(pair[0]);
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
 /* So, this packet has hit the connection tracking matching code.
    Mangle it, and change the expectation to match the new version. */
 static unsigned int nf_nat_sdp_media(struct sk_buff *skb, unsigned int protoff,
@@ -598,6 +633,7 @@ static unsigned int nf_nat_sdp_media(struct sk_buff *skb, unsigned int protoff,
 				     union nf_inet_addr *rtp_addr)
 {
 	struct nf_conntrack_expect *rtp_pair[2] = { rtp_exp, rtcp_exp };
+	unsigned int attempts_left = 128;
 	enum ip_conntrack_info ctinfo;
 	struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
 	enum ip_conntrack_dir dir = CTINFO2DIR(ctinfo);
@@ -632,11 +668,11 @@ static unsigned int nf_nat_sdp_media(struct sk_buff *skb, unsigned int protoff,
 
 		ret = nf_ct_expect_related_pair(rtp_pair,
 						NF_CT_EXP_F_SKIP_MASTER);
+		if (ret == -EALREADY)
+			ret = nf_nat_sdp_share_pair(ct, rtp_pair);
 		if (ret == 0)
 			break;
-		else if (ret == -EBUSY)
-			continue;
-		else if (ret < 0) {
+		if (ret != -EBUSY || --attempts_left == 0) {
 			port = 0;
 			break;
 		}

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.25.1

