Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385245;
	b=NpVv+oa58vg0GqKvrpP6A3sYvZlM2NHkl6BqSb9o1Di+TDSCpTOAi6USCTftknkbydyA
	 Sb7DsPZWrw0bHiSA+BJ9FqU2Q5g3DHYPgF9I+dEgr8wlox9vb4cMz+tWDTQFmDp0ILaVF
	 0SXuTZvQUjAi6eAJDvOd3tRd++EUJ8VyXlYMGz81ef04QjTZbAv0xlCFjca03jFr/ieOC
	 BzKWR/YQSbG4LMrJhpcLIaMgDjdK8WSXZptyCpK+v5CUgERtSJdW9CJDXlSO7C+Qnekga
	 TGpfnCGaZrIbmQiiAECxr7Xt/iHaG4WeJsjviumDlN5TR5fgoM2w2TCfzdd1HNhgjpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DrQcUc46Jtf5dnVnd0MLQ862XRmSGTtcnBrcKPBiNsg=;
	b=DYhZrLlP1/lF4vb2tlclw+lRy3MoW2aFXNDN8JcCFeJn7oEhtYO4GLOVv1NpygweX5Kn
	 ibwMc3xIdwH6f8mhWlYaVbyl4RvKS4O5RrGCAw8JBbT+pUxybslRCp+o0v7Zu2A5kC03h
	 GwbpIGbmJ9Zgl9L/O/SMf7mpyogjK2daof8A57QEOqkLWuUawXfrtWC5h3Orn1zGzn9Vh
	 mMpLMvVx5TizmiOF2y1h2jbGhUpwsi7OF+Od/j/U4yxhrQe6OWw6Q0ZJbMSwRQaQomVZb
	 7mtxfusuKlOpJZsqTA/PxJ6E3w08gaaDCpaV7XeW3iQqbxvbGlWOwk+t5DtgLD49QjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQnSYTYs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE86A606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE86A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQnSYTYs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso2200342eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385244; x=1797990044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrQcUc46Jtf5dnVnd0MLQ862XRmSGTtcnBrcKPBiNsg=;
        b=JQnSYTYsW9tyzXSzG3R+L7qsAdwrZOKvGk9gEr0MXrtqRrBzPD1xcuDEi6qKCEQlU/
         FccOUxK58aRu2deeD0Ih6BGvSiiJHekN4QRIogXhSNSBmnvaJhMAD+nyPOhzkSA7bn0r
         hW84Wn/9ELLE5WOp1+UR4HHcnkZvXaN6oOs08t3dOkDnGFsAleIjqZOmt3JGWVLLQCLX
         Ksb5+xrNWyrLD06DI6oPqc2yZx8HhhtZVWOxWhkU39MqPUpOsIgCpgGK+Po7Ngc2bW5L
         +wYnvmWv3Qd2zrAXG24L4KdRa8t3Q7TCPNgzw/UQkR2JaGKTsiJFVGH8RoQC25mNn16D
         QQBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385244; x=1797990044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrQcUc46Jtf5dnVnd0MLQ862XRmSGTtcnBrcKPBiNsg=;
        b=SY+4WKm4+0JCJY5BfM6+EpPT5nO8NCb1Zti+TzjVC3ZZq227p8gY3Q8k3FCiDopXvZ
         rSxNToKPhN3otRNEFvpLIhcI1iyantIG0sfMZI0hrUrtKG1iGb/Yv+6vZJ4YZWN/1nFS
         wzlrgm2eKtk3H+XQY8WJiOuHIvFCBQaSz6Loy5VNldPE80nwclJoeIw32Setg4bH9w5M
         FeGMjK3JW+78IbtCTnNlI2zp4pmMyGiPPOsrEZfW1eiF+CWQWBLrhq7vrmHGCHIH9QcO
         IXMEILUXI7HTeS6LHrtnANljY2wFcly/h44fQpdo+y8fgwIPo7Jva+R9wvUvCHXz5huE
         oWmQ==
