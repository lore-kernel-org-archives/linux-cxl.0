Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338349;
	b=zaM63+SZWrtmgemMhuqsUc/gId2mURBgUfMdjLmNfeIrMwCMgAsSyuIEfTo9pfeXl0Um
	 uhWsa+22bM0vCDcB9PAsygNR6nCOXeUHZQL051uU2BF0Wmz2jrE9u+2I1FZMVGSyyIVsL
	 gGS1qgwO49xaiPrd9AoUdgJvlusK9DbUcVeeHXxckZGy83MKOPrcf9Zlxk2a8ZZnkKrGK
	 Qoy3NqHx2jlLhiFenwutfq4Xvkzh9qD2eYhrTTKj3+fPan+Poo5vIjdud2qq8JHuM9SU1
	 rBNnFFs0CaT4GLoLq/eeNjbE92TM+i5Gy+k94lw2IEZp8WBwQ+OoNmp2HFYmONgITzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UPXMYjaYN2saBk+LkAW5dQIogjuXZTueFRjHb8mqFeI=;
	b=ek/POuI9nz6yIJRGq+Of49j+enfn0qQMCpgjkD3kcmyHZkINliv1hkUUBqxNRVhBvnqU
	 XD1sHKU6VheLLAD2JvYNJi14O+E0KscbmGEbv1676b0mZ4DnwWRgVDUeEkI1PLasy5+sP
	 rlx7YdUYq3vF4tDdCZO5XaxePoxkgtrmVYLKLE/fcORsUUTiXMPGlBhzpwQlZCQMLTom2
	 +ozaElrZMdjoG1e2llEt1Y9D+Xtkhn9njI4wTA/FZvB97zvL9fiGSv+ODHBJNAuAwPPcv
	 AOe+FZPvj9k9+YLihYrHQ/lMjtk4CI/RR2mzvoD3P+FhCSLheceE57Vt1oB88PrAb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuBq1ZpR;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC8A606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC8A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuBq1ZpR
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-717080a2d50so218825eaf.0
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 14:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338348; x=1796943148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPXMYjaYN2saBk+LkAW5dQIogjuXZTueFRjHb8mqFeI=;
        b=nuBq1ZpRoBV4BRfVKuFtEoosK/4VXs7MwkIm4//+lLUVz8D+fRrwRotlRhh4rvJWYS
         DFrZV4J6Ye2z77FcZTZRTjbX68a2MyV1BG4MyhU1xA8vCY/myKEpkuPVhOZv90QuUXg1
         Q0qVI9gfU6DdUxjHGepgInzgIee7ZR4G7Iwfi3mIzGx4YEhuBr3q/1IM6Okhxn4cMmMj
         UJRs1pkqOW+0szD0RojNCzZbM2TrRsIqufwxsUCmKazWwwYvpWG/35OMAqoMHpitMbzy
         WPDpikwPH+l+DEWS8dLTX+HJaVwAjU686JlpjQfxjG8y4yKy2tQGASi0Oq9F51V+7zFD
         QkTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338348; x=1796943148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPXMYjaYN2saBk+LkAW5dQIogjuXZTueFRjHb8mqFeI=;
        b=h5GyB4ECp0z9RVB2xUxR82RhW4WhvFN/JbZSItrZa0QYwiZoFS4D0H33TFGcFsdEHC
         odqo5Zwi/IWam2rpvKFAJO+DX6uBZmqMhLPhe9O+ZGUjPDIIJUGGfnt1fMzEW99TsN6A
         rG3HdrHAhvWjHuwRjXrHV+6Ov2Vjt+yvgnXDYhwjDVVcQkKdyqv9I3gIj7GWSV1lddJw
         piwNYoHX0UK7N023biUH3oFaUaqho+0T5x7aMcTk2WthtwPegOalO62iWZy6GAg9nknH
         BOs6z7zy4VBA70gCNnKCLd4R1rYrHpjEnZOYMhUClYRrEJi5bof5+xramd6xFHWgoJB0
         uIGw==
X-Forwarded-Encrypted: i=1; AL+hErGhR6H9oNzQHejrbjfht9IwE8C39Z3onUZ1pU776mxCpgTUf1MHz8NWGuyHsUQlK1CCz0RWL6dx/70=@vger.kernel.org
X-Gm-Message-State: APuU4Z9afncB+PD9cdYt1Y6r193C1pifTRBsYyjZnrFm+oELoQH/Jurh
	wU1FEuwT4aEotf0UKhGUukPJ6P1b8tEBMlCrVZkXqGK+1T6WF74Z3phY
X-Gm-Gg: AZFdTZdPQTigxrI1UN8JxaLmT8SlqagzFOP5ttltHtpM8UHEeaHf67SpI6y9qWBaHcq
	LUNT5WO4yXTdXXM34EwIp0GXwK0GER18a5Ig3OXCOz5r0kwqubhPxejg04kXmvz7c+S1ea3RUox
	zQrA4vnXVvLConUhfRpKQXEInO8HwXzqx7qb6GPR+K9gvt8fBB7yc5kT9/jfDngYKIewI6vykG/
	vbcDynpY6aOnpCHyqjzxhGl5lkGWCRX+nAGgd3CoYG3Vhk2KCUHjvlD5tK1yTE/ZRpjOae2cSE7
	Rwt4uxwrCr5Z3A5bR/lfHMz9dyF29JuUR63wBlbrn+1j0qX5EOTBTPIUhQjTkzHvFID/h/8+Che
	W+sbq+x3nyfhpBw1Z6D9XCdPQZIrwo4A7iD3ClqQPXaZAwwwZY2xrpLGnT+AjjzGBDgvOzHUUNd
	dlHewRWCw9kFfoirvktQrPKcf8N89qvB+9V0oEyC24gRUE0zWlWPMQ2RehSPXrwtOWm1Dm1rXK7
	S2+d4X8fpMp3SST0dU5y4K0oy1Q2SAKkqs/MrO8LxB0E+ssRYRgo0yNIAh/cZsqrqhtrMP9KFvc
	aOWzhjJx7NZfY064/vkt85Q=
