Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867901;
	b=yaR1f/jqU8Y/yELYs1Ec9wbxMJm8lLxHLuiRQwBj6FtCUYeMRvxOm/FPIWp2u/XE5+RU
	 xvNcpHFVITMfVnIVDh5UOULm+cZbplkYynCBksnGUbHwJS1FOeR8rusZ94jRLlQKrW3jE
	 xWAIrRwvyZszpi/TflPsQ2ooG9ca897SVxgqdFDt28lPUVEK83i2Ika3CqqdpbRkNN1NE
	 oqd2Ky/+DVDrK1GGKgaGqMwDNDL86GljzBfrPwq+06Siwybq1k7slEgYZTXGcEUfmR5Rn
	 jbq0h74JFBKwr0Egcord8l+BRDw1MsID8Rl1xDBFzOUOs4tboklkvA592VkaeWumLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867901;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0NTE1uBF5yHM7mwHD0YQb+HZR03C5TsJpyHWcSup/Xs=;
	b=cS2QaGYfPF3PN2L9u1b4SdiWBDIRkmfCosQe55vD4aSfNbCQkpBvIRUm4ysytNAYAn7Y
	 rDOxJWJhNWfe1CN8xzC+FtjEmjviaI8auOtEg6Exi7CZ/R5Az4llq+XJTnlNaFoZg8B+G
	 un9/GoQ/7946SWLuNTofe8/a2qGjn+T7TRyk7RhlC2EFhSHByBrjbZa7tgMF9dsBiAMU/
	 oz/DHvobS35gdoj/0GkPlR1t3mZgmbF4F1D5SSiwqyc0yZBgHN/XffstTkzEcx3vB7DP4
	 tNR7V/q7CK39LpBBbO/TxEDmyJxVyS0gwOaokWoCscGAOy2UAbdc9TEFMGGvUjRo1OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EC5606A31A
	for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 15:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 93E8760461; Mon, 21 Dec 2026 16:44:52 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH conntrack-tools 2/2] build: enable -Wformat-security and -Wformat-signedness
Date: Mon, 21 Dec 2026 16:44:38 +0100
Message-ID: <20261221154438.24643-3-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221154438.24643-2-fw@strlen.de>
References: <20261221154438.24643-2-fw@strlen.de>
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

Now that dlog() and exit_error() carry the printf format attribute,
-Wformat can check their call sites.  Plain -Wall does not flag
signedness mismatches or non-literal format strings without
arguments, so enable -Wformat-security and -Wformat-signedness to
extend the format checking.

Fix all warnings the new flags uncover:

- %lu used for signed time_t/suseconds_t (commit duration logs)
- %u/%d mismatches with int/unsigned arguments: pid and signal
  numbers, cidr in the config parser, helper queue numbers and
  policy values, cpu stats counter, stats of global conntrack
  entries, and the ftp/tns/rpc helper debug output
- int constants and enum values passed to %u without cast
- %.* precision argument passed as unsigned int
- read_config_yy.y: %u/%d mismatches in dlog() calls

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 Make_global.am       |  1 +
 src/cache-ct.c       |  2 +-
 src/cache-exp.c      |  2 +-
 src/conntrack.c      |  4 ++--
 src/cthelper.c       |  6 +++---
 src/helpers/ftp.c    | 10 +++++-----
 src/helpers/rpc.c    | 14 +++++++-------
 src/helpers/tns.c    |  6 +++---
 src/process.c        |  2 +-
 src/read_config_yy.y | 12 ++++++------
 src/run.c            | 10 +++++-----
 src/sync-mode.c      |  2 +-
 12 files changed, 36 insertions(+), 35 deletions(-)

diff --git a/Make_global.am b/Make_global.am
index 80842493a4ad..8f3cc6516d34 100644
--- a/Make_global.am
+++ b/Make_global.am
@@ -2,6 +2,7 @@ AM_CPPFLAGS = -I$(top_srcdir)/include
 
 AM_CFLAGS = -std=gnu99 -W -Wall \
 	-Wmissing-prototypes -Wwrite-strings -Wfloat-equal -Wshadow -Wpointer-arith -Wbad-function-cast -Wsign-compare -Waggregate-return -Wmissing-declarations -Wredundant-decls -Wnested-externs -Winline -Wstrict-prototypes -Wundef \
