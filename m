Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302952;
	b=KkxoGzlIw6fgOjS6d/W0DJxFiE52J/s3McqmLJY8wGMrNXFD1CP3gYcWBeIEKr6q361L
	 kvnIq26P477A1GrPQgYg2rFGh3Udo9BYSbMIc6on1whx1mUkjoPTXRuISnIGJAkZwaRv1
	 U2XoWu+5PEo49e+SnXLSxwEkRpbdpf7ecYqg63ZLadkGoTHgpgA4DQK2Phu1Y5pPKZV4v
	 /NPNW00pK7s8WRT2/QvE2TZje2LOgEW/yzGIPSKv7nNDihOZRAJPtXg1U0YZo+Yq/7JfB
	 iiURjsCBnK51ImMexP/X96079QosYzZaldl0FrQD1pzzpqqfKMbsrN2QlK5KW+1VwLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302952;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=lpt41Pyhh+k2tuEL6IqA9Cc1fjY7bs+fbMxUNMTQKxM=;
	b=TnL0kvgPfAqngzV2Mi0c0R4bXFAlI50OGOVJhc6ANc+nqmjx5Ak99gJweSpKjlrhuQO2
	 POBpDwFwf6sQfxVjqCbkDYpvUKnACQ0bOZAN4DeYMQCNU76RH2Kd9CoN/h5K7alpZUW0v
	 hn6HxAuXCZ9p6nGqefd32n5sUXV6Yt63NR8LdRo8xH8gAQarlznOk7H1zvi+TFWGmnE+u
	 vw5tgDEh8EphrEksH3iQvWdh83erkS+OgFQwmXHQgF6G+7821Mdhpj87lcZU/vPpxZiBX
	 FiErmYEyMaT/owY+6fa1C+uFxUJJ7crH/ePJPoCcl8VWExsOawqgP186DFk/Cnrb8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kP5hHqyE;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9301F606A32E;
	Tue, 15 Dec 2026 02:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9301F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kP5hHqyE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lp
	t41Pyhh+k2tuEL6IqA9Cc1fjY7bs+fbMxUNMTQKxM=; b=kP5hHqyEyO2hBnwni4
	G3Ysj0k53KxjV6cWJfQ7m9RtrRs7WjbLsbsMbg2cSRc3FxDqyTOflJtMkioeUT3Y
	6lz6Cc/Wvg9IyOzj26aKf+AC+gtmpEX6noyT2W2M/Nsf9+WrOSb7VVbxm9bSZTaj
	9yFFfhy8AdSUSQgVLVTwheUvw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UBtqiBrinYcMA--.14090S2;
	Tue, 15 Dec 2026 10:48:15 +0800 (CST)
From: Yongxin Yang <yangyongxin@kylinos.cn>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Richard Cheng <icheng@nvidia.com>,
	Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Len Brown <lenb@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Robert Richter <rrichter@amd.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	linux-cxl@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12] cxl/core: Create EINJ debugfs files when EINJ is initialized
Date: Tue, 15 Dec 2026 10:48:13 +0800
Message-Id: <20261215024813.710553-1-yangyongxin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PigvCgB39UBtqiBrinYcMA--.14090S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3CF48Zr43Aw13ur17tr43ZFb_yoW8GrW8Wo
	Z3GFWYgFn8GF1fCa17ZF15Ar9xWw40g39xtFyYqrZ8Zan7tF4vqr43trnxJa9xJrWrXrnx
	G3sFqw17JF4kJF18n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcwIDUUUUU
Sender: yang_yongxin123@163.com
X-CM-SenderInfo: 51dqwsp1rqw5tlqrjji6rwjhhfrp/xtbC4w+oRmsgqm+75gAA3R

einj_types under /sys/kernel/debug/cxl/ and the per-port einj_inject files
are how ndctl learns that CXL protocol error injection is available, so
they must exist where it works and stay absent where it does not.

