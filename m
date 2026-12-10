Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909686;
	b=IZ0QNA+ARmln2GmdydlokjU3Mm8HhUVwEb2gpzyggXBwcpolyAZAdwa40yezHsq/AwTy
	 gNVUtx8chgmIUtq42jTLVU+mUt9/VJY5osIeylakgna+XHfwPbyCYvKzecsnPZQkv47a8
	 sETB7Q/C0gZfgXuTHe40k0XuRbjxVFFWCTsPaaxr+tSNVwjpVEn4S8jE1sUeBOKGfiQnw
	 dVlnM+WT7vz5G5L3HVRnUeUtfEcAYIFxORjgnMKLEyLF2rciodLqL+qcHd1FuUGiC5qxV
	 S2Qjs16NSbTwyiQWApOpBm+oz/1TWl9rBo1fE3LzACjAue0YQaS5lDJ5tvPsEK5xz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909686;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=YQdHMfON6mj0AbAaFsDrpgkAW2/Shj5CbX0h+dNj9f0=;
	b=CFWt8eV/LfgDwOGH+2Iqhpnk/4UM07ijHdkQAyhk3SPjBeaG295kA32Y3VB4xZXaYCn2
	 xj7bpvZ8rU7QtkVL+VXHepLbXyxhDSzmL1ydz335LCugmwBIY38lAHA4gJKvYkLi3Eim9
	 u/Lc15bcJuzjPBgu5v201piLnkkmaAyX5PssNpQRl81Qu1b7bzof2NX0APIOmBF6w69/w
	 Td/P/v1G+q3wPnDt8aMnMTU9xDDB1wEwqTTXxEcm7kmsZ7Isma+Rn+G4hqhTsPGQbG4gq
	 cz36R4iHjk7eedNWZBd4E7U4oyg3y3ta5K3//DmASmHbZbYsbOp33wqU9hyCJYgKA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31434606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 13:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31434606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b37620eb73so2542421b6e.1
        for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 05:34:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909685; x=1797514485;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQdHMfON6mj0AbAaFsDrpgkAW2/Shj5CbX0h+dNj9f0=;
        b=Q20hCeY1QhFDb0UPdTVcCvitcsfftcR3zogZCZeigfGxwkn3aTC+8wTfCniRF7NrWz
         z0x9bJdI8rBPQ+1cSxmKlKlUGJ6ZPhII20JgARh3grCEHVdx3Rsp0PIWOFkV+ozNxtNT
         bOr276BHQfb5rXmPkVnhw6zCM7x7kS5IVxmpFhK1vk/T4KuXnoh7+AwGAwV8H3BN8wzq
         4jizulwAPAkQf3mimnZou79ZZQWiwvO3anPvNaY9akiw2V9WGDMB6PmZ5+Xp53Oa7jyz
         CNDxgzuq8VqmoEW0XHl5X2TlUMMLFilOM0zGE3Jdd6zf1PysiodCSk3qgQENalpYvJlX
         s93A==
X-Forwarded-Encrypted: i=1; AL+hErFyyRrCbgqWqIoQnEYd8hlAMww0GQAp7MXj0o8UoTKf1OH3fIsFIjoHY5x/AfOKCFqNBC8BQqNuSBoVGxYeRms=@vger.kernel.org
X-Gm-Message-State: APuU4Z++I//nPIyUhqP0fqdzjK7Fz4URfkTOMdg+CyzxQ1QHKD6JpD6o
	OugxxkFrX+RMpxdl1sh2aeWnhXvRuriyAvGM7k5Tklz8MFGdinnSRl6oQ9taCpjg7QIWMSnvLeT
	sg7bsHaYgj3SfIV68mdESWNhIJ9uXxtvQXIwRXuo+njRLVjmSQylFnbvLyC0=
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c3ec:b0:4f4:d7:b16d with SMTP id
 5614622812f47-57f93f5c1aemr5363461b6e.60.1796909685210; Thu, 10 Dec 2026
 05:34:45 -0800 (PST)
