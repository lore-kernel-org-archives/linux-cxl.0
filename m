Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385174;
	b=yQ6QpCPOqNUSCqj7OZh0J0LuPxNMyOCtI09k5+csdPVCL+7u3zDwB7OyVXBc4b5J9HI6
	 xEaVMlWQsze7lxhDxe82YXtyL/YrzBrtKM0+jk+j4eKxnc2tdf7e/C2Y2U+//drTI0coQ
	 gRI2QzJzeuU/pLQo0N+oMcKETI6OJWlAfoGx/EbkJ2A8pAr4RpM9BuBhC0nXa5M4nEmSj
	 uiY9ApgtUt+/t4IoLgR8cuE/BaVTElSPsEaC7KYbgCGd6PLFcSqA01raVM/3Tzw/3jA0y
	 3JtRqXPHD9F5brRAwjZKWj3QConTCOdDVyCTJuomwyF7jqIghnu5TsqGAooQCckNvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Z6Gd9l2hWmTOU8MXb/MXpcY+AM9aR0bnDGtNQn0w70=;
	b=svT55XUd144IXFc0QQXyhG2zjEDT908SC1gfHKg9lCuzWS7tHHlQ3365Uqfz1VzKtTHf
	 p3UafZ7wV8loMadM3Qc9gfdr48l4kudRzknlkssaBLCwrgU2fjIQeSfbLVtH3lPVs71u3
	 BB3Cqp1WZKmgN++pVywVHha7NoJnkyZmLQXqeS0pJ9mDCIRgO7BaSl+C3NtBdtmaUZ4QG
	 ZzFu9fMM6xfqlp7oABrXtP/s65n4ZQi7VPpSJ8mrUq+cspnpWtjkpVDfAdRLbw7BOALkw
	 Qhf3MfGwiTHXKC3XTC8ugBdWRUlX3gyo0308T0Sdx2Kv9LyVqNhW22l5rrvN4atENFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKkahjq6;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2383606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2383606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKkahjq6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so3660842eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385173; x=1797989973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Z6Gd9l2hWmTOU8MXb/MXpcY+AM9aR0bnDGtNQn0w70=;
        b=XKkahjq6FufMQORROrjTwJRIycaE+GI/XO4qBTl7NXNtZyOYtK4HBWbBEUir/6dHxL
         wJL3OV1tv5kN7v06oOkiru+rWLnhw3mVk9l/treK0ZW9Aj/iItRVTs6blEWI/eUk3F8W
         TosRpgsZALwa8Onffrhqg2f6HqAz4whhJnzMKN4n5QjRO72UuZVzC5N4WUWHbgEm4ct0
         Ndm3LReQhFrblWj6JNzkjDTdo12px2GTnTmDmDG1xjySTK1Bcb6OZvFxj9pis9wCnxpj
         8dx5GmLp9/5uEfU99TNkP96EqdawXy/BGvVaMsWM9g5jasXN9h5c+vKmyOe1+Vh6TPz/
         5BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385173; x=1797989973;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Z6Gd9l2hWmTOU8MXb/MXpcY+AM9aR0bnDGtNQn0w70=;
        b=M9iGOg/BGbrH9WDdYmG6rmky9oAAX1D94SD+McP4fU6k2Jv9hn5Du4ZFMWhmSD6zUj
         dav6RxdyJ3kphFHbu3m2g6c72bifrNUleFpm1lAfhgMJEXkNdEcIvMij599XHjYyNsVa
         +CzIJm3gUl2LSWrCeh+h9sSa9xtcodd15DLtwNdPAv/v6zXMA1WfRqTL0VeA540XDux4
         3C2kABoFBkWr2Iff8qqHiC7mSoaYM5nqtDAW/bBuJJiTkTYxAtPFWkqa2ox9oe3BburS
         n2f+Lsgehdi6x3o4SG2vb8g4bewNH70pBhV4GmqgPgF7bH2aisbCq7iI0Hs1eh41GtfX
         AfcQ==
X-Gm-Message-State: AB4q+uHwP1sei8Hw9xKWAGutgM7ZGTF2q/rZJUrvLNrPqNN2W/qE0qz8
	PtdndriL5fdz5slzFxD40UMoW2exUWD/TVSuuglFRyiZ6aKfRKgGfptb14RJHe10
