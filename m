Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796769353;
	b=RaNHpA+qVfTMhGn+9GLVIj4LngyAJHxaw3EhqcPgBBDwm0zzHgZn4eu6ZIW+kjadsKFO
	 hVTVEOCPMV7e8q53yCiTTWT08jURDJhQVOMKsa9xD6zx6MRsySvDtZW0FiGKmK/UAgoSz
	 rBLJCzc2rSbko5KzF6vaGmIpL72//PUeh7ogEXUxdOfffvFXfYSWwb38L6rZ24ZzCSbe7
	 zVWkGn5sDWePu2MYfnQgGmzckrzF0qplqIZ1/usGrZu6NnCc7JqVfQ3jiwKFsmC6rZiCl
	 Bar8MDWBd8IvwNv5n0RY7I/cydpiLXkd9KE+g4oLD7dK9nkV4JvE2EUQ+ixGw/if8YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
	b=q+v5WPHrDLCtDOd6hskbVLMYjyvua2zuc+x2ii4U1rgublRTp3av+/pqT0MEPicxnlot
	 VEyNC56ybtTdVJWbtLYtFp8ZIaOTb5hUwScIFk2iqeuvzoRnbcs2mjYqk2T3s/TPMOfms
	 XW01fLtLr2qaL+Ri6fwOa8ntsD9z8Z3ZIMtqJhQXYWMflTnS7y8f9UjOZgjKCHGIsOm8c
	 nB8gEb8IQqiTkmZWmqeMfXYNECyOBIm0H59KbEz2yJ3iiwumv6tGJ5slDnKUYkyJBT+ye
	 8JBlEX15ZsyHcAL/53Ybw596VDoAOZPUCVNUfxZY3ZC37gxVFeT4LpPBCavlZtl81RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=hwRygR3v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C530606A32D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 22:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C530606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=hwRygR3v
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso113652fac.2
        for <netfilter-devel@vger.kernel.org>; Tue, 08 Dec 2026 14:35:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796769352; cv=none;
        d=google.com; s=arc-20260327;
        b=o7ezFHYn5KuwS14/I49geFuhwoYSSHfjT7DwoMUxf7SBHANLb4Wn5TTJVBe3EGWyU2
         nzrq8K5W7vQtjOhmeE5aGto3u0m9nOg0Po1VSIaXnn3r4zmySSfLQM3Vl6Na5r544jwC
         pw67lSMRd0RPD6NPCQRnrlVNa/jnNosXtgwrSYUTWDfBbADBeD0s6P7Nj/dAira/baWX
         LTNe6Zcqxg3u6ly/q81iBqp6J05NDvI/GSRw9TeBFXTBEBY+trVGYakXR9ZE7yLT45j0
         U5H3gDpq2SYHSy6JfGEJNMD3Cvi+lLG4JLAyJehmw2xOUjkrwsuDgiXaJnalodb3I9Ah
         HUJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
        fh=WEWseBSCtJd5S9g1xUKIyksV6Jm7f3PHfYhhW7HvsPQ=;
        b=MqPcbeAOJFtKaLMYFngO8DoqP4RMyb1+9UzHKa+I8MaoahX+DApPpFl1Cp5XbL6mvY
         7Q/cSVZq1KRo9CgID+DaR0qub+BPB8RyY8w/vyqLOLCFvXw8U2mJcBKWcXJ6Wq2IHD73
         awq3576c8UHd2dsb4ECUoqhvW/t4ntL3dk8WuSAfACSO1WjkcBzsWS/rwzn1ZQxpIwQG
         lA/fq63UK/7NWG49PXmsBp4z62FU9XjimzlUfuYJCHDvmJA+tQ+/g8bg8pNfq0jTuzvV
         jshw9sgmdw3WxFpzM0PgPqJgAY95luXg1vPh+HwS6bO6FpdDGtjZVDXkAx2BASo0KoEM
         FWhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796769352; x=1797374152; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
        b=hwRygR3vvmt7tH0KYIr4yY9WZizj4aMsirFR3MlozNz0ckBXrizqJBDM1Q2NdWG0lt
         F5BF8195UWscciMj5AqZ1TrS967/8YDbhZWlLdh8pzbg8PUEuWmY+blLz2ihHHGZuC08
         aoy2Mocgyj6lNkkGvSCR5LcnuicvDug7ZcBzjt/kRE5ykdGHdOjHWjBiS8IARP3vg+fH
         tY43B1SeM5H1j1i0hc/sHZ72b6wNpZPo4fXByzBcXQELWdB16x6IxOGyZSHsXDxyn36N
         /2QosLzbCVVBr3g1SfRQkbL5pHyQYIyI/RydXKbC9+k7DqBOCPNBPHdH0x31hKYV2Gfa
         pImA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769352; x=1797374152;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
        b=pMoG1o6TMOMD2r2AKTdmD99Q58Xsc/Soi6MqadOkDLITaN/iDbch0SRT9JxXN8KrJW
         NoCV8fxQEGjFu8lNdzzbNHEH7tyKw3r9SF5AbJEp/Y59fpW0tk9mFZSvhHf2WJNz2iy8
         39dP/pFWFFATsextR5mzrfDVCDIaYPbSzPSnvXwt/zonGPxdLKutIQJKr41Ah/HrABvU
         0a8TE1FkXowMvHTxv8wY/KeCCvcTFO350c4WhD/JGBoi9cg/gqITPgm3IctgUBoXqXIl
         KA9o7YSoN61CfVIV0GnQO65NXDDIPfbdgzd1F2ZSqkUA3jIoX6l2xKxRzN2Tqz7EOhRm
         3/5g==
