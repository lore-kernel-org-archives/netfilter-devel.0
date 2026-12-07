Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661357;
	b=uA7wBfFHc3WXvukfq3wTBB1mBkipTjc7K6009lLuhk6FBHeq0GaOX/7IydftbmaJE4Bp
	 1QcSmj/kdgrEPUgZEfaS6ZG/MhOT7ZILvSOk8URqK8dGL3Z3sINpuNl8VGL6pdJ8Uo5UI
	 jIuH7qWQmBfJNJJoUKIYqyA/GKMvH0decvhatA9TLmIGGxdczgOZJ8BQ67paumfK4g8il
	 OSPLqAvIBXjVeWE2Rz2J7PAw/pcpR9GdSL6v++KXoW4OT6J/5wjB7QK1t4gXwAyzlAR1k
	 ZDtbxphu1jSA26XJSwg/Q2NgTAjKrWoTCMmf6XHC165nm4j0oUFMTXW1afr9t/mkohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661357;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L06pGh34mjSQvqQWAYdZ4UxLli+HWNZqdPOsuROxZuY=;
	b=bh82PMliW3XSGt54IIn5bWyGDS57gQ5W/LwxcpmpQ5D2jG93pfbUkwrbKnzhjROuOhVJ
	 2/ANfYRedhCGhsO7Tip0FSzXWTS+XzQSS+zOGwyba5uG4rFvljhDJ9dMVuqe85SG+Pbbq
	 7UWET3PuiT+mdf7tqKfqREjDoAaEvOMJkPF3rjya3fDE1TRRP/cjM2EoEyMZJhzifCLpG
	 ZuSdPaTVE/m0XjtSYN7/kcCBzMRxbrljHapka8rOWJEZ/TKUn8/kOjia+ondAUkGzcoMw
	 ba3LpD5NUCBGOqYTuaJPEjoJ/rYQvO4k69Qx97CmKQ+TA7yWhjQRwv1+YkKKEWFT1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DFD606A334
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 16:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65DFD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e9eso4213642b6e.3
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 08:35:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661356; x=1797266156;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:in-reply-to:date:mime-version:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L06pGh34mjSQvqQWAYdZ4UxLli+HWNZqdPOsuROxZuY=;
        b=amxCRH2zGfZC7ayXLpHm7vOFVFrd3ITaYdtPhhK5OR3bgtbQHtFe06aKXp9GfdU5Ka
         0v4K5d7XI7mv9TURFMKImGwh5IVfuWu4LxIR1RKR/jz3OfqF8LZQ+uzs/Zwv9zNIXgm8
         ZXxfqKIOfcL67Q62hD746MSdqAdHRYs2UGEiZcAUbrnK2CMRRAUEb7PFNXzw0ss7vOrZ
         331lS9iMdg24mKaadCUaoSZFryO/vkEGY4FY3pFwlegNLBo65ZaD8eidt8/hZx/iXthg
         b8YxodqaqG9W1fK3zs2/ucbeFXbPiYag5v1NIoQ7KxaN+HtU7Fhk95tp2Q8QuU7Z4Ivc
         85Rw==
X-Forwarded-Encrypted: i=1; AL+hErEdWxtXyI011dh0P3ZezLa7gpQdgKERI3wvbJLCsvJ5CTg4EQV6ndHsrnd/TsC72esLpQbhwj/qztgFOirQvVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zq566RRU1acHZ/dGAUpodHaW/P+vISH0DUb0XEdaeHTCfNCGR
	etKGquGsbNz02/QkLfGvEIwQQ39mDErnrUSl4SYocYMXEhWt7RooPelvGnCOaDUq4Rpa+LDQ9hi
	P0H1JRHWd6tgdL94AkSVhs1ZZHhMZXGAysqZaeRkg+vaL+De0jTy7jXmWBXc=
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:67c6:b0:573:8745:a99c with SMTP id
 5614622812f47-57f2085a26bmr9701567b6e.62.1796661356486; Mon, 07 Dec 2026
 08:35:56 -0800 (PST)
Date: Mon, 07 Dec 2026 08:35:56 -0800
In-Reply-To: <CAJWNTGxGD0asuog1wj6US4vcTB1GK88YOdqdiqpQm=CDKkBjFA@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16e06c.7375a9b9.1d867b.1502.GAE@google.com>
Subject: Re: Re: [syzbot ci] Re: netfilter: conntrack: serialize helper
 extension allocation
From: syzbot ci <syzbot@syzkaller.appspotmail.com>
To: pimyn@google.com
Cc: alex000young@gmail.com, coreteam@netfilter.org, davem@davemloft.net, 
	edumazet@kernel.org, fw@strlen.de, kuba@kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	pimyn@google.com, syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> #syz upstream

Failed to process the command. Contact syzkaller@googlegroups.com.

