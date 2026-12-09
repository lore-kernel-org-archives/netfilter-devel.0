Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832985;
	b=whutFCX8spt3cRBD+60wOqUM6DkYhvmZznYOgIbw38wMrPysMNEJigFi+/U179izIMiR
	 qpS/8M0uxxo8s+8JHmBSSAv6WOdF20G07OXIQ42erZICXkoIRwQBwLrBeQYynsg0lE7tZ
	 OqgFq0mAR0cavFMcnq+YPOwHOp3NlYc6T4t+qcCM0l+7GjZEkuKz9MFl76hKxpotcEfNN
	 0xGdokJ79vaSc0EoqlZf6DTq7HrJUzLtdZ+CNwdomsMcVCS6FRuGfWkqSkiAMBi0HN9ob
	 Tc5JdUchj4oKwBHncTyfak9ZcnCwn9i2nwti5PHQpMQCsplZ1S4dIWkYiCZHCAFaACg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=pV5KWRpcskiEuo9fcUs2RZIDrWbgzYbWpFEXcwV6858=;
	b=P2sgW6O8rwCqurfcVe3bzau/osRJgZIgAvj32NUXRGgNsDg0cwrZdsVPw0+pWxhr6Zx4
	 d30MX8C4/py72chvtb1/Y7JgthboiPAZLVK18SjzrwciJtFEapVKX1YoUR0YauCW8Vx13
	 4pFnGXZWWmu4RtocSpn07KlR6h25/OQkiFM45a73jF+XNEhqcIT7zmcHFGa8rJUTB04um
	 OdCoUwqRudcWWGwrTtSYaTLulssOUXW/eRxP5L31krpFxE+JM6ICCXq/eUNlBUO/Q20sQ
	 DYu5/45SCwP6NQaJ4Gg5igQDwVq6N3T89JZg1LfYpscYjEuf43f9GsizcgbkOvwK2Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5m0F9QB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10DC606A31D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 16:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5m0F9QB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so9783775e9.2
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 08:16:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832983; cv=none;
        d=google.com; s=arc-20260327;
        b=N38QFFVuWn0I2HNUS0+5J+bq5Frw2KP7IDYu598tiQef9UrQAkLq/8uW7TJNTaMDUY
         rtzVVo/0JlGiE/wKafvOhcF23lVZ7U1qiOFIulLN2k8gSNBVKgMu078JFSvN4+Ex1zPF
         4je5+F94np3c/JIGNvCe1AqoOa/7G1ECp9n6uG+6PpPX3nuc0Gkh8HAxNeQoWWzT5ee/
         If9wli/qhEBQ3TojJtmHU9Y0PgFn3yVvsf0a/1poFr3a0uSZBy7gaksE+5/3jSYB2UE3
         S6ShdmuZ8FlDTbg8XhkjbedC971yt9PoXqPlRGwU6Wn+1cx3h0riy6vrj1qaLn3lDi/R
         ViVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=pV5KWRpcskiEuo9fcUs2RZIDrWbgzYbWpFEXcwV6858=;
        fh=94XZ0kbhVmGEa7CVQQn7x19t/0l9HgwgaJK+mk7Jllo=;
        b=cG+90ywO6aplBa+N5rwQxLQhlwNT7ebTqVcsQx/j+a5nghbqDTDE+WWEU+nV5UYIhc
         yh4ugz3hWL4+tftr6Xm/an5rVypz1h48Rxi3gH/k+L1dAmR9gM7rAbd+QtkKdds1ciRB
         UKZj9GaCcHbTs73jrBAF8IqpJhLx3payEkpkYbpuT/Mus3FUMecNE1FjadmVwSGzrt0X
         umxRiZQftC04K49KmDJjIF8xIJhdnSs+PGYG+GMFrl2oAkrDYQRtGlSO0n4qC9pGK/Om
         7wOpKOjDuY6rhgrgiWmnjxQah3+q8FPJFhE21S4w3cJQsv/osFVQHvCPDT5Qv+o+5jB3
         l0EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832983; x=1797437783; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pV5KWRpcskiEuo9fcUs2RZIDrWbgzYbWpFEXcwV6858=;
        b=i5m0F9QBvWoeipS/86QSzjGx1y2VnthlhUYA/hf6ERhkFHP/vDrKvsbKIkyBNOQ1wH
         8BDVI4m8bzfUT1rtXhHUM4o+9O7GrY7AwLnbrTK30udWBrf2K9vWEfQ1Sel/ZzXVwZ6y
         v+ea3E/vxlevHJj3VezYTMyrfNu8dTgEYWzXH+Dvp8i7p43Mkm3L7lH/01cS9FBcD+oj
         DLStaq62wEmwoukMU/ahKyudjnpCTdacOAyrpCdoBlQvU0u3m7YXUT9/DpxsVFmz/V5i
         05s2ntEyabTH7NDiE4yFSG2edgxBmkYZAY3vnKefP+bA90VjxW+1KUk27Z8MUllYKaXs
         NKGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832983; x=1797437783;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pV5KWRpcskiEuo9fcUs2RZIDrWbgzYbWpFEXcwV6858=;
        b=XfEO49cq1ZNPSHcBydhDA8rav6Fw35jPjz35bVqZQa/7Aly67q144A9pkqI9BFqRPl
         WIF10Ic1REJiOP2FOpiwzdidav5t4JgAJnkJ8e6+j/cykuiAi+tgynjQ/XKVgdWBOEYv
         NoXvJcroehOzGnBJfLoAWWlA74WgPJPndEWUi29Nri9gIF71HO+GxymmELjFACMHHZ1p
         W2KK57v8Gm6RQvhdFDFO7fVwtgrafjrfAS3dywAjUWIzIeAAKzqjAXg7kVJartByEVlf
         Wd6PlqeM8cnmAdlWv4t8+hhhQR3HdNuWhve65+yJUgyzAYqLhsRjY6rfd1t5s96wxC9I
         TrZg==
