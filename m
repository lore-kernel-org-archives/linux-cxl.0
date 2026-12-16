Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385410;
	b=3CazTlGCw3xC++EKKyV+pwnvpTj/lAMNhecUNbvwDqzwEn5OwKE3MmUQfkYawatouQLC
	 aCpTk2E2h4uDFgkXimeQciGydTED0KemxvRJXyc9FIJGVmDtbe4TY/nSr4Xf9OoK3GEu3
	 sAQsxHYyDiwSC885zFXAIcE3ntf60nkTDj7b6Ng+q4URDngqEmfQS91yhJ4s0sWJ2VbQ6
	 gqRtYB28E0FEBTlPNgVxAouznvigz58vmjxWu4wVW/4WJAC/0upNjXIaGNWJ/av/w312K
	 UnZ66veOVIk8HYDYL1LlVbIsQIaRG2vbWds6LRb+8R/i5+fKPLDXk/3BvI+OBoJ+Fjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNiYeC9O5m9dSOQx8ej/H4mh8joQfS6ASeQrbz8QZbk=;
	b=gp4u0YnzMiqAxl5QSDUA1nuOlshED50x6dUI4hLYClXji4uk4cJ68OrdjJIOJKhzDA5F
	 DAvOiY+dM3QdFfY5jJ3O9c+kFk3YuZ0LwoR09eYBuuDk0f+TdO74zqGaH/zhXrIvwNJ+U
	 P1jcieB2/4jKif3lbnPuZ2OqRGoQ3mtJcnqoeBGx4bjJ9VdJxj1mhNjxTsReb3kzP8fLk
	 ImG6dgJNMAQxpqiUNwoXXII+6MKO/ykjeiFgugdBcwChJoLwv3/30dByf+p2tis571Esa
	 soIw8+jx01tIrbdhedb7d1ROP+xnZLmtF0b+//+dHYS/pgiWT/10IEyNZEm6Az6mEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywlATHix;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF58606A685
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF58606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywlATHix
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2193460eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385409; x=1797990209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNiYeC9O5m9dSOQx8ej/H4mh8joQfS6ASeQrbz8QZbk=;
        b=ywlATHixon7Huwl4IMK5RbPTFIl2Y5H2rOLRZRphk2j3BRJjFdlgNZbMYfaHO9lRrb
         pSMWYR911SsWMRduGvw0aNW95tSxfYoYjduhhDP4FfHodXA4iw1+Qa8NyFS/ZZ3tbzjB
         WxNQfgCUs9CUpPHVubwalhT2JUQsiSa1rq6b3hHW2N0Nt7ehOXDLgd1tPYyrnWHqf8Vl
         e5VaX6wtQwo0N9mRh2qIwS1RwUNAjU4olYSdprc8oPf2uYBWLoDFkwK2hVj4qyVXfcot
         Ki3fbWMIS8etN8L/EybwVSAqzISF8cec7qW13X3ltQMVEvoJ8VR9H6sA8p0/t40LfQyg
         qb0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385409; x=1797990209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNiYeC9O5m9dSOQx8ej/H4mh8joQfS6ASeQrbz8QZbk=;
        b=JgeR1JbXiEp08EHMcwO/nxqR35wkShyXAtExbKsdKBz6m9lr1ZbbdS56lKDZj+jaN4
         60n8l379zhgA/wB2XO6ibK0YaDbzPJemCe4jgUz2yiUM9sFvXMgQNz9UaXaTAISzrZbd
         MBZXvAWJFgzLFoi5v+SFvC//TqnZJUM2YrSSn4HMfqa7hcslO9wJzn3sDfUD3JyDAC8p
         pE7F/oTpt1i4VGYfJ2wRWfQztH6TrAHlgNN6GR6At5q4/I78kdkOzLwl/vyP2fCXu/h1
         7Lrr6xKD6y8isa2rlAWpvpu9qqng/lMgLnMFEfd1kV4vAK2AdHMRjlXY8NXjRvSk0rrW
         rd0A==
X-Gm-Message-State: AB4q+uGFRzehRAVHlFqWSnaefULbU7WhpPyxa0Az0ihpLnEq5F4U+5Hj
	Qk+1y/4nvWMXrLJHzghheakv9Fu6sAjDxzVu+zC9RDez6npYGpl2+LFi
