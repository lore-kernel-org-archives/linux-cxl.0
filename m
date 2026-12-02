Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170811;
	b=0cmaK8txtlCxaz+m3RaED8cc9WpkXqm2QgEAcZer1m5xyIOz3B7oS2SpI9X7z8D4h9x1
	 u5UCUxnaoMscUYDULOUxGoQyfO3fkZcGZIvZdxcwH/oCDuBIEP8FpAzRnpbvuz6dC9XZb
	 80zQuVyrD+CMOOYGS/bJz2eCkEssjeLpCZwlEhA0zXRMch0kk7SOKQeD30saWdqhEWnZy
	 aECI3KR3ELQ8EEIcox4rBxBwE6CNnzogRkitow5yAUeWXMVgFYWvap3VSZLpGKYtLgHhW
	 YIsPh8XNStTm1xUZuxIlLHOamZm7eLfV796+ZHDS2Np0ry7TX1Yj98OK5G7Dxyc/O0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
	b=BS+ly4bSHVOCucN0Y4MpN0+DNgiobDHUrJrzE3EhOrhTTyLqNL4UgeZ4512keXUTHmbb
	 BGZPXbJCPPgiwVsMmrIglsgwjDxlRdrztD9+I+teWgPNin6yD4Pdm3GfAk8oMWaYQufn9
	 GEIbxeqAbIN4sq2bHeDhT+HcqKG4vwEW0JeSCmAs1OfA/YuHBm4K70CwEFftNT+2Tzmd+
	 fo1nhZUnIOg4QPvUNywlX8nMTXL1/4/PVkkTrbmK+mbB2sHJEaAwiTUb0GbP6WdXhbHtF
	 ISvnCyTDRDmMKb8xicXolJiHRP631MYgbr3wzgkxyrX54RY1h0H4VRqO0qpGkKBJtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gvz8RTh3;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FC2606A698
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 00:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FC2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gvz8RTh3
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so17643864c88.0
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 16:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170810; x=1796775610; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=Gvz8RTh3erDhzuALi9xF5sHQWaOEMfbLGg0lxxndMQIUizN1NMIY7M/hE3FFTod6Sv
         cUeBeZtfOtZLV5MA4c559rJ4tr7z0KrWWiG+hqBoAqAZINCTiDxBfv0HKrrMlm2kMROY
         tnxzcFjIxa9fuEGwpcHQ1IsOWqqSWGpsudyuapet98Ivrr5CIeWiZTgBE3mpLqWbQ32J
         o6+TMB+Muxw0irvBbLwDlExqjRjTMG/+HWrgyn0ii7kY5Vg2ssYJYm3tEFYAk510AfRm
         Av0aR0+ct0Auef3wNlFXsgmnNFUUAJzl5OvRZB9q1b+P8GRK9Hz7NIFqaH6HcU6dLQbn
         EAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170810; x=1796775610;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=VaPRRf3cGkPhfwgdKzRS2RKfT44FAxekPIBmkc4jno44qDXiAm2zz2F7TiVcsaDtuN
         hceHuXDXyEyED7fkFGryqTNCZO4Oi8P5XiKcKTDLdYFt4IN+z1VcyqXMr6yMV8Hiz9N7
         v28uSf1ixpMdcI099JuVzBLfNdso0AjjJSql/0w5EiVtAiuVWBrXg0Pn2bG/jVst4ieW
         WSH1TJiGIm2sK6oks+ZSSV+MulIL582M1Tb8UHkNfpeLq0EIP6Uz8hqY6A6y5ncixicF
         F28chsyuHAg5P7XzXYmmKvLifBFL+l3HrWXrSgF/T7jw3rUtU6mmgjiKzIlha1cGEAt1
         P3Ag==
X-Forwarded-Encrypted: i=1; AL+hErGFkAXInN0cxIW17qVorN6BGPrgehrguC9nCy6jBXthK0rpMvrrGA4mmlE0vGFHV9ztdgtPZVuu4m4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d7Ve3lBwEHRO2+pWBCSROizFYyst1NBU1/GUUsNbbIiPqt1J+
	bMD4j2jAa13th5eziKHOolvWMKqEpWfMaAYSbQJWAyBdaDs0b0/vFkzv5sYYCgmPW99Cl1sputc
	N3ovLmOyd4utO2TtKOkH2Uj5lAQ==
X-Received: from dlbtu5.prod.google.com ([2002:a05:7022:3c05:b0:1a7:44f:3bc7])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr36130179c88.39.1796170809975;
 Tue, 01 Dec 2026 16:20:09 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:38 +0000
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
Message-ID: <20261202001946.1226273-4-suseendranb@google.com>
Subject: [RFC PATCH 03/11] x86/mm: add early direct-map unmap helpers for boot carveouts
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

init_mem_mapping() maps all memblock.memory ranges (populated from
E820_TYPE_RAM) into the direct map and records them in pfn_mapped[]
before NUMA discovery. Leaving memory carved out after SRAT setup in
pfn_mapped[] and the direct map causes three problems:

 - With CONFIG_KASAN=y, kasan_init() allocates writable shadow RAM (1/8
   of the carved size) from remaining System RAM and conflicts with
   kasan_add_zero_shadow() on ZONE_DEVICE or memmap_on_memory hotplug.
 - arch_add_memory() ignores non-PAGE_KERNEL attributes (such as
   pgprot_decrypted() or pgprot_noncached()) when direct-map entries are
   already present.
 - Unbound ranges stay mapped in the host direct map until a driver binds
   them.

