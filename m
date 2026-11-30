Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069868;
	b=yMBaizKg4zlZqerpwZxcX3KouklLUBpSR4fiKoQZTQobXMBEYeEGESQpYwS9OzxKv8q1
	 RaZHPXaGkpIFSmDTMv4SPZWHTU4ofWDyq6AbgCp91aWMcZcJrlqvg67cL9kqhJI4I5cvw
	 QHn4P2ylQyq5daw+IJLU4+mYIFOy4dn4N+IFvYuHDYCAKJrWR2D6zPmg0wWKLqyLPOfUt
	 A6RnZKABfL+YJqL8wsZgsET7aABUqa7hkUA41h+xpmmm/1OS+mKXE/E9s4NcQTq/vDLng
	 Svfr4lcd0YKSs6Ja12K9XwX45mL46b9uWL/2B/XKNL58JBBisbMwLcRDgEWIASf9tyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oYIzlhbKG1vDNnVnObVA8NNvgz/s38KqJ+tsMtXJPWI=;
	b=1jgC0nVxpN5t3qCkNiUEHxVf/q/YS3n1eW2h9xmv0XKHdYUDeWHVavW1aeDPVwV0M+f9
	 ArhRCi5Kg1ryUstQeqQY2q1FDo00TLj/XS3nhXHqw2RtFNW/pECswXhOs7gkg9L4AECr8
	 FSrtoFT76ZmGomqkuqpe8xs/o1Egpi4aHVWPVLTCMyn2jbtAtmUPP0xj/uDX2SgIn4QMJ
	 LhyVhN5phz0vrtYFF+Pzmu6a6q1eqMk7LmRB6KU633ZM8l6JA7sE8jROIk1fg2TyJJHHu
	 lYU8sd7KRcjeJlWsttKebCCNq4Qonj+9DuBvCJpTcR49zIfSUpCNta5yT/JKnI+bbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WAaWkurN;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C30606A32C
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 20:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WAaWkurN
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so6382802f8f.3
        for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 12:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796069867; x=1796674667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYIzlhbKG1vDNnVnObVA8NNvgz/s38KqJ+tsMtXJPWI=;
        b=WAaWkurNiIF7Wkkb0Nx+gnnoxIPCtsolIoYryIEOyoFXsEoWGj+j57Ly1HIwmeMKLg
         ZkmrT53VuVTfTud8ol7xM648Y6wBYhAxsB8G6gpIlijvx4TquxGEGgmzRyBR4ABomwKf
         XMkDX0leZMhgE/hc2s7gY6CI/2DDKA1YNIZzaZwpoz9WSgBp/Plwmwd7duLGZha6o5h5
         ejg03mAJ/iVQ1LTnoCLzqqXF5r+52C/FOolafoezKTsD10C3VN/4uiBUha+HZ9kIXEYE
         PL02/Wmjlmgomcpdh80YAs/e+1NE6wsm9NhP+pZEh8DPLF/bJqJ28S0ZPmet2USBZELB
         5U9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069867; x=1796674667;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYIzlhbKG1vDNnVnObVA8NNvgz/s38KqJ+tsMtXJPWI=;
        b=C+fnLKjF+fisnA0GDRv4Y7tAjqMt55ciByBR6KMoUM42I9NrXO3+86uXe/S1U4M8Ye
         Eay+ewOLMdNMIOmPD92b7iDSA4WD/l8ieA42GcTV5BSGQheWrQVKf9oT2zaM8gbKArow
         pfgFA22TSOmuAiCRttDtvNmOn81KQ0wRi1c3/5Rxge4T/VJAl6p6u3prlAOfHcE4yxpY
         lW0a84fDsuJ628g5zsYVhAVEwgei3KLBHgc8hCgl4/933bCCdQ8KumCNcHIuCDI7JewF
         RNFXV7NyH1+E1rKLnU16KOSETxXceYzqvM4u8G4dAy5DWEejpLWEelXyCR4FdxrKb+rV
         hkfg==
X-Forwarded-Encrypted: i=1; AL+hErEOBQpgP+YKBqElRfREEmEa/DfmestaTwBBp4gYhjVTEVyPk54DCXEIf1rTpgVrEhCxqe1TY4Pek5yYwRUJwQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hX4EFIM1oBq63E5NWoZrcbLfqi1PdqLi6akqJOIE8fzAxB4gf
	HQ5+tPH9o12ceRKC/sammLAgjXGP/akuteMvYv48jCBZ9DoQeynnhDBCNDOJewVGG/8=
X-Gm-Gg: AZFdTZez34tnbX5Z8dg/nv78Zp8Loc/1Qw+Ga+V/SkPKMBpxqOjyymZOBtjh3+fFIB9
	3jD8M2sel5JysASI1Eah4UjN5T2QZN6Jw3ezXnTIemnJRCS1YcOPNbyn6SXDF/R8tBFw77M1SYC
	TxFhndJXrSSgp2NuODcXe92yoHQ4CeTKagdI9ThFSvulhMY9jrDKfZ4v5Ki/c559oRB/Ap/Vp9+
	oTE5uBn7rjexyFqssufwJe0nGxNIvLthQxYxrP3n/Wga3X2GCJ8Ur7GDx2p0vvcWDMVPR+VBVEP
	o76qUjn2p2MO4dTBkqbJHQK5xI1dNZ7u0zonhkW7oTByLSON86Dv7KFJZ7wp7GiEhrjgyOY1t+K
	1vzQVFapIDYAmuuQxImIzYuHDmiYRaeuoxpcOjNqBxWrkTTbv905v68K51oc5Kx+y5zpOkxNTsG
	NfRKOsdsUJuq8uYjzKG1x2un06OlBt0ZsB37hekazYH+EQdvrA0lhnDz5bv1R2dEQolIuQueXdB
	Pqt7aoIhxFB0WEu6eCH1F+C6M7/F3SqZbeZ2ipL11U8nhf1TLzshIDzhMPxtWw748tf5CVh6gpD
	2Qj8RWhBeR8NKTYN5ay9YlwujcOeBkRZlOjm354XWmCjb3Fo6+x1ANkejo0=
