Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530196;
	b=kVSqNF6XpgkyvJbvpS9cTWc7dASZqztJRXqe5p0ZJu3l9O+FSC8XaN/UkablJZWAKz+k
	 v953lisXvIznfz5VhceTRFIt0CAQZNUTMHo+dIkoEFTFh9YEaF71Tzi2aPVgIegYWTocP
	 wETkAMxSEg5ohaM1TAHmAiv5rLM6k6Wae6oVH+CGg0uUxgY0P+YAzjVW9ZjoGiw8lZ3fD
	 xx34uQg75NFKOHDR2S2WvFZDgIf8q+Sqef5T7shD8dTMk4IV7PsP2qSLNrvJYdWgk36X1
	 nS8UXOu8gSCes3b2oTwwRNyfGqKN8c5Et2S5Aj45t6UP7OyDi+KhpjO+aPmYelVvNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530196;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=pJESZO2qKOYfVMurEqhASK8wo3Hd6LAAXfuI0rbsUfo=;
	b=OICYXQ6LpL71uCRp1E4s9+CyIpEsHe7Su8vu0zIn+CH0E8uKmHgtVk4AuZMSTHuJaPfQ
	 z84PBe0AE2jPEnaaoiY5HyldwxW2c/mGoCLIqlYaXFUOvHm2MCt/CkSiPiBFMky0Y1s98
	 m/09Br2QaAhLGlfrUZHG01n1rVJpUAFS7GSuZhcozbfJ9G7RfdGJ68RqKnFAuFVQe56t0
	 H9Jz1t0fIet2wxtVMJ+ZOZVPlVPbww0l7A3o4YMojOo3/qQyH1/lVH1aP49MwhOFfg9BM
	 5y/mBX3m1one+ku186ShPA9vFk7aOSjp27umzQJpDkjTdz0u2R/kvslE5jb+X8j345w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W0vGf3w4;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81425606A331
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81425606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W0vGf3w4
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so488020b3a.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:56:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530195; x=1798134995;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pJESZO2qKOYfVMurEqhASK8wo3Hd6LAAXfuI0rbsUfo=;
        b=JBLswXwJz9f3vTX2K7K1WgiGL7J0sgDm9FAyQ32zDNmMlpiK+2QYy0jihXYSieNFgZ
         faPHrNOJaRHAYjVq5N2BmRQg2oDgjEFftxf89gLmN8Ux3KhZ7OPYodYsdSaHhElopn/8
         Korm7NecH8BECoAs9KAbg+iNejxViqg+wbz00GeYR/FGbr1VkF13cnMJr6mt/pLcXDtm
         4npnjVH/ew+8ooijmamxo+KCB9ysi2o5pCbWIEoFW5+I4W0+JcHT3cD7iJX0B80hp4/V
         pC8s7+Y+kyWEfXAXRPgDRuUwtz1fy37NVWCro/ODhOGkmQRnvQVSENMToxghvZSn2NLN
         CsRg==
X-Gm-Message-State: AB4q+uEGJakoW5byTusrs5q5tD+BJzIhMA42EqNKnr+SBrp9P9jGC0k0
	qnvNdPeaC2S5D0EpccQPnBMTYbCoWEl2VC7hwrFe5Mcw1xnHPhvTK8SJ3NAdfm74NOlq7RPMIDq
	vZ8tMV5K+ii0Oq5bWAGepqXJqf88nOFVwJUrHSZlKf8IM0datvlL4kyCIQoWZhngGySqWM5LSJS
	1+gdXfOhh4UHCEU/IPTwZG3okVfUMvnZeI3s03WRWcshPrjkbiCQQSBhBL1C/3LZQRIbM2VMX7q
	sW1sPQKcGx+rl3MOg/1uBPC3S7C
X-Gm-Gg: AZFdTZfZuAAK9NpNHUXD6ZIs60OCRdH8qRWRknjAUuW/ck9jLLC3fQh8HlC9v7xIqX6
	W2IEaVN9TtfnWgLPDrOCytx/XYci1QlwUjO13d5MJupkLsgW85vOMj5yE9GWh6q5ZhjkBxeQ3Sx
	W2Ens44fsGbnrZZcvesbD3fYsk8VjwOxqNK2dIw4TT656fxb8eLluKmg1RmytK4goCxCyhBwdso
	ormzThJOPzQpydlCQsFJrBZFyxBu0DG4Pjwni6waMmXRXKQEM8CFcE83GXxDA2k+R4Jig0cvjS+
	iTRu/MfUyqt6hCsKaw54AOZ+Qr8w5H61AMyPMDJG1q/LCNU2NxfmNrewqMQkNoajkzL69BaPOf/
	N8BOrMaofB4YMKEw0s5Hbjj7SAK+N0kntSObf0wsgOEuCjsRTijV1tEPvmx9IYziWWeQK8Xogtm
	+ekibau+f+M8n8DIsR1WlsEGD5N+a0TXHXalRzQwDD8WMuxqIyOA8=
