Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517967;
	b=N8gOyb1hKg2p4PZo5ZRYK80zqS2KAp39YU6vWDU+kFdyKTkpjP5LZgcY9fN/17tP47VY
	 GBn6Avj4KoH+u4Z5/0sprAHnm40fobYZXmgDwSvBdOfLniYnTxaz/7HBInmkzapCpEEGi
	 WmZXZdJXuiBVQUH4eeTILm2WVeoj0a4xMwMNNar02L3A8V1x/jDIJlJh8GsHYnRCvBBa+
	 rpAm6/JmWBCG1nMR5Uwh/VZ7TVgcNqUa4V9IvCUFapBH/45d5U3xeY0scXFpapHEz6fam
	 aKr7Pu6k/OHPEyKqELFbmbiJj238GLFb/zOwG3d+hIwTNyuGRa03zFu86a69nLOtx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aaFgEIruMfuOAofNd1yzbMQdIiZcjPchOpPW9c6y5O0=;
	b=q8fhrSGNHXIZCH1/Kpo+mL7YFyUoNRBRo3J08wvYlctjwg35HARchpoA9MOTjAhm3UOp
	 +UZWtCenkK9a1dV6FzWctSADpG6a4kTKxuDtL8Qb0naf7KO7Zi7SMIT4swKBFCzctqk4i
	 +sIhBJ1IWr2Sw6REhs/Td/mPoUnW1a95OQaMyBb6uYaZV5ut4gJskx6l93m5j6jDNHWPv
	 dQ2YzMmEQuO6xfW5vvsJIrL1HSjBzoeokZRpatHthzAe+DKIggj4QJwWt3tO4VyeDmTRV
	 woLIBNcPwXKi90W6vpDMEACxyg9gdfJlFW+zxp4838BlLDtddnSIdocAlLuO1JJuAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6qP94mj;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D59606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 14:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6qP94mj
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1ded16011so478388a12.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517966; x=1798122766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aaFgEIruMfuOAofNd1yzbMQdIiZcjPchOpPW9c6y5O0=;
        b=x6qP94mjyIHc41gGLieVKXPRMhk63q+K7DNqb5Dic2YiaQ/0zK5UNaI4G8BQuDPW8N
         EKEE3OePUOGfsK8gCVX6Z9ZLGxXeNVXj/V77iY49AA+iplgs0lYtaNDv/bYO5W6scKyi
         1qOeqIJUz+OMGd4JSo3soqiISR46DIujgeWzRhG/NqdADFehec/2PKR331wtvkhgBHoL
         nb2YhuigiCGAuJlwVyQc8c4UhUuO/Y+MKfG3J9lKjagiNJetGxmUj1b/N2gokP+Ww42e
         1e4my6KgeK/iOBJdDcH16QCOpgWp03bQL0Jv7m/UIi2Tbu0EXL29YaMztBXJuLvSCVC5
         l8Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517966; x=1798122766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aaFgEIruMfuOAofNd1yzbMQdIiZcjPchOpPW9c6y5O0=;
        b=ATTCYP8+TEaZ+5yrnQepiGPWSnDK8ME/fgfNJ4C7F/m5jKTLTjrBfdjSzTYQd3rhrm
         Rnv/X4XZg9jXy2mTCC5vreoJ0DUjg0zJh4GKSPvyDKyXNaDOuVyhe4lQlLvzqqs4WA2o
         Xw8EOBA2HfI8Pqg6S9F3Vp29bEg5pejlaIIoadCUWgaJi8qwZt52mosJMD4q0weOgCZV
         dvHJvt4gDIdJFT15ZM9so3cNV7z12IPMRJ3Jzxki/o0dMSvtmhQzvD+2SvepmooofxKm
         giyv31TAb/aen0VLnUn4SCDGd9d54n/GZRs9CpP0KKMi52DkfxsNzxihJcqB4teU55Xp
         TbKQ==
X-Gm-Message-State: AB4q+uH98WIKq901J3ryRrZAfsAcAJa+tz6VAbLBRMoa03a+cr5/fW38
	Eom+0MN8WIk2zFffd6/kFx8cIsnz8QkIKhH4cDWzCS43UVRtTDoLm9WE
