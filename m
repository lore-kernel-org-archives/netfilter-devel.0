Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580168;
	b=MMyrJ9HQxFEYfxHLbppfahPqe6Jo7PhUH7/lLj+dLd9eEWRAaPMDx29BVT35dOxhpCx4
	 yaZexRAZkBG1GFrieRNanceAn63dw8hT50jcwHzrNW8ghrqF3R8erZlcjANSDQbBtDz/L
	 NSvpaPLLJDurUNhampns6FI9xaHVgr/NcAElZ9UJ/TSyKZLmuOC6kIaIr1qGsjk03riEQ
	 4ce+1BivBe+GbHGthujOkuSe31W1bNmZu4UkEgKHuK+snaHdzXSWoOM14i64UTAXMxW6F
	 ntcKQ0ic/zN1hFoZFRXKvCpPcnZRWVyuiCuFeSMRuSd71rv+2DOL/U1Qd/1Fh4Id/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580168;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=yOTsvUi6rRmnii8R2oq8aqXM21DUNZZNOgHSF3zaFCQ=;
	b=kkiW/VFMEhUk9MiTdvczUB672xuQA/zUFIb4wOR86vuhfO0GFp1iyX4v1tYUAH+uTSxm
	 vDhtqiGbEsOW+4uQ5yV5mqgzeSilwQp7cI5ZiItyyvEk9ouSHDl1syQkkJHxuk1RUVKKO
	 Nf8z1XjBW8EqBYUNVJ19pEXC8nl6CJrWrxVY55wr7eqSDuoycBsAHfpnnEIGoybc8Z7XR
	 hdludl5HlS2W6npIKkxNGhd1RBcj3zub/dk3saDQXoR3Qdtsef95rSPxNqv8Yh9bSKKKZ
	 6xKl3OMymgoy0uIO0/uRmR15lqXf0Qo4up6WuC9z5hMsoyLI2eW+/BPDoKVEoxrrFuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V3r5DDIp;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89A7606A32D;
	Fri, 18 Dec 2026 07:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V3r5DDIp
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jrKYB2HkwzFqWc;
	Fri, 18 Dec 2026 08:49:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797580158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yOTsvUi6rRmnii8R2oq8aqXM21DUNZZNOgHSF3zaFCQ=;
	b=V3r5DDIp+VSYWitg9DGX9ehK43ZBvtYiIblsRqIj2saBiHfQ0c3DBaJ/FHA3Bf/teN1o5W
	2+z8AsQwjXklRXeeswfZPi8yNqbgD0/Xzlr9IhtmJvc3mhSsW63vmp6vsslM3xQbkykrM8
	rsBy1e/QiNUqPI/6xpmk9tj8tJt2WJBHr+rP/8CF5xQHuDtTKfuz/QNG3rnG5h8v2jVoIo
	8XHCimg0kTnJqX1ZG89JvqkTwvToYfHtX506aDZbWNfiqCIBwRczPP15L06dz/e4srUNjx
	M5aFCuYZ7HVDk9+sHN1CU1T91zw5VNy1BpYSjezpTky8YOCGV6g30AJfrGZXkA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org
Subject: Re: [PATCH v6 0/2] netfilter: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Fri, 18 Dec 2026 08:49:10 +0100
Message-ID: <20261218074911.62758-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217112931.303806-1-lvjunyu@cmss.chinamobile.com>
References: <20261217112931.303806-1-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jrKYB2HkwzFqWc

On Thu, 17 Dec 2026 19:29:29 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> The CHECKSUM_PARTIAL seed assumption in inet_proto_csum_replace*()
> itself is the underlying root cause shared by all the callers; a
> net/core fix covering every user is being pursued separately, this
> series keeps the fixes local to the netfilter callers until that
> lands.

FWIW I think that is the right fix (please Cc me on that patch when you
send it), unlike the current series: landing a temporary
ip_summed-flipping workaround into netfilter + stable knowing that the
proper fix is on the way creates unnecessary churn. The blamed commit is
10 years old, so waiting for a few revisions on net/core shouldn't hurt.

However, I'm not a maintainer so I won't block on this.

A couple of points you might want to consider for v7:
- __udp_manip_pkt and nf_flow_skb_lco can already use the ordering I
  suggested in v5 to avoid loading skb_shinfo in the common case;
- your SoB tag landed after --- in both patches, so git am will drop it.

Regards,

-- 
Ralf Lici
Mandelbit Srl
