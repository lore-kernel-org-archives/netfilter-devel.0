Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283223;
	b=KtfIHAfEzZ8j6HbsbpORx8TtdWAYmYTo0OeTI9pfRfkEcjNoGaEdEdhe7KLuaRxUTDkf
	 oppAzqh2ArqUVPWbP1aMnhduQlsK1O2O+mJbPEh1138/9RAVM7LYML6PURK3ho9xSMW/Y
	 IJmGgGbzyWCwf5PtyVnjAvb4JDZrG0azcy7IJMVu4btsQQ/Wyu5NJiu0CMigBZWIltWOj
	 z8NmZAQI8nrGKxkrOW6A75GKvy3RnJ3XVorwh+77JzJQuFajhvrcjVOxyxVh0GpwiagHZ
	 26DxS8lvVVW8oJhMv8Hc1Yg75DABbUY5qUVXDTE+H5KiXQwzmhakKEjDb7qu1xkW1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
	b=Ph+j9U1lv4r8lJSgCzDA4gFQJiIDe1T9RQrCuPwFecr6V9/Xqg2Z1iwn3Sri78eERri+
	 V5XcgO7IkW+iH0ax0VbJPuqmS3Bygj+DuitcS/7PCty/Jt1XfBZMAjFGqMSGjfkYh3ah8
	 aFeL/YPGbtA56f1GIMIYSVg6112n8rP7Vm/C1iuWZYw9I9qAmFupSIUnujp9ymZmLBK4P
	 kEO2kFj8x/t191Suc7ldmdVgjuIs+kRL7PGxrA4tzxqEUCx3tu8wYiVPhjceuGZld0bza
	 LLSjiKEijNbIqQ+108GJZFDt9R8vD97DlRjwgN4F0bIs6+GID2sJEFSjA6oLP8WXN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4514F606A322
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 21:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4514F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so868675e9.1
        for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283222; x=1797888022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=egX6U13n0oCXxl2jgV1XGzUrKCHRs3w2Ra+f/QsIck1uSZIwdLnloYsIUAwii3+Vn4
         LwESUuUT2jwTiEsBLHFP0TsN/t9nMc83Mb96ELPxTMJkWrUztfFs+1aMKlQ2Cj3K0oev
         GfMTw42Z4TA1BhSAHVJanlyVjt9mjoBSQRZ7SoJMAoOgwx8w9Ah+qCdM0bOx7VLqEG6x
         OCXnVZwyPTB22vkTIEEWM9FPvLwTS/iOfTLsh0k8Sb5T4KHaFAILpzxzT35nl2t+zpGL
         1oHEQrwU7qS5U1yxeMWaniXYZQj8wnBGzAS2dmI7xRFH20X2R4WzuY5wuNYLf4fQQjI0
         tYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283222; x=1797888022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=wDmSDQSomYy2qz8MCbKlMBZ7WQ3GFwOgv4m/D5nPYaOLvDxE1R2KYEy3TVyPdLExX8
         JYbr2+oA0KhlMZnPMQmGbW6CXxnGFXVdTc327Q2ihAeEyE1sIfwBg97NF/RMyXuCfbcb
         SsuA/3ewn0iDWplKSHS/+LCzer3bYl2hNHiqxSthVVp2HgEaBn1y8ncjeLq+5mPZshMv
         ZlgHXLik1Bz+FfVa4qsQDrftAbpaFKfMvbnScj5Nkav4R4r0CwG5sJ1//XGjA7JroiBu
         /+tCph/o+1VYtufo9iRocuRY25fpZRsbsMeHcu5y69OalMU7BF3fp1DYjVT7bMaO5R35
         PomQ==
X-Forwarded-Encrypted: i=1; AL+hErEqwTzo8mnSXicHMks5pRZj3VlfXa+CXKfRlQT0EJLhK6tvowMoP/lvJ3+Jdrxi5KPiGAOMxfq9NKt7eBx6smU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y7ZQzP3fH0F0PWIIVKT+JX/M81QRTrtLAb+QRcN0dQvM7zeXA
	IzYyQ5d1mkBXHcfTrJJ3N/siVxikjVTdlYGmL92PG6CJ40o+aOA4njYQ
