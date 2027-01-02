Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798895460;
	b=KNnrXXJUHqBDAZ02KMkgAh9fASfKGTM5xge5AtyI9fdpgsmcGlS0JNDr5qLWnwHWOm6b
	 Ia6jQtqK1SFSGfJQtBi7346ryEOm1OH3uieY0bBwh3ZUF+pOcJqm8nE6zzLYAwT580p2+
	 kTOSe38pwCYAm6fbV7/++dnvLb+UaGAvJ2B954tb91MSdhcwvhx7DZXg8YiOhcynfIdhp
	 zyU3bkGpGe45ElIvw057A1KeZjYWzBmKvOZ802WHkSY/BkdxplwBsN8utMpy9dazGk1Z4
	 JxJw/voNSrwqB10IdBLJQNcE1tKUoD2sTrM96ROINWb9dzNLP23+nftOCmlbHYCtACg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
	b=WolggKk2Ci1GR1LjiR4KNMNbtYyaM3NzidkWmdxAi9HWgMKuCSs2Y03IvRxbDbaBhSqC
	 XDIX9KY8JgQPC12E7pBiyBkBDXpvk3rp+zccMlp+nqh5nVM4j83xDMqEbUB/yRrTrALCI
	 /sVDsX4cKD23dA6OfmLUeWNwSZsYD6uMGIt4e4vim+T8pqWPkF0HwBj46WXytbF6x0Rfs
	 D391p7xIghm6sfAyyMAeC3tdzj1braaNxJ3uWbZ+bQf0By5QzB1Z/GA7pflfd7fjpL7dM
	 8VaD05PaWKI3FBMiaJ8+/W598mdO0EBUkpJLQaO/o8nKKa9PNAVFV/QXxIozChqz46w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cypIY/DQ";
	arc=fail smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114AD606A31F
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 13:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cypIY/DQ
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560713a86a8so2238981cf.1
        for <netfilter-devel@vger.kernel.org>; Sat, 02 Jan 2027 05:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798895459; cv=none;
        d=google.com; s=arc-20260327;
        b=RISM42d0hWdFV+9LbuPBfOO5f2fGTA7BmFb2LwW8Ze2aON4x5DaMANmkYXVrx2zoBm
         Zk2L+ALWKVthIhFkCCb3dsoOQ9MTFkHJFl1ghpd20vTpFE3+3r4OFyoWs7zmTCcKro6Y
         8HNlzSvkmtQl9hvmR7+1vNMuelH/Tf7bGXoVYjN7NgBq5jRxJeCOuQIAIp0N9tvvOCQW
         l1VvjYL7DRFxju5CSYEzythuGF4qNMbUDLuzAf4/V5uPKFFnZoNiz2m45PtGtAPXhBQh
         thLZg33yJgwRDZ8d9SevIZT1D3vF0a3hbpSOcO5Ir0B04Wy/UwdjL4JWWkKyS0XYEvi7
         PF7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        fh=Uab5YMNNISwKSRqUFxzexgqYBV3ezE71Pia+nwQ4wNY=;
        b=cw6QiFMsj/n8TZ6TxWfuUPsijH/Mk2ty83QNjNpbRX3I1YD1oJFqwjZUSGW5Icded0
         AMlxNyNEJHh7ll+Jgz+I1nqtKB+TemD9xCB8uK4hwxLshQymlkjLBuJ7bywh18bESvTc
         wKuzRDDB2evaErPTMc+WBScbSfelFpylUGwpvRZvwIA6KfSV4L2HhZc87gTJY17x/wCb
         vgRXVLINlm6wpNzoWzCQfluaj9SYQbFSg9xwv513V2IvgKEEK2M+hBdT8BqcPHPCt10c
         K6yGJligICSbj+TZrBXiDKrJeW33h485WuiYUSK9vuspdicLlOhOHohzOB1pv4uyA5hy
         oRoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798895459; x=1799500259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        b=cypIY/DQWToQ9s3LBA+dJ8dclVAAXYCaGnfVVYunQtzZh8OqS3IN6XC9ef71l29zP2
         TAvfaxGpvVOec7E7pJaBOxP8eZQB+TsR87/UNJcFlS96NbfpN32Uy8GSktl/cjouBoKO
         DAB1+jTl19Pc9ZMsmsCcGtjS8EhhSVMwmvevsrHtFVc5GqZfGQbVKFr3kmT3Ilv9aAI+
         mXlOkiqehlmlfgMKpMT6KGX0YeTxZWDrr3EcW5fCA1wowrV3kug/3y79MGenNp2tzM2e
         Wcd4P5NZyu/p++zqhJFRp/4ezLmjWLEmOICgBLh0zn9ZoO0OlyE8xEV8ik3AJOd/g9pZ
         vWlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895459; x=1799500259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        b=dJZckim5rGHTsux1pD+Rt5PyKNFMliHTvm4mgTsd5i3E934jqoyYyu+kljLTz5ogq+
         Jth4iahtmMTrHt756zC3t8KkUj80H83gLuyiQ7X5poJOr7JWFzj5sdiwUwrEKkEKe68P
         ei58ltBi9AaIt1HlwMfZ0afdjYwocx2KPdmu3xwcEB/n/K6Jvy1LJ/ziFcKcxzKc2/Or
         +el5qEPnmLnKMIsqIPvaS+ed3zjsnPxti5n2YEIdSUGCsm/IW52EAW1yUFOWeO3jb3wl
         ZH+0KmqWJpF/+BglxaaIlBX4eTydc/1BZb3XHSAPzWzIlnmUVLu12ivaypRVrHi99Oha
         u6Nw==
