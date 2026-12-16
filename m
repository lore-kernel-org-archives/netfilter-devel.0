Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411820;
	b=egcTDyCl+Hig6j1rF/GngUjwXn1HAZlVNXCbzogvKqCvWUBp99XJCUyzRuoY40a5Olom
	 ZHgjPJzSfjzJ3MkyaK/KeCF7B6lT+Ofzj5i6JWaDxZrl1GKv2xUzx8CEi/6dz6gDK3GEk
	 nGjvtmri0wq8qvVLSuz23hVKTMdFBkU+sadGKIIgp8VxNAB9ScfjyO+MuUywxWcwud/pE
	 PwrxlIYVWSH2kCR13KrvHzxbhRdK1nFq5NbAhAX96e3MNPdXIp6jSMjQNQCt5e4wDZ7I+
	 8Rpggc1sXP0/0x7GhJMjYJTNxyDUiNSlhwd0Qp9ZY29XhwY9FWG84vDLjwiIAkL9G1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411820;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=YXm0JF+IWZrbyku43b9Bs9Oo1NlAkyV67nxuAGExjhw=;
	b=lNqbZmd5FSwGIFwnWDiBCa7gnlyVjj/6vUmYrzQNI/1sKEd2wWoNsM3BiLRuIouSYJ2D
	 D7LVJSaCCv8cdOPZYPpZYXwuSj723B01tpB4XUlrj8pCIopyzPnAmvO/QufgAl/jg7tt7
	 trIHfl6Nga6gtToEq/xtX6A/BK/PZv8LUaD/zN68TtUEth4fma+AaIE6IWXXlhUwXz2Ep
	 qJF4SbqOzT8h21B3M7blS1Et05eyx4WfUPOUQ8+xt+2upe90ibF1liDc4BQYlbrm7nYDt
	 k2qpVhesiKS85sfcSf2u1dDq+SSmyGqc4FHgTN4cZ6CkwWuDcq5Waq6t12jZCWQnaQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09496606A320
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09496606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-865e35ffa86so1743281a34.1
        for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 01:03:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411818; x=1798016618;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXm0JF+IWZrbyku43b9Bs9Oo1NlAkyV67nxuAGExjhw=;
        b=wyxyM2kAbtnYvOCyo2kb0Nuj1eaApoOmsYLceiWTsjn/WzDCTaifL1wig7KP8RoLUd
         WYKneztTpLXM6ie6Y4Hm/dGGueIvQjSUXMtD2lNsJn1P2QtPIl4G0uJDQkXFpG1KC7IX
         4uCXkskmZKUnmpa6fje/5gLb9m/ENpxcjWE46B8Jyut2KNqc6KwDJpWEHGq3KtLnwzIn
         7EnSZw3usnrLe63ZjpSaOQAiFHUEXe2YfSkvZ7DSxeO1cIHcDkN+eJthRADtoQmK7VfQ
         5BdnR2WEFlhOOE0yNK8mq7965yEuztx7zxsg0S22X+zlcblNaFDpeOsgcAi19BVZr2Qw
         yzeQ==
X-Forwarded-Encrypted: i=1; AL+hErGk3UmVm4OPGEAM2lAX8T3jAoMVGG2Iz5P7P7u6YFEDXFkAXIB1BWQ5JAApxDIy91LTqI4+H5mMCSNgHx+RUr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoqh0OiQaCg2f5rrzX/BHgII7xsvkiuNLOYpz27oqwfFgppV5g
	1ZHVReYiRyHBj6IuTRJMin4Yb0WE9HhPAftdEHRX59ejPeJ5ZnLcJZfBCW/oEWtKxLTsWQToG03
	lV4XE4YeL2UfXYgxfF8z1TH6ZN/aey7UvbHlAfZuZMr2tgpRahP6xXgnAAZU=
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2916:b0:71b:7929:cb54 with SMTP id
 006d021491bc7-71f6814ef32mr1787090eaf.38.1797411817965; Wed, 16 Dec 2026
 01:03:37 -0800 (PST)
