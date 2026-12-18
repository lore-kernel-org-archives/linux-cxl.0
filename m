Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613753;
	b=y9J0J4oGDpcuBKa3YrWT5xTAsFdoTGXbnmyiluGfvkKDNarUlt/tbq1SXp5RFSjDW0ti
	 0+o/XdLP/kUmO92kwdsajOFtf+4iPd5XSpYvU9njsJVwSPqIwit2p1oBhzp/Irz65qxiv
	 MbUzaOT/icHCgRCjkDxyU5nO3VScpAHYGjOfFleBOkForx/+EmVtJrbZfM7AWCLALMINt
	 giLfAgt6G0A2tfjqIZ+ExuJYT1VgywI3Ti8doGo310CAyLvpdxKQIxl3AEJVO3FC5o0F+
	 DrIKEbz148h1u4v1LunPQksJy7+VTFX4y2keH8wN7qxkuqIsHoFycQKGOscRB5BzaKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Content-Language:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=9GI7uWKkgBdRd3PDHoZTKC+3JFb2N8WWoXNSZuUowBU=;
	b=eXV+o5bE9FeCjkFSS/TuobyVVymy3O/rTIs0ppoYGWdc+joUt6vl4+k8+hfn9p2CKLHq
	 xpHeuS/nqo6EoqexcN7LQ8SgRInBvPh5k6ZAuOiMbFdeXescg/yBhWZMiDrElXHORF0Fi
	 k12lScITlBc1hxoLr0l2zKjkp+X+Mu95YNo3OEBlb5VH+gJ+eOcJovSHirr2w8GJwbadt
	 mAtC+9pXvb70h00Dy5/dltuulcm5hQVF3qpUepcdkNvnhzdtjD7vPb+81g8bmiQWvdptL
	 X974Ae0Z/PX70dmakHUGKTu2wYVOx8wc7C9R/eZIN0JF0jl4WAkzTE2+rQ4lpizne6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g74fl3qu;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80C7606A32D;
	Fri, 18 Dec 2026 17:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g74fl3qu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797613753; x=1829149753;
  h=message-id:date:mime-version:from:to:cc:subject:
   content-transfer-encoding;
  bh=9GI7uWKkgBdRd3PDHoZTKC+3JFb2N8WWoXNSZuUowBU=;
  b=g74fl3qum1hpgsqGTVIcmdD8yn5tdxhtBwkCJGxV4cAsYeoAFF4zc377
   wZEQE/ReQmRGUt3F2w99JV6EZPJYtIKp74m/l6reCTg5MIm4/IBQO8lIm
   PuLvVBQnNMEQmubdUG7xD+zcvmBKovU7M4E5ueAC+Xh6yDGoErmN8puho
   El7o/VGO1HEOyuxw6BGQAY+jt1pX8VSajWYfqEIPBhVle/skjNrpGLUAk
   ljVazP3BjcPiXKej/usR8mQh3fhMEagzFG8tWbeMz6nv/z3ja3UOZ62vG
   dxfhcf++IcfdJ9lfajGPIQazXCnRA4WTX0fN2H2TW5ej9QVpXTC9xmNPI
   g==;
X-CSE-ConnectionGUID: p6L1o9P5RLmi4t05UJ6KuQ==
X-CSE-MsgGUID: dMsBq5SQTXGX9BrXTmxh8g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6660035"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6660035"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 09:09:12 -0800
X-CSE-ConnectionGUID: uANCz7URTmqfTiqAMzTkEw==
X-CSE-MsgGUID: RUE1cwxMSpKJ37RL7FK1LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="19713594"
Received: from vverma7-desk1.amr.corp.intel.com (HELO [10.125.110.192]) ([10.125.110.192])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 09:09:11 -0800
Message-ID: <ce32ca12-e2da-40f8-96f0-ff863b7093e4@intel.com>
Date: Fri, 18 Dec 2026 10:09:10 -0700
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: alison.schofield@intel.com, dave@stgolabs.net, icheng@nvidia.com,
 iweiny@kernel.org, jic23@kernel.org, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org, ming.li@zohomail.com,
 vishal.l.verma@intel.com, Ben Cheatham <benjamin.cheatham@amd.com>