X-Forwarded-Encrypted: i=1; AL+hErGpzlCNji7UmuUGSkP0PrVvD6vrV8HZg+Nu6R6K6r9FjOj2h/GGSqVy0djh3mPbNpepB5nyIdYzh/WBwLLDoR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnR7zuU11L4ciHu6EANCsyEDSrbSR88uKW6wx7FkIEO9cd5g4Q
	dvHU6Jk+n8lILKLWExWw6PC/M+1lDCv51T7INlPsFQ2MB4lPqs7PhJC0rd8zinW5ZinHOsApQEk
	YPtbFt48yo1/myCGe0LJbiUW04A0O4SSnDj5A0Ayq
X-Gm-Gg: AZFdTZeuPEa4fUHHzBMtP9IA1dogjxhbQo+p74lwd+F/jvCKFpjAPNX1UfmSQ0IiWKa
	o4+TTMflhJS3qBTekloS6R5BC5XF74tWvfheqXFdsgfzVQ/YmblXfpTH9VluL0GakfroKrb5Ww5
	jZR2aGYsSCjzNaCCepCzM0KN4xLF4Ca3zZnbvNXyJGZNckA1cn3HVGVDDg6dbT4Fsi7pqiQeJuM
	Wb+Oayj7ha3b5iNMpfZmQYIntzTm4/j82+uAHpyYmAxnvBoOfWD5EKG4ZTDsE9sbsP7kp3BcViP
	Sd5iErKaFkJh4xilosR88FSbJc7iIUSLGOv6ornIBymAWuHxJW2AwAN9RWeSWTYYYfbU0v5kFlA
	OUvvIMT8gzAm8rkt9sOaETY9baEouFM2gGbEmXL6SKJjvwplhfwLJx2+I+2NpmpT3eTKfEUO9pC
	iJey57/RoHr/GWCKeoe7n65+UmluHNbdiKP2rSB2LawzUM6FDY/30E3D8679gQhAZkvMdvVX+Pg
	E2cqg==
X-Received: by 2002:a05:622a:5a12:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-5608e4e55c2mr139621211cf.14.1798895458483; Sat, 02 Jan 2027
 05:10:58 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796635693.git.ralf@mandelbit.com> <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
 <20270102090313.90460-1-ralf@mandelbit.com>
In-Reply-To: <20270102090313.90460-1-ralf@mandelbit.com>
From: =?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>
Date: Sat, 2 Jan 2027 14:10:45 +0100
X-Gm-Features: Aa3M54p8PRtId7MZFwiGnVnM7HALH0IuCqCH9uAp9Gq5hYh6r4ICxpKbf0x1XhY
Message-ID: <CANP3RGcPf-aUK178MZfbJSZdL-znO8Qqz160jkmUTLKDz=hVdA@mail.gmail.com>
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6 translation
To: Ralf Lici <ralf@mandelbit.com>
Cc: Cooper Lees <me@cooperlees.com>, XavierHsinyuan@outlook.com, antonio@mandelbit.com, 
	bgalvani@redhat.com, coreteam@netfilter.org, davem@davemloft.net, 
	david@hardeman.nu, dsahern@kernel.org, dxld@darkboxed.org, 
	edumazet@kernel.org, fw@strlen.de, horms@kernel.org, idosch@nvidia.com, 
	ipv6@lists.monostack.org, jool-list@nic.mx, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, lorenzo@google.com, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	phil@nwl.cc, toke@kernel.org, willemb@google.com, ydahhrk@gmail.com, 
	Goetz Goerisch <goetz@goerisch.eu>
Content-Type: text/plain; charset="UTF-8"

I keep on meaning to look at this, but it doesn't look like I'll ever
actually have the time.

In the meantime I'll ask an important question: what is the plan to
enable this automatically on kernel processing of a received RA with
the appropriate PREF64 option?

I was really hoping we'd have a solution for 464xlat somewhere in the
routing stack so RAs could just correctly configure routing for
ipv4...
