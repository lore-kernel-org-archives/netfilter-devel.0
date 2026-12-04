Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404462;
	b=4m04XXtWGJNG7dqBzOgFnyhD/ATk4lYggvg7JuQ2PhE7+pWwBWfQV1uIahalVn54/bKz
	 phs7YLkp0pIDdllM3Dc2Gj8p3rx6Th/ojq4cVZBu04NZxYNOabuiEQ16U16/vQqCJLo0p
	 jZRfML6r1VbaABcDK643T0oPyMnzKlOZSIste+ya3mV7u7JYZw90P88k0E3fW21/vriop
	 8Tn0/nx3IC4S7LPGD+ZYvp3l4MfvddA7Rl8cNNis6/6ZH7fFG200Y+E9utSLw5jVYHP6r
	 olV3ZfQBRgKdB5UB0itQL47rIMkfXo4tL0jeFXw6vcnH2gmnQpd32WGodJ2AlYTt5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:References:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language;
	bh=9jW+aFUSPFJSYKX1lGXc3Ajg8lj+IB+8L9jdipijTw8=;
	b=1DaV5LVF1o1iLeOJbLHLwGPv9WQmc+IuT9X8dFRnmdstVZ4+XQrsz6tMPMKBz5l3tGD7
	 +arkQyDYu6tPuBuHhMo+d2WMwjxRES16VaA5LZL2B4/JDKoiL5T0/MrHQLKJTcYFAxSVw
	 DWrijx1KGDp3MpTerQGV5BGRrI0lb+wgWmb3e0OdxQG6ex7A1ho4495oqr9TkhcsRh80N
	 fgkRzn9q4JQrcPerVGvz+6PwCcnWVZtIP85fdW81ArLZVcple91MXpBp7LYyCBfQYi7IF
	 wn+iuvXiCb6w949oPOErfMYaJyReHtgwF6wmo1gib/IAiDvr7Wg2yIBrwf/jsJPV2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw3cEJQZ;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333EE606A330
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 17:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333EE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw3cEJQZ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d26094beso10332147b3.1
        for <netfilter-devel@vger.kernel.org>; Fri, 04 Dec 2026 09:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404456; x=1797009256; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9jW+aFUSPFJSYKX1lGXc3Ajg8lj+IB+8L9jdipijTw8=;
        b=Nw3cEJQZ8h8bYKaZTtNAogRq0wG1pJQcnCKgDNwaTswLYAMnMqi6/Z6NEXjL1z01ji
         UpIPmVVgtmwwwaVGmdWcztl9mdIow215NBmkWAsdatJnsjO/g/yoMFt4UNFXihuO7dy5
         JKsaxSkIjCs/S7OVzQFsQqPbmnoekAluByoxiL+0b+qQly2gYPbtp1VQY75wfLzG0K+i
         cX5OV+jvR8OQ0ELssK4DEwE4yWVut/i+ffYig5l2Yd+5fCKg3LxMh4hdH9LDlAnEnGmv
         QDnw1LXxC97F37At9wq+53eGxdB9I/EyGHxaaswecBD+I+IClbJg7CIVuCbvOSrxIb6/
         Ue8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404456; x=1797009256;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9jW+aFUSPFJSYKX1lGXc3Ajg8lj+IB+8L9jdipijTw8=;
        b=QyKsUCtPmo1RP6p6GLbWV7WXMPh3+hehynC/Pp55PcqIFnGLLxlidzABp4y/EutnVG
         Pmdv6Wzj3dXpyymOZPyI9D0LXCyn0i+oztnrv7HmuTaJ/e6k8FgBh96BsuFUfXHsCkCY
         jZ8Zprvv3CmU7TFilwqwRqe/Qf8LTXP+nFS4+po8u48mxPc/gFZGrlRZDc0rEq0x6S2T
         KyphyOokUPOASynrYPtMSr57g9zbjpgtRDsEPjYo3zljB3Q/bQIqr7YpZhpqajqC5tmz
         O0HPnfDiEsATR1NrFsdgnEvkvqnl6ehG5ctq5gBdOjRH5R/qk9dUdwhH5Mvcf2tzYBLB
         Ae2w==
X-Forwarded-Encrypted: i=1; AL+hErHJZqWY1f6dXMexRPAkiDxep5ap2cw2w27j+d8eczKDT41DGBLrsud9zUq7S1U1hw5sY5QmK1suPICPWnPcCpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzeLhYZRZgFI3VioRvJaD42OksfGQ5La3yHUNSwZRa2muA/I1b
	5YwxXcIORvXhWuJ//z3D8OUJyDVxB/elxmCUxYhyqNssJCC+JOCFtWWNO94YmIwY
