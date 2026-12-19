Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679850;
	b=Vq1qTlfWoArfKI2LcUfbBr2OUB8gDNRg9s8puRCfoduSUwDyQ6JF98Zeb944plsWOw2A
	 Y5WMV4rQh1o+SmsYtTjFhpfBz61lrllIOULZIOcPVN1pVdeFZqu1tIqBl6v5C1tOlpjHz
	 L94lnbzbahK1UxK5QUjFTVSDynn/VouidnXBcwRYNZH0u/UHooy6HPASxov6NhsZeakPv
	 hkVnbw4HWg8cLd7MAgEw0yqMncZZrXi5+72xz0QpAEsL3q+pkM8zl2VIx4ljyw8vTcKht
	 dJseM5kJfhFmx+kNg+vjFYPKjx63Zp61WnfeqagRnofrhlysSPRxdWeE+BKTCv70UFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
	b=45HpBFHrvdSTvG2zQby5+10mfMwVhfyyEHIPrYcRaOknHyCrlbEr/iyErYA0Xe5zLTHK
	 kKbWRTgI89c0uAplvWWdB2zYjrFTCId5f2td5yXy4KmgmElZHtxXbg8vaZ20b4HkLlUTP
	 Won4eTeCDmwbBSZZ5YYYCFaV3PX6hvIiIr+m1rb+LS0YT9ET8fLlJPaJIL/ZVyhogUTcg
	 Rta3qh0Ma/BnNkcRx2AeFafqN01oHd/HJp3xNby/NcmCoBKTHxotRjUdiwDAKbyZo0C3K
	 et7sWrFcWBOe8/BL8Q6m4OylcMvW0EWom+J3yRiL4HW40HhoVfix61rsZQYRmSjTfIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="x/jxODQq";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1E9606A680
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 11:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1E9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x/jxODQq
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso119209166b.3
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 03:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679848; x=1798284648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
        b=x/jxODQqNRygU1fdtZWZhjqmoYeJzFZm5qYKDyhGVUcJOMsb6E++Ok5a8Y0UvvBA0a
         L2BWwME/onMNJYqX9qkO65ovSFNngyW8Lvdyjw3xiyIKD9oc3i1A6A7cPAh0ekTS0hxA
         kV2AkrYPhHn3b6JAmZbd4NoYL8e2XdaMUlnzNjgoVsh1R6EZhxjY/k0IXv2sUcNpJPww
         LVWNye0EgIuZk83yr11b1y6mWUHjL9V4szrFEGo9aotly9vaSFFtFV4jld/3U9Excv4c
         7qfsYEPXAK/3+hKN0xqz0JH+/TOatS9FIowcMnt5tB0u/9xDLhsSW1vNaQwIrIIbz0Z8
         2a3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679848; x=1798284648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKfoZ/JohywIFE2ThJEaw6KoWuaPedMItUlEjSeS+yA=;
        b=luZoJA5doj3BsjINhcvDiLQxTBhdfDMQ91i1pX0tblKR6jti29z3Z0R0ad6v76P8vw
         T9af1O5j4tfd49vv9gWXhthnsSglsgyAwPOLSeRbIDJ5LDSfPqTC3Sm1DwkclwsmtlFF
         2roxfKoSn/bF/RnNjHhIqfHw/Qrsc8sCUgO+lBw6sTXUJn27SOrCEE8aFmLZ6PTWudOY
         B2MF01RnqxgP5n9d6yGFrNEKQTGK3xRtTZ6ulxlXMSVBKELD18av4SGvp63P3Oa4uGk6
         xilf+OTymd6koGCpA+7502nbD8o2WnC4jSeNBIi1brKjbPk8ankfNGLphNAK7r/0rNms
         pjnA==
X-Gm-Message-State: AB4q+uGkvJoWoSvsEy8laZOQLuaCs6TqqI8hHvqXRuH27g3KAXCAA0I4
	pelfESk1jP+RRA2ylIUxweFVhfMeKxm0M/4teyjHeggbSFthLVMt6RjR/6b6MwTI2xFwgfdrPlI
	fZy4IrBl3