With cxl_core built in, cxl_core_init() runs at subsys_initcall and
einj_init() at device_initcall, so the is_initialized() check there
always reads false and einj_types is never created.  Register
cxl_einj_debugfs_setup() with einj_cxl_register_ready_cb(); EINJ invokes
it from einj_cxl_notify_ready() once it is up, which creates einj_types
and the dport directories skipped before that point.  The three helpers
check einj_cxl_is_initialized() and return -ENODEV until then.

Ownership is split so that neither side relies on initcall order.  EINJ
owns the callback readiness state and the serialization:
einj_cxl_notify_ready() marks the callback side ready and takes any
pending callback under einj_cxl_ready_lock, while
einj_cxl_register_ready_cb() checks that same state and queues the
callback or selects it to run immediately.  The callback runs under
einj_cxl_ready_lock and only once, whether it is registered before or
after EINJ initializes; canceling it with einj_cxl_register_ready_cb(NULL)
therefore waits for an in-flight callback before returning, so cxl_core
cannot be unloaded while cxl_einj_debugfs_setup() is still running.
cxl_core owns only the debugfs layout: it registers
cxl_einj_debugfs_setup() in cxl_core_init(), cancels it in
cxl_core_exit(), and gates its file helpers on
einj_cxl_is_initialized().

The dport walk runs from an initcall and can overlap with a cxl_acpi probe
that is still in flight.  Root-port dports are released by devres on the
upstream port device rather than on the cxl_port device, so take the dport
host lock as well as the port lock; otherwise the walk can dereference a
dport that probe teardown is freeing.

Test on a host with an EINJ table.  With CONFIG_CXL_BUS=y and
CONFIG_ACPI_APEI_EINJ=y (CONFIG_ACPI_APEI_EINJ_CXL defaults to y),
einj_types and the dport directories are missing before the change and
appear after it, and writing a type from einj_types to a port's
einj_inject reaches the dport path.  With both set to m, cxl_core depends
on einj, so einj comes up first and the files appear when cxl_core loads.
On a host without an EINJ table neither file appears.

Link: https://lore.kernel.org/all/20261104061256.1449275-1-yangyongxin@kylinos.cn/
Fixes: 8039804cfa73 ("cxl/core: Add CXL EINJ debugfs files")
Signed-off-by: Yongxin Yang <yangyongxin@kylinos.cn>
---

Changes in v12:
- Invoke the ready callback with einj_cxl_ready_lock held, in both
  einj_cxl_notify_ready() and the already-ready path of
  einj_cxl_register_ready_cb(), so a concurrent cancellation from
  cxl_core_exit() waits for an in-flight cxl_einj_debugfs_setup() before
  returning and cxl_core cannot be unloaded while its callback runs
  (reported by Sashiko AI review).

Changes in v11:
- Track the callback readiness state under einj_cxl_ready_lock inside
  EINJ, exchange the callback between einj_cxl_register_ready_cb() and
  einj_cxl_notify_ready() under that lock, and invoke it after unlocking
  so cxl_core no longer relies on initcall ordering or the module
  dependency between cxl_core and einj (reviewed by Richard Cheng).
- Publish and read einj_initialized with WRITE_ONCE() / READ_ONCE().
- Describe the ownership boundary and synchronization design in the
  commit message.

Changes in v10:
- Take the dport host lock while walking port->dports, so the walk cannot
  race with root-port dport teardown (reported by Sashiko AI review).
- Document that einj_cxl_register_ready_cb() takes a single registrant and
  relies on initcall ordering.

Changes in v9:
- Add the v7 -> v8 changelog that was missing from the v8 posting.
  No code changes.

Changes in v8:
- Go back to einj_cxl_is_initialized() as the creation condition and drop
  the IS_ENABLED(CONFIG_ACPI_APEI_EINJ_CXL) test from v7. The files must
  exist where injection works and stay absent where it does not.
- Move the creation out of cxl_core_init() (subsys_initcall, always runs
  before einj_init()) into a new einj_cxl_register_ready_cb() callback run
  from einj_cxl_notify_ready(). This makes einj_types appear in the
  built-in case.
