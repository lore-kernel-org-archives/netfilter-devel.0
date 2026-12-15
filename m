Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334859;
	b=I51SEjhLtrTsC2vXkGoKkoeo+EL660jqH5G2W4LRB3XVircFsJQpv62MJtA1jupMJO3a
	 wHXC63Cgb/9kduzqBAzUXZFm81Fa4mjfe703cgdp1jpvAScbCZU3yFViYe1taVdIiZO17
	 5k8BdvqGeNjGoKsxC4kI2PmyEUO7gZkA0GOkcNm4jXRmEY/OpyFCvH2s6neu9XnmaWTfQ
	 joxmkc8HxWbL4q8y9PC7f0TXdLL2yjgWzAu6gCtNgeIvgd6gGX71wItgkZKc4qDMTC9jB
	 FGsAe1MOjrdbtkcs4zfVKTa6oN7K0lOGCLdz/9ha/DovZ3yNO2NEXrnp7S7qLFTtWNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0T/3Ryz4d+V5EJIrutt6MeW91BKvycl6MSMg/YLkutU=;
	b=OSuHq9yCD4aq3siHxO7fn1JqLeQtoA6XzSovG5wogXBsbtXcS+3vPhEG7NV3azOY/ex4
	 6jMiBD3A65Ye8hBui672I6e97yW6N8ftpj/kZ3JPzJcYtg2hpg/IgsvU2CiQrEya0tv2C
	 /JCzIESXOl7Kw7zT4HDeDYlmX1W9phTs+J4zqpKMk0Z8IMtFCnWOKL2UBHhzFlsb+Jvt+
	 QDAN+iHte32ZFY1JlVpzyIaL5kIsnqdsbv3jITSUUpQO3U14etD0FFV/OH9TgFjsLfGlV
	 xtaRHe24UPMH4dDu875u4c3PCwZiYb63ixImABixvlA4f7UWgwV9XV8UT6lC5kx2oBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnj27HRp;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD56606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnj27HRp
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b413997581so341411a91.2
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 03:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334858; x=1797939658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0T/3Ryz4d+V5EJIrutt6MeW91BKvycl6MSMg/YLkutU=;
        b=hnj27HRpzCbvEKcuWyiW6p4eiIZAJwZlONM/7eNURkgDk8Og1hi4uW3I5LJ/EVK72G
         qBJqxRL21puS7+3jqlwtYcdA5EKlLm4jmOGrN3loLFsS+SlRnzdRLPkfMBj4dIb8hEs2
         0+1raz4oqa8s4IgXwBv9CcCAv5aPRZmZ9kuZ8nhrh7NHKd9Pm1xYDkqnUi+jpFQ7I9M6
         gy8k42eFOY2Wbo58wR9aYKiUn8L5I5BeZosegVDUrjV46uH88klLcZ8Y5AzNBe+vdtEX
         YbmwZg7Tx4Ij8qYUlqoOUJGbPLlgjXUbODhnq/MpMk8idIcx3NradE/ukioU2iMLem90
         Pb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334858; x=1797939658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0T/3Ryz4d+V5EJIrutt6MeW91BKvycl6MSMg/YLkutU=;
        b=iq/k0KV1DlIwtsrMBClk0qiPLYmVAVSbWNjmQ9ubMSywrqmg+pHqrKzJ8juWHhJUIz
         /ZyEml+fqTJej6Upvp2t4m9k3eGyvnQH5sWLH7iLbXZ9GQdphsA41ravk1i4ePH+t5CO
         MJmFac8B7BOOlVo0PcavhhJaQ63OBtgeO1xOY+0pQCxS8JSAKUWrwDiAknl9sS8tgQwe
         3LwZZub+ygEgX3YpkMb3YBAmher4VQWDrGqA9e5mQpJGwplbu+zWXr5/OVX0Sduq027i
         xGsMPOAEQjxrR06X1QienG2JUZuWpVtA6SawWbgByPWSCyKkLgpEUUzaGg9GpPpQQMSF
         WImA==