X-Gm-Gg: AZFdTZeY9NeXGRSDsyjuPKIuJ1CA7ePL8WyPOybQGcCn9bhWZIEsCxPDMH0cIhhHH4d
	0NkhDlD5bQYvOEgmw47QtF6nnSgIy/SauJe1zFLyr8uWcTT1z7RmdsLAA0YYjIQyQCriKGoa/YB
	bWDKJA79YHUIjY72HMuQT6HpBAK8BUKUW+or9XOlJ7qMHMBEUvaCD/HTM9G/wDPcS7gsm+gYA9u
	7+/P5LB9rfpWIEqkhINs53awriFBwwhxistZ+CAOWKzukyU0aW2nMEnyOlSDM1oBaMnEgydwIT5
	lh297jG0YEQMvyagLTzuMMVh8+WPFo8sFTkyuwNW8wQPLqfKUpxw2AdUKARFJ6Spp2rIoL4py4O
	PHJ38cIhxaorEuNIF9Xer0k8Ucifj8Dhsnu6T7fD3x2ijFQfa6lDXgDQMaCs1Wbwx7y8y/4EV1U
	5+z5MCLk7DnD/jnpF8U7ZG7swEjtt1fWJtE+NNgEXll6MgrsOxhF+EePddPwRmjez/C0tBiSM75
	EvjSS6tj4BshCMyHuDe76G3rgju+DfNohK6NFT2rKFGB4mR05v8+CDc4XEGIpPu+gN9aayYxGpU
	pJkEfkjB+SrdnRqoC723nQR4SD3GzkQawgJ5J75zcCfcOR67EMlAI8aLAZfjOM2BuRAUmbfuYn9
	CcmXcG+lAFENGbqB4JCJE7y/jWIBXqg==
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr1720685eec.14.1797385172135;
        Tue, 15 Dec 2026 17:39:32 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.39.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:39:31 -0800 (PST)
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
	Anisa Su <anisa.su@samsung.com>
Subject: [PATCH v2 00/20] DCD CXL Series: Dynamic Capacity extent handling
Date: Wed, 16 Dec 2026 10:36:18 +0900
Message-ID: <20261216014157.17959-1-anisa.su887@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Anisa Su <anisa.su@samsung.com>

Contents
========
- Background
- Series Split
- Sysfs Interface
- Patch organization
- Changes since v1
    - Forced Capacity Release and the DC event log
    - Series layout
    - Event chain handling (patch 04)
    - Add Capacity (patch 05)
    - Extent validation and tag groups (patches 06-09)
    - Release Capacity (patch 10)
    - Existing extents and dax driver readiness (patch 11)
    - Regions and decoders (patches 02-03)
    - Sysfs (patches 15-18)
    - Trace event (patch 12)
    - cxl_test mock (patches 19-20)
    - Documentation (patch 14)
    - Not changed in v2, still open
- Testing
    - Build and checkpatch
    - cxl_test and the ndctl extent suite
    - HW Testing
- Git info

Background
===========
A Dynamic Capacity Device (DCD) (CXL 4.0 Section 9.13.3) is a CXL memory
device that allows memory capacity within a region to change
dynamically without the need for resetting the device, reconfiguring
HDM decoders, or reconfiguring software DAX regions.

One of the biggest use cases for Dynamic Capacity is to allow hosts to
share memory dynamically within a data center without increasing the
per-host attached memory.

The general flow for the addition or removal of memory is to have an
orchestrator coordinate the use of the memory.  Generally there are 5
actors in such a system, the Orchestrator, Fabric Manager, the Logical
device, the Host Kernel, and a Host User.

Typical work flows are shown below.

Orchestrator      FM         Device       Host Kernel    Host User

    |             |           |            |              |
    |-------------- Create region ----------------------->|
    |             |           |            |              |
    |             |           |            |<-- Create ---| (skip for
    |             |           |            |    Region    |  FW-programmed
    |             |           |            |              |  regions)
    |<------------- Signal done --------------------------|
    |             |           |            |              |
    |-- Add ----->|-- Add --->|--- Add --->|              |
    |  Capacity   |  Extent   |   Extent   |              |
    |             |           |            |              |
    |             |<- Accept -|<- Accept  -|              |
    |             |   Extent  |   Extent   |              |
    |             |           |            |<- Create ----|
    |             |           |            |   DAX dev    |-- Use memory
    |             |           |            |              |   |
    |             |           |            |<- Release ---| <-+
    |             |           |            |   DAX dev    |
    |             |           |            |              |
    |<------------- Signal done --------------------------|
    |             |           |            |              |
    |-- Remove -->|- Release->|- Release ->|              |
    |  Capacity   |  Extent   |   Extent   |              |
    |             |           |            |              |
    |             |<- Release-|<- Release -|              |
    |             |   Extent  |   Extent   |              |
    |             |           |            |              |
    |-- Add ----->|-- Add --->|--- Add --->|              |
    |  Capacity   |  Extent   |   Extent   |              |
    |             |           |            |              |
    |             |<- Accept -|<- Accept  -|              |
    |             |   Extent  |   Extent   |              |
    |             |           |            |<- Create ----|
    |             |           |            |   DAX dev    |-- Use memory
    |             |           |            |              |   |
    |             |           |            |<- Release ---| <-+
    |             |           |            |   DAX dev    |
    |<------------- Signal done --------------------------|
    |             |           |            |              |
    |-- Remove -->|- Release->|- Release ->|              |
    |  Capacity   |  Extent   |   Extent   |              |
    |             |           |            |              |
    |             |<- Release-|<- Release -|              |
    |             |   Extent  |   Extent   |              |
    |             |           |            |              |
    |-- Add ----->|-- Add --->|--- Add --->|              |
    |  Capacity   |  Extent   |   Extent   |              |
    |             |           |            |<- Create ----|
    |             |           |            |   DAX dev    |-- Use memory
    |             |           |            |              |   |
    |-- Remove -->|- Release->|- Release ->|              |   |
    |  Capacity   |  Extent   |   Extent   |              |   |
    |             |           |            |              |   |
    |             |    (Release deferred: DAX dev in use) |   |
    |             |           |            |              |   |
    |             |           |            |<- Release ---| <-+
    |             |           |            |   DAX dev    |
    |<------------- Signal done --------------------------|
    |             |           |            |              |
    |             |- Release->|- Release ->|              |
    |             |  Extent   |   Extent   |              |
    |             |           |            |              |
    |             |<- Release-|<- Release -|              |
    |             |   Extent  |   Extent   |              |
    |             |           |            |<- Destroy ---|
    |             |           |            |   Region     |
    |             |           |            |              |

