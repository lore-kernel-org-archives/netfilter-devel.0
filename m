Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866036;
	b=rTwBXrbSNLrpiJNn/aYse/t+4QkDiUVwBaoGh+rAIwSQzsxYlxAn/C8L9kSuLT0Zlzer
	 SIwWnpu5cwNafTQfffTtNf/ywe2e3j+WK3i/moImpa0R1MMMB+3KDUmIrkSeWRPZtnXg3
	 DZojLaXKw5zea4AbZHpWuXvkxPNxtgjiJ1nZiko8GISyJZrdyvT8O/262d4GeerUhELiN
	 2xMgGknhQylii/UrfUfGaj/RIa/YciArNj0ECCxkN2eeL5pxBE33CV7E8zgr3opgz0jr3
	 DES5TkTKudNpVmV5Vq2qNYEwD9kU+x+4TPNyh6iR/Gw+1EK/0YhL/xwP9Ma5P1zWPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=jMbaAPspLGfMOqXB8QGbfepLr1UIhxHj6cRC+3eXx0E=;
	b=uGwyqOdv/mcGtVSGtC0Wi7lXYGiyVI9WM9su7/bC2Lv4Rhum3SuVHXQtzkaxaEX3snp1
	 JVHTIm0fiaKu2T3H6FpgVMJ/AYclfogMyzZrSfTUDiOP8w3TJYHObdmSCCf33xnGIDW2T
	 1f50MHwv2ODlcQvziXxNA4xPJdBcPrk44n/JbsUZFceX3BJ2az91MG6LCqoBM4ui5bpd3
	 FV5/ZC60nITg3FfbLudFXdtjV+6+5IW9WfmR3fSebLwr6FHOpeBeCd2XsFiKqlwaqSr16
	 ctcUxy1asxaxWP8r2i5E3Lfpvj5C7Ah865PCaAZC94WVkEAeMiVvAPhaPG4PPgUhykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=PzPs1hnd;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379D5606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 01:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=PzPs1hnd
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d6deecef6so15354521cf.2
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 17:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796866034; x=1797470834; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMbaAPspLGfMOqXB8QGbfepLr1UIhxHj6cRC+3eXx0E=;
        b=PzPs1hnde3O30i/7t7GFtGK7jYmGV4y8rVvc7TOoyKLgZEY70mFVgGnbqXpvXDEdDu
         LF2tGg7i1PSIDVvj0eiJAQ+y5D1lOQB8wYfaDrsbTPCJe7TfAOUARG0FJd6bdz+20pDJ
         Y1bx3PfnzepEnF7j1QOjNDAg+LWi+2F+GCj//o019RrarDhaJd4916MRDt07Ftdw2cVR
         bTh4PUp0dWhST+LiGylsx6pjbZ52EMI9O26XJkKzsWMNH+ICyMwQjsKDMX8iPpIR7qEo
         SSfVi2aD8GnQnRWPJVmmQl6yYf3PKV9astCRr/uW603h/Za5p6+oKTD7dXClbURSoZBl
         5NZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866034; x=1797470834;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMbaAPspLGfMOqXB8QGbfepLr1UIhxHj6cRC+3eXx0E=;
        b=gcfVhB+Wo1g75aTw50G+t+OP7wiVIAQbsNuCMvFMB0lv4o0/I1Ohe3GkvO4Hk1/JlF
         tWAEgcGz1r7s2srbq+R8xr4A6aerSRPrmVQCp6+OqKe6mV2pvRw/VPqq+pYgFubyK09C
         Uv91Y5RH17uZWP14EA5lHivTVr8xjrsdhlJyKh0adjw3MLq1etKX0I5OmaJDkOe1ze1A
         YXmCT5EwBBmBbiWbkYbfDWQ7cOZfT9Dd0B5yvBF/vIHxvlY1wne9SLevWGHaDQAQOdkF
         OpIv6p1qdq+k57Q+JdBPpzHDrInkHS9NgU2hfOJ885baTFNU7m/8t/23+RPSGo9uJjpk
         Jasg==
X-Forwarded-Encrypted: i=1; AL+hErHmOGGRkRmPTf7iMTIzXhUFQklzNKj2axdiVKs6HgBsQeu0Tg8jQBbVBkWrRlhr9U8Mf9AoPKoULZDV9DZUty4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fex7jnW8iQnyzRvO/BB6ZyGvHLGNiSECNdz8heYawbOPORQsH
	gv+hYXqXzVuK/AY4KLgONlmbYudj4Rf+oLTTLlH3KqTE+DVVAOdOFI0vumEO5kcW1Q==
