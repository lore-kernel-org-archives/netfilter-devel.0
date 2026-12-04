Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358823;
	b=zgd59hiWN1gdMS90QTYJMKuoHtc9iju4JJp7zcpPXuOOuMqFQFm5ug1B/pRuGHmaYduO
	 i5Bwu1SKuM2AeWXRlcLdSDX/UznovBYH24tEwvyJdeliP+ZM5DgY+8GchjC2a+BwRngpS
	 issFxgpuYqCZkz3X1mkfKWNbLQEjv+dKpWpS+RB30HNe8AHR08zS8sTEMmml3YNa1q+z5
	 P/lizfw9rAp7Wt846/xFbskeSNZ/Pb/AJkKmWraqDYKyytPiwuYfsYRetd91jxg4XHbMy
	 1h8ShrNj5xwiIS6EknOf4a3/lZ0g5eRcgWVjtgwDXkMC+bvnGNj5+sYYj26kVzVR6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358823;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=DKm/lVZ8pmombeqppCByA/k81I+aCwCY5yeOFau0rFU=;
	b=M8n0qdx+mCeRYL878yqTOSpbwxZjwzOjL3WocsmLL+UxQA4uZTxA2STqHxIVWDjVDRtW
	 pJesI2VPflX6mFGfHNH+MnU0WWCGP8WS8Eg6PLhbnmnZhM6fC7k3asMDSZd02fk6eJiVO
	 JIc9NYuZgRMdcQKPqmCd00w6iODyQR1RmuP5NCIjCdK8zz77j1e9vQ1niLT0ZYsohPWS9
	 maFYugHaUvmoQt0P63xQepAuhZLjoTjQrSrPmTsULtAEnby6k7Fn6W9xMTP4Gyf+v4Nan
	 yUBPH7/My/MxlUp+vxxggWFHVgqlEzNhnHqgNIDGPW2pFbwp26slUhlG2v0HWBVBXMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CCD606A6A7
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CCD606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-847e2926d94so764131a34.0
        for <netfilter-devel@vger.kernel.org>; Thu, 03 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358822; x=1796963622;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DKm/lVZ8pmombeqppCByA/k81I+aCwCY5yeOFau0rFU=;
        b=umbdwmfjKn7LQh1BwBk/hO+7OdGTPHfoIRB/1bDdnMdfOuMVb+f9q4FHoYV2YsBGXI
         U0s5eC59a5J4e1k+Hvoh/o2iHIJ+WBdB7ERkRIG+EQ/3Bb4r6EZTb7xGQ2A6hYemXNkn
         0oF1jZyiuIEJ0b7U0BnI+SNwEu0rbku/FDsPCtk6qlkKaj8/vdjkjtI/vPFdldhYQVt1
         HP//z72QD8i4gZ491fyK6JBGyxwU7bmlJ1I5/ATVSJtXh14VnQ/C6i+LuNAhckzZGgY0
         yL9XxNAUACXGycbb5h/FFOlRLDAsHeihnyhR3busKAWixcUaa5wGvPTogkNeudd3yj+P
         RxmA==
X-Forwarded-Encrypted: i=1; AL+hErFvT+5rz2XBn+tgOx21xGs9BfcN6EV1A7Jg/kJdyOJ2KLT/VfpnAjqu0/FjIiYOzKXmJKfi2Y6eBjTwWJMdRCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P3ACJb/ieOaK+A4IQE/99nZT2a9TC7FpOQ8T88C/5hVwv1y11
	0oYgAW9AbGB80L+Nvx50dfd4C32+F0sEFyfJqZvaLY0g+wIU20HFDeFQgfBRgNPta0Bq1Jpu0Ra
	opstuV1puUJtvCYXjoV8o4Jc9YHozZpnG5yBjshc8IZdawil7eLSjJu8L3q8=
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:c2cc:10b0:71a:f794:49c2 with SMTP id
 006d021491bc7-71bf20764eemr543945eaf.55.1796358821977; Thu, 03 Dec 2026
 20:33:41 -0800 (PST)
Date: Thu, 03 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1242a5.22b41460.29d412.0205.GAE@google.com>
Subject: [syzbot] Monthly netfilter report (Dec 2026)
From: syzbot <syzbot+list1b69d18386a0eb9cf6e5@syzkaller.appspotmail.com>
To: fw@strlen.de, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pablo@netfilter.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello netfilter maintainers/developers,

This is a 31-day syzbot report for the netfilter subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/netfilter

During the period, 0 new issues were detected and 0 were fixed.
In total, 11 issues are still open and 202 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 162     Yes   INFO: rcu detected stall in rescuer_thread (2)
                  https://syzkaller.appspot.com/bug?extid=d5f7a5097c24c7c2dbbb
<2> 9       Yes   INFO: task hung in nf_tables_valid_genid (3)
                  https://syzkaller.appspot.com/bug?extid=83439cb981624bd8d068
<3> 207     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
<4> 160     Yes   INFO: rcu detected stall in NF_HOOK (2)
                  https://syzkaller.appspot.com/bug?extid=34c2df040c6cfa15fdfe
<5> 152     Yes   INFO: task hung in nfnetlink_rcv_msg (5)
                  https://syzkaller.appspot.com/bug?extid=c4b20b80ee6a7a2f5012
<6> 112     No    WARNING in nf_conntrack_cleanup_net_list (2)
                  https://syzkaller.appspot.com/bug?extid=122256c3e2bf6ec9f928

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