X-Received: by 2002:a05:6000:2b94:b0:4a8:714:7ad4 with SMTP id ffacd0b85a97d-4abb59e28a5mr42889009f8f.32.1796069866325;
        Mon, 30 Nov 2026 12:17:46 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm69872817f8f.29.2026.11.30.12.17.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:17:45 -0800 (PST)
Message-ID: <b6a545aa-0327-459b-9400-1d6fae012ff1@blackwall.org>
Date: Mon, 30 Nov 2026 22:17:44 +0200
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
Subject: Re: [PATCH net] netfilter: nf_queue: do not queue BPF syncookie
 request sockets
Content-Language: en-US, bg
To: Pablo Neira Ayuso <pablo@netfilter.org>, Weiming Shi <bestswngs@gmail.com>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 Xiang Mei <xmei5@asu.edu>, co+685321905e91e206@bugs.sh
References: <20261129161228.4185092-2-bestswngs@gmail.com>
 <aw1ieNBG88kMLaob@chamomile>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <aw1ieNBG88kMLaob@chamomile>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 13:48, Pablo Neira Ayuso wrote:
> On Sun, Nov 29, 2026 at 08:12:29AM -0800, Weiming Shi wrote:
>> bpf_sk_assign_tcp_reqsk() allocates a request socket with
>> inet_reqsk_alloc(ops, sk, false), stores the listener in
>> req->rsk_listener without taking a reference, and attaches it to the
>> skb with skb->destructor = sock_pfree.  Because neither the request
>> socket (rsk_refcnt == 0) nor req->rsk_listener is refcounted, the
>> listener pointer is only valid within the ingress RCU read-side
>> critical section.
>>
>> __nf_queue() lets the skb outlive that critical section while waiting
>> for a userspace verdict.  Its prefetched-socket check only handles
>> !sk_is_refcounted(sk), which is false for TCP_NEW_SYN_RECV because
>> sk_fullsock() is false for request sockets, and
>> nf_queue_entry_get_refs() only pins state->sk (NULL at prerouting).
>> If the listener is closed and its RCU grace period elapses while the
>> packet is queued, reinjection returns the freed req->rsk_listener from
>> skb_steal_sock() into inet_steal_sock() and tcp_v[46]_rcv():
>>
>>    BUG: KASAN: slab-use-after-free in tcp_v4_rcv (include/net/sock.h:2295
>>     include/net/inet_hashtables.h:458 include/net/inet_hashtables.h:496
>>     net/ipv4/tcp_ipv4.c:2121)
>>    Read of size 1 at addr ffff888025542812 by task exploit/194
>>    Call Trace:
>>     tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2121)
>>     ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207)
>>     ip_local_deliver_finish (net/ipv4/ip_input.c:241)
>>     ip_local_deliver (net/ipv4/ip_input.c:262)
>>     ip_rcv_finish (net/ipv4/ip_input.c:492)
>>     nfqnl_reinject (net/netfilter/nfnetlink_queue.c:544)
>>     nfqnl_recv_verdict (net/netfilter/nfnetlink_queue.c:1905)
>>     ...
>>     __x64_sys_sendto (net/socket.c:2286)
>>
>> Reject prefetched unrefcounted TCP_NEW_SYN_RECV request sockets in
>> __nf_queue() with -ENOTCONN before the !sk_is_refcounted() check so
>> nf_queue() drops the skb.  Calling skb_orphan() instead would discard
>> the validated request socket and cause tcp_v[46]_rcv() to fail
>> cookie_tcp_check() and send a spurious RST on reinjection.  Matching
>> on !refcount_read(&sk->sk_refcnt) instead of inet_reqsk(sk)->syncookie
>> also avoids a data race against reqsk_timer_handler() updating
>> num_timeout in the same bitfield byte on hashed request sockets.
> 
> Cc: Nikolay.
> 
> I have seen working on this. I am not sure if this will require more
> checks in more spots (and more follow up incremental patches), which
> would be better to avoid.
> 

Indeed, this has been a part of larger set of fixes that were deferred
recently since a different proposal has been discussed in the past[2]:
https://lore.kernel.org/bpf/20261123084138.723275-1-razor@blackwall.org/
https://lore.kernel.org/bpf/3c96d878-0326-43c2-9869-e941cae675f4@linux.dev/

[2] and before that has been discussed:
https://lore.kernel.org/netdev/20260403015851.148209-1-jiayuan.chen@linux.dev/
https://lore.kernel.org/netdev/20260608125846.157004-1-jiayuan.chen@linux.dev/

Cheers,
  Nik
