Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792928;
	b=2g8m/pLdTjQKnumzJRZKY12o4/DwWVSjyTFZed0G7zdewofWf4YcGvHHfJJsX4Iuflvk
	 3EvG0BQVCjI4qqmOlzL0aK2yNYVV457wKs77+h1WqVDB5sAN2BvUC40p7WhPuY/Vs35Wr
	 8aTHzOG9u88ozh6v6mUHcmTI+qTtGCi/8RRQqiIB9i+i+Qy6W1/XD+nOS3/CCDoA+F9yj
	 SvqhpJ65AzKUBMtWbslcMdziamNGWa4lJVXyL073L1t8kaXNiLSMLY5GWcJbBUWATVjf4
	 sDQJDUfH8EqBvls81ZU+R3iT0uwfjtbALyBFxBsZ2LTooR3xYbv2X3hd0lQ6ES7Ec+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792928;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=ksd3sW/HL/2ZvryHddO/xc8dt9doWkppHVWJmximGTU=;
	b=G/7QkTiwYZQTEZJkiMK8Bd+j/gQu0sVDnC/EaM+AIQiePZByCrptO1VqVolCpMmBVmvg
	 FCnUbmzHN0xOhMfMv0uv57q1vSRJD00AARJpnJGCqXn6eYirIHMuuXY8zWbfBwys6KdyZ
	 Ej92iTSLJ2onfLBvmY9Z2gSSms+pR6yuE4aNmQcTV/k47St3Kb9TC2zdcDlOuUfl9nCQ1
	 MhZOl+8nJO+QS/HP3jlKYC06cudIl6XK2G7xl4zKxtQDM9stNUc2g0Qzm/4mz/xyKEEpo
	 XL+Q90qy5jVCX/XmJUUi3k0VyB+u+1wb/o8IvV31MCH0LVhcQbH+XGPEi5Awo7N+tTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD62606A320
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 05:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD62606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a1dbb516so103388a34.0
        for <netfilter-devel@vger.kernel.org>; Tue, 08 Dec 2026 21:08:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792926; x=1797397726;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :in-reply-to:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ksd3sW/HL/2ZvryHddO/xc8dt9doWkppHVWJmximGTU=;
        b=cx0fEXtPzO5os2DTxmQLK0/zF34GbMvVhC8aKw8pr5/EQGj9pmtrqlV5xX8glnEIoG
         RLFcENRlHPgFwzdLFXpgr//TZjc5pgN+M9iFjTwYrcGH1gF9GSbMRaWQMhfyYAtoLCQS
         sKdlMXGs+XT/XosDasmzzO/RerIsuO96lKX/MhtEdhV2V/tBRSTrthHm7gVAIwIL6MV9
         nhLk3XF2yeQiRr0VYOFy1TaU2kTbWkmbrs8BXuWYkiHUnCTJQfmCOL1BPJz42mZVOsbA
         GOSx7tPnILDmqwASIIa2HJdaBYq+4SRaIDZjdiD/jNkTKi43tDu0oFJoSV0Nve2hNIe7
         yF7Q==
X-Forwarded-Encrypted: i=1; AL+hErEvCCFA5yFZNeamiUFGXzpgZb1qmvrt9f7ObZDuqPL7QYgoItD09/Y/F/UQVGaKq87u/NiktoF8Cbb3W5YmrDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHylgmFMV9YWvicydkzjZCYJpfnBUSVV5XxXILynL+wMjRGlA1M
	IBE22YWzcOUHPJ6PAHGe87Nvan3tweT3WBySoILpeLskTh26bxNZfeokNztJ0lCoOF9l6l7W6wx
	AkO9QzTFVRqbo/Cv2FF8et5nkifdXGxnyFTFcovstp3n20jM6zwcOCjXBdBI=
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1527:b0:568:d1f:5824 with SMTP id
 5614622812f47-57f93fa9863mr1258910b6e.62.1796792926686; Tue, 08 Dec 2026
 21:08:46 -0800 (PST)