X-Gm-Message-State: AB4q+uE2BKByisCVh6DTYVJGFI+d98uTz5+KJv60+4HqgICd3g/o84b1
	8hj0H9aHKA/oahylRPbs+rMPJTd652slcABRTRtXJYc/gaGUgTwfc7elLhh8atZ3
X-Gm-Gg: AZFdTZds0EPHAWaNmSnFnKCdCCAHuC9t1WIrw03ipDAs7RSnqzNjFjz9YYCvxdeSICK
	73FNUiCa1ALb74EROyP2ZR4EzIf+u6QxHWCdqpjB2cfv4QNPOktmSQTYjMoPy6D+wRsAD3KoPI1
	Nkal7aPl8I7f3qMsVv5YVYqNaOwUHd3v3n478nkI6M1/v9lPS3r435IvnIL+EDt6I4vTcVZD6h3
	wvbUVDY9MWSkOmqzcPGpAPTwAFqM1j3DYnW+IkHiBYXgPOvkIaI0f/ud9O00sE625iVQZsYXR1c
	+/5HFikj6tQjs8gqVgxcx9CbKphHQcl0nIvg7WhxBC0HF2SOGy1vzzajpCdLbt2gswCG2RIEwth
	fDiTgs6nMYIbUhUbm42nmeNEPTqLjGv1FAYE7H1zakgscGgLsx0RlUax6LBKArV+v6L47wwQVdF
	yT4M+vdZ7foHnXNV4bsH449GJSEXC4MtYVQLSlx5+U0ncyr64r2kkXSzyeYZxO93yWpg/WPTK4h
	RWFP9iDiAAfcTYE81TGqYRwEuMc40gGZE46Y9IA3pvSfrjEPyqvQOESu1Q26UPy2twM8xDUEIcN
	8rHjBt0Pfh8DVN48bOs+FAIawOWsNlZd4ULltaFhMAl3D8NaXDP9pTNMUQjFZ7JLTiWfSTBWXR5
	C03c0R64j
X-Received: by 2002:a05:7300:114f:20b0:389:9662:df38 with SMTP id 5a478bee46e88-38a57603ad5mr534513eec.5.1797385243633;
        Tue, 15 Dec 2026 17:40:43 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:43 -0800 (PST)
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
Subject: [PATCH v2 14/20] Documentation/cxl: Document DCD extent handling
Date: Wed, 16 Dec 2026 10:36:32 +0900
Message-ID: <20261216014157.17959-15-anisa.su887@gmail.com>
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

From: Anisa Su <anisa.su@samsung.com>

Add a "Dynamic Capacity Extents" section to cxl-driver.rst, describing
when CXL core accepts an offered extent and when a release request
is acknowledged.

Update maturity-map.rst to reflect initial support for "Extent add /
release event handling". Overall DCD Support stays at [0] until the
DAX layer plumbing lands and extents become usable.

Signed-off-by: Anisa Su <anisa.su@samsung.com>

---
Changes:
1. Describe the Add response going out before the accepted groups are
   onlined, and the Release DC for a group that fails to online
   (Richard Cheng, Sashiko).
2. Untagged extents are direct children of the dax_region; there is
   no "untagged" device (Anisa).
3. Teardown, lookup and the tag check follow the single-list rework:
   cxl_dax_region_release_groups() replaces the per-group devres
   teardown, cxl_resolve_extent() finds groups on the host-wide list
   and register_tag_group() refuses a repeated tag at online (Richard
   Cheng, Sashiko).
4. The two watchdog paragraphs describe the detach-time chain drop
   instead; the 20 s watchdog patch is dropped (Anisa).
5. The section states the rules and keeps only the user-visible names;
   function and file names are gone, and so is the partition rule,
   which the same-region rule implies (Alison Schofield).
6. Tag groups are validated one at a time, and each is put online in
   turn once the Add response for the whole chain has gone out (Alison
   Schofield).
