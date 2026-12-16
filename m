Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385236;
	b=lZ1zpiKyVARSopRbma6t8r3Pafk2Du20pP5+K6+g4GnaD7b92dUeHx3BOUTBkOJOg2J4
	 dpX+mpBuktm37G9wUNGd1vvelj/KC5KzgdhVImn5LVvjcXxqzzMQGn/Q5NF/Xe5H19gU+
	 hMVhCZGvLwzZisw+Bw1f+97t7ErdAX6RFTIRN/3p221h7odFkVqQNokWiZgmFVMZScdiJ
	 BejXx/yRk9P9SJnLyHwRzF1UVUznRbPt5aMqPPO2G9HQf+uxyVDHML31xhmXQ6Yhbq7Qw
	 FqIMyEFUI8z72lhrj/pKQ92TyghVejtYWJtv25Vp03opidBD2NVeOO5hfxfHOwHqFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+0hid0yHnb214Lh+LJjZYvZXTDfPRYr8uIuNYzbosc=;
	b=xlRW8ywtmB7MnAhGIBfcTW0TPHpU2L4/EXhITyfvmQ6BdwLKArZRPf/CSKt6kXAfYoj8
	 evpAgomRHgY51h2aoYalP/h+35wsXFaa1GVJZ2i8kDp/mY1p4aPLceSMpgDuqGSSBJ7du
	 pNGqUoQZGGP55bQdloEDY9rW5Jnzwn+06kIAQ0zgkLjzO1vHkVjAFGEE/kGcEo7GZBK0z
	 UvB08KDM5hLEzIcHhQvfCo3DkpuRsC6uHpFZ42pj7avbQpKYY9u2lq1Gy6IfL66200Egl
	 zAPfmH10dAHLhJ59pZixW8m1pi2liPlyUfPqqTJP7EZWIulIl4Y1IX+AeBEX4twJbdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyb5xNgX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F93A606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F93A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyb5xNgX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so3534702eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385236; x=1797990036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+0hid0yHnb214Lh+LJjZYvZXTDfPRYr8uIuNYzbosc=;
        b=Gyb5xNgXavsqoj0KXF4Z3SvEjqL4yBFLfSabbRcpDdkgFZCdEkeeXa2GA12vzGBY3Z
         DCq4z472SWOK7FFPelAwHyvLQj722anxmbQZgFx94JYsBiVbByDdfixCn2xv1z8CXufE
         mZdHJvDCIsxlHrA/1Nri2UowmShKDEPLGVHlgLoDkL0fAX0TTXTELYeWjfUUNYQ7WEk6
         /9Wl3EPzuJMIpv4ljkQ3MD8a0cHYKQ5khHu7s0F8gnyOdPrky4CmOoZEtIZwKaZi7z/g
         vY13+SAPANdC3toOPBFHmvvQf6yUTWrHwJdon+O7XHNwrWI4Zzk05tIwjvNOEqoH32PP
         04lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385236; x=1797990036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+0hid0yHnb214Lh+LJjZYvZXTDfPRYr8uIuNYzbosc=;
        b=ZY/YVozuIKx7sWXSpAfnvem92NawDms82yCxy4ceY8pXeGKDCY1CQBTB7IiXMk6n8D
         9SXVmpHdaCBh2c9ocE0w6nnVJ/ui7ss8EOXPInjB42VCjT3bzp4Pjlba/06lmk4v9Qf9
         zJjB4BNhn5HLLZOIYrQT9VmtD212KY5uzZtSJMvJcBH9los/FHf+iRfpajDVHBqvEhlE
         o5JQgrc3diW3SN6W6tST9l8rWo5B1q6IcPY92dBCj7228zhICKrI+2BYvfAnEmdt3cQ9
         E54jp3MlcfCnylYKq6J59jz/2qJBEsDqjk9OwXEhl+fa1yeoxPaZCOGW6Rc5Q7isZKT5
         P98A==
