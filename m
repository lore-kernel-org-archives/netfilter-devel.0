Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781954;
	b=f+U4JFCqkJl5dHmFSbk7BaErBNPoPy4zC4A2fU9MpTG2U+dN90XaezRpvibPlEyej0H6
	 DuaDHVxmQZ98Uhi/DoNwCf1FS4NT6jQv0+WdbOIm3f8O26lLl5XqkNnH5aA1rf8RSWRtr
	 77g4t69hEmPqj9jCeQlO3FsEydm3tN7agjLaTR5ymSIU2yZ2Pu+EUNn94C1cXg2uzRIPp
	 3rLiRi1LNyTVlaRKcGVDr73Kn52nbK9DFihxWrXaJdcZIoeZKxFb8Lyi9G9HwIK/E5R8I
	 me0YLFPd10tvSOWI9cgVVB7ftEn9yy22BvCBxid+4CkYtPQnfWXXE+EyFyh33ahEs3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781954;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bDpUudFIXwjVbhAJ/oDuhlzn0Gk4hyH7sPXCiGWgpv8=;
	b=B6WWxI90zmHvaG5NpljIYwYrBK0E7ieySM9ocHRoWJpkmV9yr27ERsmuFwA0dLbGrtIy
	 VPCy0cLbm4gtJOY9o2/HFiZLE4/ozRr4SgkX2BmprnOJsntTGw5nxTJuSfuPauKkwj8gW
	 1P1GXhvGdGuaMO8up5gAPyyUfyQl2fmsN1nmYYL64WK7xDVZGDP2ykDWGsoguFM+Tmu0v
	 i3oHKv1wnuWbjzmBK8XsYKGAKbjkCuXqDIjdnHprP1HlfX8PXoPWRYkyLhQmpedqyWqmq
	 0CJ8AgORGRZAqqDb4fmwtP/vMIuZAT3vz9RiKYI9uD67ZKnEIObP503I8j+iU0WSOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D45F606A330;
	Wed,  9 Dec 2026 02:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D45F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 090baec2f37511f19a56ed5b684f684d-20261209
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_LOWREP, SRC_LOWREP
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:7723ea55-b570-4da1-906a-eddd1e075bf2,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:7723ea55-b570-4da1-906a-eddd1e075bf2,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:815d53eb202233fe7b560aa6dbf90b06,BulkI
	D:261208172418UK1F5KSW,BulkQuantity:1,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:ni
	l,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 090baec2f37511f19a56ed5b684f684d-20261209
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1473150087; Wed, 09 Dec 2026 10:05:41 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: Re: [PATCH nf] netfilter: nft_set_rbtree: do not cross interval start during GC
Date: Wed,  9 Dec 2026 10:05:38 +0800
Message-ID: <20261209020538.1706260-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axfMrrevKq-65Cou@chamomile>
References: <20261208031232.1638568-1-maguicai@kylinos.cn> <axfMrrevKq-65Cou@chamomile>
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

On Tue, Dec 08, 2026 at 10:23:58AM +0100, Pablo Neira Ayuso wrote:
> We keep receiving patches like this. We already mentioned this is not
> fixing anything real.
>
> Maybe post it for nf-next.

Understood, thanks for clarifying. Since this only triggers with
unpaired interval elements outside normal nftables usage, I will drop
this patch.

Thanks,
Guicai
