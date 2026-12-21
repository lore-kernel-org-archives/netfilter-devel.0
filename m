Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876890;
	b=VimySKpMTPt+Suwt22p+TyAVrLc926YTn1gZGO+eXTFBNb+b0/k6Mfw5soNRNpzIdl9m
	 YnHrFMZEDahFk6PJ8D3ejwXzyuaPU3bTF63KNXoScHYr6oJfWFWxQvZBvDnUmgwPq9Wyt
	 F86BUPTc2+ErNo95ORHp++EimCIVrc3/qZGOHibqoV5lWcegex5/d+6Mafh54PDm14w9J
	 OnAxL/xd41yBDhYSDS/ut8g4TQSnCO/gCpj9jPX6zfRKgOgicodFsABklJV6tn51lSLpc
	 MzNx0BQAR55FhiHGrz+6dntk04eLshpA383FnhTmf621f5M9siW7ZSlFRxkMzTF2+VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mFp4FnPQKly8qeb2rI+N6/yehDwquOsd5FwlzM1jnv8=;
	b=4UwyQjl8TvHmMmaj1PWePQq7xDhsToeih/kIUd7uoGQDoYvAuOrVsKalp/B8tmbk1Cdx
	 w/HFUCTVomS9s4u132NncnJOG6Phuqw4vc3dm3O9f3uYx43v/YrkkM74RcbczML8JowrN
	 74BNUNa6V77yCNHs4mm75+J+5wZTu529Zj+eHRAfC1izFPYesdwi92N4VLKCnxu1puDS8
	 RfgQAwnCOUxoYwVM7HivWopVfHQuvBT+68LrWt1zWyZJb6Htun+ZnFy8UMHwk1YNET7Er
	 ZB+OI+Zrx1V1dX/Xo8P+7sE1mEVgi18YfBn8uY1XmAKJ7kc7p8UC4M6M9/aVRNedfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXwj65H5;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D0C606A68F
	for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 18:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D0C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXwj65H5
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso1007686241.0
        for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 10:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876889; x=1798481689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mFp4FnPQKly8qeb2rI+N6/yehDwquOsd5FwlzM1jnv8=;
        b=gXwj65H5MAqdJXQ+/H4ChnQhuYvLtZpxfpQ3Xx3sFLGY9ftjXNXNjvHXTntyE2eVU9
         zfkFdyIpn4wbRTx8q9esQKj5lPPMwbdAvc8b/G6mLgffbj6FKVxRGiu2IaNYjn3nUwQ2
         ezj+cT7jjNPacn4WB5FtjC1vsdM5kGpb4A/LRDtcomhkxvgxNpFyTgR28/3ppk65vqlv
         hBrcFVoRc226rgzpFM9OZvp1FZvjR3mz4y5Xgoy29jpLHP0sXEtuRk5Xja6HbunytfV3
         pTB1Tpx/OUgxKKQZNtTBAwph93msHPvh+fMpg2HpASoN+jLcq9tqSfD+/6V1bV/BnTPi
         4+5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876889; x=1798481689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFp4FnPQKly8qeb2rI+N6/yehDwquOsd5FwlzM1jnv8=;
        b=GKZHMtau1tX8FO+QsxvUiH96kB5itvdvVw33oBe1PAaAX2BeHOK8jpGLgQ6OCEA68i
         gQnD1/xI5mistx0ZxnTldG4rPHY/t8a0htQafee9LxgwLYXKkMbeK4T1mGZ4ZBRn3J37
         ZKHxeUMNB2UB+gx8hAWEVTOGPAb8SQOzzE01odobgnsTL/Wz4DnUmDR2Dze1YSpJDqH0
         LrGVUh5ulbi3ZzeUQphSrLjBdgnUVho5ldmpT45NEd1lt+HHdKrlUJv7Wym8GaYCpjha
         5gV4w5pz2zGXvib2AOcjQpPnj6YNPypz+J/osvFh6g/HjKvQTy/xLKG7bP9RjxFREAnQ
         I1kg==
X-Gm-Message-State: AB4q+uFCfMfRP3l4BuHQVmhGFVCVeWQg1C04ijlw3twezRRqrbIBTJ40
	S4BMeQKUvutnla/L+aLa2BJJnLURlcpPO5trYGX6hGQgxrNmR5hCJ37Mai4TtQ==