X-Gm-Message-State: AB4q+uGuezOSn8hk1HQ2Xx8Ytyf0MKIzuBnI+T394S5Gsl0uHTfczwn5
	REqkkBh4DOcjsSazbBTskSirN0O5+qZ1tI4qOEbQiQmftvXwyFvA9p+bhOIYS1Hg
X-Gm-Gg: AZFdTZfZDib8wd/HE6YahcuWh12eM4QGc1885FhOnU3hbst5IsmEg0QIXpomAdIviMT
	HleXmSeARjcxRkaMi9aGgzkEK6XQmCmOMgpZoKFMdvB7bQTXZFr9zd6ySJKCgANxIb4hTdvjpWR
	BC2ogiJBpam9FfJfRmCPRiugVe+7vMXW6is64hqdWbhMnyQu+ZeEIP4MT4gvSNthGdSS3jFAFfA
	YhM3licK+Z8bcft0FN2PSSSdCJuy5bhvGZOId1ln+oA0hMW/ecL8xpJO7yzdARzP7ifDlB+vBY/
	m5VZ4/VsHQXlTKBA1aaWshdceQJ6LwEOruLy4m9wQX99fToKi9Ar+LBGtRrCM6IVThAvjlimOXJ
	F4L/6ugJqDgkVayMhu0r6DYJg2Dh+4WIcHeOZHO/2L3aPVvH7dwdJM5/6EEUW0sxsO3yj/Mwdgy
	S6Ek94FLYRkd/qEOoGknvauW7HdRWb+dq7+1HVpwp9Xgv9AwWgJpjnlQLesY0iLj63Lf2NDXfvG
	K3niYfyWl9QhhYIXF+b8L7iMw8u+r5Wzyj18Ss+HsJCACs6M+68TUOb90CgxzloocUfkDDIHfQ1
	P6vIz+SvKtHlCPdGHS45FsL1hP7cg7OKq7d53bf4sbOfiUz9JCd/vVVrYwJrtl11ien9aqlrCeo
	SrKUbqijYIuSQj4fAJgQR9Mz7DK6YEys=
X-Received: by 2002:a05:7300:430d:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a57696ad2mr706399eec.17.1797385235449;
        Tue, 15 Dec 2026 17:40:35 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:35 -0800 (PST)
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
Subject: [PATCH v2 12/20] cxl/mem: Trace Dynamic capacity Event Record
Date: Wed, 16 Dec 2026 10:36:30 +0900
Message-ID: <20261216014157.17959-13-anisa.su887@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: Ira Weiny <iweiny@kernel.org>

CXL r4.0 section 8.2.10.2.1.6 defines the Dynamic Capacity Event Record.
User space can use trace events for debugging dynamic capacity changes.

Add DC trace points to the trace log.

Based on an original patch by Navneet Singh.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. The Host ID field is gone: it is valid only for the record types the
   FM receives (Alison Schofield).
2. The flags byte, which carries More, is traced (Alison Schofield).
3. The entry and output fields are named after the record's fields
   (Alison Schofield).
---
 drivers/cxl/core/mbox.c  |  4 +++
 drivers/cxl/core/trace.h | 75 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 79 insertions(+)

diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 07cb04bf4350..08e741a27aa9 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1029,6 +1029,10 @@ static void __cxl_event_trace_record(struct cxl_memdev *cxlmd,
 		ev_type = CXL_CPER_EVENT_MEM_MODULE;
 	else if (uuid_equal(uuid, &CXL_EVENT_MEM_SPARING_UUID))
 		ev_type = CXL_CPER_EVENT_MEM_SPARING;
+	else if (uuid_equal(uuid, &CXL_EVENT_DC_EVENT_UUID)) {
+		trace_cxl_dynamic_capacity(cxlmd, type, &record->event.dcd);
+		return;
+	}
 
 	cxl_event_trace_record(cxlmd, type, ev_type, uuid, &record->event);
 }
