Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994551;
	b=IQABse5A7VqYGpNRe0z3E0gK9yUAluF0EXXYOTdMNV0ckp8VBFlJwwMMhCSCem+kXa8u
	 4poVnD7kVSfgK9c3pwoZrU+glCom83yWj6e81t6uikjNj/wE29zBNhxXKHavPdE06iFlg
	 HF57VtlOVqoW4eVoNyOzI/geB8bKSS7u/wMvrk8MGFusNF3cOclZtiFVXWhoIqB8mmI0M
	 Gy7ltnHwpVJu0JSJu+Ks1giaEfcGVPFTMwO+JMnh1i0IbfFO4ucFQTBMLkYkCjZvw0SZc
	 Ten0MT3KDHOcNCcmOkIVjYzxgGE3RVTBi04vTdk84DQnfBreQaxsulbhSh65Pdh3kvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994551;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jD1Y5brqEYfz765yuM/N2ylgpIkHAIEjUvtwNnty4wI=;
	b=ApruTGhx6vr/CP8v4pJfiSSe1YH49TvTOqJYGVYF0/ddrb5PGSW6iSUDTjatIqQBlIP7
	 NVoiysvTV/FQSFaTFh0iMJvCSZKqhBrkKMr0wvgNrybWeako31hbw8QmqPC18abFIK/+L
	 vOb624ybs74byajQwRlMbPyLnoZol1lG1f+Goo5EQGbdqT/q3Dgy9mWNC3lfr+GhwS0P6
	 ukLBc8qwQ9Ys4MDXxDoElq9R6kj8NY0ly8OgbI3s6rBJ4fmd7m2Ei46fy5aKA6mhVJ4lh
	 QClU6yfnNaT1sSuUIVgK6qa5F6R+AG0EIgSzHr3GGYN+aPs+BGSQOiqTb7LDX+y63Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElFBmKz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6F0606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElFBmKz5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994551;
	b=DQS0gfHF4qmbqc9g1jV8stu4xx4tAVUGFngZKkNEkF9tIxFS/N079RJBXLL2AQEF1iSM
	 DSWsPdXWwGwWLeyacBnI2nxG2lk1eYhKeA9+kpVYLqMpcHB1xQTdNT1SC1S3FbsWryy1p
	 e7SlaO0FxsLEVJJudhb7WwKuoZC1B+sg3Vorx0a1gHcIn3+YUq0IysTAwRX5cuzqLWw76
	 ApEuKtWdXqxr1AI0hssW8oDWdb8ywh2h2H1IMNh38Te+RHeiAUNIcZIYmFdcfB+eu9S43
	 O0vJb0xQwKigQuP8kEM34a7158nLJ/2SBmiE6lPJ0i9ngsGGo940m9YwYW0t3lfGTAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994551;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jD1Y5brqEYfz765yuM/N2ylgpIkHAIEjUvtwNnty4wI=;
	b=kslACSLlArkPmefegNJMptcyF8ma0Wzyk0xLqzS0I35JYKv07UD5XzqzxPnKW+jlS8j6
	 1kQaw5gFm3c32BO1s/7UoTosHpLQ9esPj2K1t1wUQCE2OagO9hEbLI63O1aVc4fL2FiZJ
	 TQB0U8fZUUw8DtJS54anv43My0VXyZDFy00NpJxarmrt5Ok53zicrSadDiULP742ol2h6
	 ptlVn85zfNybaCkAZ3jmjn5qMnJbPMvQ92UmT7gwysDMD3iMjFQl8ze7srhj8NrS3N2IE
	 Fwm1ZEaMzgE/lAjMaV/6U11LnG1SsztvF6k2T1ROry9oXKsa6l86cpX3mlo+GEjxAQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97BEF1F0092B;
	Fri, 11 Dec 2026 13:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994551;
	bh=jD1Y5brqEYfz765yuM/N2ylgpIkHAIEjUvtwNnty4wI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ElFBmKz556CnlLKbS4Wqk/Iv7Q6TAaDCWbjXiQ/E5JbXXHD3rMVVK1BLS9bDVc9fr
	 02HG3ey9SL9HxjenjaIrR0/DPF1S/c5iOuPVhtXYicmFEHz4LdzoUqdz8ACyamXypH
	 BIarm9o1mDx0yILloDkBULZkkbLXRFoyHAlot+ZaF0TJviyx9b9pv165YAWdmX0XEi
	 LTBMU/giClwcnvqyxfTEamwIMNZkHVrGMdxk18AOh9/pRtWKaULrIR0/yRgrlaUMJg
	 OnuvKg9HcRnvAmCCp+TCu4E14HzMmf91lnb86pMoOizS7d1K5rhOwwxEiFGmmCR59T
	 Oxpx9bRouHtRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2537952805;
	Fri, 11 Dec 2026 13:09:10 +0000 (UTC)
