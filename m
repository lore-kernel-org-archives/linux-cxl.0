Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001841;
	b=foaTYxpwEdKWy+uxXh1Xhn0Yvk+HT1VW18zAz3CvX+KgnL2qLq+PssnLFOR4K+9VwICq
	 SieIhR78sEumcIiYtAiVDEVLQJuGYUkbrlx3ZEyyQhnVGoI5ZS04msZKhqj2YYIlYoe9n
	 VZQurhjws04Qw4i/X/E/bb6wKj7O6OPxDFMsmtQYxAG3poIny7rofuVhgm+yTeC5bC5TD
	 DSjkJdttBwPMjB/e21B993L9W9B5GcQubd6x9OTqPUftlU7AYLumDd0AsmzI9jJHYKYtI
	 0s7OuTxAuebtztSJnC2P6WfKqcjRwbU+PBlkSLI46u2PGi/BG2UAhjIJvXKgAmpgGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=krk9h7pt6iHtpmvHA/L1FOayaEekEooRHyyg1iZ1mwg=;
	b=zluAuUJhuMSbeo9pihiy10oc23upX39LKOC4z2OKGUEwDKKCQiFXTfgh170/u2HqNPDa
	 i3X7/BzjbHqpoICHVNyHGLHSTkoqIXtumfBLtObovgNs8HsjMA4za0eW02BA85acYUvF2
	 DhfG0hNC4TPGBpMaPZzyI5t5jzB2/hQ2R7ij9YR1/nTa1SiHgf6l715cFQnwVp7rgcAqU
	 GQ5Wp8PCCfJ6i8pOrDx2h3ilOik/8zaTb40b2sV00B3anobwCLggB/m5Up3RAsnA3zhwC
	 22xc6mURsZN7KgWmneSg1zJfh/yTglOi8OUX1atUnV4IY0lGkM2nNJDfAkI+iDHs3dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjTAVFo7;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53042606A338
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 01:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53042606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjTAVFo7
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b847ab3fd3so10016423b3a.2
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 17:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001841; x=1796606641; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krk9h7pt6iHtpmvHA/L1FOayaEekEooRHyyg1iZ1mwg=;
        b=mjTAVFo7LIUJwEfyMYx4GwLvFZYkBxuO8IecxLJSOj1G4Lp64Tljugtq6E7OWV++ma
         VIeGXIm+zOuaK8kVJT6WuuY7kOD5AhnULfmpDImIqT4MnfH2Ea4ADmOyBRCRXZizP2BD
         AYBpGMwpgPzGo6WjKuUQq3zcufdKxSXbeqTEPJ1oj5Izyvl/gDsAgaMP/eSlgo/XAoGi
         OLwxl0K21RcA5oJlM6J1Zl3P1PsdmDBcQ9/dWj/qXLEnSmTsoefm6fFswTawEOX+q4XI
         QuPr8bYSLgUUf8Js4ZEhBLWHPePmR5FZfqA/kZAOnvFXFA0UV6v9AMMBMVVorD/26aMN
         17RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001841; x=1796606641;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krk9h7pt6iHtpmvHA/L1FOayaEekEooRHyyg1iZ1mwg=;
        b=2h7ep5vwGDKobzYd5v3Nylpm8eJt3qG4WA4KkQU5NAh/HxsP/1aJx14yc18TtxPGO5
         Y/7qHEqUoclS8bAxFu0+WHQ9Ludnt91yWswgyh3RvACb2Y+UECjBd6Al0O8G1O194qk7
         ik/ASY//gXClDUdRV4xkOtKx4xa0ygTJIXtNUTYYZSOouiJVSPuO42PVZ+MbWN5mAH0Q
         xMfaYz9xYCkz6EiKBKjy2wZJ1pcG8qzkncX+v1TrwiQ9aSawmSroOGj0p2wft9HzyaoY
         N1L/1CozJkfAkom0xhtlgeZSVl//aPjDnnwkEmax9nK/MhPZCMTWd8VtTWrqWEJNSVf/
         9xhg==
X-Forwarded-Encrypted: i=1; AL+hErGSqenIblsy8jrJtmCRgRTko2SCULCz8PbC/p3PZaoWnV5PQEiPBMUHUD9mkcspiA5RULI3Qcyca6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GLGjCCwwefDb5rHzzD5QRAJxfeULfuDbOkihqeJOzyZ89w7sq
	JYTZXXSjFelbg/TmG7nLxuuVhSXd1hvia0YNRaR41mxWqXqTwaRKWudz+FuuzXgxKIk6XDPzSZM
	8Q5bvZqpl5FrYZygrDHXNdp67Sg==
