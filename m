Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553848;
	b=4970emxfMWDuXtIMhN/AAlyHO6cpdnxHCV6Rq9MlNAkWJjTDqziKFMOgr2x47MfgXiOX
	 CxNoVrQzImD57WEadln1tEOqXvmnW0/pKlTVG7qWORr8MLMgjEg1Vdx/7OlEuFdiAC/qw
	 Jvv/lFd66PnxVs+DqDxcuP3XjnhpJ7yzAnQtDp0eERHd1T7kCrU8yTCOAM49A0QR8hgF6
	 m4skaY21Vx3TzRCLe5tHFUN0hqog9boqSXGkrUqnscuXZzQpVQ0ziDIsTMPQIq7YN0fyJ
	 SFu2KDkW8cSTd4wGbupSQc9cHk/UhKrzR7yr2cXpANudIIiGckflAIyRI9ZeaBKrFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553848;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gMvpc5jnsA9bH+yu42YDdfNvmOEy0nvxeqEw22iBr9s=;
	b=avmiTRXiXAEmmLUUsxKxWarbrYvVVlF4bepe1UYV5tnYmJ/nPcosOK16EQi/YT2LqhtG
	 oxGNYERc7NhNajK9HDXhLBAvnE2vq8BeG7xJ611r8YD47J+XSwuhUCvI5F3+o4QBwbL6I
	 hvbEEyz5h99IQJcW4hPjo0DGoOxLHVMTCBr7mG/HjvikIkv3TZNjjs6qg4H+2G1915qmn
	 mtqLtHtbEBaW8awXLjX6lEGtuSNV2U7jRnhhVMqKRS+pbeIMcstlgqU9e2O4iAsyVXDuB
	 qVT2oWM1QrMIVWrUKUqAnWNrs9rljjQUe7u/YeBYPRaL886QqfZh2P9b33S1e8l7Q5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IN5m8Hmx;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90847606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90847606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IN5m8Hmx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798553838; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gMvpc5jnsA9bH+yu42YDdfNvmOEy0nvxeqEw22iBr9s=;
	b=IN5m8Hmx32HMPCtYU/bSHPx8X9w+AeKQQY0593lp4x5RUqTUF7XOpyOK5ZFe10b+WSdN6C5R3Npu39R1XvhN8A19lJeYitDJZZ7U2srI3ZhqGGCkwQ6n5TniLfsJbozvzruHDUamw7ZQAiuYG1F5DQ/lc9TMkb9m797hB4JQxok=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=cp0613@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XJ2fbbp_1798553817;
Received: from DESKTOP-S9E58SO.localdomain(mailfrom:cp0613@linux.alibaba.com fp:SMTPD_---0XJ2fbbp_1798553817 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 22:17:17 +0800
From: Chen Pei <cp0613@linux.alibaba.com>
To: alison.schofield@intel.com,
	nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
Subject: [PATCH] build: Probe byteswap.h and bswap_64 for ccan/endian
Date: Tue, 29 Dec 2026 22:16:56 +0800
Message-ID: <20261229141656.2462-1-cp0613@linux.alibaba.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ccan/endian/endian.h gates its bswap_16/bswap_32 fallbacks on
HAVE_BYTESWAP_H and its bswap_64 fallback on HAVE_BSWAP_64, but the
meson build never defined either macro. The fallback inline functions
were therefore always compiled, colliding with the glibc <byteswap.h>
macros in any translation unit that includes both headers:

  ccan/endian/endian.h:71:24: error: redefinition of '__bswap_16'

Probe byteswap.h in check_headers and bswap_64 with has_header_symbol()
so the fallbacks are only used when libc does not provide them.

Signed-off-by: Chen Pei <cp0613@linux.alibaba.com>
---
Similar to f2fs-tools commits 936945a25d1b ("configure: also check for
byteswap.h") and dc532e531648 ("configure: add check for bswap_64").

 config.h.meson | 6 ++++++
 meson.build    | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/config.h.meson b/config.h.meson
index e8539f8..ec8286f 100644
--- a/config.h.meson
+++ b/config.h.meson
@@ -25,6 +25,12 @@
 /* Define to 1 if big-endian-arch */
 #mesondefine HAVE_BIG_ENDIAN
 
+/* Define to 1 if you have the `bswap_64' macro or function. */
+#mesondefine HAVE_BSWAP_64
+
+/* Define to 1 if you have the <byteswap.h> header file. */
+#mesondefine HAVE_BYTESWAP_H
+
 /* Define to 1 if you have the declaration of `BUS_MCEERR_AR', and to 0 if you
    don't. */
 #mesondefine HAVE_DECL_BUS_MCEERR_AR
diff --git a/meson.build b/meson.build
index deca89b..5af5e35 100644
--- a/meson.build
+++ b/meson.build
@@ -192,6 +192,7 @@ iniparser = declare_dependency(include_directories: iniparserdir, dependencies:i
 
 conf = configuration_data()
 check_headers = [
+  ['HAVE_BYTESWAP_H', 'byteswap.h'],
   ['HAVE_DLFCN_H', 'dlfcn.h'],
   ['HAVE_INTTYPES_H', 'inttypes.h'],
   ['HAVE_KEYUTILS_H', 'keyutils.h'],
@@ -212,6 +213,8 @@ foreach h : check_headers
   endif
 endforeach
 
+conf.set10('HAVE_BSWAP_64', cc.has_header_symbol('byteswap.h', 'bswap_64'))
+
 map_sync_symbols = [
   [ 'signal.h', 'BUS_MCEERR_AR' ],
   [ 'linux/mman.h', 'MAP_SHARED_VALIDATE' ],

base-commit: 1a23dd595ab1398b227b9fa359a51a6a8f927984
-- 
2.50.1

