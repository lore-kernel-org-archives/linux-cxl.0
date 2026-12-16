Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385277;
	b=lxg0ZO5L/yYqBtOQtn6bbSuZf9XPehp9YY7tBSnvkUVasDl4qdC4dboEPvb02VTZAiVb
	 MmzlEpnFfnOBZwhTLIszm5aYeuOBZxggKD2/8Qs6uqvf18P/rSg4t74pZIJ0D6jvFRdbK
	 RVFY39UqNO1YvllUZ6Ya+Jwyj70mSHF9OSWPt0kZKeUxe5jVRY5Cxvf0+G2CzEkZxsC0+
	 DJ3CbSmSUhRittBA22mgs6u5LHPy5sL07ad/ARTih2gCpWSodW7vlLLUANwqtDfM2oGlG
	 79pYzCa2OndWoT6XxhilQOpIf4P7mkch/BFS7jzv397h8Cxo0nF4x25XOOQQ8YM6aiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Amdnmcsl2F20dGVoIXroLL6qTZ3gqySuz94XEQ+mNHI=;
	b=teHkMudeCM5N1+QkkfqhqmKqSkYZ85q4SkpZFr0LlWgA79c/f2i+GHryoPucTbYF63/j
	 HkOvJyQBG8dwKsXTlvjqDI3ibIDJDiuaq9kTCroMa6PEZmYPHEB/6ALc6dHJv/+yZqjA1
	 A9ZJG5BC6O1IQEM9I22Ck7y2r6xpSokX04cV+nIOHsdBnLOIUNx0tSf6k4SicKpyaoWn9
	 aFT67dTLbe6rMsoxERxlRjFU1SUpaGNMyblyNCV3ZbFNidFLMyAY6ILd98dAvoJ+3lu2l
	 MFm8f4xb+CPfkjh62ktCgwlO6sMu84Br+wzAVKsg7/9QBBe1eiO4dP1ILkds9E7ZfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPI64s3J;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BF2606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPI64s3J
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so3664656eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385276; x=1797990076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Amdnmcsl2F20dGVoIXroLL6qTZ3gqySuz94XEQ+mNHI=;
        b=aPI64s3JHizB19jN5sYZo2jfqeBrwsRVWZ3TFMF9QG02TVBtEBRwu9hdcTRVMGql0m
         WSWNteJK4mY7U4d+rZfWPidD3xyK7e1YEo3qImoDvjT6YZZR1ni0T/7FWeB6rFVAfGVL
         8b0cA2Ib4ygYpiw+M/+sooQgpKXS4ld+0dzf8F57WipwBU6zRBYO8ABiA+ItAzWXdlqU
         5TZTWfcqOb2jkP5QosLBuv6jGAbc5U/kBJ/zS5DYpsuQjoI8VAVqAqlEkhTTub6TmzWW
         F62TOciQY0OigQ/SWqizoxjB2ALwSRH8hEUoanfJT1/SFTbvSI1i933iLx3NE9xYkAsM
         QVtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385276; x=1797990076;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Amdnmcsl2F20dGVoIXroLL6qTZ3gqySuz94XEQ+mNHI=;
        b=OF83hfTRLxFufiw4SXWcMmflvCiYrIjLnjD0+fd3z6jI/V1qLtua0mEuIFfwyZrP4e
         Ll1vocl5G+lAOLK/gjlCOtdltFjnQzGn7xAzF9tKH4AHZaJWrGkjeMVds2INutVpd293
         t2HC4aQEvAOgVsSNS/1v3waI7cO0a9dTapLPRAw9Yy4vGk7iZFG2f7oDpZRrFkkdyPVT
         OA8Qw8D7Qu6mQ0H9iV06HsBYuseBduQoZrfB6fupjMeCm/3tjhm1R8MC6JRmD+PINoHr
         erJCfcyj8b4B/eMR5VwQPie7tNhXJTlnKT1BPrl1eXJcswPDMUVCwSflfDnukry58g4X
         f+Mg==
X-Gm-Message-State: AB4q+uHQxj3DLs3Jysu/9vz01MfLT8Nzm+xY9DsbNIUVfzAcDmIZ0f8P
	7TS08cy0hDOM01luivGggIZD8Fl5Y0aaLqXNvsvlrfOsaXKh4mB1UrSpM0EVs4UM
X-Gm-Gg: AZFdTZfmeYZEaNaSSWuiTM6x4/aWMS2P3hFilx8AO3zHs7Y5Z68I1C/4Nq3jC6VcKXX
	EU6E/xYUoKcBQP6k4VI8jxNYKgiBIlM4K8fhEwSoIAgGbZSzIY+eyGCeYkpBBcfP+oG9WbBLRSG
	UUHItjjuXh5UyQuXhHqtF8ufuHkHQrJ1+b1EPxb+xyne4Af+QlTCV+OtjGk31qk/Wu5fhaidFke
	mT/C8aNLomqqKkeP9ZtiXbwAL5uro3ceivZumrw7Qfn1ljWVVlHwPtzM5gnANEddeIXeXGbRdoi
	vXZOvMuSpF20jH7BGwNuUrHEWA2aTHwAyqzU4+povBSTgL2/gAakDg7rlZsxLc+OSgKdtNrIYzo
	we6ZblF+SJ8S+dfUj1LcW125njhSVs8Bw7tiYfZEMZIj7iUXY7rP+3arvT61ZA+s0Z3TJrQrGwE
	HPrdVUEP54o/G4DogpryHGviInO7GpFL0lJ92Hseut18KrOfWwhuz8ri6cTnU9DA6edrmpOGhST
	AxbSztMBRBZvU+6m9Dfp8H21g7BcGiohAM4EJa/tPgWWfUrKOU6n3L8WeHo++KUyY4jtay7woPm
	MOyJwTuyIgtVYZvQ7mvGisTKJjEGjWf4Q8cgI3WvCNuROIXGpvIc7+8/ELuo8fSW8KCGzUeqPYP
	hvPWVbwmv
X-Received: by 2002:a05:7300:4352:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a546f0b49mr1581842eec.28.1797385275160;
        Tue, 15 Dec 2026 17:41:15 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:14 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Li Ming <ming.li@zohomail.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	John Groves <John@Groves.net>,
	Ira Weiny <iweiny@kernel.org>,
	Anisa Su <anisa.su@samsung.com>,
	Wonjae Lee <wj28.lee@samsung.com>,
	Junhee Park <jh9934.park@samsung.com>,
	Heesoo Kim <habil.kim@samsung.com>