Date: Tue, 08 Dec 2026 21:08:46 -0800
In-Reply-To: <6aa95fe1.a211d2ce.1a5198.02af.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b18e25e.c75655e7.1eba5d.0116.GAE@google.com>
Subject: Re: [syzbot] [arm?] BUG: workqueue lockup in batadv_tt_purge
From: syzbot <syzbot+61b202fdc410840f0198@syzkaller.appspotmail.com>
To: a@unstable.cc, antonio@mandelbit.com, b.a.t.m.a.n@lists.open-mesh.org, 
	bridge@lists.linux.dev, coreteam@netfilter.org, davem@davemloft.net, 
	dsahern@kernel.org, edumazet@google.com, edumazet@kernel.org, fw@strlen.de, 
	herbert@gondor.apana.org.au, horms@kernel.org, idosch@nvidia.com, 
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, lkp@intel.com, marek.lindner@mailbox.org, 
	netdev@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	oe-kbuild-all@lists.linux.dev, omermetekaya0@gmail.com, pabeni@redhat.com, 
	pablo@netfilter.org, phil@nwl.cc, razor@blackwall.org, 
	steffen.klassert@secunet.com, sven@narber.de, sven@narfation.org, 
	sw@simonwunderlich.de, syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux=
.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=3D178583d5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D17a56a55036ef4a=
c
dashboard link: https://syzkaller.appspot.com/bug?extid=3D61b202fdc410840f0=
198
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D1724687d58000=
0
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D1035441d580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-=
9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-=
9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Ima=
ge-9c9253b2.gz.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+61b202fdc410840f0198@syzkaller.appspotmail.com

bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
BUG: workqueue lockup - pool cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 stuck f=
or 47s!
Showing busy workqueues and worker pools:
workqueue events: flags=3D0x100
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D15 refcnt=3D16
    in-flight: 4819:nsim_fib_event_work for 61s ,4348:nsim_fib_event_work f=
or 64s ,10:nsim_fib_event_work for 62s ,880:nsim_fib_event_work for 61s ,11=
:reg_todo for 1s
    pending: 5*nsim_dev_hwstats_traffic_work, drm_fb_helper_damage_work, vm=
stat_shepherd, psi_avgs_work, rht_deferred_worker, pcpu_balance_workfn
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    in-flight: 27:switchdev_deferred_process_work for 64s
workqueue events_unbound: flags=3D0x2
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D16 refcnt=3D17
    in-flight: 3064:cfg80211_wiphy_work for 63s cfg80211_wiphy_work ,50:cfg=
80211_wiphy_work for 63s cfg80211_wiphy_work ,42:cfg80211_wiphy_work for 59=
s cfg80211_wiphy_work ,3490:nsim_dev_trap_report_work for 6s ,63:nsim_dev_t=
rap_report_work for 6s ,3189:cfg80211_wiphy_work for 62s cfg80211_wiphy_wor=
k ,478:call_usermodehelper_exec_work for 59s
    pending: nsim_dev_trap_report_work, toggle_allocation_gate, 2*nsim_dev_=
trap_report_work, flush_memcg_stats_dwork
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D5 refcnt=3D6
    in-flight: 533:cfg80211_wiphy_work for 63s cfg80211_wiphy_work ,624:cfg=
80211_wiphy_work for 57s cfg80211_wiphy_work ,437:linkwatch_event for 62s
workqueue events_power_efficient: flags=3D0x82
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D8 refcnt=3D9
    in-flight: 14:gc_worker for 3s
    pending: wg_ratelimiter_gc_entries, fb_flashcursor, 3*neigh_periodic_wo=
rk, do_cache_clean, neigh_periodic_work
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: reg_check_chans_work
workqueue events_dfl_long: flags=3D0x2
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D5 refcnt=3D6
    pending: 5*defense_work_handler
workqueue mm_percpu_wq: flags=3D0x108
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: vmstat_update
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: vmstat_update
workqueue writeback: flags=3D0x4a
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    in-flight: 4905:wb_workfn for 36s
workqueue kblockd: flags=3D0x118
  pwq 3: cpus=3D0 node=3D0 flags=3D0x0 nice=3D-20 active=3D1 refcnt=3D2
    pending: blk_mq_timeout_work
workqueue mld: flags=3D0x40108
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D157
    pending: mld_ifc_work
    inactive: 4*mld_ifc_work, mld_dad_work, 3*mld_ifc_work, 4*mld_dad_work,=
 mld_ifc_work, mld_dad_work, 3*mld_ifc_work, mld_dad_work, mld_ifc_work, ml=