Subject: [GIT PULL] Compute Express Link (CXL) for 7.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

please pull from:

  git://git.kernel.org/pub/scm/linux/kernel/git/cxl/cxl.git tags/cxl-for-7.5

...to receive a series of changes for CXL. The main item is support for
Back-Invalidate (BI) and HDM-DB. It covers BI port and decoder setup,
HDM-DB region creation, auto-committed BI decoders, and a cxl_test mock
topology.

Regions can now use an interleave granularity finer than the root
decoder, for both user-created and auto regions. Region performance data
is now calculated once all targets are attached.

The region port target setup code is split into smaller helpers. New
KUnit tests cover the HDM decoder encoding helpers and
cxl_internal_send_cmd(). There is also a new testing doc page and
several cxl_test updates.

The rest of the pull is fixes. They cover the poison scan of unmapped
regions, EDAC event records and ECS thresholds, mailbox return codes,
locked decoder accounting, a region self-deadlock, and decoder mode
changes while DPA is allocated.

MAINTAINERS is also updated for the CXL, NVDIMM and DAX entries. Alistair
Popple has agreed to take over as the fsdax maintainer and Frank Li as the
async_tx reviewer. Ben Cheatham is added as a CXL reviewer.

These have all appeared in -next for 5 days or more with no reported
issues.

---

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/cxl/cxl.git tags/cxl-for-7.5

for you to fetch changes up to 6b178a07f250df126d1d2f156e6918d6bf166321:

  Merge branch 'for-7.5/cxl-fixes' into cxl-for-next (2026-12-13 09:58:22 -0700)

----------------------------------------------------------------
CXL for v7.5

CXL Back-Invalidate (BI) support:
cxl: Add BI register probing and port initialization
cxl/pci: Add BI topology enable/disable
cxl/hdm: Add BI coherency support for endpoint decoders
cxl: Add HDM-DB region creation
cxl/hdm: Rename decoder coherency flags
cxl/acpi: Drop the root decoder target_type assignment
cxl/pci: Split BI capability probe from setup
cxl: Handle auto-committed BI hdm decoders
cxl/region: Log the coherency model at region creation
cxl/test: Add mock BI topology support
cxl/doc: Update maturity map with BI support

CXL region granularity finer than the root:
Documentation/cxl: Describe region granularity finer than the root
cxl/region: Generalize endpoint position mapping
cxl/region: Support auto region granularity finer than the root
cxl/region: Support user region granularity finer than the root
cxl/test: Add a topology for region granularity finer than the root
cxl/region: Carry the effective interleave state through target setup
cxl/test: Add a 2-way 16K root decoder for passthrough testing
cxl/test: Program a don't-care granularity into the passthrough host bridge
cxl/Documentation: Describe clearing a region targetN position

CXL region performance data:
cxl/region: Calculate performance data once all targets are attached
cxl/region: Show access attributes once performance data is calculated
cxl/region: Consolidate region performance completion
cxl/test: Give each mock memdev its own performance data

CXL port and region setup refactoring:
cxl: Add interleave encoding validity helpers
cxl/region: Rename cxl_port_setup_targets() to cxl_switch_port_setup_targets()
cxl/region: Factor out cxl_port_peer_distance()
cxl/region: Calculate peer distance only for reused targets
cxl/region: Factor out cxl_port_parent_interleave()
cxl/region: Factor out cxl_port_calc_interleave()
cxl/region: Factor out cxl_port_setup_decoder()
cxl/region: Simplify switch port target setup control flow
cxl/region: Factor out cxl_switch_port_add_target()

CXL KUnit and cxl_test updates:
Documentation/driver-api/cxl: Add a testing page
cxl: Add KUnit tests for HDM decoder encoding helpers
cxl/mbox: Add KUnit tests for cxl_internal_send_cmd()
tools/testing/cxl: Preserve DPA skip across mock decoder reset
tools/testing/cxl: Skip the auto region when no volatile window is active
tools/testing/cxl: Add CFMWS windows for region selection tests

CXL mailbox fixes:
cxl/mbox: Treat unknown device return codes as errors
cxl/mbox: Return success for CXL_MBOX_CMD_RC_BACKGROUND
cxl/mbox: Use mapped errno to determine command status

