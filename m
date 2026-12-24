Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142280;
	b=hUzZEm5Fm4JTBpetIWFM/Vn/EpgU2G2rf7WQI35uhzwhQCmmM1c4zaqc3NQYFY4lOW29
	 V157JRuaZR28eCGxUu5U84cnRTp0fzfpclvuxDQsD2hEEA3h+6qlF09h61oK/1S9UwCXi
	 tT6HME3ZaqVJL6m0Hg9lwagnI+BHxUdVFkQY59WrNpxoPlJYQpDgk5GIUt2JBaw/mbkR/
	 2yuyIADTy0RDmuhfJZ85GquDQXEtj9HC4Ay1m+6wihy5azMnPNXUcIiEKIWrFEnr3CVWF
	 sCHyXZ7k+qB7ZaDk6T1/C2sa+TYEZqpsyb/FDwrqmwQeBcjudoNTTF0t6kv8ReHiFIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B0K+ZC4PLgFvGBuchNmNhjb7HhEGqoav6NrkDZ4caDU=;
	b=FR5zNvWQOqhuposNSHrZjVcfTPIF4hfjyVi+3CTNo3pufzhjon2WdfkC4b69hOxQO2/o
	 +h3qok5qdMaJBYnF9C0DedFVaz0YUg66UkwbRxCYJ0hBewfIZUVFHT9Tgee0XSCWImvBR
	 iY0kHi/JXR8IorGEN/xz6IB3n2Bwffm7qfHrz7fEAB4JP6ATbFm7KzWjeiFcm98NSsx4A
	 6hEHU59y1iAxOUtSB8MTNE2Sfr6bZv7XxNPr3zOFHt0HR4Earyrmg56nspmAesK83DV3M
	 zF5Ujs7jtCFGs8FwNl8DCfdzIb49xs0T8lLlmTpE/bi1VKIsl0yxj5/dzZSZtOIDv+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NT7+RNtq;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D24606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 19:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NT7+RNtq
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4099384eec.0
        for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 11:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798142279; x=1798747079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0K+ZC4PLgFvGBuchNmNhjb7HhEGqoav6NrkDZ4caDU=;
        b=NT7+RNtqZ8cnsi4vhOwdoNUHtsA3KCO7w2xSEsyrtZFEDagQRDgO+2/I+g2E3Noicf
         FxeqeHqbEGSIu+dS36B0xJ0q6I9I/cS7gIbp+m/tcskUJbXbSgkov0P2Q+mON6KziGHi
         Fxx+Lsl7HgOrKOpXEXJ0J9odrE3Zo/2g7QGT6KG3HX1e6OWBfxBIXgyYx5iGa8ym/eoT
         KzGgk/dVqes3QOdmyEdbvuKvgYFrm2YkJeZPug/FNpr1ET5zE7rJspl3YFSj91kQCwvu
         Z07FQD4L5Q5F60wHDh16IoFhWBmAJ8AAYMaN2kyViO7vgCSqj+iLZZ0i9g2DDHqIQVCx
         MSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142279; x=1798747079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0K+ZC4PLgFvGBuchNmNhjb7HhEGqoav6NrkDZ4caDU=;
        b=0RWvyZvP8qwda86YnC8FnDIftlqVMnV81gaDmaN5PvhT6Ij2fFvTjL6TSfDcmiUTFw
         stdLANDzyjgS8LCnU1e1rH7ifDDxYVxJYztJmTz3qg18hceS8dup65kGqTUYp/dCQh0i
         jR7SyiCMLd8BAe2/j4696ja7p72vv1OJ+k1Jq9O8vF7mjSR3WvqAEJ42z2SlQUq85Fr3
         4FP7rQ2y2tSb0bekQetmD7ctrAC1kc+4CoSjjtn7bolMAsdxJRz9q4gj2/Mbx4XrDMzy
         qFdgjoNn+UVqSPVdSjMZeSbpVBcGv96pvcfLskCURFn5CbwDFQiN7xiR3CTjPOJtPUj1
         4e3A==
X-Gm-Message-State: AB4q+uH7k0KnXq+tlqvlB30AI5vQJw2xsGmkcKdqirUkKjoj+DXBbuzY
	i3dfNcZGrNtmeS8KnMISzGZkbqVGdqlqEz1sCs23BB8zdRgOenao7oABuu2wfBM3xA==
