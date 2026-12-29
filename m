Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535568;
	b=CT3ax8vi75JTai3CkcltRWVrnHfMVIM8F0gRWz1q6157lBzOgqDF+gWCATzFSFSAi3ZS
	 ePtL6F9BU14WAvdFbsF7iSJGy1OvloyW9VVPr8nkXxXEs8aMVPsMYRxrNpmFEK3pqJunD
	 bOsAvtbTMxpZzs82p/6e3pfBmm/Lm1Kx/+Ms+ONfliLREsgF+6fNJaOCKn/ND1NqJU3as
	 nYA8cAIMZWNAwgJxIIYLGXLm5Cb6pj8eAK/yoOREbj4IbgFh7AboHZ/xsHaHVBkmVzIDu
	 xqWKDH+zLgB5hvC5SqWFnZ+zHmJR0e7b5n6sRx7pbqKZr+qUFcHOF987jJcd/Ijd+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535568;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sU+HjaLSwbql4eiTeYEB8tl/uq2L5RXXWjnYMTeGikU=;
	b=exIqRJm9jz7+9kL/0T8B0aovc3TTaSHHVbGPwNvxHbppbl6m++EEuOv2o/KlKRVU9Hap
	 f4RoiMVc6bVl3eqCYJuhkS0k4M4vYKA1CvMXkokYWDSBW6WCwCoKOTY177/DEcaugaUPF
	 OaNxrNnAuiFjmFS6pfkRabFV1alEmuUPMgqUi3tUJDa/BMaccHQzUEIzj6p502jHgx9xf
	 /P2K4BjaazzoS9smS8ANG1sKICWnZkzB813YUULk9fmUc+fj9uCN0ypsVf6S8j4samdKD
	 P+UBmrSYUYFz/oLpRlZRgAaXFt0I/OShLjBEQhs2o8nV8I6sLFQ1z6M0qONuGyRGlXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JTiheKpr;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5834A606A335;
	Tue, 29 Dec 2026 09:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5834A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JTiheKpr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=JTiheKpraqYfugsNceeQeGNspHVm1JonsC8P1NyNRE4NgTnC4zRNLemfSwyYU6d7wUFWRkvZmQBy2
	 ameYAPuukdHWfQY4zf9j/uAZuoxue5k2bb830Wx5INfLH5/or5jPk+la2awbyA4eyzsHWXNjq8Y8LI
	 qfymwfcfaxahMYyQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b3379867e0-be574;
	Tue, 29 Dec 2026 17:12:40 +0800 (CST)
X-RM-TRANSID:2ee26b3379867e0-be574
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b337984e99-75496;
	Tue, 29 Dec 2026 17:12:39 +0800 (CST)
X-RM-TRANSID:2ee66b337984e99-75496
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next v2 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Tue, 29 Dec 2026 17:12:28 +0800
Message-ID: <20261229091234.1523066-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145236.661743-1-ralf@mandelbit.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com> <20261228145236.661743-1-ralf@mandelbit.com>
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

Thanks for the detailed review.  All points are correct, and v3 addresses
them in patch 1:

- skb_csum_is_seed() now takes (skb, sum).

- It checks skb->ip_summed != CHECKSUM_PARTIAL before touching
  csum_start/csum_offset.  You are right that those share a union with
  skb->csum, so computing a pointer from them on CHECKSUM_NONE or
  CHECKSUM_COMPLETE is formally UB and can read uninitialised memory under
  KMSAN.

- gso_type is now read only in the return statement, so the common
  non-CHECKSUM_PARTIAL and non-encapsulated paths do not load shinfo.

- The comparison is done on (const unsigned char *) pointers: comparing
  them as bytes avoids casting a field address to a more strictly
  aligned __sum16 pointer.

- All three helpers now use if (!skb_csum_is_seed(skb, sum)) in place of
  if (skb->ip_summed != CHECKSUM_PARTIAL).  That collapses the two
  CHECKSUM_PARTIAL branches into the pre-existing non-PARTIAL branch, so
  replace4 and replace_by_diff become one-line condition changes and
  replace16 loses its duplicated seed/complete branches and comments.  The
  seed rule and caller contract on zero UDP checksums now live in the
  kernel-doc of skb_csum_is_seed().

v3 is sent as a reply to the v1 cover letter.

Thanks again,
Lvjunyu