X-Gm-Gg: AZFdTZdiUEHH2utSPfrt0N2lSsJWnQABiEzBT3Sb7n7ovxR4Ym1l/Lk7wRFT22QhSIB
	gUu2rk1DPqsDq/5YvpYle5woPLUZ4lRYg0dJ1gkT0LqAqlgjfnGZMMr/O2TlgMJaRyV/iQWabrH
	j4v4YC7b/1C9YlDVi1YOXz+koRTE8uvfqo7sA9URICI8UXWHN15R+IPUO0tp2Ujmr8E0L/y+X6m
	lUZlhSEdzzZY2dR+A6fu5zgape00f4ecZRD3Z+uwv4bUOdTUU0n+6SygcVaebLyk0Az1e4oGsGs
	1sFobrfU3P250/8IZQaq9bpWsp3oUuyuMyM6rz9CA4Zp7bzvRq1KT2Pzzf/LtibPY+Fx+tLgooC
	GPfuBJJpkAY4213kjcbEElIzn39laaT9PfaVS7hB9brbLgD1QrWtY5/oHN6ZHzv4zNYF8VJDAD3
	2d9yiWElIiFQq0Tm0sQjogSDA63ga4VdV85HlfLdeqxChixmmWMsXZh44i7GPB79rxyelsJpU8P
	gQqj0u43tVRv6UHSz9PMU4Jc3CScz628ptkWWQMZ4KEak49wCWu97rNhkQEfFqjTqqS2CtmmVAj
	c8Law/HOSsibwSFhaT13MFYcksCmA3GkcACncqwqHSQuIPVSSCf22+IE2++d5U4h
X-Received: by 2002:a17:90b:570f:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3b97020ae80mr1752165a91.63.1797517965653;
        Thu, 17 Dec 2026 06:32:45 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm8937570b3a.19.2026.12.17.06.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:32:45 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	alison.schofield@intel.com
Subject: [ndctl PATCH v2] cxl/memdev: fail update-firmware --wait when the upload failed
Date: Thu, 17 Dec 2026 23:32:41 +0900
Message-Id: <20261217143241.291963-1-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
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

'cxl update-firmware -F <file> --wait' returns 0 even when the upload
was cancelled or failed, so a script cannot tell a failed update from a
successful one.

Add cxl_memdev_fw_update_get_error() to libcxl, which reads the
firmware loader's 'error' attribute ("<status>:<error>", empty after a
successful upload). After waiting, fail and print it if it is not
empty. It covers every stage of the upload, unlike the remaining_size
left by a failed transfer.

Only check an upload started by the same command, as the attribute is
reset only when the next upload starts. With --wait alone the command
keeps returning 0.

Document the new call and the behavior, and add a test that cancels a
blocking update and expects it to fail.

Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
v2:
- Read the loader's error attribute through a new libcxl call, and print
  it (Alison)
- Document the call and the --wait behavior (Alison)
- Shorten the comment, stop the background update when the test fails,
  and expect exit status 1 exactly (Alison)
- Former patch 3 of v1, as a single patch. Patches 1 and 2 were applied.

v1: https://lore.kernel.org/nvdimm/20261121120506.1562043-4-unsung0317@gmail.com/

Test details

  On ndctl pending (v86), in a QEMU guest on cxl/next 5ee57f66c2 with
  cxl_test, test/cxl-update-firmware.sh passes. A blocking update
  cancelled during the transfer prints
  "mem10: firmware update failed: transferring:user-abort" and exits 1.
  '--wait' alone exits 0. Only the cancel case is tested.

 Documentation/cxl/cxl-update-firmware.txt |  6 ++++
 Documentation/cxl/lib/libcxl.txt          | 20 +++++++++++
 cxl/lib/libcxl.c                          | 25 ++++++++++++++
 cxl/lib/libcxl.sym                        |  5 +++
 cxl/lib/private.h                         |  1 +
 cxl/libcxl.h                              |  2 ++
 cxl/memdev.c                              | 19 +++++++++++
 test/cxl-update-firmware.sh               | 41 +++++++++++++++++++++++
 8 files changed, 119 insertions(+)

diff --git a/Documentation/cxl/cxl-update-firmware.txt b/Documentation/cxl/cxl-update-firmware.txt
index b7342aa..95dcc95 100644
--- a/Documentation/cxl/cxl-update-firmware.txt
+++ b/Documentation/cxl/cxl-update-firmware.txt
@@ -76,6 +76,12 @@ include::bus-option.txt[]
 	it will initiate a wait on any current in-progress firmware
 	updates, and then return.
 
+	With a firmware-file, the command fails if the firmware loader
+	reports an error for the upload, for example because it was
+	cancelled, timed out, or was rejected by the device. The error is
+	printed in the form <status>:<error>, where <status> is the stage
+	the upload had reached, such as "transferring:user-abort".
+
 include::verbose-option.txt[]
 
 include::../copyright.txt[]
