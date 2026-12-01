Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158686;
	b=Ydy2lDAqu3cLJ65g9zrw0Dn+9TNWbn36W1iBQ5dIVssi7xGYIzTnO7R0GjfQ7YlqPN2L
	 XknCbdJBjv6ULTdLTW64FvAYpZMi4lGzy88WdhAYnHGZE4RubLHRHkud7BTOaFSuikoPE
	 QxOlOb9EbFYoPfiAZ7hBvmdCIC2KB1alLZYuTffW7gsAD59sx5jjQqYPXM21HQALbOr/f
	 KzTi56/b6Aj0+5EeuJW918C9wYUl6lVqt/feTW/MjhluT/zVOJV9Mngg5M+MMHOdQBgJk
	 c5MP9O4WVqDaDQzDdeZmpJnR2Ralb4tSQOAswPhE3X5qb9SobKkbrfkMr5nueArw0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158686;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
	b=EtrtNwEGYgdtp4k+P2egftfrx2X6nNt4cRt9Es0hjJg2T6B9uE+LGcAv7BatCw1Jj8nk
	 KjVFgDY05vDwMUj/0vjOeRIa1gPpXLhYDQ/zv0xPnXqmnTND674St00GU7PrmZKh7SZCM
	 Yy1WE8UKK71b78Eo+YNbu2Ov8fnp1mxyxIsWvu9sqInKAnBMG/wb4a8gWILf8bseTwk5M
	 iEjrL9StG9lG10+lFF8tOwQ7feITjs90m3Yc2RHJ9IvzwrezdoX5GNRkIChE8cFR2v0gm
	 2BLl6L8PVl+7OiP7sSlu4gJ1l5iLQrJ66qtoCFjhYC+lW+jUCVQiiNC1rFTM3TZQrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8SJwDcg;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A412F606A322
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 20:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A412F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8SJwDcg
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f04e3bf46dso91862645ad.2
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:58:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158685; x=1796763485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
        b=GdkrmAZOGzu+D3ZL6DO3QYZF5BE2huDtHMJoR7Tl2PghWexjGlX0nJ2Uj1+6cM4ATq
         RlLVmXr12IUlD0tWTPyPBuUA1xy98oyNib3iJKQJqhrRhXa0c6K3A7HYxiwWG4jSaYmV
         DTP7xh6ZQnbiMDxFwov6Q++//ZBPSfKHqycLJItGfuf5dSZP8NVPk63Wsp8z538j0nko
         nQX+sk6uAMqikWWGwSwQubs+w8E5Sq+L9f3nWsAwrfynQ7Y7u43kfbpPwRQ17l6U/Lhh
         HvAUrEW21/ZlRCqqr02NnypiF4ObSKnngNNIbkQD0f85p8jS4a9w3kecJ1DCTrNaumgK
         1oAg==
X-Forwarded-Encrypted: i=1; AL+hErE14CD74ZkDXCeF3d98+q3/iDUClMHLLcAFZssudvNEB2mlyu25q8OlSIqYA/b8Azvf7jJbEMHGZ57Zx5hzrWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gazhO/fCpqIvXtqMNyATHlO3r9rJcmr9LcUS2fspwloLoYNvT
	tVyJodZyd3/XWSL90L+aUkhmCNzBP3Q8sheUwizK32roZkaWNWEyX7gH20wLX8wQ7MjACkuYnCI
	5L1jIWoXg62AJ6ZbDP3BymmsOH6XS4lN6HSYE5UsMT09gFq1jYnbnKGtcE2XHWwhrn+zn7h+gp4
	oPprH0h5YUAfPMY9w7jmHSe7lLF2Ybk/sXszld3sGdk5C0pjVGBt6Ib+oqfpAySIRoelZ6W915T
	j5uaKtp91nxTolFwqb1d6pA3O2G
X-Gm-Gg: AZFdTZcu9TRyjCG2tEDiYcUfaCErFRQKpmraGwnsiq3uhULnmbiq8BPHCPBBRGKb0H7
	lWS016BlhoywmLtGhWzyzeV97AGt+PTwEfM//cAgKtfS4l7EOvdEKtQbaiS2ISh32iwKpd1+Dm/
	gkOJim7hvX/qW8oBn3hHFEX3sCVuwHFvqGApW5lPCBn/w7CfhInaDTjJo4RmkQWJkGFElgAIQt+
	COriFXL4WUSQJ2tt+2SRqLvoQzSl2xv+pnOzd14R9rrwQYrKDV7M2q0yEoIJJV5k81TEEs/Dj+E
	4cbhsKVDapFRCi+TwtU1K240jy9hpnNSNZF+AT13Kp2AsuZ7OXiJeJklSlRx4KjHCWf//A3PcGO
	jDYF0I1sagqvC32koYyEtMxX6QsiPNrkTo7XVQTxLC/xrf8GLhwhtvqZNWinerOoS0v24n5sxlh
	h5f3lN4/Zr0fOBwSwVJzUVSVRsX4l6CQbxcDMGm0hCgsw=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr41724303a91.4.1796158684821;
        Tue, 01 Dec 2026 12:58:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41d245549sm12504292a91.2.2026.12.01.12.58.04
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:58:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386ad819860so8400089eec.0
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796158683; x=1796763483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
        b=C8SJwDcguVfxCg1D8lDtgSUVMYe+tkWV0sOxkn84DN+RLyEbrdtKKG9kErB9QrVniH
         f7r6I9iTbGKAIk4tGSaoey6DVOqYrVRLVA//F5vNS2J6F6J9fTMGGJF85l6IZvUGdGye
         FDO1jewBCDic+cdZ2lXVF/q5NRRxvhYJ5tLd0=
X-Forwarded-Encrypted: i=1; AL+hErEp89i8GbDg8Nk2ueTWlluDfgmQRKvXu9ECHuydE9yS/rO0FuoRZirdynmoVXP1FiCqxHqKJfrQ+qHQux6zBUA=@vger.kernel.org
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-387307cfd9emr146221eec.38.1796158682801;
        Tue, 01 Dec 2026 12:58:02 -0800 (PST)
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-387307cfd9emr146175eec.38.1796158682104;
        Tue, 01 Dec 2026 12:58:02 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm93609806eec.25.2026.12.01.12.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:58:01 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Anand Gore <anand.gore@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Jozsef Kadlecsik <kadlec@netfilter.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netfilter-devel@vger.kernel.org (open list:NETFILTER),
	coreteam@netfilter.org (open list:NETFILTER),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH netfilter-next] netfilter: nf_conntrack_sip: tear down expectations on CANCEL
Date: Tue,  1 Dec 2026 12:57:46 -0800
Message-Id: <20261201205747.478614-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Anand Gore <anand.gore@broadcom.com>

RFC 3261 requires a CANCEL request to terminate the pending INVITE
transaction it targets the same way a BYE would for an established
dialog, including releasing any RTP/RTCP expectations created for it.
Route CANCEL through process_bye_request(), which already does this
for BYE.

Signed-off-by: Anand Gore <anand.gore@broadcom.com>
[florian: commit message, forward ported]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/netfilter/nf_conntrack_sip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..1e649bd2c0d8 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -1516,6 +1516,7 @@ static const struct sip_handler sip_handlers[] = {
 	SIP_HANDLER("ACK", process_sdp, NULL),
 	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
 	SIP_HANDLER("BYE", process_bye_request, NULL),
+	SIP_HANDLER("CANCEL", process_bye_request, NULL),
 	SIP_HANDLER("REGISTER", process_register_request, process_register_response),
 };
 
-- 
2.34.1

