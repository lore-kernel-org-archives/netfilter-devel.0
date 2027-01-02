Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850981;
	b=bL7tsU4mRCUnbcgrRxUUu2CgmmxLDv5RFQB6quGZOciaFxhwPmsknKhCRx5OZRdtupUZ
	 OZz2FBYARaqxq3D/4uQEr+rymOZMZnwpTQcD8ZNoygMI+07I6ot5jGwNTthJ9m7K/v7O+
	 tB2YXT8glERUtTgiz6DGR7GzgmUmkVbzipLA3Nc5WcxCimoEDY2bjij7E8/htY+fecWg/
	 y8yzusCXSR/5SxSrNZ4SpeP50VYRkPba5rryr3/qmX0voM+AiIEYFrH4eK2BznYrtknjI
	 aPf4qMtXwujnw6bPiBvgSR0TBexNJVnMuPadZpFotHN86cMS+AhCvTI3XidtJjRk4Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850981;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwpgMxdHogmh23FpmcfmLA/heLGGebRUuqsiIfqiajs=;
	b=ZtORKgDu9kOrE8bZ9CiM9ceiGLPE57DzcIrL8EL2S7hEfG57gi1rYa3HHIYMcm/8T7Yc
	 BQ4Dpt0Mo7Cn74gW/dasHBucH9mCH0OyS75gm3tGfQjaJ1PnuK86dEdrc1AZr+qOsb42P
	 wPjwxv8APNPF/gSulZxB9djj2X0fgjbfTpud2UxiVWknzpjIORbZDRN82Z9Htf453tYXE
	 iJoHjiNn8onX7UWUvlQ0HN/aPrv+rspYM+DKmPotkRcXtdu31ehlRPjzJGJ0aWuEpbsbf
	 9SR50jIIDSXfPhvvIVAxPjfZIL4BHci0ZJPZ6NsE7v9xVNwi8BcRt222bYqsz11P0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=r1ch.net;
	spf=pass smtp.mailfrom=r1ch.net;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC7A606A683
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 00:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC7A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=r1ch.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=r1ch.net
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56bf0629c1so1469071166b.1
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 16:49:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798850980; x=1799455780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwpgMxdHogmh23FpmcfmLA/heLGGebRUuqsiIfqiajs=;
        b=0z2oEl5CNl7nwuttVhuNUQ6jxdXb1lVvuxRXl8zwzrb2nEt0zFLhlIDq0f94kz4Wck
         U98iOSxTfRJ/Ih+C8xw2U1Uq69f5rG805HrNVZyoPtLew4F6H1PESDvBy7d/r7pZCTwJ
         amrMNkA1aTpKNKpoDUPsp5tkADV2bmxQ363rqUWoWGXE2GlealqZHq8QmczdLOREccpl
         zoAZj2FSVWG0dEfDvom9Ije34d526qfJwYSVJJFKZBmf12TFeO0i34KwkM6H/zs1F0Vw
         3CUOOYD3KTYPMNoJVXqD9H/50fsFmJl3Pr0EfIWZh2LVZg2EtO/E39unn4yclOd4wE1E
         tDjA==
X-Gm-Message-State: AB4q+uHHYdHmyfh7DwxOuWJynS4LeH+UqfifMq1SOydeeT9Q8EzJ74BH
	ssAAKyWhYO/aG7W2QrguzwpZwD2zh9JsIR4HeQlfnOJpVaZlP2OYF6IEnuUR4t04xmu4KCNzuFS
	5gGqwahA=
X-Gm-Gg: AZFdTZfliNVyDYbn9it/k22rB9iyCbJbehj9DKm8Cu6FvlksrJfCLkLM2q5plbFJpOp
	ZHrS1mFLl/O0xQgyn+JTK9ErYF7r07RsGGD7MUUxS4+jaidHZOuX1RlOd+WMXHetJs6HjkPTvWr
	pSZvIk7lIRuh0K/Ty4CALDwM+1MSaDRcoZnCOuWslcR9mo48xSMu8N8W62lPo0KVCWdQV6I+c4K
	v1YXSXnGpRHYomnnTKIXlJoiUiQSkeXFtiDADjeiPUb91IDk7qF0paV5il0KcsvmAbEhJ6Q08oJ
	LLe4dEaSRDXQ/fxeUhgciNyDoOgf6Iuv8DgXBmAV/VZ1iGy31vhLzNJ5m5SFuCHdPmKbj73ctNF
	bDpy/peUo10kXKdyUfIm7yNoTnbPofqPNAevCtRyuyJ3DVeit4wC6VOcsm+RA3UXS4dhJhQdf1Q
	h0eXqL0ACh+tWV9mFaNF7gHNK/OtDCwT2/85x1fJxfxGKSvgyXEKHgbsu4s/TUNmx4IhsoQoN3f
	1ezFl250Fu0ZFt7rKEq2vAD7Qrn/azooCBAq2v9XDec7lDDW5MyBVrZ9KawDPdDYmZdxbWPQljE
	wa+pLwk3rdi5k5ncSqPM1jfF568Fn1NTjhK5gI2a7cN2xTbIpodtX3rKYpbwN39ie2h9Auf/Bn2
	WtMj4f/A+GJWwppg=