X-Gm-Gg: AZFdTZdu3TsVR56M3B6k1nIpn53QmanfoQ3gifer1OBRvwU8ogKz+l1MGIxs3DYMLCT
	S1pY9Mhp2dtDIwJKStU7NRTD+3xFUhQqIvANtWSdeICHngRKJbRdWRwJrcth+uKY5r/nkscmj1J
	BjoyNsnVwxhmIKpych3grDdnEU54Lf7OK49mUnoKjBaPO4iFvPtGmsYxdmKy0JGf3+j0bt4Nd7X
	ZRO0Vh6Vii9oln/LJ1DmrkXKZlKjKnIPKcKnNkpd7rThSfqCz6EYwCEtwva3/xakZP+raEkgyeD
	xKvfRpu5m9pqDcIcbFkWqW5w98lXsmdlr+n094OGxEClCxu8ei0kXDMkaDCm4Wrwn7h/0oBFcpC
	J+ZeQVe2vFWd4AT+6fsNqtUd6jtWZYVntjidM1d6L743W5asbgKSixhOB6ZqMRdhyUsY0m1Nya8
	gKqTTba+Pu7Ttj6If2tWufBITH7jZGqrATla7hxP2NEUJQy8704hFG5udgZpBhXW8gZBHrg9jbN
	OFr1HX78/Nsc156EfLJcV3WVEkQgra5z1LBh5Frc3yMoVYfD2JTj4h+PhoVJfgysneADjJNL/AB
	J3cMpb7FUgs1H8EJiGXBJ79MPVNOuSEZzjPs6e+Sx7iphuATUGEXQYcz3nxlSP7j+jtrhM5OB/w
	XR9axRRBeCtSbHvSHTejbmjpFFiAqEg==
X-Received: by 2002:a05:622a:2a12:b0:54b:8145:dd3f with SMTP id d75a77b69052e-55e7d9bb8e5mr63618561cf.17.1796866034104;
        Wed, 09 Dec 2026 17:27:14 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c41f1c1sm35085111cf.9.2026.12.09.17.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:27:13 -0800 (PST)
Date: Wed, 09 Dec 2026 20:27:12 -0500
Message-ID: <2cbf5103ef61858be287b4320a02dd15@paul-moore.com>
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
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: Casey Schaufler <casey@schaufler-ca.com>, casey@schaufler-ca.com, linux-security-module@vger.kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc
Cc: linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, jmorris@namei.org, serge@hallyn.com, keescook@chromium.org, john.johansen@canonical.com, penguin-kernel@i-love.sakura.ne.jp, stephen.smalley.work@gmail.com, selinux@vger.kernel.org
Subject: Re: [PATCH v2 0/7] Change skb secmarks to x-array indexes
References: <20260902220150.18586-1-casey@schaufler-ca.com>
In-Reply-To: <20260902220150.18586-1-casey@schaufler-ca.com>

On Sep  2, 2026 Casey Schaufler <casey@schaufler-ca.com> wrote:
> 
> When security secmarks were added to the Linux network stack there was
> only one Linux Security Module (LSM), SELinux.  SELinux already used the
> concept of a security ID (secid) as the representation of the security
> information about a system subject (active entity) or object (passive
> entity). Adding a container for a secid, the secmark, to the sk_buff
> structure allowed for efficient transmission of the SELinux secid for
> socket based access controls.
> 
> Subsequent LSMs have chosen to represent security information more
> directly. Smack and AppArmor use pointers to structures containing
> relevant information. Alas, these pointers do not fit in the u32 secmark
> on most modern architectures. These LSMs are required to provide a secid
> mapping to use secmarks.
> 
> Even with all LSMs that use secmarks having a secid to reference the
> security information the mechanism is imperfect. A system that wants
> to use multiple LSMs that use secmarks is constrained by the size
> of the secmark. There is no rational way to fit multiple secids in a
> secmark. While it would be possible to allow one LSM to use the secmark
> and any others to be told it is unavailable, this has been deemed an
> unacceptable limitation.
> 
> There is a lsm_prop structure available that contains security information
> for any LSM that maintains it. The secmark cannot, unfortunately,
> contain one. Instead, an x-array of lsm_prop structures is maintained,
> and the index (secxa) is used in the secmark instead of the single LSM
> restricted secid.
> 
> Uses of security_secctx_to_secid() have been changed to
> security_secctx_to_lsmprop() in the netfilter and iptables code.
> The security_secmark_relabel_packet() function has been updated to accept
> an lsm_prop pointer rather than a secid.
> To support multiple LSMs using a secmark it is necessary to re-evaluate
> which lsm_prop structure represents the current security information
> at each step where the secmark can be set. Smack sets the secmark for
> every packet.  Netfilter, used by SELinux, Smack and AppArmor, will set
> the secmark on selected packets at a later time. If Smack and AppArmor
> are active on a system Smack will set the secmark initially, and AppArmor
> may reset it by netfilter rule.
> 
> v2: Address issues raised by Sashiko
>  - Configuration option insufficiencies
>  - Locking issues
> 
> https://github.com/cschaufler/lsm-stacking#secmark-xa-7.2-rc7-v2
> 
> Casey Schaufler (7):
>   net, smack: Create a function to set secmarks
>   LSM: Implement x array functions for secmarks
>   LSM: Two hooks for manipulating struct lsm_prop
>   SELinux: hooks for secctx_to_lsmprop and update_lsmprop
>   Smack: hooks for secctx_to_lsmprop and update_lsmprop
>   Apparmor: hooks for secctx_to_lsmprop and update_lsmprop
>   net, lsm: Change skb secmarks to x-array indexes
> 
>  include/linux/lsm_hook_defs.h     |   6 +-
>  include/linux/lsm_secxa.h         |  33 ++++++++
>  include/linux/security.h          |  20 ++++-
>  net/netfilter/nfnetlink_queue.c   |  12 ++-
>  net/netfilter/nft_meta.c          |  20 +++--
>  net/netfilter/xt_CONNSECMARK.c    |   3 +-
>  net/netfilter/xt_SECMARK.c        |  19 +++--
>  security/Makefile                 |   1 +
>  security/apparmor/include/secid.h |   4 +
>  security/apparmor/lsm.c           |   2 +
>  security/apparmor/net.c           |   8 +-
>  security/apparmor/secid.c         |  21 +++++
>  security/lsm_secxa.c              | 127 ++++++++++++++++++++++++++++++
>  security/security.c               |  38 ++++++++-
>  security/selinux/hooks.c          |  87 +++++++++++++++++---
>  security/smack/smack_lsm.c        |  43 +++++++++-
>  security/smack/smack_netfilter.c  |  11 ++-
>  17 files changed, 417 insertions(+), 38 deletions(-)
>  create mode 100644 include/linux/lsm_secxa.h
>  create mode 100644 security/lsm_secxa.c
> 
> -- 
> 2.54.0

