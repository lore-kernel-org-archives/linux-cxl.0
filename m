Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385429;
	b=xBVwKemiQ+5Ph6haVRozS2wiaKCcaB64PFV8uUPtTjj2a8QjkXQxgysHA1ZsUc7wzSle
	 ci1M/hD/2yD1xKGrV/moYARNYitBqyoAdcR6IJEUHjlQp0m8k/YpQOT87AVnkfhNgqYnC
	 MQbFI39KkCJQN9ri6pdyXpQj0G7AeoYqW0kIFPtFtBQpvS6Z0Is1fJw7kUI1h1wHOJaVv
	 9nmMkZTOdJA8DRVAjJjVQYmh7Cq9/obXq5vSkL3XpGndnQlLwBWThAuVgByRuiKCG+BpG
	 taqXxeTikt1aatR8+D5lizaEKhHeNrCA7f7g7sK4gHEFo/J05p/NkNbhRl+FpjBGwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XZIFC8Z2pbuxyrhqqVpTujpXR63qLWS6nhzbQmeJnSE=;
	b=IYS1ZmREsJaV9pcJvbNx5rjv9bJSceb3NEmRoV4VO+Gx4H0aTHoz9Uh/ZdUa3+ZQID1Y
	 kEn63+CDMqKa+iPWaRlOvCO2eefOxSTeV3h/Uejma0iEnKU1E4ZQtOxvcqozqtW12iYdu
	 LR3uVBBe3tBCSWgudSniwtNjAGe42UbdkEHP55EEB7DEAmJ23U0yAeQRVSEzNR54HQGMg
	 bNZ8xHGMS6/xKxjcPITDnRlIiHb5wdRc4DsavYyS7T2B7e6lnOC5S8matUMQmCcp44YOH
	 ZlOnJiAxulvzoIY67iPpy1aRNFLQD8k71sZ1BAkkS2pRxp4aIraLz9kM1zPwTBobrWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMgN2uJV;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B747606A33D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B747606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMgN2uJV
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1922494c88.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385427; x=1797990227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZIFC8Z2pbuxyrhqqVpTujpXR63qLWS6nhzbQmeJnSE=;
        b=ZMgN2uJV2ptxB5o3Akcs67vFUDUzIEYGiogRl7W06Fr0IqFRu5h+pzN3nVUJnGVTUJ
         YzI5lqSFcMFFj7FkAihKNn5o9WUjzlfw/SIfzD/6gS7wRNXG/vZRmzo8VV+pvskiajYW
         aBgUQCmsp5rEfiVTuAkojWj1wEs+0BhA9Jz+QSA9DWFfySvlpl2+ErNAF825Z0JEnz3P
         tbLsZ8zR7mFgWrOqoIBNt4tT7lbZYsTTPBGD9TgXjxMwYfy5xfglHWnZyn2RL/NXWd8q
         Dz2lvKr5qZ0CsAwI6mSWL3A2d5LHNfPwGs5h8kY1gA3+6OX3zlca/smFPNuQe7+OSK2R
         vahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385427; x=1797990227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZIFC8Z2pbuxyrhqqVpTujpXR63qLWS6nhzbQmeJnSE=;
        b=DjjnxcXeUodwXvxBAERc2dmdvCOKL818/N8cMO99jJzTMpjjQkxSAfSnGuhdYsTZNc
         gS4B2X8wi9Wj3M9BjKCR5RDcVjARa5gXiS6myativqgFAC+n10wSciWvCxKblRUVCw7Z
         LvOzW1+Lk7/OLxMykw/J/d+RUcHdNB6RbZyk+FYO/BQRQMq783Vcu7Opbe+1L9uidtBZ
         u4OPd98AOUG5O1L3yxsD23jr5vY6qY0H9V6z/nu5oOlR+Cojw8VLuX4uyERSeyrOAO7d
         +bQq8Ll5JYadq0pA25oGGkYGg0vKH2HXMo2PZ3lksY4F13SqJV5Sb2Pw5COceVoLGy5B
         TzVA==
X-Gm-Message-State: AB4q+uHNLHAqLroDZi8UdwfTPf/+o1xxPJtIw7KM5kbqrU7/YF0aeqTu
	T/yoppitUgKLEP0j/NpZcG065De8y+Oypqgcyb6uq+C1YuNPn01BZ2HO
