Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905131;
	b=YO1cV2Re5f5cQVwZTyW6xE4+2sICTMyImjxlI28km2zIe030ZOe+X10LaQjvxFvbSY7u
	 sWfAyhyZ1vNJFkrp4DCttCptIUAyaLWcPYfHXmK+L23hmcv1mxPte9HaEd43hDY4E+ZTG
	 9VeLStOrp251gidM2Few4VQKzJcU4oyyEwSrSLPzqv28Qg/A3beyXJBl+Sa1pAPh70aH0
	 0RwYW7xZT7bg0L+do3d9k9+cR1a0IoHmsnSuodGWnCzaw92HBRB/SHXaxhi83P/ZCZ0W6
	 lJ56xC1H+QzUVj7nkKUSZlyjbWMn72yS60yryMWf83GMC9nWLV3zNXISrKUW/5POB2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BevTxsHN3qvntSLiKyQw9pVQLdK+l8AbtDarqOYixXo=;
	b=GlbcvFTy6TKfpIinK0TYdt7NdAEJ/6zOMudWYMsfg3fn7LRRYGGqH5KTkm89s+dP+TKc
	 tF9aY/Qe/PuCJ8AAWOZXv64DXDlGZHF7Slt3SJ3ABTPwmFac9DxHR5uiOWuXKJtPFcRtB
	 BKbW9VN+Ui6C4HrQZrO3ExXewyuKNHVHu6zCVM7R7QlUS9DzvHwrSYnvWqFwS9qb3uFXQ
	 VtTLZZZRh061AIb8AFbuWUGmI60Lv0eSQ6iqyW/JeCbQ3RcKU1RCPiX/XL1U8Nrc+7I9/
	 7zMZD2qLOgZl544LfoxH3txP6/cqONSCzg5v0Nk8ejUYvqqyQSn7Eq3q7Wzctolm4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ut5A/74C";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5661F606A32D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 12:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5661F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut5A/74C
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4434908c88.1
        for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 04:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905130; x=1797509930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BevTxsHN3qvntSLiKyQw9pVQLdK+l8AbtDarqOYixXo=;
        b=ut5A/74Ci1PuJJ68QE1cOENaznAfgFQM12GeKu9lr6QALVxTxRQCfEoV4OYeilLQ99
         bsTVsrLbomhf0F6dXRzxk3MLiRk3BMCGBE+o+m3M9gg0ED4bOODWpHJgWdHYETcocSjB
         alLnkqHsCzY3dt2Q6t4J9zEwO/K8MLIJVnD9w50WsaYxqNdnfQXUfKLlp8/HwRgxKpW6
         QpNsBE0RxLi1nwC0C50doMWF7eG8UIWwaWx9uvL+I1dFFYxNvAvJU17/W+ST+yLJz3l0
         npLm2e+Y6UPQZBUvYFexB5ArIqmtnepMZdZ3rP/0SIV3Yocp3xRFTQddGe8g1GM/xMDv
         Xt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905130; x=1797509930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BevTxsHN3qvntSLiKyQw9pVQLdK+l8AbtDarqOYixXo=;
        b=RRELMF33UKMV7meXp9BLwQK24xcMAzFVsOfeNo2OmkwUvvcrBrxiiFHYJogK/KQg2U
         Xc5nU4CfjAyBTd+54X9F8zsN8u5T8SjQr2/YQi+LST05HXXVkIJB5ZjAm47WwpREL4Sd
         gZ6oUdd2EOZOy1YTuGugE1hRNkLGujcZ9TwUQqaka2Iryu3mMGZYdn8hHn2Sr8DqWbdZ
         8Rs2GLOdmKOxTihBkna8m7Gu6xbOMS9lrne+rSpdHWYu5Jm6MD9enabapQxdogqfLlw6
         PA4NlcO5GpiJbSYxdRAhaqI2emXYCZp0AVrN4fPru18ec64qQIh7evcQKpqPkzuXZVOq
         gdTA==
