Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366376;
	b=nBGLENB//8fiPzyLLFxYf7hGTGmUUjmlnSjB7nCVZBqhiXa00o2yEoyps97uCBgQMRTL
	 LkKp1xQE2RlzkjTAmKVw2wUbcq5bQI8Tra/gPhHA1Z8o6NtOmmxbB3tuAckswYcz8qOwr
	 DjoxkFhUWnxX78scCWRzLldKQIN0V1vboEe3ew6kCAlMtHNRSn7Rxt1chZvUJXcz5dp8A
	 NzFjqziHH2b+8Ejfvl0amSSWOf6N8cbwxFfv1zUsvgVcjWjc3OC9YFPNBBJgqmaHfXixz
	 uAY2e2RCzE3VSZfLy74lFTFYztgiZsWVSUIf6nuR31xzOuRst4z3EERWNFBbLHbwk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HRT6ZWQZlYKAS76fHIO05YHXjbBHIVVCrSLBJm9lreY=;
	b=0dkR5J3Kisgqe5DRo3KuaCYkhFss+M8kC9y76HsAJ+IWK9V3pID080bXImknaF0TjuDs
	 PBDsLljeRTYtJUGo5Y7TXV5OQlYzQG/hOuW3jpzK6slWTAgtzR/oowrjerrU5ZkLDR7e1
	 5+oRCLgKC/SfJTRu87qjBq4GHNRHfpy6eOOW8p+zpawWFV6gXTVCBTQHbjmmIhStF1Y9c
	 XAptjD6v+TbfbdfEuYJ0L0bpkiQOgUrgwCYkPPztS6nV5j18dhrLmtFyFHEN3G26TPUlE
	 eoisBLZtnrB5FDPeOsLrB1Y9pvpWB01g+7ZCglBmHyrdsm68ozTabHpZV1YTEWr9ToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="GLbnj/pR";
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CEF606A31D
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GLbnj/pR
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92106d5371dso12816876d6.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366375; x=1797971175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRT6ZWQZlYKAS76fHIO05YHXjbBHIVVCrSLBJm9lreY=;
        b=GLbnj/pRMeZ48YTBA3IyZTEQmpKtsiFPGCK9UBUcN2kgyBbTpBC0ficRC/BiVPCUww
         Fw7qKq/qHp3dD8JxldohqrZFgsB1WGHk7mJRHpVSidibk40LgChodKnvVAIenco2Fjnx
         1KGZpNzHfh3jKtyNnVffRefGU1OckdkHCNOtr+UYM0tY/8XlPj+Ika36QSpPv96dK2va
         4I7XDHsPYVIP2wgDhcco7aG6qTJ9nOcQNVg36tZfEE77HK5H2J+LNXkWCR5RyXL8w2wd
         yXqnsI4/TAexO8Cd0jt7+aFxUE5OtzoPtanJ3xke1wQ4Cd0PLLfJngNCyY2QZl4ltOD0
         5Gew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366375; x=1797971175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRT6ZWQZlYKAS76fHIO05YHXjbBHIVVCrSLBJm9lreY=;
        b=LtkQmwkMd7+dnBSQ3Sh8piAMAgCfvSM0GW4OQQZiK6Vt4FLLxpkoEhyz+8LzEOWhWP
         +6FIYjgh+N4Wti6UxQkIRo/15e1qeX7LsKJeZQ0Rl+xlw2ZOBlvyBB/FWdQroS0tc64S
         ze2XNoS9z4RcuIi0Ax7QsXpwTf2S9dSHo9n7vSS9YjSYUCgCTA1mU4aP3YJkwO2fT05d
         nIzqJ1pC6GDWL/eaPtURZALXzn1Jj7gBTRt5az8A1NqkoIqgWaLkuFpDDFqgBE9Vcf25
         2d3hsGSJrdsLnvMUsefCSvWXdYEZ/omh0C8btzPEkuGcxW8aVtARLFccmROS0lq+4+Iw
         3jwQ==
X-Forwarded-Encrypted: i=1; AL+hErG98M13DFKyUhQDQz4pFREs2mtI6cKLJOIfs1pXdroP7sDVv9r1DCBC9+mwwOEM5cJT9aJbwkySU4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMqP7JMR6sOHgMY+Wy/Q3duxOKKfHGbzuzviIHrh5NlMb+qPi4
	BbZjWZK7OR+m3c2zf0rRF0hc49BLroNdHXGUXkG+dFUBIq1PxJSTFErMK4O9c2NXMNI=