X-Received: by 2002:a17:90b:4e8b:b0:3b9:4b96:93a2 with SMTP id 98e67ed59e1d1-3b9701e9096mr2087893a91.56.1797530194705;
        Thu, 17 Dec 2026 09:56:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9893a30fasm49752a91.1.2026.12.17.09.56.34
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:56:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so232316585a.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797530193; x=1798134993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJESZO2qKOYfVMurEqhASK8wo3Hd6LAAXfuI0rbsUfo=;
        b=W0vGf3w4QMb8+vDswVnpNY9fUa6TXtoH+BMxMUI0QJoyHXA5RzAnRg9ZEXpFtqD2BM
         v1DYa7oxHPK2vsXG2lJ8GiJdPsS8G01I/j5GG4CAx46/hT+1QaP1nLg16zdgRyhAGM8J
         s+MWdpkgMrMHSoyq3jPDIDAAGaWMcYi/jqrMA=
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr482451685a.35.1797530193613;
        Thu, 17 Dec 2026 09:56:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr482448085a.35.1797530193112;
        Thu, 17 Dec 2026 09:56:33 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm469356385a.8.2026.12.17.09.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:56:32 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netfilter-devel@vger.kernel.org
Cc: netdev@vger.kernel.org,
	anand.gore@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org (open list:NETFILTER)
Subject: [PATCH nf-next v2] netfilter: nf_conntrack_sip: flush expectations on matching CANCEL
Date: Thu, 17 Dec 2026 09:56:27 -0800
Message-ID: <20261217175628.2403128-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A CANCEL for a pending INVITE normally results in a 487 response, which
process_invite_response() uses to flush the media expectations when
CSeq matches invite_cseq. If that 487 does not traverse the conntrack,
the expectations created from the INVITE's SDP stay until they time out.

Handle CANCEL requests and flush the media expectations only when the
CANCEL CSeq number equals ct_sip_info->invite_cseq (RFC 3261 section
9.1), as the response handlers do. A CANCEL that does not match, such as
one for another transaction on a shared conntrack, leaves expectations
untouched. Note that flush_expectations() removes all media expectations
on the master conntrack, not only those of the cancelled INVITE.

Since CANCEL now has a handler, process_sip_request() parses its CSeq
header, and a CANCEL with a missing or non-numeric CSeq is dropped like
the other handled methods.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- Add process_cancel_request() with an invite_cseq check instead of
  reusing process_bye_request()
- Rewrite the commit message

v1: https://lore.kernel.org/all/2b91c026-1fdc-4ded-b2c2-eb2a6dc39956@broadcom.com/

 net/netfilter/nf_conntrack_sip.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..0f0cf4895a69 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -1316,6 +1316,21 @@ static int process_bye_request(struct sk_buff *skb, unsigned int protoff,
 	return NF_ACCEPT;
 }
 
+static int process_cancel_request(struct sk_buff *skb, unsigned int protoff,
+				  unsigned int dataoff,
+				  const char **dptr, unsigned int *datalen,
+				  unsigned int cseq)
+{
+	enum ip_conntrack_info ctinfo;
+	struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
+	struct nf_ct_sip_master *ct_sip_info = nfct_help_data(ct);
+
+	/* RFC 3261 9.1: the CANCEL CSeq number matches the cancelled request */
+	if (ct_sip_info->invite_cseq == cseq)
+		flush_expectations(ct, true);
+	return NF_ACCEPT;
+}
+
 /* Parse a REGISTER request and create a permanent expectation for incoming
  * signalling connections. The expectation is marked inactive and is activated
  * when receiving a response indicating success from the registrar.
@@ -1516,6 +1531,7 @@ static const struct sip_handler sip_handlers[] = {
 	SIP_HANDLER("ACK", process_sdp, NULL),
 	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
 	SIP_HANDLER("BYE", process_bye_request, NULL),
+	SIP_HANDLER("CANCEL", process_cancel_request, NULL),
 	SIP_HANDLER("REGISTER", process_register_request, process_register_response),
 };
 
-- 
2.56.1

