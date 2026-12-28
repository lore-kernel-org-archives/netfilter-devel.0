Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458192;
	b=0M9FYW4H3zdoFcI4zwMawbBbEfrU2vVlFKaWUL2sQvVdWVANHSR+mBdSQA5ZncGktrgU
	 X94WM3sAMz8fCJHWhRclP3QyJ6GiWuGCa0QBVKV6SgG7wkDWkGUlbO34HF44f8o/SPlvo
	 2zICnsrLmUg9QWwjm5T2HEFU5lztpbXieSVHRkkKzHxqbG20RfgZA+urOYPE2oETPnj/F
	 dkU5zyNahvTKSbsEdlkIBBob1Itila5MwgFnN3KygptcIWSHhaAtUf5anv+P0eyG3uY8+
	 cL6MqfpW/F4rQgnYqw/1lPG+sf73DVbRYq7+WNZ7AU0XvEFGtaaZTs4h3HTulT1aeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458192;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=ODYgQ4fCN0O6KSZhhVDOcDh778670AZEE6ln78XydN8=;
	b=bl1jFfvqf3HSRROun0LoTBeompeMdK3WrcUXL+0tyeiyUPfSEyOVmmI9w2E62kT16TD9
	 z8SLR1aEp34IYvytGUR5pNXNe7BEnuZQx9khLjjognbZG/Mc3luL0MTSGxGrfzZYIFfsO
	 w4g9jqfAOCsoTwrzSDFUO7TmAcB348QrZ3YkavHT4ahxcdnWQvYMvOz8MqFiRFLJh06rk
	 ZE0omCOQhW4KXoMIym8/xkufYoPRGKTCZ5a6l2vZ07sgLayjO2i1toWAXHbZ2tnr6PPZp
	 J4mcWAgrNCoiEn+zMttTh4PIP87JY/jyzLXurTdKRZxsXZ6FMIIls3/xvradYpUaimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=13oKWYMQ;
	arc=none smtp.remote-ip=57.103.90.242