X-Gm-Gg: AZFdTZehe6LHDoIOn0xhvuqdc1YNP9oEoO/f1hiU0Anau1UUFpotl2YB2RYpKCMYBKJ
	eWtZTW0SN67Z3T26tH+RA4d+ZyynH4M/2rLm0w6NA8DAOLvhq6rUxKCTwapT/4vZeNba2RsCrc9
	ISCkwkvDGx6Jicb6iuGxueZIUlKP6BuzpQPs12eflUKxm/R9IrBc/NrBB1QDGIipUvF0/HA65kX
	YDttYq31L1yqeOfA5953aLkthRM8N+9uRd+GegiGQiEkNslQQsGAMqApFHC4I1bYIWAlewr/Eyb
	8E1FG7flU6/h8le46oAPjpIjgBurc1t0lBdvxTTIumdWX/aiY7o8um/8O+bDFvhy52QnjOFtNQC
	aFEodUhhEuB/5ZLhh5PSCRBnogUgNZuzB2xjEZR67ri9ylYeqFsuoKvzpl+ZxUIrwy8ZhmwB9FM
	A08TO5U2NCnVp28OACwlGgSG5L8X+DD9HKD9GwPQoEICEK3RINgcCu/XqKNUsuSoi3hDbBbOPY1
	tIdL+8sH/gjHkUxIYp1Q9koMeiWuJ5lmTbiN3JjVht1WuckKQJ8xeVlmoiCORsjASWr/Z3SxTyH
	G+8AoBoVnHXEyFnmRKlZX7qtsZdhnthDRgyX5EFR8HM5ItX0hSD3Xy4YZFaeKuKkHMgB1cBZXDX
	LqvnbtTmFsyM=
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr13378772eec.15.1798142278267;
        Thu, 24 Dec 2026 11:57:58 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm57340590eec.6.2026.12.24.11.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:57:57 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	co+49f83d0dba7b6c2e@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_tables: skip header dump on negative network offset
Date: Thu, 24 Dec 2026 12:57:53 -0700
Message-ID: <20261224195753.3825204-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

nf_trace_fill_pkt_info() derives the NFTA_TRACE_NETWORK_HEADER length from
nh_end - skb_network_offset(skb) and passes skb_network_offset() to
trace_fill_header() as the copy offset.  skb->network_header is a u16
offset from skb->head, so a device advertising more than 64k of
needed_headroom makes skb_reset_network_header() store a truncated offset
and skb_network_offset() turn negative.  The subtraction is unsigned, so
the negative offset inflates the length to the full
NFT_TRACETYPE_NETWORK_HSIZE instead of underflowing, and skb_copy_bits()
accepts the negative offset because it only bounds offset against
skb->len - len.  The attribute is then filled with never-written skb
headroom and broadcast to every NFNLGRP_NFTRACE listener in the
namespace.

Skip the packet-header attributes when the offset is negative, and clamp
nh_end against it so the remaining subtraction cannot wrap.  Return 0
rather than -1, which the caller treats as nla_put_failure.

A PoC triggers the leak on a stock latest upstream kernel.  The PoC
subscribes to NFNLGRP_NFTRACE and dumps the attribute, over a netkit
device with needed_headroom 65535 and a plain 36-byte datagram:

  NETWORK_HEADER[20]=4500ff78c3c3c3c340fdf4fe7f0000017f000001
  NETWORK_HEADER[40]=450000243be5400040fdd7e30a0909010a090902
                     8088ffff808380218088ffff408980218088ffff

The first line is a trace over lo, 20 bytes, correct.  The second is the
same datagram over netkit: 40 bytes, of which bytes 0..19 are the real
IPv4 header and bytes 20..39 are headroom the kernel never wrote -- here
two intact heap pointers, 0xffff888021808380 and 0xffff888021808940, from
a freed io_uring buffer table recycled into that block.

Cc: stable@vger.kernel.org
Fixes: 33d5a7b14bfd ("netfilter: nf_tables: extend tracing infrastructure")
Reported-by: co+49f83d0dba7b6c2e@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/netfilter/nf_tables_trace.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_tables_trace.c b/net/netfilter/nf_tables_trace.c
index d85b6a2fb43c..c65187475f85 100644
--- a/net/netfilter/nf_tables_trace.c
+++ b/net/netfilter/nf_tables_trace.c
@@ -145,8 +145,10 @@ static int nf_trace_fill_pkt_info(struct sk_buff *nlskb,
 	unsigned int len, nh_end;
 
 	nh_end = pkt->flags & NFT_PKTINFO_L4PROTO ? nft_thoff(pkt) : skb->len;
-	len = min_t(unsigned int, nh_end - skb_network_offset(skb),
-		    NFT_TRACETYPE_NETWORK_HSIZE);
+	if (off < 0 || nh_end < (unsigned int)off)
+		return 0;
+
+	len = min_t(unsigned int, nh_end - off, NFT_TRACETYPE_NETWORK_HSIZE);
 	if (trace_fill_header(nlskb, NFTA_TRACE_NETWORK_HEADER, skb, off, len))
 		return -1;
 
-- 
2.43.0

