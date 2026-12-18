Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622994;
	b=ngtaQw+79WP+dAupKQLvlIy3eFcYzFI5g7sy+ln8JV9vvop+IYspVmYqeD8txDfTGawP
	 D32tv1AWb81RCKu69P8Tz6LtHPsM47DgryUpphkP5KiWhVbRkoIHyQ32fZvbHuyf2iMjD
	 fGjt7Zt6e9yLzqCXurO8JzYb/HpYVFHe66NhJNW57AlNzDuvXPL+k/5mJFfVfmkfWx8mH
	 kNSqIGJ+dIeAiYOZW29TN/TBmLSLrSdVseFa+CwZhvsbGuPqqhCDqXRMX0YFcU++i1PCQ
	 xbFRgZsQz/nHyyF7XuEcIvT3+qXmcNRsCeyEbyEj7IqQpX2fYvHX1DV6KxuZkFUZyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gcBhyqiZ0o5YfTvVwZla8WSnYXysUFTPOEjIDa2bthU=;
	b=gxOShdIL/LgYUfDkILGndv8rpJzlYi/2x8JjNv6XmvJC4tZDaodsXroIlO18c0ums4EI
	 pRj2xB7c6reXzi9u6NIYWvcVXSlE6C0hfWNB4uFt8dLXyMELSaT5iEFgztXV5ft9W3RhC
	 sM0ybQdmV1+5GMUet0HMzR/GQ3Ka8hkqnS2OKuwd20wjlqajgu2nkzOPczc4QvbuoOx5v
	 adaoB7N64BpCIJrS2uqqJnpAuGnQtViM9nSh/X18pAOuh1z/qj586pxj573UbUsh/2k1a
	 PuuCquZjcwdOSmVWkJoteJ7oWWxkUL45ZVBotpKFAPJ0Fb9Qf8s3orddU3NFLMyISnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlescPdy;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D16606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 19:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlescPdy
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50aaad19fbso274347666b.0
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622992; x=1798227792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gcBhyqiZ0o5YfTvVwZla8WSnYXysUFTPOEjIDa2bthU=;
        b=zlescPdyPl082en0ZkNhaFPuaaT9iqdWSX7fguh7Ix+XA2LRDe5oRFBNcqWOiAgNNB
         aByG/g8+TDD9qA3fTRhXWtxGY+ZIGmoM8Wqbg7kTODzZ3w9rfW0TAwXjTVYOrdDbcGHF
         PGWtTd/q2eSJPqh8skA4DFoTaadmAXDUUKmkV/oP+OJpAlqJ4lbg35MFR9sXaEJvrwrS
         1TZ51eAImeiGyP69nlwQMAx/HhhVrg+o8BSIdMwp/cLaHBm1I/fuRp8hE6+bLdaBtZf0
         h0Pr/uo6iL1Ip3UrDhPZsQm1rb3kSXZRW4p3QPU1BCrrXGjfJh4VpUvyMMcWSPTUKeAq
         5H2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622992; x=1798227792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcBhyqiZ0o5YfTvVwZla8WSnYXysUFTPOEjIDa2bthU=;
        b=wmL/3eKq1yzPHVnMdBpJyQ+EJhBYAAv72e3OcbsNSDgS1In1m457GUX+awdGd5YVKj
         JM4D94qWWUQMAziKm7lp9h3nAnv2a0HFN9KRz4B/M2rybMr+UAxR4txUNRn8ZqBBshZe
         bYIqjzDu0JAzN+NoXUF7eJgA9wiaw2Sc2TShn3U3o0ZFRoLXFuuXmQfy33YXGoCGrxl3
         x4c7odL21/TkNhvW6KmdNjf+Whet9Ad8+wg+LPIQ6SogRB+h39ZPXUr27rGwA9W0jwLB
         YuO956ty3QNpiWRtRjrVrtw5eBIynybYje9EkwudkdCR3kvKoGPIr+yAR5D+6FU3DZe6
         I4wA==