X-Gm-Gg: AZFdTZfKuChtlHL1fcGwQGPkWGvTbl3AxdzQ2d2nnMRHk06QvV/jPA+M1OdXgVoEmCg
	7MUUxzET8p8b58nvV4/mATv5ABSdlPB5+GyQ2mHGA+/DbnNZXnkx0geQVETCsOhWupuzbHc+krD
	ZZCEsttqcNjhizY8h6pQFX3Ct0fXjiC385/+IGbdWyurWs+bZQXeiuxiOARb7WsC0hzz53UqQAB
	2YRLlMnzpX4jk/9V59ObGpbPkj1RBfXiDQ56ErnkJAWc8FJVffDISuznEREEvFpiBGiE2usHSDQ
	K0lyvgaYaeclZA6gN9m+XVjBrkMmR/vOrEZflciIDs6J/d/vza9XO9wFuUOHuFfrivQL5Tnybrh
	aIT+4RcX3r7rxQKBllcsgRINAzUQp/poWzoMA+n+gI8THhhwRbXKrYLe+IqFzbGfc1hc1bCN6Q/
	e3og7tLlxCSnNAJaekxmdDMYZ36DwUO2m04sx1VnuMWBttCZo17AjmG468g2qXNi2/N0luSA5Nc
	kD/JYY15L1B94tcXqMsclEIA4AHqFs0B13N4IVEke5itw3TGW+lmBt2nmfNBKEr+5a2kkQzgIve
	b4OgeS7S1VzxH9Qlk0Lbgod3hbhNmyDQ6P0dMUO9t+l6B4RqJMIYJMmXdbvhMru+Dg==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr125804635e9.20.1797283221198;
        Mon, 14 Dec 2026 13:20:21 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm24967075e9.6.2026.12.14.13.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:20 -0800 (PST)
Date: Mon, 14 Dec 2026 21:20:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261214212019.596f77d8@pumpkin>
In-Reply-To: <20261214165931.3288986-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
	<20261209112535.1abd1229@pumpkin>
	<20261214165931.3288986-1-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 08:58:50 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:33 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >  
> > > Let the opener set the size of the first buffer and have sysfs ask for
> > > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > > seq_preallocate(), the buffer is still allocated by the first read or
> > > seek, so sysfs files that are opened only for writing, or never read,
> > > don't pay for it.
> > >
> > > [...]  
> >
> > If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> > code can go away for readers.
> > That would let a whole lot of 'slightly dubious' duplicated code
> > be deleted.  
> 
> seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
> ->open for every open, including O_WRONLY ones, so an "echo foo >" to  
> most sysfs attributes goes through sysfs_kf_seq_open().  If it
> allocated, each of those opens would also allocate a PAGE_SIZE read
> buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
> Today those opens allocate no read buffer.  Checking FMODE_READ would
> avoid that, but for readers it only moves the same single allocation
> from the first read to open, which is what seq_preallocate() does.
> 
> seq_preallocate() is in next, from Christian's procfs work.  Moving
> kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
> ->prealloc was added so md's userspace metadata handler can write its  
> sysfs files without allocating.  Reads share that buffer only for
> consistency, so the write side stays either way.

Wasn't the write-side buffer size and allocate added earlier.
I thought the pre-alloc was done for reads and always (currently) uses
the default buffer size (probably explicitly).

In any case being able to request the buffer be allocated would solve
the problem the prealloc code fixed without requiring a separate interface.
(But I haven't tried to code it.) 

Maybe I need to re-read the code - especially if there are changes in 'next'.
I had some ideas to make it all a bit more 'driver friendly'.
It particular auto-removing trailing list separators and adding a final '\n'.
But annoyingly I found one place that puts binary data through path that
usually uses sysfs_emit().

David 

> 
> > Once the buffer is allocated (by open for pre-alloc, or the first read
> > otherwise) it isn't freed until close - so it doesn't really make much
> > difference to the amount of kernel memory a user process can keep allocated.  
> 
> Right, the series doesn't try to change that bound.  What it changes
> is the cost of each open and read: 64K allocated, and zeroed with
> init_on_alloc, for files like /proc/<pid>/stat that return a few
> hundred bytes. 
> 
> Thanks,
> Usama