X-Gm-Message-State: AB4q+uHxmVpDhxKWirFRcdRASyS1TKaPo8YrImI0adcBV2rjNFNCNGfX
	gxDjIQ/0XCL6bc4veeKcYmkeqP1O3zt30NZ9yr7VoK200V3+ASHIj6qkM3MfQYzOH247vg==
X-Gm-Gg: AZFdTZdakM6D5j/SankL1+LFzBwPTBVC0f6QySydAKamzSxybdh/urMnsIFOOsTePkd
	afjZa/3McG93CRTILIK6yy3VenVczwuKu3lLoTN93qybLHmfMehZ4/aguUSFUiFpYOn1hDMYdgd
	GCBxKysl9OJN/sW1z1AvQ0IfXGVTQj4rIZ4Ox9K2zYA+pTaar+KgA8VrrEbm7wARUwkjE2+cmVf
	3B2xquNIpH85V/M9oy+101JaKtUECfZ80Ax30TeDu6JRftNtLfY7T8ZvTr5AleXA9+n7PKLtCFi
	UnAVVa00pv7vOhaYX2d8Py4CwnpmtGX4KhkV4Kf0HPoSwQmyGoTCqVbQ8HC7CZpEoe/bRhjGpM3
	qYvWialFNKpG0jZauGYft6PcIXoll3Qnq8DRDHUcKj+JIAIMCwQXiCajHka4zGYW6RKNvAaMt8d
	jvteOL4D5s6H5eD+0VBPUIjuPYTr4uFIoar7acpwY8VV8Muxq0l5zo6CrR5x2sFfaa26UDxtHbF
	Bn5btELeuA7xJ0mCKNKrCdAqLK3k3M0zd+AAsIV3HVcRonDbPYOdcbQU1H7FbS5zVemYASfgmJW
	DpEilWPKuaBVy8IKCesyy7EzlFASDHB+1kcIosJd4EpGIUC/zG2vf5hVVfrz3VeMyQzzax6GLta
	sqRBsC0XJ2Kbm+Wy88aKy6Q7kLY13uzCzPkmi4SFoRWRVxL8=
X-Received: by 2002:a17:90b:39ab:b0:3b8:a67d:914f with SMTP id 98e67ed59e1d1-3b931b2e54emr1618406a91.43.1797334858077;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm3474081a91.4.2026.12.15.03.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:57 -0800 (PST)
From: Dangel <sid753855@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf v2] netfilter: nft_immediate: fix chain->use double decrement on PREPARE_ERROR
Date: Tue, 15 Dec 2026 20:40:51 +0900
Message-ID: <20261215114051.1219-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

nft_immediate_deactivate() for NFT_TRANS_PREPARE_ERROR unbinds the chain
and marks it inactive, but then falls through to nft_data_release() which
calls nft_verdict_uninit() and decrements chain->use.  Later,
nft_immediate_destroy() also decrements chain->use because chain->bound
is still set (nf_tables_unbind_chain() only clears the transaction's bound
flags, not chain->bound itself).

This results in chain->use being decremented twice for a single
nf_tables_bind_chain() increment, causing an underflow that triggers
WARN_ON_ONCE in nft_use_dec().

Fix this by returning early from nft_immediate_deactivate() for
NFT_TRANS_PREPARE_ERROR, so that nft_data_release() is not called.
nft_immediate_destroy() will handle the single chain->use decrement
via the chain->bound check.

Fixes: 0a771f7b266b ("netfilter: nf_tables: skip immediate deactivate in _PREPARE_ERROR")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
v2: Use real name in Signed-off-by tag.

 net/netfilter/nft_immediate.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_immediate.c b/net/netfilter/nft_immediate.c
index XXXXXXX..YYYYYYY 100644
--- a/net/netfilter/nft_immediate.c
+++ b/net/netfilter/nft_immediate.c
@@ -177,7 +177,8 @@ static void nft_immediate_deactivate(const struct nft_ctx *ctx,
 		}
 	}

-	if (phase == NFT_TRANS_COMMIT)
+	if (phase == NFT_TRANS_COMMIT ||
+	    phase == NFT_TRANS_PREPARE_ERROR)
 		return;

 	return nft_data_release(&priv->data, nft_dreg_to_type(priv->dreg));
--
2.43.0
