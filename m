Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661284;
	b=TattKI6aqOdQx9Gd5J+7h22xZ355Q6wqvCAmJGqYR81aIYf9jZQ1mEqq6H6XqwArO+kb
	 f9A7GNGyh1he44SrztB2g2wR70Si2YkUtlgiX6HlxXfFU2mUHyTQgJnw/9MYtwzcSEmry
	 6fopBXr2Kg9RTU44Yu8/yEsF3D8LU5ugNKKPX8hcuZsv4v/uY8pAB+QyiumHKO2fOqTJW
	 zYJ8cyje46KzzhoB/WeSWlrs0Qy+zmI7/1ezfNgTqQyuw9FKF2f7MccbLlYen81gAeP+k
	 RZDKsfOyBwkc+ylxH+yhcujBRXGeHBg6Scat5Z5Lj5T3YWKPq8vZyGTqwO5RZvz+Zag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
	b=wfFnLscjFBkS8TF7VBbQxR8k86hwbJRpH1S9JwQ4o9ergeXm+hkgWf8pZsn/r0wibNLd
	 BtupVE9cHbhSRcxcTJC7BuI7JXUCRWyRij8FopLzaEgdyYjVSRowzGJQnwxhrTE4lSBl6
	 XSovWnaHrbdlTAyqc+QVOKTBmBz+m3BwERoMIxVqb61Oi62eNkUI+qJ6mg9aq2V5mnry6
	 y3t/rgv766z2RQ6XGI7JlnyNc53imp5mKPtnQEsdmtDio9XmgIqpEOl3kR3goFr45jc5v
	 O6w7HTlfwCk2Ml3RN9nvhBZFDJTRI0pmaSSphvPMmpWEqcVIvKmpKvDWvz+DW8mAJ+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VQlcQY/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624D8606A31F
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 16:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQlcQY/5
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91f0274f88cso50585546d6.0
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 08:34:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661282; cv=none;
        d=google.com; s=arc-20260327;
        b=iBZDQfgFjAoKem1AFrUQPKMPcn4c9LXHU2XG8o1n95KuEWV9bVfVLomruBvetZVUED
         SeZgnEvnE/YC8Q0RMQz3rxYT9635QsmHJOwZYR8cKUMNEH/nWYaZ0PnpJLX7DkgCSyFI
         CoL1rwQ5kzF4DWAps284mYXPvgsiGUQQ59UND0UQsXM9azbdlE9OFOCPj5CWosiI7g76
         7bKsDmClNiu6hfPZVFe36kdnC3oZSfpt1i2geJKrjCX8xD8RB4OFWKMVplgCxhIg+5Wy
         ywVRpXAemLnDWI3S7p3mmGth0g+e/Wj6vIfZbILklystXKg1nO406GINJu/aE3PGXpVM
         9UnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        fh=SRmcWapzx5SdzE97yYmWR5BxEo6RuFoPuhPjV2Lpx28=;
        b=Mkg1P1j1XuuR038xMEIk4ieOtfjNWeO2HK9FfnaGoCCaWhXoAl3HohyzrhnCmamkEr
         nztEHFnTOJMEmV+lO8jhvGJfJj2vSF6tGRNCyBFV8BBC2+RFe0BAf2KEaZF2OX2sP5Px
         APU3Swwj1TcBhjOWxWTjSZVa/s1++UtC5QyGn/zCyrRpA0S+1Kl43UP9l3neiuXHKKvB
         XtrPIQSI1WprnmfWM7CP/IXzAPteE+KLGEebNDzEzsJ1Mkc+MNLbi1UiBx4vv/SCeI6k
         TwNhTgFT7mw6XNoLx17inyf55p5VNHhc+k2zVeufI8QmoS/cWLkSfA+mCF1Bsv7toSs8
         QTsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796661282; x=1797266082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        b=VQlcQY/58mhr3BshmlPFnmWbyF5SimfuQKMrQ2k0UrFHpMt9sjoiHhQ+uLAGle+jYw
         KHoeC8vdC+e0xETYWS8zm+L0ZblSBNkoctSwz8BLe6loOYNaQ/VkfCHFvDoL/Jgl9uZW
         ZsG2LfoFf+fgGHOnobtYyFH3ne3xmM+Nqc9awGkZ5ovqIp2WJFN9rTrmpU/O59OLUpNh
         vO00rdvoIpCEs6n089uHljBRg7X6n2IQ3nmWMi1rcLzMeSnKosaIF3efhbArTplWyaat
         B/wvU5bP2GK+o0oGrp/G6uc9fahEPqEL/mGJkYfHup9llfD23NDyTOwy3LqAWWuB/TQx
         ndRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661282; x=1797266082;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        b=yPAk6u1wkWYdcf+be/SkmJusPZv9WDeA3lzARbIWba9RziHC+cM5Cb/3CJlURyY/3w
         2l/NWre6TG4iI5bJpiruNpy5Ts2Aa5tTeWWIaV81zvsgFpRynIiN5oAqoB1dX7hQxMzb
         N36Jz2/FSOkGFeouxSFzS8HmF1rhGCLwek+Ob5nGvcQ9oak4qY5zAOHen1p4WcHYJ5w7
         P+M9raIBFo/zASVywDPaS0MZDO/zhbTtq+DKniqeEbaNKwm87nIoib0L7pYKLI+MiaPS
         /+bBvmG+ivYxfbGASXu8J2KKhL497ABl1y+zXUqwWzv71iqJ/PiSesIeBdmsrMUiX9tk
         zeCw==