I probably did a poor job explaining myself when we've talked about this
in the past, but I've always envisioned this as a more generic mechanism
rather than something dedicated to just secmarks.  As we all know, the
netdev folks are very strongly against adding a security blob pointer to
the sk_buff struct, which bring a number of challenges not only for LSM
stacking, but even traditional single-LSM use cases that rely heavily on
explicit packet labeling.  My thinking was that we could allocate and
manage a security blob for packets, just as we do for other kernel
entities, but instead of linking it directly to the sk_buff via a void
pointer, we would like to the sk_buff via an xarray index that we would
store in the existing secmark field.  Those LSMs which support secmarks
today would simply place their secmarks in their new skb security blob
as opposed to directly in the sk_buff itself.

I'm sure there are a lot of tricky bits, mostly around properly matching
up with the sk_buff's lifecycle, but I'm somewhat hopeful we could follow
in the skb_ext footsteps as I believe both behave similarly.  In fact,
it may be worth checking to see if netdev is now open to the idea of
using a skb_ext entry as a security blob; they haven't been willing to
do that in the past, but it has been a few years, maybe things are
different now?  We may be able to sweeten the deal by offering to hand
the secmark's 32-bits back over to them in trade (assuming we are able
to make secmarks work inside the new skb_ext security blob idea).

I don't think the LSM framework code would be too awful.  I imagine one
would need a security/lsm_skb.c file implementing these four basic
functions (and probably some additional fluff):

/**
 * security_skb_alloc_blob - allocate a packet's security blob
 * @skb: the packet
 * @gfp: allocation flags
 *
 * Ensure that @skb has a security blob allocated and assigned to it,
 * if a blob has already been assigned to the packet it will remain
 * unchanged.
 *
 * Return: Returns 0 if successful or a blob was already assigned,
 *         otherwise a negative error code is returned.
 */
int security_skb_alloc_blob(struct sk_buff *skb, gfp_t gfp);

/**
 * security_skb_free_blob - free a packet's security blob
 * @skb: the packet
 *
 * Free a packet's security blob and release any associated LSM state.
 */
void security_skb_free_blob(struct sk_buff *skb)

/**
 * security_skb_clone_blob - clone a packet's security blob
 * @dst: destination packet
 * @src: source packet
 * @gfp: allocation flags
 *
 * Clone the security blob in @src to @dst.
 *
 * Return: Returns 0 if successful, otherwise a negative error code is
 *         returned.
 */
int security_skb_clone_blob(struct sk_buff *dst, struct sk_buff *src,
                            gfp_t gfp);

/**
 * security_skb_get_blob - get a LSM's share of a packet's security blob
 * @skb: the packet
 * @lsm_id: the LSM
 *
 * Looks up the security blob associated with @skb and return a pointer
 * to the start of the buffer assigned to the LSM specified by @lsm_id.
 *
 * Return: Pointer to the security blob buffer assigned to @lsm_id, NULL
 *         on error.
 */
void *security_skb_get_blob(struct sk_buff *skb, int lsm_id);

... beyond that, I would expect that individual LSMs would interoperate
with the new skb security blobs similar to how they interoperate with
other security blobs today.  The only significant difference is that
instead of fetching the blob via adding an offset to a void security
pointer, they would fetch the blob via a call to security_skb_get_blob().

--
paul-moore.com