Refer to Documentation for details on how extents are
handled (tags, shared sequence numbers, etc.).

Today the kernel enumerates a DC partition (Get Dynamic Capacity
Configuration, the CDAT DSMAS flags, and configures the DC event interrupt)
then turns DCD off in cxl_walk_cel().  An endpoint decoder cannot
be pointed at the partition, so no region can be built on it,
no DC event is read, and capacity a fabric manager assigns to the
host is unusable.

Series Split
============
This series is the CXL half of the remaining support. The intent is to get
the extent handling reviewed on its own, then the DAX side follows.
dcd_supported remains off until the DAX half.

The current series adds the following (but they are not visible
from userspace or reachable):
	- lets a region claim an endpoint decoder on a DC partition
	- reads the DC event log
	- validates offered extents and builds them into tag groups
	- answers Add and Release events
	- recovers previously accepted extents on dax region driver bind
	- documentation of the extent handling
	+ re-syncs the extent list after a DC event log overflow
	* sysfs: partition info, tag groups, extents, create_dynamic_ram*_region
	  root decoder files
	* cxl_test mock: dynamic event logs and DC regions in the mock
    	  memdev, with extent inject / delete

"+" = new patch
"*" = moved from DAX half

From feedback in v1[1], I moved the cxl_test mock commits to this series
and made dcd_supported = true only for the mock regions.
The ndctl series was split into two parts as well, the first part[2]
which tests extent add/release without dax-device tests.
ndctl needs sysfs to work which is why those moved too. All
are invisible until dcd_supported is turned on except:

*** the root decoder's four create_dynamic_ram*_region files
are visible. it is required for ndctl mock tests to create DC regions.

These files cannot be hidden behind dcd_supported: that flag belongs to a
memdev, not a root decoder. So with DCD disabled, attaching a decoder
to the resulting region fails with -ENXIO but the files are visible.

I didn't see a clean way to make it invisible to userspace
and only visible for cxl_test. So we can move the mock
tests and necessary sysfs patches back to the other half and
go with KUnit tests for this half instead, or see if there's a good
way to hide the files and only enable for mock?

[1] https://lore.kernel.org/linux-cxl/ayCYToK61fHxEy-R@cxlqual/T/#m2c23f88245001ebc91fa2e2a28ac1ce8a9938114
[2] https://github.com/anisa-su993/anisa-ndctl/tree/ndctl-part-1

The current series grew to 20 commits from 14. The DAX half was
originally 15, and is now 9. That side now adds the following:
	- create dax_resources from accepted extents
	- let users build DAX devices from tag groups
	- prevent opening devdax with write permissions on RO partition
	- enable DCD

Sysfs Interface [RFC]
=====================
This series adds the following to sysfs:

  memX/dynamic_ram_1/{size,qos_class,shareable,read_only}
      The first DC partition.  Present only while DCD is enabled for
      the device; shareable and read_only appear once the partition's
      CDAT DSMAS entry has been applied, when the endpoint port probes.

  decoderX.Y/mode
      Written with one of dynamic_ram, dynamic_ram_shareable,
      dynamic_ram_ro or dynamic_ram_shareable_ro; the selector names
      the shareable and read-only properties the partition must have.
      An unknown selector, or no partition with those properties, is
      refused with -EINVAL; -ENXIO when DCD is disabled for the memdev
      or the partition has no capacity.

  decoder0.0/create_dynamic_ram_region
  decoder0.0/create_dynamic_ram_shareable_region
  decoder0.0/create_dynamic_ram_ro_region
  decoder0.0/create_dynamic_ram_shareable_ro_region
      Create a dynamic region by hand with its properties fixed; every
      endpoint decoder attached must match them.  regionZ/mode reports
      the selector.  Interleaving is refused for now.

  dax_regionX/tag_groupX.Y/{uuid,size}
  dax_regionX/tag_groupX.Y/extentX.Y/{offset,length[,shared_extn_seq]}
  dax_regionX/extentX.Y/{offset,length}
      Accepted capacity under the region's dax_regionX, grouped by tag.
      An untagged extent is an allocation of its own and sits directly
      under the dax_region; v1's "untagged" directory is gone.
      shared_extn_seq is present on a shareable partition only.

