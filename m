Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535605;
	b=EI7pxJUQ9qMFXrsxjykfBgHkmXyzPdYomW6E0bOMIdbDo+wuctqnrxFkZ9COlAPrNLvQ
	 uqxxZpz7mPmA8FHbQTKhuHWKRtKaPNH7zgONAtRRS0nnUvxzSBNtu6hqmYPnrBIO+gyDn
	 mOaQX3aCr7+fBoyZyMywQTeExu1jMFGZpCBH3mwHoACXeKYynzSgElQujscr3LKsEpbGl
	 1BUTcI3J71wxxKz08lbe+T7hLr9VZyGEry9ZtQwHywNHIstrKNeuCUF3E0v3H8u4z0Lho
	 SyLYa4EQ36HT7aiO/sTj5mc4U/HWU5nIvh7ZBbSOmEYlhJHkw5jVkGV+B8sDjcC3twA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535605;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=atrLCia0JqiZerrbGfeZNhDEUBeTAbfHMHjZ1GpI5KY=;
	b=Oe1Krh+oNd+UYL6mcvBK8nMxlLg4QJxiYxRaEovW6yrPtGtbnOQiHSxr7h1b4a/hTCi2
	 xWo0K7p9V26ci3JT3evJA5RbqjlQb8SjvvsKvTyB9wtC/VxoIIZf3lwQce54K8OTVCmXX
	 CavKA8/24PXiRkGrEjmUGwJD+oGYwsG+mLgGUXT2LZ8c3FbqpfEK/Sg0hEtP5KxZgHx2a
	 3egW6FiEIYGqcOlKJNkM3KcBOiuJKWyGLvSJkDIJ30XC+FTqlUOy/K+ve8+aZ1I/+8699
	 4mLFqmGCIvArqW4XwXJTxVxTu4O9W3Cbli6z5UGAASvPqQ0Cln2YMeeY7+5gjdC+zbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xgy1bafD;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 855FF606A335;
	Tue, 29 Dec 2026 09:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xgy1bafD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=xgy1bafDWklKk0wcxtk0o+R9gKxOlU/o2vdpqdriEnP3BufbtyzcfSsaYLNPdzVIDiMKjJAhEyt8w
	 hiNx/x56DvOXgBcEkpp+4h10+gCgK1mCoMcmluBnkiLci+4xWhuIvgFGu0nEXwJvgRgbxKac4HHEau
	 Chv+qd3+/rYG+toc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b3379b2954-4e139;
	Tue, 29 Dec 2026 17:13:23 +0800 (CST)
X-RM-TRANSID:2ee36b3379b2954-4e139
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b3379b0f39-6a4ce;
	Tue, 29 Dec 2026 17:13:23 +0800 (CST)
X-RM-TRANSID:2ee56b3379b0f39-6a4ce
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
Subject: Re: [PATCH RFC net-next v2 4/5] netfilter: nft_payload: fix L4 csum
 update for CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 17:13:17 +0800
Message-ID: <20261229091318.1523209-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-291111@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com>
 <sashiko-outbox-291111@kernel.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Thanks for the review.=0D
=0D
skb_copy_bits()=0D
=0D
Agreed, and v3 already removes it: skb_ensure_writable() is pulled up so=0D
both branches operate on a pointer into the linear head, which also=0D
drops skb_store_bits() from the other branch.=0D