X-Gm-Gg: AZFdTZeWsen8AYzAknLynF5TehPWmj5spcAEbMJrpPF+c9wbIZtOX8ZkhkN5cjOMRsr
	68X/YObMToaXbsmnV4gphA/7bZaErYO4WNUWwSLxsaPmUQkT4Ysear4I4Q/8kuo93vVtAWHaVvb
	IpI9b7IzMO4vYtxhRGDmJIgETWTJ8tkWUtHnpRQb3uzTtNTd3S4bhcm7QeQmGi0L/oolx8W7kJT
	r/UL8btSTDuK2vtkiNKhG5iayU6kGNY1qMTSxVDRxwvIzLS3IjgfFxib1rx9UNvrDsn8J8ih8j1
	iyu6HRMazlM8MySchM+PnAJyFueqfCR82dXwPhpdZSu19Gza1Zz+ck0Vk4/YwSzIukhrhyYETbb
	aoPol3S3efETe202xvhjqzAj8e55+zFDz5/lB7Py1SV17IlPfE2DuiLnOh1WwpMMPsHhW8DCZ/Z
	petCrVdWkjVQIZC+Z3FRi5gwqL9kYUVILFLVKGI4XJ6Gouh2Dg9zZdLfSSibOEaxhO0HIjbMVuR
	j7sP73IoWQCSsubr9LqFTbCjuM0/Vo666MkUuxyfYHyPw73N1BNukoE6gYnrPv1r8LhpqAf4gj8
	eBKEPc9Kk0XXGUFgA8iXvvMn+JuA3ps78uFJ49OltqFy7EQ+eZGN+JRbIRE6hFjGQqIuP8sbN8I
	FG5OdBXYtMGM3Wqzl934u/dOEBJn2hA==
X-Received: by 2002:a05:7300:72cd:b0:389:ebb6:7d48 with SMTP id 5a478bee46e88-38a542fc9b3mr1910137eec.22.1797385408777;
        Tue, 15 Dec 2026 17:43:28 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:28 -0800 (PST)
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
	Anisa Su <anisa.su@samsung.com>
Subject: [ndctl PATCH 0/4] cxl: Dynamic Capacity partition, region and extent support and tests
Date: Wed, 16 Dec 2026 10:46:04 +0900
Message-ID: <20261216014633.18364-1-anisa.su@samsung.com>
X-Mailer: git-send-email 2.43.0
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

Dynamic Capacity (DCD, CXL r4.0 Section 9.13.3) lets a fabric manager
add and remove memory capacity on a CXL memory device at run time, as
extents of a dynamic capacity partition, without reprogramming the
device's decoders.  The kernel series "DCD CXL Series: Dynamic
Capacity extent handling" [1] is the CXL side of that support: it lets
a decoder and a region claim a DC partition, accepts the extents a
device offers, groups them by tag, and exposes the partition, the tag
groups and the extents in sysfs.

This series is the ndctl side of that kernel series: the libcxl and
cxl-cli support to read the partition, create a region on it and list
its extents, and the cxl_test suite that exercises the kernel's extent
handling.  It depends on the kernel series and on the cxl_test mock it
carries, which enables DCD for its own memdevs; a real device keeps
DCD off until the DAX half of the kernel work lands.  The DAX devices
built over the extents, and their daxctl support and tests, come with
that half as a second ndctl series that builds on this one.

What the series adds
====================

Partition (patch 1).  The kernel exposes a device's DC partition as
memX/dynamic_ram_1 with size, qos_class, shareable and read_only
attributes.  libcxl reads them and cxl list -M reports them as
dynamic_ram_1_size, dynamic_ram_1_qos_class, dynamic_ram_1_shareable
and dynamic_ram_1_read_only.  The partition's kind is one selector,
dynamic_ram with _shareable and/or _ro appended, and the kernel uses
it both for an endpoint decoder's mode and for the root decoder's
create_dynamic_ram*_region files.  cxl create-region -t dynamic_ram
composes the selector from the targets' partition properties, which
must all agree, writes it to the endpoint decoders and creates the
region through the matching file.  A root decoder is reported as
dynamic_ram_capable when it is volatile-capable and the kernel offers
the create_dynamic_ram_region file.