The follow-up series adds daxX.Y/uuid to enable building a DAX device
from a tag group like so:

  daxctl create-device -r <region> --uuid <tag>

--uuid 0 claims a single untagged extent instead.  --uuid and --size
are mutually exclusive: the device's size is whatever the tag's
extents add up to, which is determined by the FM/Orchestrator

Under the hood daxctl does:

  1. echo 1 > dax_regionN/dax_region/create
     The region hands out its seed device, daxN.Y, with no capacity
     and no driver.
  2. echo <tag> > /sys/bus/dax/devices/daxN.Y/uuid
     The kernel claims every dax_resource of the region whose tag
     matches, in shared_extn_seq order, and gives the device one
     mappingK/{start,end,page_offset} per extent; size becomes the
     sum.  A tag that matches nothing fails with ENOENT and the device
     stays at size 0; a device that already has capacity refuses with
     EBUSY.  "0" claims one untagged dax_resource.
  3. echo daxN.Y > /sys/bus/dax/drivers/device_dax/bind
     /dev/daxN.Y appears; reading daxN.Y/uuid reports the tag.

Patch organization
==================

    1: (helper) region search returns the endpoint decoder for a DPA.
    2: Add dynamic_ram* endpoint decoder modes.
    3: Dynamic DAX regions: 0-size seed device until extents arrive.
    4: DC event handler pipeline with stubbed add / release logic.
  5-9: Add Capacity: validation, cxl_dc_tag_group / cxl_dc_extent,
       alignment, partition rules, tag-group semantics, tag uniqueness.
   10: Release Capacity: groups released whole, Release DC response.
   11: Recover existing extents when a DC region's dax_region probes.
   12: Trace event for Dynamic Capacity event records.
   13: Re-read the extent list after a DC event log overflow (new).
   14: Documentation of the extent handling.
15-18: cxl sysfs (moved from the DAX half).
19-20: cxl_test mock (moved from the DAX half).

Patch 14 explains how tags and shared extent sequence numbers are
handled and is a good place to start.

Changes since v1
================
Lots and lots of changes since v1. I ran sashiko locally
a few times so some stuff may not be from v1's threads.
And it got hard to track, so forgive anything that
changed but is missing here.

Forced Capacity Release and the DC event log
--------------------------------------------

- A Forced Capacity Release event panics the host instead of being
  ignored: the device has already taken the capacity back, and it may
  have been in use (Jonathan Cameron).  That is the policy of this
  half.  The DAX half does not act on the records at all: it re-reads
  the device's extent list, gives up every group with a member the
  device no longer lists, returns the members the device still lists
  with a Release Dynamic Capacity command, and panics only when a dax
  device maps the lost capacity.
- New patch 13: after a DC event log overflow the host reads the
  extent list again once the log is drained (CXL r4.0 Section 9.13.3);
  an extent it holds that is no longer listed is treated as forcibly
  released (Alison Schofield).  A chain the lost records may have
  belonged to is dropped first, so the next record does not join it
  (Sashiko).

Series layout
-------------

- The four cxl sysfs commits (15-18) and the two cxl_test mock commits
  (19-20) moved here from the DAX half, and the mock enables DCD for
  its own memdevs, so this half can be tested on its own (Alison).
