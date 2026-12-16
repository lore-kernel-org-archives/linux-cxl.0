Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454362;
	b=zKFa7PKSpa3QT1E3MSVR6sYYVWTgC27Yi0zwNm/+GoRVMIGeAjhGz2D8Zo+HtYxV+AYg
	 TspQgrEYPs+mwzJTeiHmwKP8vyJgWFt4cxMKPC2RUoVf7THvAJ1v+cgorcRZL2MgtCNut
	 LG0x9dyOk3PKQffElmWbl3dmjcY+nSajE6qORKyHVRKLYxudAzdFmrJidHtJ4b5TdmnEw
	 wvdkOZojTTrfvybfuhmVHxbqer0zrSvmbq7rfhDGNnZmohp7kau4mzglQzlSuT8BUGrdB
	 yBWlucyxJL90WLCNUOa7/zC1LbTDmhT4TzYj1qvwWIJvgqw8ubziQAatD02TiK79Gmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rboIGC8wRr3wc9zkUkMqh6yke/7A4MKPukVo878v6ac=;
	b=QxXX6lrljlz5JolU7Q/dslItoXDTtiRcaS9DgaKafqzv+8G5unE9YpX7LTKW1HEPkr73
	 GMZ4YHu6JZkUsjxqvKQrIANOFTDICtsuqK4nM9ww6Vyq2iOZE4BMIo+c+NgJp02cQhZZc
	 HqRAv6avBrA0Kxzf/KRTT2qYww2i9pKPkVmiLhg1plhS/6Dt4WJyJ28/qrPDKJoHIx7/O
	 3C1EEAnR4s0BMmEl5iUmAlYf23ZfE3R2HsBAqF02G9SVEkeQW7YtBrlBQJsyRp29G4+d7
	 l0fv1w3oZ4v23uPhG58Dm+m3SBefAnHCHx9aaT0MmXtd4FuQptEZXBQrjM2xCeAA5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFi8FIxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E76606A33A;
	Wed, 16 Dec 2026 20:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFi8FIxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA70D1F00936;
	Wed, 16 Dec 2026 20:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454362;
	bh=rboIGC8wRr3wc9zkUkMqh6yke/7A4MKPukVo878v6ac=;
	h=From:To:Cc:Subject:Date;
	b=cFi8FIxuzuzQZUqdeZHa9X2tGEiA53JnEq8bPkolPCTpyQMj59DW1xbPo0OCAKANO
	 wfCTGlJ5KDaJ3dWo6QQTxfLa0Q8AdQ1kULcfyztceS9Mri0tuVvyF+PCP/FXPS4I9n
	 TSvaz7oYXPpKOQkHxtMddRkL8lgAKPkcQZcS2SQ7cRH7IT6JkppHykHCKePcimjuI+
	 e8cdluRNngk/KUUvDqMIelf+vR+B4ikr9Nr51QGWq0uDVdr4yZaEe/rHeOiZogqRZ9
	 qbdv8lY8hgJDie9ZKWcpWj6ZUC8VeQBCyKZtFRnCJLbEPC2f0z9w0dLm/X1tRwuxxg
	 4WrcoggxU/xsg==
From: PJ Waskiewicz <ppwaskie@kernel.org>
To: linux-cxl@vger.kernel.org,
	dave.jiang@intel.com,
	jic23@kernel.org
Cc: dave@stgolabs.net,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	benjamin.cheatham@amd.com,
	icheng@nvidia.com,
	alejandro.lucero-palau@amd.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/6] cxl: Add explicit release for Type-2 provider regions
Date: Wed, 16 Dec 2026 12:52:28 -0800
Message-ID: <20261216205237.499403-1-ppwaskie@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Accelerators such as FPGAs sometimes need a reset or reprogramming to
load new application logic or firmware. To do that without rebooting
the host, the provider needs to stop CXL.mem decoding before the
device disconnects. Driver unbind alone does not confirm this.

Add a checked release operation for a quiesced Type-2 provider's
firmware-adopted or software-created RAM region. It leaves the memdev,
root window and DPA pool registered. The scope is a single-target
region on a direct host-to-endpoint path.

Track ownership before publishing the region. Provider ownership blocks
userspace reconfiguration and deletion; it does not override a fixed
firmware window or a hardware decoder lock. Release waits for COMMIT and
COMMITTED to clear on both decoders before freeing HPA or DPA. Partial
commits use the same checked rollback. If decommit cannot be confirmed,
retain the reservations. Forced removal is outside this contract.

This series follows Richard Cheng's Type-2 RAM region creation RFC v2:

https://lore.kernel.org/linux-cxl/20261007090540.43817-1-icheng@nvidia.com/

The first patch in the series is a throw-away to allow the RFC v2 patches
this builds on to compile after rebasing the tree to cxl/next.

The cxl/next replay uses a separate decoder capability rename after the
RFC. It passed 322 Type-2 and 15 Type-3 checks in a KASAN+lockdep guest.

Tested from this RFC, a Type-2 FPGA with an out-of-tree provider driver
on Intel Granite Rapids completed release, PCI removal, reprogramming,
rescan, and fresh region creation on one Linux boot.

Selected readbacks:

  Checkpoint              State     Host CTRL  EP CTRL    Regions DPA used
  Firmware adoption       ADOPTED   0x00000600 0x00000600       1   1 GiB
  Release adopted         EMPTY     0x00000000 0x00000000       0   0 GiB
  Create                  SOFTWARE  0x00000600 0x00000600       1   1 GiB
  Release before remove   EMPTY     0x00000000 0x00000000       0   0 GiB
  Rebind after rescan     EMPTY     0x00000000 0x00000000       0   0 GiB
  Create after rebind     SOFTWARE  0x00000600 0x00000600       1   1 GiB

Pruned CXL device tree (-> denotes a decoder's region association):

  Adopted / recreated                  Released / rebound EMPTY
  root0                                root0
  |-- decoder0.6 (root window)         |-- decoder0.6 (root window)
  |   `-- region6                      `-- port3
  `-- port3                                |-- decoder3.0
      |-- decoder3.0 -> region6            `-- endpoint5
      `-- endpoint5                            `-- decoder5.0
          `-- decoder5.0 -> region6

Physical address ranges:

  Root window HPA:  0xc4000000000-0xc403fffffff  (1 GiB)
  Region HPA:       0xc4000000000-0xc403fffffff  (1 GiB)
  mem0 RAM DPA:     0x00000000-0xffffffff       (4 GiB pool)
  Region DPA:       0x00000000-0x3fffffff       (1 GiB)

Release removed the child HPA reservation and DPA allocation, not the
root window or the bound memdev's DPA pool. After rebind, a fresh create
reused the same addresses and Linux region ID. This was a control-plane
test; no CXL.mem data traffic was exercised.
