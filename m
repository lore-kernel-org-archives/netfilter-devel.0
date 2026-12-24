Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145015;
	b=MxOLjTKo81zLINZoe4CeVJu6EerSpnmSe7bkq5BbSBlBCBgS6XjI6ERzNGnVfqXFnU/n
	 R0wrsDWm2i5QAPUdBOhclcQOOpn0u4YXFxZ0dmoPuRMhns0Wu+/XdzzKugKV2FqYEhA9u
	 czBdSc50fwOE+r+l9AKYHwVa2ApFg2DlA5Jk6CZYDyxPrVE2cFKdXczO6ZxlkEF7AjSNk
	 JSMD3TWjr8ZBVHhGzhdPIqjidQxafMNd+mWWk+YLCZeAYYGoCAFfOHZPi10fZRBniu8NN
	 evvo2W1fL5uEoaETU7zPp9zptEjxT3OikggNiprRFkTclLVjvt01Z9wYR55Ga38CFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145015;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=HP8Vt0EB/XRqQvUHH0qE4Wmocu162kEJIbf//zozSYc=;
	b=D6uRh8jriafnDWrcn/jDCH1YXArhyqi5tHeO363kzWHD6lF5aXk/sgGUqEqC3eh2S5z3
	 ZgJgzcgfOQh4Y/gq4vm0wpltYSeBvWVc+ZMAF849Gg1GnlISWSi2OeRNTfuZuRhjmfW3j
	 Poz2CsoADaaVdeadjru+mCaoX2TSECtJJr+T1lbyBSpDvVU6ZiVWUBe35N1VP0lszDPKv
	 X8waNTCs8BHDfyIQ0ZW7kIS1Iju/i1P3+vnxNTX5HK7ytVq30mzPj2fCLFHT55y1wdj1z
	 Sb5gO2uOTYsdd99yI/0JAeNtUNGVmxzvOjGQyxrKKXHiijnzfWESpCanZEKi9AlV4WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	arc=none smtp.remote-ip=57.103.78.65