X-Gm-Message-State: APuU4Z+tiypK1M6WmJoXaynvazpGQ8P3ep2XcfrrvPVaMS7TxesqLrd7
	5d3YBQlnwHHtFJ0v9V9D8OMNROufaa/TrXVYeytFwvL6JelloEFnid3TGYxYhipthVLGoxQDQAG
	RkwyEaOWN2mktDOweDLpcQmUbxEOmii+KNt9X
X-Gm-Gg: AZFdTZfTSYEiIk9FMuUKrLTrIr0bROSvj/yj3N3PM/kF7gs90uJxjCG3GZAzqkPtrbg
	w3tSATgmkYSXgmQ2g7P5nt2XLwfFHguz/k1U4YA7bCxEjH3MbXE+GU1fNDw4IpM1FSyYzd10H9T
	pXsbspmYXYNl7+a13x0H3NpHO1efkkNhX51jwFt8L9K1unqUjRH5lWBF8UZ8mJlqfqAcH5p3Lcc
	u9hmwGxqyJWXYxO4omaGld9VWPAyYPHx5cnWI2Wa/oJZK4iBjYWroO0dUiF5XH4Gm1dRP3hQCmV
	i2vzd2ap+rAL1dpoyDsAqqu9oBR6VnbshQ8zNHuQcg8ZQBqZ5XfiDAwWVS7GfOhpcTuZEG4TeXU
	dvg/AG4WcKQ1FOXYwTXWSmkqmv3/hk+8w2OIwuGsFmzE+Bits+fun1Nq3UnNMLQ8YoJ+UnA==
X-Received: by 2002:a05:600c:3e0c:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bc0ed141aamr63267925e9.11.1796832982944; Wed, 09 Dec 2026
 08:16:22 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Abhyuday Hegde <abhyudayjkm@gmail.com>
Date: Wed, 9 Dec 2026 21:46:11 +0530
X-Gm-Features: Aa3M54rbBBgXJItVnVBaRLNZJJvlbCR1LTAIbE5l7jsJJc5rNxy7tQEvgDkfLMM
Message-ID: <CAEFiPMNLfXuweQmJuDZ1kRKw=n=wQm6mh+c72=YHCt_QLSF28w@mail.gmail.com>
Subject: [RFC] nf_tables: native stateless RFC 6296 (NPTv6) support
To: netfilter-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

A friend and I are planning to implement native stateless RFC 6296
(NPTv6) support in nftables and wanted to check if there is interest
before putting together an initial patchset.

Right now, IPv6 prefix translation on an nftables system either depends
on conntrack via nft_nat (stateful, modifies L4 checksums, breaks on
asymmetric routing) or requires using ip6t_NPT via nft_compat.

Having a native stateless expression in nf_tables would remove both the
conntrack and xtables dependencies.

Thanks,
Abhyuday
