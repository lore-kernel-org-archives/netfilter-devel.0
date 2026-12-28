Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426256;
	b=45B9yUfbrqGJBEi9QM3fqSVe/fypsnFic0c57S1q7GFAiEEgGWR+NM5R0ADRDBH8GWZ5
	 DFBPlPvTi6gjEoVL4n9lQNbHlIShNUAUOzojO1ELMJEXtQ0C09JQcLIU6O9T0Pkgmmafc
	 NvpwKxxVLCTenEAMr/Tsv+/rBiqE8QAM3DFT9Hz7PxwhqR+sLWyoJHKLF2AEea8SiDaTu
	 +my1AHvuJjPrGNwZ/vKjUMNP38UItmcDijiaizO9CdsCHGqL1DKpPc8Xp0YJdYrFHqd7R
	 f/6SBHKBqFw5jDq96XflXfbofWMe9pKI1sbjv3kTQI42YFNo9WNkITtpS6/yBHcrnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426256;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/lLBxVXsrG/Bt5hqv3mRhurR9prD3bt3hmJyH9hjdII=;
	b=OT/vaOfGeTjJjHF58dF24ZMeK0NMywsdY+VQf5vdTyPEanbmla6j7pG3qvfjY9F21R3x
	 rUKQ4Hztkpdin6oBD9mppsK7jW68Jg8WIwpvxbQKoG8J8Htq9PIyp8PIM/20vClV/q+AI
	 NlmOYG7vcqMmGG8flZFlqLQuP7VAcNiD5aCetJHDo5JTft98rXilHq8u/lkXE5W/FaQCo
	 YyfbBDdf3dCxbvQ6FrfBfVLhRF4wTtcX3/nqEJbfu7YnNu9r7qsRDotEoC23NcstQdbNf
	 MUSwPB+SsnSxm6mey5mAat1hXVYRb5VTxHFCgXqAc+ZOFSe7jiBZ1dSotPrlS9fMXFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="EdyoqT/j";
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAC6B606A682;
	Mon, 28 Dec 2026 02:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC6B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=EdyoqT/j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=EdyoqT/jQ/OSXvlqAHwu1g3AUFO50fdkwF7oBl2ZRuyAb1CS7s3a0Uwx0ipaNkSRTvs27puro1bYp
	 WX+QT6HZhXMWPw9Bx1rw7A3mIOMl57vw9OsdTjRnlNGeJ7VrlWaEsNYfilujsGwkoXFEqtBegQUFdF
	 dzkdO+b0uhRVJQ/g=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b31ce8cbb9-752d2;
	Mon, 28 Dec 2026 10:50:53 +0800 (CST)
X-RM-TRANSID:2ee76b31ce8cbb9-752d2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31ce8a918-3238f;
	Mon, 28 Dec 2026 10:50:53 +0800 (CST)
X-RM-TRANSID:2ee36b31ce8a918-3238f
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	ralf@mandelbit.com,
	pablo@netfilter.org,
	fw@strlen.de,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Mon, 28 Dec 2026 10:50:45 +0800
Message-ID: <20261228025047.1313599-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-285864@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261222092050.523576-5-lvjunyu@cmss.chinamobile.com> <sashiko-outbox-285864@kernel.org>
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

Thanks for the review.  Both points are correct, and v2 of this patch
addresses them (sent as a reply to the v1 cover letter).

Commit log and comment

Agreed.  nft_payload_l4csum_offset() calls nft_payload_udp_checksum()
before checking skb->ip_summed and returns early when uh->check is
zero, so a disabled UDP checksum never reaches
nft_payload_l4csum_update().  The v2 commit message now states that,
and the comment no longer claims that nocheck tunnels are handled here.

Missing CSUM_MANGLED_0

Agreed.  In the CHECKSUM_PARTIAL branch the helper updates a complete
checksum in place and can fold it to 0x0000.  v2 now writes
CSUM_MANGLED_0 when the result is zero and skb_csum_is_seed() reports
that the field is not a pseudo-header seed.  A zero seed is legitimate
and must not be mangled.  This matches nft_csum_replace() in the
non-PARTIAL branch, which already has the same if (*sum == 0)
conversion.