X-Received: by 2002:a05:6820:1382:b0:71b:911c:9d67 with SMTP id 006d021491bc7-71bf2063660mr118621eaf.42.1796338347699;
        Thu, 03 Dec 2026 14:52:27 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm434226a34.16.2026.12.03.14.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:52:27 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
X-Google-Original-From: Zijie Zhao <zijie4@illinois.edu>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Ira Weiny <iweiny@kernel.org>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org
Subject: [ndctl PATCH] test/security.sh: Test that malformed security commands are rejected
Date: Thu,  3 Dec 2026 16:52:25 -0600
Message-ID: <20261203225225.2972551-1-zijie4@illinois.edu>
X-Mailer: git-send-email 2.55.0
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

From: Zijie Zhao <zzjas98@gmail.com>

ndctl always writes complete commands to the nmemX/security attribute,
so the security tests never exercise the kernel's own checking of that
input. Add a test that writes commands with a missing key id, with a
key id longer than 10 characters, and with extra fields directly to the
attribute, and checks that each write fails with EINVAL and leaves the
DIMM's security state unchanged.

Run it before the freeze test, which must stay the last nvdimm security
test, and renumber the tests after it.

Without the kernel fix [1], nfit-security.sh and cxl-security.sh fail
in the new test: "update 12345678901" fails with ENOKEY instead of
EINVAL. With it, both pass.

[1] https://lore.kernel.org/all/20261203-b4-l936-v2-v2-1-75186c6af4aa@gmail.com/

Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The test was written with the help of an AI coding assistant
(Claude Opus 5.5). I have reviewed it.

 test/security.sh | 58 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 52 insertions(+), 6 deletions(-)

diff --git a/test/security.sh b/test/security.sh
index d3a840c..cc172eb 100755
--- a/test/security.sh
+++ b/test/security.sh
@@ -158,9 +158,53 @@ test_4_security_unlock()
 	remove_passphrase
 }
 
+# Write a malformed command to the security attribute and expect EINVAL.
+# ndctl only sends complete commands, so this exercises the kernel's own
+# argument checking.
+write_malformed()
+{
+	local attr="/sys/bus/nd/devices/$dev/security"
+	local out
+
+	if out="$(printf '%s\n' "$1" 2>&1 >"$attr")"; then
+		echo "'$1' was accepted, expected EINVAL"
+		err "$LINENO"
+	fi
+	if [[ "$out" != *"Invalid argument"* ]]; then
+		echo "'$1' failed with '$out', expected EINVAL"
+		err "$LINENO"
+	fi
+	sstate="$(get_security_state)"
+	if [ "$sstate" != "unlocked" ]; then
+		echo "Incorrect security state after '$1': $sstate expected: unlocked"
+		err "$LINENO"
+	fi
+}
+
+test_5_security_reject_malformed()
+{
+	local key
+
+	setup_passphrase
+	key="$(keyctl search @u encrypted nvdimm:"$id")"
+
+	# missing key ids
+	write_malformed "disable"
+	write_malformed "erase"
+	write_malformed "overwrite"
+	write_malformed "update $key"
+	# a single id longer than the old 10 character token limit
+	write_malformed "update 12345678901"
+	# extra fields
+	write_malformed "disable $key 0"
+	write_malformed "update $key $key 0"
+
+	remove_passphrase
+}
+
 # This should always be the last nvdimm security test.
 # with security frozen, nfit_test must be removed and is no longer usable
-test_5_security_freeze()
+test_6_security_freeze()
 {
 	setup_passphrase
 	freeze_security
@@ -178,7 +222,7 @@ test_5_security_freeze()
 	fi
 }
 
-test_6_load_keys()
+test_7_load_keys()
 {
 	if keyctl search @u encrypted nvdimm:"$id"; then
 		keyctl unlink "$(keyctl search @u encrypted nvdimm:"$id")"
@@ -242,17 +286,19 @@ echo "Test 3, security setup and erase"
 test_3_security_setup_and_erase
 echo "Test 4, unlock dimm"
 test_4_security_unlock
+echo "Test 5, reject malformed security commands"
+test_5_security_reject_malformed
 
 # Freeze should always be the last nvdimm security test because it locks
 # security state and require nfit_test module unload. However, this does
 # not impact any key management testing via libkeyctl.
-echo "Test 5, freeze security"
-test_5_security_freeze
+echo "Test 6, freeze security"
+test_6_security_freeze
 
 # Load-keys is independent of actual nvdimm security and is part of key
 # mangement testing.
-echo "Test 6, test load-keys"
-test_6_load_keys
+echo "Test 7, test load-keys"
+test_7_load_keys
 
 test_cleanup
 post_cleanup

base-commit: 15e932c4e1318a9608ad9b799ad83a32a8b5970d
-- 
2.55.0