+	-Wformat-security -Wformat-signedness \
 	-Wno-unused-parameter ${LIBNFNETLINK_CFLAGS} ${LIBMNL_CFLAGS} \
 	${LIBNETFILTER_CONNTRACK_CFLAGS} \
 	${LIBNETFILTER_CTTIMEOUT_CFLAGS} \
diff --git a/src/cache-ct.c b/src/cache-ct.c
index f38642c10a46..196ee1d7b015 100644
--- a/src/cache-ct.c
+++ b/src/cache-ct.c
@@ -301,7 +301,7 @@ static int cache_ct_commit(struct cache *c, struct nfct_handle *h, int clientfd)
 			dlog(LOG_NOTICE, "%u entries can't be "
 					 "committed", commit_fail);
 
-		dlog(LOG_NOTICE, "commit has taken %lu.%06lu seconds", 
+		dlog(LOG_NOTICE, "commit has taken %ld.%06ld seconds",
 				res.tv_sec, res.tv_usec);
 
 		/* prepare the state machine for new commits */
diff --git a/src/cache-exp.c b/src/cache-exp.c
index 972ecab416b0..5cbe5261eb94 100644
--- a/src/cache-exp.c
+++ b/src/cache-exp.c
@@ -264,7 +264,7 @@ cache_exp_commit(struct cache *c, struct nfct_handle *h, int clientfd)
 			dlog(LOG_NOTICE, "%u expectations can't be "
 					 "committed", commit_fail);
 
-		dlog(LOG_NOTICE, "commit has taken %lu.%06lu seconds",
+		dlog(LOG_NOTICE, "commit has taken %ld.%06ld seconds",
 			res.tv_sec, res.tv_usec);
 
 		/* prepare the state machine for new commits */
diff --git a/src/conntrack.c b/src/conntrack.c
index c8f94e5af8ee..3eee565c6fd1 100644
--- a/src/conntrack.c
+++ b/src/conntrack.c
@@ -2431,7 +2431,7 @@ static int display_proc_conntrack_stats(void)
 			token = strtok(NULL, " ");
 		}
 
-		printf("cpu=%-4u\t", cpu);
+		printf("cpu=%-4d\t", cpu);
 		for (i = 0; i < max; i++)
 			printf("%s=%u ", output[i], value[i]);
 		printf("\n");
@@ -2712,7 +2712,7 @@ static int nfct_global_stats_cb(const struct nlmsghdr *nlh, void *data)
 	mnl_attr_parse(nlh, sizeof(*nfg), nfct_stats_global_attr_cb, tb);
 
 	if (tb[CTA_STATS_GLOBAL_ENTRIES]) {
-		printf("%d\n",
+		printf("%u\n",
 			ntohl(mnl_attr_get_u32(tb[CTA_STATS_GLOBAL_ENTRIES])));
 	}
 	return MNL_CB_OK;
diff --git a/src/cthelper.c b/src/cthelper.c
index f133e4b06c7d..90fc5b0ff39f 100644
--- a/src/cthelper.c
+++ b/src/cthelper.c
@@ -393,8 +393,8 @@ static int cthelper_setup(struct ctd_helper_instance *cur)
 	nfct_helper_attr_set_u32(t, NFCTH_ATTR_STATUS,
 					NFCT_HELPER_STATUS_ENABLED);
 
-	dlog(LOG_NOTICE, "configuring helper `%s' with queuenum=%d and "
-			 "queuelen=%d", cur->helper->name, cur->queue_num,
+	dlog(LOG_NOTICE, "configuring helper `%s' with queuenum=%u and "
+			 "queuelen=%u", cur->helper->name, cur->queue_num,
 			 cur->queue_len);
 
 	for (j=0; j<CTD_HELPER_POLICY_MAX; j++) {
@@ -416,7 +416,7 @@ static int cthelper_setup(struct ctd_helper_instance *cur)
 		nfct_helper_policy_attr_set_u32(p, NFCTH_ATTR_POLICY_MAX,
 					cur->helper->policy[j].expect_max);
 
-		dlog(LOG_NOTICE, "policy name=%s expect_timeout=%d expect_max=%d",
+		dlog(LOG_NOTICE, "policy name=%s expect_timeout=%u expect_max=%u",
 			cur->helper->policy[j].name,
 			cur->helper->policy[j].expect_timeout,
 			cur->helper->policy[j].expect_max);
diff --git a/src/helpers/ftp.c b/src/helpers/ftp.c
index 2b345340a70b..1c9ab8a0cabf 100644
--- a/src/helpers/ftp.c
+++ b/src/helpers/ftp.c
@@ -82,12 +82,12 @@ static int try_number(const char *data, size_t dlen, uint32_t array[],
 			   terminator and we're finished. */
 			if (*data == term && i == array_size - 1)
 				return len;
-			pr_debug("Char %u (got %u nums) `%u' unexpected\n",
+			pr_debug("Char %u (got %d nums) `%d' unexpected\n",
 				 len, i, *data);
 			return 0;
 		}
 	}
-	pr_debug("Failed to fill %u numbers separated by %c\n",
+	pr_debug("Failed to fill %d numbers separated by %c\n",
 		 array_size, sep);
 	return 0;
 }
@@ -343,7 +343,7 @@ static int nf_nat_ftp_fmt_cmd(enum nf_ct_ftp_type type,
 	case NF_CT_FTP_PASV:
 		return snprintf(buffer, buflen, "%u,%u,%u,%u,%u,%u",
 				tmp.c[0], tmp.c[1], tmp.c[2], tmp.c[3],
-				port >> 8, port & 0xFF);
+				(unsigned)(port >> 8), (unsigned)(port & 0xFF));
 	case NF_CT_FTP_EPRT:
 		return snprintf(buffer, buflen, "|1|%u.%u.%u.%u|%u|",
 				tmp.c[0], tmp.c[1], tmp.c[2], tmp.c[3], port);
@@ -373,7 +373,7 @@ static unsigned int nf_nat_ftp(struct pkt_buff *pkt,
 	struct nf_conntrack *nat_tuple;
 	uint16_t initial_port;
 
-	pr_debug("FTP_NAT: type %i, off %u len %u\n", type, matchoff, matchlen);
+	pr_debug("FTP_NAT: type %u, off %u len %u\n", type, matchoff, matchlen);
 
 	/* Connection will come from wherever this packet goes, hence !dir */
 	cthelper_get_addr_dst(ct, !dir, &newip);
@@ -503,7 +503,7 @@ ftp_helper_cb(struct pkt_buff *pkt, uint32_t protoff,
 		goto out_update_nl;
 
 	pr_debug("conntrack_ftp: match `%.*s' (%u bytes at %u)\n",
-		 matchlen, pktb_network_header(pkt) + dataoff + matchoff,
+		 (int)matchlen, pktb_network_header(pkt) + dataoff + matchoff,
 		 matchlen, ntohl(th->seq) + matchoff);
 
 	/* We refer to the reverse direction ("!dir") tuples here,
diff --git a/src/helpers/rpc.c b/src/helpers/rpc.c
index d8e49036b307..eaad46935992 100644
--- a/src/helpers/rpc.c
+++ b/src/helpers/rpc.c
@@ -138,7 +138,7 @@ rpc_parse_call(const uint32_t *data, uint32_t offset, uint32_t datalen,
 	p = IXDR_GET_INT32(data);
 	if (p != SUPPORTED_RPC_VERSION) {
 		pr_debug("RPC CALL: wrong rpcvers %u != %u\n",
-			 p, SUPPORTED_RPC_VERSION);
+			 p, (unsigned)SUPPORTED_RPC_VERSION);
 		return -1;
 	}
 	/* Skip non-portmap requests */
@@ -169,7 +169,7 @@ rpc_parse_call(const uint32_t *data, uint32_t offset, uint32_t datalen,
 		 r, p, datalen, offset);
 	if (p > MAX_AUTH_BYTES) {
 		pr_debug("RPC CALL: invalid sized cred %u > %u\n",
-			 p, MAX_AUTH_BYTES);
+			 p, (unsigned)MAX_AUTH_BYTES);
 		return -1;
 	}
 	r = ROUNDUP(p);
@@ -186,7 +186,7 @@ rpc_parse_call(const uint32_t *data, uint32_t offset, uint32_t datalen,
 		 r, p, datalen, offset);
 	if (p > MAX_AUTH_BYTES) {
 		pr_debug("RPC CALL: invalid sized verf %u > %u\n",
-			 p, MAX_AUTH_BYTES);
+			 p, (unsigned)MAX_AUTH_BYTES);
 		return -1;
 	}
 	r = ROUNDUP(p);
@@ -269,7 +269,7 @@ rpc_reply(uint32_t *data, uint32_t offset, uint32_t datalen,
 	/* Check accepted request */
 	if (p != MSG_ACCEPTED) {
 		pr_debug("RPC REPL: not accepted %u != %u\n",
-			 p, MSG_ACCEPTED);
+			 p, (unsigned)MSG_ACCEPTED);
 		return -1;
 	}
 	/* Check and skip verifier */
@@ -284,7 +284,7 @@ rpc_reply(uint32_t *data, uint32_t offset, uint32_t datalen,
 		 r, p, datalen, offset);
 	if (p > MAX_AUTH_BYTES) {
 		pr_debug("RPC REPL: invalid sized verf %u > %u\n",
-			 p, MAX_AUTH_BYTES);
+			 p, (unsigned)MAX_AUTH_BYTES);
 		return -1;
 	}
 	r = ROUNDUP(p);
@@ -300,7 +300,7 @@ rpc_reply(uint32_t *data, uint32_t offset, uint32_t datalen,
 	p = IXDR_GET_INT32(data);
 	if (p != SUCCESS) {
 		pr_debug("RPC REPL: not success %u != %u\n",
-			 p, SUCCESS);
+			 p, (unsigned)SUCCESS);
 		return -1;
 	}
 	/* Get port */
@@ -381,7 +381,7 @@ rpc_helper_cb(struct pkt_buff *pkt, uint32_t protoff,
 	/* Check direction */
 	if (!((rm_dir == CALL && dir == MYCT_DIR_ORIG)
 	      || (rm_dir == REPLY && dir == MYCT_DIR_REPL))) {
-		pr_debug("RPC: rm_dir != dir %u != %u\n", rm_dir, dir);
+		pr_debug("RPC: rm_dir != dir %u != %u\n", rm_dir, (unsigned)dir);
 		goto out;
 	}
 
diff --git a/src/helpers/tns.c b/src/helpers/tns.c
index 5f7ea3a578b5..76d87e3613c5 100644
--- a/src/helpers/tns.c
+++ b/src/helpers/tns.c
@@ -89,12 +89,12 @@ static int try_number(const char *data, size_t dlen, uint32_t array[],
 			   terminator and we're finished. */
 			if (*data == term && i == array_size - 1)
 				return len;
-			pr_debug("Char %u (got %u nums) `%c' unexpected\n",
+			pr_debug("Char %u (got %d nums) `%c' unexpected\n",
 				 len, i, *data);
 			return 0;
 		}
 	}
-	pr_debug("Failed to fill %u numbers separated by %c\n",
+	pr_debug("Failed to fill %d numbers separated by %c\n",
 		 array_size, sep);
 	return 0;
 }
@@ -112,7 +112,7 @@ static int get_port(const char *data, size_t dlen, char delim,
 			if (tmp_port == 0 || tmp_port > 65535)
 				break;
 			cmd->u.port = htons(tmp_port);
-			pr_debug("get_port: return %d\n", tmp_port);
+			pr_debug("get_port: return %u\n", tmp_port);
 			return i + 1;
 		} else if (data[i] >= '0' && data[i] <= '9') {
 			tmp_port = tmp_port*10 + (uint32_t)data[i] - '0';
diff --git a/src/process.c b/src/process.c
index 47f14da27249..8ab81716098c 100644
--- a/src/process.c
+++ b/src/process.c
@@ -85,7 +85,7 @@ void fork_process_dump(int fd)
 
 	list_for_each_entry(this, &process_list, head) {
 		size += snprintf(buf + size, sizeof(buf) - size,
-				 "PID=%u type=%s\n",
+				 "PID=%d type=%s\n",
 				 this->pid,
 				 this->type < CTD_PROC_MAX ?
 				 process_type_to_name[this->type] : "unknown");
diff --git a/src/read_config_yy.y b/src/read_config_yy.y
index a116b0b690e4..1e37f3db9895 100644
--- a/src/read_config_yy.y
+++ b/src/read_config_yy.y
@@ -138,7 +138,7 @@ logfile_bool : T_LOG T_OFF
 logfile_path : T_LOG T_PATH_VAL
 {
 	if (strlen($2) > FILENAME_MAXLEN) {
-		dlog(LOG_ERR, "LogFile path is longer than %u characters",
+		dlog(LOG_ERR, "LogFile path is longer than %d characters",
 		     FILENAME_MAXLEN);
 		exit(EXIT_FAILURE);
 	}
@@ -193,7 +193,7 @@ syslog_facility : T_SYSLOG T_STRING
 lock : T_LOCK T_PATH_VAL
 {
 	if (strlen($2) > FILENAME_MAXLEN) {
-		dlog(LOG_ERR, "LockFile path is longer than %u characters",
+		dlog(LOG_ERR, "LockFile path is longer than %d characters",
 		     FILENAME_MAXLEN);
 		exit(EXIT_FAILURE);
 	}
@@ -739,7 +739,7 @@ unix_options:
 unix_option : T_PATH T_PATH_VAL
 {
 	if (strlen($2) >= UNIX_PATH_MAX) {
-		dlog(LOG_ERR, "Path is longer than %u characters",
+		dlog(LOG_ERR, "Path is longer than %d characters",
 		     UNIX_PATH_MAX - 1);
 		exit(EXIT_FAILURE);
 	}
@@ -1260,7 +1260,7 @@ filter_address_item : T_IPV4_ADDR T_IP
 		*slash = '\0';
 		cidr = atoi(slash+1);
 		if (cidr > 32) {
-			dlog(LOG_WARNING, "%s/%d is not a valid network, "
+			dlog(LOG_WARNING, "%s/%u is not a valid network, "
 			     "ignoring", $2, cidr);
 			free($2);
 			break;
@@ -1431,7 +1431,7 @@ stat_logfile_bool : T_LOG T_OFF
 stat_logfile_path : T_LOG T_PATH_VAL
 {
 	if (strlen($2) > FILENAME_MAXLEN) {
-		dlog(LOG_ERR, "stats LogFile path is longer than %u characters",
+		dlog(LOG_ERR, "stats LogFile path is longer than %d characters",
 		     FILENAME_MAXLEN);
 		exit(EXIT_FAILURE);
 	}
@@ -1655,7 +1655,7 @@ helper_type: T_HELPER_POLICY T_STRING '{' helper_policy_list '}'
 		break;
 	}
 	if (strlen($2) > CTD_HELPER_NAME_LEN) {
-		dlog(LOG_ERR, "Helper Policy is longer than %u characters",
+		dlog(LOG_ERR, "Helper Policy is longer than %d characters",
 		     CTD_HELPER_NAME_LEN);
 		exit(EXIT_FAILURE);
 	}
diff --git a/src/run.c b/src/run.c
index a4184874e920..fc2050716b5f 100644
--- a/src/run.c
+++ b/src/run.c
@@ -91,7 +91,7 @@ static void child(int foo)
 
 		switch(WTERMSIG(status)) {
 		case SIGSEGV:
-			dlog(LOG_ERR, "child process (pid=%u) has aborted, "
+			dlog(LOG_ERR, "child process (pid=%d) has aborted, "
 				      "received signal SIGSEGV (crashed)", ret);
 			STATE(stats).child_process_failed++;
 			STATE(stats).child_process_error_segfault++;
@@ -99,15 +99,15 @@ static void child(int foo)
 		case SIGINT:
 		case SIGTERM:
 		case SIGKILL:
-			dlog(LOG_ERR, "child process (pid=%u) has aborted, "
-				      "received termination signal (%u)",
+			dlog(LOG_ERR, "child process (pid=%d) has aborted, "
+				      "received termination signal (%d)",
 				      ret, WTERMSIG(status));
 			STATE(stats).child_process_failed++;
 			STATE(stats).child_process_error_term++;
 			break;
 		default:
-			dlog(LOG_NOTICE, "child process (pid=%u) "
-					 "received signal (%u)", 
+			dlog(LOG_NOTICE, "child process (pid=%d) "
+					 "received signal (%d)",
 					 ret, WTERMSIG(status));
 			STATE(stats).child_process_failed++;
 			break;
diff --git a/src/sync-mode.c b/src/sync-mode.c
index 29bedd654fed..c5469ccc647f 100644
--- a/src/sync-mode.c
+++ b/src/sync-mode.c
@@ -607,7 +607,7 @@ static int local_handler_sync(int fd, int type, void *data)
 		break;
 	case RESET_TIMERS:
 		if (!alarm_pending(&STATE_SYNC(reset_cache_alarm))) {
-			dlog(LOG_NOTICE, "flushing conntrack table in %d secs",
+			dlog(LOG_NOTICE, "flushing conntrack table in %u secs",
 					 CONFIG(purge_timeout));
 			add_alarm(&STATE_SYNC(reset_cache_alarm),
 				  CONFIG(purge_timeout), 0);
-- 
2.56.1

