Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366373;
	b=D7rW1A8E73E0ts0Lq3ulkaKIq+GOtW1LKX7EROnpUXID5viKWDjOsc5LXb5irOQZ1a1v
	 H+BX7EIKXmwCfDwtJW2YFxZbFnLR6J7+6AtkWvDU4Ext2wReJWOBPW/UHzwmgwcbiu7WU
	 s5liukRuIz651XLf8QfCaRXkJM3Zzfv1dQbnSlbV90rZcJKXJINKS6Np3IEnUNCCNJeTh
	 C0HaYGSvn+YN/CqpwDgDSZZn9ojrhir0t9u0NT+VbJgDORgvW02Yl5e1OcoGKVdxDZr8O
	 pOc8bvSCHgrqZ0qzspfbf1WQtJCewEP0ucODrKCg+aqu1CJudXSCfOD3bTxPdovYqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=QJMah3IsnOAlRgK8xoN0pFL14h1EO1YqnBw+0kM4ETY=;
	b=SvAx1t0MKNmvcC/WFqHrtnvz7Ryb5uOTBvyase+9vSEhGy4uTeMXG7wOXMF/Ek5PjZGo
	 lJ3hcmo/XDnDv3xVdG+/Wwkm9WuSjHOhdp/Yg8zKq7+eL6Sm0BH6vM21KSp/pvsv9Dqay
	 pg07cdj9pcoT1VlnMjrpRIK+bh8vPA3PP03QM+Qb6DirV5FXXIyvcU2A14aV/pupGFjF4
	 jG+aGx7L+HuLFLssH+XzvqiMkHUEHmLBu37fH8zki55M6oF9aHw1wuQzhK6mL4VhOX6/b
	 dA7qMn0p/HV7anz/MXlHYq4YIg5u7gw71AkNj96rKQaDF5qnB54n3JG+xKUKGLHubNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nzxD4b1D;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4AB606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nzxD4b1D
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92123971d1bso9631396d6.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366372; x=1797971172; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QJMah3IsnOAlRgK8xoN0pFL14h1EO1YqnBw+0kM4ETY=;
        b=nzxD4b1De2EJ5RkohHgav/4GuqwJzcEoq48/WxPD+rven1yCY54UYO+hRpyXakpWII
         Oz2TOikq+YTwySxvFTzlk3R95/Aljq1jkgP6IOI8HlosYTqah0jt0q7eMcrFLHLhbIc/
         s4YjSFKVdhrfHW7qb8J7PX+gvroefyrXGFlJ1dP5vYOkDtnWFJpoIWAjMu1Mxy8ZH9dW
         bW9NNhOWX3nvrhbwxzmkvvUgocVilExiOGrDHK8W+TELQTlzcNdnv7ScvxT8XVn0A1nz
         nsAddkMyDOImIC6SawrTiQaTZJfvVQh/emIeWPBXDbp3FRIARM9ugOf9x+JF4X7oNFlO
         HaVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366372; x=1797971172;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QJMah3IsnOAlRgK8xoN0pFL14h1EO1YqnBw+0kM4ETY=;
        b=APUDdH4YrGtV9LIBRuHCumehWMKZ1SidwS8hzc+YUx1q8DWUl98vxJ/bm9nRWhekOR
         UtQR/MhUfahPiOF1pLUUsloFdPA/sTk4lX9u2tLpJe7nbUnpreQqR8hIuq8uU2iUYCks
         r+W8f4+iATX6Gqg9JahoD3V43am+nVRfU+AH2uP98iYo/K0Jl3eWpdoMCplQHAhRzsZt
         4GCle0OkdnzAiOrcvQdChMQnXNzZwE6fZC7i+6LAR/exKzq2v8PLsxteVx1ZaBscedQ2
         0525xW/9RNRus2UdquOunNrhGzc7DuR4zCgkivC29reG+GDwtvTqOweKIhHUx7M67Wyx
         5Nxg==
X-Forwarded-Encrypted: i=1; AL+hErHDFGSimdxS60Z1u2rrMmsyVZkmFW/n0FIg7y8j+gvCmKPnvF9xOKBrUlKNnx42UHpwtkzkmild4WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUfnGwTs60Bmu6PIpTFIq1Ih+F0Gyjvy+UBBgU4ygM6MzW5Th9
	uhFzBSC0DgFzlRmzwSOcSBp7SUkeiFGK4xz4nDErEHO+nltzxV+uZILZh70/xa/H4JE=
X-Gm-Gg: AZFdTZfVRlV18/G6T1Q/IswkA1GHJONxiCWQ/g9G6+T9rSd1PiRrLi7eJxyQNK08dSQ
	gKgfAwgPPf/RIenpcUETfOsEXeP2bhhapN+J+86Z4TldVKHrZ+sPeB0ggPCk6U+Pe+fvYbwJl5w
	TTS6tWB9nvnPeptHUyYc7LuTHIz+cXapzKIPoLuBtzLd51KS0coVe6u+SQKvMBS1Z+y78oWxhFt
	yWP6eAfIdO140NW0q/TbwDquSzvyOdwjVT9ML4vFNw+iDYc9tgc0CjTiOClk/Paa1Ua0RfTKiqQ
	v6c6M+kS2Ds4qNhE/YxJ62qjs86n2syE63NaBVEadnxFKZR8BpCbbDMDd7hX7tBwkHp24afzmhY
	DTu93K2GCPq7aLBwA90zKQqjhHQPitcjTmkkv+d1KFiHFSoHmBZ6DGyWAbK3QZ8tCB+LunOOtQv
	A/tMzbCOGCMwkZvAAhC/25hd/FpCKWIrxuU/rHbbxCx2jzLAWn2lmMyDjx3LJYENPjFBf8EQUTF
	/vnrmNT9NeIbSBPuHsbMTaD/RKscjjaDvQCznKwa867J2cea0Ddh9z4cbpHWImjCNVY2ceuEQxt
	ef+L6crIioTHFbF43XYuoEi5DnybkhX/di1yuHNC8JgmclVbSESBeFJ7rC/3LNq7pNM4XiwkvbF
	3y2Qt2Q==
