Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535600;
	b=DD6kTJGn8GVcbehRgmh1mSWE02XJRmJ4d7maSQvQH7+0mF5rgbLe3/znF3GbB3180gJG
	 OR52FkrpDzGPhg6h5Am2EStbTLYjaePBa2vovD+WKzjVIqfxk3GtVLFJl3OV2HPn6W9cS
	 oI1HyRN7Q+aDtVmPP8sG/0L0Qj6D1Z3L8SiWPns6giuYaRYYzur9ziFkqetAM5WpGohuH
	 zlMiKkI2+2ze/sW6sUnV5F5mlmdC8y/RnJJbQINXzcuUmbBMRLAZ+hTIZCipSyZLWvpTY
	 FLY987WvjrIH2jgh+QHncPUhhEb0zk34ZZYgxJImr9l8iYDQMS+H3fD5+w6yAAijwWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535600;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stHJoGCU3+5LAkhQF1DzYyB0qq2egT1cy1qEg0fGz0I=;
	b=5MztiMWHgZe0Z/UDGRZmEs0JfTcoIVVpgd/hcf5+2EQP1myBrG8qESQf5P1j5kHYCx7E
	 XtH746IvyLupyfvSid8mAcuromAhLEgFKIjPGX2a7LgkFPp6WkdSfGopmRJwSIApogVzc
	 AiwbwL1oklRak3NzIKB/s75EdPh8DU+caJei6BPR9np8H8QYtjjkRh0qMm64KYtdKBmPO
	 uktKKnEb3jaDyKsZxYc74y2lM1XT9MRxgDRW0wYlWHWPu5D8XhCtHCdY0hztzUaV89Asr
	 jiUKbcpSaa8zj90zCr9XRY/VnAeLCkjWrhO6/45QQ5muxhCp32pik8mDpX7CMEYLP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=slENCU6L;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBEF4606A31F;
	Tue, 29 Dec 2026 09:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=slENCU6L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=slENCU6LKJgoZVB5E/y82150jJ29oxhuXEw86KMQaWxZ3z8RFFXBrHiwEra2yW3ZSdKPDQ7nG7OS/
	 EQXzh38Po2hAAiXcZl+jwdAfVVhT/0PLIr6y++UE1sY1gsoR+XgH60YuSS342QXsZG4FttEQlD9jYB
	 /PEkMo+RphfZrQg0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b3379acc61-833d9;
	Tue, 29 Dec 2026 17:13:17 +0800 (CST)
X-RM-TRANSID:2ee76b3379acc61-833d9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b3379aae08-693d5;
	Tue, 29 Dec 2026 17:13:17 +0800 (CST)
X-RM-TRANSID:2ee86b3379aae08-693d5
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
Subject: Re: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum
 alone under CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 17:13:12 +0800
Message-ID: <20261229091313.1523189-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-291110@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
 <sashiko-outbox-291110@kernel.org>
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
nf_nat_mangle_udp_packet()=0D
=0D
Agreed.  Under CHECKSUM_PARTIAL a zero checksum falls through to=0D
nf_nat_csum_recalc(), which calls inet_proto_csum_replace2(..., true) on=0D
the zero field.  v3 adds the site to this patch and gates on the=0D
checksum alone:=0D
=0D
	if (!udph->check)=0D
		return true;=0D
=0D
as for the other sites, since a valid UDP seed is never 0x0000.=0D
=0D
Commit message on the pre-patch behaviour=0D
=0D
Agreed.  Six of the seven sites pass pseudohdr =3D true and applied the=0D
seed formula to the zero field; only nf_flow_nat_port_udp(), which=0D
passes pseudohdr =3D false, skipped the update and left 0xffff.  The=0D
commit message now says that.=0D
=0D
gso_type load ordering=0D
=0D
Same as for patch 1: the pointer is compared against csum_start before=0D
skb_shinfo(skb)->gso_type is read.=0D