X-Gm-Gg: AZFdTZfPSvucqkqu3fAKu+ETLh+MxU/FhfcCAMftZR8z9nTVLfE64KSeNbKcmxRuhvd
	pveWPIjht7b43DnXvg+BD3/v2tH5GxK5CIbCZgpuh7Md13//3t4hjIzjf6MUtK1kQzBYv11FDHu
	gN6Lct15hy/1zcvliazn2E0HL1LqmL9VzO22ka2CBny/V8LtJ66GmKrHqulL8R1ZlCgy25+Gp4m
	AxraRnkzL05zAH+CBXWJ1VKNJsmyB5F5W8T2EqU10hQBnsZse4/egdjQmiDsposX3jsuu7PfnMm
	FmjniwXZTtNdjKmEABfix4MrOvHQ1Yn53c/tYUi8EieiJ49dcDIKJA0GaGtZJPRVYgUDlLC9CR4
	KT/NabT6fw+MlLV3mACM+Bq+tGrxHH6YeJRqxJH/Zo9ao0mXwbIEZ1A9noHe/R2xdNA8/Wng4RR
	D3IEGzz8CpHFo7GnuzASk+fRXE1QJxuWHsrRtDu8g6apUDy/qVb1r//Fuhd9B6j3mwqoHvFVL70
	80xJIPcQPzvGxC5X72gJMOQM0nMuKztSSKPPbrabG45GzTLev4Gdy+mm3XGLBJnDW8A+9SMV8wu
	+vt7ia6Kf//tAI0ibJLYx66hs5vdw6gtY/Fzyockf0p9L7bmFa5iNtmyFiIfsq3cNwNL0Z3WmZS
	mF8Zfl8TBiJF3jbJzCdMLJZS7ZxBTKQ==
X-Received: by 2002:a05:7300:503:b0:386:c850:1f25 with SMTP id 5a478bee46e88-38a546813eemr1664244eec.21.1797385427255;
        Tue, 15 Dec 2026 17:43:47 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:46 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Li Ming <ming.li@zohomail.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	John Groves <John@Groves.net>,
	Ira Weiny <iweiny@kernel.org>,
	Anisa Su <anisa.su@samsung.com>
Subject: [ndctl PATCH 3/4] cxl/region: Add extent output to region query
Date: Wed, 16 Dec 2026 10:46:07 +0900
Message-ID: <20261216014633.18364-4-anisa.su@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216014633.18364-1-anisa.su@samsung.com>
References: <20261216014633.18364-1-anisa.su@samsung.com>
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

DCD regions have 0 or more extents.  The ability to list those and their
properties is useful to end users.

Add an option for extent output to region queries.  An example of this
is:

	$ ./build/cxl/cxl list -r 8 -Nu
	{
	  "region":"region8",
	  ...
	  "type":"dc",
	  ...
	  "extents":[
	    {
	      "offset":"0x10000000",
	      "length":"64.00 MiB (67.11 MB)",
	      "uuid":"00000000-0000-0000-0000-000000000000"
	    },
	    {
	      "offset":"0x8000000",
	      "length":"64.00 MiB (67.11 MB)",
	      "uuid":"00000000-0000-0000-0000-000000000000"
	    }
	  ]
	}

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 Documentation/cxl/cxl-list.txt | 29 +++++++++++++++++
 cxl/filter.h                   |  3 ++
 cxl/json.c                     | 59 ++++++++++++++++++++++++++++++++++
 cxl/json.h                     |  3 ++
 cxl/list.c                     |  3 ++
 util/json.h                    |  1 +
 6 files changed, 98 insertions(+)

diff --git a/Documentation/cxl/cxl-list.txt b/Documentation/cxl/cxl-list.txt
index 193860b..7512687 100644
--- a/Documentation/cxl/cxl-list.txt
+++ b/Documentation/cxl/cxl-list.txt
@@ -426,6 +426,35 @@ OPTIONS
 }
 ----
 
+-N::
+--extents::
+	Append Dynamic Capacity extent information.
+----
+13:34:28 > ./build/cxl/cxl list -r 8 -Nu
+{
+  "region":"region8",
+  "resource":"0xf030000000",
+  "size":"512.00 MiB (536.87 MB)",
+  "type":"dc",
+  "interleave_ways":1,
+  "interleave_granularity":256,
+  "decode_state":"commit",
+  "extents":[
+    {
+      "offset":"0x10000000",
+      "length":"64.00 MiB (67.11 MB)",
+      "uuid":"00000000-0000-0000-0000-000000000000"
+    },
+    {
+      "offset":"0x8000000",
+      "length":"64.00 MiB (67.11 MB)",
+      "uuid":"00000000-0000-0000-0000-000000000000"
+    }
+  ]
+}
+----
+
+
 -r::
 --region::
 	Specify CXL region device name(s), or device id(s), to filter the listing.
diff --git a/cxl/filter.h b/cxl/filter.h
index 54cd6b6..0416f65 100644
--- a/cxl/filter.h
+++ b/cxl/filter.h
@@ -36,6 +36,7 @@ struct cxl_filter_params {
 	bool alert_config;
 	bool dax;
 	bool media_errors;
+	bool extents;
 	int verbose;
 	struct log_ctx ctx;
 };
@@ -98,6 +99,8 @@ static inline unsigned long cxl_filter_to_flags(struct cxl_filter_params *param)
 		flags |= UTIL_JSON_DAX | UTIL_JSON_DAX_DEVS;
 	if (param->media_errors)
 		flags |= UTIL_JSON_MEDIA_ERRORS;