Add arch_boot_carveout_early() to trim carved PFNs from pfn_mapped[]
before kasan_init(), arch_boot_carveout_unmap() to split straddling
1 GiB PUD leaves and unmap PMD-aligned carveouts before SMP bringup, and
an empty arch_boot_carveout_enable() stub for architecture parity.
Runtime arch_add_memory() and arch_remove_memory() remain unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/mm/init_64.c          | 85 ++++++++++++++++++++++++++++++++++
 include/linux/memory_hotplug.h |  4 ++
 2 files changed, 89 insertions(+)

diff --git a/arch/x86/mm/init_64.c b/arch/x86/mm/init_64.c
index 2a635b7f78ea..d027438c6bc8 100644
--- a/arch/x86/mm/init_64.c
+++ b/arch/x86/mm/init_64.c
@@ -31,6 +31,8 @@
 #include <linux/memory_hotplug.h>
 #include <linux/memremap.h>
 #include <linux/nmi.h>
+#include <linux/overflow.h>
+#include <linux/range.h>
 #include <linux/gfp.h>
 #include <linux/kcore.h>
 
@@ -1281,6 +1283,89 @@ void __ref arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap)
 	__remove_pages(start_pfn, nr_pages, altmap);
 	kernel_physical_mapping_remove(start, start + size);
 }
+
+static int __init split_direct_map_pud_boundary(unsigned long vaddr)
+{
+	unsigned long base_pfn;
+	unsigned int i, level;
+	pmd_t *pmd_table;
+	pgprot_t prot;
+	pud_t *pud;
+
+	if (IS_ALIGNED(vaddr, PUD_SIZE))
+		return 0;
+
+	pud = (pud_t *)lookup_address(vaddr, &level);
+	if (!pud || level != PG_LEVEL_1G || !pud_present(*pud))
+		return 0;
+
+	base_pfn = pud_pfn(*pud);
+	prot = pud_pgprot(*pud);
+	pmd_table = pmd_alloc_one(&init_mm, vaddr & PUD_MASK);
+	if (!pmd_table)
+		return -ENOMEM;
+
+	for (i = 0; i < PTRS_PER_PMD; i++)
+		set_pmd(&pmd_table[i],
+			pfn_pmd(base_pfn + i * PTRS_PER_PTE, prot));
+
+	spin_lock(&init_mm.page_table_lock);
+	paravirt_alloc_pmd(&init_mm, __pa(pmd_table) >> PAGE_SHIFT);
+	set_pud(pud, __pud(__pa(pmd_table) | _KERNPG_TABLE));
+	spin_unlock(&init_mm.page_table_lock);
+
+	update_page_count(PG_LEVEL_1G, -1);
+	update_page_count(PG_LEVEL_2M, PTRS_PER_PMD);
+	flush_tlb_all();
+
+	return 0;
+}
+
+void __init arch_boot_carveout_enable(void)
+{
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long start_pfn = PFN_DOWN(start);
+	unsigned long end_pfn = PFN_UP(start + size);
+	unsigned long low = 1UL << (32 - PAGE_SHIFT);
+	int i;
+
+	if (start_pfn >= end_pfn)
+		return;
+
+	subtract_range(pfn_mapped, E820_MAX_ENTRIES, start_pfn, end_pfn);
+	nr_pfn_mapped = clean_sort_range(pfn_mapped, E820_MAX_ENTRIES);
+	max_pfn_mapped = nr_pfn_mapped ? pfn_mapped[nr_pfn_mapped - 1].end : 0;
+
+	if (start_pfn < low) {
+		max_low_pfn_mapped = 0;
+		for (i = 0; i < nr_pfn_mapped && pfn_mapped[i].start < low; i++)
+			max_low_pfn_mapped = min_t(u64, pfn_mapped[i].end, low);
+	}
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	phys_addr_t end;
+	int err;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !IS_ALIGNED(start | size, PMD_SIZE))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!after_bootmem || num_online_cpus() > 1))
+		return -EBUSY;
+
+	err = split_direct_map_pud_boundary((unsigned long)__va(start));
+	if (!err)
+		err = split_direct_map_pud_boundary((unsigned long)__va(end));
+	if (err)
+		return err;
+
+	kernel_physical_mapping_remove(start, end);
+	return 0;
+}
 #endif /* CONFIG_MEMORY_HOTPLUG */
 
 static struct kcore_list kcore_vsyscall;
diff --git a/include/linux/memory_hotplug.h b/include/linux/memory_hotplug.h
index ec71debc0673..10527722057a 100644
--- a/include/linux/memory_hotplug.h
+++ b/include/linux/memory_hotplug.h
@@ -140,6 +140,10 @@ extern void arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap);
 extern void __remove_pages(unsigned long start_pfn, unsigned long nr_pages,
 			   struct vmem_altmap *altmap);
 
+void arch_boot_carveout_enable(void);
+void arch_boot_carveout_early(phys_addr_t start, phys_addr_t size);
+int arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size);
+
 /* reasonably generic interface to expand the physical pages */
 extern int __add_pages(int nid, unsigned long start_pfn, unsigned long nr_pages,
 		       struct mhp_params *params);