CXL poison fixes:
cxl/region: Scan all partitions for unmapped poison
cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
cxl/region: Start unmapped poison scan at the committed decoder boundary
cxl/memdev: Don't overwrite the error from an earlier partition poison query

CXL EDAC fixes:
cxl/edac: Fail ECS threshold read for reserved encodings
cxl/edac: Read cached DRAM event records under the xarray lock
cxl/edac: Skip event records marked NOT_REPAIRABLE
cxl/edac: Mask DPA flags in the event record cache key

CXL region and decoder fixes:
cxl/hdm: Account for locked decoders regardless of commit state
cxl/region: Fix self-deadlock when cxl_memdev_attach_region() fails
cxl/region: Reject freeing the HPA of a region with attached targets
cxl/hdm: Reject decoder mode changes while DPA is allocated
cxl/region: Remove the AUTO_STAGED endpoint decoder state

CXL misc patches:
MAINTAINERS: Update CXL, NVDIMM, DAX, and others for djbw
MAINTAINERS: Add CXL reviewer Ben Cheatham

----------------------------------------------------------------
Alison Schofield (29):
      cxl: Add interleave encoding validity helpers
      cxl/region: Rename cxl_port_setup_targets() to cxl_switch_port_setup_targets()
      cxl/region: Factor out cxl_port_peer_distance()
      cxl/region: Factor out cxl_port_parent_interleave()
      cxl/region: Factor out cxl_port_calc_interleave()
      cxl/region: Factor out cxl_port_setup_decoder()
      cxl/region: Simplify switch port target setup control flow
      cxl/region: Factor out cxl_switch_port_add_target()
      Documentation/driver-api/cxl: Add a testing page
      cxl: Add KUnit tests for HDM decoder encoding helpers
      cxl/mbox: Add KUnit tests for cxl_internal_send_cmd()
      tools/testing/cxl: Preserve DPA skip across mock decoder reset
      tools/testing/cxl: Skip the auto region when no volatile window is active
      tools/testing/cxl: Add CFMWS windows for region selection tests
      cxl/region: Calculate performance data once all targets are attached
      cxl/region: Show access attributes once performance data is calculated
      cxl/region: Consolidate region performance completion
      cxl/test: Give each mock memdev its own performance data
      Documentation/cxl: Describe region granularity finer than the root
      cxl/region: Generalize endpoint position mapping
      cxl/region: Support auto region granularity finer than the root
      cxl/region: Support user region granularity finer than the root
      cxl/test: Add a topology for region granularity finer than the root
      cxl/Documentation: Describe clearing a region targetN position
      cxl/region: Carry the effective interleave state through target setup
      cxl/test: Add a 2-way 16K root decoder for passthrough testing
      cxl/test: Program a don't-care granularity into the passthrough host bridge
      cxl/hdm: Reject decoder mode changes while DPA is allocated
      cxl/region: Remove the AUTO_STAGED endpoint decoder state

Dave Jiang (13):
      MAINTAINERS: Update CXL, NVDIMM, DAX, and others for djbw
      MAINTAINERS: Add CXL reviewer Ben Cheatham
      Merge branch 'for-7.5/cxl-port-refactor' into cxl-for-next
      Merge branch 'for-7.5/cxl-kunit' into cxl-for-next
      Merge branch 'for-7.5/cxl-mock-update' into cxl-for-next
      Merge branch 'for-7.5/cxl-back-invalidate' into cxl-for-next
      Merge branch 'for-7.5/cxl-misc' into cxl-for-next
      Merge branch 'for-7.5/cxl-coord-update' into cxl-for-next
      Merge branch 'for-7.5/cxl-finer-gran' into cxl-for-next
      Merge branch 'for-7.5/cxl-carry-interleave' into cxl-for-next
      Merge branch 'for-7.5/cxl-fixes' into cxl-for-next
      Merge branch 'for-7.5/cxl-poison-regression' into cxl-for-next
      Merge branch 'for-7.5/cxl-fixes' into cxl-for-next