X-Gm-Gg: AZFdTZfW3GBc09SayKfJHu+VDfkAYIiksIgzz6SRh4xAf/EH6D2jLUpnXCaU84UCyfF
	Px3VOgwVLaC5/M3SfLqUYQmKSOywR94c4sXjVYmvFykKSwpahmVlzhoP4nduX5DW/gSrYVFCAv7
	m7eHAtsiH49UxAJwG8/oVNQoey+QWvxAqLGQBvabQ/j0TQFCmxvtfTW0iGwAR/WQNir76grzRcr
	oQRdoP342E4FdIYj7FA3UCE9V9QQAtm0z6VADs6/hLCaARf2v5FFO0RSBts28LcMhFTFCSyVsuf
	SVv/ZEMWkoqy2C/r1cQvMwvWh3ROO1khltgBi31mxNYGJTp8bSc4xMlwdSLWQ1DZe/sbJjs/dnX
	aR5FHKfBjqgV+DIYd7MmhNLk46UuOIDN66QrkqM41PI2Mv1YgKRG4S6QQB8Lck3wjPtet2xEujq
	BwhCkUTXBN8AH7Mvm/4HlHKM98OGUXEkI5sDI7in3IYt+7U1Tla5zU9H1HhhI5pnLfjkYyyd7iX
	ix+S0khsmVJ3CKlFCf26KWgGPy7eq6BGkY99fEWtpgk+U0fJjiiRXBJrJYvGQA6SLmHt27sZULU
	mS6v5NtYTcickttnECEBcZcNIY3rLqWNIS4FOWBpS0GTRbASkMEvdKwCwthZsItcwC+MK5tPfB4
	qjDSfZQ+qg6ScTBEB1Vul2sSNk+QYtuX6B3JlkpMx7JWTgQO2Bm6VXe0UnvvDxtVWvxZAbQ0mZn
	LG+Fpgi6kPI8weQoH8t8AjOw7O7OrDUfHfxRlaQqhN37qNe2AMS0vQKlrDuJMuW/13bDKs8RQEC
	9CZiaC03efBI8xN9mmZt7JQqsbCWLBT5njLolLvd/l/Qs/ob2xpxrFLzKJb4YHtM8eYZfRwtz44
	80KNSutCrxrRHepbbUgm7gFK2XdgE4xQ0NIQaKNkyi4l1+Olrt7fWuM=
X-Received: by 2002:a17:907:86a0:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c599c693a9emr62829566b.22.1797679847953;
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 3/4] netfilter: flowtable: check the pvid of a port that keeps the bridge vlan
Date: Sat, 19 Dec 2026 12:30:40 +0100
Message-ID: <20261219113041.2591059-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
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

With the address on a vlan filtering bridge itself, the forward path
takes the bridge PVID and reports a port that sends that VLAN untagged
as DEV_PATH_BR_VLAN_KEEP: the flow carries no VLAN. An untagged frame
from the port belongs to the PVID of the port in the bridge, and it
reaches the bridge device untagged only if the bridge has that VLAN
untagged as well. If it does not, the frame still matches the flow and
is routed with the flow's route and NAT, out of the VLAN it came from.

KEEP is also what a bridge without VLAN filtering reports, and what a
port reports that sends the VLAN of a VLAN device on the bridge tagged.
In both the frames from the port carry what the flow expects; the second
is the case where the last VLAN of the flow is the bridge VLAN. For a
port that sends the VLAN untagged, require the bridge itself to have the
PVID of the port as an untagged VLAN. When that is not the bridge PVID,
the forward path still looks the host up in the bridge PVID, so the flow
exists only when the bridge knows the host there, from a static entry or
from tagged frames.

Fixes: e990cef6516d ("netfilter: flowtable: add bridge vlan filtering support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/nf_flow_table_path.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 699cfa3441cc3..82ba8f0bdd5cb 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -120,6 +120,33 @@ static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
 	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
 }
 
+/* A port keeps the vlan of a vlan device on the bridge, which it sends
+ * tagged, or the bridge pvid, which it sends untagged. In the second case it
+ * takes an untagged frame into its own pvid, and the frame reaches the bridge
+ * untagged, as the flow expects, only if the bridge has that vlan untagged.
+ */
+static bool nft_dev_br_keep_untagged(const struct net_device_path_stack *stack,
+				     const struct nft_forward_info *info,
+				     int i)
+{
+	const struct net_device_path *path = &stack->path[i];
+	struct bridge_vlan_info vinfo;
+	u16 pvid;
+
+	if (info->num_encaps &&
+	    info->encap[info->num_encaps - 1].id == path->bridge.vlan_id &&
+	    info->encap[info->num_encaps - 1].proto == path->bridge.vlan_proto)
+		return true;
+
+	if (i + 1 >= stack->num_paths ||
+	    br_vlan_get_pvid_rcu(stack->path[i + 1].dev, &pvid) ||
+	    br_vlan_get_info_rcu(path->dev, pvid, &vinfo))
+		return false;
+
+	return (vinfo.flags & BRIDGE_VLAN_INFO_BRENTRY) &&
+	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -196,6 +223,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->num_encaps--;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				if (br_vlan_enabled(path->dev) &&
+				    !nft_dev_br_keep_untagged(stack, info, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-- 
2.53.0