Date: Thu, 10 Dec 2026 05:34:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1aaa75.bf6e6ada.2ab8e1.0000.GAE@google.com>
Subject: [syzbot] [netfilter?] possible deadlock in get_epoll_tfile_raw_ptr
From: syzbot <syzbot+1237755f15774cab431f@syzkaller.appspotmail.com>
To: andrii@kernel.org, ast@kernel.org, bpf@vger.kernel.org, 
	daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com, fw@strlen.de, 
	ihor.solodrai@linux.dev, jolsa@kernel.org, linux-kernel@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pablo@netfilter.org, sdf@fomichev.me, 
	song@kernel.org, syzkaller-bugs@googlegroups.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    a05103f55401 Merge tag 'xsa544-tag' of git://git.kernel.or.=
.
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/li=
nux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=3D141eee7d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D241ed059340ca5c=
c
dashboard link: https://syzkaller.appspot.com/bug?extid=3D1237755f15774cab4=
31f
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D1317d96d580000

The issue was bisected by AI to candidate commits (most relevant first):

commit 97246d6d21c21fb4c5235770a21855e457096a96
Author: Stanislav Fomichev <sdf@fomichev.me>
Date:   Wed Mar 5 16:37:27 2025 +0000

    net: hold netdev instance lock during ndo_bpf

commit 4c975fd700022c90e61a46326e3444e08317876e
Author: Stanislav Fomichev <sdf@fomichev.me>
Date:   Tue Apr 1 16:34:43 2025 +0000

    net: hold instance lock during NETDEV_REGISTER/UP

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D83ef94a3-68e1-487=
d-a039-b6faf48282b3