diff --git a/Documentation/cxl/lib/libcxl.txt b/Documentation/cxl/lib/libcxl.txt
index 5fabb99..205fa69 100644
--- a/Documentation/cxl/lib/libcxl.txt
+++ b/Documentation/cxl/lib/libcxl.txt
@@ -127,6 +127,26 @@ destructive as ripping a DIMM out of a running system. Like all other
 libcxl calls that mutate the system state or divulge security sensitive
 information this call requires root / CAP_SYS_ADMIN.
 
+=== MEMDEV: Firmware update
+----
+int cxl_memdev_fw_update_get_error(struct cxl_memdev *memdev, char *buf,
+				   unsigned int len);
+----
+cxl_memdev_fw_update_get_error() copies the result of the most recent
+firmware upload to @memdev into @buf, as reported by the 'error' attribute
+of the kernel firmware loader. The string has the form "<status>:<error>",
+where <status> is the stage the upload had reached when it failed and
+<error> is the reason, for example "transferring:user-abort" or
+"transferring:timeout". An upload that completed without error yields an
+empty string.
+
+It returns 0 on success, or a negative errno: -EBUSY while an upload is
+still in progress, see cxl_memdev_fw_update_in_progress(), -EINVAL if @len
+is 0, and -ENOSPC if @buf is too small.
+
+The loader keeps the result of an upload until the next upload starts, so
+the string can describe an upload from an earlier command.
+
 === MEMDEV: Commands
 ----
 struct cxl_cmd *cxl_cmd_new_raw(struct cxl_memdev *memdev, int opcode);
diff --git a/cxl/lib/libcxl.c b/cxl/lib/libcxl.c
index 23de94f..b36e3f2 100644
--- a/cxl/lib/libcxl.c
+++ b/cxl/lib/libcxl.c
@@ -78,6 +78,7 @@ static void free_fwl(struct cxl_fw_loader *fwl)
 		free(fwl->remaining);
 		free(fwl->cancel);
 		free(fwl->status);
+		free(fwl->error);
 		free(fwl);
 	}
 }
@@ -1325,6 +1326,9 @@ static int add_cxl_memdev_fwl(struct cxl_memdev *memdev,
 	if (asprintf(&fwl->status, "%s/firmware/%s/status", cxlmem_base,
 		     devname) < 0)
 		goto err_read;
+	if (asprintf(&fwl->error, "%s/firmware/%s/error", cxlmem_base,
+		     devname) < 0)
+		goto err_read;
 
 	memdev->fwl = fwl;
 	return 0;
@@ -1841,6 +1845,27 @@ out_close:
 	return rc;
 }
 
+CXL_EXPORT int cxl_memdev_fw_update_get_error(struct cxl_memdev *memdev,
+					      char *buf, unsigned int len)
+{
+	struct cxl_ctx *ctx = cxl_memdev_get_ctx(memdev);
+	struct cxl_fw_loader *fwl = memdev->fwl;
+	char attr[SYSFS_ATTR_SIZE];
+	int rc;
+
+	if (!len)
+		return -EINVAL;
+
+	rc = sysfs_read_attr(ctx, fwl->error, attr);
+	if (rc < 0)
+		return rc;
+
+	if (snprintf(buf, len, "%s", attr) >= (int)len)
+		return -ENOSPC;
+
+	return 0;
+}
+
 CXL_EXPORT int cxl_memdev_cancel_fw_update(struct cxl_memdev *memdev)
 {
 	struct cxl_ctx *ctx = cxl_memdev_get_ctx(memdev);
diff --git a/cxl/lib/libcxl.sym b/cxl/lib/libcxl.sym
index 599d45e..04eb97a 100644
--- a/cxl/lib/libcxl.sym
+++ b/cxl/lib/libcxl.sym
@@ -326,3 +326,8 @@ global:
 	cxl_decoder_is_back_invalidate_capable;
 	cxl_decoder_is_back_invalidate;
 } LIBCXL_12;
