Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400275;
	b=M0SJwMjmXXdoIGPCEUNXBCTnBc/V9uGW9zqJuQeHM3vxw8nrPeWdZjPGvOcQa4rWAGsp
	 UKQ6KsGqh9n0c/BiqTaaoMOgmkAa10BVivQkPxUskAJVRa6glWhUBjPs/An4M+uP6zorJ
	 BQEtw2oB+IlQ3G4up14Nw1M1YFgIBA9CmYO1kCbXFg9LimkxHH75cqssgokvZDXZ8h4SV
	 IS10xYJfIq2Plm42dYeWpykmVjz5o3oBy3RwwV3fFfMJ5uJUk7byJbstkVTvJo0mQ5V4N
	 Thym2WHT/MAHOY41uwpXxZnCl83+lkFgRu+qHH73vrmm402qbTocSPf0VNMa6nwssYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
	b=aKdP23P8ZMTBOFKpn0jC6uAtX0Zq/ETu1tZ6azaU4m4JiW/ISmaPj5eQGoG9g9GQKNcs
	 SuBO/u7MNxzl1r8/wl+NS8Q77NXD9neccArMx8as5Yg+Jd+FYaItLOAFDGWlgTSQPkc/O
	 x6c+tAw0jvZAnOMYvfFrZSgiJeubqcSCnPAGHfp6uZHFiKYtLQKbSNBWrlrMHwRjy0nQ5
	 bjDyj6D/8amDDXxwdd9xWp6L11Z0bzBXKxG1/M4rWfDuwxpTCjHMYl2au2q59YQ4dNL2/
	 qm2O2W2lxWFWFkR/bmi266tJphsZnNJC+BqofP1ccn4EqKFW/wVW5L4w3DX1N8XuaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO4CGWjD;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8AD606A32F
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 16:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B8AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO4CGWjD
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9499495e9.1
        for <netfilter-devel@vger.kernel.org>; Fri, 04 Dec 2026 08:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400274; x=1797005074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
        b=NO4CGWjD5mx7Pgd4Txi3NHoi6BLb/hJjGU1IgIfqeR5FI95Yd2VUoiH6PfwlxnHM+T
         0Ll4WEMwYW8b+oV94fB43PZtqKhGBYqCJod/erSU9TcKDT7CrnKx59/lUc61ghq4tHy9
         lfNJzdWnEW9b2s17S9riGOBBrY5TxaIQ8HQgpW96srXlp55TUIg4KhQ4c3nvMUTKH5Lt
         gmFRE+SMD+/hM34T50eXBxFOK0JorpZS4UliXyAjCdYRPqJXSM+ZMXW15uWDGIby2TxS
         xP/df6fDDWsJVzYLcxLgowdbfVsHKddCYNHc1C0W+hwAYKsVulIyTVB/mmOGJ/qF1Dc6
         HX7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400274; x=1797005074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
        b=EYYpmg1JphfBtpyF+BjXiHSZZCvn6g7zn+80XN+ly6H6pSKroqC6v2wt3xTsfJKOYc
         f+LAVqgBmJkWMmF3N+8Zktj6/3+qfNUz4W7wMKMdQlAHW5JmENJ68Sc0vZGalfteSU7N
         xiENyqsCBut32imqiTQrZBWvyZMAGN/yfhNQABqhauBKVN3kDN5Z0jaMMrzidpD+V/Xu
         /wucDTJd3+IwGNH2bviFh8c36qy/0PttIMNo0Byk2rgxf3O3nFe/dd3dsyPPj3NCnipT
         oJgVkMhC4YpWxA524+h/VGeLEfdaoeXwdx5KwuphSE6onMS6ToCNBb/3mJmIxHj9zGiy
         TFpA==
X-Forwarded-Encrypted: i=1; AL+hErF+YpAHvPvzdQa/qlyPIZqS+m+Nd/zp1T2Nswz+QkJ17toXljESAf/NpJVvOJXexeOKNT3qfD0FWQhqL7qG1b8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mecrzWS0TmNiySZ6ti0WqN7mWy/Jr2UeFFo0hQQnEMqlBVfue
	VNl9PJlyXTxW6s7sZ15YWlgJZSzkS2LbywU8+YkPBeYy3d+r7zaNQzJ+
X-Gm-Gg: AZFdTZeIJz3I9P6GcUiXZw7mmBADoy7BOgHBoTqTFXUd2a13/jTvoknNMIu2zCEnbSF
	Wz2PpE57+XvlhV1+T7bthVELqN+13SM4B5yAmXaI0D5MR+sYec/d/XUWtK8riRtZ0+JBlTkLswZ
	2P0WbhI/tTr5S7Hrk23c61pVVWWRfQ+CR3JKKC1W7rqluv83DtVqsPIYEaztXv+ZFELIdshm/CF
	s6KAap+M6UA2u27TMIVxOrUX/YKo3LCaRUD6qDuAD4YileD0GH1SXwMVgfjkI7EwmigQ0x56wRS
	8C6CUdp6YlYqgLhOT9abVG8ZO9Z8pVYDjmSXqwig8hH94j/j3bLDWc3sY7FpYXXZG1HSVQQbl/p
	Q/pzBkE/stXXrB7ucTPOiWzLp3KoxVwCl3Vgxi8eOHRWydd9RdVJ/o92+Ncz9dPpAuErKhOOEzL
	QEEf9El3abyYRxYUq/McwEv7F4SajhBFxTXm7w7119Uh1DSza1x1V+Egj7m0w9HEeRgvnjR0paf
	jX8/llreCtUfBRtREx4VvjC3Z0r9+s3Yl3ekF+HELVZBXf0Sz5uJsAUsHu4y9gf0JFlCLhGUkOl
	WHBNmWS4OiPHYZFXrhL9ciVwrAUGPGKhiQsnU3k=
X-Received: by 2002:a05:600c:4fd1:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bbeb8bf3e4mr49921045e9.9.1796400273721;
        Fri, 04 Dec 2026 08:04:33 -0800 (PST)
Received: from debian-ql.TELEVIC.com ([84.199.255.188])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm158369685e9.15.2026.12.04.08.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:04:33 -0800 (PST)
From: Qing Lee <l.qing95@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a deleted slot
Date: Fri,  4 Dec 2026 17:04:22 +0100
Message-ID: <20261204160422.181200-1-l.qing95@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179639924046.3305.14799040042850658552@kernel.org>
References: <179639924046.3305.14799040042850658552@kernel.org>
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

Hi,

This bug was observed during real-world testing on an embedded Linux 6.18
system running an iptables rule with a hash:ip ipset configured with a
small maxelem (5) and a timeout.

After a previously inserted entry expired/was removed from a bucket and
5 other IPs subsequently filled the set to maxelem, inserting another IP
that hashed into the bucket with the deleted slot succeeded, resulting in
`ipset list` reporting 6 entries with `maxelem 5`.

From there, I traced the issue to mtype_add() in
net/netfilter/ipset/ip_set_hash_gen.h, verified it is still present in
nf.git, and compile-tested the patch with W=1.

Thanks,
Qing
