Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388415;
	b=NaWfvtik9I0lDa37ra0kkaCUAxsFGsV3tx55ytOG9sbXliDPBNCgQcg+QcT0CkLPIx/Q
	 85sqUdWpmR03Z6BKCnXywKju9SidpyF6Oj8MlodLFWfagIe+HHEA4UAEwOuir/XzaNB7c
	 J5UzXkzW7mwIwxy5IM6sU7yxSX87iECOuBeYRLrm98Hx+lTowg2dqmpyBQcHm/Ym1k0Tk
	 SCR/TerOaWsXZLU/rHwd48W5ZEIHZHFWAVBRwDN1qDjjcZ5fR4oUZK6q+QUuxKsxueY7A
	 odm94xTRqWuQUxTGl7lCOjxy1z8b/XSTTheraOYOuj8yBRsJiZaEpcVEK7rE7RQsdyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/DBG6gQa+JxE5ter0bskGHA7ry+49HOrEcfiyfMgt1g=;
	b=LILdJEhhGlfkpINmgGIRLXT4SxvtqL8bi6sEHbPNLmplJJHsPIVxzQgVU9RLZbfg/owI
	 L0+qbphBgBcO4YGq2bLbx0d3IwcE0Gg46kLxOeF0HL46DVfC3K3EiWXPWkMTEvg3wN+r6
	 fNIvMEd7VH2lYC4FaM74lx+rn3iE1qb3wRbFiHDnbaPOwM0wZ5R2qHZ1bAvWajusyoNHk
	 tdQFz8velwXnnIR50Et2OXECDOnXDwpfE/mL4SDit+qChEiZP98le4i9P/nykiHc2AXON
	 Nb+SfjyQO3C6sJ3y+FDS4GvNQ3O+ulOYVljjyKtwAmtNwchgw2CIwVGc8ANPLZbDY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uxz5JLaR;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19EE606A69A
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19EE606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uxz5JLaR
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so74973366b.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388411; x=1797993211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DBG6gQa+JxE5ter0bskGHA7ry+49HOrEcfiyfMgt1g=;
        b=Uxz5JLaRD4NZI58fG/h3BOadPwfnV5Gm09PZ4IjM1YMGXBh2pam1SAqGcL8LFshNzi
         2GgRRZJrZhxrh5PLnlfs1pL5vZb59p9tkzcWtFGARO8pfi5gDqxtFxJuyPGG3U5JN88g
         pyBSAs0O8mrQ097WOqeya5/7FH2uoiUqkfysRXO1JBuH5oPOFtxswasNe1EW+1vpvFDI
         sXa0wbjEvCYf73DLaZX5ZG22m8P9ckD5eUBYy1AgP+LeQ9ovh8C6fPfuImf7vWdnXAT0
         gcLzOkvTeuIpQpc/In6KZpi/UHujlBOSJZv3eWtPueHlMEwszIsVHHo45ELC7k5QzGsB
         Eixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388411; x=1797993211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DBG6gQa+JxE5ter0bskGHA7ry+49HOrEcfiyfMgt1g=;
        b=WJo7f4Me9JxXS+CHC5MMUEf8uuFI+oeKvD+v6Ibb9UNSzCjdzGkVhC6/7JePDCYVns
         WqDc7bGi2cTZK0gwaUmi9cKyWAzkSwkUqT3e7bk7byITQ56opOhdQHCuW54pKmrRXZqs
         0ul2uM8kDonAm2siPrZATik04NI2HkhZmkhWzWFN9yNeL8P2m3cP37m7vP9H8kkyUy55
         33nlI9gc7z7Z774mK2GgzSeS9vMBL3IJ7oqWdSR84n9gTQfGlj1DtLFc2VZdFF/xZXrA
         TVmueDDmUILM8Q4Vt7YZQjFwgcvOjYbLs1X50buIxGChpu63ad6h6P2FOYS+D3/g/vYy
         85UA==
X-Gm-Message-State: AB4q+uEaRf95zfsBMypy8zP5CESV6YQMC8kyJ3cVk1rR8kM7X9siH1vY
	eAnduFIpUVtMQHDl0uHa0Vidi1IdzgKRdvMuqAt3F92Zcubh/GpzDYAcxv9dMWqGebQ=