- From the same callback, walk cxl_bus_type to create the dport
  directories skipped before EINJ came up, skipping any that already
  exist (debugfs_lookup()).
- Move the einj_cxl_is_initialized() check into all three helpers and drop
  the duplicate check in cxl_einj_inject().
- Add einj_cxl_register_ready_cb() in include/cxl/einj.h and
  einj_cxl_notify_ready() in apei-internal.h with a !CONFIG stub;
  cxl_core_exit() cancels the registration.
- Move the static cxl_debugfs definition above its first user.
---
 drivers/acpi/apei/apei-internal.h |  7 +++
 drivers/acpi/apei/einj-core.c     |  6 ++-
 drivers/acpi/apei/einj-cxl.c      | 56 +++++++++++++++++++++++-
 drivers/cxl/core/port.c           | 71 ++++++++++++++++++++++++++++---
 include/cxl/einj.h                |  3 ++
 5 files changed, 134 insertions(+), 9 deletions(-)

diff --git a/drivers/acpi/apei/apei-internal.h b/drivers/acpi/apei/apei-internal.h
index 77c10a7a7a9f..5fb28cb4c7aa 100644
--- a/drivers/acpi/apei/apei-internal.h
+++ b/drivers/acpi/apei/apei-internal.h
@@ -137,6 +137,13 @@ int einj_error_inject(u32 type, u32 flags, u64 param1, u64 param2, u64 param3,
 int einj_cxl_rch_error_inject(u32 type, u32 flags, u64 param1, u64 param2,
 			      u64 param3, u64 param4);
 bool einj_is_cxl_error_type(u64 type);
+
+/* Notified from einj_init() once the CXL side may set up its debugfs */
+#if IS_ENABLED(CONFIG_ACPI_APEI_EINJ_CXL)
+void einj_cxl_notify_ready(void);
+#else
+static inline void einj_cxl_notify_ready(void) { }
+#endif
 int einj_validate_error_type(u64 type);
 
 #ifndef ACPI_EINJ_CXL_CACHE_CORRECTABLE
diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
index 1f3fa2278584..d3c953e304dc 100644
--- a/drivers/acpi/apei/einj-core.c
+++ b/drivers/acpi/apei/einj-core.c
@@ -1187,8 +1187,10 @@ static int __init einj_init(void)
 
 	einj_dev = faux_device_create("acpi-einj", NULL, &einj_device_ops);
 
-	if (einj_dev)
-		einj_initialized = true;
+	if (einj_dev) {
+		WRITE_ONCE(einj_initialized, true);
+		einj_cxl_notify_ready();
+	}
 
 	return 0;
 }
diff --git a/drivers/acpi/apei/einj-cxl.c b/drivers/acpi/apei/einj-cxl.c
index e70a416ec925..3c2ae54a9a7f 100644
--- a/drivers/acpi/apei/einj-cxl.c
+++ b/drivers/acpi/apei/einj-cxl.c
@@ -30,6 +30,9 @@ int einj_cxl_available_error_type_show(struct seq_file *m, void *v)
 	int cxl_err, rc;
 	u32 available_error_type = 0;
 
+	if (!einj_cxl_is_initialized())
+		return -ENODEV;
+
 	rc = einj_get_available_error_type(&available_error_type, ACPI_EINJ_GET_ERROR_TYPE);
 	if (rc)
 		return rc;
