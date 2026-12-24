Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129153;
	b=2W6FD11zGlWOfgg2Ztj87teYPwZRLE74WpJHlc2gffgfUnNpQdF1ZgrPZptRP0oQ0GAZ
	 DQHSvJnqbAVbsJylsD3TY2+S9kWXigSWsc1Twq1hvKTe9q9T5G/ISuZn5fgPhi43Zql83
	 VFcPKW7xPl2BvF4CTfni8vQgQOisYnvC/zBBab1vm4ko9iIryQM3ZnhwHsTGKI54IETK0
	 2CNhs0r85g2n5qAVUA/gTKbHw7xX4Id/Ckh/HjOSy3znqSnnlws1cHY5+OyBWIPieHqCg
	 MDZZ+7+wAQhnP7W9DNHgm7Fx3Yp1lzh/Skggxl4C2fSilFl6j9nUtxj+Y7aqH4TmRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129153;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=DHs2/Y84E1kPZpLU+eTNLmIk6Eje5/PJBdy7nCk4Bco=;
	b=H1P2pmVuojngg8TbATWA5euEdR3vAWkjvOCbJLq9G/onF/zpTsNMMlaB7v3pSjfR3zTh
	 9vF5/27lEhgnVybzWeu1MVLPW2tGOXXre/D+0mIAcyGLK4yCbQ4uVTptVcBD+tFFtDjS9
	 Mzrunqts2mseYpVJosIi5wvZnrDC5xTz5noer34pbEIspicPByeWTsBeFWQS7UbHNs+Ey
	 CILHoyIXH8GNUVDjX7/zruGWdQseyRZgwS/TZgjU2pF86yNKtp2FXTi2NyGwGoL9CDJbT
	 bOpvmHvh+8sf2GLGFwc0wM1viCtQLr8AwuMuXOqsCwv8KeoufTWPc+170IFrW+Jo88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=MVTuq1WL;
	arc=none smtp.remote-ip=57.103.64.141