+
+LIBCXL_14 {
+global:
+	cxl_memdev_fw_update_get_error;
+} LIBCXL_13;
diff --git a/cxl/lib/private.h b/cxl/lib/private.h
index e5e532c..a0af5d7 100644
--- a/cxl/lib/private.h
+++ b/cxl/lib/private.h
@@ -27,6 +27,7 @@ struct cxl_fw_loader {
 	char *remaining;
 	char *cancel;
 	char *status;
+	char *error;
 };
 
 enum cxl_fwl_loading {
diff --git a/cxl/libcxl.h b/cxl/libcxl.h
index fcc1340..e32e869 100644
--- a/cxl/libcxl.h
+++ b/cxl/libcxl.h
@@ -80,6 +80,8 @@ int cxl_memdev_get_ram_qos_class(struct cxl_memdev *memdev);
 const char *cxl_memdev_get_firmware_verison(struct cxl_memdev *memdev);
 bool cxl_memdev_fw_update_in_progress(struct cxl_memdev *memdev);
 size_t cxl_memdev_fw_update_get_remaining(struct cxl_memdev *memdev);
+int cxl_memdev_fw_update_get_error(struct cxl_memdev *memdev, char *buf,
+				   unsigned int len);
 int cxl_memdev_update_fw(struct cxl_memdev *memdev, const char *fw_path);
 int cxl_memdev_cancel_fw_update(struct cxl_memdev *memdev);
 int cxl_memdev_wait_sanitize(struct cxl_memdev *memdev, int timeout_ms);
diff --git a/cxl/memdev.c b/cxl/memdev.c
index 7f0d021..20284f0 100644
--- a/cxl/memdev.c
+++ b/cxl/memdev.c
@@ -798,6 +798,25 @@ static int action_update_fw(struct cxl_memdev *memdev,
 	if (param.wait) {
 		while (cxl_memdev_fw_update_in_progress(memdev))
 			sleep(1);
+		/*
+		 * Only check an upload started here. A stale value may be from
+		 * an earlier one.
+		 */
+		if (param.fw_file && !rc) {
+			char error[64];
+
+			rc = cxl_memdev_fw_update_get_error(memdev, error,
+							    sizeof(error));
+			if (rc) {
+				log_err(&ml,
+					"%s: failed to read the firmware update result: %s\n",
+					devname, strerror(-rc));
+			} else if (error[0]) {
+				log_err(&ml, "%s: firmware update failed: %s\n",
+					devname, error);
+				rc = -EIO;
+			}
+		}
 	}
 
 	flags = UTIL_JSON_FIRMWARE;
diff --git a/test/cxl-update-firmware.sh b/test/cxl-update-firmware.sh
index e93bb00..7dcaa22 100755
--- a/test/cxl-update-firmware.sh
+++ b/test/cxl-update-firmware.sh
@@ -190,10 +190,51 @@ test_cancel()
 	rm "$file"
 }
 
+stop_blocking_update()
+{
+	# stop the background 'update-firmware -F --wait', so a failure does
+	# not leave it running
+	"$CXL" update-firmware -b "$CXL_TEST_BUS" --cancel "$mem" || true
+	kill "$pid" 2>/dev/null || true
+	wait "$pid" 2>/dev/null || true
+}
+
+test_cancel_blocking()
+{
+	file="$(mk_fw_file 16)"
+	mem="$(find_memdevs 1)"
+	log="$(mktemp -p /tmp fw_log_XXXX)"
+	timeout 30 "$CXL" update-firmware -b "$CXL_TEST_BUS" -F "$file" --wait "$mem" 2> "$log" &
+	pid=$!
+	trap 'stop_blocking_update; err $LINENO' ERR
+	waited=0
+	while [[ "$("$CXL" list -m "$mem" -F |
+		   jq -r '.[].firmware.fw_update_in_progress')" != "true" ]]; do
+		if (( waited == 10 )); then
+			err "$LINENO" stop_blocking_update
+		fi
+		sleep 1
+		waited="$((waited + 1))"
+	done
+	do_update_fw --cancel "$mem"
+	# the cancelled -F --wait must return, and must fail with EXIT_FAILURE
+	wait_rc=0
+	wait "$pid" || wait_rc="$?"
+	trap 'err $LINENO' ERR
+	if (( wait_rc != 1 )); then
+		err "$LINENO"
+	fi
+	# the error reported by the firmware loader is part of the diagnostic
+	grep -q "user-abort" "$log" || err "$LINENO"
+	validate_fw_update_idle "$("$CXL" list -m "$mem" -F)"
+	rm "$file" "$log"
+}
+
 test_blocking_update
 test_nonblocking_update
 test_multiple_memdev
 test_cancel
+test_cancel_blocking
 
 check_dmesg "$LINENO"
 modprobe -r cxl_test

base-commit: 1a23dd595ab1398b227b9fa359a51a6a8f927984
-- 
2.34.1