From: sppmaster via B4 Relay <devnull+sppmaster.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 15:09:00 +0200
Subject: [PATCH nft 2/2] tests: shell: verify set element cache filtering
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-setelem-cache-filter-v1-2-c0f3b49782e1@proton.me>
References: <20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me>
In-Reply-To: <20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me>
To: netfilter-devel@vger.kernel.org
Cc: Phil Sutter <phil@nwl.cc>, Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, sppmaster <sppmaster@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994547; l=7958;
 i=sppmaster@proton.me; s=20261211; h=from:subject:message-id;
 bh=lCbfGaGgZnpXzO7hmtfVlj4FsGwq/UY7yIRzGaTw/Ag=;
 b=URlcW4rHrwQlL2ze2kGDfTZlBHW0jy3xPeP3YCN+l55BQphFZRhZWtYq1L9wE1RFZzSP0DIu1
 qD9JfD7XXE+D1RLB3sbK6LobZdn7Lkko0/GYHPxJoiw/IQ0UH82Z4/N
X-Developer-Key: i=sppmaster@proton.me; a=ed25519;
 pk=XVJ1Y0g274AUzpivO9JvYwMyZIK+PqrOOJQMZguIdn0=
X-Endpoint-Received: by B4 Relay for sppmaster@proton.me/20261211 with
 auth_id=1838
X-Original-From: sppmaster <sppmaster@proton.me>
Reply-To: sppmaster@proton.me
Content-Transfer-Encoding: 7bit

From: sppmaster <sppmaster@proton.me>

Add a cache test using --debug=netlink to verify that set element
operations (single add on interval and non-interval sets, multi-set
element batches, flush+add batches, table declarations with auto-merge
sets, and persistent interactive contexts) only fetch elements for the
required target set(s) and skip unrelated interval sets.

Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=1735
Signed-off-by: sppmaster <sppmaster@proton.me>
---
 tests/shell/testcases/cache/0012_setelem_filter_0  |  95 +++++++++++++++
 .../cache/dumps/0012_setelem_filter_0.json-nft     | 135 +++++++++++++++++++++
 .../cache/dumps/0012_setelem_filter_0.nft          |  42 +++++++
 3 files changed, 272 insertions(+)