X-Forwarded-Encrypted: i=1; AL+hErGDj++8o2PsVsE/tHiQ8y50v5VkvFvNfJo9uXLZs3+eUT/fc67epUOmweRmvM4ABH1yae+3Uq4Hho6k+DX0J24=@vger.kernel.org
X-Gm-Message-State: AB4q+uEub/Z4nYVTZfh1IzEx7Z4GD1qEWBD7fDt6SAFq6+tx2NldrPy/
	albqYVZaV2Fm3dypKIoJfY/bFBlDwPJNyQf8BHs1D0X2pmQ4vd/YHsLFQqVm9kQTAOLyvF+MwDo
	LOApA+pHeKz4SS3Av3vjAvrXdQHZlMb9jtijepYYo
X-Gm-Gg: AZFdTZfwpfPz1+atzBbHtjGUNxlsH5cEt46AcqFI4yQs5sWhepb9oJY3+impl3kLRGv
	T1eZOMhqo472sUcz8Ysy1sSqkl0zTzVknFAzWhKtuaa+/koK8NbgCoqzb9y9WICf8sikhzOTbbE
	1VuVt3OVlbnNcGlksrklAdVipPcWaNJa+Bor5AgECVQUgEOnNYQWOwRzJrtkQYdL4xJyWHjiBHh
	gV4lP7iv07HTwwOrhcrJvFPCYEZ24zUvzFhqbUYdKcipHL0ZKydGnlUhKXkyY4jtfN/lFLOGQ/m
	JWrqRaW8Uw0weHcL5j231GxXCX1LkR42xzrbEoOWgW5U8k9cd242ikviVr7T1ZbyjdRIucphXeN
	oFQH8TUfzhgim41wqqSHrM5J3d/C8Y7QOJLME1UCNPEff/p/+J4TwTpXhAz5gp9hsQ1qAsp7MVE
	bWBglTrc/xuKVFmyGlxWVfQVg=
X-Received: by 2002:ad4:5aa2:0:b0:921:dfc3:1de7 with SMTP id
 6a1803df08f44-921e267ebf9mr172634196d6.10.1796661281020; Mon, 07 Dec 2026
 08:34:41 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201085814.82573-1-alex000young@gmail.com> <6b16d881.7375a9b9.1d867b.110d.GAE@google.com>