>
>
> On Mon, Dec 7, 2026 at 5:02=E2=80=AFPM syzbot ci
> <syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com> wrote:
>>
>> syzbot ci has tested the following series
>>
>> [v1] netfilter: conntrack: serialize helper extension allocation
>> https://lore.kernel.org/all/20261201085814.82573-1-alex000young@gmail.co=
m
>> * [PATCH net] netfilter: conntrack: serialize helper extension allocatio=
n
>>
>> and found the following issue:
>> INFO: trying to register non-static key in nf_ct_helper_ext_add
>>
>> Full report is available here:
>> https://ci.syzbot.org/series/6761df87-b76d-4b3c-80ff-3b3a54bb4242
>>
>> ***
>>
>> INFO: trying to register non-static key in nf_ct_helper_ext_add
>>
>> tree:      net
>> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netd=
ev/net.git
>> base:      229a3df3965f65d673a40b89433518812091eee5
>> arch:      amd64
>> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
>> config:    https://ci.syzbot.org/builds/ac38eb7b-80da-4211-9d9f-aff64c93=
4cfe/config
>> syz repro: https://ci.syzbot.org/findings/10737bbe-8ad3-46bd-b701-be3b82=
948430/syz_repro
>>
>> INFO: trying to register non-static key.
>> The code is fine but needs lockdep annotation, or maybe
>> you didn't initialize this object before use?
>> turning off the locking correctness validator.
>> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(=
full)
>> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1=
.16.2-1 04/01/2014
>> Call Trace:
>>  <TASK>
>>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>>  assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
>>  register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
>>  __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5162
>>  lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
>>  __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
>>  _raw_spin_lock_bh+0x36/0x50 kernel/locking/spinlock.c:205
>>  spin_lock_bh include/linux/spinlock.h:353 [inline]
>>  nf_ct_helper_ext_add+0x23/0xb0 net/netfilter/nf_conntrack_helper.c:187
>>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>>  __sys_setsockopt net/socket.c:2424 [inline]
>>  __do_sys_setsockopt net/socket.c:2430 [inline]
>>  __se_sys_setsockopt net/socket.c:2427 [inline]
>>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>> RIP: 0033:0x7f0941da9b59
>> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 =
f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 f=
f ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
>> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
>> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
>> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
>> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
>> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
>> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>>  </TASK>
>> BUG: sleeping function called from invalid context at ./include/linux/sc=
hed/mm.h:322
>> in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 5897, name: syz.0=
.17
>> preempt_count: 201, expected: 0
>> RCU nest depth: 0, expected: 0
>> INFO: lockdep is turned off.
>> Preemption disabled at:
>> [<0000000000000000>] 0x0
>> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(=
full)
>> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1=
.16.2-1 04/01/2014
>> Call Trace:
>>  <TASK>
>>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>>  __might_resched+0x36a/0x4c0 kernel/sched/core.c:9250
>>  might_alloc include/linux/sched/mm.h:322 [inline]
>>  slab_pre_alloc_hook mm/slub.c:4673 [inline]
>>  slab_alloc_node mm/slub.c:5011 [inline]
>>  __do_kmalloc_node mm/slub.c:5530 [inline]
>>  __kmalloc_node_track_caller_noprof+0xec/0x720 mm/slub.c:5662
>>  __do_krealloc mm/slub.c:7075 [inline]
>>  krealloc_node_align_noprof+0x19a/0x390 mm/slub.c:7096
>>  nf_ct_ext_add+0x1f3/0x4a0 net/netfilter/nf_conntrack_extend.c:126
>>  nf_ct_helper_ext_add+0x2f/0xb0 net/netfilter/nf_conntrack_helper.c:188
>>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>>  __sys_setsockopt net/socket.c:2424 [inline]
>>  __do_sys_setsockopt net/socket.c:2430 [inline]
>>  __se_sys_setsockopt net/socket.c:2427 [inline]
>>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>> RIP: 0033:0x7f0941da9b59
>> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 =
f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 f=
f ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
>> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
>> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
>> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
>> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
>> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
>> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>>  </TASK>
>> ip_tables: iptables: counters copy to user failed while replacing table
>>
>>
>> ***
>>
>> If these findings have caused you to resend the series or submit a
>> separate fix, please add the following tag to your commit message:
>>   Tested-by: syzbot@syzkaller.appspotmail.com
>>
>> ---
>> This report is generated by a bot. It may contain errors.
>> syzbot ci engineers can be reached at syzkaller@googlegroups.com.
>>
>> --
>> You received this message because you are subscribed to the Google Group=
s "syzkaller-bugs" group.
>> To unsubscribe from this group and stop receiving emails from it, send a=
n email to syzkaller-bugs+unsubscribe@googlegroups.com.
>> To view this discussion visit https://groups.google.com/d/msgid/syzkalle=
r-bugs/6b16d881.7375a9b9.1d867b.110d.GAE%40google.com.
>
>
>
> --=20
> =E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
> Software Engineer
> Kernel Dynamic Analysis
> pimyn@google.com