Date: Wed, 16 Dec 2026 01:03:37 -0800
In-Reply-To: <20261208-mt7620-nf-flowtable-mac-submit-20261209-v1-1-6cc35ef76424@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2253e9.4d0c2b3a.33b95a.0002.GAE@google.com>
Subject: [syzbot ci] Re: netfilter: nft_flow_offload: invalidate flows on MAC
 address change
From: syzbot ci <syzbot+ci7bf98ec0ae2cb562@syzkaller.appspotmail.com>
To: coreteam@netfilter.org, davem@davemloft.net, devnull@kernel.org, 
	dormancygrace@gmail.com, fw@strlen.de, netfilter-devel@vger.kernel.org, 
	pablo@netfilter.org, phil@nwl.cc
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] netfilter: nft_flow_offload: invalidate flows on MAC address change
https://lore.kernel.org/all/20261208-mt7620-nf-flowtable-mac-submit-20261209-v1-1-6cc35ef76424@gmail.com
* [PATCH RFC nf] netfilter: nft_flow_offload: invalidate flows on MAC address change

and found the following issue:
WARNING in check_flush_dependency

Full report is available here:
https://ci.syzbot.org/series/924cccce-4435-4c03-b635-c94a2e40b8ba

***

WARNING in check_flush_dependency

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c148c9e4-19ee-416e-89f7-48f78376401b/config

bond11: (slave veth7): making interface the new active one
------------[ cut here ]------------
workqueue: WQ_MEM_RECLAIM bond11:bond_mii_monitor is flushing !WQ_MEM_RECLAIM events_power_efficient:nf_flow_offload_work_gc
WARNING: kernel/workqueue.c:4049 at check_flush_dependency+0x288/0x3d0, CPU#0: kworker/u8:2/5646
Modules linked in:
CPU: 0 UID: 0 PID: 5646 Comm: kworker/u8:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: bond11 bond_mii_monitor
RIP: 0010:check_flush_dependency+0x30a/0x3d0
Code: e8 03 48 b9 00 00 00 00 00 fc ff df 80 3c 08 00 74 08 4c 89 f7 e8 b6 2b b2 00 49 8b 16 4c 89 ef 48 89 ee 48 89 d9 4c 8b 04 24 <67> 48 0f b9 3a e9 54 ff ff ff 44 89 f1 80 e1 07 80 c1 03 38 c1 0f
RSP: 0018:ffffc90004646ba0 EFLAGS: 00010046
RAX: 1ffff1102d87abc3 RBX: ffff888100069d78 RCX: ffff888100069d78
RDX: ffffffff86b88360 RSI: ffff88810ff39178 RDI: ffffffff91c11530
RBP: ffff88810ff39178 R08: ffffffff8a3c9ad0 R09: 1ffff1100423b13e
R10: dffffc0000000000 R11: ffffed100423b13f R12: ffff88811b4e5008
R13: ffffffff91c11530 R14: ffff88816c3d5e18 R15: ffff88816c3d5e20
FS:  0000000000000000(0000) GS:ffff88818bdf2000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000110c25cd4a CR3: 00000001159ea000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 __flush_work+0x2c7/0xd30
 nf_flow_table_gc_cleanup+0x2da/0x330
 nf_flow_table_cleanup+0xab/0x100
 flow_offload_netdev_event+0x60/0x80
 notifier_call_chain+0x1a5/0x3d0
 netif_set_mac_address+0x393/0x4d0
 dev_set_mac_address+0x10e/0x220
 alb_set_slave_mac_addr+0x1bc/0x2f0
 alb_swap_mac_addr+0x230/0x340
 bond_alb_handle_active_change+0xbb7/0xe50
 bond_change_active_slave+0x1098/0x36d0
 bond_select_active_slave+0x8a6/0xcd0
 bond_mii_monitor+0x3684/0x3950
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
