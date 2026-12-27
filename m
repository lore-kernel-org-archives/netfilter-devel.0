Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798354201;
	b=V9PQbOsKL3Q2iagzbIJehLAhN75vEWLgffej31vSvvTGX7sbi5XSsVfKjAhB8v9ZkVpe
	 G4ePQD2EYitN5eHCOhf2jLTikxZHPIVZ/LeImAmjXcPu/zcfr0fg3X9zJdiRYgLLHl8ht
	 vVS1nIWkWBKMtZjBn2PcljQLBrr37cSuf4TtVaUtL9WE4n1Lko1c95axQGn/Wt3/+U+xS
	 8h+ZvyRPYZ+Gg8swXvDBXuXxshDOh4vL1KFyZY4BQYbZMHRVFi9efa3RvjoE/yaFiWMTj
	 oodtFeolOpPe60RNgGAVYfOW+9aGdBHk2N2sW5NSa5rZstRpOr86FAPEi4kO4FkQlBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Q3xpwrtAbJaScMO06g255MInNjuVLr3mnm/dxWkUM4=;
	b=Sq7ouoGfHtKphjIe8KehaOTWQSWhpUEes2QYb9n3TIft1MiLtB9Aki2bAmM20CClkSnR
	 7tt4hlhd2TTUf2nMb36Ny/hbpJ5+P1GyWygVlMwSO6yImWRFsax4SA9fxg0qk1yeU+RGq
	 cM2XPQP6O71/wr5BDjfLhUS6xkQMzTPyTVJHxbIbXION9jShSPxGfcwI6KVKSSU2bRgU9
	 yjyJnkbo/nhXBCcfjxOE63sF72bu5yQdWi6/Hv2bYa5XUXgMkCiQyB6dSIwaUWoeNN8E0
	 6ujebgOkHgJ1fx2cqovN6bQPCT/YVFhrN6J51Pm89/IPj1dPocBvKUUWKk8S4K5f4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeShaZrK;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6C4606A31F
	for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 06:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeShaZrK
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so4410960eec.0
        for <netfilter-devel@vger.kernel.org>; Sat, 26 Dec 2026 22:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798354200; x=1798959000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Q3xpwrtAbJaScMO06g255MInNjuVLr3mnm/dxWkUM4=;
        b=jeShaZrKU5IwlYtRplH//NWjT96kejNZDrSoPEbKIKNDwQi6zWfP8BNAA91WQ89Qf9
         6vTGqLTU7KKo9kyKGeubAqdSgoh7+XZFsU1w7ytL4x2L8MROhsYgetc2VRb/tW6KRWAx
         YqspIf2IlulioV+YMFGQ1eQjrOOBqHo4wABb1wQkMGPSHbAFixQh/Gk3R2cQspu4EDyL
         pnx8TyXt1BktsIBssrZMsuNMPAvcpfTsxVQf+ryaR59bRESARMDX/7FVeHoPXtK4EClE
         WyZU5OQLDQhpDz6fAKh8gM4SUkT88m8SUECzEQI2tLb0poFYCH8UxQA2r4jGRkuioaPG
         mY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798354200; x=1798959000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Q3xpwrtAbJaScMO06g255MInNjuVLr3mnm/dxWkUM4=;
        b=UAu+s4I10046wnEbFcm9EJ5Dw+LZ8dGNQFJ7abKN2WXKYR5KVtfCEGUCsHwB9cKLry
         DfBUT+ihGmPK9vRnFD+DRyFXLhfZqa0GO8ajJzAx+argpJmbi2tY15HJ+xPPP+zmxai/
         DgoXG5l5g9bjVUSR0mi+e6DkMjI38LP5/xXKuT+rcog4BlBP+i0WN2JyIr8hr6kXEWXh
         Bm1PGNZgZE2NDOTGTZu6/UYCD2n8ouXmduSFqbo/VMnNRaOQ9Aa7Wni9CwRjE/6OhZ89
         UDC2ILNmCGFwdIuHGByfKfxIUGfQvRWClK6XfxuU3OujhtKCY1f4VpHy+sYF0VFkVDiC
         kpqA==