Received: from outbound.ci.icloud.com (ci-2006l-snip4-1.eps.apple.com [57.103.90.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42C8606A687
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 11:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42C8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=13oKWYMQ
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id 0D4A018001C6;
	Mon, 28 Dec 2026 11:43:07 +0000 (UTC)
X-ICL-RepId: 01a2bc76-20de-7846-bef9-df650067b0e1
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798458190; x=1829994190; bh=ODYgQ4fCN0O6KSZhhVDOcDh778670AZEE6ln78XydN8=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=13oKWYMQtXegLHKRVlbp874hCJtGF8Gwp6mE1ayZ2tqr4NhgW/UcJmepJtEaaj7suO2H9SJ66i0vMV6rcPIpH67xosqmvJLXUieEFwVMBDDaCuAoOjDl+WU/ZRhs/w8w+utyC3BVtUwqlSdjir+m4OrRlh8uXRGee2zSK8DDVtdugszm7/424nvCVEQaPdQ5srOGy+5mj+PIPJO7YTYoMAMD7IrOZ+qtsOKjes72Wb1a64q9D/oLfMvN9W8wsyPXGik75h0NkpOISe9puW5CtH2lWPQQQC2/arOm4eWeWks2+IFVZtXzXNABju+CQZZXWpJWr5sYeMDxAuBsXZV9pA==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id 296451800789;
	Mon, 28 Dec 2026 11:43:04 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-hardening@vger.kernel.org,
	fmancera@suse.de,
	jamessawyer@outlook.com,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH nf-next v2 4/4] openvswitch: conntrack: check the zone limit before recording a connection
Date: Mon, 28 Dec 2026 14:42:31 +0300
Message-ID: <20261228114231.35807-5-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261228114231.35807-1-deliran@verdict.gg>
References: <20261228114231.35807-1-deliran@verdict.gg>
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
X-Proofpoint-ORIG-GUID: xdEcrVcUVtGQ_Vf01MqOs4Cdc-n2e5ae
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX5MXzjo6K5qlO
 lBp3PTaH48wsF0BQN0Fm5ia+Hwlvch1xsFV/WoIVSrRd6wnKWaAI6uDo+Hx76KUMoRl5LUhQh4j
 iX1EngcWqujIovBC9ZxhgW1hNrYjPlA=
X-Authority-Info-Out: v=2.4 cv=D4zSufRj c=1 sm=1 tr=0 ts=6b324b4d
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=y_sQRuLYfanAyLy2Fkar:22 a=IW7hYr68iokAdlm5NzcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX4COB73h4mPte
 L/7BSFN7ZMAuZLMWu03JjtdLFfklmvptw/15CUG7KrOYO0oRUrCiVnA00sbsI9Wo3K3QiNROEcx
 AgEjokQzl15AspYY4Z9Nm+PiZVX8hTXnhnDg52YFelpmHfFNxQuc5BEw5W/8PCJQqJPmTYx/RqH
 mysFNwEg0Ffk8wMSdOOQld82el6m6eWkjvFFm6eKiIWMXfLsObQyWesBayhHs8lhQUSPItkRKCU
 HGc0DJicLRfsUYLA2yTB+wPHYKvnljKnoFgrLKhAxZkOwjCl6q5hHXaRhajmxuwbxlvBWvuGFlO
 bd02aIMoLJE6nmTk1Nosze9KMwy/+uLZQpaGnNJJDZZHdLJpAdAuA3z2U/tkDs=
X-Proofpoint-GUID: xdEcrVcUVtGQ_Vf01MqOs4Cdc-n2e5ae
X-JNJ: AAAAAAABFuUWOf3oRgzo5ux2dwXczXn3+TpFlm+e7R+z+0XF+gBWCaqzbcUt2zg320CaNi
 w2EkgFM7lKJZct39diNdg3iJpU0aKR+WT2yO7UlSaAXzB/IJCVckqjaYX7bXB8S1P5C7lX
 ad6S/su4UC5Z1Bmtp9snxxswD1WYquDkoREdPdz4kAnEkc2g00VTfcktOtgI0GF8BZOY0K
 i4DNXZDRGCik15EQ1YVT5HeBnThyprHQD2lGS3Iv9iKS248FWFocx5DoWah+PBi7n3YRFb
 cbR1awsRDr7TmImyqN8eh/Ap6vHC5RX9Q2nh6TbxCq9ZrYsDogOzNJNBxUucAmfzdZw0uf
 UdIW6t0Cm6NOuk+Xg6Sp3F2oqCwxry/ARDhrO2Cl2x4V3sPlBMHd7FSesTTTFBJrPa8U0H
 lZSZA7OgnkXlMdxynIZqn8rzw//f/MhhdxavELJFMjMqPS78i1uAFmOrZb71+maf2He9fB
 y5u6Io2gxqKm0v/8IfRn3JKI1T1vRzBQ5ScNZ/ri2AZbpTIvAP4t/sIOyAvsrWB+Uh18p3
 GiBCBBoBUCAdKaMKHKpHgwtMj227CqCPRmuINVjS9d8OmSqc1g83mAirXcV/wL/NX4UYvn
 orbbZ5a6fem2YbETAGeyaBtcWQRIl0/+SDFeBixC/in0BDDuG2+Hdy5J3VQmFG44tAZa/a
 rB8vI8e2LVTrGK0cKQ4K4//S+62kAo4rknygJJmEa8FG7/AYa5P/Z4zLmFrkMXRt52Cro6
 /ACnrqmpBZpAOdclq6276w5YFcpJ6NIT4kcqKLbFFZidZSyLk0Pz2MY5FzlIKTh3abofrX
 F2irFz9YowYWlEx8t9FN+SkAZAiZI9jecqz0VBRj11oAXYfXFoU4XElUpsWXlyG+Z5VF15
 zkEHSUhbPs7FCWPyYgdOi8m5CPb9EdT7ohwKtv0yE1rA1NN5M5uDBxPtQeIKSPSQDq8ISt
 SmOSYABCEHRKdBuv0abI3B7X7G8jUCpU

Once a zone is full, ovs_ct_check_limit() still takes list_lock
to record each new connection, only to reject it and leave the
entry for GC.

Check the count first using nf_conncount_count_skb() with a NULL
skb. This still allows GC to reclaim expired entries. Keep the
check after insertion since another CPU may fill the zone between
the two calls.

Below the limit this costs one extra lookup.

Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 net/openvswitch/conntrack.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index 2b5f6b9ec567..4622bc43719a 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -956,6 +956,15 @@ static int ovs_ct_check_limit(struct net *net,
 	if (per_zone_limit == OVS_CT_LIMIT_UNLIMITED)
 		return 0;
 
+	/* Another CPU may fill the zone between the count-only lookup
+	 * and insertion, so check the limit again after insertion.
+	 */
+	connections = nf_conncount_count_skb(net, NULL, info->family,
+					     ct_limit_info->data,
+					     &conncount_key);
+	if (connections >= per_zone_limit)
+		return -ENOMEM;
+
 	connections = nf_conncount_count_skb(net, skb, info->family,
 					     ct_limit_info->data,
 					     &conncount_key);
-- 
2.56.0

