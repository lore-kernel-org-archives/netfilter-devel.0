Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931242;
	b=YS31b9OXw4sUMRqLN7ZnN1q2RnBvXRFeSbmN0oKX3iBQw0IEQHKOoZ8L2UR64TtEFrNS
	 Q95hKgJcLcDvRcIVj2SnEq/Tfmat5/8kDdNe792VDkPUKuVG4YAhdzIcvBu1x1QIbxt/D
	 zridPeq12Xip2YZRpuYna+RBFE7YMf70e1bB0+YQTVyKRjjHSdV1FU+OGrS15sR6TvJuW
	 Rnzb8+t7lI8/lt7YPP6IHnqkFeY+vNstP5k3OU3QtetRe5rNjlIYerwinnzJg6np+mIOF
	 UiuEbEu8i2PQGLrA76elGEafcR3ZTFWxT/J3n+5NqtxQw9uZtJcXK2q4EztvrAmEHMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931242;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HgPpGVh03iXG0lyijZR212u1LTLRoO87deqfTPD+c50=;
	b=0slcGom/GYwSBWAbtinxrU+YKv4CjtRSLueLKeB5oP3sa1071cCv7enN870aavKFnnM5
	 hjwvvLndTgzpFa4bqnPhRRXSLGOEYdKu0KF9jUVcQxVgPjqHHx+uOgvDpHls8xeMVAxdo
	 ew2WzO4NMJ5DzsA12hxh1eakbJ5Um/eALMv9lLI/1JHpnxHspBYSMBb3PJJHUV8VBw9xa
	 RDYoB9VwYXAe73PdarZvsjaFX7VctrBjmAX6NpTMarlCaP4LnpBDA6M1i0gm7dBzD2f1Y
	 FzpFs7dkU1xT2l8w/2VKlETEq3IVDW2NlPwsmgoM8tv1L6AKLILm3LWVhtwLm45fljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ecJFEdcZ;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43562606A681;
	Tue, 22 Dec 2026 09:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43562606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ecJFEdcZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ecJFEdcZcJaYifqoiJJOsx7bcD9U52uTcrRgdW7kjIHpp7rQpPkmD70zQbcGrkQ2kWmhMQi7JjYUS
	 ysRw7jHG4UAHk/uEd11lKEfacLOFW6ZAGJEn5kZPF4XlZKZUo/AVJCiImOuGnLkecNi2W9jxXU4UIz
	 y3LALzzX9LSV5+lo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b2a40e2e63-12297;
	Tue, 22 Dec 2026 17:20:34 +0800 (CST)
X-RM-TRANSID:2ee36b2a40e2e63-12297
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b2a40dd1c6-5f779;
	Tue, 22 Dec 2026 17:20:34 +0800 (CST)
X-RM-TRANSID:2ee36b2a40dd1c6-5f779
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org,
	netfilter-devel@vger.kernel.org
Cc: ralf@mandelbit.com,
	fw@strlen.de,
	phil@nwl.cc,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v6 0/2] netfilter: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Tue, 22 Dec 2026 17:20:28 +0800
Message-ID: <20261222092028.523508-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

Hi Pablo, Ralf,

I am withdrawing this series in favor of the shared-helpers fix.

Ralf's review of the cover letter pointed out that landing a
caller-level workaround into netfilter + stable while the net/core
fix is on the way creates unnecessary churn, and I agree that is
the right call.  The net/core fix is being submitted as
"[PATCH RFC net-next] net: handle LCO complete checksums in
inet_proto_csum_replace*()": it keeps the seed semantics for the
offload target and the SKB_GSO_UDP_TUNNEL_CSUM seed, updates
complete checksums in place, handles the nocheck zero field on its
own, and covers act_nat, OVS, IPVS, nft_payload and the BPF l4 csum
helpers at once.  It comes with an audit of all 55 in-tree callers.

Please drop the v6 series; sorry for the churn on the queue.

Thanks to Sashiko and Ralf for the reviews that shaped this:
the nocheck and fraglist GRO findings of the AI reviews and Ralf's
suggestion to fix the root cause all went into the helper design.