Davidlohr Bueso (12):
      cxl: Add BI register probing and port initialization
      cxl/pci: Add BI topology enable/disable
      cxl/hdm: Add BI coherency support for endpoint decoders
      cxl: Add HDM-DB region creation
      cxl/hdm: Rename decoder coherency flags
      cxl/acpi: Drop the root decoder target_type assignment
      cxl/region: Log the coherency model at region creation
      cxl/pci: Split BI capability probe from setup
      cxl: Handle auto-committed BI hdm decoders
      cxl/test: Add mock BI topology support
      cxl/doc: Update maturity map with BI support
      cxl/hdm: Account for locked decoders regardless of commit state

Gaobin Huang (1):
      cxl/mbox: Treat unknown device return codes as errors

Jongwon Lee (3):
      cxl/edac: Read cached DRAM event records under the xarray lock
      cxl/edac: Skip event records marked NOT_REPAIRABLE
      cxl/edac: Mask DPA flags in the event record cache key

Junho Cha (2):
      cxl/region: Fix self-deadlock when cxl_memdev_attach_region() fails
      cxl/region: Reject freeing the HPA of a region with attached targets

Li Ming (2):
      cxl/mbox: Return success for CXL_MBOX_CMD_RC_BACKGROUND
      cxl/mbox: Use mapped errno to determine command status

Richard Cheng (5):
      cxl/region: Calculate peer distance only for reused targets
      cxl/region: Scan all partitions for unmapped poison
      cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
      cxl/region: Start unmapped poison scan at the committed decoder boundary
      cxl/memdev: Don't overwrite the error from an earlier partition poison query

Yili Zhang (1):
      cxl/edac: Fail ECS threshold read for reserved encodings

 Documentation/ABI/testing/sysfs-bus-cxl           |  34 +-
 Documentation/driver-api/cxl/index.rst            |   1 +
 Documentation/driver-api/cxl/linux/cxl-driver.rst | 119 ++++
 Documentation/driver-api/cxl/maturity-map.rst     |  16 +-
 Documentation/driver-api/cxl/testing.rst          | 139 ++++
 MAINTAINERS                                       |  13 +-
 drivers/cxl/.kunitconfig                          |   4 +
 drivers/cxl/Kconfig                               |  16 +
 drivers/cxl/Makefile                              |   1 +
 drivers/cxl/acpi.c                                |  19 +-
 drivers/cxl/core/Makefile                         |   1 +
 drivers/cxl/core/cdat.c                           |  19 +-
 drivers/cxl/core/core.h                           |  19 +
 drivers/cxl/core/edac.c                           | 142 ++--
 drivers/cxl/core/hdm.c                            | 130 +++-
 drivers/cxl/core/mbox.c                           |   6 +-
 drivers/cxl/core/memdev.c                         |   8 +-
 drivers/cxl/core/pci.c                            | 583 ++++++++++++++++
 drivers/cxl/core/port.c                           |  48 +-
 drivers/cxl/core/region.c                         | 765 ++++++++++++++-------
 drivers/cxl/core/regs.c                           |  14 +
 drivers/cxl/core/tests/Makefile                   |   5 +
 drivers/cxl/core/tests/mbox_kunit.c               | 250 +++++++
 drivers/cxl/cxl.h                                 | 101 ++-
 drivers/cxl/cxlmem.h                              |  10 +-
 drivers/cxl/pci.c                                 |   8 +-
 drivers/cxl/port.c                                |  46 ++
 drivers/cxl/tests/Makefile                        |   5 +
 drivers/cxl/tests/hdm_encoding_kunit.c            | 159 +++++
 include/cxl/cxl.h                                 |  13 +-
 tools/testing/cxl/Kbuild                          |   1 +
 tools/testing/cxl/test/accel.c                    |   2 +-
 tools/testing/cxl/test/cxl.c                      | 769 ++++++++++++++++++++--
 tools/testing/cxl/test/mock.c                     |  13 +
 tools/testing/cxl/test/mock.h                     |   1 +
 35 files changed, 3082 insertions(+), 398 deletions(-)
 create mode 100644 Documentation/driver-api/cxl/testing.rst
 create mode 100644 drivers/cxl/.kunitconfig
 create mode 100644 drivers/cxl/core/tests/Makefile
 create mode 100644 drivers/cxl/core/tests/mbox_kunit.c
 create mode 100644 drivers/cxl/tests/Makefile
 create mode 100644 drivers/cxl/tests/hdm_encoding_kunit.c
