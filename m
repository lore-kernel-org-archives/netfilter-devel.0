Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810843;
	b=DtdxDDB0c8K5hNYQdGfxTY0mzp0ykr7TMSRC7tULQETyqovdzH2tK0AQ32Vt8CXV5uor
	 lFA/5jP/fOj8kDSfX6/3R0d1IB9qlaLXRJAjXa8+Yv1kwt9bXD6O5HD+FGKU7WyDECPEt
	 Gin0atuoqkb8w1Sotqrf86Nyd7xPxBjOzmgmiPpCh5WwLIOX8MG6MwXyVoYZaFchEWU+d
	 CP/NHqjE/uPHSNyS+EiGEVhGjgbRCyU/BzGNdUL2H4VYHbe6W3lyRsjdcSk8dRBejmDeS
	 Swc5+VIG2g2JOHpovIIegIyWAubJppp9wLbBwQPcevOfopedBK/Lxp6TzdzAfa+C7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
	b=w/r/cfOcKuyWMwlY+q3D6C2sFBMyZphd7RlxNLfE3IbmlT7KwbckLqebGAvCT73rf3HJ
	 ySU4nTQ+nklRSWCQ1n8jgF3ttjyMnZ/wOREyo4kYW2B7IJLPY9BvojxkVbA3Y7AP+cSJH
	 88HJVk/8JrPDVQcGZ8IJkxPP/GOPMF8a8wgKuwAWY23YwtJOKuGGOZ9oLA50jBXqzaia/
	 yHd2niA8Wt9PqhjXiEIhd9fv2CYcGaMNcL15stiSfjw2Q2fE7itXC5pPrzyx1W1JcsA9w
	 lRgqjHyOm7Akej/W8QS90X1lAV/JM7x7kDdA/Hi23aD6vk1QKEAl4/EDHTDY+Es/h6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDs9DETX;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B057A606A32F
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B057A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDs9DETX
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so426531a12.3
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810842; x=1797415642; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
        b=TDs9DETXlrxzKE3EaU2z3iXICEFwyIegHbq9K5fJwOEKVp7OzevAwIiKPNsxXoFjUw
         R/LqX+T2Y1+ZmidTEbtwLHIy/Rc+zhV7TSZ8lAv6QtATmtVIdhX9DQRB2/LTTxZstb3K
         le62DJSQvH3qf+tjn42Aft7xxpAwoYyo8gskYp/SsUuJYkAwztTwepim3mceI6fEwSy5
         sNHHObdZSVTBIAhgKqdeb2e7R7HtHxypenPzAjMn6jc0z5fmOj0WbJCDyUTTl/z+mS9l
         SXFJthaXq/GE0pA0WeG49UqFBb+tgyoZ7EHEXlbui3yxDghDRbsflBL98va1ZY2NbEns
         EVWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810842; x=1797415642;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
        b=Ze2/jX3hFgmSf9MK6UWPfEyymvdMt+X0CB5d7rvfjlqnjRhOFPGsKepedN6ILh0k41
         a4OKDUU9VkaZYu5MnDnLtC89+bayuKAqCu3hSqnBxDPzHjiIs92opMeMRXE2vMC+j3iG
         le0jweNzK9nheg1BLtx43fVuGZGAjQTTSaoVHYaQcHxtbB+MWUoKxIJdkyvkpZoSH66G
         gJFVwELaK+NIYOUBIZFqyiGaX9IORZQOYXmKcHZZhh6JfbA/cO330d8ur/Ef0vkC4fY2
         8KQ/8TOWS1BPWrwChAXqqtqeh29j8VL8uxfCCYAOLC5OQAj47YHQsdWfsP0xHmtDI1EA
         61pg==
X-Forwarded-Encrypted: i=1; AL+hErEghcLl5ZUIDjEqLVM+4TsoVizWbrz093yMJwAxKWKapHWXtDuiwE0M8NwrIRX+1Z3kGTZp7jZ+ovMmWW+OYMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxkP1zrADK+4keoYHyDQmO7JqVHxOewMBGetuv7dXpra0fBtxv
	1ANHy58C9wGsaU96zrhBFF94gQXd5vbqHpN2PjI2/4fRugvLHGe+DhZZ
X-Gm-Gg: AZFdTZcS3Sy48o8Mkf2UM5abMAIxb/sHmklGFs0j9BpndA75/NPQBfY5MDyvIhwrk2a
	p7mO2znQPaMH88OzxK8BRJdtg+XIFmgknphVbh/X83n+lKPcCvxHlTIh4UUtK5gIzOpyZKLkxlJ
	hBqcPgRCSlhtSkmW2gKhAW8d5wVTy2S5N7gGP2MgmMFjER+fPKa/ZFyFP0w3LysLlNQbYBBcSB/
	NnuN7WtGhRmTa5SSEdF/VQ5CNC4TUlMOjwu40ifXeCR7EhuF/VTpuj9ncx7nwipjF49yhJInPgF
	Sb6QXebxpL/7or64DG++0NG3+8hd6Zxr8VUb817jM2dRyEUqoUbatBA8K07XW1ZlV2XF1Z3tR8+
	ychMfiqnwjZrt0QNWAXyKfYdhHM7wI8Eosm6i9EQSJQdD4qfNcB90U05w+1VAnbRZHCZEPk+u0X
	Ki1SC3Qme/ICbF52xfp7/bMUUZ0K+iugPb7VxEVM+bDi8gpvt09tD4oiG9wEwBb+VhK3ql4Y7U0
	qMZtCTWuaFPKaprfRXPYArRLhcozdHdHBHuRbZElszzGo7c8wb3vdAdRkn6OBPUO/dbe4uhijIf
	noRl8hiq8hPkFOguDDXxlIJXsxkeq0JFU1dZf/umxJJneK7DVPFs08c=
X-Received: by 2002:a17:90b:3dd0:b0:3b5:2cc8:23a0 with SMTP id 98e67ed59e1d1-3b86f3be8f9mr2954762a91.41.1796810841788;
        Wed, 09 Dec 2026 02:07:21 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fec1ab9dsm1326227b3a.27.2026.12.09.02.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:07:21 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject:
 Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination binding
Date: Wed, 09 Dec 2026 10:07:04 +0000
Message-ID: <334818c18490409784e5c4e378260c4e@kernelpatch.local>
In-Reply-To: <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
 <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
 <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
 <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello Julian,

You are right. A HASHED non-SYNC connection can already have a forwarding met=
hod such as BYPASS, and merely ORing the destination flags does not replace i=
t.

v2 now enters the destination-inheritance path for both SYNC and HASHED conne=
ctions. It inherits the forwarding method and NOOUTPUT from dest, preserves O=
NE_PACKET and INACTIVE in cp->flags, and updates the hash through ip_vs_conn_=
change_fwd_mask().

I will post the updated patch as a new v2 thread.

Thanks,
zhuorao
