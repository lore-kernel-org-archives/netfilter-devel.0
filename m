Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160898;
	b=c5dJHpZuBkIEiTYC35OcLSodil6j6UAUJfsKDM5TqXd30HoXRVCkFAG1ql9uV/l0NCHt
	 O3cfjBZj3OqstX0iu8yuOs9CNCmf235Y+fdYdBE7PmyZ/i9kF+zf5hi6eiYCu1AbfKcLw
	 7v26o79YfhVtv5hPg5aYTCdV4EYgQdYNSAirPIuRdCp5aP7ISFEyQubdPw/KF2CWALFBd
	 80nUwTwfpUusu+lUoQBFas8HO5fjgsL7Yr+FzBk5/ohIwbxFh1ff+slKgvBdC1F7ga8Sa
	 Z/B70ZmuiIxpvWg/L5/KMgnm5Fuc0TAzSO1yUgP1yhuyhzo4W+iVGMaxV18Fjsyobbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
	b=Ht6mDvmR3daODsXA920B5rFjsPKxPkbo7kGxXxou/Jus+u5yHMMvxXQwl3WRFTDcR8a3
	 eN9MWsQuPL05vbSCGmWtSHEeprVA8ZGzqScUE5BAT5nm+Y+HnUy5AsT04TXm4lsZlkob3
	 K096lnLyo0kbvUD+k3s0auK0gPRCJLcBydRUXO+Vnc6mu/8HvV1LiOCT1dRJJEIrs42ZM
	 zSruBBw/9/cFkXC5E8H8I4M6IJ4qdL6RLnKEyrPCT6BR9kVDXoDYWzw25aEzVHoeAXOTc
	 OLq/3oIDKV+CR4B8+GHaRxWT3T61gX+JdijO9R5WiFmm2eKcwMNnqWhHK3xDO6xfUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QffrmDOR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65C8606A320
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 21:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QffrmDOR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so62684215e9.3
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 13:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160896; x=1796765696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
        b=QffrmDORzD7xg/oQ5XLCu08ro5vDu6e3JdXNj2MY2jMlIF4w+IebZWcAf4KSfmu592
         wJbZMV2zKRmpukuC9/RdQk3UapxWiaeK072y4xuDOBOwuWR/n4nEKdqnj1k221Nvymgd
         2GYkOwwP73yBpLRbvb5w/BdrZcARoI1L2nz42YCscfJzEp3KpLA45sIN3+F1hRqonVoL
         MXIX8uVuJLBM4KlfUEPgFuj5kEjPYhkVfFY4N+Ycq2g18hSWrQ/pYr9IpojA8CuLMM2O
         b+CFmeRaucBCeLXdUHoF6XCbmmuj3erFv/ue8OHKPBSfPKz+Q6zUM1FM1aDo5vpIsiyM
         RVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160896; x=1796765696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
        b=NdJg9HsWO1UHfAMMPMomW5sl1B8AYDYZexiW6FGB2xAsxEGTdEc50G1RxqErXp73S2
         P1Dwu2pbMZCZgEIUeQtPuA5bdCC1q3nemAdE65wYf6MFzhMOdEUoLgK0TcuXlMnqjOx/
         alM4UH3lzgsl1yH1q1+nENt6zpxpKpNFeVkiqpw3V1NLtVFdDSLdJOE86eCmdLvrnA+P
         JmRXrN67ffoHh+z9GsMyYxU+qPa9VWj4XeejjcMrx1rRgeZLCX2id7bDjkTWdwUM5wo9
         UrAZcVsgfuiWJGn8eVXO2XWkJLUbwDE6Bw/2Lnjo+TMJatNWyTZa9Y9538bnHMI851nS
         /bfQ==
X-Forwarded-Encrypted: i=1; AL+hErHc8xhdu229SdBu2FnEU725OIPoegk+kVFt5nP6sZcevVDXE10cUkrTCsnmNNgx8VbxIoo2qgLLpMrG97qAo6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L2akdu5wuSnT9lfpiLyCnAY+BlDvgz3AYzhOxCa/SXt3tKKMU
	0hMJhrX3BO6Te715w9FgmUwlfpYkuaAR+mptTNKrnrYwIF4cNicqgeYj
X-Gm-Gg: AZFdTZeMA7wriGPwChFdXMAJeJOo5sjKvNDw9gpBc5GLQkI72KVbP2l7sUO47UI7OOB
	yURNHtqvmNruZV1PuZKJhM2aUG0+++WXme0JtY0+/mgw85aUTa/KRsxM5Bk2/46n333QgnxuvAE
	pbu0e9tNkvWBt5vUugJYUTPtQ9FfDW+3LsPVe+qJwi6tJIUJzGMagHnpErGmkTQtZCZmWy/uuHL
	D+gYRs7VBAw126V1jfvODnYCgS7yKRAfq3wIHqFZkaehCTUmXtcu1MwX9e745r+2ZlB6k4fPqA7
	1ZksyA8o/g5u69O8MnWuiTv+AoXcfr1JeaHR2NxErwGZ5xng1wIRUC114chco63vdYI3LQD6Yky
	lgisU9TlFk+LZfYUEu1mqb2JnbIC3tdosbtKnHAskRAudVzEdW92RZtRqmKEbG3gyZPmH13HwP5
	XKchZmsFdhjleqR4EivRZqbCbT+jNWbzdlO/GQwjTbkzTKiI6EJnCsVxx9PLo23FEhNIPOr1Z0a
	D9PVFB0YiIU1lz9CvEzbvrqe88BBvNHzJagIE46RvXNC6MAU4sohqToUDGav+Nm4zPW2Ermi/vR
	5NRr9iEKe8QMJXnTgRk+qAHlsURKLHVwdfn0
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr793059795e9.24.1796160896232;
        Tue, 01 Dec 2026 13:34:56 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9511:142f:efae:66ff])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm847120295e9.9.2026.12.01.13.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:34:55 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+e1a88d8b7e4cf6b51d85@syzkaller.appspotmail.com
Cc: coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [netfilter?] WARNING in nf_flow_offload_gc_step
Date: Tue,  1 Dec 2026 22:34:44 +0100
Message-ID: <20261201213446.1073301-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <auYpS96ihQOAR_UP@chamomile>
References: <6ae61c88.6552420f.2a0efc.0003.GAE@google.com> <auYpS96ihQOAR_UP@chamomile>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: netfilter: flowtable: extend ct timeout of offloaded GRE flows

This is the WARN_ON_ONCE() in the default case of
nf_flow_table_extend_ct_timeout(), inlined into nf_flow_offload_gc_step()
here. It is the same issue as "WARNING in nf_flow_table_extend_ct_timeout"
(extid 521f7e7e2b974abde99a), which commit 46ecda278f6e closed; that is
presumably the patch Pablo mentioned above. syzbot has not seen this
crash since the fix was merged.

The reproducer offloads GRE flows via act_ct (flow_offload_add() sees
l4proto 47), which is exactly the case 46ecda278f6e adds. I could not
trigger the warning locally, though, not even with 46ecda278f6e
reverted: in my QEMU setup the conntrack timeout never drops below the
5-minute threshold, so this relies on the analysis above.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
