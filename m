Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043826;
	b=l8VwjzbIi5T8bbKsFVM7B7VwgojF3yNkLKoIBICszY3AidF/jIkHqNZwuC31zYhPxNHI
	 TQA9LroJRnQBngKqkFj0/8MPZpeHqzoXQRhGDL3va34VVNZadnNuJjUgH82CssdSitWiV
	 pgn6kRxv+FriCKDeKFDrrCMzABFErdyrOB0wzccnYZKqacx6p0bzB/C7W/saJsxJH1Lq7
	 ccf+7fQKuMYoNb8YSfABkB7L7vR2QoBwlFmNnDa0GvlthNBaWiKrs3Ib7eAjziOdholiq
	 4TNvSyLfa8XvQ/LdmZYL379WQPThC/NWsOhbY+MPCPJiDUyURI6e/5QwZknQLwZwxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D8VVbSUxWOiDScODeiAwhTHsmMCd/of7YG7Of60e4m8=;
	b=oM+kKvnfmZ1b3RC4uZ35juYPJ2jlNYPlBmTMAresjlm/+T29HYM09pKE1z0ULoxVhAaL
	 juthtpHIE5Wuk+OKdyBklGlnxzF8B1VfLmC38zPPUxHqQdmW7j4Lgb+8QfQvzMlrulB5m
	 lJcwaZubu1gqvxCl62qmTvVctWFL/eELCWSzj+Cs24dnajuBv4SILDqzV2MUrpaV4prhM
	 4tVl12ccLvyrzj5nFwbq3prgl3ToP0i1suJS6wX4sFmBa/L4MrWT33UMcDgdaMgdBhsju
	 Hf8lX7e3P3xvfYR2IXVCvXy6YG7EDncbL2vQCulUPP/H2mvHuRhXDg6AqZigIxJlbLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYvagfQ0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7902606A6A0
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 13:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7902606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYvagfQ0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38644aedba1so17617266eec.0
        for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 05:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043825; x=1796648625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8VVbSUxWOiDScODeiAwhTHsmMCd/of7YG7Of60e4m8=;
        b=sYvagfQ0VVKtjokikFlzIXWolMUDlSrH/VcG2gc0HmGqG6kE0ZaMCnvZddmhZEbfXY
         6XwA9a+iBSAKhngn0yr9aYPsg/XZvofaOSEpjv1TXT+U9FR1kjhmQ7H+XTu8g+mzT62e
         3+/7inJ1Oa18jS0CoNRMtX9C0VW8K9IR5Ze/RCgWfq/tEoLQ5IjwECrl+xwFHecIaOBs
         kGvXZ3KY7tArq4tKKtWKpcD+ApotjZVoQP8tdnSwqitKFJ8q2suWbtpw8vh5k854+OUf
         6ZN3QrcqvmIQ2WeALq+9AbPdGcpe5X1aZkhMYCgIJiHVbC1tbBsGgEop3TMJPZZO5Ol4
         2DMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043825; x=1796648625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8VVbSUxWOiDScODeiAwhTHsmMCd/of7YG7Of60e4m8=;
        b=QeS6JowZwe8rlV43SftKupP+t4yio9BZ1l9S0m6QuCRCmzwfHaTyWWRsSqlhrTPGdK
         f/oJiskUp/kurpiZJGZ7vCqUOlhCVceqfidJ9DaRUsfZ3mR8epnHm57hvspbFbePo6ss
         24O/ZVJSUZFdwi8i/dSHcaaQQY500It4/vNH5YciE+joKZ1N+SKxD2e2oHom7CCcNOqU
         s7kmd8Hz2yvmbqOQH4+U+K9Nng7GlUhFHqo1sRe0/QgLf5867ctMargaRk6sGCrCOXv9
         xyMj96xdlMMqI6urmm0+l+IBm63CzY65xRdfyageyVY/KLwy7G9a9lcR2yTP4McV+5eE
         saiQ==
X-Forwarded-Encrypted: i=1; AL+hErGebCPjktOKfLHkDTiV6YChKgpqpv9MTnmMHN6v7i0Q8Fw/QWrHL2+f1IPPbT2lAcEHME3atqRW1CvlM6rWPzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4jWjqrgENeth2TRMfNx5BY+OmwryFaX1H4TNVXytwFxrq8NNK
	J+iw7OsfxsRUcqecbncPyE2hepMIPOB8igB/C4ujNXaOUlVg4NTiUVEQ7O1cp7nU