X-Gm-Gg: AZFdTZceE9dwZE1EFBSvy8GGsY7ptyuSVwYl1FFW6wJAI09l/4vhhF/i1WowjiRqVkD
	JtRolQbXxi87DvYU6Q7RT0JbVcWopvIlcEVWSmKZtpHis2ioy1hOQtSaBCy4fx+8AohgygF1rCT
	MIH0i4HG5sZQ2JY7GXMsob9KgrVz8BhyyeiMTIxXYwONUS2zzcIAxUzpTidrItMPdlfw+8MSh4i
	MgrbGK6F9awCFGLMdcowCqG+i1YDHoUwZz8KfaTrVS1fAbzyBBD9Pd5zyXs4ZieZqCpFpHnKYSF
	bdMQJgBxIqL0J6NP7+fCPkwQwvDjEPRY0e9uiBkyozHaByoQcncJYg2+IAMY/nV6HSq0pQI/0Ka
	rzeZ0Dan2rDTZ8S5UlJqUeLvNqaPOxKlSCN7j4im5YlKM0fANOyelNlhyv/7TqTsZOmmHlZh/Nq
	tolfFzTrhgww2kv9PsH1mEeElPZWtmSUe7aCsbTzBcE+kvjj9W77DsCG70rLis2nOc+RSikS1aZ
	mEWpmLpxZYaD6EbQOvlpCmG8duh3RvbF03P5KNuiLwjGHFnXeHHD/vaf0Qmr4IVjNgPd+IvUzqg
	Yzrl128xZ81RY5gpXjhF2xc3yz7UvdPcy2mC20L5OICvwl6+Quohm15de1ionSdf/bYZOYVklyF
	2rHFnsg==
X-Received: by 2002:a05:6214:4a89:b0:923:d391:e113 with SMTP id 6a1803df08f44-92436a3d258mr1318936d6.26.1797366374573;
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:51 -0500
Subject: [ndctl PATCH v2 5/7] daxctl: report whole-device hotplug state in
 'daxctl list'
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-5-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Report daxX.Y/state as 'hotplug_state' in 'daxctl list'. The kernel
only updates it when written, so it goes stale if blocks are toggled
individually. Report 'inconsistent' when the blocks' online state or
zone disagrees with it; online_memblocks, total_memblocks and movable
show the actual state.

The attribute only appears when daxX.Y/state exists, so output on
older kernels is unchanged. ('state' already reports 'disabled'.)

Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/json.c | 47 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/daxctl/json.c b/daxctl/json.c
index cf81fe6..986b695 100644
--- a/daxctl/json.c
+++ b/daxctl/json.c
@@ -12,6 +12,42 @@
 #include "filter.h"
 #include "json.h"
 
+/*
+ * daxX.Y/state only changes when written, so it goes stale if blocks are
+ * toggled individually. Report "inconsistent" if the blocks disagree.
+ */
+static const char *hotplug_state(enum daxctl_kmem_state state, int online,
+		int total, int movable)
+{
+	int all_online = total > 0 && online == total;
+
+	switch (state) {
+	case DAXCTL_KMEM_UNPLUGGED:
+		if (total == 0)
+			return "unplugged";
+		break;
+	case DAXCTL_KMEM_OFFLINE:
+		if (total > 0 && online == 0)
+			return "offline";
+		break;
+	case DAXCTL_KMEM_ONLINE:
+		if (all_online)
+			return "online";
+		break;
+	case DAXCTL_KMEM_ONLINE_KERNEL:
+		if (all_online && movable == 0)
+			return "online_kernel";
+		break;
+	case DAXCTL_KMEM_ONLINE_MOVABLE:
+		if (all_online && movable == 1)
+			return "online_movable";
+		break;
+	default:
+		break;
+	}
+	return "inconsistent";
+}
+
 struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 		unsigned long flags)
 {
@@ -19,6 +55,7 @@ struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 	const char *devname = daxctl_dev_get_devname(dev);
 	struct json_object *jdev, *jobj, *jmappings = NULL;
 	struct daxctl_mapping *mapping = NULL;
+	enum daxctl_kmem_state state;
 	int node, movable, align;
 
 	jdev = json_object_new_object();
@@ -92,6 +129,16 @@ struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 			jobj = NULL;
 		if (jobj)
 			json_object_object_add(jdev, "movable", jobj);
+
+		state = daxctl_dev_get_kmem_state(dev);
+		if (state != DAXCTL_KMEM_UNKNOWN && num_online >= 0 &&
+		    num_sections >= 0) {
+			jobj = json_object_new_string(hotplug_state(state,
+					num_online, num_sections, movable));
+			if (jobj)
+				json_object_object_add(jdev, "hotplug_state",
+						       jobj);
+		}
 	}
 
 	if (!daxctl_dev_is_enabled(dev)) {

-- 
2.56.1