diff --git a/drivers/cxl/core/trace.h b/drivers/cxl/core/trace.h
index 64c6ce0878e2..b7aa08b2bb65 100644
--- a/drivers/cxl/core/trace.h
+++ b/drivers/cxl/core/trace.h
@@ -1108,6 +1108,81 @@ TRACE_EVENT(cxl_poison,
 	)
 );
 
+/*
+ * Dynamic Capacity Event Record - DCER
+ *
+ * CXL r4.0 section 8.2.10.2.1.6 Table 8-229
+ */
+
+TRACE_DEFINE_ENUM(DCD_ADD_CAPACITY);
+TRACE_DEFINE_ENUM(DCD_RELEASE_CAPACITY);
+TRACE_DEFINE_ENUM(DCD_FORCED_CAPACITY_RELEASE);
+TRACE_DEFINE_ENUM(DCD_REGION_CONFIGURATION_UPDATED);
+
+#define show_dc_evt_type(type)	__print_symbolic(type,				\
+	{ DCD_ADD_CAPACITY,			"Add capacity" },		\
+	{ DCD_RELEASE_CAPACITY,			"Release capacity" },		\
+	{ DCD_FORCED_CAPACITY_RELEASE,		"Forced capacity release" },	\
+	{ DCD_REGION_CONFIGURATION_UPDATED,	"Region configuration updated" } \
+)
+
+TRACE_EVENT(cxl_dynamic_capacity,
+
+	TP_PROTO(const struct cxl_memdev *cxlmd, enum cxl_event_log_type log,
+		 struct cxl_event_dcd *rec),
+
+	TP_ARGS(cxlmd, log, rec),
+
+	TP_STRUCT__entry(
+		CXL_EVT_TP_entry
+
+		/* Dynamic capacity Event */
+		__field(u8, event_type)
+		__field(u8, updated_region_index)
+		__field(u8, flags)
+		__field(u64, start_dpa)
+		__field(u64, length)
+		__array(u8, uuid, UUID_SIZE)
+		__field(u16, shared_extn_seq)
+	),
+
+	TP_fast_assign(
+		CXL_EVT_TP_fast_assign(cxlmd, log, rec->hdr);
+		__entry->hdr_uuid = CXL_EVENT_DC_EVENT_UUID;
+
+		/* Dynamic_capacity Event */
+		__entry->event_type = rec->event_type;
+
+		/*
+		 * The Updated Region Index is only defined for Region
+		 * Configuration Updated events (Table 8-229); report U8_MAX
+		 * (not a valid index) for other event types where the field
+		 * is reserved.
+		 */
+		if (rec->event_type == DCD_REGION_CONFIGURATION_UPDATED)
+			__entry->updated_region_index = rec->updated_region_index;
+		else
+			__entry->updated_region_index = U8_MAX;
+		__entry->flags = rec->flags;
+		__entry->start_dpa = le64_to_cpu(rec->extent.start_dpa);
+		__entry->length = le64_to_cpu(rec->extent.length);
+		memcpy(__entry->uuid, &rec->extent.uuid, UUID_SIZE);
+		__entry->shared_extn_seq = le16_to_cpu(rec->extent.shared_extn_seq);
+	),
+
+	CXL_EVT_TP_printk("event_type='%s' updated_region_index='%d' flags='%#x' " \
+		"start_dpa=%llx length=%llx uuid=%pU " \
+		"shared_extn_seq=%d",
+		show_dc_evt_type(__entry->event_type),
+		__entry->updated_region_index,
+		__entry->flags,
+		__entry->start_dpa,
+		__entry->length,
+		__entry->uuid,
+		__entry->shared_extn_seq
+	)
+);
+
 #endif /* _CXL_EVENTS_H */
 
 #define TRACE_INCLUDE_FILE trace
-- 
2.43.0

