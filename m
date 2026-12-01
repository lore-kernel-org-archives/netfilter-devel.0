Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796085732;
	b=X+elAQ0mQZwKpCl9nOM1dgM+VMynqzJ0yJq683kkddgQcKrvX4PoSMZrAugKEgAr1GOM
	 pPIqiTWPgxPmWwRHq8d/QU2PGmWwznueJFX4qXFkEupj3KypeFPrsM8OdVFrSDESx8eIG
	 S359pq3mQew58M6tunVgqXCRPEqihCMgc6b9h4EBJJ+0Ba75Vj4T1eqhG4L3XsNAquAhd
	 GRdx3yqGOLQOWEIPkdbT3V+lWMGl220WlBTFpE5g4Or9NWxP1rYANhVQqI3fdBLObHuzO
	 KXcUF7fx15n81gIsyP2AfHSRps6ZQ4fKtSRRklWnF7LVkB92pGoAU0ucAtnffsCxxMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
	b=tLwvFKTQovQXtTXe/ZqLDNt2cEt6ykZrzTi8P4vG5RmVTnKQ/tWm9TGn8UwKiHxVVtD9
	 qfrUF07SFmh2HVwMo+HW4aDoIfVXnJ/gPBWQZOHczHeeZ6YHWaKvucPETkP7tAkbAx7MG
	 +gg8+ZdZxEsI+J0VwtACHAwqHGaqXnPAaKjYxx4X2tjWs390te0ybGNgglANJqXzjBV5B
	 16DNiSpbYxUOjCG4gnvmZAMAOboUxZQaXw0hd8+k1AF5701YbABNTBCR/ANlhc1eziqxp
	 MXJm01SxZFIXPk1uQsHnvTDgrQe7AxrMyDWnTXMbvn4pqVAMN3qPja+oKRqinPu97Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543E1606A320
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 00:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543E1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0458cc9easo86581635ad.3
        for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 16:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796085722; cv=none;
        d=google.com; s=arc-20260327;
        b=WPDFeLXOaR6BRVGzl0KfECgO7Zh9aPXbq26BBA8Z/xdabqSWL+LnjjKZBqduGvFtVX
         8nnBx7zlTmmFQWuCM6X+mpJfrg1qgJVL2slMLm6+CTla35USFXLacwRTrv+VCLDLYPBs
         nRkUeEMdAMTNxy3Tb3rWTCamt4g+Kbfpt8bqq4mDQNXy/9G6kFpXXZ9dweEP/3KoebUn
         GbVCxoskvqFji8EA3+V4e7iqCKgReGCjXXCEXE0of9pqdNukAcA4PKGxKj6zz0UixT9h
         4MMZUhhc4Wx4nk3nb4i3ZcrcUuxQTh+cUq9OdyFdcqjYp2wnwM41J3HHwoYasr/RNjmi
         mlzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        fh=cgLOnzgtAC2+YvNerRodqvu1mt9Eph7XaOdodnxbW3w=;
        b=b1BG3RMvq82TXQ/8lqFd0RFeB30hDqOmeKS3pPIS5YlkrtTQ5i8SJmBilTWUFSszx3
         8vP/Ihi8KoiH1xkptAs0OZ1a1m/iI846V4yBLjcldZ+hcxTi8Hrp95AfTKL+kXOunBcI
         d78H0AVqj8GyKCccBZpyTpsjUbtJQLnenIsAj8/GPNGVlUk0RRSxZsdzQ+bSm8QsGeVJ
         MPjOvmeVoJAi8Hw9/s+k26YTcyJ+Bb4g5SAhhXB9HpvG/3ZaQRdcLmIX9VwuV33P4JOA
         n/Hl+/flXHyoSQwQITF0USeOxNrQbrSsldZRAr9cPYepDBisM29bhaxpL4ANCkVVMbMP
         Egdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796085722; x=1796690522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        b=GglvV/d02x6bk9vDLj8/+y/CWKL4g+cpEqgIQqZuAPE2GjYBq05OFDth0NEsc1dRSX
         6lOr6MWUgyFhNK5qAlIrVsA+aVF/UL/IpFKHsgUhKDHgx2hRNSJl5Wmd4Q7w7YVYmMqg
         QHn63rkhrqYRIA4DZthCyd/Jx3tbYZDjnre3sQ0mULlJ29eb4UvocGcfpTHeWzip8JCd
         QBDLkElv3dhrtZAbOOMmWhBPm2O30mf8UDEcNAVBn6CyAv1SzcxHR0edONkKebnBEvSb
         iy6/kUWB/J32nkWsgRNNJJVpGFPPEqGTkJ3DAXhRA1VEGPRrkpBW0M7tX8Xn4I+8BDeC
         P3vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085722; x=1796690522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        b=ze/xEu67crCkrLjD2yJAXS7l0+Tzi4glmHe8JvmE39nUFnkLXN9lOrSgulfNf9tM1z
         dBSiOyMc2fGPBaD+kJ+KtLvRr8OhxBeasWbZXKZEwYJqbwXurZirF8a1spDYShPNiwer
         HYgv7hKYC2sC579161YklJAeLWlbrZ4CCsAA12iNV9KglLU0VpP/6Kuy9hRlawXqjLBd
         gNqZ4vEDHHKdbDJFHFlxurBFpCtJbE9PCSqaEEilH9kCOYc1L/KAmI5CrOjzrDjc8brW
         K0NuWke1sCqZDrhAmbFYayWastBQrO2Dmp5rmsa/J6QMzOYUf3ADgwFdW9a2YnsbSfzY
         sqTQ==
