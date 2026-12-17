Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560482;
	b=5qWrCeGm0aJYNz4TYpGRcQ96hfn1KduaWPZdrbixsQiuvNT8Fq7sH/47aJoFU9mKNs0u
	 VNdekz9NOk9LjJFPLNvTRsMoUD14XwZLW33XmcjAJ6NiUBRniUCU+BBexLtltcxfbpd8K
	 O6Qia+IPAGFbuqyZLXnTPtEEWzFdh4YzrSN9W7HaUWYYiOIujTL2ugp1Ozf4HCBQ4AO2C
	 f4BuC+BZmsaMQp4llAwa+B4povL1G5UcmQuqqS9QuIloVF78QUQLDQBzDlKz7I6ic2E3Q
	 6JSHWYvxIyGDnZx+aEWfh/uIcJ7FeE9SCHnn0bp2fpQDOaRAUv1IcfwMgU9QRm9P0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560482;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQCyWl02RS3+cIYMntGYXFYtbn7qJHVvcoOHmGkvqSQ=;
	b=gQWHUctwz5tIB2fXdaneI4Wh6OU+/AhXBktHF+sSNjell9pA1UHuVmkXX+XHFYTFMZF4
	 8w1IWnP6W8jiovJw2ksexziqrPwBA2GMLdX99zvkjsjt9OYiO50tHvmfsZntl48ezKAiP
	 YlL1ZOo3TuwqA+EBunpUsMs6WiPD6itVp6DiYMkVkkSLDBc5muZ6GaVlzWk4nkhRp3KL6
	 E2ceVyDFct9We/A7qUcF8Ae4gxKXfHoy0VAQSOMlMj0b18lGwtmDBYAy7clPjGKxKcABx
	 tbvqQ5i0q+mu9xHnry310/FyRsIKyDlJ66gwSfMsorbN11P09kFVq5DtFk2dAy84UuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=g9LiiOCR;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77990606A31D;
	Fri, 18 Dec 2026 02:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77990606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=g9LiiOCR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=g9LiiOCRpTSXFW/8XLJo8xWV5e1nFLpOwe09nk0Me90v1Ixs0YgqFz4dhrHBLjMvqeSQfSyp4O87M
	 zv/yObC83+Z6KbWxKCEJPXMn8stw0EpfqhAdLlsZjIAmHCHyVpGqNMUtd7dDtbvx0MoRqMSIBv40ey
	 gWHhf3AtplHOy0GM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b24989be64-c1807;
	Fri, 18 Dec 2026 10:21:19 +0800 (CST)
X-RM-TRANSID:2ee86b24989be64-c1807
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b249891d30-ca915;
	Fri, 18 Dec 2026 10:21:19 +0800 (CST)
X-RM-TRANSID:2ee96b249891d30-ca915
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com,
	netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v5 2/2] netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath
Date: Thu, 17 Dec 2026 19:28:12 +0800
Message-ID: <20261217112812.303601-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216180216.937044-1-ralf@mandelbit.com>
References: <20261216180216.937044-1-ralf@mandelbit.com>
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

Hi Ralf,

thanks for the review.

Adopted: v6 gates the checksum update on uh->check alone instead of
(udph->check || CHECKSUM_PARTIAL), mirroring the !!hdr->check gate
of the classic path, exactly as you suggested.  The separate
lco && !udph->check check is dropped, it is subsumed by the new
gate.  This also fixes the GSO nocheck case you identified, which
v5 still corrupted.

I verified your seed argument and it holds mathematically, not
just practically: the GSO and non-offload branches write
~udp_v4_check() = fold16(pseudo-header sum) into the seed, and the
folded sum is at least proto + len = 25, so a literal zero seed is
unreachable.  The LCO branch writes the complemented complete
checksum and has the CSUM_MANGLED_0 protection for the
fold-to-0xffff case.  The gate is safe as-is.

And yes, once the CHECKSUM_PARTIAL assumption is fixed in the
helpers themselves (see my reply to 1/2), nf_flow_skb_lco() and
the temporary ip_summed flips in all three helpers can be dropped.

v6 incoming.



