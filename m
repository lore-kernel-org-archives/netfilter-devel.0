Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593376;
	b=yyVzOHC87lIqNRpqh0NT1KPKTto3NWgodJSpMX0VMVc+Q1kxCkilO+5Z7eq/NwItNc1e
	 5sBEmq9gU2dDkjQ33FHp/qtMB4Qo3/stMmc90Skld+5spdGgh3MkOdT5pjfYnGnWKUoTB
	 Ys+Tn7iB+K9FGPkbWAGhs6EHz3CtSuDv7NsGhGMEhCe44t890D4NlBB/VdUc5F35nkztu
	 uX/sdpmXX6nAcej8r6u9oyqLErFI0HrhppQRrocsIUHAwhP7xMkvvjJRuKdWIREKSqtwl
	 P/zwkNUGrPbu/Cy9eq1JA4LsTu7pWAKD4pbWXPctUM9mFFGGTD9F7cRDaHvBt+aVHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593376;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2Ighne8OpENWKb+mdO1XKuKVS4VLWGgXSZ2sCsGgyo=;
	b=w5GlQ3a+kl8jt6c+C+9iotIq2oXWsqTlLS6eEKwXcc6ppK2U1AK7qNc5IFcZD6jHbzo7
	 osz/u9ZV6jORLjDucr9XmN3kLSwZxTTRP5NrOIr3cDlqcL685gn8V19K9DZ7zuo4YcCOF
	 11/baPiHsfoJljDPNRmDcT3I6anZp/3mi+B1FpaUqnN2PZhVlNS2nA8+v2vp05UrzBvcf
	 UxrmpBUc2nhwaNHjMs/ctrT9WQP5K95zSiopCK/MWUHF3GeX82SIKQNb4bwi+iqYDPqhV
	 aEbivq5pE43CJEXahQCkxyBwTXsPo1Bz0BwnTh8/0xtDncChkamjFkgoGmcpJMKJLhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v6Rywwdv;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 501CF606A31F;
	Wed, 30 Dec 2026 01:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v6Rywwdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=v6RywwdvGs549TbQ0lLiZ7loQHM8hCaDwFCc/d0ZYS/OkP0J8pk6P/HST6stwuzu5k9BMb0hM1c9g
	 NWO0eKZeluSBdpyjiV4OosCRwu2qAUxYjz6O2Rx9iOlixJwWZWLWiSnlmdUUUCeBrG3WBavuUD8Zvd
	 5MytGjrHv8vd+YvU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b345b5affe-26ebc;
	Wed, 30 Dec 2026 09:16:11 +0800 (CST)
X-RM-TRANSID:2ee86b345b5affe-26ebc
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b345b52314-3179b;
	Wed, 30 Dec 2026 09:16:11 +0800 (CST)
X-RM-TRANSID:2ee46b345b52314-3179b
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v2] netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap
Date: Wed, 30 Dec 2026 09:16:01 +0800
Message-ID: <20261230011601.1614868-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179764440276.3147.15265745351576064161@kernel.org>
References: <179764440276.3147.15265745351576064161@kernel.org>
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

Hi,

thanks for the review. All findings are legitimate; here is how
they are addressed in v3.

[Medium] 32-bit wrap handling incomplete while max_t() is still here:

Confirmed.  On 32-bit a pre-wrap idle direction reports 0xffffxxxx
and the post-wrap active direction a small value, max_t(u64, ...)
picks the stale one, and the derived expiry lands in the past, so
the active hardware statistics are never credited.

v3 derives a candidate expiry per direction and compares it through
the signed nf_flow_timeout_delta() instead of the unsigned max.
Same-pattern note: flow_stats_update() merges lastused across block
callbacks with the same unsigned max; fixing that needs deciding
how drivers report lastused across the different domains, so it is
left for a separate follow-up.

[Medium] stale lastused older than ~2^31 jiffies aliases through the
u32 truncation:

Confirmed with the mlx5 update_counter_cache() path (it returns early
while the packet count does not move and keeps reporting the
creation jiffies).  v3 only accepts a candidate whose signed delta
lies in (0, timeout]; anything else cannot come from a real lastused
and is discarded, so the stats queueing gate cannot be pinned into
returning early and the idle flow is not kept alive for weeks.

[Low] 32-bit wrap timing in the commit message:

Correct, jiffies starts at INITIAL_JIFFIES (truncated to u32) on
32-bit too, so the first wrap is about 300 seconds after boot there
as well.  The commit message now says that.

[Low] zero lastused does not only mean a failed query:

Right, nfp_fl_ct_stats() returns success with used = 0 for a
CT_TYPE_NFT entry with no merged hardware rules.  The comment now
covers both cases (failed query, successful one with nothing
recorded).

[Pre-existing Low] flow->timeout plain access vs flow_offload_refresh():

v3 uses READ_ONCE()/WRITE_ONCE() around flow->timeout, matching
flow_offload_refresh().

v3 incoming.

pw-bot: cr