- v1 patch 05, the 20 second watchdog for stalled chains, is dropped:
  the FM API add and release are single commands, so a chain that
  never closes is a device bug, not a protocol hole.  A chain still
  open when the memdev driver detaches (unbind, AER reset recovery) is
  dropped instead, by a devres action of cxl_mem_probe() (after
  Jonathan Cameron's thread).  The chain mutex that came with the
  watchdog is introduced in patch 11, where the existing-extent scan
  becomes the second user of the staging context.
- "sharable" is spelled "shareable" throughout, including the decoder
  mode selectors dynamic_ram_shareable and dynamic_ram_shareable_ro
  (Jonathan Cameron, Alison Schofield).

Event chain handling (patch 04)
-------------------------------

- A record that fails to stage no longer splits its chain in two: the
  whole chain is refused once, at its closing record, with an empty
  Add response (Jonathan Cameron, Alison Schofield, Sashiko).
- The devres action that drops an open chain is registered last in
  cxl_mem_probe(), after the steps that fail while the port topology
  is still coming up, so a probe retried later does not drop a chain
  in flight (Sashiko).
- The DC event log is drained after the Fatal, Failure, Warning and
  Informational logs: the extents of a DC record take work, and a
  fatal record must not wait for it (Sashiko).
- The Add Dynamic Capacity Response and Release Dynamic Capacity
  commands are refused on the RAW mailbox path, like Set Partition
  Info: a raw release hands back DPA under a live mapping, and a raw
  response accepts an offer the host never tracked (Sashiko).

Add Capacity (patch 05)
-----------------------

- Add Capacity runs in three steps: validate and build every tag group
  of the chain, send the Add Dynamic Capacity Response, then online
  each accepted group.  A group that fails to online, or that the dax
  side refuses once the DAX half is in, is already the host's on the
  device and is given back with a Release Dynamic Capacity command
  instead of being left pending (Richard Cheng, Sashiko).
- Online groups sit on one host-wide list instead of a per-region
  xarray; the add-side overlap check walks it, the extentX.Y id comes
  from an ida, and the extent devices are plain kfree()d since nothing
  walks them under RCU.  Tag group teardown is synchronous and
  nr_extents a fixed member count (Richard Cheng, Sashiko).
- Region teardown releases the region's groups from
  cxlr_dax_unregister(), after the dax driver unbinds, instead of one
  devres action per group; cxl_rm_tag_group() is the one teardown
  (Richard Cheng).
- The dax region holds references on its endpoint decoder and on the
  memdev behind it, as a pmem region holds the memdevs it maps.  The
  teardown's Release DC and the existing-extent scan use the memdev's
  driver state under cxl_memdev_rwsem with a cxlmd->cxlds check, as the
  memdev ioctls do: the detach that starts a teardown drops
  cxl_rwsem.region before the region driver is released, so the memdev
  can be deleted by then (Sashiko).
- A tag group of more than 65536 extents, more than the u16 seq_num
  can number, is refused before it is built instead of wrapping the
  position (Sashiko).
- A duplicate or overlapping extent is caught when its counterpart is
  earlier in the same chain, not only when it is already online
  (Sashiko, Alison Schofield).  tag_group_insert_extent() refuses an
  extent whose region differs from its group's: a tag spanning two
  decoders of one DC partition otherwise joined the first region's
  group with the second region's HPA offset (Sashiko).
- The per-region "untagged" device is gone: untagged extents are
  extentX.Y children of the dax_region itself, so cxl_dax_region
  carries no DCD-only struct device.
- An extent must resolve to a dynamic capacity region, and a zero
  length, or one that wraps the address space, is refused as an invalid
  length in its own right, here rather than two patches later; the
  group is no longer sorted here, the sort by
  shared_extn_seq comes with the rule it serves in patch 08; the
  cxl_core globals carry the cxl_ prefix (Alison Schofield).
- An aborted chain's empty Add response is sent under the region lock,
  so it cannot land inside a region teardown's Release DC chain (after
  Alison Schofield's question on chained payloads).
- A Release Dynamic Capacity command that fails, after a group could
  not be onlined or at region teardown, is reported at error level and
  not retried: the device goes on counting that capacity as the host's
  until the FM releases the range again or the dax region is re-bound,
  and the documentation says how it is recovered (Richard Cheng).
- cxl_send_dc_response() returns -ENOMEM when its empty fallback
  refused extents the caller accepted, and the region lookup reads
  cxlmd->endpoint under the memdev device lock the chain handler holds
  (Sashiko).

Extent validation and tag groups (patches 06-09)
------------------------------------------------

- Alignment is judged on the host physical address the dax region
  maps, not on the DPA, in cxl_validate_extent(), which already holds
  the decoder: a decoder whose HPA and DPA bases differ by a fraction
  of PMD_SIZE would otherwise refuse mappable extents and pass
  unmappable ones (Sashiko).  I dropped Alison's Reviewed-by on patch
  06, since the check she reviewed was rewritten.
- The partition comes from the endpoint decoder the extent resolved
  to, not from a second lookup over the device's partitions;
  cxl_extent_dc_partition() is gone (Alison Schofield).
- A tag group is accepted or refused whole.  For a shareable group the
  dense 0..n-1 rule is one comparison of each extent's shared_extn_seq
  with its position in the sorted group; cxl_check_group_seq(),
  cxl_group_is_shareable() and cxl_check_group_partition() are gone,
  since a group that lands in one region is in one partition (Alison
  Schofield).
- Cross-region tag uniqueness is checked on the host-wide list of
  online groups, in place of the cxl_tag_* registry: a group that
  repeats an online tag is refused in the Add response, and the check
  is made again as the group registers, under the list lock, for two
  memdevs accepting the same tag at once.  One online group per tag is
  stated as the host's rule, without a claim about what the spec
  requires, and the warning no longer calls a repeated tag a firmware
  bug (Richard Cheng, Sashiko, Alison Schofield).

Release Capacity (patch 10)
---------------------------

- The release lookup no longer goes through cxlr->cxlr_dax, which a
  concurrent region teardown clears: cxl_resolve_extent() finds the
  memdev's groups on the host-wide list.  Teardown and device-initiated
  release are serialized on cxl_rwsem.region, the teardown releasing
  under the write lock and cxl_rm_pending() resolving under the read
  lock, so a release racing a teardown no longer acknowledges capacity
  the teardown is still returning, and -ENXIO means exactly "the host
  owns nothing in this range" (Richard Cheng, Sashiko, Alison
  Schofield).
