Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874341;
	b=iArBjZnRVxZcR7DYX3WiNVUBAXeyuytXR16rB1C7YdjwyEmOF9MP4HYsGhrmrN1Mb/yQ
	 h1b9aMrwLNH3RqXmKeQtikNqTvflsBAAeAgd+w8j+yXecsTdQtTSIljr8GEDAVREU3ZEB
	 UUEUl9y8+GnEGhjThGeEM9DwsxMSIK0MwIHXaULvUMgcONoaYXqxw0K0FQFFPqPhXZ2bb
	 +96cxxdjgbNMkc2tDs7vALcnTBDLs4ZHOfa+E8wxUfmxllPOYhaDtk+R2nqVC5jm2WXEP
	 Xd40W31jiPsW8eVgJnFFfby94P8Tr/uRQuXUBvr/q+3Gb+gtUe800PAjFIIxUmdYL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L6gSTjLjjTLYWMXsc8ftC4nMj5qnweCRoHkLuaWj7os=;
	b=RVId7qz0Spbce3KEVGGZOWTtWp7oUWNN1c9SL8RFKhPG6LcsrdVI5VWDy5ln+5lktJhx
	 hvhiewEbRXJ3hsFkSM0fgdsGsPFQchTa+QTQJMWZF/HtKx6FvA5YaxvxRriJ4C3JajiZc
	 1ndt5OTsSQbQWNlD6h6v+jS06TFQI5+3G8IcODzzHj5vqdr0C7PBXAD+fSl/4FZvsgn6R
	 1WEuHjv4IfL2h/PzBM0PGFoiy6Gp/p91Q+d0zndza2qJloJrYNRh9Ds5bHwnQoNjqHB28
	 hVu4FBEM7QDqIEHwzpCcS0hTZfhcLeo2PSVADyt6INvjzVJMlPRnoMbQJjh8QA9o4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmOeLORD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16345606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 03:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16345606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmOeLORD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so2623426eec.1
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 19:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874340; x=1797479140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6gSTjLjjTLYWMXsc8ftC4nMj5qnweCRoHkLuaWj7os=;
        b=pmOeLORDM6Z5omjQK5Kh/xOAQio/FyUoH7yZoWJmV7cPSONuXFkK99qKhY2jVE8TiI
         JRSpgxG0lMMG9ycSryNu6HU0IC2RlZ6RliunNJLhR6n4AosjhYYOWTGgQ6aM/ZOZrwt5
         ynrrhRtHkaQvF3LWjigjKvhgE7XbfPf70hi4gu4IpKT3DMZpJSE5KOokPi9G/qfliXN4
         d6YZxfmgAu8B5yH6CPrlNjNM76QZRd789b+v9Pz+/lCMoruxMPbCaTCByKquEvChVJFb
         3uZIZdmJrBbAUSdeeK1eLp5S60DdFeSGM3XOLIWrUY6qJGfVdFDAZs55u5+AoG49y+Dz
         JBzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874340; x=1797479140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6gSTjLjjTLYWMXsc8ftC4nMj5qnweCRoHkLuaWj7os=;
        b=FUrFXEKY+cCkl8BiprAHktE5LMyiSMDeDkQXoAcaYl+wSRuxDcHxOwBDzqZ7cyi0+C
         94jZQxHdSRfol4j27rsFTefJDarYzCYakIhGvvS+fchcoyRAs1Bm6vPOGXsENCbwjLnM
         YNVm4woEQUi10aKS+rVUsFi2evRxxrZdmt0E2XHlQukgWsuBNu3T6dnkVRxSRoopt22K
         hbtzoQ95lVrquboePGCuYL43gRd8CsqkI6bPK12XhTripvROqvyxunpVJ7sXJzc17WcN
         3vffyZB05WzO6pFJV/0IR4WAJ+wwhLw0Cv4u4/7HW+JipyTecTCdyyRhW3PTdZr8Nwcc
         xIJg==
X-Gm-Message-State: AB4q+uECooWvVr0sqrkutKrlXfriAVM6iwR21djag5GoZGKooOMZy6uF
	1/knuVHXbcteIbiBdS8HAjfSi0mppq23Oucqc0BMzGExNZEIkO9NI/+J5iZU8gYx