X-Received: by 2002:a17:906:7944:b0:c59:e5ad:4cae with SMTP id a640c23a62f3a-c59ea80ed0cmr2181095566b.18.1798850979950;
        Fri, 01 Jan 2027 16:49:39 -0800 (PST)
Received: from DESKTOP-0G40N41.localdomain (81-204-149-92.fixed.kpn.net. [81.204.149.92])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm1235493766b.30.2027.01.01.16.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:49:38 -0800 (PST)
From: Richard Stanway <linux@r1ch.net>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	linus.luessing@c0d3.blue,
	Richard Stanway <linux@r1ch.net>
Subject: [PATCH nf 2/3] netfilter: conntrack: do not track ICMPv6 MRD Terminations
Date: Sat,  2 Jan 2027 01:49:19 +0100
Message-ID: <20270102004920.441300-3-linux@r1ch.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102004920.441300-1-linux@r1ch.net>
References: <20270102004920.441300-1-linux@r1ch.net>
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

RFC 4286 defines three Multicast Router Discovery messages. Commit
4a3540a8bf3c ("netfilter: conntrack: fix ct-state for ICMPv6 Multicast
Router Discovery") made Advertisements and Solicitations UNTRACKED, but
left out Terminations (type 153). They are still INVALID.

Multicast routers send a Termination when they stop forwarding, so that
snooping switches can remove the router port without waiting for a
timeout. A bridge with br_netfilter enabled and a rule that drops INVALID
packets lets the Advertisements pass but discards the Termination.

Handle it like the other two messages. Like Solicitations, Terminations
are only 4 bytes long (RFC 4286, section 5.1).

Found by reading the RFC while fixing ICMPv6 MRD Solicitation handling,
with the help of an AI assistant (Claude), which also wrote this patch.

Confirmed on an unmodified kernel in a VM: such a bridge drops both the
4 byte Termination from the RFC and the 8 byte one that mrdisc sends on
exit. With this patch it forwards both. A 4 byte Termination with a bad
checksum is still INVALID and dropped. The net/netfilter selftests show
no change.

Fixes: 4a3540a8bf3c ("netfilter: conntrack: fix ct-state for ICMPv6 Multicast Router Discovery")
Signed-off-by: Richard Stanway <linux@r1ch.net>
---
 include/uapi/linux/icmpv6.h               |  1 +
 net/netfilter/nf_conntrack_proto_icmpv6.c | 11 +++++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/icmpv6.h b/include/uapi/linux/icmpv6.h
index 4eaab89e2..fe536bd4c 100644
--- a/include/uapi/linux/icmpv6.h
+++ b/include/uapi/linux/icmpv6.h
@@ -113,6 +113,7 @@ struct icmp6hdr {
 
 #define ICMPV6_MRDISC_ADV		151
 #define ICMPV6_MRDISC_SOL		152
+#define ICMPV6_MRDISC_TERM		153
 
 #define ICMPV6_MSG_MAX          255
 
diff --git a/net/netfilter/nf_conntrack_proto_icmpv6.c b/net/netfilter/nf_conntrack_proto_icmpv6.c
index a982393f0..b8e123360 100644
--- a/net/netfilter/nf_conntrack_proto_icmpv6.c
+++ b/net/netfilter/nf_conntrack_proto_icmpv6.c
@@ -64,7 +64,8 @@ static const u_int8_t noct_valid_new[] = {
 	[NDISC_NEIGHBOUR_ADVERTISEMENT - 130] = 1,
 	[ICMPV6_MLD2_REPORT - 130] = 1,
 	[ICMPV6_MRDISC_ADV - 130] = 1,
-	[ICMPV6_MRDISC_SOL - 130] = 1
+	[ICMPV6_MRDISC_SOL - 130] = 1,
+	[ICMPV6_MRDISC_TERM - 130] = 1
 };
 
 bool nf_conntrack_invert_icmpv6_tuple(struct nf_conntrack_tuple *tuple,
@@ -193,14 +194,16 @@ int nf_conntrack_icmpv6_error(struct nf_conn *tmpl,
 
 	icmp6h = skb_header_pointer(skb, dataoff, sizeof(_ih), &_ih);
 	if (icmp6h == NULL) {
-		/* Multicast Router Solicitations (RFC 4286) end after the
-		 * checksum.
+		/* Multicast Router Solicitations and Terminations (RFC 4286)
+		 * end after the checksum.
 		 */
 		icmp6h = skb_header_pointer(skb, dataoff,
 					    offsetof(struct icmp6hdr,
 						     icmp6_dataun),
 					    &_ih);
-		if (!icmp6h || icmp6h->icmp6_type != ICMPV6_MRDISC_SOL) {
+		if (!icmp6h ||
+		    (icmp6h->icmp6_type != ICMPV6_MRDISC_SOL &&
+		     icmp6h->icmp6_type != ICMPV6_MRDISC_TERM)) {
 			icmpv6_error_log(skb, state, "short packet");
 			return -NF_ACCEPT;
 		}
-- 
2.47.3