X-Gm-Gg: AZFdTZdmhe+GOuR2kCm51oBEnKTExPtKLh4pNazUcXDrm6QLdyn4mtDv4Q6cJWLZ+6h
	a4gJvKxVSK30hwB2cKjTS0gOmXV4lmC8Q4uJ2qqJQZcRpD1qDY1HpLQQCZGNj6/f2dTZ+Ev2ue7
	6nkJtMfOEi16vAUW2PxBRx44oRjcj+2Sstzffp8SpSpJCC6//WHyx2/sML5p8g/ueeGNMRgkU7m
	A9CB+Qxld19R5bg2J/uqJoIn7zUNdFQLPIgaekqw6KYOnKmDq3FB9e1VjDYYNBAtNHhuHNY7maa
	UMFdbXGx7d2ckzrFZfJVC9B1NwxZw2+2sCmf2QkUIZQ4XUFlnGzUJf9oDp2fIJx0qWq7jFRYJEG
	XeJsZwCUVxpStfTTRrKwvYogVXdGcmq/iZMP/ntO6m2eeLkNdzeUNYiX8veatuxHoZPWWK6fMl3
	3Qh8qoVsSORAd6obZrOr878uZfQkVS95RxyNVpQS9oiXWUcyIqIlWPLNMyKz49NUnai6BkWYNgq
	VHJehqN7cL28xksOxccJEB8YiBDon3VByaUK6Nu4Urw56UOUWMmQNCN+U+7DWK/kAeFKYcyMEeU
	QbgMKgja9K//j5Lk9jhOwkgRR2TiF4xQZpkJUA/fQ90t/go4LkPCISM7ntQDsU0uo+OdOS0Be8l
	rP0U7xkCZdwnVdk2bNITVapu37xngQb0ycWVPDdZkLX/NBKq1gceNo8hd4GMRj4gz/GSfunWTQh
	8/la9JuVM=
X-Received: by 2002:a17:907:d78b:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c566e4ef33fmr115269166b.8.1797388411022;
        Tue, 15 Dec 2026 18:33:31 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:30 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 4/6] cmd: allocate netlink error location array lazily and smaller
Date: Wed, 16 Dec 2026 05:32:22 +0300
Message-ID: <20261216023224.49556-5-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216023224.49556-1-GermanAizek@yandex.ru>
References: <20261216023224.49556-1-GermanAizek@yandex.ru>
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

cmd_alloc() eagerly allocated an array of 32 struct nlerr_loc entries
(384 bytes on 32-bit, 512 bytes on 64-bit) for every struct cmd, even for
read-only commands (list, monitor, get, reset) that never call
cmd_add_loc(), and for rule/set commands that typically record only a
few attribute locations.

Defer allocation to the first cmd_add_loc() call, starting with
NFT_NLATTR_LOC_INIT (4 entries) and doubling via xrealloc() as needed.

Measured on OpenWrt 24.10.5 (mipsel_24kc, musl):
- nft -c -f (4-table, 400-rule ruleset) peak RSS: 3328 -> 3072 KiB (-256 KiB)
- nft -c -f (router ruleset) peak RSS: 1920 -> 1792 KiB (-128 KiB)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 include/rule.h | 2 +-
 src/cmd.c      | 4 +++-
 src/rule.c     | 3 ---
 3 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/include/rule.h b/include/rule.h
index 09fd045c..9bd432fb 100644
--- a/include/rule.h
+++ b/include/rule.h
@@ -768,7 +768,7 @@ struct monitor *monitor_alloc(uint32_t format, uint32_t type,
 			      enum cmd_monitor_event event);
 void monitor_free(struct monitor *m);
 
-#define NFT_NLATTR_LOC_MAX 32
+#define NFT_NLATTR_LOC_INIT 4
 
 struct nlerr_loc {
 	uint32_t		seqnum;
diff --git a/src/cmd.c b/src/cmd.c
index 9d5544f0..b315b628 100644
--- a/src/cmd.c
+++ b/src/cmd.c
@@ -20,7 +20,9 @@
 void cmd_add_loc(struct cmd *cmd, const struct nlmsghdr *nlh, const struct location *loc)
 {
 	if (cmd->num_attrs >= cmd->attr_array_len) {
-		cmd->attr_array_len *= 2;
+		cmd->attr_array_len = cmd->attr_array_len ?
+				      cmd->attr_array_len * 2 :
+				      NFT_NLATTR_LOC_INIT;
 		cmd->attr = xrealloc(cmd->attr, sizeof(struct nlerr_loc) * cmd->attr_array_len);
 	}
 
diff --git a/src/rule.c b/src/rule.c
index d232582b..8cd5cb4f 100644
--- a/src/rule.c
+++ b/src/rule.c
@@ -1364,9 +1364,6 @@ struct cmd *cmd_alloc(enum cmd_ops op, enum cmd_obj obj,
 	cmd->handle   = *h;
 	cmd->location = *loc;
 	cmd->data     = data;
-	cmd->attr     = xzalloc_array(NFT_NLATTR_LOC_MAX,
-				      sizeof(struct nlerr_loc));
-	cmd->attr_array_len = NFT_NLATTR_LOC_MAX;
 
 	return cmd;
 }
-- 
2.55.0

