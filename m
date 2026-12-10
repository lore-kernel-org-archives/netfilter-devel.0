Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874451;
	b=dun1HEbpgWnBRohKCgdVrta1nuczCQiLYtm/GL5/RB5KAxwlchb5euRNZz6tyo5dPDUi
	 AFM00DqrA1t4njKHGIQY/51uBlT1O7eusx40EswSihf012nlmspUtKYRW+Fmmlf2/T7Za
	 1GDa8VL7HvbYWKHD0FHFrVR3tr5KY4ffnL+NePuGNH6K9PYkBp9suwdJz7R7DftmTUkUn
	 nJqGqFbA0zgYqLG3W0yTgh+ZX/7Pk2jUqolmjOGu32ju67NFksC/NpBsaJh9wDlx/DKEE
	 q9VXFfpgzm0uY1sSqNfEmvbbEyacsGGEyv0XDochs5VeM69zEuWt71qHoWAAmd1tfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1mrKBW6chobj4ylduo9WumYGnAbxDAku6eZqGMVNsJc=;
	b=uSjdbA7mFdnnd8ah1/yPlXG/Sezfd0fQytV5r0icSQpHG0FPLAip0jjWdTlEyjf7w9cQ
	 xxACPJNEHffBBgjysuApaTZ9XyKRjkXqta0YqdDAnD1CMKVkKFhYFj2s71sFLfpLzL2k7
	 1yJb+NAp/vRsS5zIrjcS30a8O4aCYX3PCjWVqiKWiuu3oPC5UYJPLTLxLVVnkBIdFZdSn
	 2NgPPPySrDOL/zwdzx3KrHemnigj1pfSaxgEpb3+TMAeIDdKwI4/CULvCLwyCgfSiBMiQ
	 PcobVmQBAq+sZ7CRriR7AajSX0HjAHzrwrOFA6QVq2RUR1dC6tP3zNUDTcnOhr7J+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdbB9Xl6;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B1C606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 03:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdbB9Xl6
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3552319eec.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 19:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874450; x=1797479250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1mrKBW6chobj4ylduo9WumYGnAbxDAku6eZqGMVNsJc=;
        b=TdbB9Xl6oZsM1fj9ztD3xxJPWoXTEuTx138aT6qkxFx6sy6wyjQA83m6JD1PVCMpv6
         JUYlMxDuuFEBbMcJMB4uGrZ5jSB5dqrC5mAYI4hX+E6fNlV3HpIes0ZmltnCrb2N3BVU
         Alv45/oRf4YIZVp0Gp2a0xUmJ42B3nneIE4Tz8dxwMkvi8OkqtyfxyL4Lu428aqLen5N
         AOZni9T/CcFrWknRPsg5dYOPJbHGpeGhlaX3Umz1E79v+zPujlvon2iF6E+R1+rqoTeV
         dXiKbFYKF01KP22sUms3xDir1VRrqpgoqg3nmil9VYkzxdTQ04x5X+12UM6EpW5RBIOd
         QVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874450; x=1797479250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1mrKBW6chobj4ylduo9WumYGnAbxDAku6eZqGMVNsJc=;
        b=nv1XFYIzRv2plYuzKYfDUQHmf4n3DRoYdsroVDYDmQHRM66Ocs4ije/hNA8O2rm2U9
         wVAOlrTcLVWSeltUIzYC0yd81+7jYLVqgL2BwzqBjcN6CGPAMtZRLKZZDq8Gv1q7zbek
         TGg/1GzdJw02160pGi5PkCBmOlDoDqu/ZYD71SKI9CAfT8SrVJlkXSAVf185NCRsiNvF
         lTa2hG6HeQe4FeSEruVuePcb+Y9Y2I24cCTSzUio5FJHlhyGJ2NAx14KFvxJkTZe3kR5
         svp0y38+K/hbewuhtwyFExaA/Sqp2cT1BpOkXI3by4DSOYympDl1H498YJo7iETkCdoW
         31LQ==
X-Gm-Message-State: AB4q+uHTMAyL7ximnR6eVgjby5qid54FQ1JyUDMNPf04Jq+/qZpvZZRE
	a+8XbhDgHJu+C3jG1Wm/b4UkWjplkKMqtXar0/C7aDasvgzCirCKOg8D
X-Gm-Gg: AZFdTZfeKCljuSVhRsRCfxlUyvAQfZwenxFFuUm8ejYa0ezHnvPp2b3/ugX+9SY13xq
	pVdARqjPc4TH9ENOKusZVzwnXcDtnMDHsejGsXoFJ79kL+9wnvXjfz5Ewo5ZDnvhxRSON2YL9XU
	pzzr5KHHTHTNCmHz55m4igjVRN9ieFLfNPwR8b/uLEZ5jvkvH9uxdtHIlKxDB1oE3oYR231JyR8
	lls1aHx7VwHYGBw8wY9I2p4y7gMW6woUdTfSzJi92UrzeSe/8wCNlLUaeHusVQRFqjX/Tj1ORE0
	6VL0kS6oxD1BLkev1etRA+sWE1D6WGweyUW7KB8sRsUtvtskCga2pmREs84wx4MqvuCeHudDh63
	d+LGbBfkVTetitvGj8Jv4xCTt9odTHZC2FJ8cbdwbkPLSvoN2cimyPyvmvvnuS/iZZR5TdbidKH
	Wv7kXY3qaYIqiOzyHrWxalvMKG6yeCZIC6G33PZEXHbjmLLDwslZ3TZO59KXw5+hLKEZkj8dw0O
	YuxwOaJIq6XdyDbhXb67ItXF14dvMXo7YnjW4CcFrmybd/QVCxuSklNlYnHpmvX+PVQ78NS9jHF
	4KYJxqxrbiH85D/SA/uhWKswwq0bWBkPjqItd3kEtLACr2WrzqCpB02x+wnD6LMnC8yX+D04C2n
	8
X-Received: by 2002:a05:7301:705:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389bc5b83d5mr4761947eec.29.1796874449948;
        Wed, 09 Dec 2026 19:47:29 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:cfac:8aa8:fc79:91a3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm14587748eec.2.2026.12.09.19.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:47:29 -0800 (PST)
From: pg.radadia@gmail.com
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock under nft_compat
Date: Thu, 10 Dec 2026 09:17:16 +0530
Message-ID: <20261210034716.19919-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axmkwtYAsBVIdS5k@chamomile>
References: <20261209164303.36486-1-pg.radadia@gmail.com> <axmkwtYAsBVIdS5k@chamomile>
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

Hi Pablo,

> Maybe move this to physdev_mt_init?

physdev_mt_init() is the module_init (it only calls
xt_register_matches()); struct xt_match has no per-match ->init callback.

Putting the request there means "load br_netfilter whenever xt_physdev is
loaded".  That is the coupling 8e2f311a6849 removed: xt_physdev gets
loaded just to resolve the match as well (e.g. the stray "iptables -D
FORWARD -m physdev"), and loading it would enable the call-iptables hooks
again, which can drop bridged traffic.

It also still deadlocks when the match is loaded from inside a batch:
nft_match_select_ops() -> xt_request_find_match() calls
request_module("ipt_physdev") from nf_tables_newrule() with commit_mutex
held, so physdev_mt_init() would wait for br_netfilter_init() ->
rtnl_lock() while the transaction still holds commit_mutex.  And
module_init() has no way to return the -EAGAIN that makes nfnetlink drop
commit_mutex and replay the batch.

->checkentry() is the only hook that runs both for an actual rule
insertion and inside the transaction that can be aborted and replayed,
so the request has to stay there.

Thanks,
Pragnesh