AI-generated root cause summary:
Lockdep detects a 6-lock circular dependency (`exec_update_lock` -> `ep->mt=
x` ->
`xs->mutex` -> `dev->lock` -> `nft_net->commit_mutex` -> procfs `inode->i_r=
wsem`
-> `exec_update_lock`) caused by lock-hierarchy inversions across `kcmp` an=
d
`nf_tables`/`xt_bpf`. Specifically, `__do_sys_kcmp()` (`kernel/kcmp.c`) hol=
ds
`&sig->exec_update_lock` across `kcmp_epoll_target()` ->
`get_epoll_tfile_raw_ptr()`, acquiring `&ep->mtx` even though `ep->mtx` is =
an
outer lock held across arbitrary `f_op->poll()` callbacks (such as
`xsk_poll()`), and `fs/exec.c` requires VFS locks to sit above
`exec_update_lock`. Meanwhile, `nf_tables_newrule()`
(`net/netfilter/nf_tables_api.c`) holds `&nft_net->commit_mutex`=E2=80=94wh=
ich is
ordered below `&dev->lock` in netdevice notifiers=E2=80=94while `xt_bpf`
(`__bpf_mt_check_path()` in `net/netfilter/xt_bpf.c`) resolves an arbitrary
user-supplied path via `kern_path()`, ordering procfs `inode->i_rwsem` belo=
w
`commit_mutex` and closing the cycle via `proc_map_files_readdir()` ->
`mm_access()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D1237755f1=
5774cab431f

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+1237755f15774cab431f@syzkaller.appspotmail.com

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor111/5983 is trying to acquire lock:
ffff88807e720860 (&ep->mtx){+.+.}-{4:4}, at: get_epoll_tfile_raw_ptr+0x80/0=
x190 fs/eventpoll.c:2941

but task is already holding lock:
ffff88802e22e4b0 (&sig->exec_update_lock){++++}-{4:4}, at: kcmp_lock kernel=
/kcmp.c:87 [inline]
ffff88802e22e4b0 (&sig->exec_update_lock){++++}-{4:4}, at: __do_sys_kcmp ke=
rnel/kcmp.c:159 [inline]
ffff88802e22e4b0 (&sig->exec_update_lock){++++}-{4:4}, at: __se_sys_kcmp+0x=
2b0/0x8f0 kernel/kcmp.c:135

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #5 (&sig->exec_update_lock){++++}-{4:4}:
       down_read_killable+0x4b/0x3b0 kernel/locking/rwsem.c:1599
       mm_access+0x4d/0x2c0 kernel/fork.c:1399
       proc_map_files_readdir+0x355/0xa80 fs/proc/base.c:2398
       iterate_dir+0x3db/0x880 fs/readdir.c:114
       __do_sys_getdents64 fs/readdir.c:404 [inline]
       __se_sys_getdents64+0xf1/0x280 fs/readdir.c:389
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x28a/0x6d0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x33/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #4 (&sb->s_type->i_mutex_key#12){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1574
       inode_lock_shared include/linux/fs.h:1044 [inline]
       lookup_slow+0x46/0x80 fs/namei.c:1941
       walk_component fs/namei.c:2288 [inline]
       lookup_last fs/namei.c:2795 [inline]
       path_lookupat+0x3f5/0x8c0 fs/namei.c:2819
       filename_lookup+0x265/0x5d0 fs/namei.c:2848
       kern_path+0x3d/0x150 fs/namei.c:3042
       bpf_prog_get_type_path+0xa3/0x270 kernel/bpf/inode.c:647
       __bpf_mt_check_path net/netfilter/xt_bpf.c:60 [inline]
       bpf_mt_check_v1+0x156/0x360 net/netfilter/xt_bpf.c:84
       xt_checkentry_match net/netfilter/x_tables.c:543 [inline]
       xt_check_match+0x602/0xce0 net/netfilter/x_tables.c:576
       __nft_match_init+0x66b/0x8c0 net/netfilter/nft_compat.c:561
       nft_match_large_init+0xc0/0x150 net/netfilter/nft_compat.c:583
       nf_tables_newexpr net/netfilter/nf_tables_api.c:3679 [inline]
       nf_tables_newrule+0x179e/0x2880 net/netfilter/nf_tables_api.c:4497
       nfnetlink_rcv_batch net/netfilter/nfnetlink.c:524 [inline]
       nfnetlink_rcv_skb_batch net/netfilter/nfnetlink.c:647 [inline]
       nfnetlink_rcv+0x1288/0x28c0 net/netfilter/nfnetlink.c:665
       netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
       netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
       netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
       sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
       __sock_sendmsg net/socket.c:816 [inline]
       __sys_sendto+0x435/0x5c0 net/socket.c:2281
       __do_compat_sys_socketcall net/compat.c:-1 [inline]
       __se_compat_sys_socketcall net/compat.c:422 [inline]
       __ia32_compat_sys_socketcall+0x391/0xa50 net/compat.c:422
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x28a/0x6d0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x33/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #3 (&nft_net->commit_mutex){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nf_tables_netdev_event+0xad/0x160 net/netfilter/nft_chain_filter.c:4=
16
       call_netdevice_notifier net/core/dev.c:1954 [inline]
       call_netdevice_register_notifiers net/core/dev.c:1962 [inline]
       call_netdevice_register_net_notifiers+0x133/0x750 net/core/dev.c:199=
5
       register_netdevice_notifier+0x96/0x160 net/core/dev.c:2051
       nft_chain_filter_netdev_init net/netfilter/nft_chain_filter.c:442 [i=
nline]
       nft_chain_filter_init+0x1d/0x80 net/netfilter/nft_chain_filter.c:468
       nf_tables_module_init+0x25/0xd0 net/netfilter/nf_tables_api.c:12282
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #2 (&dev->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       netdev_lock include/linux/netdevice.h:2885 [inline]
       netdev_lock_ops include/net/netdev_lock.h:42 [inline]
       xsk_bind+0x331/0x1380 net/xdp/xsk.c:1645
       __sys_bind_socket net/socket.c:1945 [inline]
       __sys_bind+0x2d9/0x3f0 net/socket.c:1976
       __do_compat_sys_socketcall net/compat.c:450 [inline]
       __se_compat_sys_socketcall net/compat.c:422 [inline]
       __ia32_compat_sys_socketcall+0x919/0xa50 net/compat.c:422
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x28a/0x6d0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x33/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #1 (&xs->mutex){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       __xsk_generic_xmit net/xdp/xsk.c:1212 [inline]
       xsk_generic_xmit+0x13b/0x4900 net/xdp/xsk.c:1330
       xsk_poll+0x326/0x670 net/xdp/xsk.c:1458
       sock_poll+0x341/0x460 net/socket.c:1515
       vfs_poll include/linux/poll.h:82 [inline]
       ep_item_poll fs/eventpoll.c:1344 [inline]
       ep_insert+0x11da/0x1af0 fs/eventpoll.c:1943
       do_epoll_ctl_file+0x8c2/0xee0 fs/eventpoll.c:2709
       do_epoll_ctl fs/eventpoll.c:2756 [inline]
       __do_sys_epoll_ctl fs/eventpoll.c:2773 [inline]
       __se_sys_epoll_ctl+0x162/0x230 fs/eventpoll.c:2764
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x28a/0x6d0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x33/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #0 (&ep->mtx){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       get_epoll_tfile_raw_ptr+0x80/0x190 fs/eventpoll.c:2941
       kcmp_epoll_target+0x14f/0x1f0 kernel/kcmp.c:117
       __do_sys_kcmp kernel/kcmp.c:207 [inline]
       __se_sys_kcmp+0x668/0x8f0 kernel/kcmp.c:135
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x28a/0x6d0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x33/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

other info that might help us debug this:

Chain exists of:
  &ep->mtx --> &sb->s_type->i_mutex_key#12 --> &sig->exec_update_lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&sig->exec_update_lock);
                               lock(&sb->s_type->i_mutex_key#12);
                               lock(&sig->exec_update_lock);
  lock(&ep->mtx);

 *** DEADLOCK ***

locks held by syz-executor111/5983: 1, on CPU#1:
 #0: ffff88802e22e4b0 (&sig->exec_update_lock){++++}-{4:4}, at: kcmp_lock k=
ernel/kcmp.c:87 [inline]
 #0: ffff88802e22e4b0 (&sig->exec_update_lock){++++}-{4:4}, at: __do_sys_kc=
mp kernel/kcmp.c:159 [inline]
 #0: ffff88802e22e4b0 (&sig->exec_update_lock){++++}-{4:4}, at: __se_sys_kc=
mp+0x2b0/0x8f0 kernel/kcmp.c:135

stack backtrace:
CPU: 1 UID: 0 PID: 5983 Comm: syz-executor111 Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
 get_epoll_tfile_raw_ptr+0x80/0x190 fs/eventpoll.c:2941
 kcmp_epoll_target+0x14f/0x1f0 kernel/kcmp.c:117
 __do_sys_kcmp kernel/kcmp.c:207 [inline]
 __se_sys_kcmp+0x668/0x8f0 kernel/kcmp.c:135
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x28a/0x6d0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x33/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf7e9df1c
Code: 90 85 d2 74 0a 89 ce 81 e6 ff 0f 00 00 89 32 85 c0 74 05 c1 e9 0c 89 =
08 31 c0 5e 5d c3 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 9=
0 90 90 90 90 90 90 90 90 90 90 90 90 90 90 58 b8
RSP: 002b:00000000ffe6c8cc EFLAGS: 00000206 ORIG_RAX: 000000000000015d
RAX: ffffffffffffffda RBX: 000000000000175f RCX: 000000000000175f
RDX: 0000000000000007 RSI: 0000000000000003 RDI: 00000000ffe6c958
RBP: 0000000000000010 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000206 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
----------------
Code disassembly (best guess):
   0:	90                   	nop
   1:	85 d2                	test   %edx,%edx
   3:	74 0a                	je     0xf
   5:	89 ce                	mov    %ecx,%esi
   7:	81 e6 ff 0f 00 00    	and    $0xfff,%esi
   d:	89 32                	mov    %esi,(%rdx)
   f:	85 c0                	test   %eax,%eax
  11:	74 05                	je     0x18
  13:	c1 e9 0c             	shr    $0xc,%ecx
  16:	89 08                	mov    %ecx,(%rax)
  18:	31 c0                	xor    %eax,%eax
  1a:	5e                   	pop    %rsi
  1b:	5d                   	pop    %rbp
  1c:	c3                   	ret
  1d:	90                   	nop
  1e:	0f 1f 00             	nopl   (%rax)
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
* 2a:	5d                   	pop    %rbp <-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	90                   	nop
  30:	90                   	nop
  31:	90                   	nop
  32:	90                   	nop
  33:	90                   	nop
  34:	90                   	nop
  35:	90                   	nop
  36:	90                   	nop
  37:	90                   	nop
  38:	90                   	nop
  39:	90                   	nop
  3a:	90                   	nop
  3b:	90                   	nop
  3c:	90                   	nop
  3d:	90                   	nop
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
