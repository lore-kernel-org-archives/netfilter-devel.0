Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636034;
	b=jI467mrDX5rI+JGeA9JvNFBZ9BguGy3wWOKe3gUidx+GCOd6mCtzRpWERK4W8mAkVLkD
	 UKNgq0BV02v1iLb37LJMIxrvncaUU/Hj4zcf1fD7MFTETsTP86E7gTqhTw0G9sECyzuRh
	 LlLqclut/48JlnALtiehX8fY93/NPU9qOL+iNcq33Ih+k9kJEGg59YRpt19b3b73XyRvz
	 0LnCXeJYBIlRM32YT0EFuUDXzLnekCIIyl7uNWK7Nd/EEBJjNIpl2oUOL7II5GGsGrCd/
	 PZk5GiNDtpaHxF6FDXgJ5hDAxbjLXIvTAPKMtKWb4IgbV2H9eTq1kv+CBdEln66UOUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636034;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=RwfoWEEt0Fq6O3lN5mSfzcXKM2EzOE+wvUnqwF55C5I=;
	b=Mb5unCqaxgUKYNP4gtR63Qz6z4UPD57TEa6VPkdddojc6mT5dCV9TpdaAc0ndCj/6uUD
	 cHqg9oaIPFr96iBIx4ZeWSk/KIx8ZmHafuFsqb5vfSTXQjguM/nUtdaZcfg6Q/fKmhEdi
	 Fyd5F6nnfa8BxeaCtkEXy2E+CO2t7Woa2s4iQtOjfhkiHUYAgt/nOZ5c3KAW6irID9zYG
	 RFuvVj/igKGM9U964tojPfe50WlrlAglnclinH9/U2IYTMvu1j9pLovXbQjwNRkBDDg/I
	 Bby73nDC2Df6UDYOjgxQrND3ai7oSgmHPGRUkKmHr73IqcgEOuwTjFlYkyjOSJ14qvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="ze6/MQE2";
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3962460A2607;
	Mon,  7 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3962460A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ze6/MQE2
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jjcNt0PYzzFqZ2;
	Mon, 07 Dec 2026 10:33:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636030;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RwfoWEEt0Fq6O3lN5mSfzcXKM2EzOE+wvUnqwF55C5I=;
	b=ze6/MQE2Uf/JLHlwC4SfE2D+Lj/Pw1extfRPyvbIhefYeQmjaeQyCEEu1lhDhbMhiL2TlQ
	hbuBl9QtHaFHAaQ4DE//NrhqjUwbZM3J+MHxk97mmcjBU7usY7vr+HHPTKiN2XdCJ+LIvG
	KXxRT9IFS1neXSDO9efgrx91MJ226fj4ICd/605DnYIy7JqaqWMKGK0zEA4H2fms5GQO0U
	j63e4rg3gK/Wz1pV9xCMC8htr2thw3WMmqfv++Tpns2+K00iCondyDHLYf4nADAyu7on4R
	a8vXAOExYeULa/knLOwFOvr1LHV5WmszOpTFUbEyd5LLTFCdTXWShrZBwh70pQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org
Subject: [RFC net-next v3 11/15] net: ipxlat: add ICMP error and quoted-packet translation
Date: Mon,  7 Dec 2026 10:33:17 +0100
Message-ID: <c907435c0617b42f825d959a419242833e2dbc75.1796635693.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796635693.git.ralf@mandelbit.com>
References: <cover.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNt0PYzzFqZ2

Map ICMP error types, codes, pointers and MTUs, translate quoted inner
headers and checksums, and rebuild RFC 4884 quote, padding and extension
layouts in both directions.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/ipxlat/icmp_46.c | 488 +++++++++++++++++++++++++++++++++++++++++-
 net/ipxlat/icmp_64.c | 495 ++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 974 insertions(+), 9 deletions(-)

diff --git a/net/ipxlat/icmp_46.c b/net/ipxlat/icmp_46.c
index 8950262756fa..435b5006a36a 100644
--- a/net/ipxlat/icmp_46.c
+++ b/net/ipxlat/icmp_46.c
@@ -13,10 +13,50 @@
 
 #include <net/ip6_checksum.h>
 
+#include "address.h"
 #include "icmp.h"
 #include "packet.h"
+#include "translate_46.h"
 #include "transport.h"
 
+#define IPXLAT_ICMP4_PP_CODE_PTR 0
+#define IPXLAT_ICMP4_PP_CODE_BADLEN 2
+
+/* RFC 7915 Section 4.2, Figure 3 */
+static const u8 ipxlat_46_icmp_param_prob_map[] = {
+	0, 1, 4, 4, 0xff, 0xff, 0xff, 0xff, 7, 6,
+	0xff, 0xff, 8, 8, 8, 8, 24, 24, 24, 24,
+};
+
+/* RFC 1191 plateau table used when ICMPv4 FRAG_NEEDED reports MTU=0 */
+static const u16 ipxlat_46_mtu_plateaus[] = {
+	65535, 32000, 17914, 8166, 4352, 2002, 1492,
+};
+
+static u8 ipxlat_icmp4_get_param_ptr(const struct icmphdr *ic4)
+{
+	return ntohl(ic4->un.gateway) >> 24;
+}
+
+static int ipxlat_46_icmp_map_param_prob(const struct icmphdr *in,
+					 struct icmp6hdr *out)
+{
+	u8 ptr;
+
+	if (unlikely(in->code != IPXLAT_ICMP4_PP_CODE_PTR &&
+		     in->code != IPXLAT_ICMP4_PP_CODE_BADLEN))
+		return -EINVAL;
+
+	ptr = ipxlat_icmp4_get_param_ptr(in);
+	if (unlikely(ptr >= ARRAY_SIZE(ipxlat_46_icmp_param_prob_map) ||
+		     ipxlat_46_icmp_param_prob_map[ptr] == 0xff))
+		return -EINVAL;
+
+	out->icmp6_code = ICMPV6_HDR_FIELD;
+	out->icmp6_pointer = cpu_to_be32(ipxlat_46_icmp_param_prob_map[ptr]);
+	return 0;
+}
+
 /* RFC 7915 Section 4.2: only echo request and reply are translated, other
  * informational messages stay in their original family
  */
