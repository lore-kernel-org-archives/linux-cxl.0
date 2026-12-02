Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170826;
	b=mow8f26whPoH9P6BjGWYRUSbIbg9jac2FbomyHM3DotziXxhrUMCdAThpRQilXwSRnXs
	 YdTWrQf1uUqBprTsYh6jrgFseTeWhM9ansvHWdq1Pyg8MBXWCZT9mhE8USXRn/5+yjkKk
	 +RPkgxtGyMP2kTivKjTu1ftpIhh+tSdC0mYOxWSw1tc/AT6QH5b3+9cBczbRzndJ5uJZ+
	 xl8lJ5QKz/SyqgerF7vHM6ydFcgE6IDQyjDSNbDetP7mYrKSk6dAPtYdysDa0Hl/EtyST
	 vA2e8hsKlYoQSxYxJatAf0t8wDvHcTbWj5vBFfv5Bp6ewpqNTsMngJkwE6kiWT5uLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
	b=DlPJRLnPx4OXd7EWSfyUHgOkA0te5kUAuqXuWUGReP1AudBTJVyFrUBHktJV3dp1z8lW
	 qXuSH59O5YgrdggS2Hfz7acWgeUwJnIcJk5g0HyZsLPi3a5l8iHSeOSJRLfEez4ssb943
	 N9Bj0/3pcXXc06oPdwIMGqTR7ahiW4yuLHp/y5So6NSjd6nFEFmKJI2CnJQ779A2GyGUB
	 Cbomaq7AVBoVyQT1OiBeDEL4qNtK9I+oN7QzJ3S/UQnefA6TYJuuUesfqptfbithlCrdS
	 NN9xapWa6HI3wgsOfy/TBantJSziOCNrvJ1+4PqRWhDY75+fXDdeM05sXRQRxB2kZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IWlYyxoO;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106DD606A68A
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 00:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106DD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IWlYyxoO
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04004edf1so78527035ad.3
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 16:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170825; x=1796775625; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=IWlYyxoOm6lTRj4rEt5b4gGYbHBBtwk6wD4QwsQfW8GO28csIXmblBgpi/Cv1trItg
         QPskT8IrwOTBpRTcFHrDJ3GhC1VJiVNOdpXzZ4326DksqFZqyP1cB71DJn9DSD9winqt
         y/DpQ9zrKZ7dfY1YCQBElZcWFTnhFUvG3JjicBkSr8AJJoRYQgxLA731sMcf+WlwXvaS
         cviQX/u03SC8A+xZDtFR0K4pDFzuLOU42jbUDv+YW9wU7KJ8ROeteXT88islCC/9dNeT
         BhtDPLgI1fueK8rWt9N1UDLeQtQTGljbPQ4q5MEVHO/ZK6P3KMtpTz13+c/PsL6fX7mj
         bjQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170825; x=1796775625;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=vR6TSiNkgMYCibU954hyluox1lCP/5UlUbt9RsWYuSBLJGDbknn72s/pQERrcPB9NM
         SgW3UMiLmNBLCDvuSrcEyVePcLdhSkwDnckA0sJCWsCtF2cgySfa70X6VzF/Zc7S7Da8
         R9wn4mH4kTDfr9t1/t7451OGTldyK8gSt0M4/ZTSNpA9n+V9yzw0q6VXZzRynuHNV7OE
         zKjDRVGVbBpUIcob0H3q6NE2rjt3PA7NastIbxLcrcXX4CceZlnbgSa3cx6HeNsapDof
         m07POcC0jbzxQlS5w26e+QFhvvmXtb5hVPRsFqvHkEoudrNi6hJXlqoKb21RtzQi5FdD
         WN+g==
