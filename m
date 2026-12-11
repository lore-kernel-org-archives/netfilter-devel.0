Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013341;
	b=oqDiGybMQt9c+jCX077nEfJ/mvQPlKMeeU3CZPEaInMbbam1HFQ5HDd6r3A/NCn1SWJf
	 4HTaK3o3sZwGGA71J5VbGHj6BZ8pECo+0bikNGEFJIKmrPinhd9NdSBE5bUQkg3/2J+dv
	 3BEletOKOytKfuJ1z1eZvE65Pt1msXE2zHaeV/+gkatuuZldX4CoO3bx4v+CCJeSyIq8U
	 gXRtIbUOIKe+6NpWHJX5Jp79BoNc8xkWov7u5ISbjDr9w74hzp58JslodsdVjSMrPd/86
	 /qGz/wor1d0SZxwoPxaV1lb5Iuc5Y3rgE+jrQRa4gLv2uXrTHmFF8RsvIpPbjxsQ9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013341;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=yino9OMDaGKa31EYrzIym2qAUDrO6QGA3K03qsdMJro=;
	b=gc7zmp2OHkl7KxYGuz5fCZ2eq4LraQpf0532hJ83693JXkNCfbFYMuAvnHqLCJO0fUZD
	 yazfKV341JdaXtmRb+mxdIqOI7udVtX06+VNrYNkgXDv8P8zpwfU0MdaN9US9iUfzenHu
	 cm5yKNksuhyaDCHssIE7IhCZbp7tt9MT0z5/lLlUf8UUTS7xruwm0NByTITpKEwD/B4l4
	 goy7DDKwQhAwNzVjrUfUCbKDy6Lo2vihUFj9GMdJsO2yr9hj66ZlNKlQGgauTESdAH2zT
	 3y48ixepm9IKIRZYMjmobA9211PqyP51pyEhb7SRQ+rqgDyyYetUJVIwOPPDw+gEF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=hqCdvCXy;
	arc=none smtp.remote-ip=66.163.187.38