X-Forwarded-Encrypted: i=1; AL+hErFFJF/PdyTE2ix7Aj05wlbDMy9oBoQ8AGjXzV6V1HOxSd2BjGADfmFa1FNe4e5D28ZAacAwzD04F3R53QHfBSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pTEI/454zJO9wCEV0+nTBATGFPqHwWmZ5mwYRr8uGXXtCEmMA
	wIqSdaDBbrnAZ7c9LsjfipFFYHhekCVqsn6zVtjH8T5LT2zJDF2Pa9OuJr9fCvGqTyzLM9x0HzT
	lk1Wzt457P8IRrjojAQp+2jg1PeCSUD5qwxkoGW9D
X-Gm-Gg: AZFdTZdKTrUHsbdK9IqDMNGb3dCURSvjI36IG/XZ0TxYpb9PhBeVfjIz3J3d/NVblhq
	YatzLAFjeOb2LOIXPOtqXLwCEHx8bEftypr9EUl+C/37SgYWzZrFarZYudB2F0ERq7/nvpXIDJQ
	REkRBwe4YxFeqyMpYjvZSuSAuxMLxGsnHMbWQ+wdnbJD3ty28lCC3ysUDvDXlwyLBTBlIv15uLE
	9XVJP+0nvCZMyQ8eP09cLCSX5W046uFsB0XTl3Ne1abqPzKrasP1zNWpgZCsHeINth5G32FvTpu
	9meD7G6I8v8de3ZG5C/rF9w/538zggrPzdC6Z71rC/CDOpUWxV1GWv0ILmoN2OR97uFJot0OnPx
	eNYQ0RyBxew+OwFhcD3D4dbTtZGMLDLvYVILeCHYVNtn6Y911MJYJqSZAQknNlHz/3lPi
X-Received: by 2002:a17:903:19e7:b0:2ef:e044:290c with SMTP id
 d9443c01a7336-2f03f1a1bd7mr364034095ad.25.1796085721666; Mon, 30 Nov 2026
 16:42:01 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110122939.45373-1-jiangjiehua1@huawei.com>
 <avMXzjF9hIcTVc9c@chamomile> <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
In-Reply-To: <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 19:41:48 -0500
X-Gm-Features: Aa3M54q-6ZZlJzCLGZWUa15PxgNO-n8FphAktwOkP_NJk9_uWD0oVLMIudXDNig
Message-ID: <CAHC9VhTQZ9iK1xSEzbT=8eOKDWhL8nw=i2tfLBXqvHgOGuTqtQ@mail.gmail.com>
Subject: Re: [PATCH] audit: fix incomplete NETFILTER_PKT records and return void
To: "jiangjiehua (A)" <jiangjiehua1@huawei.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Paris <eparis@redhat.com>, 
	Ricardo Robaina <rrobaina@redhat.com>, Florian Westphal <fw@strlen.de>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, zhangchangzhong@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 8:35=E2=80=AFAM jiangjiehua (A) <jiangjiehua1@huawe=
i.com> wrote:
>
> Separately, I changed the unknown protocol placeholder from "?" to "-1"
> because ausearch parses proto=3D? as proto=3Dip (strtoul("?") returns 0, =
and
> protocol 0 is "ip").

We should keep the kernel as-is with respect to "proto=3D?" when the
kernel is not able to determine the transport/upper-level protocol as
that is audit convention.  From your description, I would suggest that
the ausearch behavior is a userspace bug; have you tried reporting it
to the audit userspace mailing list?

https://lists.linux-audit.osci.io/archives/list/linux-audit@lists.linux-aud=
it.osci.io

--=20
paul-moore.com