Extents (patches 2-3).  A DC region's accepted capacity sits under
its dax_region as tag_groupX.Y directories, one per tagged
allocation, each holding its extentX.Y members, with untagged extents
as extentX.Y children of the dax_region itself.  libcxl walks them and
cxl list -r <region> -N appends an "extents" array to the region
listing with each extent's offset, length, uuid and, on a shareable
partition, shared_extent_seq.

Tests (patch 4).  test/cxl-dcd.sh runs against the cxl_test mock and
drives the kernel's add and release paths through the mock's inject,
delete, force-delete and lose knobs.  Its 18 tests cover: the extents
the mock already holds being read when the region's dax driver binds;
untagged extents in one chain staying independent allocations; a
shared extent injected on the shareable partition; a shareable group
with a sequence gap refused; a tag reused across two Adds refused; a
misaligned extent dropping its group; a region destroyed with extents
still in it; an overlapping or re-offered extent, and a duplicate
inside one chain, dropping their group; a zero-length Release record
refused; a group accepted or refused whole, for plain and shareable
groups; two regions on one partition; a group spanning two regions
refused; a More-chained Add; the extents returned when the dax driver
unbinds and refused until it binds again; and the trace event.  The
test skips (exit 77) on a kernel whose cxl_test has no DCD support.

Library ABI
===========

Twelve symbols in a new LIBCXL_14 section:

  cxl_memdev_get_dynamic_ram_1_size
  cxl_memdev_get_dynamic_ram_1_qos_class
  cxl_memdev_is_dynamic_ram_1_shareable
  cxl_memdev_is_dynamic_ram_1_read_only
  cxl_decoder_is_dynamic_ram_capable
  cxl_decoder_create_dynamic_ram_region
  cxl_extent_get_first
  cxl_extent_get_next
  cxl_extent_get_offset
  cxl_extent_get_length
  cxl_extent_get_uuid
  cxl_extent_get_shared_extent_seq

Testing
=======

Each patch builds on its own on top of pending (v86)
test/cxl-dcd.sh passes against the kernel series
[1] applied on v7.4-rc7, with its cxl_test mock: 18 tests, exit 0.
The suite logs five expected refusals from the kernel (a re-offered
extent dropped, a release that names no owned extent held for retry,
an extent not in the accepted state) and nothing else.

Based on pmem/ndctl pending (v86).

GitHub branches:
  this series:
    https://github.com/anisa-su993/anisa-ndctl/tree/ndctl-part-1
  corresponding kernel series:
    https://github.com/anisa-su993/anisa-linux-kernel/tree/dcd-cxl-v2

[1] https://lore.kernel.org/linux-cxl/20261216014157.17959-1-anisa.su887@gmail.com/T/#t


Ira Weiny (4):
  libcxl, cxl/region: Add dynamic_ram partition mode support
  libcxl: Add extent functionality to DC regions
  cxl/region: Add extent output to region query
  cxl/test: Add Dynamic Capacity extent tests

 Documentation/cxl/cxl-create-region.txt |   6 +-
 Documentation/cxl/cxl-list.txt          |  29 +
 Documentation/cxl/lib/libcxl.txt        |  38 +-
 cxl/filter.h                            |   3 +
 cxl/json.c                              |  89 +++
 cxl/json.h                              |   3 +
 cxl/lib/libcxl.c                        | 321 +++++++-
 cxl/lib/libcxl.sym                      |  16 +
 cxl/lib/private.h                       |  16 +
 cxl/libcxl.h                            |  27 +-
 cxl/list.c                              |   3 +
 cxl/memdev.c                            |   4 +-
 cxl/region.c                            |  52 +-
 test/cxl-dcd.sh                         | 944 ++++++++++++++++++++++++
 test/meson.build                        |   2 +
 util/json.h                             |   1 +
 16 files changed, 1543 insertions(+), 11 deletions(-)
 create mode 100755 test/cxl-dcd.sh


base-commit: 1a23dd595ab1398b227b9fa359a51a6a8f927984
-- 
2.43.0

