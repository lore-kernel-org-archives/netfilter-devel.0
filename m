Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461032;
	b=sxp/zjXTCWvOvLOnX7B+IEPsZnp/rnPFC3+lnOg0jmUZCHzoxNS5t5yyZkjcZQeKQ48g
	 TrbEBfKd7SZpAFq6J3nyBkQyFn/8ngLK+5mM0jvV5hwzAGxDXEOiXjQJr2Cf9pykQhqsJ
	 qqBiJ/7ynOQc1bB8J28H/2OWkINXxHJTV+pMg/cQjd2JjSufXaRmnfd4r59WAdrxxMYKu
	 MFdLYCjsnPQVRY+OIj676M3EiastKkIeIRPLQb5+C2O9FsaXlNVyHqmRvT08K9IS7urns
	 Le/G60KEVV2YcZtaJJdLYPRA59xhKHmZfSa8GH0UrUeYX2HmxwxItanEHFkLOtb21Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d958lAZQLPMxTfsW/73gtPabPuAOVBMFuBENa5BoDpU=;
	b=GEZB9hCscIwRtsB2Poe8DeE92fKjKk2CCZEOgw0iOsefRQzncz9TzcTIvtrtyilurB21
	 bucRv1wBwDCyfGEQwm7m1JHCjeJuzp2qwEVdpzTWHhMZvKoI8+ROb3qbp3iPe8RNAZysj
	 7cNbcQZDOehQYC3a1lFWfieYApREuVwmLDJeyMaNw5lPwn1ilzWFjUL5/g1xlorJ4JtkP
	 wA1iNNEwoJDRW+XVEFy7RtmfseP2Wu7gwvM7YFaBujIWUCOlViJ4ONxxYKYe69KLBq8j/
	 FtNRrxYXirNOIc/BiAq14txGoxgaFbrOUjrxFEGrvECw0IAAuH73lI9GKrJjuHha9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyWvFTla;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039C6606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 12:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyWvFTla
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso44240805e9.0
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 04:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461030; x=1799065830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d958lAZQLPMxTfsW/73gtPabPuAOVBMFuBENa5BoDpU=;
        b=DyWvFTlaQbxddbxg9ygdt79DYf5Ct0G/vUxn0gymMr262bZMEJIdqWbgNF8oHUuxa3
         zuiTjjnqvSBQn+XRbI/6I2nzHCyMgSBgLUYPk71zHJR3G2o1dfUm1uVQnjQ+Np3S535q
         12iOmXBCLKIfOSexfzJ/2KmKvZ9qQMGs3eYD4dPAZZWhfJmpVR46MrihJEWQCJvQgGtn
         UeYmwfkg5vHpkLGPE164l89K1dOXv/1wZrSYeCMT7nK2G09lmnd5GJKev6QPPOn/XU3P
         lda1bn5WXyDxdYtYmA+WgI4Cq1JtPvEyYVwKaLnk3oDKOOSBHbpw8UOJG7yrVHRwsJOu
         ZOIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461030; x=1799065830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d958lAZQLPMxTfsW/73gtPabPuAOVBMFuBENa5BoDpU=;
        b=lbyuUBCtMtfd6b1+sIJBrnrChWrO72N4m3eXCC0ZeW3t/Xo7+jBXMvM8819WH1bh9s
         gC7u0WCZk5azBVcu7cDpM1/KKc1SfYMLefOe29IZv3Y7ORlOkb0T4XOXx3r/nkYmd6GB
         gKqdF9FALVL+/tt7wBkJ9UoMZYjsEy3KYlDO9gRtiBcBsrykRjBWLwOguoSiFaAss843
         /45eKVcZpy27uCm2YrEb4QoNAmdt5rIVyOn9RJhZwNeNmQ5pyzNE1mE4Wa+LoYfAdt+E
         XHkvyQj6Ge09T1uIufa8RFCa30YqBUSLNXhd/U6cc4blKoiyQsfbpp+o0niNbXJjzeKY
         hvoA==
X-Forwarded-Encrypted: i=1; AL+hErF+FCtyeaTBIy/D70tYjPvLr6fY+A9AUCocA0bWIacHYQBUeEGWUekIZwIDasB3omhb+86LbfeMoYP23KeQ+MM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDuBfFnSm1jkOgOPSp2GWtCxPEpTfFF4uNdzHu9GgyFc9NP2SA
	5Ol86/Y8DQb0QZ82NnlrmbCxJXcEEWT4E82OC0MICA1AaT6u1c7Xzx9dPTwhf1pg