7. The cache invalidation policy is stated for the region teardown,
   for a device-initiated release and for the dax_region bind (Alison
   Schofield).
8. Forced Capacity Release, the recovery of whole tag groups and the
   refusal of a chain that cannot be completed are described.
9. The extent list read after a DC event log overflow is described
   (Alison Schofield).
10. What happens when a Release Dynamic Capacity command sent by the
    host fails, and how that capacity is recovered, is described
    (Richard Cheng).
11. The release section says the chain's response is allocated before
    any group is torn down and that a refused one is reported (Alison
    Schofield).
12. The chain-refusal list names a Dynamic Capacity Event Log overflow;
    the teardown text says a region whose memdev was deleted drops its
    groups without a Release Dynamic Capacity command and that a missing
    platform invalidation is what gets reported; the release rules say a
    record for part of a held extent names the whole of it (Sashiko).
13. The tag rule is checked before the Add response; a Region
    Configuration Updated record does not drop a chain; the invalidation
    is once per region for a release chain; a recovered group that
    repeats held capacity is dropped (Sashiko).
14. The existing-extent scan and the recovery of a failed release have
    a section of their own, Recovering Extents, between Accepting and
    Releasing, which the cross-references name (Alison Schofield).
---
 .../driver-api/cxl/linux/cxl-driver.rst       | 185 ++++++++++++++++++
 Documentation/driver-api/cxl/maturity-map.rst |   2 +-
 2 files changed, 186 insertions(+), 1 deletion(-)

diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Documentation/driver-api/cxl/linux/cxl-driver.rst
index 212df4fb8d63..ecc08a3e2bd1 100644
--- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
+++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
@@ -654,6 +654,191 @@ from HPA to DPA.  This is why they must be aware of the entire interleave set.
 Linux does not support unbalanced interleave configurations.  As a result, all
 endpoints in an interleave set must have the same ways and granularity.
 