Received: from outbound.pv.icloud.com (pv-2002i-snip4-11.eps.apple.com [57.103.64.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12817606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12817606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=MVTuq1WL
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPS id 57BC71801549;
	Thu, 24 Dec 2026 16:19:09 +0000 (UTC)
X-ICL-RepId: 01a2a8d9-67d6-75c5-84e3-e1d6d8d385ef
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798129151; x=1829665151; bh=DHs2/Y84E1kPZpLU+eTNLmIk6Eje5/PJBdy7nCk4Bco=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=MVTuq1WL4JI0YmnNhoE8VtRAJrcPx2e29xgdigE/TWFjs4XEGaDCrRqIZYKKAt5/yKRPPvY7X8OhyvxmoJaXTfP+TJiaemxjFcp3Ze7/0hF5Xo5XiaLvTGi96zhZ6NePkzpt+MQAQx3siEqEkrP5FTlkAuV69yi5UKgmEv/jLEGaJImPVb5AS9+VKcCDAjEKOt/JRIJhSgdWV5v0m9sny80aEA/TN6xTblmmjjMDesYI5oXtvsn4kyy96HKzDd6r3UCnV1AboEETb6hV47U03tLIKhAEJqrrc7Fol2oZxfdb3ESG1cbmwjI+gX4TvJFEm+GqvXjpDSFyJZQKaneKBg==
mail-alias-created-date: 1621344842221
Received: from smtpclient.apple (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPSA id 9C45D180011B;
	Thu, 24 Dec 2026 16:19:07 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH nf-next v1 1/5] netfilter: nf_conncount: bound the gc walk
 by examined entries
From: Vladimir Vdovin <deliran@verdict.gg>
In-Reply-To: <DU4P194MB2971BF001962DD268C485FB7A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Date: Thu, 24 Dec 2026 19:18:54 +0300
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
 "coreteam@netfilter.org" <coreteam@netfilter.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <AB495A84-B979-4E29-B0A3-35405DFF2BE0@verdict.gg>
References: <20261117115308.95134-1-deliran@verdict.gg>
 <20261117115308.95134-2-deliran@verdict.gg>
 <DU4P194MB2971BF001962DD268C485FB7A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
To: James Sawyer <jamessawyer@outlook.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2NSBTYWx0ZWRfX0PFf9PBcfTOs
 slSfuGB6FZImRVMlu1QJPTYjfuj++61Uo8jFs1laBkFwc8WAxCua6ljLlLvffqeRAMYX9pKGIbP
 boaoEM5Nv+e9/ROTZmBuFwz4wJfQ4DW8RlifaZr1DeDRCQJ7dw3BLHIrISEOaYc00nW1hJk3e+T
 EYH/xZTgjx9U6l3sUL6FLc7So+r6/bhadHvbik5LW/XSK/grUNWpk5avUe7DB586l/KIYsZrJra
 xysR57bmYgKTsh86dFh2QC7jPYbF5qOZ1F8Y99U9IdNJk2K4rJV2T0MnYb5B22NSoi4k1FV8M+3
 6584NSlu/0u0MLBwuV7qkLD1NZWQV9GoWv9/qR2GL0w3uk2dV8MR1SttRp879E=
X-Proofpoint-ORIG-GUID: HJbNDqjxlM8z9NziodnRP7MmcdaYedcG
X-Proofpoint-GUID: HJbNDqjxlM8z9NziodnRP7MmcdaYedcG
X-Authority-Info-Out: v=2.4 cv=MtrHeGae c=1 sm=1 tr=0 ts=6b2d45ff
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=871Mr51So83XRmefo0B0:22
 a=a3-vqgUVhQzW4PAzChUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2NSBTYWx0ZWRfXweZpXEmRwxhQ
 kcw+PKYkB8u/L+kCm64cdzNS/70fGs/NVGR20vAeauPxuQlvu1YgY2vW2DGGck+FuXWk2elWUIz
 DIAqD0abrcoHxTHtDyg6CozYYu87Q3E=
X-JNJ: AAAAAAABa3Y0rWwF0/2VMj/buV8LkfUUIfNYu8lV7mBCsM/+Fp+axCnGIBNQdG1mB2MVnN
 SDJraPOw3noEnWhd+MqP0ar8lkPjYBofmOWfHx/O8Ar6dQ9QUHO7D3EpQYfosUWJk1uUUM
 sx0OIhd5QlSc7W3Q6jVaNgJi2xUvCGaZqp4lGncdXDKoS02DT+ik0hFoDsoGFGEcX79SUj
 CMtdysJU04rrPC9m0dKXKyD6OK4AmGk6IEwXJQQxez1+Cd5HcWk1pBSz7mBDxW7eVqNVtC
 YmcmSgRwMqK2ZWSrCPYI4KKA6z4B0rQGMKmrc30Jcag5KkMzsnK6qsunfqBKHOGDWmgpJO
 4W0Asab9fm0a3zIv4RGLKoY0fRp2XZXEtpTUV0buOsjP0ZwjTvCENPgjtxHsprHDtHbcGn
 LL8ypf7lkVKlra1hnd0n24KjIh28KgzmLONFu89jnByYSJLrhQlyEl5uNkkULayR7MRdEX
 gDyvLxLNAWlB0ab3pVu61pEbsZ/l3gwbOHw4XgREIjsp+fXHoTXgMpXpyTu2hz0x/CibAt
 idLc689caW+RsYAwHSGQUtBGWzrE8/Qqr/9VqmlpYWY/60sAFs0XdbZAXaLucjtVVGEydf
 mxvhqGptYoU7scut2jt+AEYo+5AofltkJoXv4gdcXJX/9cY7T8wjhnayyCecDT7peNEAgJ
 KZ22iN41hIIFuo+bm4+gC4PyEBhfJWMab+R8RF9IY7XCznYypbvdbPxE5EODYG4kLJSwpY
 zsHiijX2wYLbmnCzQgUUWJN7AFeBXBr4fz63aMPSbKIWwqoZzXxhj7UIAWBuzjYi0w5t7M
 eXsS7kC1F6+g/2CTnNKCJU5T++90WzjXXHbRkbytLNnchrvcH7EZjlRN254n+Dgpj7P5NA
 Mvh9SsnwClXuoUzoYIeL9GvKg/yMY1GpbG1oHezauLs7kDXb8P8ryIt2XHR92Rnob+Wfn2
 o9BzpLj3x1OV1fvmBvh8hbZnmq4sMXATKtJ0HUOO0P2kNduVX/bAeg/zeMf/Kcpe+ZSKp3
 674VTyQciFajpGU3/RyWj5WtbULxbkXK+yIfq466tFfL+1tj+wGXT5yqEqIokAWhGKVQBU
 eUxKCdeDRAwysPNc+OuAvpWude1Y3rR9joZzSaDXKlXyMGSwQrUzrA1iyyZ9Qecb/cQEGx
 R5Zlh/0k61HYQrAlZLZCfTgKsOiqzDYe3UNhhrWNupufqLh5AZksbMfLdPqxYXO6jxKwC0
 6OjnasQqH706SAQJtEQZRJr4ULs9+Y3pC6JjNmsf26GxAuWBph/FYSMm6c1W7wttMpF20D
 +KsxESk8p1wkui8YZBNyTkSzZisiX2Oc6xqDafGA97aIEd8Eg53QsYvf6JGSVoz2hmSIpx
 80gQonjbDhBoMg0k2RdvbMH0dPKzs2Zs2hFPx5x+hSX5Gj79

Hi James, 
> 
> With patches 1-3 the newest flow costs about the same as before. The oldest
> flow becomes slow as well. I think that is because the list is rotated, so
> its entry is no longer at the front.

Wow, great catch! Thanks for measuring both ends of the list. I hadn't
looked at it from that angle.
> 
> Do you plan to handle this case in this series or separately?
> 
I'd like to address the slowdown for the oldest flow in v2. One idea
is to give GC its own cursor so we can keep the list in insertion
order. I still need to check how that would work when entries are
removed between GC passes.

Thanks,
Vladimir