X-Forwarded-Encrypted: i=1; AL+hErHClE70xVHW1b66lJS5UuaUKsYqWPGpRT/vRF/AhYGYjbV4DFzjbXXCnFKRrNrPl30QBrAEdfDPgDyvFYTleow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd55Fj3vxSCRyA1C3uS5v1uw9gntUA8fnUCl6NYHeGrbiI5j2L
	OFOOqJLdfLmdQ6RmFDNgu/ie+el0R0ihrn54pFDoqMsUsRq6lY7SIJUl
X-Gm-Gg: AZFdTZcJKd/MQvjqycDay39vC4o3bgIqdfs/ai63OZF8VfSOkPwJ65kT4Twb6Xd9VOU
	eWP89tKSV0lBklrfQiHHD7P7YjRibhOgTiClaUa0eYitlH6lugApYOKzg/I6cWRbdKwR49+EcVE
	q9L6jtC3AVJIR3GZL7DzVO2Xo0uHfegbXpmpryZGv5i3P12kfcb2iHgTXH+3QbcqBIzxF9wsx4z
	yAT+jGd/L1jhaRH11xHv6ji//IDF1K0P2sp10Q1dvtMRFYc9hUnD2H0ogpmGx3fJOSjmgLE/YCI
	m5gDEr0J6nFQB50jlR8tzb5vBUGPG+VFmJcc+40ubD4lUhnNVQgvqcN4lvZcfIT7wmmrMx2NI2R
	AQU0IVssz9aBUhhIXkFLvTSQMJwLdYd8uL8Du4A0QmnVFUzSN6/yETRdBXJiEotYCkjhIyaNZF9
	JNd5PzgOBcQPgLNBBF4og7sAKuLDVBs5zNuZ6BhjgcjweFa7kdwVfJCfE6Hg72TxCSyd3RVASjm
	lLPMY8JxD0i4Rw9O1daTY/uSAuRXYCSMTXDN3U0BGXJbmK9LaYZ55qgC1pRGG73+qqFFBAgkNCw
	Y37+5X3/T0loG+qf+i9RHkGHkN3bOX3UIzPGS6uANwsmQVcj00YY1PCRdg==
X-Received: by 2002:a17:907:d301:b0:c56:9574:13f8 with SMTP id a640c23a62f3a-c56bfc787bcmr278403666b.47.1797622992307;
        Fri, 18 Dec 2026 11:43:12 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.224])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf1fasm286215166b.52.2026.12.18.11.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:43:12 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf 1/2] netfilter: flowtable: clear IPS_OFFLOAD only once per flow
Date: Fri, 18 Dec 2026 19:42:44 +0000
Message-ID: <20261218194245.2895380-2-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218194245.2895380-1-matjss3346@gmail.com>
References: <20261218194245.2895380-1-matjss3346@gmail.com>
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

The gc calls flow_offload_teardown() for a flow with a stale dst on each
run until the flow is freed, also if it is torn down already. Each call
clears IPS_OFFLOAD in the conntrack entry. If the next packet has set up
a new flow in the meantime, the bit belongs to that one, and the
conntrack entry looks as if it was not offloaded.

Only clear the bit when the flow is torn down for the first time.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: edd51a233438 ("netfilter: flowtable: tear down flow entries with stale dst from GC")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
 net/netfilter/nf_flow_table_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..d18057c6c982 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -398,9 +398,14 @@ static void flow_offload_del(struct nf_flowtable *flow_table,
 
 void flow_offload_teardown(struct flow_offload *flow)
 {
+	/* The gc gets here again for a flow that is torn down already. Then the
+	 * bit may belong to the flow that has replaced it.
+	 */
+	if (test_and_set_bit(NF_FLOW_TEARDOWN, &flow->flags))
+		return;
+
 	clear_bit(IPS_OFFLOAD_BIT, &flow->ct->status);
-	if (!test_and_set_bit(NF_FLOW_TEARDOWN, &flow->flags))
-		flow_offload_fixup_ct(flow);
+	flow_offload_fixup_ct(flow);
 }
 EXPORT_SYMBOL_GPL(flow_offload_teardown);
 
-- 
2.47.3