Subject: [PATCH v2 20/20] tools/testing/cxl: Add DC Regions to mock mem data
Date: Wed, 16 Dec 2026 10:36:38 +0900
Message-ID: <20261216014157.17959-21-anisa.su887@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216014157.17959-1-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Ira Weiny <iweiny@kernel.org>

cxl_test provides a good way to ensure quick smoke and regression
testing. The complexity of Dynamic Capacity (DC) extent processing as
well as the complexity of DC-backed DAX regions can mostly be tested
through cxl_test. This includes management of DC regions and DAX
devices on those regions; the management of extent device lifetimes;
and the processing of DCD events.

The only missing functionality from this test is actual interrupt
processing.

Mock memory devices can easily mock DC information and manage fake
extent data.

Define mock_dc_partition information within the mock memory data. Add
sysfs entries on the mock device to inject and delete extents.

The memdev with platform id 0 gets the serial MOCK_DC_SHAREABLE_SERIAL
(0xdcdc) in place of 1: cxl_test marks its DC partition shareable, no
extents are pre-injected on it, and dc_inject_shared_extent injects
extents with a shared extent sequence number on it.
dc_force_del_extent sends a Forced Capacity Release record for an
accepted extent.

The inject format is <start>:<length>:<tag>:<more>[:<seq>] where <tag>
is a UUID string (or "" / "0" for the null UUID) and <seq> is an
optional shared_extn_seq value used for shareable-partition tests
(defaults to 0).
The delete format is <start>:<length>:<uuid>[:<more>[:<seq>]]; the
optional fields set the release record's More flag and shared_extn_seq.

dc_lose_extent takes the start DPA of an accepted extent, removes it
without a record and reports an overflow of the DC event log with the
next record, to exercise the host's read of the extent list after an
overflow.

Directly call the event irq callback to simulate irqs to process the
test extents.

Add DC mailbox commands to the CEL and implement those commands.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>
---
 tools/testing/cxl/test/cxl.c  |  15 +
 tools/testing/cxl/test/mem.c  | 963 ++++++++++++++++++++++++++++++++++
 tools/testing/cxl/test/mock.h |   9 +
 3 files changed, 987 insertions(+)

diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index e3bed17ae253..39fb77c16e7e 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -1664,6 +1664,21 @@ static void mock_cxl_endpoint_parse_cdat(struct cxl_port *port)
 		};
 
 		dpa_perf_setup(port, &range, perf);
+
+		/*
+		 * The mock probe stamps MOCK_DC_SHAREABLE_SERIAL onto exactly
+		 * one cxl_mem instance; mark its DC partition shareable so
+		 * cxl_validate_extent() routes shared-seq injects through
+		 * the shareable regime.  Every other memdev keeps its DC
+		 * partition non-shareable so the existing untagged / seq=0
+		 * tests still run on this kernel.
+		 */
+		if (cxlds->part[i].mode != CXL_PARTMODE_DYNAMIC_RAM)
+			continue;
+		if (cxlds->serial == MOCK_DC_SHAREABLE_SERIAL)
+			cxlds->part[i].shareable = true;
+		/* Stands in for cxl_memdev_apply_dsmas(): the flags are known */
+		cxlds->part[i].dsmas_applied = true;
 	}
 
 	cxl_memdev_update_perf(cxlmd);
diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
index b6147fa3c441..472bc9fb304e 100644
--- a/tools/testing/cxl/test/mem.c
+++ b/tools/testing/cxl/test/mem.c
@@ -12,6 +12,7 @@
 #include <crypto/sha2.h>
 #include <cxlmem.h>
 
+#include "mock.h"
 #include "trace.h"
 
 #define LSA_SIZE SZ_128K
@@ -19,6 +20,7 @@
 #define FW_SLOTS 3
 #define DEV_SIZE SZ_2G
 #define EFFECT(x) (1U << x)
+#define BASE_DYNAMIC_CAP_DPA DEV_SIZE
 
 #define MOCK_INJECT_DEV_MAX 8
 #define MOCK_INJECT_TEST_MAX 128
@@ -112,6 +114,22 @@ static struct cxl_cel_entry mock_cel[] = {
 				      EFFECT(SECURITY_CHANGE_IMMEDIATE) |
 				      EFFECT(BACKGROUND_OP)),
 	},
+	{
+		.opcode = cpu_to_le16(CXL_MBOX_OP_GET_DC_CONFIG),
+		.effect = CXL_CMD_EFFECT_NONE,
+	},
+	{
+		.opcode = cpu_to_le16(CXL_MBOX_OP_GET_DC_EXTENT_LIST),
+		.effect = CXL_CMD_EFFECT_NONE,
+	},
+	{
+		.opcode = cpu_to_le16(CXL_MBOX_OP_ADD_DC_RESPONSE),
+		.effect = cpu_to_le16(EFFECT(CONF_CHANGE_IMMEDIATE)),
+	},
+	{
+		.opcode = cpu_to_le16(CXL_MBOX_OP_RELEASE_DC),
+		.effect = cpu_to_le16(EFFECT(CONF_CHANGE_IMMEDIATE)),
+	},
 };
 
 /* See CXL 2.0 Table 181 Get Health Info Output Payload */
@@ -172,6 +190,16 @@ struct vendor_test_feat {
 	__le32 data;
 } __packed;
 
+/*
+ * The kernel surfaces only the first DC partition reported by the
+ * device (cxl_dev_dc_identify() takes partitions[0] only), so any
+ * extents we pre-inject into a second mock partition end up rejected
+ * as "not in a valid DC partition" — and for tagged groups they also
+ * trip the partition-equality gate and drop the whole group (including
+ * the in-range member in DC0).  Keep the mock at one DC partition.
+ */
+#define NUM_MOCK_DC_REGIONS 1
+
 struct cxl_mockmem_data {
 	void *lsa;
 	void *fw;
@@ -190,6 +218,22 @@ struct cxl_mockmem_data {
 	unsigned long sanitize_timeout;
 	struct vendor_test_feat test_feat;
 	u8 shutdown_state;
+
+	struct cxl_dc_partition dc_partitions[NUM_MOCK_DC_REGIONS];
+	u32 dc_ext_generation;
+	u32 dc_offer_seq;
+	/* Serializes the extent lists, generation and offer sequence below */
+	struct mutex ext_lock;
+
+	/*
+	 * Extents are in 1 of 3 states
+	 * FM (sysfs added but not sent to the host yet)
+	 * sent (sent to the host but not accepted)
+	 * accepted (by the host)
+	 */
+	struct xarray dc_fm_extents;
+	struct xarray dc_sent_extents;
+	struct xarray dc_accepted_exts;
 };
 
 static struct mock_event_log *event_find_log(struct device *dev, int log_type)
@@ -622,6 +666,247 @@ static int cxl_mock_event_trigger(struct device *dev)
 	return 0;
 }
 