X-Gm-Gg: AZFdTZdOtfhML/6UGeoivYAbGyojTDzo/8xHxPN14Mhr9So1kqPat2H/Qdp9yJPqQBz
	4GVNF+ZbRRn5an3/RC7LZ0P/s8+dR52irk9C9LTGkhrOYUX6tAJKoCAOziWyMyM7y8vgK36mdrR
	ULN2v1Ki2UNl/DuAf1a7mYO9nD+9dliudtUwIooc6iyQw1bGwX3dAaou8iyB3+E3I6XcysOglf3
	ZyvrjE1aV/MeJeFrnXxbv0Ngjv2z6RmbffOEQDaxWy3iPd/ZDfpUbAq1Q2FF/0u2BXj7o3pTXBc
	vXlPUvRQ+qWez+SHR56/JNnm9XaQUzmrMScSQ6OSPVWjWlAtyR2oj8hHJQgYSPENS9nHw0cfQNO
	FErMS65PECi8x0xdSISHaAiCD5E1i62vPAzSEu4Hs7RKbkXljDqVm88bBy1nbDAaIWjnQSIrnID
	vG6ZoW8VRcwymTV4uiD/JPBBwWNfuom2xdn6Ei+RhTVjRvyx6P2mvBSUNeM/F3bnd+hHBnIXb/5
	EBfwVZqZ1ajRdpyyIW+19bL4ebySbCdxA3T9tIofd1R6whH+xkf47SOXvRSfvmNiRZHobvWTEBL
	pj7VgOkIjnzOA3EEg1r517XCgP7mzACqzvc8Cc+yTemGJms7g/cc5osXCiHON8bIHwvs/qhMZsf
	LtX5jWYcaHGIRHbNT6zjSdy/LIehwAM1hdEA1G+Sd
X-Received: by 2002:a05:690c:692:b0:8b5:341:a113 with SMTP id 00721157ae682-8b660e0da81mr13078017b3.64.1796404455882;
        Fri, 04 Dec 2026 09:14:15 -0800 (PST)
Received: from WIN6DK41G9CSL2 (c-73-46-105-104.hsd1.fl.comcast.net. [73.46.105.104])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm12434417b3.1.2026.12.04.09.14.15
        (version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:14:15 -0800 (PST)
From: "Brien Oberstein" <brienpub@gmail.com>
To: "'Arnau Valls'" <vallsfustearnau@gmail.com>,
	<netfilter-devel@vger.kernel.org>
Cc: <pablo@netfilter.org>,
	<fw@strlen.de>,
	<phil@nwl.cc>,
	<coreteam@netfilter.org>,
	<netdev@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261103222243.445644-1-vallsfustearnau@gmail.com>
In-Reply-To: <20261103222243.445644-1-vallsfustearnau@gmail.com>
Subject: RE: [PATCH nf] netfilter: flowtable: remove hw flows before unbinding the flow block
Date: Fri, 4 Dec 2026 12:14:14 -0500
Message-ID: <151801dd8412$e3a96470$aafc2d50$@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQG21iL+zJQTO7IKYslaHJYnX0HiX7eaeBXQ
Content-Language: en-us

On Tue, 3 Nov 2026 23:22:43 +0100, Arnau Valls wrote:
> +     if (cmd == FLOW_BLOCK_UNBIND) {
> +             nf_flow_table_gc_cleanup(flowtable, dev);
> +             nf_flow_table_gc_run(flowtable);
> +             nf_flow_table_offload_flush(flowtable);
> +     }

nf_flow_table_gc_run() here can run concurrently with the flowtable's
gc worker running the same pass. Nothing serializes the two walks, and
nf_flow_offload_gc_step() frees a torn-down flow (a hardware one once
NF_FLOW_HW_DEAD is set) with flow_offload_del(), which has no guard
against the other walk doing the same to the same flow: call_rcu()
twice on its rcu_head, and its route released twice. Outside the
worker, the pass runs only on the nf_flow_table_free() path, after
cancel_delayed_work_sync() has stopped the worker, and
nf_flow_table_gc_cleanup() runs its own pass by flushing the worker.

Running the second pass on the worker avoids it:

        if (cmd == FLOW_BLOCK_UNBIND) {
                nf_flow_table_gc_cleanup(flowtable, dev);
                mod_delayed_work(system_power_efficient_wq,
                                 &flowtable->gc_work, 0);
                flush_delayed_work(&flowtable->gc_work);
                nf_flow_table_offload_flush(flowtable);
        }

Requeueing first makes the flush wait for a pass that starts after the
teardown and offload flush in nf_flow_table_gc_cleanup(), rather than
for one that may already be under way.

This is from reading the code in the nf tree; I haven't seen the double
free happen. Your patch has run on a MediaTek router here for several
weeks, and the change above for a short time so far: in a firewall
reload test with a flow offloaded, both directions are still
invalidated and bound again.