@@ -41,18 +81,155 @@ static int ipxlat_46_icmp_map_info_type_code(const struct icmphdr *in,
 	}
 }
 
+static __be32 ipxlat_46_compute_icmp_mtu6(unsigned int pkt_mtu,
+					  u16 tot_len_field)
+{
+	unsigned int i;
+	u32 mtu6;
+
+	/* RFC 7915 Section 4.2:
+	 * If the IPv4 router set the MTU field to zero, then the translator
+	 * MUST use the plateau values specified in RFC 1191 to determine a
+	 * likely path MTU and include that path MTU in the ICMPv6 packet.
+	 */
+	if (unlikely(pkt_mtu == 0)) {
+		for (i = 0; i < ARRAY_SIZE(ipxlat_46_mtu_plateaus); i++) {
+			if (ipxlat_46_mtu_plateaus[i] < tot_len_field) {
+				pkt_mtu = ipxlat_46_mtu_plateaus[i];
+				break;
+			}
+		}
+	}
+
+	/* The engine has no authoritative next-hop routes for the quoted flow.
+	 * Preserve the reported path information, adjust for the larger IPv6
+	 * header and enforce the IPv6 minimum MTU. The output path handles its
+	 * own route PMTU after translation.
+	 */
+	mtu6 = pkt_mtu + sizeof(struct ipv6hdr) - sizeof(struct iphdr);
+	if (mtu6 < IPV6_MIN_MTU)
+		mtu6 = IPV6_MIN_MTU;
+
+	return cpu_to_be32(mtu6);
+}
+
+static int ipxlat_46_build_icmp_dest_unreach(const struct icmphdr *in,
+					     struct icmp6hdr *out,
+					     const struct iphdr *inner4,
+					     bool *ie_forbidden)
+{
+	unsigned int inner4_tot_len, in_frag_mtu;
+
+	switch (in->code) {
+	case ICMP_NET_UNREACH:
+	case ICMP_HOST_UNREACH:
+	case ICMP_SR_FAILED:
+	case ICMP_NET_UNKNOWN:
+	case ICMP_HOST_UNKNOWN:
+	case ICMP_HOST_ISOLATED:
+	case ICMP_NET_UNR_TOS:
+	case ICMP_HOST_UNR_TOS:
+		out->icmp6_type = ICMPV6_DEST_UNREACH;
+		out->icmp6_code = ICMPV6_NOROUTE;
+		out->icmp6_unused = 0;
+		return 0;
+	case ICMP_PORT_UNREACH:
+		out->icmp6_type = ICMPV6_DEST_UNREACH;
+		out->icmp6_code = ICMPV6_PORT_UNREACH;
+		out->icmp6_unused = 0;
+		return 0;
+	case ICMP_NET_ANO:
+	case ICMP_HOST_ANO:
+	case ICMP_PKT_FILTERED:
+	case ICMP_PREC_CUTOFF:
+		out->icmp6_type = ICMPV6_DEST_UNREACH;
+		out->icmp6_code = ICMPV6_ADM_PROHIBITED;
+		out->icmp6_unused = 0;
+		return 0;
+	case ICMP_PROT_UNREACH:
+		out->icmp6_type = ICMPV6_PARAMPROB;
+		out->icmp6_code = ICMPV6_UNK_NEXTHDR;
+		out->icmp6_pointer =
+			cpu_to_be32(offsetof(struct ipv6hdr, nexthdr));
+		*ie_forbidden = true;
+		return 0;
+	case ICMP_FRAG_NEEDED:
+		out->icmp6_type = ICMPV6_PKT_TOOBIG;
+		out->icmp6_code = 0;
+		in_frag_mtu = be16_to_cpu(in->un.frag.mtu);
+		inner4_tot_len = be16_to_cpu(inner4->tot_len);
+		out->icmp6_mtu =
+			ipxlat_46_compute_icmp_mtu6(in_frag_mtu,
+						    inner4_tot_len);
+		*ie_forbidden = true;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int ipxlat_46_icmp_map_error_type_code(const struct icmphdr *in,
+					      struct icmp6hdr *out,
+					      const struct iphdr *inner4,
+					      bool *ie_forbidden)
+{
+	*ie_forbidden = false;
+
+	switch (in->type) {
+	case ICMP_DEST_UNREACH:
+		return ipxlat_46_build_icmp_dest_unreach(in, out, inner4,
+							 ie_forbidden);
+	case ICMP_TIME_EXCEEDED:
+		out->icmp6_type = ICMPV6_TIME_EXCEED;
+		out->icmp6_code = in->code;
+		out->icmp6_unused = 0;
+		return 0;
+	case ICMP_PARAMETERPROB:
+		out->icmp6_type = ICMPV6_PARAMPROB;
+		*ie_forbidden = true;
+		return ipxlat_46_icmp_map_param_prob(in, out);
+	default:
+		return -EINVAL;
+	}
+}
+
 int ipxlat_46_icmp_preflight(const struct ipxlat_config *cfg,
 			     struct sk_buff *skb, struct ipxlat_pktinfo *pi)
 {
 	const struct icmphdr *icmp4;
 	struct icmp6hdr mapped = {};
+	struct icmphdr inner_icmp4;
+	struct iphdr inner4;
+	bool ie_forbidden;
 	int err;
 
-	if (pi->is_icmp_err)
+	icmp4 = (const struct icmphdr *)(skb->data + pi->l4_off);
+	if (!pi->is_icmp_err) {
+		err = ipxlat_46_icmp_map_info_type_code(icmp4, &mapped);
+		return err ? -EOPNOTSUPP : 0;
+	}
+
+	/* quoted headers are not guaranteed to be naturally aligned */
+	memcpy(&inner4, skb->data + pi->inner_l3_off, sizeof(inner4));
+	err = ipxlat_46_icmp_map_error_type_code(icmp4, &mapped, &inner4,
+						 &ie_forbidden);
+	if (err)
 		return -EOPNOTSUPP;
 
-	icmp4 = (const struct icmphdr *)(skb->data + pi->l4_off);
-	err = ipxlat_46_icmp_map_info_type_code(icmp4, &mapped);
+	err = ipxlat_46_convert_endpoints(cfg, &inner4, false,
+					  &pi->inner_saddr6, &pi->inner_daddr6);
+	/* as for the outer header: unmapped or forbidden */
+	if (err)
+		return err;
+
+	if (pi->inner_l4_proto != IPPROTO_ICMP)
+		return 0;
+	if (!ipxlat_is_first_frag4(&inner4))
+		return 0;
+
+	memcpy(&inner_icmp4, skb->data + pi->inner_l4_off,
+	       sizeof(inner_icmp4));
+	err = ipxlat_46_icmp_map_info_type_code(&inner_icmp4, &mapped);
 	return err ? -EOPNOTSUPP : 0;
 }
 
@@ -101,10 +278,313 @@ static int ipxlat_46_icmp_info_outer(struct sk_buff *skb)
 	return 0;
 }
 
+struct ipxlat_46_quote {
+	struct iphdr ip4;
+	unsigned int l3_off;
+	unsigned int l4_off;
+	unsigned int l4_len;
+	unsigned int end;
+	bool is_frag;
+};
+
+static int ipxlat_46_icmp_inner_l3(struct sk_buff *skb,
+				   const struct ipxlat_pktinfo *pi,
+				   struct ipxlat_46_quote *quote,
+				   int *inner_delta)
+{
+	unsigned int inner_l3_payload, inner_l3_len, inner_tot_len;
+	unsigned int in_quote_end, in_quote_len;
+	unsigned int old_l4_off, new_l4_off;
+	struct ipv6hdr outer_ip6_copy;
+	struct ipv6hdr *inner_ip6;
+	int adjusted_quote_end;
+	struct frag_hdr *fh6;
+	u8 next_hdr;
+
+	/* inner header alignment is not guaranteed */
+	quote->l3_off = pi->inner_l3_off;
+	memcpy(&quote->ip4, skb->data + quote->l3_off, sizeof(quote->ip4));
+	inner_l3_len = quote->ip4.ihl << 2;
+	quote->is_frag = ip_is_fragment(&quote->ip4);
+	in_quote_len = icmp_hdr(skb)->un.reserved[1] << 2;
+	in_quote_end = in_quote_len ? pi->payload_off + in_quote_len :
+					    skb->len;
+
+	/* save outer IPv6 hdr because pull+push destroys that hdr region */
+	outer_ip6_copy = *ipv6_hdr(skb);
+
+	old_l4_off = quote->l3_off + inner_l3_len;
+	new_l4_off = quote->l3_off + sizeof(struct ipv6hdr) +
+		     (quote->is_frag ? sizeof(struct frag_hdr) : 0);
+	*inner_delta = (int)new_l4_off - (int)old_l4_off;
+	adjusted_quote_end = (int)in_quote_end + *inner_delta;
+	quote->end = adjusted_quote_end;
+
+	if (unlikely(skb_cow_head(skb, max_t(int, 0, *inner_delta))))
+		return -ENOMEM;
+
+	ipxlat_replace_l3(skb, old_l4_off, new_l4_off,
+			  skb_transport_offset(skb));
+
+	*ipv6_hdr(skb) = outer_ip6_copy;
+	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
+
+	inner_ip6 = (struct ipv6hdr *)(skb->data + quote->l3_off);
+	/* Use quoted IPv4 total-length, not skb->len: skb->len also includes
+	 * ICMP extension bytes at the end, which are not part of the quoted
+	 * inner IP datagram length.
+	 */
+	inner_tot_len = ntohs(quote->ip4.tot_len);
+	quote->l4_len = inner_tot_len - inner_l3_len;
+	quote->l4_off = new_l4_off;
+	quote->end = min(quote->end, quote->l4_off + quote->l4_len);
+	inner_l3_payload = inner_tot_len - inner_l3_len +
+			   (quote->is_frag ? sizeof(struct frag_hdr) : 0);
+	if (quote->is_frag)
+		next_hdr = NEXTHDR_FRAGMENT;
+	else
+		next_hdr = ipxlat_46_map_proto_to_nexthdr(quote->ip4.protocol);
+
+	ipxlat_46_build_l3_hdr(inner_ip6, &quote->ip4, inner_l3_payload,
+			       next_hdr, quote->ip4.ttl);
+
+	/* preflight already converted the quoted endpoints */
+	inner_ip6->saddr = pi->inner_saddr6;
+	inner_ip6->daddr = pi->inner_daddr6;
+
+	if (quote->is_frag) {
+		fh6 = (struct frag_hdr *)(inner_ip6 + 1);
+		ipxlat_46_build_frag_hdr(fh6, &quote->ip4, quote->ip4.protocol);
+	}
+
+	return 0;
+}
+
+static int ipxlat_46_icmp_inner_l4(struct sk_buff *skb,
+				   const struct ipxlat_46_quote *quote)
+{
+	struct icmp6hdr *inner_icmp6;
+	struct icmphdr inner_icmp4;
+	struct ipv6hdr *inner_ip6;
+	unsigned int write_end;
+	struct tcphdr *tcp;
+	struct udphdr *udp;
+	int err;
+
+	if (unlikely(!ipxlat_is_first_frag4(&quote->ip4)))
+		return 0;
+
+	inner_ip6 = (struct ipv6hdr *)(skb->data + quote->l3_off);
+	switch (quote->ip4.protocol) {
+	case IPPROTO_TCP:
+		/* Only the pseudo-header addresses change. If the quote reaches
+		 * the checksum field, the rest of the TCP message is not needed
+		 * for an incremental update.
+		 */
+		write_end = quote->l4_off + offsetof(struct tcphdr, check) +
+			    sizeof(tcp->check);
+		if (write_end > quote->end)
+			return 0;
+		if (unlikely(skb_ensure_writable(skb, write_end)))
+			return -ENOMEM;
+
+		inner_ip6 = (struct ipv6hdr *)(skb->data + quote->l3_off);
+		tcp = (struct tcphdr *)(skb->data + quote->l4_off);
+		tcp->check = ipxlat_46_update_l4_csum(tcp->check, &quote->ip4,
+						      inner_ip6);
+		return 0;
+	case IPPROTO_UDP:
+		write_end = quote->l4_off + sizeof(*udp);
+		if (unlikely(write_end > quote->end))
+			return -EINVAL;
+		if (unlikely(skb_ensure_writable(skb, write_end)))
+			return -ENOMEM;
+
+		inner_ip6 = (struct ipv6hdr *)(skb->data + quote->l3_off);
+		udp = (struct udphdr *)(skb->data + quote->l4_off);
+		if (!udp->check)
+			return 0;
+		udp->check = ipxlat_46_update_l4_csum(udp->check, &quote->ip4,
+						      inner_ip6);
+		if (!udp->check)
+			udp->check = CSUM_MANGLED_0;
+		return 0;
+	case IPPROTO_ICMP:
+		write_end = quote->l4_off + sizeof(inner_icmp4);
+		if (unlikely(write_end > quote->end))
+			return -EINVAL;
+		if (unlikely(skb_ensure_writable(skb, write_end)))
+			return -ENOMEM;
+
+		inner_ip6 = (struct ipv6hdr *)(skb->data + quote->l3_off);
+		/* inner header alignment is not guaranteed */
+		memcpy(&inner_icmp4, skb->data + quote->l4_off,
+		       sizeof(inner_icmp4));
+		inner_icmp6 = (struct icmp6hdr *)(skb->data + quote->l4_off);
+		err = ipxlat_46_icmp_map_info_type_code(&inner_icmp4,
+							inner_icmp6);
+		if (unlikely(err))
+			return err;
+		if (quote->is_frag) {
+			/* a first fragment contains enough bytes to map the
+			 * ICMP header, but not enough to rebuild its checksum
+			 * over the full datagram
+			 */
+			return 0;
+		}
+		inner_icmp6->icmp6_cksum =
+			ipxlat_46_icmp_info_csum(&inner_icmp4, inner_icmp6,
+						 inner_ip6, quote->l4_len);
+		return 0;
+	default:
+		return 0;
+	}
+}
+
+/* Adjust ICMP error quoted-datagram/extensions after inner 4->6 translation.
+ * The inner rewrite changes quoted datagram length; this helper recomputes
+ * RFC 4884 delimiter/padding, preserves extensions only when allowed, and
+ * enforces IPv6 minimum-MTU packet size constraints.
+ */
+static int ipxlat_46_icmp_squeeze_ext(struct sk_buff *skb,
+				      unsigned int icmp4_ipl, int inner_delta,
+				      bool ie_forbidden)
+{
+	unsigned int max_ext_len, out_quote_units = 0;
+	unsigned int packet_len_cap, payload_len;
+	struct ipxlat_icmp_layout layout = {};
+	int in_quote_len, err;
+	struct icmp6hdr *ic6;
+	struct ipv6hdr *iph6;
+
+	/* icmp4_ipl marks where quoted dgram ends and extension area starts */
+	if (likely(!icmp4_ipl))
+		goto finalize;
+
+	layout.hdr_len = skb_transport_offset(skb) + sizeof(struct icmp6hdr);
+	payload_len = skb->len - layout.hdr_len;
+	in_quote_len = (int)icmp4_ipl + inner_delta;
+	if (unlikely(in_quote_len < 0))
+		return -EINVAL;
+	layout.in_quote_len = in_quote_len;
+	if (unlikely(layout.in_quote_len > payload_len))
+		return -EINVAL;
+
+	if (likely(layout.in_quote_len == payload_len))
+		goto finalize;
+
+	layout.in_ext_len = payload_len - layout.in_quote_len;
+	max_ext_len = IPV6_MIN_MTU -
+		      (layout.hdr_len + ICMP_EXT_ORIG_DGRAM_MIN_LEN);
+
+	/* without room for the extensions, or for a type which cannot carry
+	 * them, keep only the quote, which the final trim caps
+	 */
+	if (unlikely(ie_forbidden || layout.in_ext_len > max_ext_len)) {
+		layout.out_quote_len = layout.in_quote_len;
+	} else {
+		packet_len_cap = min_t(unsigned int, skb->len, IPV6_MIN_MTU);
+		layout.out_quote_len =
+			round_down(packet_len_cap - layout.in_ext_len -
+				   layout.hdr_len,
+				   sizeof(u64));
+		layout.out_pad_len =
+			max_t(unsigned int, ICMP_EXT_ORIG_DGRAM_MIN_LEN,
+			      layout.out_quote_len) -
+			layout.out_quote_len;
+		layout.out_ext_len = layout.in_ext_len;
+		out_quote_units = (layout.out_quote_len +
+				      layout.out_pad_len) >> 3;
+	}
+
+	/* if no ext bytes are copied and no pad is written, relayout only
+	 * trims/updates lengths and does not require full data writability
+	 */
+	if (unlikely(layout.out_ext_len || layout.out_pad_len)) {
+		err = skb_ensure_writable(skb, skb->len);
+		if (unlikely(err))
+			return err;
+	}
+
+	err = ipxlat_icmp_relayout(skb, &layout);
+	if (unlikely(err))
+		return err;
+
+finalize:
+	/* only types which may carry extensions have an RFC 4884 length */
+	if (!ie_forbidden) {
+		ic6 = icmp6_hdr(skb);
+		ic6->icmp6_datagram_len = out_quote_units;
+	}
+
+	if (unlikely(skb->len > IPV6_MIN_MTU)) {
+		err = pskb_trim(skb, IPV6_MIN_MTU);
+		if (unlikely(err))
+			return err;
+	}
+
+	iph6 = ipv6_hdr(skb);
+	iph6->payload_len = htons(skb->len - sizeof(*iph6));
+	return 0;
+}
+
+/* Translate an ICMPv4 error into ICMPv6: rewrite the quoted datagram in place,
+ * map type, code and fields, and adjust the RFC 4884 layout before recomputing
+ * the outer checksum.
+ */
+static int ipxlat_46_icmp_error(struct sk_buff *skb,
+				const struct ipxlat_pktinfo *pi)
+{
+	const struct icmphdr icmp4 = *icmp_hdr(skb);
+	struct ipxlat_46_quote quote;
+	unsigned int l4_len, l4_off;
+	struct icmp6hdr *icmp6;
+	struct ipv6hdr *iph6;
+	int inner_delta, err;
+	bool ie_forbidden;
+
+	if (unlikely(!pi->is_icmp_err)) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
+
+	/* rewrite the quoted IP hdr, then repair transport data when present */
+	err = ipxlat_46_icmp_inner_l3(skb, pi, &quote, &inner_delta);
+	if (unlikely(err))
+		return err;
+	err = ipxlat_46_icmp_inner_l4(skb, &quote);
+	if (unlikely(err))
+		return err;
+
+	err = ipxlat_46_icmp_map_error_type_code(&icmp4, icmp6_hdr(skb),
+						 &quote.ip4, &ie_forbidden);
+	if (unlikely(err))
+		return err;
+
+	err = ipxlat_46_icmp_squeeze_ext(skb, icmp4.un.reserved[1] << 2,
+					 inner_delta, ie_forbidden);
+	if (unlikely(err))
+		return err;
+
+	/* error path rewrites quoted packet bytes/lengths, so use full
+	 * checksum recomputation instead of incremental update
+	 */
+	iph6 = ipv6_hdr(skb);
+	icmp6 = icmp6_hdr(skb);
+	l4_off = skb_transport_offset(skb);
+	l4_len = ipxlat_skb_l4_len(skb);
+	icmp6->icmp6_cksum = 0;
+	icmp6->icmp6_cksum = ipxlat_l4_csum_ipv6(&iph6->saddr, &iph6->daddr,
+						 skb, l4_off, l4_len,
+						IPPROTO_ICMPV6);
+	skb->ip_summed = CHECKSUM_NONE;
+	return 0;
+}
+
 int ipxlat_46_icmp(struct sk_buff *skb, const struct ipxlat_pktinfo *pi)
 {
 	if (unlikely(pi->is_icmp_err))
-		return -EINVAL;
+		return ipxlat_46_icmp_error(skb, pi);
 
 	return ipxlat_46_icmp_info_outer(skb);
 }
diff --git a/net/ipxlat/icmp_64.c b/net/ipxlat/icmp_64.c
index 27334ffd16d1..1e58d1df5376 100644
--- a/net/ipxlat/icmp_64.c
+++ b/net/ipxlat/icmp_64.c
@@ -12,11 +12,39 @@
  */
 
 #include <net/ip6_checksum.h>
+#include <net/route.h>
 
+#include "address.h"
 #include "icmp.h"
 #include "packet.h"
+#include "translate_64.h"
 #include "transport.h"
 
+#define IPXLAT_ICMP4_ERROR_MAX_LEN 576U
+
+/* RFC 7915 Section 5.2, Figure 4 */
+static const u8 ipxlat_64_icmp_param_prob_map[] = {
+	0, 1, 0xff, 0xff, 2, 2, 9, 8, 12, 12,
+	12, 12, 12, 12, 12, 12, 12, 12, 12, 12,
+	12, 12, 12, 12, 16, 16, 16, 16, 16, 16,
+	16, 16, 16, 16, 16, 16, 16, 16, 16, 16,
+};
+
+static int ipxlat_64_icmp_map_param_prob(u32 ptr6, u32 *ptr4)
+{
+	if (unlikely(ptr6 >= ARRAY_SIZE(ipxlat_64_icmp_param_prob_map) ||
+		     ipxlat_64_icmp_param_prob_map[ptr6] == 0xff))
+		return -EINVAL;
+
+	*ptr4 = ipxlat_64_icmp_param_prob_map[ptr6];
+	return 0;
+}
+
+static void ipxlat_icmp4_set_param_ptr(struct icmphdr *ic4, u8 ptr)
+{
+	ic4->un.gateway = htonl((u32)ptr << 24);
+}
+
 /* RFC 7915 Section 5.2: only echo request and reply are translated, other
  * informational messages such as Neighbor Discovery stay in IPv6
  */
@@ -41,6 +69,79 @@ static int ipxlat_64_icmp_map_info_type_code(const struct icmp6hdr *in,
 	}
 }
 