X-Gm-Gg: AZFdTZelFTYz0uFj5lSRvD633dDpKlcoNTQ1pMR7HmU0CBTRh1krxqm6zabJ3qbJfSN
	fSS/NVD9T1z126w97RzmVjhpWJP+ufvOLL06moouwt0G4XmooCjkuaDikhvzLr2bUkTq2GJgPJA
	RhHnZV3N3xrod9OxALSDy3OXDELbOzimGvLam61eHCU/LUenMk+dTdGSkuhAC+rq+PxpfxGSsli
	JVFM2xOTL67xCXyi3S6FKrnHdY+VSzyw8/tNXI2JkEKKKZ002vKGYpZLA45ndFGPsggHYvxlZY5
	PfkFdp0dZaIp4nL75xS1iTu46O6+t6HlWyskHQq9FiRbQVa/U+fFyIHLVIpE3AJf0LEESPYxSNW
	eZgihvvIoiArs8aA2wrrs2zQveWTbPyYRIWAVgLJOgmbe/XOzmhsqzHuLCdgqjbRbOK6ggV1Eui
	8Nouk79hLtqk4UN9kzTSJ7FrEAvQD4E4qkfL7yd/daWm9VlpFCm2NDpopx4Xcdt4aqgudyKzcn8
	ggk6Qtyp+xKRJ7uZK3mXFv33beY0njSckKIlhzci7It0SnaKWaOh05M6oum0kgw+8W3k4WutIE+
	ppv8mFhp+UzKEzeXFO1KQa1gBypjeG8sTZibJo+zcIN1hrKU4AbDVpf68eY+XCnPaBYDsbZ/9JH
	arV/psfOgauaREIdjJKNiKBfS4sITZJNV7HUquqGgStkkM1aOB6n42EXm3dvlGPLAvuJqx9CTnE
	4vKdwpuSVvqTRWXBosrmB6fy/vGBDwc9EtsaPBnOtHr2QYBpDrPuHnxkwF
X-Received: by 2002:a05:6102:f9c:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd90846cfcmr1944051137.7.1797876888943;
        Mon, 21 Dec 2026 10:14:48 -0800 (PST)
Received: from localhost.localdomain (pool-174-112-219-186.cpe.net.cable.rogers.com. [174.112.219.186])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247d3asm2172830241.8.2026.12.21.10.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:14:48 -0800 (PST)
From: admardare@gmail.com
To: netfilter-devel@vger.kernel.org
Cc: Adrian Mardare <admardare@gmail.com>
Subject: [PATCH] Fix memory leak in trace_print_verdict
Date: Mon, 21 Dec 2026 13:14:24 -0500
Message-Id: <20261221181424.463057-1-admardare@gmail.com>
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

From: Adrian Mardare <admardare@gmail.com>

The trace_print_verdict in nftables package does an unnecessary
xstrdup call instead of using the original trace owned pointer.
This leads to a memory leak per verdict printed.

Fix it by using the trace-owned string directly.
nftnl_trace_get_str() returns a pointer owned by the trace object.
constant_expr_alloc() imports the bytes into its own value and does not
retain the pointer.
expr_free() frees the verdict and its constant expression, and nftnl_trace_free()
later frees the original string. So there is no xstrdup() copy necessary.

Signed-off-by: Adrian Mardare <admardare@gmail.com>
---
 src/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/trace.c b/src/trace.c
index 051cc12d..73d0dab0 100644
--- a/src/trace.c
+++ b/src/trace.c
@@ -64,7 +64,7 @@ static void trace_print_verdict(const struct nftnl_trace *nlt,
 
 	verdict = nftnl_trace_get_u32(nlt, NFTNL_TRACE_VERDICT);
 	if (nftnl_trace_is_set(nlt, NFTNL_TRACE_JUMP_TARGET)) {
-		chain = xstrdup(nftnl_trace_get_str(nlt, NFTNL_TRACE_JUMP_TARGET));
+		chain = nftnl_trace_get_str(nlt, NFTNL_TRACE_JUMP_TARGET);
 		chain_expr = constant_expr_alloc(&netlink_location,
 						 &string_type,
 						 BYTEORDER_HOST_ENDIAN,
-- 
2.34.1