+Dynamic Capacity Extents
+========================
+
+A `Dynamic Capacity Device (DCD)` advertises capacity in `DC Regions`
+and surfaces individual chunks of that capacity to the host as
+`extents` (CXL r4.0 Section 9.13.3 "Dynamic Capacity Device (DCD)").
+Linux calls a DC Region a `DC partition` (see "DPA Partitions" above)
+so that "region" keeps its software meaning: a :code:`cxl_region` is
+the host-side object that maps DPA into a host physical address range,
+whereas a DC Region is a device-defined slice of DPA space.
+
+Accepting Extents
+-----------------
+Extents are made available to the host through DC Add events: the
+device sends one or more Dynamic Capacity Event Records (CXL r4.0
+Section 8.2.10.2.1.6, Table 8-229) to the host.  Each record carries
+one extent, which the host may accept or reject.  A device offering
+several extents sends one record per extent, chained with `More`: each
+record has the `More` flag set to announce another incoming record,
+until the last record, which carries `More=0` to mark the end of the
+chain.
+
+The host holds the offered extents until the chain closes, then goes
+through them one tag group at a time.  Extents that share a non-null
+tag form a tag group, which is one logical allocation; an untagged
+extent is an allocation of its own.  A tag group is accepted whole or
+not at all: for shareable capacity the spec requires it (Section
+8.2.10.9.9.3, otherwise the device returns Invalid Extent List), and an
+allocation missing an extent would be unusable either way.  So a group
+is dropped if any of its extents breaks one of these rules:
+
+* `Region`: the extent's DPA range must lie fully inside the endpoint
+  decoder of a dynamic capacity region, and every extent of a group in
+  the same region.  The driver never clips an extent to fit.  The spec
+  confines a tag group only to one DC partition (Section 9.13.3), which
+  the host may map with several decoders; keeping a group in one region
+  is a Linux choice, because a group backs one DAX device of that
+  region's :code:`dax_region`.  A group across two regions is refused
+  whole.
+* `No overlap`: the extent must not overlap or repeat an extent the
+  region already holds.  The device rejects a DPA range reported twice
+  in an Add response (Section 8.2.10.9.9.3, Invalid Physical Address).
+* `Tag`: an extent on a shareable partition must carry a tag.
+* `Sequence`: extents may be shared across hosts if the device supports
+  memory sharing, and every host has to see the extents of a shared
+  group in the same order.  That order is the Shared Extent Sequence
+  Number of each extent (Table 8-230).  The sequence numbers of a
+  shareable group must be exactly 0, 1, ..., n-1.  An extent on a
+  non-shareable partition must carry 0, and its group keeps the order
+  in which the extents arrived.
+* `Alignment`: the host physical address the extent maps to, and its
+  length, must be aligned to :code:`PMD_SIZE`, the alignment the DAX
+  region is created with.
+* `Ready`: the region's :code:`dax_region` must have a driver bound
+  that has finished reading the extents the device already holds for
+  the region.
+
+The host tells the device which extents it accepted with an Add
+Dynamic Capacity Response (Section 8.2.10.9.9.3, opcode 4802h) for the
+whole chain, split across several commands chained with the More flag
+when the extent list outgrows the mailbox payload; an extent left out
+of the response is rejected.  Only then are the accepted groups put
+online: a tagged group becomes a :code:`tag_groupX.Y` child of the
+:code:`dax_region` device and each of its extents an :code:`extentX.Y`
+child of the group, while an untagged extent is an :code:`extentX.Y`
+child of the :code:`dax_region` itself.  A group that fails to come
+online is by then the host's, and is returned with a Release Dynamic
+Capacity command rather than left pending on the device.
+
+One rule is checked before a group is accepted: a non-null tag may be
+online only once on the host, across all regions and memdevs, because
+the tag is the name by which an allocation is released and claimed.  A
+group that repeats an online tag is refused in the Add Dynamic
+Capacity Response, so the capacity stays with the device.  The rule is
+checked again as the group comes online, which catches two memdevs
+accepting the same tag at once; a group refused there is returned to
+the device like any other group that fails to come online.
+
+A chain that cannot be completed is refused as a whole with an empty
+Add Dynamic Capacity Response, so that the device can reclaim the
+offer.  That happens when a record cannot be held, when an add or
+release record of a different type arrives inside the chain (a Region
+Configuration Updated record is ignored and leaves the chain as it
+is), when the memdev driver detaches while the chain is open, and when
+the Dynamic Capacity Event Log overflows while a chain is open (see
+the end of this section).
+
+A host that cannot invalidate CPU caches for the region could never
+give capacity back (see below), so the :code:`dax_region` driver does
+not bind to a dynamic capacity region there.
+
+Recovering Extents
+------------------
+
+Extents the device already holds for a region, for instance after a
+host crash, are recovered each time the region's :code:`dax_region`
+driver binds.  The host reads the device's extent list (Get Dynamic
+Capacity Extent List, Section 8.2.10.9.9.2, opcode 4801h), which covers
+every DC partition of the device, and takes the tag groups that have an
+extent inside the region's decoder through the same rules.  No Add
+Dynamic Capacity Response is sent for them.  A recovered group that
+breaks a rule, including one with an extent outside the decoder (a
+group across two regions, which the add path refuses), is released
+back to the device whole, unless it repeats a tag or a range
+the host already holds: such a group is dropped with an error, since
+releasing it would name capacity in use.  Add events for the region are
+refused until that read completes, and again once the driver unbinds:
+unbinding returns every held extent to the device, so the next bind
+reads the list afresh.
+
+The host does not retry a Release Dynamic Capacity command that fails.
+The failure is logged at error level, and the device goes on counting
+that capacity as the host's although the host no longer tracks it.
+Either side can recover it.  The fabric manager's next release of the
+range is acknowledged because the host holds nothing there, the same
+path that cleans up after a host crash.  Or the host reclaims it when
+the region's :code:`dax_region` driver next binds and reads the
+device's extent list, as described above.
+
+Releasing Extents
+-----------------
+
+A release may be initiated by the device (a Release Capacity event) or
+by the host.  A host may issue a Release Dynamic Capacity command
+(Section 8.2.10.9.9.4, opcode 4803h) that is not associated with any
+event, an "unsolicited release", at any time (Section 9.13.3).
+
+The host returns every tag group of a region when the region's
+:code:`dax_region` driver unbinds, after the DAX devices built over the
+extents are gone, and when the :code:`dax_region` itself is removed.
+It invalidates the region's cached lines, then returns each group with
+a Release Dynamic Capacity command of its own.  This teardown cannot be
+refused: a missing platform invalidation is reported and the groups are
+returned all the same.  A Release Dynamic Capacity command that fails
+here is reported and recovered as described under Recovering Extents.
+A region whose memdev has already been deleted drops its groups without
+a Release Dynamic Capacity command; the device counts that capacity as
+the host's until the fabric manager releases it.
+
+A device-initiated release may span several event records chained with
+the More flag, exactly like an add event, and is held the same way
+until the chain closes.  Chained records are contiguous and share one
+event type (Table 8-229).  A release chain that cannot be completed,
+for the reasons an add chain cannot, is dropped without a response, so
+the capacity stays with the host and the device may retry.
+
+A tag group is one logical allocation, so a request to release any
+extent of a group releases the whole group.  Members the chain did not
+name (an FM mistake or firmware bug) are returned with it.  Each extent
+of a closed chain is handled as follows:
+
+* An extent whose range lies within an extent the host holds releases
+  that extent's group (the host cannot split an extent, so a record for
+  part of one names the whole of it): the region's cached lines are
+  invalidated, once for all of the chain's groups in that region, and
+  the group's devices are removed.  If the invalidation fails the group
+  is left out of the response, so the host keeps the capacity and the
+  device may retry.
+* An extent that overlaps nothing the host holds is acknowledged, so
+  the device knows the host is not using it (for example, an extent
+  left over from a host crash that has not yet been reclaimed).
+* An extent that overlaps capacity the host holds without matching one
+  of its extents (it straddles two extents, or the tag disagrees) is
+  left out of the response, so the host keeps the capacity and the
+  device may retry.
+
+Everything the chain gives back is sent to the device in one Release
+Dynamic Capacity command, mirroring the Add response.  A list that does
+not fit in one mailbox payload is sent as several commands chained with
+the More flag.  The command's payload is allocated before any group is
+torn down, so once the host has let capacity go the only thing that can
+still fail is the device refusing the command; a refused command is
+reported and recovered as described under Recovering Extents.  A
+region teardown and a release chain never release the same group
+twice: each waits for the other.
+
+A Forced Capacity Release event means the device has already taken the
+capacity back.  The host can neither agree to it nor refuse it, and
+panics.
+
+A forced release can also go unreported, when the Dynamic Capacity Event
+Log overflows.  After an overflow the host reads the device's extent
+list again (Section 9.13.3) and treats an extent it holds that is no
+longer listed as forcibly released.
+
 Example Configurations
 ======================
 .. toctree::
diff --git a/Documentation/driver-api/cxl/maturity-map.rst b/Documentation/driver-api/cxl/maturity-map.rst
index fefd31899229..13df87038c88 100644
--- a/Documentation/driver-api/cxl/maturity-map.rst
+++ b/Documentation/driver-api/cxl/maturity-map.rst
@@ -151,7 +151,7 @@ Memory-pooling
 * [0] Dynamic Capacity Device (DCD) Support
 
   * [1] DC partition enumeration / configuration (Get DC Config, CDAT DSMAS, event interrupts)
-  * [0] Extent add / release event handling
+  * [1] Extent add / release event handling
   * [0] DC-backed DAX regions
 
 Multi-host sharing
-- 
2.43.0