@@ -72,6 +75,9 @@ int einj_cxl_inject_rch_error(u64 rcrb, u64 type)
 {
 	int rc;
 
+	if (!einj_cxl_is_initialized())
+		return -ENODEV;
+
 	/* Only CXL error types can be specified */
 	if (!einj_is_cxl_error_type(type))
 		return -EINVAL;
@@ -90,6 +96,9 @@ int einj_cxl_inject_error(struct pci_dev *dport, u64 type)
 	u64 param4 = 0;
 	int rc;
 
+	if (!einj_cxl_is_initialized())
+		return -ENODEV;
+
 	/* Only CXL error types can be specified */
 	if (!einj_is_cxl_error_type(type))
 		return -EINVAL;
@@ -108,6 +117,51 @@ EXPORT_SYMBOL_NS_GPL(einj_cxl_inject_error, "CXL");
 
 bool einj_cxl_is_initialized(void)
 {
-	return einj_initialized;
+	return READ_ONCE(einj_initialized);
 }
 EXPORT_SYMBOL_NS_GPL(einj_cxl_is_initialized, "CXL");
+
+static DEFINE_MUTEX(einj_cxl_ready_lock);
+static bool einj_cxl_ready;
+static void (*einj_cxl_ready_cb)(void);
+
+/**
+ * einj_cxl_register_ready_cb - run a callback once EINJ is initialized
+ * @cb: callback to invoke, or NULL to cancel a pending registration
+ *
+ * cxl_core cannot tell at init time whether EINJ will come up.  If EINJ is
+ * already initialized, @cb runs immediately.
+ *
+ * einj_cxl_ready_lock guards the callback readiness state and the handoff
+ * between registration and einj_cxl_notify_ready(), so @cb runs exactly
+ * once no matter which side comes first.  The callback is invoked with the
+ * lock held, so a cancellation waits for an in-flight callback to finish;
+ * the callback must not call einj_cxl_register_ready_cb().  Only one
+ * callback is supported: a later registration replaces the earlier one.
+ */
+void einj_cxl_register_ready_cb(void (*cb)(void))
+{
+	mutex_lock(&einj_cxl_ready_lock);
+	if (einj_cxl_ready) {
+		einj_cxl_ready_cb = NULL;
+		if (cb)
+			cb();
+	} else {
+		einj_cxl_ready_cb = cb;
+	}
+	mutex_unlock(&einj_cxl_ready_lock);
+}
+EXPORT_SYMBOL_NS_GPL(einj_cxl_register_ready_cb, "CXL");
+
+void einj_cxl_notify_ready(void)
+{
+	void (*cb)(void);
+
+	mutex_lock(&einj_cxl_ready_lock);
+	einj_cxl_ready = true;
+	cb = einj_cxl_ready_cb;
+	einj_cxl_ready_cb = NULL;
+	if (cb)
+		cb();
+	mutex_unlock(&einj_cxl_ready_lock);
+}
diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index 625e4aa427db..bfb65181b2c9 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -802,6 +802,8 @@ static int cxl_dport_setup_regs(struct device *host, struct cxl_dport *dport,
 
 DEFINE_SHOW_ATTRIBUTE(einj_cxl_available_error_type);
 
+static struct dentry *cxl_debugfs;
+
 static int cxl_einj_inject(void *data, u64 type)
 {
 	struct cxl_dport *dport = data;
@@ -822,6 +824,17 @@ static void cxl_debugfs_create_dport_dir(struct cxl_dport *dport)
 	if (!einj_cxl_is_initialized())
 		return;
 
+	/*
+	 * Skip dports that already got a directory when they came up.  The
+	 * lookup returns an ERR_PTR when CONFIG_DEBUG_FS is off, so it must
+	 * not be handed to dput() unchecked.
+	 */
+	dir = debugfs_lookup(dev_name(dport->dport_dev), cxl_debugfs);
+	if (!IS_ERR_OR_NULL(dir)) {
+		dput(dir);
+		return;
+	}
+
 	/*
 	 * Protocol error injection is only available for CXL 2.0+ root ports
 	 * and CXL 1.1 downstream ports
@@ -836,6 +849,55 @@ static void cxl_debugfs_create_dport_dir(struct cxl_dport *dport)
 			    &cxl_einj_inject_fops);
 }
 
+static struct dentry *einj_types_dentry;
+
+/*
+ * einj_types cannot be created from cxl_core_init(): EINJ is not up yet at
+ * that point, so create it once EINJ reports it is initialized.
+ */
+static void cxl_einj_debugfs_add_types(void)
+{
+	if (einj_types_dentry)
+		return;
+
+	if (!einj_cxl_is_initialized())
+		return;
+
+	einj_types_dentry = debugfs_create_file("einj_types", 0400, cxl_debugfs,
+						NULL,
+						&einj_cxl_available_error_type_fops);
+}
+
+static int cxl_einj_debugfs_create_dport_dirs(struct device *dev, void *data)
+{
+	struct cxl_dport *dport;
+	struct cxl_port *port;
+	unsigned long index;
+
+	if (!is_cxl_port(dev))
+		return 0;
+
+	port = to_cxl_port(dev);
+
+	guard(device)(port_to_host(port));
+	guard(device)(dev);
+	xa_for_each(&port->dports, index, dport)
+		cxl_debugfs_create_dport_dir(dport);
+
+	return 0;
+}
+
+/*
+ * Called from einj_cxl_notify_ready(), or directly from
+ * einj_cxl_register_ready_cb() when EINJ is already up.
+ */
+static void cxl_einj_debugfs_setup(void)
+{
+	cxl_einj_debugfs_add_types();
+	bus_for_each_dev(&cxl_bus_type, NULL, NULL,
+			 cxl_einj_debugfs_create_dport_dirs);
+}
+
 static int cxl_port_add(struct cxl_port *port,
 			resource_size_t component_reg_phys,
 			struct cxl_dport *parent_dport)
@@ -2501,8 +2563,6 @@ const struct bus_type cxl_bus_type = {
 };
 EXPORT_SYMBOL_NS_GPL(cxl_bus_type, "CXL");
 
-static struct dentry *cxl_debugfs;
-
 struct dentry *cxl_debugfs_create_dir(const char *dir)
 {
 	return debugfs_create_dir(dir, cxl_debugfs);
@@ -2515,10 +2575,6 @@ static __init int cxl_core_init(void)
 
 	cxl_debugfs = debugfs_create_dir("cxl", NULL);
 
-	if (einj_cxl_is_initialized())
-		debugfs_create_file("einj_types", 0400, cxl_debugfs, NULL,
-				    &einj_cxl_available_error_type_fops);
-
 	cxl_mbox_init();
 
 	rc = cxl_memdev_init();
@@ -2541,6 +2597,8 @@ static __init int cxl_core_init(void)
 
 	cxl_ras_init();
 
+	einj_cxl_register_ready_cb(cxl_einj_debugfs_setup);
+
 	return 0;
 
 err_region:
@@ -2554,6 +2612,7 @@ static __init int cxl_core_init(void)
 
 static void cxl_core_exit(void)
 {
+	einj_cxl_register_ready_cb(NULL);
 	cxl_ras_exit();
 	cxl_region_exit();
 	bus_unregister(&cxl_bus_type);
diff --git a/include/cxl/einj.h b/include/cxl/einj.h
index 624ff6ff41f9..af2af62c8eaa 100644
--- a/include/cxl/einj.h
+++ b/include/cxl/einj.h
@@ -21,6 +21,7 @@ int einj_cxl_available_error_type_show(struct seq_file *m, void *v);
 int einj_cxl_inject_error(struct pci_dev *dport_dev, u64 type);
 int einj_cxl_inject_rch_error(u64 rcrb, u64 type);
 bool einj_cxl_is_initialized(void);
+void einj_cxl_register_ready_cb(void (*cb)(void));
 #else /* !IS_ENABLED(CONFIG_ACPI_APEI_EINJ_CXL) */
 static inline int einj_cxl_available_error_type_show(struct seq_file *m,
 						     void *v)
@@ -39,6 +40,8 @@ static inline int einj_cxl_inject_rch_error(u64 rcrb, u64 type)
 }
 
 static inline bool einj_cxl_is_initialized(void) { return false; }
+
+static inline void einj_cxl_register_ready_cb(void (*cb)(void)) { }
 #endif /* CONFIG_ACPI_APEI_EINJ_CXL */
 
 #endif /* EINJ_CXL_H */

base-commit: bc35965f6940a9bf834d54187b6088b8eb09206d
-- 
2.25.1