Received: from sonic308-15.consmr.mail.ne1.yahoo.com (sonic308-15.consmr.mail.ne1.yahoo.com [66.163.187.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B4F606A329
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 18:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B4F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=hqCdvCXy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797013339; bh=yino9OMDaGKa31EYrzIym2qAUDrO6QGA3K03qsdMJro=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=hqCdvCXydJE4RbsSjgQQCQlHtfr2Sa6J5x+uYS4BVrdqoAjRdrItucZxH0EI7keFUPCFtBdFIYE
 KVdfEVfOM0QT7ZKbRM+Y6TlRQlLHUj65d2uWLsHGkSBgvWwhwdjt/Hm0a6JIrrL4l7ydBfpYXQl8l
 DgNjinwgdNFmH9cpbEHb2DhUrQQU2Hm4JqZNWq0Y6JO2Q5s+mBs4cplYg7vTe4NeHlxXyNOuSJpLH
 KhWJjT4nDnndy15DzRl/myB09DuSwn05elZAh5aMwuT+BCHJDOLEWhA1N2QLtc7Rm5slu6QYsOp0u
 lhJVsqaOi7tS5TV5nh+9q3ZseuWBBu8Vqa4g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797013339; bh=TqqIpHQujV2E7UOduSSUtJ3bvacr6AVLXI3G256OUB6=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=aVBcelka5GG5VLrza32R6wsZHL1
 kAX41sn48NxVZPF6PmCcCEQFzKvawVOa/vOCyk06xOZJ7QtDPHv3ADJ7vFNXQtBezSWq11e6EY/mQ
 f2bD9R2y2YDj7qkc8qYTPq7jgIZXYOk2foKDbyaR375mRM0r6Q25HI/PhJKWiDHMUiUErfl2YWfZ3
 IsnZYHjxW/CiClHBaGLKa4CbQFayGJmxEZ1AUVNIspD+xGeBqXTqaQu4oCDoTE9E9R0+S0PR1L2xe
 XxHrpaY7QVCJtMqXLgVJk9kzegAZFmbTO7YL2i2MgBAWJ4ecpl5xkw5k2zWfgG2buV7c4lflvBqUs
 PsZqShQ==
X-YMail-OSG: C46GM6kVM1lKolL29Fez61QmFjQbGdC5QDp7pbPCUnI8uOWgmwzsKb_r7z8JBQs
 kgqKlnJETs87cdAF7_qK1rPjyuTLd0AGPZusf0n8VLSnBBhB7vPCzhglrAtCBWmzvMTs4PH3DEzu
 8XD6nScxKX1SC7OmyHGf6P8W2a.yzkec2wEqaaGHJf8PrxN_jJskH1KB4a8UuMVtbeESZbcTkIMr
 I.tEqwDeN7GVOc23fGgiVbY1X4cOZYlEBHE7amKTB1Fw_G8em3xB0Hz_VGAoVCIneYXOlnEVaibD
 7xeMX7OF.UcFtY9qSL15Y7YctIvmqKwYE7DLHTy5WIig4BP_JXvSoM_dj2MMVsPZwmn8kPiRrFa6
 mi79bbKCHJ_2H.M9bfEw1i_Ah9KkrH_5FuOTuyaI8j7ok0Yes5yvsVMpTvTF_K_db43DnDW9l3ig
 ipWyBY6FkhK_7FilYKoqiWwKDtdquYaAAbFB3v_ffGmDJYyRwJTu2l0DHg6.tv.xISPLLr7Xx7jJ
 ZEr7YFAh_3jfk7PZWZqbrMmN71F.cn0.0ZdNg4jXQv3wE4apM9y6C3.GGw9oM3IXdjbP9DKvgI8O
 dDTNzGvOTsARXam3pLSW3M4uCqYPqW9ELKQ5cxkpE9ojOXjTSWwXhvBuXwzXAvPYyofBmmYw.rm0
 9zQeSWI..2gcQJMi6Yx5m7iKOGN9AIjpstkNQQi2LbInoTRnEWxhJj8JJeaZwPLP8fbxJsr__W5I
 cSX4V27dH3h9f0IJToPoHYi_1VzkJzEWJIXrIQN1CPzdFmZZRLDQDEhsneCxx2xzTg9vGr1gec69
 5SnATziTg.1V3aVgNq0YntdxRjfyKLTKDLIsnSJuf__KGB4t0o5vabZxxKUJ9W5zIgl.i1pWOvHH
 BODFKuKWgVJIl6F0HnzeDR35ZMpROSeIX1PJKO1GKrjAEdYPH0zuyxxh5AOxiINx0HmHG3aOddmD
 mMFQJzKXig95_QuASrzIyBCmyZjdcCyR9E63pD9.1zpGQK9F.R3rt2yp8wIxTuZMoeoVkuDFgdUw
 OZ2j91b.1CxJsS6E.2QLdnjj4mevOAnAnaRV_Noh2O6GBQ11ShIlU3IToy9J0xZbCShrbVPGelZc
 Z2kxStPkzJKcWeBflkb.lJY34FZtI8ojgmbmucMBZiOqy.1Gl4cK8WDK8M_8_d4T9vVbUWkIX._E
 9kc.NybyN0Hqxr7fUTL0uhjjPq8WrF71T0Ji2.kMFbdzpwJ1IJnJQbeTO2CIkGv2OOM_N5a4RXnr
 Wdb7Mpb2Ttn8vBGMoGX02Dxp1FiW0GvZPWjafS4C9OT4wp61sqQT8oDQN.BVPK5.n.R0ihhmuSgO
 YGjQ7uyRYa7.CK2B4aBKMYDMDRod1ejvooQkz2jVG_nEfjNGUF_Ya.xuWD4rOxQZ8L_oC1v2YCyB
 dwzodP2dFpj8zR_f7.mHEes0xzKNqKB1zanXNjDgNnIw.a0iU9XOBAkM5ISfqyUGWQ0_0yPAQQxD
 oRwW2agLuoMczlKvXbh9VhZcmYclGFmRffKYjAHgC376Q5AlNrnhJdLQwp9j99ZLvcjsr7ZW9JkB
 y9dgV9aBS.YwtjpP2eaWD7e80xuackxIzEZaHie6ghu5pjsZhE7fNKH9c.WnTpkqGDExIoR0Ger3
 yHgy3FJnnmtgtHO4TrHvLYUfsUrEh7HuuQTorv9zxVurn83xpOUW6Nb.KdoAEWuMlkVmD0u9XhMD
 I5YK3JeE2qC_4boY.0eBn86hsnELj0AqXWneEfJxHvAI_Q0z0ST5uNgPNTUhdTldagUWqZ9oOVy6
 8G7Wv2BmpLsJuLmN8L6Ly8iCoMiX9zyG9YVGfirOpI0omEcXou18pvkuS7rO2CFGguvuKW4WI9HK
 ixuxL6LFGJD_O1iERPtqMog8g14ER4F1pT9wMnEehj3.eRy9SeiOD11ln4nlDufZGQMvtsIZxmQI
 YnzvIIZSs.9M.ElKxkFmeTV8jHvpm5FpWf7JxY.t4l9.SjSbFVkHtvZZsfm4LHnWpOjhGHSUYx41
 FE9vLGRgXcIMyIHScBJ00LGE16TN5vPS9os9uDyLno39sV1N8HS4oMqdaUemoOI7GiWEjPP.ldi.
 h4Miu65e1cKygeUgy0zoag88NvlVwJ_cm2mwH97hI6elc_dJyqKbF_Wd7yzUb2bIuL176fDYxCqU
 YncbHkZIS91374tW_KOpqUy0TmScNv8juMXrPcEbFP8_IzDTk48c4PgIcWmxiCkccm3cHBguRZ99
 eoLn3rYUHpsArRcNXm.lbTVEVhyuOi6nMwXD6yvtyR5nm1y83H.Mjr8XwO0rWcy0KqUxkat5iXEF
 gkP1WTpJAM_EKldo-
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: d2ed30d1-8f91-4ac6-b725-c3429beb63fe
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 18:22:19 +0000
Received: by hermes--production-gq1-7c58b65db6-g75bw (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 4556ec91869229a84bf176f33bf0af79;
          Fri, 11 Dec 2026 18:22:14 +0000 (UTC)
Message-ID: <d9c60e02-6a43-4cd6-8187-0ca643f39778@schaufler-ca.com>
Date: Fri, 11 Dec 2026 10:22:10 -0800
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
To: Paul Moore <paul@paul-moore.com>
Cc: linux-security-module@vger.kernel.org, pablo@netfilter.org, fw@strlen.de,
 phil@nwl.cc, linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, jmorris@namei.org, serge@hallyn.com,
 keescook@chromium.org, john.johansen@canonical.com,
 penguin-kernel@i-love.sakura.ne.jp, stephen.smalley.work@gmail.com,
 selinux@vger.kernel.org, Casey Schaufler <casey@schaufler-ca.com>
References: <20260902220150.18586-1-casey@schaufler-ca.com>
 <2cbf5103ef61858be287b4320a02dd15@paul-moore.com>
 <72852dad-f35c-4fb3-9205-040c0560a723@schaufler-ca.com>
 <CAHC9VhRrdGecz68ehS2Cv8XA08YTPEaU0NDevA9q1-hWoUuZHQ@mail.gmail.com>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <CAHC9VhRrdGecz68ehS2Cv8XA08YTPEaU0NDevA9q1-hWoUuZHQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/10/2026 4:17 PM, Paul Moore wrote:
> On Wed, Dec 9, 2026 at 10:00 PM Casey Schaufler <casey@schaufler-ca.com> wrote:
>> On 12/9/2026 5:27 PM, Paul Moore wrote:
>>> On Sep  2, 2026 Casey Schaufler <casey@schaufler-ca.com> wrote:
>>>> When security secmarks were added to the Linux network stack there was
>>>> only one Linux Security Module (LSM), SELinux.  SELinux already used the
>>>> concept of a security ID (secid) as the representation of the security
>>>> information about a system subject (active entity) or object (passive
>>>> entity). Adding a container for a secid, the secmark, to the sk_buff
>>>> structure allowed for efficient transmission of the SELinux secid for
>>>> socket based access controls.
>>>>
>>>> Subsequent LSMs have chosen to represent security information more
>>>> directly. Smack and AppArmor use pointers to structures containing
>>>> relevant information. Alas, these pointers do not fit in the u32 secmark
>>>> on most modern architectures. These LSMs are required to provide a secid
>>>> mapping to use secmarks.
>>>>
>>>> Even with all LSMs that use secmarks having a secid to reference the
>>>> security information the mechanism is imperfect. A system that wants
>>>> to use multiple LSMs that use secmarks is constrained by the size
>>>> of the secmark. There is no rational way to fit multiple secids in a
>>>> secmark. While it would be possible to allow one LSM to use the secmark
>>>> and any others to be told it is unavailable, this has been deemed an
>>>> unacceptable limitation.
>>>>
>>>> There is a lsm_prop structure available that contains security information
>>>> for any LSM that maintains it. The secmark cannot, unfortunately,
>>>> contain one. Instead, an x-array of lsm_prop structures is maintained,
>>>> and the index (secxa) is used in the secmark instead of the single LSM
>>>> restricted secid.
>>>>
>>>> Uses of security_secctx_to_secid() have been changed to
>>>> security_secctx_to_lsmprop() in the netfilter and iptables code.
>>>> The security_secmark_relabel_packet() function has been updated to accept
>>>> an lsm_prop pointer rather than a secid.
>>>> To support multiple LSMs using a secmark it is necessary to re-evaluate
>>>> which lsm_prop structure represents the current security information
>>>> at each step where the secmark can be set. Smack sets the secmark for
>>>> every packet.  Netfilter, used by SELinux, Smack and AppArmor, will set
>>>> the secmark on selected packets at a later time. If Smack and AppArmor
>>>> are active on a system Smack will set the secmark initially, and AppArmor
>>>> may reset it by netfilter rule.
>>>>
>>>> v2: Address issues raised by Sashiko
>>>>  - Configuration option insufficiencies
>>>>  - Locking issues
>>>>
>>>> https://github.com/cschaufler/lsm-stacking#secmark-xa-7.2-rc7-v2
>>>>
>>>> Casey Schaufler (7):
>>>>   net, smack: Create a function to set secmarks
>>>>   LSM: Implement x array functions for secmarks
>>>>   LSM: Two hooks for manipulating struct lsm_prop
>>>>   SELinux: hooks for secctx_to_lsmprop and update_lsmprop
>>>>   Smack: hooks for secctx_to_lsmprop and update_lsmprop
>>>>   Apparmor: hooks for secctx_to_lsmprop and update_lsmprop
>>>>   net, lsm: Change skb secmarks to x-array indexes
>>>>
>>>>  include/linux/lsm_hook_defs.h     |   6 +-
>>>>  include/linux/lsm_secxa.h         |  33 ++++++++
>>>>  include/linux/security.h          |  20 ++++-
>>>>  net/netfilter/nfnetlink_queue.c   |  12 ++-
>>>>  net/netfilter/nft_meta.c          |  20 +++--
>>>>  net/netfilter/xt_CONNSECMARK.c    |   3 +-
>>>>  net/netfilter/xt_SECMARK.c        |  19 +++--
>>>>  security/Makefile                 |   1 +
>>>>  security/apparmor/include/secid.h |   4 +
>>>>  security/apparmor/lsm.c           |   2 +
>>>>  security/apparmor/net.c           |   8 +-
>>>>  security/apparmor/secid.c         |  21 +++++
>>>>  security/lsm_secxa.c              | 127 ++++++++++++++++++++++++++++++
>>>>  security/security.c               |  38 ++++++++-
>>>>  security/selinux/hooks.c          |  87 +++++++++++++++++---
>>>>  security/smack/smack_lsm.c        |  43 +++++++++-
>>>>  security/smack/smack_netfilter.c  |  11 ++-
>>>>  17 files changed, 417 insertions(+), 38 deletions(-)
>>>>  create mode 100644 include/linux/lsm_secxa.h
>>>>  create mode 100644 security/lsm_secxa.c
>>>>
>>>> --
>>>> 2.54.0
>>> I probably did a poor job explaining myself when we've talked about this
>>> in the past, but I've always envisioned this as a more generic mechanism
>>> rather than something dedicated to just secmarks.
>> The secxa mechanisms I've presented will work for UDS and other secid
>> constrained mechanisms as well. OK, netlabel will continue to haunt us
>> because of the CIPSO/CALIPSO packet labeling requirements, but otherwise
>> secxa should extend just fine.
> Unless I missed something, the secxa mechanism as proposed in this
> patchset uses the xarray mechanism to hold a lsm_prop struct, I
> believe we want it to hold a generic security blob just like the 'void
> *security' fields in many kernel data structures.

That's disappointing, as I prefer the notion of using thing->security.selinux over
thing->security + selinux_blob_sizes.lbs_thing. There is value in typing. I have
seriously considered replacing all of the dynamic blob sizing with structures
built the same way as lsm_prop. Nonetheless, it's doable.

>   While the lsm_prop
> struct does support LSM properties, e.g. secid vs secctx vs something
> else, for multiple LSMs, it doesn't really have provisions for
> additional state, labels, etc.  As an example, compare Smack's
> lsm_prop_smack struct vs Smack's inode_smack struct; you can something
> similar with SELinux and the lsm_prop_selinux and
> inode_security_struct structs.
>
> The goal should be to have a mechanism that would allow us to have a
> security blob attached to a sk_buff, just as we have a security blob
> attached to an inode.

That's a significant departure from the existing secmark and scm (UDS)
approaches, which completely avoid blob management issues using secids
and counting on the LSMs to do any required management.

>>> As we all know, the
>>> netdev folks are very strongly against adding a security blob pointer to
>>> the sk_buff struct, which bring a number of challenges not only for LSM
>>> stacking, but even traditional single-LSM use cases that rely heavily on
>>> explicit packet labeling.  My thinking was that we could allocate and
>>> manage a security blob for packets, just as we do for other kernel
>>> entities, but instead of linking it directly to the sk_buff via a void
>>> pointer, we would like to the sk_buff via an xarray index that we would
>>> store in the existing secmark field.
>> This is what secxa does. Alas, the lifecycle of a secmark resembles the
>> lifecycle of a secid more than that of an ip packet. There is no way to
>> determine in the LSM infrastructure when the secmark is no longer used.
>> There is no security_release_secmark(), nor, as you've pointed out, likely
>> to ever be one.
> If we go down the xarray route, this is more than just secmarks (see
> above).  While a secmark would be something that would need to be
> located in the LSM's sk_buff state, there is the potential for much
> more than just a secmark; at the absolute least SELinux would want to
> store both a secmark and a network peer label in it's per-skb LSM
> state.

Understandable. I was not thinking beyond supporting the current behavior.

>>> but I'm somewhat hopeful we could follow
>>> in the skb_ext footsteps as I believe both behave similarly.  In fact,
>>> it may be worth checking to see if netdev is now open to the idea of
>>> using a skb_ext entry as a security blob; they haven't been willing to
>>> do that in the past, but it has been a few years, maybe things are
>>> different now?  We may be able to sweeten the deal by offering to hand
>>> the secmark's 32-bits back over to them in trade (assuming we are able
>>> to make secmarks work inside the new skb_ext security blob idea).
>> I have very little interest in spending another painfully long review cycle
>> on the unrealistic possibility that netdev might have changed their attitude
>> just because time has passed, and they may have forgotten why they rejected
>> the option back then.
> For those who might not remember, the skb extension rejection wasn't
> based on anything tangible, it was more of a "we may need all of the
> skb_ext slots for some unknown thing in the future" type of rejection.
>
> However, if you don't want to spend time on that discussion, I get it
> (I was the one who did it in the first place), feel free to go ahead
> with an xarray based approach.  However, please understand I'm not
> really interested in the xarray storing a lsm_prop struct until you
> convince me that it is *impossible* to have the xarray store a general
> security blob.

Okey Dokey. The xarray can hold a blob as easily as a lsm_prop.
You lose the typing and add pointer math, but gain dynamic sizing.

>>> I don't think the LSM framework code would be too awful.  I imagine one
>>> would need a security/lsm_skb.c file implementing these four basic
>>> functions (and probably some additional fluff):
>> These functions assume that netdev has suddenly decided that LSM hooks in
>> the network stack are acceptable.
> Previous discussions with netdev has indicated that LSM hooks in the
> network stack are acceptable, the issue has primarily been around
> space in the sk_buff struct.  Now, I don't think they are going to
> wants hooks scattered carelessly in the stack, but I believe if we
> explain what we are trying to accomplish (store an xarray index in
> sk_buff->secmark which we can use to reference a security blob) I
> think we can find a way to get the minimum necessary hooks in the key
> places in the sk_buff's lifecycle.

I have some ideas on how that might be done, but will have to whack
on the code a bit to see if it is viable.

>> They also do not address the case where
>> Smack assigns a secmark and SELinux adds its information in netfilter.
>> That's the tricky bit.
> I think you are misunderstanding how the SELinux packet level access
> controls work.
>
> SELinux assigns secmarks to packets using the normal network stack
> netfiler/nft mechanisms, just as Smack does.  Where SELinux differs is
> that it doesn't intermingle secmarks with other labeling mechanisms,
> e.g. CIPSO.  In the case of SELinux, network peer labels are not
> stored in a skb (there is no place to put them currently), instead
> they are generated as needed using the packet's own information, e.g.
> CIPSO/CALIPSO/IPsec.

Yes, I understand that. Each of these mechanisms needs to be addressed.
They are orthogonal. Netlabel has a different set of constraints than
secmarks and UDS data.

I'll stop here. I'll switch to a "traditional" blob, and see where that
takes it. Thank you for the clarification.

