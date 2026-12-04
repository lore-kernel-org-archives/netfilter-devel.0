Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419395;
	b=1A7TeyNMpVKEp1ShjbuTVPD5p80VE0tY1HWF9JgO6NS+y4d5TSL61w1yH42+ur/BHsa+
	 coANG/44kSBCTKPT+DL9UYbmpJLpNOjjRs8HH8bQuUZOnSHoFvauFo5IYxYBrSbnX1i/j
	 dtHg4bUL1iSy+Z+VsNO9DLxuloWYpQw7FChqKwkJn8IEU0jiJc9BsYxeGmL7xhk9CNU5T
	 LLfQZCCrZ10c+Uro5Zq6iDztwgeVfdPZClmmlbnqZDFt5O8UAo8KhJUopgQOq5CBPw7BH
	 ETeSMgg26CJCmemxWnY7hXcb86Foayt8EjZv6Aaf0R+IALbte7q5gz17shNR/vxuiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/xDSB4a6OVN7MA1jUOAUsREdRok+Z/Dikmcd3dUg+f8=;
	b=DLtGQpsJ6B+5tEGLpWVJWfDhM639GOEQnqvtv/zMDoBl+0pkdjlJKii5fC52yf2+v6bk
	 YE571xFcuNYvqPhmxZLQpKFjrNLz98Ea30bvRtrUXCuq4SYsFkQZVLj3gLpHM4YVQ9MjF
	 Bz0pPnbjlfC4mL3MqDNLYGsugEeH2QwzGyT5V7/PcsYn5/EsUWoo1W8jdMIFn3L95X+hQ
	 Ag7g4LhM7n+zeCFLP0do2WBEeJXS46NqXapfV23Qa5Cw/o7m10lb3/TqC8B3c9l6UGA5X
	 5Kaeh3NvXrs8TegTGgC167cBiOy8AL5Q9/lDJ9A7u55JslLExPL+n9XqhduJGz4wBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfnfcA3J;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06456606A681
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 21:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06456606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfnfcA3J
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so9879495e9.3
        for <netfilter-devel@vger.kernel.org>; Fri, 04 Dec 2026 13:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419393; x=1797024193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xDSB4a6OVN7MA1jUOAUsREdRok+Z/Dikmcd3dUg+f8=;
        b=JfnfcA3JUyAFiyiycte9aIQQTWv0fqqudB6kE6ax5os3leBS/ak5frH3+k+qul4Tv2
         ARV0yLH74/5/S0jNQvwS8KL/hIBuXW76quSVVGmUXFkDC1bIXXppynHPqgJmHTJqbAQW
         98EXCTlJrC3YqAOTwNeqtoquotsNfE/RPhUmNWj32LrmC4p6LM16jg8KJJhDZJjVlvSm
         8SscH5ciPOGqv7/9Uc9CFpFgWQh0zpVDp2HnCM5KGNu93ZdbNk7CD9ICe7UjGStUxjaH
         eHlTIvSZSB25vUXV0YE/o0pS2DUtLm3UEj2Fv5ZYSyPyeBRarQV6/m5/nc/hVKHN5tjw
         Cx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419393; x=1797024193;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xDSB4a6OVN7MA1jUOAUsREdRok+Z/Dikmcd3dUg+f8=;
        b=pnLK0TKfkj6O3xIxVwZ59VeLjpKJGCxB9x4AzeRmW+ML1rHQl8XaBeDkIC/OJ52O0q
         7OkZDystKjNEqMmtZnFciVMDaQrvAmIIsX25/pzsl74MX7tMFtxUj58uNtNkaXv9pLgN
         o9pgzIMqAimO6uWZlE2yXjIkContFaaocqe6VQzGd601Ws/BhRqAwYDoqsWLyz4kQ7GA
         9Sv5SGgsGTAjozUI2VModaAnDrtJRD4giRo5kIGMk88GqDY3SYwZ/EC7r03YzVpo40FV
         tfvJpImsor80R4SiYTJ3upIEzrncPR0y84NIxZU5gpOQYfWF2mzogrCJqSdTgRnZRJX3
         39RA==
X-Forwarded-Encrypted: i=1; AL+hErGWsjUF9/veyiI5Gyt7KzirS+yMJ070hPq/u8SoUYiDT+xrs4w2T/Pr3DI81AcxvCLrkH2rcZibX4p55uBi0SU=@vger.kernel.org
X-Gm-Message-State: APuU4Z86AUlDQh3sPkSmnrkAUoh3YAxg4RX9IsbEvK0dDG/UpRHVVO9t
	0u8+Tp8Hk3DJHuX/zr8j7Qm6fKvg78hNGGxV7JSdXaEJD7ZpqcMlG+lh
X-Gm-Gg: AZFdTZe/Ok0Lb6YPvlUVSMG65LkZRl1Zg0pxt2HYaeEJs7Iji8QFz50HHehfGDLqqlp
	4JC8DV1JFyp4c0CGk3MkN4G7Bcd+npYtnp4QUZ0sBcnxZeYesOcCl2zY+y8p9NH3CZo2du82ccc
	AlUPSB0biPi8mK2wGRUg38HBPkrAkubvWeMDVsMNS2DHM0tp90cEHpWrXaEVs75r8JbB9oIesUL
	ogRTyPU/BR6MG2FPccOy7fmIrGdB56Ruax1b9ADj/r3oRBapH20hTE2zvifYLS+h1/2g9PMM9Ot
	BU0CJLfqba+V4BO3HGY+OJgNKSu80RCRiuHLsqULuj+C/NLDDxsid/zZqT6rPHE2vwB6CVgkZs8
	upfMXtJZpiS3Z7OeSySvLC35YtzhaXpxdc3Dp0KAif11wJAqSNJyzDwNAjEcvj0UJ6zoQN4P6Tl
	YhtDgIqm+urs2HkUKRSmzJDsX5YnY+rLowQUx6flTI4kpBc5bC6AVY9ZVhWTKKBgDrYXl/6z4jo
	VYsXWs39MYu8tuQzAbma78LshB+aoLiUSvIrPJmmh2hv3xDK3Jv3E0ccwNrSjcIYAkOhFsvy9Bl
	wWjjZHzevtScaYXMSCwbno9xv0c2AgtiR+acQc7umATyftH5LVYaT6rLpCLyJmUG
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr58103275e9.20.1796419393201;
        Fri, 04 Dec 2026 13:23:13 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1690444sm7457795e9.0.2026.12.04.13.23.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:23:12 -0800 (PST)