X-Forwarded-Encrypted: i=1; AL+hErE73Rrn4MytcAnl11z85PJD7rjx3V1P8+wDuhse15REj106lRGa4M7Y9VxRySV24jL1WlnAPoSFN4ejei74tic=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yfBBNylayg14nLXS9Ebr2NZad7Rwwd/TsbiXiAkExw7zA1efH
	EQVqcXpMulVCFYxyQb5ddw6FRPwjmxoFCViPOK1V7/AgpxvNWSSmmEuwFiDrTbAig107Xn+A5UC
	HlbP3/lLAKwsmUBB5ZY9Zni1n+TgxmoSZa7oItOOcxGg=
X-Gm-Gg: AZFdTZcfcA9vmAGhKUl8QfN+G9dqEI4MAt4U9jYrHo/Iu9qNbFnfm0f/mZjOlbpwP+C
	00E+n0QklsBV/A33iwt3OjyrLFfQAlkQWKjF8vaaFKYFGj9VTOHzbQ94TemyHZoPNnNVyQ7v4Ef
	O3RTW0PcrZdOg590HdU2emUu4HBOKPwn3DTESzUevLF/9Txmb77WjfpSwcty2gcD2gs7V+XXfSj
	8h536L6SnWsJ0/aJn1yX5ST73ZwgYlbD4ZROIMCZacWX2xEYCctOfEo0V4FrO0L6IfqXuuKUq86
	0Cblhh86zA6soAZm7q1N3y7RxYtnQmgjexMMilE9nHN1EXk4F+n61oIlDs59Z0dgOb7x5bvuqfL
	lCyF+6C4NTmmn2nR14spVrIRycGSxuRG7XaJvEtS7n/DE3iM+o5K44zebpndS+gCyg5K0AFgxFt
	aCsjphRWkM2r/S8EFF96i4w+pVJKL3DgCLXVnPdyncE7p0aDZAZX/LAOMu4G0Wql3DX3JeBd+W7
	6dIZbqp6sJ6
X-Received: by 2002:a05:6808:1513:b0:4c3:7073:8c4d with SMTP id
 5614622812f47-57f93d28432mr591879b6e.20.1796769352400; Tue, 08 Dec 2026
 14:35:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 14:35:51 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 14:35:39 -0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 8 Dec 2026 14:35:30 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <axdAAx_O3td6Syw6@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile> <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile> <axdAAx_O3td6Syw6@chamomile>
Date: Tue, 8 Dec 2026 14:35:51 -0800
X-Gm-Features: Aa3M54r6hULegkzBS7TYgMRrUs9KpVQE0gDbTNDPWND8lCezwpZDx2n7phoxsh0
Message-ID: <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: pablo@netfilter.org
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

> But where is transport header used in act_ct?

In my test act_ct only does the defrag; a later basic ematch
(cmp u16 at 2 layer transport) reads the port, in em_cmp_match().

> I'm missing what breaks with my patch here, help me see.

Plain IPv6 -> Fragment -> UDP on virtio-net clsact ingress
(CONFIG_DEBUG_NET off). On entry to gather transport_header equals
network_header; your December transport_header patch keeps them equal,
so the ematch reads the low 16 bits of the flow label: fragmented dport
9204 (flow label 0) misses, 9205 (flow label 9204) matches. Unpatched
net ends at 40 and gets both right. Your scan-limit fix does not change
this. Only tc classification differs.

With an 8-byte Destination Options header before Fragment, your patch
ends at 40, the start of that header, instead of 48 (UDP) on routed and
bridge egress (the br_netfilter reset runs before gather), so the cmp
at +2 reads the PadN type/length (0x0104). But unfragmented packets
already miss there on both kernels, and my November v3 also misses when
a forwarded packet is reassembled at PRE_ROUTING.

Would it make sense to keep skb_reset_transport_header() in
nf_ct_frag6_reasm() and restore the offset only on local delivery? In my
local candidate, nf_ct_frag6_queue() saves the transport header offset
of the offset-zero fragment, measured from the IPv6 header, in
IP6CB(skb)->frag_rx_offset, and ip6_input_finish() restores it before
ip6_protocol_deliver_rcu().

	if (unlikely(opt->flags & IP6SKB_FRAG_RX_OFFSET)) {
		unsigned int offset = skb_network_offset(skb) + opt->frag_rx_offset;

		opt->flags &= ~IP6SKB_FRAG_RX_OFFSET;
		if (offset > skb->len || !skb_set_transport_header_careful(skb, offset)) {
			reason = SKB_DROP_REASON_PKT_TOO_SMALL;
			goto drop;
		}
	}

In my tests, the plain case above got both ports right, and a valid
local Destination Options -> Fragment -> UDP packet was delivered, while
one whose option calls for discard was dropped.

I'm reading the source and RFCs with AI help and don't fully understand
the kernel networking code, so sorry if I missed a case.

Thanks,
Ryosuke
