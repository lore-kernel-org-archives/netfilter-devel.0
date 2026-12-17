Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510323;
	b=cKOvoH81VAoxvoWPc7d+YyL8eEY9SmtqylGxsMZ4T4ut/HPJOWeGavzStU5fTZPISWkU
	 FsiBX2GW+qIJEUyOD5hUU62E5WbOO18BE9pOTmpkJ/GO1xLKKIlQQHtx1D1Uxeh2Hhwy+
	 l98bBIEbffJJLYP6qc/ZmjajSoM5J0J6QNuZEQdB9UwEhLEMK3GCbLoTv52FX2MebZVmw
	 e4uYXy2QT1Q5jERaFQTOA80lmPZhYSFDX5i83zPwuzNtSb62PYA5aow6Njk4lXk2NlZv1
	 dx8GqqBGlSATwagAXZfMZG30Vg7SxVzxp3fMaq1jhFpGWyExm+/7Kew3AsNXNCx/kDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510323;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
	b=L6Oom0PY+Msp4LVYQv8rjF8zRbRhB2kt5k/CkdeMjPRnPXPccoPs2YHWEMDs5a9TkTz2
	 PP1TY70nISEeLOnAybZc9JHcVt+oJeI7xNXOuiU7UWeyuhMNHI9LutwX5+EGjE6O92HmP
	 GKTQRoKXqY0lSrcpmFYd1cRHcdr2o7xrboiOE6igHr3ADk6bM64q4gaFzyMLgmS9Zhx5T
	 XlbpTpGtTkORUCnG9BGXnVu92ddvTfRCtXbGwOY+3teMrcFI0UYNxGbZ/2yjJxmer6I1/
	 +4u8hWAEItsNVn1vjLY5AtE28jxSJB7fijArNq4GlU6avpe5t6RfcgZ2anKbPXOdHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="DJCk5s/D";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XPFjUjG7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA2C606A323
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 12:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA2C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DJCk5s/D;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XPFjUjG7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797510321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
	b=DJCk5s/DcvBMcBW76/a65ee9ckYBsMLe0mVbs5T8+TIV/1pWaAeHKRehnjfH9Zr3nO441X
	DUQmSBnghaTH7JShwfS5POw4Litm4FfBiwExlluDjvejI2Ju1dEUNByxSu6AvkOwMTiwqv
	TpEXHu6MxAxQ9TD9508b+VFkyU0aYtE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-512-vxaprCqyOWCdV-2UFMBsBA-1; Thu, 17 Dec 2026 12:25:19 +0000
X-MC-Unique: vxaprCqyOWCdV-2UFMBsBA-1
X-Mimecast-MFC-AGG-ID: vxaprCqyOWCdV-2UFMBsBA_1797510318
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so5277885e9.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 04:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797510318; x=1798115118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
        b=XPFjUjG7tKwydD/tjL7F5t6aD7xpw+ooZk9pqEQE4b/MC1W54pbGBLfYv/dhI9/y48
         5OVL6f/qx5ixzUvGmX1vseOAoWlcojb8Fy1E1VSqrkzxkxb+jSkNcDC0GP83D2q6Ew7D
         tdJf4DKxIT77CL7J7w0apiHRxaV77oTyBciR/6M0HsFbV22HtOTOKdvzrWmWP+ZOkjbW
         On/hKLm4LJAydEYkNccvJY9q428b6VxnTPcmgkhoB0EQpkKkJqHgC3XQz1bovjyOLfDL
         voU83zpe4yr5u2rAa6BHTBLV3atl3xpL/skN1v9oKyIdM4woA3WwaAEtlNSKBmKSSVSk
         J5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510318; x=1798115118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoHg5ovchoqF5aEXfWtPhJIeQ+cmzXfVALmLHjUS52Y=;
        b=nP/NjgoeS0aRBEubmars5l4enMgEW7HTGAAMmggkZXOfVht+YoQKw0ffL2yVnkYeF2
         4blMNIIyE2rtW5qaNNc4lxd7Q4FsU7kw5Y7786c3RQV6mcw1fVBmcZakesUXpt0fnIxL
         y6oR4JsmlWS9YUogvxTba/Y3NCKcBD5ZV+OjTZVLSUJ5vgJWFrXVz50IhU7sQsBcb/Uy
         jemw/ClJJgQVCFRUifBhEcLVQECdD342fqZ8RUdPFQVndKmAgX35K3aLksS26Fl7vn+4
         43q1N7Ghz7Q4SmD2QyCjlVxD7yXwmAEW71ZwS6RTAVhiVldVjEd4s9q+C2eGhqDURkAT
         FFOg==
X-Gm-Message-State: AB4q+uGnluhURYXYUqVemDbRXjtKJTTvocS0m64MarqaFfN2K3Us4PS5
	q/oPUerj4zn63QgTjv9LcTsugfxXUWp6rx73n6L/6ew30X0YKTmS1y/Q9GZEuNzZtLmMvrEXDY1
	MhD3wdMKBmvDr1HT0W+uZkBBIc7iKkcE/fmOEnrp76Hpa8FTGGFalL3zdDIiQ2HhdQXfgnQ==
X-Gm-Gg: AZFdTZc9TYleJJJAepf0i3yMybUYYWTzc3lYlx7fJMgy+yQM+el2dYoxoc2V77At7i6
	Z4v7GnQ+x1BKOiM2jNU7NURI3F9sjA0x8rE7x/aRcJ6NAvkZKgVZZnxYwlyON1KUhtCxug60fp5
	4a2htf4Hbi4RCgLtxEzBffhEiF/1Git2T3O6AuzQZhIfxCj12+sLzg3UfP9YnHr4MUQ9pJxheEv
	jpM4Ru7M3QevlPTOBM5z9Am73Ijf/c9f5osoPzzAH0Jdiw8RV2tgLn2mFKj+hPAxZeHrUinXmvD
	Wra+XrSAuZiW/MNZ1+8GyQaamGgzc9vlres3sJctMyh5D9sesFALkndAIlmYIG2RMT0X9qHW0CB
	uommq5Mrd2NUlVd3O9SNm/mpIV3QX6dzLkxcB9IO77s/WPRfomobyVguuii4o52tD16eoSKbOgK
	8glrYrE/gk2BZcmF1fvjIZWxDbptdDph0mi0ZBjtAP6mkhmNFEhSoTDNg=
X-Received: by 2002:a05:600c:a04:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd9e0ced26mr32784975e9.24.1797510318381;
        Thu, 17 Dec 2026 04:25:18 -0800 (PST)
X-Received: by 2002:a05:600c:a04:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd9e0ced26mr32784525e9.24.1797510318032;
        Thu, 17 Dec 2026 04:25:18 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm1523999f8f.1.2026.12.17.04.25.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:25:17 -0800 (PST)
Message-ID: <0fe08209-bc24-49f9-8685-41ee1546abf8@redhat.com>
Date: Thu, 17 Dec 2026 13:25:16 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment
 search at AH
To: netdev-bot+sashiko@kernel.org, pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, edumazet@kernel.org,
 horms@kernel.org, fw@strlen.de, ja@ssi.bg
References: <20261216015355.3183366-2-pablo@netfilter.org>
 <179747583482.3147.13315542055987519410@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179747583482.3147.13315542055987519410@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 03:50, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] This patch makes find_prev_fhdr() in
>    net/ipv6/netfilter/nf_conntrack_reasm.c accept only HOP, ROUTING and…
This looks relevant.

/P
