Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952406;
	b=RRrrl1d8DwhHGCPwzR52I46Wd/TRKVF0ZSO4pLl/zq8AnD7gt2Un5o5+eLugJcibwyuG
	 VkWspmkLMOH/F41tK7WJO1bjr10MSH+w3saLK01CEIC/XfUM6e8J0FF9se77vYZ5t+Mfw
	 dN+wpwr+fQHsjlJCOQ6896bTgZ9qpq4Z4rZrNoq28Jhzmpevgfj1GeAUFBAxhtK/pThLM
	 pD+j3+zlkE2oVmqrJJtVFyUIgU/xAiwObKvnSk6sRxAGv1CnOieOT5pCNWiuSrtCsdRXu
	 /XmbZPcodL+x2VnWf5OSLFW19RMjlA/Z1ZxjPkP4QFghn2hEQYBYRvdNZSwf4o0HE0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
	b=FQgMlD6rlYGyq/WDmWYW9tW4aMK29wB2mtvRMNwMjTqymmfD9zRTF4OqalHJ9aLBjkNC
	 ctaIfY7XGn0UzRPrNn7Ok6o5QhZD11XHx1DFJaNJ2YqP3AFwTDFbXF4bqNnlzORRIq6nG
	 fdcF8BouNVJT6kzXZt2TrDSRqZEQQYeNJ6553pJ9u6JBBbKBxSbRh5rcx/BFpsoU89urX
	 72ZrlbWFi4buyblpcpaGWMAViH6Ctf457dfeteME3c4NqcadiV6MB5KDdJrsvkmQTuEm9
	 a2xh6MKqt4tjH7dwAsMCV6S5QAItTWm0XmKq7Wtl78JziJWDGmwIjV/ccR1bvmQ+xxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaMUB1jG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D9A606A333
	for <netfilter-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D9A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaMUB1jG
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so516769e0c.3
        for <netfilter-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:13:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797952405; cv=none;
        d=google.com; s=arc-20260327;
        b=fkftG2V/b4jglpegZXcut0pnEdKmherkI+ohtPX56NXbYmewE+428mFQFm9eZ44wv4
         MyRi8js57Sz+hI69xe0K2L2JcN60q1CS4ECVdaDhlR92peX6c/58L5taX3ij03BIrHEN
         4U5SawGgPgZrYg7EWixIUX5nqoAV5qKT7n3hj+nIH2VtVjB+/NgQTviWSkcr0m/Ca8WD
         TwIhHBCdXl9TjvJaM7CBy5aElWj8whxDKoZH/nK4eRhaMS0CqwfKladB0jDG0mbqZ9sE
         EFxhhXxk65YYGMmciADk9cAsOuMe9J5Pd36ABHagMwnpc5XipEm7qLRhDIfPUAR3e3rs
         2ciA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
        fh=y268i5Zh7Icn9+1IM+lOnifZHcGs50rjHFFvJ4uLzAs=;
        b=bSXXdGwx9Hhx6DbFs4t+qzIscYB7KCOX7olC3+ApyaiG/HiJDsHQnWIT9Um8PolUtg
         PfQD1fe7AolwmFPG/XV11FJTmXAum2gNNOSzx8KaPQ3aaV5F41SekM2fjKNGIZL19kuy
         WDvAp8SkwwonnfrdLKOO01lejU0INdGDTWA3t3FVt99XipOSwh5dk4OHKv7YYc0H8uJE
         T2r5KNnVFc9dn/jIgyJk/8Sdwf8Hc4h5oSvZFh4uu61ea56byQ2W7feDqXlqcIwDOOAN
         +ZpNraJt/V9oU1v9FMJ++2BOlUf7N0dbZqQUvNA6V1IO39TXJf8Jm4G7uUHVOFDQYzLq
         TKIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952405; x=1798557205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
        b=VaMUB1jGABeKP6E1GvNLntnB4m6WHFnOGs7hmbAjrj+f7OTRbwCX8a33E43wYGejai
         3Hz7yusvLekZhl42ovsoyZLqxKjRFSqrU1L/fNkwW/w+z1GoRx4/QVPdcXo6oznIgeI+
         L3cAaqyS5oTqDl7BQGR1AaO7RHyA4cns8fCyMvdzd53umpIUV0aiHRrvm1o2IKt7Jlsh
         wUiQ8/d2GXQmG2QI0+g8gowgIpF2b/CcmGt0XB0SALrkMqD9G3S/D+0qN2WVddWoVSTE
         jYVaTLxhCej0DyjardVY9ttKAI5LbatPMbQTKqV2uaRWA1NJ4XqCE94t7IPyS8PO9UEa
         zB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952405; x=1798557205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
        b=rSHj5IpplMdB3uzqEA92KplrnWO2fq42D7XdSGFqVMDsVCGzAjyGLk0e2Lc04SF3dt
         rrtYNTL8+ZzByIt/eLIvcm67AyhbdpVKTJxaHE31nmJJw5KGtkJqiAFZeHUIYl4yapCc
         R/XJ4AUFNuAXHplbNy7LT91Edmiht6GU5bl6rI4qjGyxwJLULxTG+j6bC5K3B9tdKHGL
         AGvEtwcbLo2dpLtV1ip0Xalo0W113DaeITrhL5yAEahm/WXlHg6y7Y9Ul7gJXqa01jlq
         zfasJ9uYzFkVt81xB4kxO8dbxXOCGhScd6mqPPhUXgShnue7X2oO7XvfRtl4Og925NHw
         NaNQ==
