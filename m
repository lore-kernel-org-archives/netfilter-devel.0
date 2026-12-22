Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900256;
	b=ohvj9G2AOMGuqV2xL0ymsiPq8sqB5XSf1vURek/Z76cYuxgcMHVSIp7kQhGMm1UCsZkM
	 scFs3ZFVOTxtGBWZFah/hGpPm/q57S01iGGqX4zveMnXXzf0T8McZ8BhufAqI0xdVgKw4
	 tbzwlmugzYvybdWMkxZKXhxManXX68HdXIUwMTGjK8i3AmNCabzG5X2HbK0+gLOB8cfjh
	 XYvq/qkARakuPiTLOeW3baKZIA2tmvYUFYIPoUIYhzIB44K1+jPDOi3OMfKniIdL1BPCo
	 OPvuvNF3J1D519uXRB4kjmmGXoIKBb1qPIPwJT1Sch5MsXRShtH4YVKFY/5yQ6rFWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900256;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=74c7fCQc6gPAmriyLVe+AxyeV/AvQ89g2K+stXT8LsA=;
	b=hY2airgW0G0/aSiTqSgo/rS4GGvPYaZ52bsAM3owftGaDHtwBQP2ZLJHoLjtA5MRnIjQ
	 DvQjQs87hCkWacghPSTAxct2V/Q5UlSC/jSucPlmRF+6jMIiiv2bOaERCYQsg/AJMTl8S
	 q6Vr3P9xjV45pOY9xqavlLIfh0MLidyd45Hd/H6g3XEyJPCivbyEvynwZ1iX+jgLW4QyB
	 vyjZI/fb156XYmhx5GqwMt7tVZhONTuNc7NQ0On/CnTAKvLvhCXB8FXZq8cABAxbWdngS
	 pege7Ia943CRhWM1p3NuvkcsQpqL4WN2vclVu29IewfPXR3O8SMELvFJWyNbrrip8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=V5ysu4H4;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FB1606A31A
	for <netfilter-devel@vger.kernel.org>; Tue, 22 Dec 2026 00:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=V5ysu4H4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=74c7fCQc6gPAmriyLVe+AxyeV/AvQ89g2K+stXT8LsA=; b=V5ysu4H4bm+d2DtEcNMFeW15ms
	wX9zoS5VFFXOgoxZULsYkCdm2zvOj0so6io0XdmcrYjIUkBCtAEKGgCeRdSMORcQgIwzTy2NhF6gF
	6+py2YbOia7BsVIz5CqnDonoRoMTVIorAcVaDuQ9kvjMo09Pb0MUamxtJFx1jVBL1yizX+hFyzvAe
	ywQFsaqDRw2OdNnAroPpOTK006J83MQi7rYEpxP/ukrt/GJWd/v7Rct8JUwtu0cYzvSG56FE3ZCZH
	NZFBXQXrYh0+eNBo0D4S/ZKnxgw3VCm/2chJWgnaEgie0LoW2ZuPFFyYUW5rHF9rqqdtFmiYAJuOR
	O1rGTsyg==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xfnz5-000000039hV-1E1M
	for netfilter-devel@vger.kernel.org;
	Tue, 22 Dec 2026 01:44:07 +0100
From: Phil Sutter <phil@nwl.cc>
To: netfilter-devel@vger.kernel.org
Subject: [nft PATCH v2] tests: shell: packetpath/meta_time: Fix for corner-case date
Date: Tue, 22 Dec 2026 01:42:00 +0100
Message-ID: <20261222004403.145551-1-phil@nwl.cc>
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

Right now the call to generate an in-range start time misbehaves:

| % date
| Sun Dec 20 01:46:55 PM CET 2026
| % date -d "-1 years +10 days" +%G-%m-%d" "%H:%M:%S
| 2026-12-30 13:33:43

The one year negative offset seems to be ignored. Interestingly, this
depends on the number of days positive offset:

| % for i in {7..13}; do
|      date -d "-1 years +$i days" "+$i:  %G-%m-%d %H:%M:%S"
| done
| 7:  2025-12-27 13:51:18
| 8:  2025-12-28 13:51:18
| 9:  2026-12-29 13:51:18
| 10:  2026-12-30 13:51:18
| 11:  2026-12-31 13:51:18
| 12:  2026-01-01 13:51:18
| 13:  2026-01-02 13:51:18

Turns out this seems to be an issue with "%G" format string which
behaves odd at least around new year's eve. Use the more common "%Y"
instead.

Fixes: b5145809b1bb8 ("tests: shell: add packetpath test for meta time expression.")
Signed-off-by: Phil Sutter <phil@nwl.cc>
---
Changes since v1:
- Identified and fixed format string instead of trying to avoid the
  issue (which might even fail in a few days from now)
---
 tests/shell/testcases/packetpath/meta_time | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/shell/testcases/packetpath/meta_time b/tests/shell/testcases/packetpath/meta_time
index 9bddccbd80cee..786e01c6f1819 100755
--- a/tests/shell/testcases/packetpath/meta_time
+++ b/tests/shell/testcases/packetpath/meta_time
@@ -35,12 +35,12 @@ gen_out_of_range_day()
 
 gen_in_range_time()
 {
-	echo \"$(date -d "-1 years +10 days" +%G-%m-%d" "%H:%M:%S)\"-\"$(date -d "+2 days" +%G-%m-%d" "%H:%M:%S)\"
+	echo \"$(date -d "-1 years +10 days" +%Y-%m-%d" "%H:%M:%S)\"-\"$(date -d "+2 days" +%Y-%m-%d" "%H:%M:%S)\"
 }
 
 gen_out_of_range_time()
 {
-	echo \"$(date -d "-20 seconds" +%G-%m-%d" "%H:%M:%S)\"-\"$(date -d "-10 seconds" +%G-%m-%d" "%H:%M:%S)\"
+	echo \"$(date -d "-20 seconds" +%Y-%m-%d" "%H:%M:%S)\"-\"$(date -d "-10 seconds" +%Y-%m-%d" "%H:%M:%S)\"
 }
 
 $NFT -f - <<-EOF
-- 
2.56.1