Date: Fri, 4 Dec 2026 21:23:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Horman <horms@kernel.org>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, "David
 S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, John
 Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Matthieu Baerts <matttbe@kernel.org>, Mat
 Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, David
 Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, Stanislav
 Fomichev <sdf@fomichev.me>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, mptcp@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org, Xuanqiang Luo
 <luoxuanqiang@kylinos.cn>
Subject: Re: [PATCH net-next v1 0/6] net: avoid stack canaries in TCP/IPv4
 fast paths
Message-ID: <20261204212310.6be06d4e@pumpkin>
In-Reply-To: <20261204170246.GA192805@horms.kernel.org>
References: <20261124130631.1886963-1-xuanqiang.luo@linux.dev>
	<20261126102058.1fecf50f@pumpkin>
	<bffee809-2992-40eb-97c7-72d919de0aed@linux.dev>
	<20261127104100.3c915088@pumpkin>
	<20261204170246.GA192805@horms.kernel.org>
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

On Fri, 4 Dec 2026 17:02:46 +0000
Simon Horman <horms@kernel.org> wrote:

> On Fri, Nov 27, 2026 at 10:41:00AM +0000, David Laight wrote:
> > On Fri, 27 Nov 2026 15:33:15 +0900
> > Xuanqiang Luo <xuanqiang.luo@linux.dev> wrote:
> >   
> > > On 2026/11/26 at 19:20 David Laight wrote:  
> > > > On Tue, 24 Nov 2026 22:06:25 +0900
> > > > Xuanqiang Luo <xuanqiang.luo@linux.dev> wrote:
> > > >     
> > > >> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> > > >>
> > > >> With CONFIG_STACKPROTECTOR_STRONG=y, a function that has a local array or
> > > >> passes the address of one of its locals to another function needs a stack
> > > >> canary. The canary is set up and checked on every call, also when the
> > > >> local is only used on a path that almost never runs.
> > > >>
> > > >> This series removes the canary from functions of the TCP/IPv4 fast paths,
> > > >> by returning results by value, by using storage that is not on the stack,
> > > >> or by not calling a function that has nothing to do.
> > > >>
> > > >> Patch 1 returns the two mptcp_space() values in a structure, so that
> > > >> __tcp_select_window() no longer needs a canary.    
> > > > 
> > > > While all (I think) architectures can return a big integer in two
> > > > registers (dx:ax on x86), not all ABI do the same for small structures.
> > > > For those architectures returning a struct by value is implemented by
> > > > passing the address of a hidden on stack structure.
> > > > So code generation may be worse than passing the values by reference.
> > > > I can't remember the list of architectures, mostly old ones - but not
> > > > 32bit x86 because the compiler option was set when regparm=3 was added
> > > > for 2.6.
> > > > (Note that this is different from passing small structures by value.)
> > > > 
> > > > David    
> > > 
> > > Hi David,
> > > 
> > > Good point! thanks for bringing that up.
> > > 
> > > The small-struct-by-value pattern in patches 1 and 4 follows the same
> > > approach Eric used in commit 7a4cd71fa451 ("net: add
> > > vlan_get_protocol_offset_inline() helper"), which returns a 2-field
> > > struct vlan_type_depth to avoid stack canaries in callers.
> > > 
> > > I did note the 8-byte struct ABI distinction you mentioned:
> > > - On the main 64-bit targets (x86_64, arm64, riscv64, ppc64le, loongarch64)
> > >    as well as 32-bit x86 (with -mregparm=3 / reg-struct-return), both
> > >    8-byte structs (struct mptcp_space_info and struct skb_coalesce_res) are
> > >    returned in registers and the stack canaries are dropped cleanly.
> > > - On ABIs that return structs (> 4 bytes on 32-bit ARM EABI, or any struct
> > >    on s390x) via a hidden stack buffer, it indeed falls back to a hidden
> > >    pointer. Even there, the callers previously passed *two* pointers to
> > >    locals (&space/&full_space in patch 1, &fragstolen/&delta_truesize in
> > >    patch 4), so passing one hidden 8-byte return slot should not be worse
> > >    than before, while keeping the code cleaner and type-safe.  
> > 
> > There might be a subtle difference in the function itself.
> > I think the result structure gets allocated on stack and then a memcpy()
> > used to copy that to the caller's buffer during the function return.
> > That may, or may not, be faster.
> >   
> > > 
> > > That said, if maintainers prefer packing the two fields into a u64 so that
> > > even 32-bit ARM / s390x return them in registers, I'd be happy to change
> > > patches 1 and 4 to do that in v2.  
> > 
> > That is horrid ... and you'd need to use a u128 on 64bit.
> > It really is a shame that C doesn't have a syntax for returning 2 integers
> > even though pretty much all ABI have always supported it.  
> 
> I think this patch-set takes the right approach.

Quite likely - but it ought to have been mentioned.

David

> 
> For the series:
> 
> Reviewed-by: Simon Horman <horms@kernel.org>
> 

