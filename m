Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851436;
	b=YqIt75LxITpddVaFZC9xRsXl0MrOFLjQrnPfVxV8DvHHxvCNYfstz5nsOg7fHy2OMyCf
	 5eHp+ygLaZhGQW/wQRm3FbFDzKch4tbf9ZsSyU3jHJcJKODit6awAuRrPRZzkg6mGEKtq
	 g8RpZT7HiQZ1QIGBzCTcsXHVA97fr/tvJBTtgz5SuWGHmSed5mbl3hMcaIWiN81ifK0lE
	 TxrC2fMkMuxVlUoiTJ70adXkcDYKdgglQq182tDbTE57Z5SmpvFVJGW+wJy8zccdbVMdy
	 aIxMH/dF45HdVKd8H3K24BYePhDc8ZEN31MlaBzLc4GWVEvy+nx3YPc2Ew15WXfkQSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
	b=LiuUwEMgtCcmP4CEGRTQXujhgGfdQBtdBcQEcZNLz9pRBX8tXs0O3exwQ0n2WFKmqhnl
	 g8dJ4BpLeOpSfZEcrocag0CONdFRH4r5gBuazxqezndSGJFwHJA7Hmll7TWBfwv57/WGe
	 20dDiM0XF7ERdEeukVsj3noW3PD8fgZeBew3FIyumd235BmS9J3uxAtMiGnGCtLTPmn/z
	 Ra88nOuwYWm2J5CGOf2ej3EBTf3gkZnuUlE8xCFmyXIv8h66A5vQDSXKGwUKK/uZzTqqE
	 MSX2lSY/IpTbJ9XEodn21J6F8pU2bjAqy9xOj80LR0Sig9TI1gFwTtu/XkM/MT/U8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qipyj7HH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635FB606A683
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 00:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635FB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qipyj7HH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3917432f8f.3
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 16:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851435; x=1799456235; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=Qipyj7HHBUBOzhuKzpxptpGRl3SGiRRgM9pRA3tbGhEcXP5mY9ruMns/qyAS0efUqB
         gT85VmbxiU7dr4FGGLv97Y80zYONgQirAS4ypXIKNvBPjZbisHC/gHDi1ZPb9mnd5/8K
         NUVSPuVieZwHNLJVnFZhYhpA7yaQrT7vdZ1No6Cp4eOv/sEALhZ6BgKdX9I/pztOYhWT
         hBnvKenhzGVijTvf6JXMG3zz3kVKAIYYHSNAEZHfuIEtJO05IIctGpTGdsgC3W1lE7yl
         iUEjJJi2nSvKb/K7AwyRkDvDOL6OuwxRbysmmWgP8rduixqjF1444eBwNc/g/paAInuY
         ykOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851435; x=1799456235;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=jfsOEiaCDUlVAjZ2rhf8jCxPAKDz6vpgb6ivF1jobnv8e0gZeBJRQv7f9ER7Y7xACO
         DkWTsGUX+xJnYxoomRzJZ0hmLR7Y10j5YQw1C6TvpyyUyNbsyix++z5I9m5bwlgr7NpP
         BNiANcAktW61IbI0kG7oauJfMyz1Zfa6nJEXyL5RLmlUFCdQbiLLEszVWjA1C7OCzUsS
         jeo+hb3eMQWRok/wUEdjmq/mExp4ldGNaLGvljk5kAkB1mym2bQT2U4vJ8Xt8hrdyfQb
         fBdpmmc2LOqOU5xOH1PJhcaffUJ+qlBAG/vqa8r+o1Vbw2jHc+ER6tGkMb/d21ZsiTbh
         rI3A==
X-Forwarded-Encrypted: i=1; AL+hErGsGBqV674JeJtB8upyNoMuXbDX2MDM9p7QcZzpPwdsePhQrFJX1CDbfcrJLQ3KyG+UYWfE62zNxrTky6akwoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpdJ8PEMPTKysCuWllTNg/rxNMI/YUF9LUMbKJDs2fsclPA+ji
	2pIHOQwsymiqqZfv17d4SP7FeJY8OGaRoRU7DbOp3uGNtZ1k2NdEb60r
X-Gm-Gg: AZFdTZc3yFPGhxAu0u49m3KdHr8I7egB4/4YDfdC05yFcF6eYvdr20OmzlAR20XzpDv
	0KkNH8SgeyLE9PnulO9uxWlp4xfQJ1tR5Z/+Hgzs7qt/DeywakN1pCgmL35VcPKBWtbmvNvvYXV
	SsA0hV+ofqYf1vqApxWe5+kls1dyJAhS1e4TQ59IBLqY/yxPQOsMLDwXgeBXCNcdXXhMWAxSBbk
	dlH7JJyZpavltm0GNKu9VOuK4pucPSkpsCNZNFriLF1BLMBOClA+oOCrbctKrbQVk814uoLFeWc
	lLTmD4Le3Q1ILYWXqx/s6R1YiA8hjDa3mSLdvRQbrEY7QHU4cLkkrBK+nNxI2G7fhnsL3iAX8A2
	lZYii6HZeseGVM38DIBRRk3hblcXBzcK0H/VqFx0BDXv5GdVmbeBFx5chUwsfjDJnjcC6MoMNcl
	1AvVWvf7ogbA15kjq2XTjTjkQjyzZB4aNskx47f1CxI5LJn0/Kzb5Y77+LEOMZsHcUSaQlSZhPu
	eQbqLEEoPcN7A21Wc1BSPiUge5I/spm/3mFSIotN0eYdnq71kznjI5ia7NQZcn++IBiyHUsXFk6
	mYQBJ4HJ2fr2qkS0Xf+rtP5vvQqxb481C0lJadINQs7CUW/iAmN2U1E1ImEflhHChVNZxjxZ3IS
	loyBA5gbsopTHRktORlyc6qXe7KptOQlaT/zOgk/+XSF9EClWSuemRcOhdkKYzgGuaw4uVt0mbk
	4Y2VlM+H3yoG15zezLDAzJVZFkHZ3FYIWcra7R+gZEQ0+hVUZCPu6orTsDdnhNBUaUU6tBGXD7j
	Bx4/DALYO0=
X-Received: by 2002:a05:6000:4402:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4f00deef6b2mr41771671f8f.36.1798851434617;
        Fri, 01 Jan 2027 16:57:14 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm85226326f8f.19.2027.01.01.16.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:57:13 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound offloaded flows
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Sat, 02 Jan 2027 00:57:11 -0000
Message-ID: <179885143186.1368188.13283738655713485273@gmail.com>

Please do not apply this version. Patch 1 removes the flows too early
for blocks bound by tc: destroying the filters then fails and their
offload counters stay raised. I will send a v2 after testing it.

pw-bot: changes-requested
