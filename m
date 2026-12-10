Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871612;
	b=DgAsXJQeroBkKhwnHR67POFOqbX1I6wftDLd81Gz665eiSyWLRUjyamoQRWUPqJ+KMNp
	 VyAvAC+JM5hd6RNcZIN7iCuos4P/FcAHtgZo31TZRQhf3pYwXoBRM3foFn5lJNz350z/5
	 7ukopA9HwaUJWCAMmCGl/xwjmsu37SEGIcy9k9mBZkz1mnAzgxId5Kbe86yvJ2xnC4Wyj
	 tQxiyQxUenceZ6tYX0FlNV+4K2wym6Es9mKVBR6lzk2oU0fvbsvZCgXTfhuNDYLnzPl8A
	 rMllRRfCDAkmoi43ZkOx4enCoRXKNLjc2lDQfO4bwy5HURS2qG1isO7rmAQMlid0HUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871612;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=psTqoNrzGEx9W+OchRGupdpNkRwhPPFlOvNaDBUbzWI=;
	b=u5R5axvowh8UhKzL4C+lGRINIr4d5gvwMuJwioqwAKF9vwTxHYOESp0PQNAUr2TRR5qg
	 ZjZ7gtTS7OvCnwpptN4sjYdtFgyajrozES3C+u2GdLOo7b0zJKDDJKD4UhWiS9gABXdWB
	 UYlT2Jjwf6zbI5rEJ6r5p6WyPKXwX8hiW4guCItEeqBW6Fes8laK+SBGwndwlZI4Eak/W
	 mldnq8w1DqacuONO7f5/bh5yIEXtKU+mVmG6YXACKqs5eiGDqq/Ta+Jl4XztTWLgpJ4ye
	 4QGTr5YjGLnJoKM9RcV34P4gjyD0wjTtnrRr7PQyFcH2tAa/NRzzgYvuSjgvgkITlSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KFyPEi7g;
	arc=none smtp.remote-ip=66.163.191.212