+	if (param->extents)
+		flags |= UTIL_JSON_EXTENTS;
 	return flags;
 }
 
diff --git a/cxl/json.c b/cxl/json.c
index 44d51b8..60c8a5b 100644
--- a/cxl/json.c
+++ b/cxl/json.c
@@ -1057,6 +1057,62 @@ void util_cxl_mappings_append_json(struct json_object *jregion,
 	json_object_object_add(jregion, "mappings", jmappings);
 }
 
+void util_cxl_extents_append_json(struct json_object *jregion,
+				  struct cxl_region *region,
+				  unsigned long flags)
+{
+	struct json_object *jextents;
+	struct cxl_region_extent *extent;
+
+	if (!cxl_extent_get_first(region))
+		return;
+
+	jextents = json_object_new_array();
+	if (!jextents)
+		return;
+
+	cxl_extent_foreach(region, extent) {
+		struct json_object *jextent, *jobj;
+		unsigned long long val;
+		char uuid_str[40];
+		uuid_t uuid;
+		int seq;
+
+		jextent = json_object_new_object();
+		if (!jextent)
+			continue;
+
+		val = cxl_extent_get_offset(extent);
+		jobj = util_json_object_hex(val, flags);
+		if (jobj)
+			json_object_object_add(jextent, "offset", jobj);
+
+		val = cxl_extent_get_length(extent);
+		jobj = util_json_object_size(val, flags);
+		if (jobj)
+			json_object_object_add(jextent, "length", jobj);
+
+		cxl_extent_get_uuid(extent, uuid);
+		uuid_unparse(uuid, uuid_str);
+		jobj = json_object_new_string(uuid_str);
+		if (jobj)
+			json_object_object_add(jextent, "uuid", jobj);
+
+		seq = cxl_extent_get_shared_extent_seq(extent);
+		if (seq >= 0) {
+			jobj = json_object_new_int(seq);
+			if (jobj)
+				json_object_object_add(jextent,
+						       "shared_extent_seq", jobj);
+		}
+
+		json_object_array_add(jextents, jextent);
+		json_object_set_userdata(jextent, extent, NULL);
+	}
+
+	json_object_object_add(jregion, "extents", jextents);
+}
+
 struct json_object *util_cxl_region_to_json(struct cxl_region *region,
 					     unsigned long flags)
 {
@@ -1161,6 +1217,9 @@ struct json_object *util_cxl_region_to_json(struct cxl_region *region,
 		}
 	}
 
+	if (flags & UTIL_JSON_EXTENTS)
+		util_cxl_extents_append_json(jregion, region, flags);
+
 	if (cxl_region_qos_class_mismatch(region)) {
 		jobj = json_object_new_boolean(true);
 		if (jobj)
diff --git a/cxl/json.h b/cxl/json.h
index eb7572b..f9c07ab 100644
--- a/cxl/json.h
+++ b/cxl/json.h
@@ -20,6 +20,9 @@ struct json_object *util_cxl_region_to_json(struct cxl_region *region,
 void util_cxl_mappings_append_json(struct json_object *jregion,
 				  struct cxl_region *region,
 				  unsigned long flags);
+void util_cxl_extents_append_json(struct json_object *jregion,
+				  struct cxl_region *region,
+				  unsigned long flags);
 void util_cxl_targets_append_json(struct json_object *jdecoder,
 				  struct cxl_decoder *decoder,
 				  const char *ident, const char *serial,
diff --git a/cxl/list.c b/cxl/list.c
index 0b25d78..47d1351 100644
--- a/cxl/list.c
+++ b/cxl/list.c
@@ -59,6 +59,8 @@ static const struct option options[] = {
 		    "include alert configuration information"),
 	OPT_BOOLEAN('L', "media-errors", &param.media_errors,
 		    "include media-error information "),
+	OPT_BOOLEAN('N', "extents", &param.extents,
+		    "include extent information (Dynamic Capacity regions only)"),
 	OPT_INCR('v', "verbose", &param.verbose, "increase output detail"),
 #ifdef ENABLE_DEBUG
 	OPT_BOOLEAN(0, "debug", &debug, "debug list walk"),
@@ -135,6 +137,7 @@ int cmd_list(int argc, const char **argv, struct cxl_ctx *ctx)
 		param.decoders = true;
 		param.targets = true;
 		param.regions = true;
+		param.extents = true;
 		/*fallthrough*/
 	case 0:
 		break;
diff --git a/util/json.h b/util/json.h
index 560f845..79ae324 100644
--- a/util/json.h
+++ b/util/json.h
@@ -21,6 +21,7 @@ enum util_json_flags {
 	UTIL_JSON_TARGETS	= (1 << 11),
 	UTIL_JSON_PARTITION	= (1 << 12),
 	UTIL_JSON_ALERT_CONFIG	= (1 << 13),
+	UTIL_JSON_EXTENTS	= (1 << 14),
 };
 
 void util_display_json_array(FILE *f_out, struct json_object *jarray,
-- 
2.43.0