X-Forwarded-Encrypted: i=1; AL+hErFChlmQEWvrcC+btaHYu7DKvW9P3WMu6tMAQAcHdDGt2ue8NYLLj3mX6OA/uMGJxHUJDiGCGO3qcy9aFEKk5Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDXPjPh73X+tphflv16BxWRFTlmnDcDB7xO7RLqKNigjKiQ11x
	MxRM70ddP4ofD5ztXr5ZAFEVSLuSsYgEiankCStadOAR9mqhmDIxO5ml
X-Gm-Gg: AZFdTZcxWU0VptL2SnQ6uR3Cqs+aek1HOxSN7xeqdEXhhpyFVJek5Erq/BIWOTRygjn
	KjW1teY+r0F+GgmkGJS4KAakXJrEe8fWAui5RRA4CBYXsND2Nh4gVs7V36PalxuUjTyWCaN8tn9
	jShlfA7EUDMGC6DJ5o1azwadFUKdQLC6ZwZFS37Ohq0+NTgv8pgPD7UZczJtXV4tSKvGqvEVOGf
	/xs+VvXRI6b0CMBmtvmseP4AzH9bK+SDyN+a00+cQ/ramjEnZBsT8BkftJOR17ObfKMXx8cLLdo
	7V76TkTTV/iFSNuaXTsZew7xDYJ2bbxCC5cTsfx0nT6dRCXbkqs2xghNTu6Iz25l79KpEMeeIrR
	YxIJDPdkH3sAQR5BaijZWDC6L5knlHdWlScQryFeRSYeTVo6ulObrFkyrWJB11SceNRt2BEAhQ8
	w1icAfCbXle9AiZA0uhtMvmdXREeYdA6cpwgy/6zUGXL2U9hTYZHMDAcFy1dOXG5aV/Xyxamkqs
	jkiPj2yxfxKiO8DIR8CO5Uk/2vpYLakmKgg9i+pgphY6r1UF1hhe2O1d9QeytvI8T8JCaSFCVTF
	Nu8TIgpkJBzOX21GToQOR/h9xFfl/cp4CN9HnMuxv/mrRwealP7G
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr29432298eec.2.1798354200302;
        Sat, 26 Dec 2026 22:50:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm1083759eec.5.2026.12.26.22.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:49:59 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Quentin Deslandes <qde@naccy.de>,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: Re: [RFC nf-next v5 0/2] netfilter: bpf: support prog update
Date: Sun, 27 Dec 2026 06:49:52 +0000
Message-ID: <20261227064952.4088417-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e1c747a9-64b7-471b-8fb8-093b8f080490@linux.alibaba.com>
References: <1704175877-28298-1-git-send-email-alibuda@linux.alibaba.com> <70114fff-43bd-4e27-9abf-45345624042c@naccy.de> <ZcztLZPiz+FkF8kF@calendula> <e1c747a9-64b7-471b-8fb8-093b8f080490@linux.alibaba.com>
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

On 2/20/24 07:16, D. Wythe wrote:
> Glad to know that, I will send a formal version soon.

Hi,

I need BPF_LINK_UPDATE on netfilter links too, and found this series. I
could not find a later version, and nf-next still returns -EOPNOTSUPP.

Do you still plan to send it? If not, would you mind if I pick it up? I
have a version rebased on the current tree, with the same idea (priv
points to the link, cmpxchg/xchg on link->prog) and two changes I needed
while testing:

- nfnetlink_hook still takes priv as the bpf_prog, so "nft list hooks"
  oopses in nfnl_hook_dump_one() once a program is attached. It has to
  read the prog from the link.
- the type of the new prog is not checked, so a tc prog, for example, is
  accepted on the hook.

I would credit you with a Co-developed-by, or keep you as the author if
you prefer.

Thanks,
Abdul Wasey
