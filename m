Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277645;
	b=mwUqCaonqCr0sMSz8zE10D7yOUlY3gP4O+ZxxXMxIt/bLZL8TdXAcTCqpLTwCuGs2H77
	 R+ig4bD7r9g8go5xtAYE3qwXnLD8V/umjDzdTQx0jbkqqq6PBiG0y+h0f7r8FS4JrAMYn
	 shU/dLsFGwqiLKTe3ZgAlLufh/UVcpEGeERHCHSCG5OCNU2d68OI6Oa92FlrL27Z/k0f1
	 LXTM2j5eNmB0EDr/9U2InJo8UXV2mCR1vtOVhBq5VV4NJnDH1DkpkmSeHrj/FUcDg6Fl3
	 9XDfFi/GYCWNOLgLZOTgSPyDAHkOv2Ps3Jk1RX3Ozsktl1KG6or4rkpjzy8d4F6Og0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277645;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DgUlpMDl/oSlENhRFJbvTIRDf1jTzjkUVoKO6xczNko=;
	b=KFiU+4D2R8SHQJY7iRlIJJpBEj1IrlA7s7qzVhGb02KCIZ8B+1jvxESLQHPQ+gl+rNLj
	 qu1Q9mu1gv3Zxp2+B8atyIcLP+Z9qFiOJkvtot5wUeADsag2AlmqGBx0VebEQPm6ULAeE
	 7GYkMm2wcRCxuUqrFyouIeyuoBDaB6zPtZXIpPZUa3wtrL1XFWh5GNfIcyRcvYwqyn3+X
	 wHtH3IsX2qLgJfRuGHG3F3YKqUYUZsEgrrcTumd+2FK13La9uYSjl9HpVRwk5XUZCPVLz
	 XzcRCrzkzmy/0NN0bXvRGK31C+6bMEtErkyNLDQEtdcH82coq9yU7SucFQtXqKe3A6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D45606A32C
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 06:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D45606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 3BEF360331; Thu, 03 Dec 2026 07:00:36 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Subject: [PATCH nft] doc: mention existence of the catch-all element, '*'
Date: Thu,  3 Dec 2026 07:00:29 +0100
Message-ID: <20261203060031.15001-1-fw@strlen.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported-by: Chris Hall <netfilter@gmch.uk>
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 doc/libnftables-json.adoc | 19 +++++++++++++++++++
 doc/nft.txt               | 20 ++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/doc/libnftables-json.adoc b/doc/libnftables-json.adoc
index 697fdfa42212..59057ee1f7c3 100644
--- a/doc/libnftables-json.adoc
+++ b/doc/libnftables-json.adoc
@@ -421,6 +421,25 @@ be used.
 
 Multiple elements may be given in an array.
 
+The string `"*"` is special: It denotes the catch-all element, which matches
+if the lookup key does not match any other element of the set. In maps it
+provides the default value for lookup keys not matching any other element:
+----
+{ "map": {
+	"family": "ip",
+	"table": "nat",
+	"name": "snat_map",
+	"type": "ipv4_addr",
+	"map": "ipv4_addr",
+	"elem": [
+		[ "10.0.0.1", "192.168.10.1" ],
+		[ "*", "192.168.20.1" ]
+	]
+}}
+----
+The catch-all element may also be used with a formal *elem* object, the
+*val* property then is the string `"*"`.
+
 === ELEMENT
 [verse]
 ____
diff --git a/doc/nft.txt b/doc/nft.txt
index a7ef9a7183b5..9c42f89a1986 100644
--- a/doc/nft.txt
+++ b/doc/nft.txt
@@ -769,6 +769,10 @@ in the set (which for intervals means that it’s contained in any of them).
 See <<BITMASK_TYPE>> for the subtle differences between syntactically similarly
 looking equality checks of sets and bitmasks.
 
+The elements of a set may include a catch-all element, an asterisk `*`,
+which matches if the lookup key does not match any other element in the set.
+See the ELEMENTS section below for details.
+
 MAPS
 -----
 [verse]
@@ -777,6 +781,9 @@ MAPS
 *list maps* ['family'] ['table']
 
 Maps store data based on some specific key used as input. They are uniquely identified by a user-defined name and attached to tables.
+A map may contain a catch-all element, an asterisk `*`, which provides the
+mapping for keys that do not match any other element in the map. See the
+ELEMENTS section below for details.
 
 [horizontal]
 *add*:: Add a new map in the specified table.
@@ -836,6 +843,7 @@ ____
 {*add* | *create* | *delete* | *destroy* | *get* | *reset* } *element* ['family'] 'table' 'set' *{* 'ELEMENT'[*,* ...] *}*
 
 'ELEMENT' := 'key_expression' 'OPTIONS' [*:* 'value_expression']
+'key_expression' := 'expression' | *
 'OPTIONS' := [*timeout* 'TIMESPEC'] [*expires* 'TIMESPEC'] [*comment* 'string']
 'TIMESPEC' := ['num'*d*]['num'*h*]['num'*m*]['num'[*s*]]
 ____
@@ -846,6 +854,18 @@ matches the data part in its type definition. When deleting from maps, it may
 be specified but is optional as 'key_expression' uniquely identifies the
 element.
 
+The 'key_expression' may also be the catch-all element, which is represented
+by an asterisk `*`. The catch-all element matches if the lookup key does not
+match any other element of the set. It can be used to specify a default
+value in maps, including verdict maps, and it may carry element options and
+statements like any other element. A set may not contain more than one
+catch-all element.
+
+.*Using a catch-all element to specify a default verdict*
+------------------
+nft add rule filter input ip saddr vmap { 192.168.1.0/24 : accept, 192.168.2.0/24 : accept, * : drop }
+------------------
+
 *create* command is similar to *add* with the exception that none of the
 listed elements may already exist.
 
-- 
2.56.1