diff --git a/tests/shell/testcases/cache/0012_setelem_filter_0 b/tests/shell/testcases/cache/0012_setelem_filter_0
new file mode 100755
index 0000000..5d0ff73
--- /dev/null
+++ b/tests/shell/testcases/cache/0012_setelem_filter_0
@@ -0,0 +1,95 @@
+#!/bin/bash
+
+set -e
+
+fail() {
+	echo "$*"
+	exit 1
+}
+
+$NFT -f - <<EOF
+table inet t_other {
+	set s_big {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 10.1.0.0/24, 10.2.0.0/24 }
+	}
+}
+table inet t_work {
+	set s_ival1 {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 198.51.100.1 }
+	}
+	set s_ival2 {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 198.51.100.2 }
+	}
+	set s_unrelated {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 192.0.2.99 }
+	}
+	set s_hash {
+		type ipv4_addr
+		elements = { 203.0.113.1 }
+	}
+}
+EOF
+
+# 1. Single add element on interval set: fetch ONLY s_ival1, never s_unrelated or t_other
+out=$($NFT --debug=netlink add element inet t_work s_ival1 '{ 198.51.100.10 }' 2>&1)
+echo "$out" | grep -q 'c6336401' || fail "missing target set element in cache"
+echo "$out" | grep -qE '0a010000|0a020000|c0000263' && fail "fetched unrelated interval set on single add"
+
+# 2. Single add element on non-interval hash set: fetch ZERO existing elements
+out=$($NFT --debug=netlink add element inet t_work s_hash '{ 203.0.113.2 }' 2>&1)
+echo "$out" | grep -qE '0a010000|0a020000|c0000263|c6336401|cb007101' && fail "fetched elements for non-interval hash set"
+
+# 3. Multi-set element batch in one table: fetch ONLY s_ival1 & s_ival2, never s_unrelated or t_other
+out=$($NFT --debug=netlink -f - <<EOF 2>&1
+add element inet t_work s_ival1 { 198.51.100.11 }
+add element inet t_work s_ival2 { 198.51.100.20 }
+EOF
+)
+echo "$out" | grep -q 'c6336401' || fail "missing s_ival1 in multi-set batch"
+echo "$out" | grep -q 'c6336402' || fail "missing s_ival2 in multi-set batch"
+echo "$out" | grep -qE '0a010000|0a020000|c0000263' && fail "fetched unrelated interval set in multi-set batch"
+
+# 4. flush set + add element in same batch: fetch ZERO elements
+out=$($NFT --debug=netlink -f - <<EOF 2>&1
+flush set inet t_work s_ival1
+add element inet t_work s_ival1 { 198.51.100.55 }
+EOF
+)
+echo "$out" | grep -qE '0a010000|0a020000|c0000263|c6336401' && fail "fetched elements on flush+add batch"
+
+# 5. Table block adding a new auto-merge set: must not dump t_other or unrelated sets
+out=$($NFT --debug=netlink -f - <<EOF 2>&1
+table inet t_work {
+	set s_new {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 198.51.100.100 }
+	}
+}
+EOF
+)
+echo "$out" | grep -qE '0a010000|0a020000|c0000263' && fail "fetched unrelated sets on table auto-merge add"
+
+# 6. Persistent context (-i): get -> add -> get must refresh cleanly across sets
+out=$($NFT -i <<EOF
+get element inet t_work s_ival1 { 198.51.100.55 }
+add element inet t_work s_ival2 { 198.51.100.21 }
+get element inet t_work s_ival2 { 198.51.100.21 }
+EOF
+)
+echo "$out" | grep -q '198.51.100.20/31' || fail "persistent context auto-merge failed"
+
+exit 0
diff --git a/tests/shell/testcases/cache/dumps/0012_setelem_filter_0.json-nft b/tests/shell/testcases/cache/dumps/0012_setelem_filter_0.json-nft
new file mode 100644
index 0000000..6a7433f
--- /dev/null
+++ b/tests/shell/testcases/cache/dumps/0012_setelem_filter_0.json-nft
@@ -0,0 +1,135 @@
+{
+  "nftables": [
+    {
+      "metainfo": {
+        "version": "VERSION",
+        "release_name": "RELEASE_NAME",
+        "json_schema_version": 1
+      }
+    },
+    {
+      "table": {
+        "family": "inet",
+        "name": "t_other",
+        "handle": 0
+      }
+    },
+    {
+      "set": {
+        "family": "inet",
+        "name": "s_big",
+        "table": "t_other",
+        "type": "ipv4_addr",
+        "handle": 0,
+        "flags": [
+          "interval"
+        ],
+        "auto-merge": true,
+        "elem": [
+          {
+            "prefix": {
+              "addr": "10.1.0.0",
+              "len": 24
+            }
+          },
+          {
+            "prefix": {
+              "addr": "10.2.0.0",
+              "len": 24
+            }
+          }
+        ]
+      }
+    },
+    {
+      "table": {
+        "family": "inet",
+        "name": "t_work",
+        "handle": 0
+      }
+    },
+    {
+      "set": {
+        "family": "inet",
+        "name": "s_ival1",
+        "table": "t_work",
+        "type": "ipv4_addr",
+        "handle": 0,
+        "flags": [
+          "interval"
+        ],
+        "auto-merge": true,
+        "elem": [
+          "198.51.100.55"
+        ]
+      }
+    },
+    {
+      "set": {
+        "family": "inet",
+        "name": "s_ival2",
+        "table": "t_work",
+        "type": "ipv4_addr",
+        "handle": 0,
+        "flags": [
+          "interval"
+        ],
+        "auto-merge": true,
+        "elem": [
+          "198.51.100.2",
+          {
+            "prefix": {
+              "addr": "198.51.100.20",
+              "len": 31
+            }
+          }
+        ]
+      }
+    },
+    {
+      "set": {
+        "family": "inet",
+        "name": "s_unrelated",
+        "table": "t_work",
+        "type": "ipv4_addr",
+        "handle": 0,
+        "flags": [
+          "interval"
+        ],
+        "auto-merge": true,
+        "elem": [
+          "192.0.2.99"
+        ]
+      }
+    },
+    {
+      "set": {
+        "family": "inet",
+        "name": "s_hash",
+        "table": "t_work",
+        "type": "ipv4_addr",
+        "handle": 0,
+        "elem": [
+          "203.0.113.1",
+          "203.0.113.2"
+        ]
+      }
+    },
+    {
+      "set": {
+        "family": "inet",
+        "name": "s_new",
+        "table": "t_work",
+        "type": "ipv4_addr",
+        "handle": 0,
+        "flags": [
+          "interval"
+        ],
+        "auto-merge": true,
+        "elem": [
+          "198.51.100.100"
+        ]
+      }
+    }
+  ]
+}
diff --git a/tests/shell/testcases/cache/dumps/0012_setelem_filter_0.nft b/tests/shell/testcases/cache/dumps/0012_setelem_filter_0.nft
new file mode 100644
index 0000000..a59c360
--- /dev/null
+++ b/tests/shell/testcases/cache/dumps/0012_setelem_filter_0.nft
@@ -0,0 +1,42 @@
+table inet t_other {
+	set s_big {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 10.1.0.0/24, 10.2.0.0/24 }
+	}
+}
+table inet t_work {
+	set s_ival1 {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 198.51.100.55 }
+	}
+
+	set s_ival2 {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 198.51.100.2, 198.51.100.20/31 }
+	}
+
+	set s_unrelated {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 192.0.2.99 }
+	}
+
+	set s_hash {
+		type ipv4_addr
+		elements = { 203.0.113.1, 203.0.113.2 }
+	}
+
+	set s_new {
+		type ipv4_addr
+		flags interval
+		auto-merge
+		elements = { 198.51.100.100 }
+	}
+}

-- 
2.53.0