X-Gm-Gg: AZFdTZcfYtZ9p/P54oxqQ5Mk+s7zlTuDPh0TBVL3WSnN32yjQtC6GN48CyDtQQJmYFv
	Rz1D5p3fE6C6NqkidzfxAQkJIRJdye8j/6nJR04AjE3mGcolTWshX/f62GxP1/jPf36UVKv5Kol
	gJDPubdO5B1EPYafua2OAy2OX134AbnworUm9i2IxNFgS16YZJCgigsgRKRu1rZDuLBoK3/+OLW
	ffQnj/c1ats7pNBQqapmrC5xNqsnyS9OK/RcbEXgNi4Qclm7LTxO5ATQkNPJEAtDDyjelBM0H/A
	yMbqXjTYe50L5yQRx40LeHLKTLQq1hsxmkznRdJ6hWpGRNnE2Z99F/Dsn1FLjEI5AUttAIv/1Iy
	fDifxHN7ztm5lR/H/Z79771/md0B9YvZhXpj6cWIACP6S2B2gbODr75YpX/U2S24wz2DMoZTqgX
	K7JaazrrgNDByo7KdTi4ML0KdtdyKXWnG8BY3+e5rV8v+ghSCG3DFLATOobunmsIbVQp1Y8yedy
	elNlnGtYM4w99tLURltxMCrQ/WegoTMBs8ByD7FtOn+IjUsY7mxWGKejE2AAEmzIJ5b9KzXyMSo
	I7UYZJcX6isTXY6yIGJ+hn1VKNHk/MPL3i/L3wxZEePit1aDMUrWIpjbX3/PI6Vaow0M9KHHQvC
	01B4=
X-Received: by 2002:a05:7301:d816:10b0:386:aa60:d560 with SMTP id 5a478bee46e88-386aa60de28mr25183733eec.8.1796043824548;
        Mon, 30 Nov 2026 05:03:44 -0800 (PST)
Received: from netdev-dev.asreekum-thinkpadt14gen5.punetw6.csb ([125.16.97.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24420552eec.12.2026.11.30.05.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:03:43 -0800 (PST)
From: Aswin Sreekumar <ash1994achu@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Aswin Sreekumar <ash1994achu@gmail.com>
Subject: [PATCH net-next] netfilter: xt_cgroup: use %pe to print error pointer
Date: Mon, 30 Nov 2026 18:33:26 +0530
Message-ID: <20261130130326.56204-1-ash1994achu@gmail.com>
X-Mailer: git-send-email 2.56.1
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

cgroup_mt_check_v1() and cgroup_mt_check_v2() log the failure from
cgroup_get_from_path() with %ld and PTR_ERR(). Switch to the %pe format
specifier and pass the error pointer directly. This prints the symbolic
error name (e.g. errno=-EINVAL instead of errno=-22) and drops the
explicit PTR_ERR() conversion.

Only the error message format changes; behaviour is otherwise unchanged.

Signed-off-by: Aswin Sreekumar <ash1994achu@gmail.com>
---
 net/netfilter/xt_cgroup.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/xt_cgroup.c b/net/netfilter/xt_cgroup.c
index 28e6cd51b..619b1eb4d 100644
--- a/net/netfilter/xt_cgroup.c
+++ b/net/netfilter/xt_cgroup.c
@@ -70,8 +70,7 @@ static int cgroup_mt_check_v1(const struct xt_mtchk_param *par)
 
 		cgrp = cgroup_get_from_path(info->path);
 		if (IS_ERR(cgrp)) {
-			pr_info_ratelimited("invalid path, errno=%ld\n",
-					    PTR_ERR(cgrp));
+			pr_info_ratelimited("invalid path, errno=%pe\n", cgrp);
 			return -EINVAL;
 		}
 		info->priv = cgrp;
@@ -110,8 +109,7 @@ static int cgroup_mt_check_v2(const struct xt_mtchk_param *par)
 
 		cgrp = cgroup_get_from_path(info->path);
 		if (IS_ERR(cgrp)) {
-			pr_info_ratelimited("invalid path, errno=%ld\n",
-					    PTR_ERR(cgrp));
+			pr_info_ratelimited("invalid path, errno=%pe\n", cgrp);
 			return -EINVAL;
 		}
 		info->priv = cgrp;
-- 
2.56.1