d_dad_work, mld_ifc_work, mld_dad_work, mld_ifc_work, 2*mld_dad_work, 6*mld=
_ifc_work, mld_dad_work, 2*mld_ifc_work, mld_dad_work, mld_ifc_work, mld_da=
d_work, 2*mld_ifc_work, mld_dad_work, 4*mld_ifc_work, mld_dad_work, 5*mld_i=
fc_work, mld_dad_work, 16*mld_ifc_work, mld_dad_work, 2*mld_ifc_work, mld_d=
ad_work, mld_ifc_work, mld_dad_work, mld_ifc_work, mld_dad_work, 5*mld_ifc_=
work, mld_dad_work, 4*mld_ifc_work, mld_dad_work, mld_ifc_work, mld_dad_wor=
k, 6*mld_ifc_work, mld_dad_work, 12*mld_ifc_work, mld_dad_work, 2*mld_ifc_w=
ork, mld_dad_work, 5*mld_ifc_work, 2*mld_dad_work, 10*mld_ifc_work, mld_dad=
_work, 9*mld_ifc_work, mld_dad_work, 5*mld_ifc_work, mld_dad_work, 4*mld_if=
c_work, mld_dad_work, mld_ifc_work, mld_dad_work, 3*mld_ifc_work
workqueue ipv6_addrconf: flags=3D0x6000a
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D424
    in-flight: 666:addrconf_dad_work for 62s
    inactive: 420*addrconf_dad_work
workqueue bat_events: flags=3D0x6000a
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D45 MAYDAY
    in-flight: 2872(RESCUER):batadv_tt_purge for 17s
    inactive: batadv_tt_purge, batadv_mcast_mla_update, batadv_tt_purge, 3*=