- A zero-length or wrapped release record is refused and held with a
  warning instead of being acknowledged as capacity the host does not
  own; one strictly inside an owned extent used to release the whole
  group (Sashiko, Alison Schofield).
- The chain's Release Dynamic Capacity command is allocated before any
  group is torn down, so the host cannot fail the command itself once
  capacity is gone, and a command the device refuses is reported at
  error level with the number of extents stranded.  One command per
  chain is kept: per-group commands would not change the order of
  events and would cost N+1 mailbox commands (Alison Schofield).
- A release chain resolves every record it carries before any group is
  torn down, then invalidates a region's cached lines once for all of
  the chain's groups in that region, then removes the groups; before,
  each group cost a WBINVD of its own (Sashiko).
- The release functions are named for what they do:
  cxl_send_group_release() and cxl_rm_tag_group() (Alison Schofield).

Existing extents and dax driver readiness (patch 11)
----------------------------------------------------

- The scan runs from the cxl_dax_region probe, on every bind of the
  dax driver, and holds the region and DPA locks from before the list
  read until the groups are online; it recovers nothing if its decoder
  has left the region or the memdev's driver state is gone.  A decoder
  attached to another region mid-scan had its extents recovered there
  (Alison Schofield, Sashiko).
- A tag group is recovered whole or released whole.  The per-extent
  range filter recovered part of a group that straddled the decoder's
  range and left an extent that partly overlapped it accepted on the
  device and untracked (Alison Schofield, Sashiko).
- A recovered group that repeats a tag or a range the host already
  holds is dropped with an error instead of being released back: the
  Release DC would name capacity in use (Sashiko).
- Recovered groups online through the same post-response path as
  fresh ones, and one devres action registered after the dax_region
  returns the region's groups on unbind, in place of one action per
  group (Richard Cheng, Sashiko).
- Add events for a region are refused with "dax driver not ready"
  until the scan has run; extents_scanned is set while the scan still
  holds its locks, so an Add chain that waited for the scan cannot be
  refused after it finished (Sashiko).  Alison asked for this gate in
  the Add patch; it stays here because it keys off the completed scan,
  which does not exist before this patch.  Between patches 05 and 11
  an Add can online extent devices under a driverless dax_region;
  nothing consumes them in this half.
- A dynamic capacity region does not probe on a host without
  cpu_cache_has_invalidate_memregion(), except under
  CXL_REGION_INVALIDATION_TEST, and logs why: capacity that cannot be
  invalidated could never be given back.  A device release whose invalidation
  fails is held for retry; a region teardown releases regardless and
  reports the failure (after Alison Schofield's question on the
  invalidation policy).
- A failed release of recovered extents is reported at error level,
  like any other failed Release DC (Alison Schofield, Richard Cheng).

Regions and decoders (patches 02-03)
------------------------------------

- Auto region creation refuses an interleaved dynamic region in
  construct_region(), before anything is assembled, instead of at
  region probe (Alison Schofield).
- The DCD check for an attach is in cxl_region_attach(), which every
  attach goes through, instead of in store_targetN() (Sashiko).

Sysfs (patches 15-18)
---------------------

- The dynamic_ram_1 group is re-evaluated when cxl_event_config()
  disables DCD after the memdev registered, under the memdev lock the
  endpoint probe's own refresh holds, so it is hidden on a device
  whose DC event log cannot be serviced; shareable and
  read_only are absent until the partition's CDAT DSMAS entry has been
  applied, as qos_class is while it has no value, instead of reading 0
  until the endpoint probes (Sashiko).
- The extent attribute is spelled shared_extn_seq, like the struct
  field, the trace event and the documentation (Alison Schofield).
- Untagged extents are extentX.Y children of the dax_region; the
  "untagged" device and its null-UUID attribute are gone.  A tag
  group's size is a member fixed when the group is built, not a walk
  over its extents under RCU (Richard Cheng).

Trace event (patch 12)
----------------------

- The Host ID field is gone, as it is valid only for the record types
  the FM receives; the flags byte, which carries More, is traced; the
  entry and output fields are named after the record's fields (Alison
  Schofield).

cxl_test mock (patches 19-20)
-----------------------------

- The mock enables DCD for its own memdevs, and its CDAT parser marks
  the DC partition's DSMAS flags as applied, as
  cxl_memdev_apply_dsmas() does, so shareable and read_only are
  visible under cxl_test.