X-Gm-Message-State: APuU4Z/IhcsUez+dd/RF9cUPELt7ss8YD461Ri+8TBFiSLfeEFEU2FPg
	wzvCnwwNmhGajYFBx3znx+SvU+XBqjsiDbqr723gkzRS58zFiyg4fb2ajmJT51qP
X-Gm-Gg: AZFdTZda9TTvoVTU9tgYOH47GO52z/8UI0vJRRsYd5QRAn4L563nMWBP202in69bLFR
	Qfx8r0vNG+9js9VpbmUoutYTjRl8JJOkRXhqH/mUByV+vtCGuwK+Y4zVGEljSd0/1VX85dmtZRy
	CPdFqz2269pctaa7EQRsyeMBP8SdwBp33CO91IYx2b9g6/jPGxCElwyXvhtf77DTH9rZ7QDlA2a
	lOFa90PM9zXtcshfxMut8xLrcdCn5kjGvrwNuM0gZToboLWBFJJADdtWH8LpqdVQ93j1IyxQm9v
	o+7N8GDqMOVNied2ALrKNnav/fmEvFPNnuirQdLoaZKbCB373SnF41H8Sqvr17lcW7+JUu5XF9J
	PuzVerP6zBpmQPPJTfTL9BQwkxh4PeaGZsZkY0+JVc7jmBI5IfKwewFuX9XNcqW2vUtE3smYMKM
	ZCRLA2B0fRqqynvLOiv3xTFzZ/E6fzSvbP0kN3gedKVc20LNQxIzVM1dxOGH/vEI9DdVUvARlAS
	ZZTBhMY2ZO5q5/ZYLK68YiqJXdDRxQVuGuH4tcRPSkAIgU84KJQPK8XKezEhiUxRNuuKGDdxxPY
	3L9yOgKFukXxjQl9/l9SjByzgSD72FucE6xxrkxxqOmLyrztqhcYfbJSeNXYN0e+513A/o6sUR0
	dMq4Ptm6vOk/8Qzr/knTz1w==
X-Received: by 2002:a05:7023:cd9:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1b609a759f4mr1711270c88.0.1796905130197;
        Thu, 10 Dec 2026 04:18:50 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:1c55:12c1:2281:701d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm21998953c88.10.2026.12.10.04.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:18:49 -0800 (PST)
From: Pragnesh Radadiya <pg.radadia@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: coreteam@netfilter.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	stable@vger.kernel.org,
	Pragnesh Radadiya <pg.radadia@gmail.com>
Subject: [PATCH nf v2 0/1] netfilter: xt_physdev: defer br_netfilter request to nft autoload
Date: Thu, 10 Dec 2026 17:48:18 +0530
Message-ID: <20261210121819.50452-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axqCemVzNU6gMov2@strlen.de>
References: <axqCemVzNU6gMov2@strlen.de>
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

Hi Florian,

thanks for the hint.  v2 does what you suggested: it reuses the xt_LOG
-ENOENT + nft_request_module() pattern instead of extending
struct xt_mtchk_param.  The header change from v1 is gone.

Changes since v1:
- physdev_mt_check() returns -ENOENT for nft_compat when br_netfilter is
  a module, and marks the probe as done first so that the replay lets the
  rule through instead of aborting again.
- __nft_match_init() maps "physdev" to "br_netfilter" and calls
  nft_request_module(), like nft_target_init() does for LOG/NFLOG.
- The legacy ip_tables/ip6_tables/ebtables paths keep the synchronous
  request_module().

Re-tested on nf.git 6902a2bb7 and on mainline 07aa4b02beee4a with the
QEMU reproducer: the batch aborts, a concurrent netdevice rename takes
RTNL while modprobe runs, br_netfilter becomes live and the batch replays
and commits.  The legacy iptables path still inserts the rule on both, and
CONFIG_MODULES=n compiles.  The changelog notes the existing one-shot
probe semantics and the concurrent-batch load window.  Test details
and the AI-assistance note are in the patch.

Thanks,
Pragnesh

Pragnesh Radadiya (1):
  netfilter: xt_physdev: defer br_netfilter request to nft autoload

 net/netfilter/nft_compat.c | 18 +++++++++++++++++-
 net/netfilter/xt_physdev.c | 15 +++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