In-Reply-To: <6b16d881.7375a9b9.1d867b.110d.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Mon, 7 Dec 2026 17:34:28 +0100
X-Gm-Features: Aa3M54opACBisu7ZtxGl9KXB8V5iNij_GBADxm7NagAk6FIDmwVvW1WP3rfBKWQ
Message-ID: <CAJWNTGxGD0asuog1wj6US4vcTB1GK88YOdqdiqpQm=CDKkBjFA@mail.gmail.com>
Subject: Re: [syzbot ci] Re: netfilter: conntrack: serialize helper extension allocation
To: syzbot ci <syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com>
Cc: alex000young@gmail.com, coreteam@netfilter.org, davem@davemloft.net, 
	edumazet@kernel.org, fw@strlen.de, kuba@kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	willemb@google.com, syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Mon, Dec 7, 2026 at 5:02=E2=80=AFPM syzbot ci
<syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] netfilter: conntrack: serialize helper extension allocation
> https://lore.kernel.org/all/20261201085814.82573-1-alex000young@gmail.com
> * [PATCH net] netfilter: conntrack: serialize helper extension allocation
>
> and found the following issue:
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> Full report is available here:
> https://ci.syzbot.org/series/6761df87-b76d-4b3c-80ff-3b3a54bb4242
>
> ***
>
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> tree:      net
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netde=
v/net.git
> base:      229a3df3965f65d673a40b89433518812091eee5
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/ac38eb7b-80da-4211-9d9f-aff64c934=
cfe/config
> syz repro: https://ci.syzbot.org/findings/10737bbe-8ad3-46bd-b701-be3b829=
48430/syz_repro
>
> INFO: trying to register non-static key.
> The code is fine but needs lockdep annotation, or maybe
> you didn't initialize this object before use?
> turning off the locking correctness validator.
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
>  register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
>  __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5162
>  lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
>  __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
>  _raw_spin_lock_bh+0x36/0x50 kernel/locking/spinlock.c:205
>  spin_lock_bh include/linux/spinlock.h:353 [inline]
>  nf_ct_helper_ext_add+0x23/0xb0 net/netfilter/nf_conntrack_helper.c:187
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> BUG: sleeping function called from invalid context at ./include/linux/sch=
ed/mm.h:322
> in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 5897, name: syz.0.=
17
> preempt_count: 201, expected: 0
> RCU nest depth: 0, expected: 0
> INFO: lockdep is turned off.
> Preemption disabled at:
> [<0000000000000000>] 0x0
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  __might_resched+0x36a/0x4c0 kernel/sched/core.c:9250
>  might_alloc include/linux/sched/mm.h:322 [inline]
>  slab_pre_alloc_hook mm/slub.c:4673 [inline]
>  slab_alloc_node mm/slub.c:5011 [inline]
>  __do_kmalloc_node mm/slub.c:5530 [inline]
>  __kmalloc_node_track_caller_noprof+0xec/0x720 mm/slub.c:5662
>  __do_krealloc mm/slub.c:7075 [inline]
>  krealloc_node_align_noprof+0x19a/0x390 mm/slub.c:7096
>  nf_ct_ext_add+0x1f3/0x4a0 net/netfilter/nf_conntrack_extend.c:126
>  nf_ct_helper_ext_add+0x2f/0xb0 net/netfilter/nf_conntrack_helper.c:188
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> ip_tables: iptables: counters copy to user failed while replacing table
>
>
> ***
>
> If these findings have caused you to resend the series or submit a
> separate fix, please add the following tag to your commit message:
>   Tested-by: syzbot@syzkaller.appspotmail.com
>
> ---
> This report is generated by a bot. It may contain errors.
> syzbot ci engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-bugs" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-bugs+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-bugs/6b16d881.7375a9b9.1d867b.110d.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