- New dc_lose_extent attribute: removes an accepted extent without a
  record and reports a DC event log overflow with the next one, for
  the overflow test.  A forced delete also drops the extent from the
  accepted list, as a device that took capacity back no longer lists
  it, so the host's re-read sees it gone.
- The mock refuses what a device refuses: an Add response that
  overlaps accepted capacity (Invalid Physical Address, Section
  8.2.10.9.9.3); a Release Dynamic Capacity naming an extent the host
  does not hold fails as a whole instead of being ignored; Get DC
  Extent List returns no more extents than the output payload holds
  and sets size_out (Sashiko).
- Extent bookkeeping is allocated plainly and freed when the extent
  leaves the mock and at unbind, instead of being left to devres,
  which freed it before the memdev went away (Sashiko).
- The mock checks the offer order of an Add response among the
  extents of one tag, as the host answers a chain one tag group at a
  time, and clears the offered extents only at the last part of a
  More-chained response (Sashiko).
- The mock's Get DC Config sets partitions_returned, which counts the
  partition array, before writing the array (Sashiko).

Documentation (patch 14)
------------------------

- The "Dynamic Capacity Extents" section of cxl-driver.rst states the
  rules and keeps only the user-visible names; function, lock and file
  names are gone, and so is the partition rule, which the same-region
  rule implies (Alison Schofield).
- It describes the Add response going out before the groups are
  onlined and the Release DC for a group that fails to online, the
  detach-time chain drop in place of the watchdog, the refusal of a
  chain that cannot be completed, Forced Capacity Release, the extent
  list read after a log overflow, the recovery of whole tag groups,
  what happens when a host-sent Release DC fails and how that capacity
  is recovered, and the cache invalidation policy for teardown,
  device-initiated release and the dax_region bind (Alison Schofield,
  Richard Cheng, Sashiko).
- It names the log overflow among the reasons a chain is refused, says
  that a region whose memdev was deleted drops its groups without a
  Release Dynamic Capacity command, and that a record for part of a
  held extent names the whole of it (Sashiko).
- It says the tag rule is checked before the Add response, that a
  Region Configuration Updated record does not drop a chain, that the
  invalidation is once per region for a release chain, and that a
  recovered group repeating held capacity is dropped (Sashiko).
- maturity-map.rst moves "Extent add / release event handling" to
  [1]; overall DCD support stays at [0] until the DAX half.

Not changed in v2, still open
------------------------------