+static int ipxlat_64_icmp_map_error_type_code(const struct icmp6hdr *in,
+					      struct icmphdr *out,
+					      bool *ie_forbidden)
+{
+	const u32 header_delta = sizeof(struct ipv6hdr) - sizeof(struct iphdr);
+	u32 mtu4, mtu6, ptr6, ptr4;
+
+	*ie_forbidden = false;
+
+	switch (in->icmp6_type) {
+	case ICMPV6_DEST_UNREACH:
+		out->type = ICMP_DEST_UNREACH;
+		switch (in->icmp6_code) {
+		case ICMPV6_NOROUTE:
+		case ICMPV6_NOT_NEIGHBOUR:
+		case ICMPV6_ADDR_UNREACH:
+			out->code = ICMP_HOST_UNREACH;
+			break;
+		case ICMPV6_ADM_PROHIBITED:
+			out->code = ICMP_HOST_ANO;
+			break;
+		case ICMPV6_PORT_UNREACH:
+			out->code = ICMP_PORT_UNREACH;
+			break;
+		default:
+			return -EINVAL;
+		}
+		out->un.gateway = 0;
+		return 0;
+	case ICMPV6_TIME_EXCEED:
+		out->type = ICMP_TIME_EXCEEDED;
+		out->code = in->icmp6_code;
+		out->un.gateway = 0;
+		return 0;
+	case ICMPV6_PKT_TOOBIG:
+		out->type = ICMP_DEST_UNREACH;
+		out->code = ICMP_FRAG_NEEDED;
+		out->un.frag.__unused = 0;
+		/* The engine has no authoritative next-hop routes for the
+		 * quoted flow so we preserve the received path information and
+		 * adjust it for the smaller IPv4 header. The output path
+		 * handles its own route PMTU.
+		 */
+		mtu6 = be32_to_cpu(in->icmp6_mtu);
+		mtu4 = mtu6 > header_delta ? mtu6 - header_delta : 0;
+		out->un.frag.mtu = cpu_to_be16(min_t(u32, mtu4, IP_MAX_MTU));
+		*ie_forbidden = true;
+		return 0;
+	case ICMPV6_PARAMPROB:
+		ptr6 = be32_to_cpu(in->icmp6_dataun.un_data32[0]);
+		switch (in->icmp6_code) {
+		case ICMPV6_HDR_FIELD:
+			out->type = ICMP_PARAMETERPROB;
+			out->code = 0;
+			if (ipxlat_64_icmp_map_param_prob(ptr6, &ptr4))
+				return -EINVAL;
+			ipxlat_icmp4_set_param_ptr(out, ptr4);
+			break;
+		case ICMPV6_UNK_NEXTHDR:
+			out->type = ICMP_DEST_UNREACH;
+			out->code = ICMP_PROT_UNREACH;
+			out->un.gateway = 0;
+			break;
+		default:
+			return -EINVAL;
+		}
+		*ie_forbidden = true;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
 static __sum16 ipxlat_64_icmp_info_csum(const struct icmp6hdr *in,
 					const struct icmphdr *out,
 					const struct ipv6hdr *in_ip6,
@@ -94,23 +195,407 @@ static int ipxlat_64_icmp_info_outer(struct sk_buff *skb,
 int ipxlat_64_icmp_preflight(const struct ipxlat_config *cfg,
 			     struct sk_buff *skb, struct ipxlat_pktinfo *pi)
 {
-	const struct icmp6hdr *icmp6;
+	unsigned int inner_datagram_len, inner_l3_len, inner_payload_len;
+	const struct icmp6hdr *icmp6 =
+		(const struct icmp6hdr *)(skb->data + pi->l4_off);
+	struct frag_hdr inner_fragh;
+	struct icmp6hdr inner_icmp6;
 	struct icmphdr mapped = {};
+	struct ipv6hdr inner6;
+	bool ie_forbidden;
 	int err;
 
-	if (pi->is_icmp_err)
+	if (!pi->is_icmp_err) {
+		err = ipxlat_64_icmp_map_info_type_code(icmp6, &mapped);
+		return err ? -EOPNOTSUPP : 0;
+	}
+
+	err = ipxlat_64_icmp_map_error_type_code(icmp6, &mapped, &ie_forbidden);
+	if (err)
 		return -EOPNOTSUPP;
 
-	icmp6 = (const struct icmp6hdr *)(skb->data + pi->l4_off);
-	err = ipxlat_64_icmp_map_info_type_code(icmp6, &mapped);
+	/* quoted headers are not guaranteed to be naturally aligned */
+	memcpy(&inner6, skb->data + pi->inner_l3_off, sizeof(inner6));
+	inner_l3_len = pi->inner_l4_off - pi->inner_l3_off;
+	inner_payload_len = ntohs(inner6.payload_len);
+	inner_datagram_len = sizeof(inner6) + inner_payload_len;
+	if (unlikely(inner_l3_len > inner_datagram_len))
+		return -EINVAL;
+
+	if (inner_datagram_len - inner_l3_len + sizeof(struct iphdr) >
+	    IP_MAX_MTU)
+		return -EOPNOTSUPP;
+
+	err = ipxlat_64_convert_endpoints(cfg, &inner6, false,
+					  &pi->inner_saddr4, &pi->inner_daddr4);
+	/* as for the outer header: unmapped or forbidden */
+	if (err)
+		return err;
+
+	if (pi->inner_l4_proto != NEXTHDR_ICMP)
+		return 0;
+
+	if (pi->inner_fragh_off) {
+		memcpy(&inner_fragh, skb->data + pi->inner_fragh_off,
+		       sizeof(inner_fragh));
+		if (!ipxlat_is_first_frag6(&inner_fragh))
+			return 0;
+	}
+
+	memcpy(&inner_icmp6, skb->data + pi->inner_l4_off,
+	       sizeof(inner_icmp6));
+	err = ipxlat_64_icmp_map_info_type_code(&inner_icmp6, &mapped);
 	return err ? -EOPNOTSUPP : 0;
 }
 
+struct ipxlat_64_quote {
+	struct ipv6hdr ip6;
+	struct frag_hdr frag6;
+	unsigned int l3_off;
+	unsigned int l4_off;
+	unsigned int l4_len;
+	unsigned int end;
+	u16 frag_offset;
+	bool has_frag_hdr;
+	bool more_fragments;
+	bool has_l4;
+	bool l4_len_known;
+};
+
+static void ipxlat_64_icmp_inner_frag(const struct sk_buff *skb,
+				      const struct ipxlat_pktinfo *pi,
+				      struct ipxlat_64_quote *quote)
+{
+	quote->has_frag_hdr = !!pi->inner_fragh_off;
+	quote->more_fragments = false;
+	quote->frag_offset = 0;
+	quote->has_l4 = true;
+	quote->l4_len_known = true;
+	if (!quote->has_frag_hdr)
+		return;
+
+	memcpy(&quote->frag6, skb->data + pi->inner_fragh_off,
+	       sizeof(quote->frag6));
+	quote->frag_offset = ipxlat_get_frag6_offset(&quote->frag6);
+	quote->more_fragments = !!(be16_to_cpu(quote->frag6.frag_off) & IP6_MF);
+	/* An atomic fragment has offset zero and M clear, so its L4 header and
+	 * complete length are available. A first real fragment exposes L4 but
+	 * not the complete length; later fragments expose neither.
+	 */
+	quote->has_l4 = !quote->frag_offset;
+	quote->l4_len_known = quote->has_l4 && !quote->more_fragments;
+}
+
+static int ipxlat_64_icmp_inner_l3(struct net *net, struct sk_buff *skb,
+				   const struct ipxlat_pktinfo *pi,
+				   struct ipxlat_64_quote *quote,
+				   int *inner_delta)
+{
+	unsigned int inner_datagram_len, inner_l3_len, inner_tot_len;
+	unsigned int inner_payload_len, in_quote_end, in_quote_len;
+	unsigned int new_l4_off, old_l4_off;
+	const struct iphdr outer4_copy = *ip_hdr(skb);
+	struct iphdr *inner4;
+	u8 inner_l4_proto;
+	__be16 frag_off4;
+	bool df;
+	int adjusted_quote_end;
+
+	quote->l3_off = pi->inner_l3_off;
+	old_l4_off = pi->inner_l4_off;
+	inner_l3_len = old_l4_off - quote->l3_off;
+
+	inner_l4_proto = ipxlat_64_map_nexthdr_to_proto(pi->inner_l4_proto);
+
+	/* inner header alignment is not guaranteed */
+	memcpy(&quote->ip6, skb->data + quote->l3_off, sizeof(quote->ip6));
+	in_quote_len = icmp6_hdr(skb)->icmp6_datagram_len << 3;
+	in_quote_end = in_quote_len ? pi->payload_off + in_quote_len :
+					   skb->len;
+
+	/* the quoted IPv6 length is the full datagram length, not the number
+	 * of bytes present in this ICMP quote
+	 */
+	inner_payload_len = ntohs(quote->ip6.payload_len);
+	inner_datagram_len = sizeof(quote->ip6) + inner_payload_len;
+	/* preflight already bounded both lengths */
+	inner_tot_len = inner_datagram_len - inner_l3_len +
+			sizeof(struct iphdr);
+	quote->l4_len = inner_tot_len - sizeof(struct iphdr);
+	ipxlat_64_icmp_inner_frag(skb, pi, quote);
+
+	new_l4_off = quote->l3_off + sizeof(struct iphdr);
+	*inner_delta = (int)new_l4_off - (int)old_l4_off;
+	adjusted_quote_end = (int)in_quote_end + *inner_delta;
+	quote->end = adjusted_quote_end;
+	quote->end = min(quote->end, quote->l3_off + inner_tot_len);
+	quote->l4_off = new_l4_off;
+
+	/* unlike 46, inner 6->4 always shrinks quoted L3 size, but the
+	 * headers up to the quoted transport header are rewritten in place
+	 */
+	if (unlikely(skb_ensure_writable(skb, old_l4_off)))
+		return -ENOMEM;
+	ipxlat_replace_l3(skb, old_l4_off, new_l4_off,
+			  skb_transport_offset(skb));
+
+	*ip_hdr(skb) = outer4_copy;
+
+	inner4 = (struct iphdr *)(skb->data + quote->l3_off);
+	/* RFC 7915 Section 5.1 */
+	if (likely(!quote->has_frag_hdr)) {
+		df = ipxlat_64_should_set_df(inner_tot_len);
+		frag_off4 = ipxlat_64_encode_frag_off(df, false, 0);
+	} else {
+		frag_off4 = ipxlat_64_encode_frag_off(false,
+						      quote->more_fragments,
+						      quote->frag_offset);
+	}
+
+	ipxlat_64_build_l3_hdr(net, inner4, &quote->ip6, inner_tot_len,
+			       frag_off4, inner_l4_proto, pi->inner_saddr4,
+			       pi->inner_daddr4, quote->ip6.hop_limit,
+			       quote->has_frag_hdr ? &quote->frag6 : NULL, 1);
+
+	return 0;
+}
+
+static int ipxlat_64_icmp_inner_l4(struct sk_buff *skb,
+				   const struct ipxlat_64_quote *quote)
+{
+	struct icmp6hdr inner_icmp6;
+	struct icmphdr *inner_icmp4;
+	unsigned int write_end;
+	struct iphdr *inner4;
+	struct tcphdr *tcp;
+	struct udphdr *udp;
+	int err;
+
+	if (unlikely(!quote->has_l4))
+		return 0;
+
+	inner4 = (struct iphdr *)(skb->data + quote->l3_off);
+	switch (inner4->protocol) {
+	case IPPROTO_TCP:
+		/* Only the pseudo-header addresses change. If the quote reaches
+		 * the checksum field, the rest of the TCP message is not needed
+		 * for an incremental update.
+		 */
+		write_end = quote->l4_off + offsetof(struct tcphdr, check) +
+			    sizeof(tcp->check);
+		if (write_end > quote->end)
+			return 0;
+		if (unlikely(skb_ensure_writable(skb, write_end)))
+			return -ENOMEM;
+
+		inner4 = (struct iphdr *)(skb->data + quote->l3_off);
+		tcp = (struct tcphdr *)(skb->data + quote->l4_off);
+		tcp->check = ipxlat_64_update_l4_csum(tcp->check, &quote->ip6,
+						      inner4);
+		return 0;
+	case IPPROTO_UDP:
+		write_end = quote->l4_off + sizeof(*udp);
+		if (unlikely(write_end > quote->end))
+			return -EINVAL;
+		if (unlikely(skb_ensure_writable(skb, write_end)))
+			return -ENOMEM;
+
+		inner4 = (struct iphdr *)(skb->data + quote->l3_off);
+		udp = (struct udphdr *)(skb->data + quote->l4_off);
+		if (!udp->check)
+			return 0;
+		udp->check = ipxlat_64_update_l4_csum(udp->check, &quote->ip6,
+						      inner4);
+		if (!udp->check)
+			udp->check = CSUM_MANGLED_0;
+		return 0;
+	case IPPROTO_ICMP:
+		write_end = quote->l4_off + sizeof(inner_icmp6);
+		if (unlikely(write_end > quote->end))
+			return -EINVAL;
+		if (unlikely(skb_ensure_writable(skb, write_end)))
+			return -ENOMEM;
+
+		inner4 = (struct iphdr *)(skb->data + quote->l3_off);
+		/* inner header alignment is not guaranteed */
+		memcpy(&inner_icmp6, skb->data + quote->l4_off,
+		       sizeof(inner_icmp6));
+		inner_icmp4 = (struct icmphdr *)(skb->data + quote->l4_off);
+		err = ipxlat_64_icmp_map_info_type_code(&inner_icmp6,
+							inner_icmp4);
+		if (unlikely(err))
+			return err;
+		if (!quote->l4_len_known) {
+			/* a first fragment contains enough bytes to map the
+			 * ICMP header, but not enough to rebuild its checksum
+			 * over the full datagram
+			 */
+			return 0;
+		}
+		inner_icmp4->checksum =
+			ipxlat_64_icmp_info_csum(&inner_icmp6, inner_icmp4,
+						 &quote->ip6, quote->l4_len);
+		return 0;
+	default:
+		return 0;
+	}
+}
+
+/* Rebuild ICMPv4 quoted-datagram/extensions after inner 6->4 translation.
+ *
+ * The inner rewrite changes the quoted datagram length. This helper updates
+ * the RFC 4884 delimiter/padding and extension bytes, then enforces the IPv4
+ * ICMP error size cap. As in 4->6, types which cannot carry extensions keep
+ * their header fields and only have their payload relaid out or trimmed.
+ */
+static int ipxlat_64_icmp_squeeze_ext(struct sk_buff *skb,
+				      unsigned int icmp6_ipl, int inner_delta,
+				      bool ie_forbidden)
+{
+	struct ipxlat_icmp_layout layout = {};
+	unsigned int max_ext_len, out_quote_units = 0;
+	unsigned int packet_len_cap, payload_len;
+	unsigned int new_tot_len;
+	int in_quote_len, err;
+	struct icmphdr *ic4;
+	struct iphdr *iph4;
+
+	if (likely(!icmp6_ipl))
+		goto finalize;
+
+	layout.hdr_len = skb_transport_offset(skb) + sizeof(struct icmphdr);
+	payload_len = skb->len - layout.hdr_len;
+	in_quote_len = (int)icmp6_ipl + inner_delta;
+	if (unlikely(in_quote_len < 0))
+		return -EINVAL;
+	layout.in_quote_len = in_quote_len;
+	if (unlikely(layout.in_quote_len > payload_len))
+		return -EINVAL;
+
+	if (likely(layout.in_quote_len == payload_len))
+		goto finalize;
+
+	layout.in_ext_len = payload_len - layout.in_quote_len;
+	max_ext_len = IPXLAT_ICMP4_ERROR_MAX_LEN -
+		      (layout.hdr_len + ICMP_EXT_ORIG_DGRAM_MIN_LEN);
+
+	/* without room for the extensions, or for a type which cannot carry
+	 * them, keep only the quote, which the final trim caps
+	 */
+	if (unlikely(ie_forbidden || layout.in_ext_len > max_ext_len)) {
+		layout.out_quote_len = layout.in_quote_len;
+	} else {
+		packet_len_cap = min_t(unsigned int, skb->len,
+				       IPXLAT_ICMP4_ERROR_MAX_LEN);
+		layout.out_quote_len =
+			round_down(packet_len_cap - layout.in_ext_len -
+				   layout.hdr_len,
+				   sizeof(u32));
+		layout.out_pad_len =
+			max_t(unsigned int, ICMP_EXT_ORIG_DGRAM_MIN_LEN,
+			      layout.out_quote_len) -
+			layout.out_quote_len;
+		layout.out_ext_len = layout.in_ext_len;
+		/* RFC 4884 field is in 32-bit units for ICMPv4 errors */
+		out_quote_units = (layout.out_quote_len +
+				      layout.out_pad_len) >> 2;
+	}
+
+	/* if no extension bytes are copied and no pad is written, relayout
+	 * only trims/updates lengths and doesn't require full data writability
+	 */
+	if (unlikely(layout.out_ext_len || layout.out_pad_len)) {
+		err = skb_ensure_writable(skb, skb->len);
+		if (unlikely(err))
+			return err;
+	}
+
+	err = ipxlat_icmp_relayout(skb, &layout);
+	if (unlikely(err))
+		return err;
+
+finalize:
+	if (!ie_forbidden) {
+		ic4 = icmp_hdr(skb);
+		ic4->un.reserved[1] = out_quote_units;
+	}
+
+	if (unlikely(skb->len > IPXLAT_ICMP4_ERROR_MAX_LEN)) {
+		err = pskb_trim(skb, IPXLAT_ICMP4_ERROR_MAX_LEN);
+		if (unlikely(err))
+			return err;
+	}
+
+	iph4 = ip_hdr(skb);
+	new_tot_len = skb->len;
+	if (unlikely(be16_to_cpu(iph4->tot_len) != new_tot_len)) {
+		iph4->tot_len = cpu_to_be16(new_tot_len);
+		/* an ICMPv4 error never exceeds 576 bytes, below the size at
+		 * which translation sets DF
+		 */
+		iph4->frag_off &= cpu_to_be16(~IP_DF);
+		iph4->check = 0;
+		iph4->check = ip_fast_csum(iph4, iph4->ihl);
+	}
+
+	return 0;
+}
+
+/* Translate an ICMPv6 error into ICMPv4: rewrite the quoted datagram in place,
+ * map type, code and fields, and adjust the RFC 4884 layout before recomputing
+ * the outer checksum.
+ */
+static int ipxlat_64_icmp_error(struct net *net, struct sk_buff *skb,
+				const struct ipxlat_pktinfo *pi)
+{
+	const struct icmp6hdr ic6 = *icmp6_hdr(skb);
+	unsigned int icmp6_ipl, l4_len, l4_off;
+	struct ipxlat_64_quote quote;
+	int inner_delta, err;
+	struct icmphdr *ic4;
+	bool ie_forbidden;
+
+	if (unlikely(!pi->is_icmp_err)) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
+
+	/* rewrite the quoted IP hdr, then repair transport data when present */
+	err = ipxlat_64_icmp_inner_l3(net, skb, pi, &quote, &inner_delta);
+	if (unlikely(err))
+		return err;
+	err = ipxlat_64_icmp_inner_l4(skb, &quote);
+	if (unlikely(err))
+		return err;
+
+	/* build outer ICMPv4 error header after inner relayout */
+	ic4 = icmp_hdr(skb);
+	err = ipxlat_64_icmp_map_error_type_code(&ic6, ic4, &ie_forbidden);
+	if (unlikely(err))
+		return err;
+
+	icmp6_ipl = ic6.icmp6_datagram_len << 3;
+	err = ipxlat_64_icmp_squeeze_ext(skb, icmp6_ipl, inner_delta,
+					 ie_forbidden);
+	if (unlikely(err))
+		return err;
+
+	/* relayout may reallocate the skb, so reload the header pointer */
+	ic4 = icmp_hdr(skb);
+	/* recompute whole ICMPv4 checksum after error-path relayout */
+	l4_off = skb_transport_offset(skb);
+	l4_len = ipxlat_skb_l4_len(skb);
+	ic4->checksum = 0;
+	ic4->checksum = csum_fold(skb_checksum(skb, l4_off, l4_len, 0));
+	skb->ip_summed = CHECKSUM_NONE;
+	return 0;
+}
+
 int ipxlat_64_icmp(struct net *net, struct sk_buff *skb,
 		   const struct ipxlat_pktinfo *pi, const struct ipv6hdr *in6)
 {
 	if (unlikely(pi->is_icmp_err))
-		return -EINVAL;
+		return ipxlat_64_icmp_error(net, skb, pi);
 
 	return ipxlat_64_icmp_info_outer(skb, in6);
 }
-- 
2.56.1