X-Forwarded-Encrypted: i=1; AL+hErF0BWiNFNVFRsuwBuiwz8RC0EhqT9eM9XzhVlPoBww26bGjt9gaEruksk+kCaoZCUZtS9kEekIJOyU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OwZiNl5bjZtjQWubAkkQbnPulkLZB6NHEQCpBW9d1smkwrtOv
	eLX2lg2NNAII2GXfC+a7Sfk6Xo97FKRFhFjNlefkAUzcJyypW4GOzFQhYAo4isXcMxPIeJdaDAo
	wUF93MMa/gwgp15ao0wPOLrswRw==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:cdb:4f65:709a])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr344405095ad.65.1796170824809;
 Tue, 01 Dec 2026 16:20:24 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:44 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-10-suseendranb@google.com>
Subject: [RFC PATCH 09/11] nvdimm/ramdax: support binding extmem platform devices
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"

Block-backed fsdax filesystems (such as XFS or ext4 mounted with -o dax)
need /dev/pmemX block devices on the libnvdimm bus rather than character
drivers/dax devices.

Allow CONFIG_RAMDAX when CONFIG_EXTMEM is enabled (including x86_64
configs without X86_PMEM_LEGACY or OF) and match "extmem" platform
devices via driver_override alongside OF pmem-region and e820_pmem (also
enabling ACPI arm64 hosts), registering each IORESOURCE_MEM range as a
labeled NVDIMM DIMM.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 drivers/nvdimm/Kconfig                          | 14 +++++++-------
 drivers/nvdimm/ramdax.c                         |  7 ++++---
 3 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e75b35d9a66b..d25265bb0095 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1704,7 +1704,9 @@ Kernel parameters
 			dax_hmem matches "extmem" devices by default, exposing
 			device_dax instances at PUD or PMD alignment (configurable
 			via daxctl, or left idle at boot with
-			dax_hmem.region_idle=1).
+			dax_hmem.region_idle=1). Regions can also be bound to the
+			ramdax driver via driver_override to expose libnvdimm
+			/dev/pmemX block devices for fsdax filesystems.
 			<align> defaults to and must be at least the sparsemem
 			section size (128 MiB on 4K/16K pages, 512 MiB on 64K
 			pages), and <size> must be a multiple of <align>.
diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 33d83623bfc0..2a094ed1dba0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -99,21 +99,21 @@ config OF_PMEM
 
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
-	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	depends on X86_PMEM_LEGACY || OF || EXTMEM || COMPILE_TEST
 	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
 
 	  Memory ranges that are manually specified by the
-	  'memmap=nn[KMG]!ss[KMG]' kernel command line or defined by dummy
-	  pmem-region device tree nodes would be managed by this driver as DIMM
-	  devices with support for dynamic layout of namespaces.
-	  The driver steals 128K in the end of the memmap range for the
+	  'memmap=nn[KMG]!ss[KMG]' or 'extmem=' kernel command line or defined
+	  by dummy pmem-region device tree nodes would be managed by this driver
+	  as DIMM devices with support for dynamic layout of namespaces.
+	  The driver steals 128K in the end of the range for the
 	  namespace management. This allows supporting up to 509 namespaces
 	  (see 'ndctl create-namespace --help').
-	  The driver should be force bound to e820_pmem or pmem-region platform
-	  devices using 'driver_override' device attribute.
+	  The driver should be force bound to e820_pmem, extmem, or pmem-region
+	  platform devices using 'driver_override' device attribute.
 
 	  Select N if unsure.
 
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index 4efffc3ee5a0..4fb90e8cc018 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -206,7 +206,8 @@ static int ramdax_probe(struct platform_device *pdev)
 	if (np) {
 		if (!of_match_node(ramdax_of_matches, np))
 			return -ENODEV;
-	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
+	} else if (strcmp(pdev->name, "extmem") != 0 &&
+		   strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
 	}
 
@@ -224,7 +225,7 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, nvdimm_bus);
 
-	if (np) {
+	if (np || strcmp(pdev->name, "extmem") == 0) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
 			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
 				continue;
@@ -253,6 +254,6 @@ static struct platform_driver ramdax_driver = {
 
 module_platform_driver(ramdax_driver);
 
-MODULE_DESCRIPTION("NVDIMM support for e820 type-12 memory and OF pmem-region");
+MODULE_DESCRIPTION("NVDIMM support for e820 type-12, OF pmem-region, and extmem");
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Microsoft Corporation");