Received: from outbound.st.icloud.com (st-2002i-snip4-2.eps.apple.com [57.103.78.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E45D606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 20:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E45D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-1 (Postfix) with ESMTPS id 14BA31800216;
	Thu, 24 Dec 2026 20:43:30 +0000 (UTC)
X-ICL-RepId: 01a2a9cb-6cc3-74d2-9613-8b25ced39b4d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798145012; x=1829681012; bh=HP8Vt0EB/XRqQvUHH0qE4Wmocu162kEJIbf//zozSYc=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=cOQJiEq9QQWaQAt1mjXF2YJnqDb8ysgu0GDffwiITAmdbUhpjUBjVmH3R0VFO5iW3hBt4l63aXcSdlHQtkzkvbidubRXp7xHBhxGrCifkQbTJq67aOdeW8CiYMqHAKxvyivkE02mOizeeYUqn/B/3xTLiU6ES2vZUvAZqsOlm5uj30jVb3+D5ntjWOytB5Q1p5binYsmjaoRCQ+Ia1PuFyU5l1vPz9PLbsMuv53aCWkcaIscdmg6jIAfXHugLf0mFaYP27WWkou/rfsm2We4YVsnV/XsceMopuMNNMZHDWAeo9Cg4e+dcK+M4aQYDOYud4mJHU+ha9qtu5zZ2RlkEg==
mail-alias-created-date: 1621344842221
Received: from smtpclient.apple (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-1 (Postfix) with ESMTPSA id E5B6A18001E0;
	Thu, 24 Dec 2026 20:43:28 +0000 (UTC)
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
In-Reply-To: <MRWP194MB2957686988B003AE6EF500CAA726A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
Date: Thu, 24 Dec 2026 23:43:16 +0300
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
 "coreteam@netfilter.org" <coreteam@netfilter.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <83851B13-1631-466C-BFE0-839EA1CE5B3C@verdict.gg>
References: <20261117115308.95134-1-deliran@verdict.gg>
 <20261117115308.95134-2-deliran@verdict.gg>
 <DU4P194MB2971BF001962DD268C485FB7A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <AB495A84-B979-4E29-B0A3-35405DFF2BE0@verdict.gg>
 <MRWP194MB2957686988B003AE6EF500CAA726A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
To: James Sawyer <jamessawyer@outlook.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Authority-Info-Out: v=2.4 cv=crQOAF4i c=1 sm=1 tr=0 ts=6b2d83f3
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=x1C4zziCqCbxjpHT2gcQ:22
 a=N0iQqgEeDHrRwXDhT-oA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA4MiBTYWx0ZWRfX9oYrT5Bd7FB2
 P4aD5ndCOlShwowqu4hQFmSKyTRy35olwas7aZu9rvRqbaXbDV99NCQZME8ZCyGvevntf0bRh+G
 0GmYPZJHun+DNEuJCNv+CzKAlwxD+eo=
X-Proofpoint-GUID: pKkJVWREYGnX3VVrPy2N7xfhu537aeyk
X-Proofpoint-ORIG-GUID: pKkJVWREYGnX3VVrPy2N7xfhu537aeyk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA4MiBTYWx0ZWRfXzdxoynXmLlTB
 lo2Wjybqe3BLjiHdNuXv/5YMLi7HJEReh13AXVDA+sFfF3yLj7dIk+QryhelcbGlvdtws7fqF4v
 tD7dlY+OU2zL1XPpkUNGkGQTxWuHe56yRcTxwelbZ7JtspYzatD5wyMDYh77Vgjp5PqxtdGUamy
 AcRpU1UYAqhAsw0RLowdYme9jnMnwLD7HvAQOB3GrOMX+94B/Ha2Nsl7+8/IoDfS72A9yL3fDhc
 h1L7ix3qVQ8C3Z91Dc5bst8l3zndU1D76P0cDXjkxfkx2+AbzFb1stSw+eFWCOX/RZJ/lj3vLCH
 uCAthIS7FZmXe4oblquf3DHw+v2moxEr7/Jr4bJOrnENh7OeNIsUKYWCKP7Ya4=
X-JNJ: AAAAAAAB1vpgaKeYyx9QlR3RGQUE1NXb9Ea+idkx2K/AhA8hd222/tHoZmFsqS7F83P/H/
 xwHvkHPW17jCqHR95r/fcJTY6IY1by35JUeA4kX7axbZ4fpNDyBsq+U+3DDUF6vIvNeCph
 cVATq2bsCJCbOFYLxVoTT8NCRwFTJ1dwhTYCvZxk+nIdoiPBdKoDHlgUWPYNwlcGVJ1H3y
 0gRMDbUfeoqBteEhqHSgullG+y1VapafPPLt4lhCJNYKKBVNcF+j7osZPWTV/ANYGK5ars
 jSA6sS4XgwbFqYJB8DDbupVK7nUN7vKlr/suWIHcTd/XDRaFhbr7BxBdZ1NECaZxjeiKjE
 Mc6WcW9DbjLg9BZ4ce5zWKSJfHtruLSZO7ZNGDt13f/Au8BCKbJYtMTe0f42H6pH5w8ZAo
 +t7jfThqWQ8b7kbitTWncUGpOJ+btlalFWzm6EXsnnTYDWtRZGfCzqXbZJ8YGt9mZuSh77
 Zv80+hzRRSq+t+H56Qvev1GhJHOZoPOtPdSL1I0m1MfRdXGPr4yHVC3xuk2K0tDqhWZJvl
 VbZyPjhbGNNzgorXdj6qVf9x9fxsDFSchHbvkV9IYbLE/nn0o4NQVaDEz2g9D5ASI0lq2d
 v80ydnrq74iYFXiMd0yJyj0uJDgriAFoQKiFAmKbIKGQ2yQkmvergbm1rJ2NIJavCCL06z
 FqriaVi9ymQWU6yOBOga/ritgtWDL3QcFoM7wrRKr9RAgGjuW97n8l8fbnV2WnZEcVsKmO
 N0+Jv/FCSkNE2FwVnh2oxitHvmGrm5xkc0mX+05+049aYhLbROIjXlx4zICt5Ok3Syt6pu
 bdz3/j0KYl5vpbJAYDJ93Aa+s6/r85JyPupfBuqvbZq5SePgCQEEqEG56Gs6MKYWNszb0A
 aEQVNyoiWrZz6V61N8gvdKCJi3Xo/pdddgA6RsYvsa7UioKoCb+oACbNKE0EMYtpbPBsIX
 cQoXgFI3JKEFvcN0dQnAKj9eNVLMy/S9Gj/KhHFcnHR5F+hPZyY2fU+na9R0VfWwVSlJ/R
 QLs+RpARMh1f5i72Nla4lVXrQAVblvYFFcKwVl9u6QpX6fV5cEq0ooiHwQ6PIsQEIgoUDZ
 cUSeGSiKJj7OgqyzNUWgJ6To6/luPAFrVW/U0ek+6y/30V8DwD+PnKMToi+1EtI8em/P8m
 0IClewXnMbI/m/3u8R39JsSJBdjOmsuPPMxGVIkrp4rTOhx58U+V5fQ4j3xKXTasNMASOQ
 UPjoO073ZLzzOzF4Na0AyxKXU9QB3jJ1ZLcuzt2e47Y+RhqO1NsONhcLM/hmiKrWrMviL+
 iKGkyj+TjtEGKBJK9ls567pAgOFoCbl/dH0lcKTOG+d/yvprItiPgS5nZj1vnG11iKf/LI
 CJVTVDlfmQCRlnbtWkVjSYepgF+QfOCRNjBQ5zBL2NuWDlaZ0A==


Hi James,

I'd like to check both cases against mainline for v2. I don't plan to =
change the duplicate lookup in this series, though. A GC pass can stop =
after 128 entries and resume later. If we did that when looking for a =
duplicate, we could miss the entry at the tail and count the same flow =
twice.

Thanks for offering to rerun it!

Vladimir=