X-Received: from pfei7-n1.prod.google.com ([2002:a05:6a00:c047:10b0:89f:4f8e:282d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4d8f:b0:870:c2db:da2c with SMTP id d2e1a72fcca58-8d7141cf1d8mr2735985b3a.25.1796001840462;
 Sun, 29 Nov 2026 17:24:00 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:54 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-6-souravpanda@google.com>
Subject: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a kselftest for hole punching on device-dax.  It needs a device
whose provider supports discard and skips otherwise.  DAXDEV selects the
device and defaults to /dev/dax0.0.

The test checks that bad arguments are rejected (unaligned or
out-of-range offsets and lengths, and modes other than PUNCH_HOLE |
KEEP_SIZE), that mmap() refuses an offset that is not aligned to the
device, that fallocate() and madvise(MADV_REMOVE) zero exactly the
requested range and leave its neighbours alone, and that data survives
close() and munmap().

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 250 +++++++++++++++++++
 3 files changed, 254 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c

diff --git a/tools/testing/selftests/dax/.gitignore b/tools/testing/selftests/dax/.gitignore
new file mode 100644
index 0000000000000..33e329fbff967
--- /dev/null
+++ b/tools/testing/selftests/dax/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+devdax_discard
diff --git a/tools/testing/selftests/dax/Makefile b/tools/testing/selftests/dax/Makefile
index 25a4f3d73a5ba..e218839319319 100644
--- a/tools/testing/selftests/dax/Makefile
+++ b/tools/testing/selftests/dax/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
-all:
+CFLAGS += -Wall -O2 $(KHDR_INCLUDES)
 
 TEST_PROGS := dax-kmem-hotplug.sh
+TEST_GEN_PROGS := devdax_discard
 
 include ../lib.mk
diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testing/selftests/dax/devdax_discard.c
new file mode 100644
index 0000000000000..4fae31b186d8d
--- /dev/null
+++ b/tools/testing/selftests/dax/devdax_discard.c
@@ -0,0 +1,250 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Selftests for device-dax fallocate() discard (drivers/dax/device.c).
+ *
+ * Requires a discard-capable device-dax instance (for example, a virtio-pmem
+ * backed device-dax instance with VIRTIO_PMEM_F_DISCARD negotiated).  Select
+ * the device via DAXDEV=/dev/daxX.Y (default /dev/dax0.0); the tests skip
+ * when the device is absent or reports discard_granularity == 0.
+ *
+ * Semantics under test:
+ *   fallocate(fd, PUNCH_HOLE|KEEP_SIZE, off, len)  discard
+ *   madvise(MADV_REMOVE)                           discard through a mapping
+ *   close() / munmap()                             preserves data (PMEM)
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/falloc.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define DEFAULT_DAXDEV	"/dev/dax0.0"
+#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
+
+static const char *daxdev(void)
+{
+	const char *p = getenv("DAXDEV");
+
+	return p && *p ? p : DEFAULT_DAXDEV;
+}
+
+static int sysfs_read(int fd, const char *attr, char *buf, size_t len)
+{
+	struct stat st;
+	char path[256];
+	ssize_t n;
+	int sfd;
+
+	if (fstat(fd, &st) || !S_ISCHR(st.st_mode))
+		return -1;
+	snprintf(path, sizeof(path), "/sys/dev/char/%u:%u/%s",
+		 major(st.st_rdev), minor(st.st_rdev), attr);
+	sfd = open(path, O_RDONLY);
+	if (sfd < 0)
+		return -1;
+	n = read(sfd, buf, len - 1);
+	close(sfd);
+	if (n < 0)
+		return -1;
+	buf[n] = '\0';
+	return 0;
+}
+
+static long long sysfs_num(int fd, const char *attr)
+{
+	char buf[64];
+
+	if (sysfs_read(fd, attr, buf, sizeof(buf)))
+		return -1;
+	return strtoll(buf, NULL, 0);
+}
+
+static int open_dev(void)
+{
+	return open(daxdev(), O_RDWR | O_CLOEXEC);
+}
+
+static int all_bytes(const unsigned char *p, size_t len, unsigned char v)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	size_t i;
+
+	for (i = 0; i < len; i += page)
+		if (p[i] != v || p[i + page - 1] != v)
+			return 0;
+	return 1;
+}
+
+FIXTURE(dax)
+{
+	int fd;
+	size_t size;		/* device size */
+	size_t align;		/* device mapping alignment */
+	size_t granularity;	/* provider discard granularity */
+	size_t region;		/* test window: >= align and >= 4 * granularity */
+};
+
+FIXTURE_SETUP(dax)
+{
+	long long gran, sz, al;
+
+	self->fd = open_dev();
+	if (self->fd < 0)
+		SKIP(return, "cannot open %s: %s", daxdev(), strerror(errno));
+	gran = sysfs_num(self->fd, "discard_granularity");
+	if (gran <= 0)
+		SKIP(return, "%s: discard_granularity <= 0", daxdev());
+	sz = sysfs_num(self->fd, "size");
+	al = sysfs_num(self->fd, "align");
+	ASSERT_GT(sz, 0LL);
+	ASSERT_GT(al, 0LL);
+	self->granularity = (size_t)gran;
+	self->size = (size_t)sz;
+	self->align = (size_t)al;
+	self->region = self->align > 4 * self->granularity ?
+		       self->align : 4 * self->granularity;
+	if (self->region % self->align)
+		self->region = ((self->region + self->align - 1) /
+				self->align) * self->align;
+	ASSERT_LE(self->region, self->size);
+}
+
+FIXTURE_TEARDOWN(dax)
+{
+	if (self->fd >= 0) {
+		close(self->fd);
+		self->fd = -1;
+	}
+}
+
+TEST_F(dax, invalid_arguments)
+{
+	size_t g = self->granularity;
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+
+	EXPECT_EQ(fallocate(self->fd, 0, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	if (g > page) {
+		EXPECT_EQ(fallocate(self->fd, DISCARD, page, g), -1);
+		EXPECT_EQ(errno, EINVAL);
+		EXPECT_EQ(fallocate(self->fd, DISCARD, 0, g + page), -1);
+		EXPECT_EQ(errno, EINVAL);
+	}
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size, g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size - g, 2 * g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_ZERO_RANGE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_PUNCH_HOLE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+}
+
+TEST_F(dax, mmap_rejects_unaligned_offset)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	void *res, *hint, *p;
+
+	if (self->align <= page || self->size < self->align + self->granularity)
+		SKIP(return, "device align/size too small for unaligned offset test");
+
+	/* Obtain an align-aligned VA hint without relying on kernel placement. */
+	res = mmap(NULL, 2 * self->align, PROT_NONE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(res, MAP_FAILED);
+	hint = (void *)(((uintptr_t)res + self->align - 1) &
+			~(self->align - 1));
+	ASSERT_EQ(munmap(res, 2 * self->align), 0);
+
+	/* Page-aligned but sub-align offset must fail even with aligned VA. */
+	p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, page);
+	EXPECT_EQ(p, MAP_FAILED);
+	EXPECT_EQ(errno, EINVAL);
+	if (p != MAP_FAILED)
+		munmap(p, self->align);
+
+	/*
+	 * On align > granularity (e.g. 1 GiB align with 2 MiB discard),
+	 * a granularity-aligned offset is still unaligned for the device's
+	 * compound folio size and must fail.
+	 */
+	if (self->align > self->granularity) {
+		p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+			 self->fd, self->granularity);
+		EXPECT_EQ(p, MAP_FAILED);
+		EXPECT_EQ(errno, EINVAL);
+		if (p != MAP_FAILED)
+			munmap(p, self->align);
+	}
+}
+
+TEST_F(dax, discard_reads_zero)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+
+	memset(p, 0xa5, 3 * g);
+	ASSERT_TRUE(all_bytes(p, 3 * g, 0xa5));
+
+	/* explicit discard of the first granularity unit */
+	ASSERT_EQ(fallocate(self->fd, DISCARD, 0, g), 0);
+	EXPECT_TRUE(all_bytes(p, g, 0));
+	EXPECT_TRUE(all_bytes(p + g, 2 * g, 0xa5));
+
+	/* madvise(MADV_REMOVE) of the second unit goes through the same path */
+	ASSERT_EQ(madvise(p + g, g, MADV_REMOVE), 0);
+	EXPECT_TRUE(all_bytes(p + g, g, 0));
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xa5));
+
+	/* the discarded range is still usable afterwards */
+	memset(p, 0x3c, g);
+	EXPECT_TRUE(all_bytes(p, g, 0x3c));
+
+	EXPECT_EQ(munmap(p, self->region), 0);
+}
+
+TEST_F(dax, close_preserves_data)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+	int fd2;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+	memset(p + 2 * g, 0xee, g);
+
+	ASSERT_EQ(munmap(p, self->region), 0);
+	ASSERT_EQ(close(self->fd), 0);
+	self->fd = -1;
+
+	/* Reopening must observe previously written data until discarded. */
+	fd2 = open_dev();
+	ASSERT_GE(fd2, 0);
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED, fd2,
+		 0);
+	ASSERT_NE(p, MAP_FAILED);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xee));
+
+	/* Clean up with an explicit discard. */
+	EXPECT_EQ(fallocate(fd2, DISCARD, 2 * g, g), 0);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0));
+	EXPECT_EQ(munmap(p, self->region), 0);
+	EXPECT_EQ(close(fd2), 0);
+}
+
+TEST_HARNESS_MAIN
-- 
2.56.1.839.g22a8290db9-goog