batadv_mcast_mla_update, 4*batadv_purge_orig, 3*batadv_iv_send_outstanding_=
bat_ogm_packet, batadv_mcast_mla_update, 6*batadv_iv_send_outstanding_bat_o=
gm_packet, batadv_purge_orig, 6*batadv_iv_send_outstanding_bat_ogm_packet, =
batadv_dat_purge, batadv_bla_periodic_work, batadv_dat_purge, batadv_bla_pe=
riodic_work, batadv_dat_purge, batadv_bla_periodic_work, batadv_dat_purge, =
batadv_bla_periodic_work, batadv_dat_purge, batadv_bla_periodic_work, 2*bat=
adv_tt_purge
workqueue udp_tunnel_nic: flags=3D0x20002
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D6
    pending: udp_tunnel_nic_device_sync_work
    inactive: 2*udp_tunnel_nic_device_sync_work
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_decrypt_worker, wg_packet_encry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg2: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker
workqueue wg-kex-wg0: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg0: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker, wg_packet_=
tx_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker, wg_packet_=
tx_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg2: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    in-flight: 13:wg_packet_handshake_send_worker for 0s
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg0: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_decrypt_worker, wg_packet_encrypt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg2: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg1: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker, wg_packet_=
tx_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_tx_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_encrypt_worker
pool 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 hung=3D1s workers=3D9 idle: =
4826 4836 4835 4834
pool 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 hung=3D47s workers=3D4 manag=
er: 4829 idle: 881 25
pool 8: cpus=3D0-1 flags=3D0x6 nice=3D0 hung=3D0s workers=3D15 manager: 490=
7
Showing backtraces of busy workers in stalled worker pools:
pool 6: no worker in running state, cpu=3D1 is busy (nr_workers=3D4 nr_idle=
=3D2)
The pool might have trouble waking an idle worker.
Backtrace of last woken worker:
task:kworker/1:2     state:R  running task     stack:0     pid:881   tgid:8=
81   ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue:  0x0 (wg-crypt-wg0)
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 worker_thread+0x924/0xbd0 kernel/workqueue.c:3676
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
Sending NMI from CPU 0 to CPUs 1:
NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 2872 Comm: kworker/R-bat_e Not tainted syzkaller #0 PREE=
MPT=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 11/06/2026
Workqueue: bat_events batadv_tt_purge
pstate: 63400005 (nZCv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=3D--)
pc : find_stack lib/stackdepot.c:609 [inline]
pc : stack_depot_save_flags+0x1b0/0x8dc lib/stackdepot.c:676
lr : stack_depot_save_flags+0x44/0x8dc lib/stackdepot.c:667
sp : ffff80008f967170
x29: ffff80008f967190 x28: 000000007e85e860 x27: 0000000000000800
x26: ffff0000cd385880 x25: ffff0000e24c0680 x24: 0000000000000011
x23: 00000000ffffffff x22: 0000000000000820 x21: ffff0001a36dc600
x20: ffff80008f9671f0 x19: 0000000000000001 x18: ffff8001235c3000
x17: ffff0001ace733c7 x16: ffff0000cd385894 x15: 0000000000000001
x14: 00000000ffff8000 x13: 000000004fdaac5b x12: 000000007687194a
x11: 00000000e6cdba7d x10: 0000000000000102 x9 : 000000000005e860
x8 : ffff0001a30f4000 x7 : 0000000000000000 x6 : 000000000000003f
x5 : 0000000000000040 x4 : 0000000000000008 x3 : 0000000000000001
x2 : 0000000000000820 x1 : 000000000000001c x0 : 0000000000000000
Call trace:
 find_stack lib/stackdepot.c:609 [inline] (P)
 stack_depot_save_flags+0x1b0/0x8dc lib/stackdepot.c:676 (P)
 kasan_save_stack mm/kasan/common.c:58 [inline]
 kasan_save_track+0x54/0x84 mm/kasan/common.c:79
 kasan_save_alloc_info+0x40/0x50 mm/kasan/generic.c:585
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x70/0x88 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_noprof+0x268/0x5d4 mm/slub.c:5047
 __skb_ext_alloc+0x28/0xa4 net/core/skbuff.c:7315
 skb_ext_add+0x114/0x728 net/core/skbuff.c:7419
 nf_bridge_alloc include/net/netfilter/br_netfilter.h:12 [inline]
 br_nf_pre_routing_ipv6+0x128/0x5f8 net/bridge/br_netfilter_ipv6.c:171
 br_nf_pre_routing+0x6e0/0x1168 net/bridge/br_netfilter_hooks.c:514
 nf_hook_entry_hookfn include/linux/netfilter.h:165 [inline]
 nf_hook_bridge_pre net/bridge/br_input.c:298 [inline]
 br_handle_frame+0xec8/0x10f4 net/bridge/br_input.c:461
 __netif_receive_skb_core+0x85c/0x2ac0 net/core/dev.c:6332
 __netif_receive_skb_one_core+0x70/0x110 net/core/dev.c:6451
 __netif_receive_skb+0x34/0x128 net/core/dev.c:6566
 process_backlog+0x588/0x14e0 net/core/dev.c:6917
 __napi_poll+0xb4/0x328 net/core/dev.c:8003
 napi_poll net/core/dev.c:8066 [inline]
 net_rx_action+0x5b0/0xc14 net/core/dev.c:8223
 handle_softirqs+0x36c/0xce0 kernel/softirq.c:669
 __do_softirq+0x14/0x20 kernel/softirq.c:703
 ____do_softirq+0x10/0x1c arch/arm64/kernel/irq.c:78
 call_on_irq_stack+0x30/0x48 arch/arm64/kernel/entry.S:901
 do_softirq_own_stack+0x1c/0x28 arch/arm64/kernel/irq.c:83
 do_softirq+0x90/0xf8 kernel/softirq.c:569
 __local_bh_enable_ip+0x190/0x234 kernel/softirq.c:473
 __raw_spin_unlock_bh include/linux/spinlock_api_smp.h:237 [inline]
 _raw_spin_unlock_bh+0x3c/0x4c kernel/locking/spinlock.c:245
 spin_unlock_bh include/linux/spinlock.h:407 [inline]
 batadv_tt_global_purge net/batman-adv/translation-table.c:2930 [inline]
 batadv_tt_purge+0x3fc/0x7cc net/batman-adv/translation-table.c:4333
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 rescuer_thread+0x754/0x10bc kernel/workqueue.c:3805
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
net_ratelimit: 115532 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
net_ratelimit: 113049 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