+struct cxl_extent_data {
+	u64 dpa_start;
+	u64 length;
+	uuid_t uuid;
+	u16 shared_extn_seq;
+	u32 offer_seq;
+	bool shared;
+};
+
+/*
+ * Parse a tag string into a uuid_t.  Accepts the empty string and "0"
+ * as shorthand for the null UUID; anything else must be a UUID string
+ * uuid_parse() can understand.
+ */
+static int parse_tag(const char *tag, uuid_t *out)
+{
+	if (!tag || tag[0] == '\0' || strcmp(tag, "0") == 0) {
+		uuid_copy(out, &uuid_null);
+		return 0;
+	}
+	return uuid_parse(tag, out);
+}
+
+static int __add_extent(struct device *dev, struct xarray *array,
+			u64 start, u64 length, const char *tag,
+			u16 shared_extn_seq, bool shared)
+{
+	struct cxl_extent_data *extent;
+	int rc;
+
+	extent = kzalloc_obj(*extent);
+	if (!extent)
+		return -ENOMEM;
+
+	extent->dpa_start = start;
+	extent->length = length;
+	rc = parse_tag(tag, &extent->uuid);
+	if (rc) {
+		dev_err(dev, "Failed to parse tag '%s'\n", tag);
+		kfree(extent);
+		return rc;
+	}
+	extent->shared_extn_seq = shared_extn_seq;
+	extent->shared = shared;
+
+	if (xa_insert(array, start, extent, GFP_KERNEL)) {
+		kfree(extent);
+		dev_err(dev, "Failed xarry insert %#llx\n", start);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int add_fm_extent(struct device *dev, u64 start, u64 length,
+			 const char *tag, u16 shared_extn_seq, bool shared)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+
+	guard(mutex)(&mdata->ext_lock);
+	return __add_extent(dev, &mdata->dc_fm_extents, start, length, tag,
+			    shared_extn_seq, shared);
+}
+
+static int dc_accept_extent(struct device *dev, u64 start, u64 length)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct cxl_extent_data *ext, *acc;
+	unsigned long index;
+	int rc;
+
+	lockdep_assert_held(&mdata->ext_lock);
+
+	dev_dbg(dev, "Host accepting extent %#llx\n", start);
+	/* Only an offered extent may be accepted (CXL r4.0 8.2.10.9.9.3) */
+	ext = xa_load(&mdata->dc_sent_extents, start);
+	if (!ext || ext->length != length) {
+		dev_err(dev, "Extent %#llx-%#llx not found\n",
+			start, start + length);
+		return -ENOMEM;
+	}
+	/* Invalid Physical Address: a range already added (CXL r4.0 8.2.10.9.9.3) */
+	xa_for_each(&mdata->dc_accepted_exts, index, acc) {
+		if (start < acc->dpa_start + acc->length &&
+		    acc->dpa_start < start + length) {
+			dev_err(dev, "Extent %#llx-%#llx overlaps accepted extent %#llx-%#llx\n",
+				start, start + length, acc->dpa_start,
+				acc->dpa_start + acc->length);
+			return -EINVAL;
+		}
+	}
+	rc = xa_insert(&mdata->dc_accepted_exts, start, ext, GFP_KERNEL);
+	if (rc)
+		return rc;
+	xa_erase(&mdata->dc_sent_extents, start);
+	mdata->dc_ext_generation++;
+	return 0;
+}
+
+static void free_extents(struct xarray *array)
+{
+	struct cxl_extent_data *ext;
+	unsigned long index;
+
+	xa_for_each(array, index, ext)
+		kfree(ext);
+	xa_destroy(array);
+}
+
+static void release_dc_ext(void *md)
+{
+	struct cxl_mockmem_data *mdata = md;
+
+	free_extents(&mdata->dc_fm_extents);
+	free_extents(&mdata->dc_sent_extents);
+	free_extents(&mdata->dc_accepted_exts);
+}
+
+/* Pretend to have some previous accepted extents */
+static struct pre_ext_info {
+	u64 offset;
+	u64 length;
+	const char *tag;
+} pre_ext_info[] = {
+	{
+		.offset = SZ_128M,
+		.length = SZ_64M,
+		.tag = "",
+	},
+	{
+		.offset = SZ_256M,
+		.length = SZ_64M,
+		.tag = "deadbeef-cafe-baad-f00d-fedcba987654",
+	},
+};
+
+static int add_sent_extent(struct device *dev, u64 start, u64 length,
+			   const char *tag, u16 shared_extn_seq, bool shared)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+
+	lockdep_assert_held(&mdata->ext_lock);
+	return __add_extent(dev, &mdata->dc_sent_extents, start, length, tag,
+			    shared_extn_seq, shared);
+}
+
+static int inject_prev_extents(struct device *dev, u64 base_dpa)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	int rc;
+
+	dev_dbg(dev, "Adding %ld pre-extents for testing\n",
+		ARRAY_SIZE(pre_ext_info));
+
+	guard(mutex)(&mdata->ext_lock);
+	for (int i = 0; i < ARRAY_SIZE(pre_ext_info); i++) {
+		u64 ext_dpa = base_dpa + pre_ext_info[i].offset;
+		u64 ext_len = pre_ext_info[i].length;
+
+		dev_dbg(dev, "Adding pre-extent DPA:%#llx LEN:%#llx tag:%s\n",
+			ext_dpa, ext_len, pre_ext_info[i].tag);
+
+		rc = add_sent_extent(dev, ext_dpa, ext_len, pre_ext_info[i].tag,
+				     0, false);
+		if (rc) {
+			dev_err(dev, "Failed to add pre-extent DPA:%#llx LEN:%#llx; %d\n",
+				ext_dpa, ext_len, rc);
+			return rc;
+		}
+
+		rc = dc_accept_extent(dev, ext_dpa, ext_len);
+		if (rc)
+			return rc;
+	}
+	return 0;
+}
+
+static int cxl_mock_dc_partition_setup(struct device *dev)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	u64 base_dpa = BASE_DYNAMIC_CAP_DPA;
+	u32 dsmad_handle = 0xFA;
+	u64 decode_length = SZ_512M;
+	u64 block_size = SZ_512;
+	u64 length = SZ_512M;
+	int rc;
+
+	mutex_init(&mdata->ext_lock);
+	xa_init(&mdata->dc_fm_extents);
+	xa_init(&mdata->dc_sent_extents);
+	xa_init(&mdata->dc_accepted_exts);
+
+	rc = devm_add_action_or_reset(dev, release_dc_ext, mdata);
+	if (rc)
+		return rc;
+
+	for (int i = 0; i < NUM_MOCK_DC_REGIONS; i++) {
+		struct cxl_dc_partition *part = &mdata->dc_partitions[i];
+
+		dev_dbg(dev, "Creating DC partition DC%d DPA:%#llx LEN:%#llx\n",
+			i, base_dpa, length);
+
+		part->base = cpu_to_le64(base_dpa);
+		part->decode_length = cpu_to_le64(decode_length /
+						  CXL_CAPACITY_MULTIPLIER);
+		part->length = cpu_to_le64(length);
+		part->block_size = cpu_to_le64(block_size);
+		part->dsmad_handle = cpu_to_le32(dsmad_handle);
+		dsmad_handle++;
+
+		/*
+		 * Skip pre-injection on the shareable mock memdev.  The
+		 * pre-injected extents are untagged / seq=0, which a
+		 * shareable partition rejects as firmware-bug; leaving the
+		 * shareable memdev with an empty DC partition is what its
+		 * dedicated tests (test_shared_extent_inject and
+		 * test_seq_integrity_gap in cxl-dcd.sh) expect anyway.
+		 *
+		 * The shareable fixture is the memdev at pdev->id == 0 —
+		 * see the matching MOCK_DC_SHAREABLE_SERIAL stamp in
+		 * cxl_mock_mem_probe().  This relies on tools/testing/cxl
+		 * always allocating a "cxl_mem" platform device with id 0
+		 * as the first memdev; if that invariant ever breaks the
+		 * shareable test fixture will land on the wrong device.
+		 */
+		if (to_platform_device(dev)->id != 0) {
+			rc = inject_prev_extents(dev, base_dpa);
+			if (rc) {
+				dev_err(dev,
+					"Failed to add pre-extents for DC%d\n",
+					i);
+				return rc;
+			}
+		}
+
+		base_dpa += decode_length;
+	}
+
+	return 0;
+}
+
 static int mock_gsl(struct cxl_mbox_cmd *cmd)
 {
 	if (cmd->size_out < sizeof(mock_gsl_payload))
@@ -1613,6 +1898,265 @@ static int mock_get_supported_features(struct cxl_mockmem_data *mdata,
 	return 0;
 }
 
+static int mock_get_dc_config(struct device *dev,
+			      struct cxl_mbox_cmd *cmd)
+{
+	struct cxl_mbox_get_dc_config_in *dc_config = cmd->payload_in;
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	u8 partition_requested, partition_start_idx, partition_ret_cnt;
+	struct cxl_mbox_get_dc_config_out *resp;
+	int i;
+
+	partition_requested = min(dc_config->partition_count, NUM_MOCK_DC_REGIONS);
+
+	if (cmd->size_out < struct_size(resp, partition, partition_requested))
+		return -EINVAL;
+
+	memset(cmd->payload_out, 0, cmd->size_out);
+	resp = cmd->payload_out;
+
+	partition_start_idx = dc_config->start_partition_index;
+	partition_ret_cnt = 0;
+	if (partition_start_idx < NUM_MOCK_DC_REGIONS)
+		partition_ret_cnt = min(partition_requested,
+					NUM_MOCK_DC_REGIONS - partition_start_idx);
+	/* partition[] is counted by partitions_returned: set it first */
+	resp->partitions_returned = partition_ret_cnt;
+	for (i = 0; i < partition_ret_cnt; i++)
+		memcpy(&resp->partition[i],
+		       &mdata->dc_partitions[partition_start_idx + i],
+		       sizeof(resp->partition[i]));
+	resp->avail_partition_count = NUM_MOCK_DC_REGIONS;
+	cmd->size_out = struct_size(resp, partition, partition_ret_cnt);
+
+	dev_dbg(dev, "Returning %d dc partitions\n", partition_ret_cnt);
+	return 0;
+}
+
+static int mock_get_dc_extent_list(struct device *dev,
+				   struct cxl_mbox_cmd *cmd)
+{
+	struct cxl_mbox_get_extent_out *resp = cmd->payload_out;
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct cxl_mbox_get_extent_in *get = cmd->payload_in;
+	u32 total_avail = 0, total_ret = 0, idx = 0;
+	struct cxl_extent_data *ext;
+	u32 ext_count, start_idx;
+	unsigned long i;
+
+	if (cmd->size_out < sizeof(*resp))
+		return -EINVAL;
+
+	ext_count = le32_to_cpu(get->extent_cnt);
+	start_idx = le32_to_cpu(get->start_extent_index);
+	/* No more than the output payload holds */
+	ext_count = min_t(u32, ext_count,
+			  (cmd->size_out - sizeof(*resp)) / sizeof(resp->extent[0]));
+
+	memset(resp, 0, sizeof(*resp));
+
+	guard(mutex)(&mdata->ext_lock);
+	/*
+	 * Total available needs to be calculated and returned regardless of
+	 * how many can actually be returned.
+	 */
+	xa_for_each(&mdata->dc_accepted_exts, i, ext)
+		total_avail++;
+
+	if (start_idx > total_avail)
+		return -EINVAL;
+
+	xa_for_each(&mdata->dc_accepted_exts, i, ext) {
+		if (total_ret >= ext_count)
+			break;
+
+		if (idx++ >= start_idx) {
+			resp->extent[total_ret].start_dpa =
+						cpu_to_le64(ext->dpa_start);
+			resp->extent[total_ret].length =
+						cpu_to_le64(ext->length);
+			export_uuid(resp->extent[total_ret].uuid, &ext->uuid);
+			resp->extent[total_ret].shared_extn_seq =
+						cpu_to_le16(ext->shared_extn_seq);
+			total_ret++;
+		}
+	}
+
+	resp->returned_extent_count = cpu_to_le32(total_ret);
+	resp->total_extent_count = cpu_to_le32(total_avail);
+	resp->generation_num = cpu_to_le32(mdata->dc_ext_generation);
+	cmd->size_out = struct_size(resp, extent, total_ret);
+
+	dev_dbg(dev, "Returning %d extents of %d total\n",
+		total_ret, total_avail);
+
+	return 0;
+}
+
+static void dc_clear_sent(struct device *dev)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct cxl_extent_data *ext;
+	unsigned long index;
+
+	lockdep_assert_held(&mdata->ext_lock);
+
+	/* Any extents not accepted must be cleared */
+	xa_for_each(&mdata->dc_sent_extents, index, ext) {
+		dev_dbg(dev, "Host rejected extent %#llx\n", ext->dpa_start);
+		kfree(xa_erase(&mdata->dc_sent_extents, ext->dpa_start));
+	}
+}
+
+/*
+ * Offered or accepted extent named by entry @i of a response, if any.  The
+ * entries before the one being checked have been accepted already.
+ */
+static struct cxl_extent_data *dc_response_extent(struct cxl_mockmem_data *mdata,
+						  struct cxl_mbox_dc_response *req,
+						  int i)
+{
+	u64 start = le64_to_cpu(req->extent_list[i].dpa_start);
+	struct cxl_extent_data *ext;
+
+	ext = xa_load(&mdata->dc_accepted_exts, start);
+	if (!ext)
+		ext = xa_load(&mdata->dc_sent_extents, start);
+	return ext;
+}
+
+/*
+ * CXL r4.0 8.2.10.9.9.3: the host lists extents in the order the device
+ * offered them (Add Capacity events).  The host answers a chain one tag
+ * group at a time, so the order is checked among the entries of one tag.
+ */
+static bool dc_response_out_of_order(struct cxl_mockmem_data *mdata,
+				     struct cxl_mbox_dc_response *req, int i,
+				     struct cxl_extent_data *ext)
+{
+	while (i-- > 0) {
+		struct cxl_extent_data *prev = dc_response_extent(mdata, req, i);
+
+		if (prev && uuid_equal(&prev->uuid, &ext->uuid))
+			return prev->offer_seq > ext->offer_seq;
+	}
+	return false;
+}
+
+static int mock_add_dc_response(struct device *dev,
+				struct cxl_mbox_cmd *cmd)
+{
+	struct cxl_mbox_dc_response *req = cmd->payload_in;
+	u32 list_size = le32_to_cpu(req->extent_list_size);
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+
+	guard(mutex)(&mdata->ext_lock);
+	for (int i = 0; i < list_size; i++) {
+		u64 start = le64_to_cpu(req->extent_list[i].dpa_start);
+		u64 length = le64_to_cpu(req->extent_list[i].length);
+		struct cxl_extent_data *ext;
+		int rc;
+
+		/* An out-of-order response is refused as Invalid Input */
+		ext = dc_response_extent(mdata, req, i);
+		if (ext && dc_response_out_of_order(mdata, req, i, ext)) {
+			dev_err(dev, "Add-DC-Response out of order at extent %#llx\n",
+				start);
+			return -EINVAL;
+		}
+
+		rc = dc_accept_extent(dev, start, length);
+		if (rc)
+			return rc;
+	}
+
+	/* A More-chained response names the rest of the offer in its next part */
+	if (!(req->flags & CXL_DCD_EVENT_MORE))
+		dc_clear_sent(dev);
+	return 0;
+}
+
+static void dc_delete_extent(struct device *dev, unsigned long long start,
+			     unsigned long long length)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	unsigned long long end = start + length;
+	struct cxl_extent_data *ext;
+	unsigned long index;
+
+	dev_dbg(dev, "Deleting extent at %#llx len:%#llx\n", start, length);
+
+	guard(mutex)(&mdata->ext_lock);
+	xa_for_each(&mdata->dc_fm_extents, index, ext) {
+		u64 extent_end = ext->dpa_start + ext->length;
+
+		/*
+		 * Any extent which 'touches' the released delete range will be
+		 * removed.  Standard half-open overlap test, which also catches
+		 * an extent that fully contains the delete range.
+		 */
+		if (start < extent_end && ext->dpa_start < end)
+			kfree(xa_erase(&mdata->dc_fm_extents, ext->dpa_start));
+	}
+
+	/*
+	 * If the extent was accepted let it be for the host to drop
+	 * later.
+	 */
+}
+
+/* A forced release takes the capacity back whether the host holds it or not */
+static void dc_drop_accepted(struct device *dev, u64 start, u64 length)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct cxl_extent_data *ext;
+	unsigned long index;
+
+	guard(mutex)(&mdata->ext_lock);
+	xa_for_each(&mdata->dc_accepted_exts, index, ext) {
+		if (start >= ext->dpa_start + ext->length ||
+		    ext->dpa_start >= start + length)
+			continue;
+		dev_dbg(dev, "Forcing release of accepted extent %#llx\n",
+			ext->dpa_start);
+		kfree(xa_erase(&mdata->dc_accepted_exts, ext->dpa_start));
+		mdata->dc_ext_generation++;
+	}
+}
+
+static int mock_dc_release(struct device *dev,
+			   struct cxl_mbox_cmd *cmd)
+{
+	struct cxl_mbox_dc_response *req = cmd->payload_in;
+	u32 list_size = le32_to_cpu(req->extent_list_size);
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+
+	guard(mutex)(&mdata->ext_lock);
+	/* Invalid Physical Address fails the command as a whole: check first */
+	for (int i = 0; i < list_size; i++) {
+		u64 start = le64_to_cpu(req->extent_list[i].dpa_start);
+		u64 length = le64_to_cpu(req->extent_list[i].length);
+		struct cxl_extent_data *ext;
+
+		ext = xa_load(&mdata->dc_accepted_exts, start);
+		if (!ext || ext->length != length) {
+			dev_err(dev, "Extent %#llx not in accepted state\n",
+				start);
+			return -EINVAL;
+		}
+	}
+	for (int i = 0; i < list_size; i++) {
+		u64 start = le64_to_cpu(req->extent_list[i].dpa_start);
+
+		dev_dbg(dev, "Extent %#llx released by host\n", start);
+		kfree(xa_erase(&mdata->dc_accepted_exts, start));
+	}
+	if (list_size)
+		mdata->dc_ext_generation++;
+
+	return 0;
+}
+
 static int cxl_mock_mbox_send(struct cxl_mailbox *cxl_mbox,
 			      struct cxl_mbox_cmd *cmd)
 {
@@ -1704,6 +2248,18 @@ static int cxl_mock_mbox_send(struct cxl_mailbox *cxl_mbox,
 	case CXL_MBOX_OP_GET_SUPPORTED_FEATURES:
 		rc = mock_get_supported_features(mdata, cmd);
 		break;
+	case CXL_MBOX_OP_GET_DC_CONFIG:
+		rc = mock_get_dc_config(dev, cmd);
+		break;
+	case CXL_MBOX_OP_GET_DC_EXTENT_LIST:
+		rc = mock_get_dc_extent_list(dev, cmd);
+		break;
+	case CXL_MBOX_OP_ADD_DC_RESPONSE:
+		rc = mock_add_dc_response(dev, cmd);
+		break;
+	case CXL_MBOX_OP_RELEASE_DC:
+		rc = mock_dc_release(dev, cmd);
+		break;
 	case CXL_MBOX_OP_GET_FEATURE:
 		rc = mock_get_feature(mdata, cmd);
 		break;
@@ -1791,6 +2347,10 @@ static int cxl_mock_mem_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	dev_set_drvdata(dev, mdata);
 
+	rc = cxl_mock_dc_partition_setup(dev);
+	if (rc)
+		return rc;
+
 	mdata->lsa = vzalloc(LSA_SIZE);
 	if (!mdata->lsa)
 		return -ENOMEM;
@@ -1813,9 +2373,19 @@ static int cxl_mock_mem_probe(struct platform_device *pdev)
 	 * lookup or unsigned formatting. Give one mock device a full-width
 	 * serial with bit 63 set, matching real hardware such as Montage CXL
 	 * devices. pdev->id 7 is unused by the auto-region topology.
+	 *
+	 * Reserve the memdev at pdev->id == 0 as the shareable DC partition
+	 * test fixture.  This relies on tools/testing/cxl always allocating a
+	 * "cxl_mem" platform device with id 0 as the first memdev — currently
+	 * true in cxl.c, but if the topology ever renumbers, the shareable
+	 * serial will be stamped on the wrong device (or no device).  Matched
+	 * by the skip-pre-inject guard in cxl_mock_dc_partition_setup and by
+	 * mock_cxl_endpoint_parse_cdat in cxl_test.
 	 */
 	if (pdev->id == 7)
 		serial = 0x8a34567890abcdef;
+	else if (pdev->id == 0)
+		serial = MOCK_DC_SHAREABLE_SERIAL;
 	else
 		serial = pdev->id + 1;
 
@@ -1859,6 +2429,18 @@ static int cxl_mock_mem_probe(struct platform_device *pdev)
 	if (rc)
 		return rc;
 
+	/*
+	 * cxl_walk_cel() forces DCD off until the dax plumbing lands; the
+	 * mock devices are the one place the extent handling can be
+	 * exercised before then, so enable it for them here.
+	 */
+	mds->dcd_supported = true;
+	if (cxl_dcd_supported(mds)) {
+		rc = cxl_configure_dcd(mds, &range_info);
+		if (rc)
+			cxl_disable_dcd(mds);
+	}
+
 	rc = cxl_dpa_setup(cxlds, &range_info);
 	if (rc)
 		return rc;
@@ -1968,11 +2550,392 @@ static ssize_t sanitize_timeout_store(struct device *dev,
 
 static DEVICE_ATTR_RW(sanitize_timeout);
 
+/* Return if the proposed extent would break the test code */
+static bool new_extent_valid(struct device *dev, size_t new_start,
+			     size_t new_len)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct cxl_extent_data *extent;
+	size_t new_end, i;
+
+	if (!new_len)
+		return false;
+
+	new_end = new_start + new_len;
+
+	dev_dbg(dev, "New extent %zx-%zx\n", new_start, new_end);
+
+	guard(mutex)(&mdata->ext_lock);
+	dev_dbg(dev, "Checking extents starts...\n");
+	xa_for_each(&mdata->dc_fm_extents, i, extent) {
+		if (extent->dpa_start == new_start)
+			return false;
+	}
+
+	dev_dbg(dev, "Checking sent extents starts...\n");
+	xa_for_each(&mdata->dc_sent_extents, i, extent) {
+		if (extent->dpa_start == new_start)
+			return false;
+	}
+
+	dev_dbg(dev, "Checking accepted extents starts...\n");
+	xa_for_each(&mdata->dc_accepted_exts, i, extent) {
+		if (extent->dpa_start == new_start)
+			return false;
+	}
+
+	return true;
+}
+
+struct cxl_test_dcd {
+	uuid_t id;
+	struct cxl_event_dcd rec;
+} __packed;
+
+static struct cxl_test_dcd dcd_event_rec_template = {
+	.id = CXL_EVENT_DC_EVENT_UUID,
+	.rec = {
+		.hdr = {
+			.length = sizeof(struct cxl_test_dcd),
+		},
+	},
+};
+
+static int log_dc_event(struct cxl_mockmem_data *mdata, enum dc_event type,
+			u64 start, u64 length, const char *tag_str,
+			u16 shared_extn_seq, bool more)
+{
+	struct device *dev = mdata->mds->cxlds.dev;
+	struct cxl_test_dcd *dcd_event;
+	uuid_t tag;
+	int rc;
+
+	dev_dbg(dev, "mock device log event %d\n", type);
+
+	dcd_event = devm_kmemdup(dev, &dcd_event_rec_template,
+				 sizeof(*dcd_event), GFP_KERNEL);
+	if (!dcd_event)
+		return -ENOMEM;
+
+	dcd_event->rec.flags = 0;
+	if (more)
+		dcd_event->rec.flags |= CXL_DCD_EVENT_MORE;
+	dcd_event->rec.event_type = type;
+	dcd_event->rec.extent.start_dpa = cpu_to_le64(start);
+	dcd_event->rec.extent.length = cpu_to_le64(length);
+	rc = parse_tag(tag_str, &tag);
+	if (rc) {
+		devm_kfree(dev, dcd_event);
+		return rc;
+	}
+	export_uuid(dcd_event->rec.extent.uuid, &tag);
+	dcd_event->rec.extent.shared_extn_seq = cpu_to_le16(shared_extn_seq);
+
+	mes_add_event(mdata, CXL_EVENT_TYPE_DCD,
+		      (struct cxl_event_record_raw *)dcd_event);
+
+	/* Fake the irq */
+	cxl_mem_get_event_records(mdata->mds, CXLDEV_EVENT_STATUS_DCD);
+
+	return 0;
+}
+
+static void mark_extent_sent(struct device *dev, unsigned long long start)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct cxl_extent_data *ext;
+
+	guard(mutex)(&mdata->ext_lock);
+	ext = xa_erase(&mdata->dc_fm_extents, start);
+	/* A concurrent delete may have removed it. */
+	if (!ext)
+		return;
+	/* Record the order extents are offered to the host (event order). */
+	ext->offer_seq = mdata->dc_offer_seq++;
+	if (xa_insert(&mdata->dc_sent_extents, ext->dpa_start, ext, GFP_KERNEL)) {
+		dev_err(dev, "Failed to mark extent %#llx sent\n", ext->dpa_start);
+		kfree(ext);
+	}
+}
+
+/*
+ * Format <start>:<length>:<tag>:<more_flag>[:<shared_extn_seq>]
+ *
+ * start and length must be a multiple of the configured partition block size.
+ * tag is "", "0" (both the null UUID) or a UUID string.
+ *
+ * Extents must be exclusive of other extents
+ *
+ * With the more flag set the add record is one of a chain; a further
+ * record without the flag closes the chain.
+ */
+static ssize_t __dc_inject_extent_store(struct device *dev,
+					struct device_attribute *attr,
+					const char *buf, size_t count,
+					bool shared)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	unsigned long long start, length, more;
+	char *len_str, *uuid_str, *more_str, *seq_str;
+	u16 shared_extn_seq = 0;
+	size_t buf_len = count;
+	int rc;
+
+	char *start_str __free(kfree) = kstrdup(buf, GFP_KERNEL);
+	if (!start_str)
+		return -ENOMEM;
+
+	len_str = strnchr(start_str, buf_len, ':');
+	if (!len_str) {
+		dev_err(dev, "Extent failed to find len_str: %s\n", start_str);
+		return -EINVAL;
+	}
+
+	*len_str = '\0';
+	len_str += 1;
+	buf_len -= strlen(start_str);
+
+	uuid_str = strnchr(len_str, buf_len, ':');
+	if (!uuid_str) {
+		dev_err(dev, "Extent failed to find uuid_str: %s\n", len_str);
+		return -EINVAL;
+	}
+	*uuid_str = '\0';
+	uuid_str += 1;
+
+	more_str = strnchr(uuid_str, buf_len, ':');
+	if (!more_str) {
+		dev_err(dev, "Extent failed to find more_str: %s\n", uuid_str);
+		return -EINVAL;
+	}
+	*more_str = '\0';
+	more_str += 1;
+
+	/* Optional 5th field: shared_extn_seq.  Absent -> 0. */
+	seq_str = strnchr(more_str, buf_len, ':');
+	if (seq_str) {
+		unsigned long long seq;
+
+		*seq_str = '\0';
+		seq_str += 1;
+		if (kstrtoull(seq_str, 0, &seq) || seq > U16_MAX) {
+			dev_err(dev, "Extent failed to parse seq: %s\n",
+				seq_str);
+			return -EINVAL;
+		}
+		shared_extn_seq = seq;
+	}
+
+	if (kstrtoull(start_str, 0, &start)) {
+		dev_err(dev, "Extent failed to parse start: %s\n", start_str);
+		return -EINVAL;
+	}
+
+	if (kstrtoull(len_str, 0, &length)) {
+		dev_err(dev, "Extent failed to parse length: %s\n", len_str);
+		return -EINVAL;
+	}
+
+	if (kstrtoull(more_str, 0, &more)) {
+		dev_err(dev, "Extent failed to parse more: %s\n", more_str);
+		return -EINVAL;
+	}
+
+	if (!new_extent_valid(dev, start, length))
+		return -EINVAL;
+
+	rc = add_fm_extent(dev, start, length, uuid_str, shared_extn_seq,
+			   shared);
+	if (rc) {
+		dev_err(dev, "Failed to add extent DPA:%#llx LEN:%#llx; %d\n",
+			start, length, rc);
+		return rc;
+	}
+
+	mark_extent_sent(dev, start);
+	rc = log_dc_event(mdata, DCD_ADD_CAPACITY, start, length, uuid_str,
+			  shared_extn_seq, more);
+	if (rc) {
+		dev_err(dev, "Failed to add event %d\n", rc);
+		return rc;
+	}
+
+	return count;
+}
+
+static ssize_t dc_inject_extent_store(struct device *dev,
+				      struct device_attribute *attr,
+				      const char *buf, size_t count)
+{
+	return __dc_inject_extent_store(dev, attr, buf, count, false);
+}
+static DEVICE_ATTR_WO(dc_inject_extent);
+
+static ssize_t dc_inject_shared_extent_store(struct device *dev,
+					     struct device_attribute *attr,
+					     const char *buf, size_t count)
+{
+	return __dc_inject_extent_store(dev, attr, buf, count, true);
+}
+static DEVICE_ATTR_WO(dc_inject_shared_extent);
+
+static ssize_t __dc_del_extent_store(struct device *dev,
+				     struct device_attribute *attr,
+				     const char *buf, size_t count,
+				     enum dc_event type)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	char *len_str, *uuid_str, *more_str, *seq_str;
+	unsigned long long start, length;
+	u16 shared_extn_seq = 0;
+	size_t buf_len = count;
+	bool more = false;
+	int rc;
+
+	char *start_str __free(kfree) = kstrdup(buf, GFP_KERNEL);
+	if (!start_str)
+		return -ENOMEM;
+
+	len_str = strnchr(start_str, buf_len, ':');
+	if (!len_str) {
+		dev_err(dev, "Failed to find len_str: %s\n", start_str);
+		return -EINVAL;
+	}
+	*len_str = '\0';
+	len_str += 1;
+	buf_len -= strlen(start_str);
+
+	uuid_str = strnchr(len_str, buf_len, ':');
+	if (!uuid_str) {
+		dev_err(dev, "Failed to find uuid_str: %s\n", len_str);
+		return -EINVAL;
+	}
+	*uuid_str = '\0';
+	uuid_str += 1;
+
+	/* Optional 4th and 5th fields: more flag and shared_extn_seq. */
+	more_str = strnchr(uuid_str, buf_len, ':');
+	if (more_str) {
+		unsigned long long val;
+
+		*more_str = '\0';
+		more_str += 1;
+		seq_str = strnchr(more_str, buf_len, ':');
+		if (seq_str) {
+			*seq_str = '\0';
+			seq_str += 1;
+			if (kstrtoull(strim(seq_str), 0, &val) || val > U16_MAX) {
+				dev_err(dev, "Failed to parse seq: %s\n", seq_str);
+				return -EINVAL;
+			}
+			shared_extn_seq = val;
+		}
+		if (kstrtoull(strim(more_str), 0, &val)) {
+			dev_err(dev, "Failed to parse more: %s\n", more_str);
+			return -EINVAL;
+		}
+		more = val;
+	}
+	/*
+	 * uuid_str is the last mandatory field; trim shell-added '\n' so
+	 * parse_tag()/uuid_parse() see a clean string.
+	 */
+	uuid_str = strim(uuid_str);
+
+	if (kstrtoull(start_str, 0, &start)) {
+		dev_err(dev, "Failed to parse start: %s\n", start_str);
+		return -EINVAL;
+	}
+
+	if (kstrtoull(len_str, 0, &length)) {
+		dev_err(dev, "Failed to parse length: %s\n", len_str);
+		return -EINVAL;
+	}
+
+	dc_delete_extent(dev, start, length);
+
+	if (type == DCD_FORCED_CAPACITY_RELEASE) {
+		dev_dbg(dev, "Forcing delete of extent %#llx len:%#llx\n",
+			start, length);
+		dc_drop_accepted(dev, start, length);
+	}
+
+	rc = log_dc_event(mdata, type, start, length, uuid_str,
+			  shared_extn_seq, more);
+	if (rc) {
+		dev_err(dev, "Failed to add event %d\n", rc);
+		return rc;
+	}
+
+	return count;
+}
+
+/*
+ * Format <start>:<length>:<uuid>[:<more_flag>[:<shared_extn_seq>]]
+ *
+ * With the more flag set the release record is one of a chain; a further
+ * record without the flag closes the chain.
+ */
+static ssize_t dc_del_extent_store(struct device *dev,
+				   struct device_attribute *attr,
+				   const char *buf, size_t count)
+{
+	return __dc_del_extent_store(dev, attr, buf, count,
+				     DCD_RELEASE_CAPACITY);
+}
+static DEVICE_ATTR_WO(dc_del_extent);
+
+static ssize_t dc_force_del_extent_store(struct device *dev,
+					 struct device_attribute *attr,
+					 const char *buf, size_t count)
+{
+	return __dc_del_extent_store(dev, attr, buf, count,
+				     DCD_FORCED_CAPACITY_RELEASE);
+}
+static DEVICE_ATTR_WO(dc_force_del_extent);
+
+/* Remove an accepted extent with no record of it and overflow the DC log */
+static ssize_t dc_lose_extent_store(struct device *dev,
+				    struct device_attribute *attr,
+				    const char *buf, size_t count)
+{
+	struct cxl_mockmem_data *mdata = dev_get_drvdata(dev);
+	struct mock_event_log *log = &mdata->mes.mock_logs[CXL_EVENT_TYPE_DCD];
+	u64 start;
+	int rc;
+
+	if (kstrtou64(buf, 0, &start))
+		return -EINVAL;
+
+	scoped_guard(mutex, &mdata->ext_lock) {
+		struct cxl_extent_data *ext;
+
+		ext = xa_erase(&mdata->dc_accepted_exts, start);
+		if (!ext)
+			return -ENOENT;
+		kfree(ext);
+		mdata->dc_ext_generation++;
+	}
+	scoped_guard(write_lock, &log->lock)
+		log->nr_overflow++;
+
+	/* The host only sees the overflow flag along with a record */
+	rc = log_dc_event(mdata, DCD_REGION_CONFIGURATION_UPDATED, 0, 0, "", 0,
+			  false);
+	return rc ?: count;
+}
+static DEVICE_ATTR_WO(dc_lose_extent);
+
 static struct attribute *cxl_mock_mem_attrs[] = {
 	&dev_attr_security_lock.attr,
 	&dev_attr_event_trigger.attr,
 	&dev_attr_fw_buf_checksum.attr,
 	&dev_attr_sanitize_timeout.attr,
+	&dev_attr_dc_inject_extent.attr,
+	&dev_attr_dc_inject_shared_extent.attr,
+	&dev_attr_dc_del_extent.attr,
+	&dev_attr_dc_force_del_extent.attr,
+	&dev_attr_dc_lose_extent.attr,
 	NULL
 };
 ATTRIBUTE_GROUPS(cxl_mock_mem);
diff --git a/tools/testing/cxl/test/mock.h b/tools/testing/cxl/test/mock.h
index 846d7c5d6eaa..7ffed41ac02d 100644
--- a/tools/testing/cxl/test/mock.h
+++ b/tools/testing/cxl/test/mock.h
@@ -7,6 +7,15 @@
 
 extern bool hmem_test;
 
+/*
+ * Mock serial sentinel.  The cxl_mock_mem probe stamps this serial on
+ * exactly one platform device (cxl_mem with id 0); that single memdev's
+ * DC partition is marked shareable in mock_cxl_endpoint_parse_cdat() so
+ * the suite can exercise shareable-extent code paths without losing the
+ * non-shareable coverage on the other mock memdevs.
+ */
+#define MOCK_DC_SHAREABLE_SERIAL 0xDCDCULL
+
 struct cxl_mock_ops {
 	struct list_head list;
 	bool (*is_mock_adev)(struct acpi_device *dev);
-- 
2.43.0