- Alison asked on patch 04 [2] whether other mailbox commands may run
  between the More-chained payloads of one Add DC Response or Release
  DC. Currently, DC responses can never interleave among themselves 
  but unrelated commands can.
	- Does this need to serialize a response that is split
	  into multiple payloads (bc can't fit in 1 mbox payload)?
	- If so, that needs the mailbox mutex held across all of
  	  its payloads, which belongs to cxl_pci_mbox_send()
 	  
	  Fixing that in the core means either a new provider op that
	  sends a batch under one lock hold, or a second lock
 	  taken by cxl_internal_send_cmd() and the ioctl path around every
  	  command. That changes the contract for all other callers: today any
  	  mailbox command, kernel or user, is guaranteed to run as soon as the
  	  previous one completes, and the background-command path and the
  	  sanitize poll work also take mbox_mutex on their own schedule.  A chain
  	  of N payloads would hold the device for N round trips, and a chain
  	  that stalls (the dax layer refusing a release, a retry loop) would
  	  stall every other command with it.
	- Alternative is to drop anything that requires
	  rsp->payload_size > mbox payload size

[3] https://lore.kernel.org/linux-cxl/ayCYToK61fHxEy-R@cxlqual/T/#m12fd4c271513778bc6721222e0d8bb37af35a719

Testing
=======

Build: every patch of the series builds on its own, in order, with
W=1 (bzImage and modules, then the cxl_test mock with
M=tools/testing/cxl) in a modular config with CXL, DAX and cxl_test
enabled.

checkpatch --strict leaves one CHECK in patch 05 (but I kept
as is for readability) and complaints for TRACE_EVENT in patch 12.

cxl_test: the mock enables DCD for its own memdevs (patch 20), so the
add, release and recovery paths run under cxl_test with DCD still off
for real devices. 

The ndctl side is at: https://github.com/anisa-su993/anisa-ndctl/tree/ndctl-part-1
	- libcxl and cxl command support for DC regions and extents
	- test/cxl-dcd.sh has the 18 tests that need no DAX device
		- pre-existing extents read at probe
		- untagged extents in one chain staying ungrouped
		- More bit processing
		- tag spanning two regions
		- re-used tag in a second Add
		- duplicate or overlapping extent w/already onlined
		- duplicate within the pending list
		- misaligned extent
		- shareable group with a sequence gap
		- zero-length Release record is rejected
		- release response that needs to be split into multiple mbox cmds
		- two regions on one partition
		- Add refused before the dax driver binds and accepted after it
		- extents returned when driver unbinds

All 18 pass on this series.

HW Testing:
-----------
Setup same as v1: a DCD with one shareable, writable 128 GiB DC partition,
driven by a fabric manager over MCTP from the platform BMC (Initiate
Dynamic Capacity Add and Release, prescriptive and tag-based)

Tested with the full series, since dcd_supported is turned off and
dax-devices can't be created with just this half.

  - Add in one More-chain: tag A {extent 1}, tag B {extents 2-4 with
    shared sequence numbers 0, 1, 2}; both groups accepted whole and
    online as tag_groupX.Y.
  - A DAX device claimed by tag over extent 1 (daxctl create-device
    --uuid), mmap'd read-write, first and last page written and read
    back.
  - Add of a tag already online: refused in the Add response, the
    capacity stays with the device.
  - Release of one extent of a group while its DAX device is in use:
    left out of the response; after the DAX device is destroyed the
    retried release returns the whole group.
  - Release of remaining capacity on region teardown.
  - Recover previously accepted extents on reboot.


Git info
========

Based on v7.4-rc7.

GitHub branches:
  this series:
    https://github.com/anisa-su993/anisa-linux-kernel/tree/dcd-cxl-v2
  full series (posted separately, builds on this one):
    https://github.com/anisa-su993/anisa-linux-kernel/tree/dcd-dax-v2
  ndctl (extent tests, no DAX):
    https://github.com/anisa-su993/anisa-ndctl/tree/ndctl-part-1
  full ndctl
    https://github.com/anisa-su993/anisa-ndctl/tree/ndctl-part-2

v1:
https://lore.kernel.org/linux-cxl/20261104230445.66625-1-anisa.su@samsung.com/

Anisa Su (7):
  cxl/port: Add dynamic capacity options to endpoint decoder mode
  cxl/mem: Enforce tag-group semantics
  cxl/extent: Enforce cross-region tag uniqueness
  cxl/mem: Read the extent list when the DC event log overflows
  Documentation/cxl: Document DCD extent handling
  cxl/region/extent: Expose tag group uuid and size in sysfs
  cxl/region: Add create_dynamic_ram*_region to root decoders

Ira Weiny (13):
  cxl/core: Return endpoint decoder information from region search
  cxl/region: Add dynamic DAX region support
  cxl/mem: Introduce DC event handlers
  cxl/extent: Handle DC Add Capacity events
  cxl/mem: Drop misaligned DCD extent groups
  cxl/extent: Validate DC extents against their partition
  cxl/extent: Handle DC Release Capacity events
  cxl/region: Read existing extents on cxl_dax region probe
  cxl/mem: Trace Dynamic capacity Event Record
  cxl/mem: Expose dynamic ram 1 partition in sysfs
  cxl/region/extent: Expose dc_extent information in sysfs
  tools/testing/cxl: Make event logs dynamic
  tools/testing/cxl: Add DC Regions to mock mem data

 Documentation/ABI/testing/sysfs-bus-cxl       |  157 ++-
 .../driver-api/cxl/linux/cxl-driver.rst       |  185 +++
 Documentation/driver-api/cxl/maturity-map.rst |    2 +-
 drivers/cxl/core/Makefile                     |    2 +-
 drivers/cxl/core/cdat.c                       |    5 +
 drivers/cxl/core/core.h                       |   92 +-
 drivers/cxl/core/extent.c                     |  790 +++++++++++
 drivers/cxl/core/hdm.c                        |   21 +-
 drivers/cxl/core/mbox.c                       | 1069 +++++++++++++-
 drivers/cxl/core/memdev.c                     |  109 +-
 drivers/cxl/core/port.c                       |   66 +-
 drivers/cxl/core/region.c                     |  119 +-
 drivers/cxl/core/region_dax.c                 |   92 +-
 drivers/cxl/core/trace.h                      |   78 +-
 drivers/cxl/cxl.h                             |  124 ++
 drivers/cxl/cxlmem.h                          |   79 ++
 drivers/cxl/mem.c                             |   10 +
 drivers/cxl/pci.c                             |   33 +-
 drivers/dax/bus.c                             |   23 +
 drivers/dax/bus.h                             |    1 +
 drivers/dax/cxl.c                             |   51 +-
 include/cxl/cxl.h                             |    2 +
 include/cxl/event.h                           |   37 +
 tools/testing/cxl/Kbuild                      |    5 +-
 tools/testing/cxl/test/cxl.c                  |   15 +
 tools/testing/cxl/test/mem.c                  | 1244 +++++++++++++++--
 tools/testing/cxl/test/mock.h                 |    9 +
 27 files changed, 4242 insertions(+), 178 deletions(-)
 create mode 100644 drivers/cxl/core/extent.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