Received: from sonic312-31.consmr.mail.ne1.yahoo.com (sonic312-31.consmr.mail.ne1.yahoo.com [66.163.191.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992FF606A684
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992FF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KFyPEi7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796871610; bh=psTqoNrzGEx9W+OchRGupdpNkRwhPPFlOvNaDBUbzWI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=KFyPEi7g1lqwJLPYdvjErlLqtcXuJW26XC9ZoWtJyfocnW3pCmii4s6bq2z3KSMY7hw2EKq6LZc
 UXAkQQaAu1LNrzw1UsfaaMpKItLMTI4lhJasYc3NbRiEYGZdC0KoHkMhZK86IcnEDa0Ftz8SM3Ey9
 vBHeua1jqjXTne6IHbPuKQxCGlHqu6+l1NPFpfXwJ2FuW7+++EpLKxX2cRNM6s+ds6+nqDTF6vCpQ
 kPVwNdzbisp4bN0UmUAqPMPfl17whXlY56K0N74oGe+sOQErNzGqVZkM2aCwtL70So0d8vQhVxyHp
 FDtyzGM6/pL+J+mg+vDSdfSgr4wm3WQqoSOw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796871610; bh=FykVT3x4CGG8Ibi+Dv7DgYD8j5gSaKV8rxt9h2PZuoP=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=JUS95cbqpQHDOQdAttORW7KU6P9
 gYdG0jyx7WxpEsYbHzRRSOOKouT31Vv0uL5/Mrgi3BoMIfC0xJC7Igp+gF+QTjY1dCxK9+yn/815I
 yZnPBaVh/D//K/+qKbtAWoS16QDa7zCCWqIF9YkHAOVtCAH1R/nvpprztgG5DjWyIZa/HsyrfAy3K
 435FHOCo89PGxXBOi7rBBvgkR59Z+rruTrjBJ8PkwEcDfyC83EatTW58hGFmKnlC0/VSGcSPZbr+y
 7c6SZJJpPQagkPYncSNcM5txbwhrKMPxwmn5nZ/pO1Z0SN6jASgtyVkpuTWPmzFhYztUaPvCSWn8Q
 5vGKsnQ==
X-YMail-OSG: dYH.VtQVM1lUSZMXKC..7Q8HOargd56ivCZzL0ct5_nlkGbZ13k4ay4gcnfKJTG
 jyRAbLuLhHVghw15_cy8jyOkLW.uLxsFmc2en32qGETZ8VtVzHk8us5E4EOcWgZTgMc9JaGHa5Yd
 OToBXEbCjker6taaAGJAvsWX7KGHhGgo1Skoocf0Rw.XUKqqvlIwE55Nxuo.djUQUKy1JK7c2cCn
 PyzovPoBpEb1ZNS0PDNoTeVZ.uMVS4nUmgh_LU3h3KWQGDmC7BiFusWwlkPeaG7EpJmhBgh6sQZY
 6DtdyeG9SeOPyWA.dIQ0Sg5BLAFdWhBtq7yY.IAnRFFgAZF8Y7_wEm.fdFk6f8PTIL9FnXpVJkNw
 d3WNe.ICpPI1807ekqmDm.O7ZLLa.NqD7PlO8PjolPCI8BcmVvnXIaVHckqqhTVRgIB9pG33MLTh
 KIH6qBRsYVvr3JieTcG7z2mBtFTuL4AiFh81VUR5nTXvglJ0lOOZWbrJTDkAbKcGFh6Zwsf8TbhW
 L4J.brzC2D2.JZZqbt46QQGdGQexYK8R_vSHTHkAz_BLJBojRU1YMUcTVeHAXXzlmzMqvf_CvmoX
 16Mx0IAlaKGYn9VtDxkJTzmtb.jYCKmuqobATA9FO3ZRi400.w7ZvVG9jk7QsjA5HKXgXbQ.QWBZ
 sRHgNXGvqVUrKgEkjx7GPTKjrXtZ.vXjUOhX4SjufoxTznXWOlD5tfpG9wdOkDAwUdTEdjsracRm
 oW4.2pWRyy0.qq5lrkFByYk1h5JhDXbdXOBHbPt90H4RFh4YNjeNwILxImixpDXXF1IvQaY8luXU
 0jdblMakQQEiJ_myA55FsXIEgf0ZZT2W7.z4B2ob8MXnEwhz41EkgAkvYnHhg3_wNQeMLGRslpC4
 ocBEG.qo1BFiCa78bz813p8oYtMscJPyMxtsjP3HjH3NVOUKEzf1vIdrwei33qQPHuuoHL4kmpXq
 6TOVM1nRPmCwC3MFeKHJDywx5UoJXfyWv3jFt9sybUv75TvO9SeYGkdSNrH9NPl1NDRExnFKGNQB
 B74lI1v9qpFhLTDbY_VU61JVITTv5KiqSYU81_XaTPBMc.MG2pla99Yu5g9E0N5pS63Mw9STyg.u
 X3pziYGAE89_i4DXY7wLZ2Xl9jiH3Z48R39_At2YHcAtkyU3oPQHTSvtgZ2f9ufpsqtsg0ecIaRG
 xoZJiOrDESMffU4lxl5vnYWuzBiIdsmkOeuEJMlwarSvCqq3EZA3LVAG1qmm7.B6vq2qChfv.E9D
 mFaaEKbt_mrr6K.BwvclUyFyQXHGbJfxPScwQQJE8aIPUyOz5DjaA_ePk34TApSWNsiqEqBGhFfS
 sYR2SX7HSFuztCN_rR3x1A1K901iILGnV_A.0iM7spPEwButEaRVIi98hPQuGhb5zwwj7gFZ3mA1
 .0T.BKtFiy04zWe9Mq2GZ8V74m6tJ2pE8elfc19ZgrFzTrM1KTEFlseIceOqmdd0MQaCXWx8Znuu
 xkJEp1yFt7NHQ6cYYdMmxUcoT_27biAV59witVSfhzTItJPuUzMVoOzgiVJX37dUO56ziL36bHik
 WmE1I6.7t4T.y6CMVzNC7l.1kfZN6N_AiRn8YDo473Hqjr221y3.c0PVauwNgyUl8xLG5H71r9AO
 lBuGkFl.J2vD62iykJhTwnLoXg6WR7id8Ok87PTUxLL6VGra7VU8tzEjKKpoXKT3jN1F7cP_6.c7
 ZABzoLBeoGMXU_v6rKss1ydPWz8JyRldWfOgIqMT3WREupEwoEnFtppoldh1oWqXCTzg7DDdSPKB
 WFz4NHHuWWikFuADRBI7_6gCxVgPH6q3mdwguTOj4zw6fWoCWBJJzFDy0q0hFVeyasxSE6nn2Mzy
 Gq_xhmrtEOJYzroUOXM72z6eWZXtwixZ_kbIrGLrn8S1YLSle9JiZD2hqwxt._uiCvQTMnGiNFPj
 1YXUMeMbEknZ0j93Qm2yuOM3Zs6ONb_VBmVZqNTkxwedtOv9zRMMulbWFvtexjsuOdRFz5X_B9Wf
 nMbS6zp.x5bwDV4qnwurqQWQRCALY4WpTyVzAATDb.FrsJA1tPlyf2P_fx0aEu4B6sx1t5WUmQWx
 KCT4bX_2LFg2EeAO8iKRQDr2WFDezJbEJi9hYuK3YhnOlcb7bT_WRgbd.gKlXGQoaNC1ciDsa7C.
 rN1NnT.JteBQvgFlBfByJM7P1XVE4Ha40Fq5KHJ6g2pLgwO04jQHcXMf99E8k4KRwAglC5p_4olS
 sk5B7kAHNa_DcsR7BdEKKhI6bdSfuZ7Bkn.a3cLIYsP9FBMli7Ze4xepH5DQ5HIsQk6BbetXREXT
 40qdQACdFPBmpzfE_T7RZjuKm
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 53c21eb2-9f7b-45f3-a587-9a58d6633069
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Thu, 10 Dec 2026 03:00:10 +0000
Received: by hermes--production-gq1-7c58b65db6-lwsjh (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 87f37f86b32d7f4c04f4d37d84230898;
          Thu, 10 Dec 2026 03:00:05 +0000 (UTC)
Message-ID: <72852dad-f35c-4fb3-9205-040c0560a723@schaufler-ca.com>
Date: Wed, 9 Dec 2026 19:00:03 -0800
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
Subject: Re: [PATCH v2 0/7] Change skb secmarks to x-array indexes
To: Paul Moore <paul@paul-moore.com>, linux-security-module@vger.kernel.org,
 pablo@netfilter.org, fw@strlen.de, phil@nwl.cc
Cc: linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, jmorris@namei.org, serge@hallyn.com,
 keescook@chromium.org, john.johansen@canonical.com,
 penguin-kernel@i-love.sakura.ne.jp, stephen.smalley.work@gmail.com,
 selinux@vger.kernel.org, Casey Schaufler <casey@schaufler-ca.com>
References: <20260902220150.18586-1-casey@schaufler-ca.com>
 <2cbf5103ef61858be287b4320a02dd15@paul-moore.com>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <2cbf5103ef61858be287b4320a02dd15@paul-moore.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/9/2026 5:27 PM, Paul Moore wrote:
> On Sep  2, 2026 Casey Schaufler <casey@schaufler-ca.com> wrote:
>> When security secmarks were added to the Linux network stack there was
>> only one Linux Security Module (LSM), SELinux.  SELinux already used the
>> concept of a security ID (secid) as the representation of the security
>> information about a system subject (active entity) or object (passive
>> entity). Adding a container for a secid, the secmark, to the sk_buff
>> structure allowed for efficient transmission of the SELinux secid for
>> socket based access controls.
>>
>> Subsequent LSMs have chosen to represent security information more
>> directly. Smack and AppArmor use pointers to structures containing
>> relevant information. Alas, these pointers do not fit in the u32 secmark
>> on most modern architectures. These LSMs are required to provide a secid
>> mapping to use secmarks.
>>
>> Even with all LSMs that use secmarks having a secid to reference the
>> security information the mechanism is imperfect. A system that wants
>> to use multiple LSMs that use secmarks is constrained by the size
>> of the secmark. There is no rational way to fit multiple secids in a
>> secmark. While it would be possible to allow one LSM to use the secmark
>> and any others to be told it is unavailable, this has been deemed an
>> unacceptable limitation.
>>
>> There is a lsm_prop structure available that contains security information
>> for any LSM that maintains it. The secmark cannot, unfortunately,
>> contain one. Instead, an x-array of lsm_prop structures is maintained,
>> and the index (secxa) is used in the secmark instead of the single LSM
>> restricted secid.
>>
>> Uses of security_secctx_to_secid() have been changed to
>> security_secctx_to_lsmprop() in the netfilter and iptables code.
>> The security_secmark_relabel_packet() function has been updated to accept
>> an lsm_prop pointer rather than a secid.
>> To support multiple LSMs using a secmark it is necessary to re-evaluate
>> which lsm_prop structure represents the current security information
>> at each step where the secmark can be set. Smack sets the secmark for
>> every packet.  Netfilter, used by SELinux, Smack and AppArmor, will set
>> the secmark on selected packets at a later time. If Smack and AppArmor
>> are active on a system Smack will set the secmark initially, and AppArmor
>> may reset it by netfilter rule.
>>
>> v2: Address issues raised by Sashiko
>>  - Configuration option insufficiencies
>>  - Locking issues
>>
>> https://github.com/cschaufler/lsm-stacking#secmark-xa-7.2-rc7-v2
>>
>> Casey Schaufler (7):
>>   net, smack: Create a function to set secmarks
>>   LSM: Implement x array functions for secmarks
>>   LSM: Two hooks for manipulating struct lsm_prop
>>   SELinux: hooks for secctx_to_lsmprop and update_lsmprop
>>   Smack: hooks for secctx_to_lsmprop and update_lsmprop
>>   Apparmor: hooks for secctx_to_lsmprop and update_lsmprop
>>   net, lsm: Change skb secmarks to x-array indexes
>>
>>  include/linux/lsm_hook_defs.h     |   6 +-
>>  include/linux/lsm_secxa.h         |  33 ++++++++
>>  include/linux/security.h          |  20 ++++-
>>  net/netfilter/nfnetlink_queue.c   |  12 ++-
>>  net/netfilter/nft_meta.c          |  20 +++--
>>  net/netfilter/xt_CONNSECMARK.c    |   3 +-
>>  net/netfilter/xt_SECMARK.c        |  19 +++--
>>  security/Makefile                 |   1 +
>>  security/apparmor/include/secid.h |   4 +
>>  security/apparmor/lsm.c           |   2 +
>>  security/apparmor/net.c           |   8 +-
>>  security/apparmor/secid.c         |  21 +++++
>>  security/lsm_secxa.c              | 127 ++++++++++++++++++++++++++++++
>>  security/security.c               |  38 ++++++++-
>>  security/selinux/hooks.c          |  87 +++++++++++++++++---
>>  security/smack/smack_lsm.c        |  43 +++++++++-
>>  security/smack/smack_netfilter.c  |  11 ++-
>>  17 files changed, 417 insertions(+), 38 deletions(-)
>>  create mode 100644 include/linux/lsm_secxa.h
>>  create mode 100644 security/lsm_secxa.c
>>
>> -- 
>> 2.54.0
> I probably did a poor job explaining myself when we've talked about this
> in the past, but I've always envisioned this as a more generic mechanism
> rather than something dedicated to just secmarks.  

The secxa mechanisms I've presented will work for UDS and other secid
constrained mechanisms as well. OK, netlabel will continue to haunt us
because of the CIPSO/CALIPSO packet labeling requirements, but otherwise
secxa should extend just fine.

> As we all know, the
> netdev folks are very strongly against adding a security blob pointer to
> the sk_buff struct, which bring a number of challenges not only for LSM
> stacking, but even traditional single-LSM use cases that rely heavily on
> explicit packet labeling.  My thinking was that we could allocate and
> manage a security blob for packets, just as we do for other kernel
> entities, but instead of linking it directly to the sk_buff via a void
> pointer, we would like to the sk_buff via an xarray index that we would
> store in the existing secmark field.  

This is what secxa does. Alas, the lifecycle of a secmark resembles the
lifecycle of a secid more than that of an ip packet. There is no way to
determine in the LSM infrastructure when the secmark is no longer used.
There is no security_release_secmark(), nor, as you've pointed out, likely
to ever be one.

> Those LSMs which support secmarks
> today would simply place their secmarks in their new skb security blob
> as opposed to directly in the sk_buff itself.

secxa_set_secmark(). If the combination of the existing lsm_prop represented
by the secmark and the new lsm_prop does not exist, create it. Ugly as one
can get, but does exactly what I think you're suggesting.

> I'm sure there are a lot of tricky bits, mostly around properly matching
> up with the sk_buff's lifecycle, 

The lifecycles of an sk_buff, a secmark and (worst of all) a secid are
independent. They do not now, nor can we expect them ever to be, matched.

> but I'm somewhat hopeful we could follow
> in the skb_ext footsteps as I believe both behave similarly.  In fact,
> it may be worth checking to see if netdev is now open to the idea of
> using a skb_ext entry as a security blob; they haven't been willing to
> do that in the past, but it has been a few years, maybe things are
> different now?  We may be able to sweeten the deal by offering to hand
> the secmark's 32-bits back over to them in trade (assuming we are able
> to make secmarks work inside the new skb_ext security blob idea).

I have very little interest in spending another painfully long review cycle
on the unrealistic possibility that netdev might have changed their attitude
just because time has passed, and they may have forgotten why they rejected
the option back then.

> I don't think the LSM framework code would be too awful.  I imagine one
> would need a security/lsm_skb.c file implementing these four basic
> functions (and probably some additional fluff):

These functions assume that netdev has suddenly decided that LSM hooks in
the network stack are acceptable. They also do not address the case where
Smack assigns a secmark and SELinux adds its information in netfilter.
That's the tricky bit.

>
> /**
>  * security_skb_alloc_blob - allocate a packet's security blob
>  * @skb: the packet
>  * @gfp: allocation flags
>  *
>  * Ensure that @skb has a security blob allocated and assigned to it,
>  * if a blob has already been assigned to the packet it will remain
>  * unchanged.
>  *
>  * Return: Returns 0 if successful or a blob was already assigned,
>  *         otherwise a negative error code is returned.
>  */
> int security_skb_alloc_blob(struct sk_buff *skb, gfp_t gfp);
>
> /**
>  * security_skb_free_blob - free a packet's security blob
>  * @skb: the packet
>  *
>  * Free a packet's security blob and release any associated LSM state.
>  */
> void security_skb_free_blob(struct sk_buff *skb)
>
> /**
>  * security_skb_clone_blob - clone a packet's security blob
>  * @dst: destination packet
>  * @src: source packet
>  * @gfp: allocation flags
>  *
>  * Clone the security blob in @src to @dst.
>  *
>  * Return: Returns 0 if successful, otherwise a negative error code is
>  *         returned.
>  */
> int security_skb_clone_blob(struct sk_buff *dst, struct sk_buff *src,
>                             gfp_t gfp);
>
> /**
>  * security_skb_get_blob - get a LSM's share of a packet's security blob
>  * @skb: the packet
>  * @lsm_id: the LSM
>  *
>  * Looks up the security blob associated with @skb and return a pointer
>  * to the start of the buffer assigned to the LSM specified by @lsm_id.
>  *
>  * Return: Pointer to the security blob buffer assigned to @lsm_id, NULL
>  *         on error.
>  */
> void *security_skb_get_blob(struct sk_buff *skb, int lsm_id);
>
> ... beyond that, I would expect that individual LSMs would interoperate
> with the new skb security blobs similar to how they interoperate with
> other security blobs today.  The only significant difference is that
> instead of fetching the blob via adding an offset to a void security
> pointer, they would fetch the blob via a call to security_skb_get_blob().

That's a complete re-architecture of how LSMs deal with networking.

> --
> paul-moore.com

I have been working hard to create solutions that are viable in the existing
reality. I have been listening really, really hard to the constraints and
suggestions you've been making. I believe that what I've presented here is
*exactly* what you suggested the last time around, and it has not been easy.

I have created code that (seems to) work. I had hoped for a review of that code,
and instead gotten a suggested set of pseudo code that we all know won't fly.
Can I at least get a serious review of what I submitted? I understand that it
doesn't look like what you might have expected, but there are reasons for how
it was done, that I've tried to explain in the commit message.

Or, if it comes down to that you just don't want a general stacking solution maybe
you should say that, out loud, in public. My code's not perfect. I get that. It
never has been. But can I at least get a proper review? I won't live long enough
to cycle through the number of "well, why don't you try ..." that I can imagine
on this. If you'll never accept code that *you* suggested, I don't know what's left
to try.

DISCLAIMER: Beckerovka assisted in this response.