X-Gm-Message-State: AB4q+uGESJ2tapBQzT1W1by4oN7J/HkuhBo9vKXmcDJOzRIWgSlXFTwf
	anu2Tjydr9TohE74c7727K6XLA3P2Z+klkYUOrS/PTmK7j+vERNoxe2Q9xtZeiuoAaFn8Cqmgpr
	e2LO8lbdHsp6ZE/UzyMF4lbqfg7XTsGs=
X-Gm-Gg: AZFdTZdXrmC7hhqQ+aRPCJdxBmxS4gFJjbG8eBg5FXrKfT7fXxRmX4VN6l3E98JyBnt
	9+tcUMmzIqbMmUSOIC+jli/f0KevI3e5tQrAodzwdnmizMqdVNNPuJtGuT5UvhKeNgxnbCy9Jvg
	DSHw0qVEIZuCbPSQF2WfLnA9rnvtUz76U96bM6iEBAe3EwvIK3ObsWyugtsgNg7prsLrLr6QG59
	5BHoeebMfyF7X7z3Wpe95y1wk0GEFMWvfiVgn4ZBcy/r+w7VzdjkTmTZCOMqUXumSitZyi5GwXg
	2KtXP2FU/fABY0Zgp3HEoG91ThmwDkSY2ZqfEtsf+6sPQGP6RbYv4QU6mt6K4pqkRJl6MCpAwEC
	7OqsNwBQxgzGT8qRYqt6c1pdu3/esR1uzD3kKtDSM3ipEoKZonyepQ+lbSfIQ4HFrXvgZMmOfxf
	e5sG/gjoS6/GP8LtPEMCmxZ9vq0p5azulRxmhYV54h5+lQog==
X-Received: by 2002:a05:6122:4b14:b0:5f0:4bd9:7f20 with SMTP id
 71dfb90a1353d-5f1f4a42d2dmr825493e0c.0.1797952404949; Tue, 22 Dec 2026
 07:13:24 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022105943.4003353-1-vimal.agrawal@sophos.com>
 <CALkUMdSvyg9eOUfsZPy-uvtwdednnavtX3k8BU4mbxYzkr5NhA@mail.gmail.com> <axFXbG7KVUxbTHP8@strlen.de>
In-Reply-To: <axFXbG7KVUxbTHP8@strlen.de>
From: Vimal Agrawal <avimalin@gmail.com>
Date: Tue, 22 Dec 2026 20:43:12 +0530
X-Gm-Features: Aa3M54r9fze8x0VEroYyUm-HBf9woi97D94-knc0tNAlb5Ch_tYc5UbpiKYccrM
Message-ID: <CALkUMdSAUBxsSyueDmLo+P58aJhWG2Xo3kpmLSW57zDuo5WjMA@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_nat: do not link a conntrack twice into nat_bysource
To: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org, pablo@netfilter.org, phil@nwl.cc, 
	coreteam@netfilter.org, netdev@vger.kernel.org, 
	Anirudh Gupta <anirudh.gupta@sophos.com>, Vimal Agrawal <vimal.agrawal@sophos.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Florian,

Just checking on this one. I don't see it in nf.git yet. Is it still
queued for the next pull request?

Happy to respin if you'd like any changes to the patch or the commit messag=
e.

Thanks,
Vimal

On Thu, Dec 3, 2026 at 5:20=E2=80=AFPM Florian Westphal <fw@strlen.de> wrot=
e:
>
> Vimal Agrawal <avimalin@gmail.com> wrote:
> > Can you please review this patch?
>
> Sorry for the late reply.  I've applied this to my local tree
> and will pass it upstream along with more unconfirmed race fixes.