X-Gm-Gg: AZFdTZctW3rI+H7gIJp8C6wXA0iUXSHVn0SW5A/sWhbaO9xH+BIAJswzPo2ht8sEaOa
	dVo0YjAjz3Hqqa8to+fQZ5c9/KTBjUO/ll/zGq5qG2XRWERgTXBHfa9s0eMj8KTDDaT5dJd6DOG
	BkfsGL0uCoLwU10JNVT/vAlktEDl+1amaDqcWsdWibPASWRSttqYipLC/r+57BNX6pcX+nLu8HG
	Pe0X4BnvYCXXlbVoAasEcdmN9M2Po/XmRTs6B3DOAjfy00X0WoRiSsTgkHfJ2o6X18ZnVMSW59X
	EW9e6gFQJnkjeByN2pYFYV59/d0tn0LaPTEEPnYBxBOstFaIXOAAWNqfGfCE/T2VgvjznrcU9Iv
	pgAJvhc47agxwIsTLo1KQZQ1Zscxfp3yiUH6QetE09Qc9ibFxFDN+qqUaL9U3+hTvu/ftF8Aqgz
	fV6Tei7H30srA4OFBdlFCxQi3ZuOENyU6TUsh0AAoauzjeJWIXSZRiwafSSAMTG6ab6sFApmCpE
	8BiQm9iqF8TzaBjAiQC6vYdDndJ1Enu9Vts1zPEFKNTG89eQG1x6PCwD5E5Fk8uQB27/NMWbkyI
	NmDXUNFvrAemPZDpvRz0f4go9b3u5Hoe+oljD/Vd9HBT
X-Received: by 2002:a7b:c4d0:0:b0:4bd:9716:6a59 with SMTP id 5b1f17b1804b1-4bdccdcc64emr297647945e9.0.1798461030116;
        Mon, 28 Dec 2026 04:30:30 -0800 (PST)
Received: from Csonic ([2a02:8108:8721:1300:ab1:5540:f777:5b57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm50932984f8f.46.2026.12.28.04.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:30:29 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: John Morkel <john@morkel.me>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v2] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Mon, 28 Dec 2026 13:29:58 +0100
Message-ID: <20261228123005.9087-1-1904cruz@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228073644.19624-1-john@morkel.me>
References: <20261224170845.440649-1-pablo@netfilter.org> <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com> <20261227104839.90717-1-1904cruz@gmail.com> <20261228073644.19624-1-john@morkel.me>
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

Hi John,

thank you for reproducing this, and for the "remove eth1" row in
particular. You are right about dev == NULL: it tears down unrelated flows
and does not help when a single device is removed. Both patches follow as
replies to this mail. They apply to nf 4fce10a18a46 plus v2:

  1/2 checks NF_FLOW_HW_DEAD, adds the rules of both directions and sets
      IPS_HW_OFFLOAD under one flow_block_lock
  2/2 offloads a flow only if both of its devices are bound (act_ct is
      exempt, see below)

They replace both earlier changes, so please test them without
dev == NULL.

All new results below are from an x86 QEMU VM, with a netdevsim that was
given one simulated flow table for all of its devices. I have not run the
patches on the MT7988A yet, nor on real DSA hardware or with a real act_ct
driver.

> I'd keep the NF_FLOW_HW_DEAD check too. If I remove a device from the
> flowtable and add it back before a queued add takes the lock, both
> devices are bound again.

I agree, 1/2 keeps it. I have now tested this case: with both patches, the
add workers of 12 flows were held back before the lock while one device
was removed and added back. With the check switched off for the test, 24
rules of dead flows were left after the table was deleted in 8 of 8 runs.
With the check, none were left in 8 runs.

> I think the original direction succeeded before the flush. That's
> enough for flow_offload_work_add() to set the bit afterwards even
> if the check skips the reply direction.

Yes, I can confirm that. With 500 ms per FLOW_CLS_REPLACE and the table
deleted while four flows were being added, all four conntrack entries kept
[HW_OFFLOAD] in 20 of 20 runs, both with v2 and with v2 plus the check for
each direction. In the second case no rules were left, as in your test.
With 1/2 the flush can no longer run between the adds and set_bit(), and
none kept it in 20 runs. I did not repeat the part where you resumed
traffic.

> One caveat is that act_ct flowtables have callbacks but no bound
> devices.

2/2 does not check them: the flowtable type of act_ct has no ->setup(),
and that is what the patch looks at. I tested it with a netdevsim that
adds its callback from a flower rule with a ct action. 12 connections had
12 rules in the table, both with v2 and with both patches.

> For DSA, the callback belongs to the conduit while iifidx
> identifies the user port.

The list in 2/2 holds the device that nf_flow_table_offload_setup() is
called for, not the owner of the callback. For DSA that is the user port.
The request is forwarded to the conduit only inside dsa_user_setup_tc().
The path lookup (DEV_PATH_DSA) puts the user port into iifidx too, so they
match. I tested this with dsa_loop on top of a netdevsim conduit, with
flows between lan1 and another device.

Runs with rules left in the simulated table, with traffic running and
100 us added per FLOW_CLS_DESTROY:

                                             v2       v2 + both
  delete table, flow devices first          12 of 20      0 of 20
  remove one flow device, keep the table     8 of 8       0 of 8
  delete table, with a DSA user port         7 of 16      0 of 16
  remove the DSA user port, keep the table   8 of 8       0 of 8

Lockdep was enabled and printed no warnings.

Results from airoha_eth in QEMU, and later from the AN7581, would be very
welcome, above all for "remove eth1, keep the table".

Pablo, 1/2 contains the NF_FLOW_HW_DEAD check that John suggested for v3,
plus the locking that IPS_HW_OFFLOAD needs. 2/2 builds on 1/2. Feel free
to fold them into v3. If you prefer to take only the check from John
first, I can rebase the rest on top of it.

The tests were run and this mail was drafted with an AI assistant
(Claude), which also wrote the patches.

Thanks,
Manu