X-Gm-Gg: AZFdTZe/OrdUJxArQN7FxWL3W1ys5MAEvcpeGffyP8UeR/YTQjrkxi6RpMp/bCflTZe
	dJPRm/NdEIXVsXCUgg3fyiNoJ0MzLqsLuE24RHpaBeIAKcuakqVw7Pue+eqrrJCfOOvIgJH441O
	isgrIlGginUwf1aYO6YWnnHXHQPeSnbtDI5ehOriie2OlFeMqMwSInPX4md66C4vrfm4ZYSTkmS
	FER0yUV+kacb4Wd5szslslLGhrZe6x7XpbZThPowvz098ncUTSAZXLpLjcgF/gRnqcgxUioqC+H
	z0j3Yc7SQWKcUzD8OZ5shHw3fJPi55fUq8lAGw6qIM/5u26zQMz5Dnh3Fvq7/WoiKN/L593A+Dl
	dCOc0XfXqKM8TqEH4nNOxhkSVy3Tu8Vyy2JoaBZhO8493aWqP/4AcJQOwDtVgM+IJjUT6Ik0Qk9
	Wyt1OaFaxS53jPKdiKD4n++bcz8aeP0ByyeHVou9pTzilblTRAFkomlw1TB2LekyaEbYIiu2Tev
	Z2yI7oRWKHZNL8im3QQMmeUicxEx/oMfHJvBEsLLhElGkc9Ufio9PDCuK1YJvsGdnkm9xnGHAfo
	lu6E5Q5r8w/JBovl/oiQiw6QqmKDfXCE9tY3F++8aPqk2PSG0mv8gpg9HtSUIKtkJ+OsmQxjQwD
	b
X-Received: by 2002:a05:7300:8803:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389bc604593mr4804480eec.40.1796874340093;
        Wed, 09 Dec 2026 19:45:40 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:cfac:8aa8:fc79:91a3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm14866570eec.12.2026.12.09.19.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:45:39 -0800 (PST)
From: pg.radadia@gmail.com
To: fw@strlen.de
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	pablo@netfilter.org,
	phil@nwl.cc,
	stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock under nft_compat
Date: Thu, 10 Dec 2026 09:15:18 +0530
Message-ID: <20261210034518.19646-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axmKeao2a31oQ4Ic@strlen.de>
References: <20261209164303.36486-1-pg.radadia@gmail.com> <axmKeao2a31oQ4Ic@strlen.de>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Florian,

> Can you explain why you can't just replace this with
> request_module_nowait() or with a MODULE_SOFTDEP() annotation?

request_module_nowait():

It is __request_module(false, ...) -> modprobe with UMH_WAIT_EXEC, so it
returns once modprobe has been exec'd, not once br_netfilter_init() has
run.  The rule is committed and usable before the module that provides
nf_bridge_info exists, and -m physdev silently takes the "no bridge
info" branch: a non-inverted --physdev-in/--physdev-out rule stops
matching, so bridged packets can be dropped by the default policy.

In the QEMU reproducer (the modprobe shim delays insmod by 1 s to make
the race deterministic):

  t=0.69  request_module("br_netfilter")
  t=0.70  add returned, br_netfilter not loaded
  t=1.20  rename takes RTNL, batch=gone (no hang)
  t=1.70  insmod br_netfilter
  t=4.20  br_netfilter Live

With real modprobe that window is not bounded (module load, and
kmod_concurrent_max throttling).  For a fresh request the return value
only says whether modprobe was started, not whether the module loaded,
so the probe cannot tell whether it worked; and it only removes this
caller's wait, not the commit_mutex/rtnl inversion.

MODULE_SOFTDEP("pre: br_netfilter"):

Softdep only tells modprobe to load br_netfilter before xt_physdev.  It
does not remove the synchronous request from checkentry and it is
ignored by loaders that do not use modprobe.  In the usual iptables-nft
flow it happens to work, because the match is loaded through
NFNL_MSG_COMPAT_GET (no commit_mutex), so br_netfilter is already live
when the rule is inserted and the checkentry request becomes a no-op.
But:

- if xt_physdev is loaded by insmod or finit_module (initramfs, custom
  loader), the softdep is ignored and checkentry still calls
  request_module("br_netfilter") under commit_mutex: same deadlock;
- if the batch itself has to resolve the match, nft_match_select_ops()
  -> xt_request_find_match() calls request_module("ipt_physdev") under
  commit_mutex, and modprobe would honour the softdep and run
  br_netfilter_init() (rtnl) there: same deadlock on another path;
- dropping the probe to avoid the first case makes correctness depend
  on every loader honouring the softdep.  Where it does not, and
  br_netfilter is not otherwise loaded, -m physdev silently stops
  matching bridged packets;
- it loads br_netfilter for every xt_physdev load, re-creating the
  coupling 8e2f311a6849 removed.  A stray "iptables -D FORWARD -m
  physdev" would enable call-iptables again and could drop bridged
  traffic.

The patch instead keeps the ordering guarantee: -EAGAIN makes nfnetlink
drop commit_mutex, load the module and replay the batch, so the rule is
committed only once br_netfilter is Live.  The callback in
struct xt_mtchk_param is there because xt_physdev can be built without
nf_tables (xt_physdev=y with nf_tables=m has to link); legacy
ip_tables/ip6_tables/ebtables keep the plain request_module().

Thanks,
Pragnesh