X-Received: by 2002:a05:6214:5909:b0:923:b677:d3b8 with SMTP id 6a1803df08f44-924358bcafemr7632386d6.25.1797366371978;
        Tue, 15 Dec 2026 12:26:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:11 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Subject: [ndctl PATCH v2 0/7] daxctl: use dax kmem atomic whole-device
 hotplug
Date: Tue, 15 Dec 2026 15:25:46 -0500
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/0WOsQ6CMBRFf6V5s4/QUtAwaVwcHdyMQ22fUgVq2
 oIYwr8bZHC6N/cM544QyFsKULIRPPU2WNdCycSKga5Ueye0BkoGIhUFFzxHowYda+wCzRWfDTW
 oomusxnflakJDvdWEqVlLTibjmzyFFYOXp5sdfqYztEbHel6Pu9P+AJeFh+76IB1n3cxu3jUYK
 0/q/yDlheBSyE0iZSbkGjneXef9Z7tE0lKEafoCojSOt9cAAAA=
X-Change-ID: 20261215-daxctl-use-dax-kmem-atomic-whole-device-0d741ed31850
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Use Linux 7.3's dax_kmem daxX.Y/state interface (2a6f2aef1126) to
plug and online or unplug a whole device atomically. This avoids
racing udev or kernel auto-online block by block, especially between
offlining memory and unbinding kmem.

Use the interface in online-memory and when reconfiguring to devdax.
Keep offline-memory's existing behavior: it leaves the blocks present.
Use the new unplug-memory command to offline and remove them together.

On older kernels, existing commands keep their per-block paths.

'daxctl list' now reports 'hotplug_state' when the kernel exposes
it, or 'inconsistent' when the blocks disagree.

Onlining a device that kmem added offline requires an unplug and
re-add. If the re-add fails, retry online-memory to recover. On a
multi-range device, kernel success does not guarantee every range
was added.

Passed test/daxctl-devices.sh on a QEMU NVDIMM guest (Linux 7.4-rc7).
Also verified that atomic --no-movable writes 'online_kernel' and
that per-block fallback rejects a mixed-zone result. In earlier v2
testing with the attribute removed, the original cases passed and the
new case failed as expected, or skipped with a pre-7.3 version override.

This series applies on top of the three libdaxctl zone fixes:
https://lore.kernel.org/linux-cxl/20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net/

v1: https://lore.kernel.org/r/20261016214248.443247-1-gourry@gourry.net/

Changes in v2:
- 0/7: rebased on top of other --no-movable fixes 
- 2/7: Write 'online_kernel' for --no-movable so auto-movable cannot
  choose ZONE_MOVABLE (Alison, v1 2/6).
- 3/7: Replace v1's offline-memory behavior change with unplug-memory
  so existing scripts still leave blocks present (Alison).
- 4/7: Unplug before unbinding kmem in reconfigure-device to close
  the teardown race without script changes.
- 6/7: Document the check-before-unplug race window and failed re-add;
  show hotplug_state in list examples (Alison).
- 7/7: Run the new case last, require state on 7.3+, and exercise stale
  states; check block removal in sysfs (Alison).

---
Gregory Price (7):
      libdaxctl: add dax kmem atomic hotplug state accessors
      daxctl: online whole-device memory atomically when available
      daxctl: add unplug-memory to offline and remove memory atomically
      daxctl: unplug memory atomically when reconfiguring to devdax
      daxctl: report whole-device hotplug state in 'daxctl list'
      Documentation: describe atomic whole-device hotplug in daxctl man pages
      test/daxctl-devices.sh: cover dax kmem whole-device hotplug state

 Documentation/cxl/cxl-list.txt                     |   3 +-
 Documentation/daxctl/daxctl-list.txt               |  24 +++
 Documentation/daxctl/daxctl-offline-memory.txt     |   7 +-
 Documentation/daxctl/daxctl-online-memory.txt      |  12 +-
 Documentation/daxctl/daxctl-reconfigure-device.txt |  10 +
 Documentation/daxctl/daxctl-unplug-memory.txt      |  76 ++++++++
 Documentation/daxctl/meson.build                   |   1 +
 contrib/ndctl                                      |   2 +
 daxctl/builtin.h                                   |   1 +
 daxctl/daxctl.c                                    |   1 +
 daxctl/device.c                                    | 210 ++++++++++++++++++++-
 daxctl/json.c                                      |  53 +++++-
 daxctl/lib/libdaxctl-private.h                     |   9 +
 daxctl/lib/libdaxctl.c                             |  71 ++++++-
 daxctl/lib/libdaxctl.sym                           |   6 +
 daxctl/libdaxctl.h                                 |  18 ++
 test/daxctl-devices.sh                             | 119 ++++++++++++
 17 files changed, 616 insertions(+), 7 deletions(-)
---
base-commit: 2c408592a373c93be2c111f13db8f160245a0781
change-id: 20261215-daxctl-use-dax-kmem-atomic-whole-device-0d741ed31850

Best regards,
--  
Gregory Price (Meta) <gourry@gourry.net>

