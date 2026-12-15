Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366376;
	b=o76R2gbqnlxnq97K3kb6HXx2mbkwFcLzRQu/sOyDblFNZZo7buldU/j1GF5kxNy78GOe
	 c+tQx/Ge2mbVfEvNy89nyQxUC2BEWQaOylEKvIXW4UYo939h5g+dBX5xjAeCNP24g8NlJ
	 WjXbMClT9O91drhdxMxULMgApd82cin1bwY7NmNys3KI5Yr912wb2tNEKbd/UIa0PCWQk
	 mJ7xUQgT9RrlsTEgoqIY6PcmCGs7zH2obQsjP8AzeoTSs/Hp9kuSCbkQSuqoeecvKQsYK
	 f69GoW5qSIBkb7ZiBzis49JlwejdkImo9IqxVR4idppVkDPbwQ3DBPq+PhoHrwK3nzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TlNX3D2pNHiZo2/SRqRf7xlD+olfZJoS0eQHNKd2s9k=;
	b=FaAdC0W23cHgdtdro0bA2xXS/5H3Hh9pchJydrTNQ2EvNIB9dIxTUA/wZzJpktiETgRz
	 JYzEsj9xLv/aMvYlS/MGbt471wFr9JRg6MV0E5lsyV3Izdc6FgBylbY8Pv1jYS9tjas/J
	 XbZyTkQ1FiDoUwiU9+XWbBtwur1rstGkW/uo3dB1lJcm3NAtDXBEBA6BsexG0QFjJvu1G
	 bz/4i1ssXBkTkHgGXAfUu6yKIRWQH33Wc39AG17VHpGM9+xQ2J2MR/ikJtnZ+WV+Syg3H
	 rOTjV0IMu59hejRdFEIC1rJ9XtbFhgtdWKYzVe43qE6FDWucRxG/RlPy8/dSf+UZdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=STpfsSQW;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14200606A324
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14200606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=STpfsSQW
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9215934a14cso10585446d6.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366375; x=1797971175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlNX3D2pNHiZo2/SRqRf7xlD+olfZJoS0eQHNKd2s9k=;
        b=STpfsSQWtv+m3LHBVUszX0kJQw1LlIPUysQC+I6GZ5DC77zHs7YbErem/LnW4GfgCa
         cVklm9ERV4/F1zD3aQvUce/QfDr+BDwVaFPGW/rgqpXzJ1uMUT+tEJ92nn3N6ReJmOF1
         9PDPyGA1W77ucZP/I6fcTMfIiwF15xGKpVIvcJXyiux0F2wYFSUuo+6LH1v/9QLHld2S
         05gMk7MDxCC9b/AT7UD1/5CRaOzEuUG4mo+1QHhqP4DKqj4Jsfj0RsehTL8k1kEMV0P1
         sclK/01Q+MDjrDUqC5RRujsuNYJhXWNUBv1i0OmLXI8e8uVYXs8N55S4MNwCxuoRzNiU
         XYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366375; x=1797971175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TlNX3D2pNHiZo2/SRqRf7xlD+olfZJoS0eQHNKd2s9k=;
        b=AcwGd64EdSlWWNohpuP8PHhxjVAM6NA2vaJK0cfHynqlvwW0JfNpN0uTOYI0B+Wn7w
         Q/Z+G9P4Wa7p+tDqkpB1kE58WwtqDzi+Wbp1JoZG4BN/jBdGw9bFKoNDZIs6M9MB/zOH
         8KQmgvR7vxN/OVKHrBqEYPjOyI0dNMfGykd0qGo1giC7ttWVrB6mtnvIEAKj4AOK5Se1
         lE1Do/blPJSMcBCOCvIpMchrs5XkvdIiTZDUpl7h/R4eGgZQ+I4lsYXL+5WhhLMPJ7AB
         j+FcmVE23AAyF5SAyMjjoTlryL/P9iK99HyI5PyXUr+hq6zzMohjbFzHmTa6pUHnRiRV
         24qw==
X-Forwarded-Encrypted: i=1; AL+hErFp0mtsKuvk4VQ6yHX9m54KDNGV3Qefu2SLov90b1A3JiEN5/El144sNz+42VFJV2HV51HBu496VMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUc47ifLZYqcxF5sVDoYZsinoeeV3kD0arNyGTIGLCwAzVEvI3
	6BVeGbPaGZzZPr5JzMr2+YV0FAWVES7/s7LCCtYEXMfl2/Ceag/lmjxp/D8CBmGOQxU=
X-Gm-Gg: AZFdTZeZSI3crl57EWya4GFfcCi0dttk+yv/wc1wrs//nNWJNyjvbZhLOR8hD9SEuMO
	dRGLgAXC5uH401vy2LdSOkfZVrIgRCadzol4KCpVdC5/reUOGPl+GmFpuBJ1w5ZAAIXGoZhFRlW
	J7/VEm8m9lV249OIA81s807R0j+ff1p/QDwYb9Oeo0/isnxLMVpxQKgvsgY7Tc+lfCOmwZSFLWM
	GdJgPfsHfTyn0f3itf93RYCDHm/aqGEH0Ia7Q2vwh3KdtAlaXNyFJZtXzaWBQjJQJ6C1ww5/4Wh
	ON5G0hiy1KiT7/07HK2m2Dx0fTocwnCMtFz6JkmFzCg9I/5aJw/frhFNwZtLw9n3ZVxyaFs420S
	YBkcxg/P6yk8re84M8N4CEEgplDJyPM9/hl4/uK7/JxeVkOTNlvBQLxjxZ1ehrwaecQMr8nle/E
	Bw/jqol4F4P7jpNSamVu5KpgPctN5t+c+Rn9kDavdb16bu+/EQ9tdQwuUocYsP8MCx+D2l66KSD
	f9pfXydg+X1H5gZTp62qzA9Jr9N3v/31SlZbtEG0l5QD+WJzN1sanFDaSIKZEcoGiGKeEagzQRi
	dc7RVFoffstxr4kYWFoU2z4KioV10cSL5LoleNeFQFk1Y8AKqbDFF1c3zkk8hEdFrOXivreF+4W
	5n1knIN8=
X-Received: by 2002:ad4:5f4d:0:b0:923:cd59:f39 with SMTP id 6a1803df08f44-9243683af84mr2603166d6.51.1797366375076;
        Tue, 15 Dec 2026 12:26:15 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:52 -0500
Subject: [ndctl PATCH v2 6/7] Documentation: describe atomic whole-device
 hotplug in daxctl man pages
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-6-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Document how online-memory and reconfigure-device use daxX.Y/state
where available: a block that another agent onlines between daxctl's
check and its unplug is offlined by the unplug, and a device whose
memory cannot be added back is left unplugged. Point offline-memory at
unplug-memory, describe 'hotplug_state' in daxctl-list, and add it to
the sample output in daxctl-list and cxl-list.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/cxl/cxl-list.txt                     |  3 ++-
 Documentation/daxctl/daxctl-list.txt               | 24 ++++++++++++++++++++++
 Documentation/daxctl/daxctl-offline-memory.txt     |  7 ++++++-
 Documentation/daxctl/daxctl-online-memory.txt      | 12 ++++++++++-
 Documentation/daxctl/daxctl-reconfigure-device.txt | 10 +++++++++
 5 files changed, 53 insertions(+), 3 deletions(-)

diff --git a/Documentation/cxl/cxl-list.txt b/Documentation/cxl/cxl-list.txt
index 193860b..281a236 100644
--- a/Documentation/cxl/cxl-list.txt
+++ b/Documentation/cxl/cxl-list.txt
@@ -419,7 +419,8 @@ OPTIONS
         "align":2097152,
         "mode":"system-ram",
         "online_memblocks":0,
-        "total_memblocks":4
+        "total_memblocks":4,
+        "hotplug_state":"offline"
       }
     ]
   }
diff --git a/Documentation/daxctl/daxctl-list.txt b/Documentation/daxctl/daxctl-list.txt
index 5a6a98e..a7527e5 100644
--- a/Documentation/daxctl/daxctl-list.txt
+++ b/Documentation/daxctl/daxctl-list.txt
@@ -22,6 +22,12 @@ list' with no options is equivalent to:
 [verse]
 daxctl list --devices
 
+On kernels that support atomic whole-device hotplug, 'hotplug_state'
+reports /sys/bus/dax/devices/daxX.Y/state for system-ram devices
+('unplugged', 'offline', 'online', 'online_kernel' or 'online_movable'),
+or 'inconsistent' if the device's memory blocks disagree with it (e.g.
+after blocks were onlined or offlined individually).
+
 EXAMPLE
 -------
 ----
@@ -38,6 +44,24 @@ EXAMPLE
 }
 ----
 
+A system-ram device on a kernel with atomic whole-device hotplug:
+----
+# daxctl list --dev=dax0.0
+[
+  {
+    "chardev":"dax0.0",
+    "size":4225761280,
+    "target_node":1,
+    "align":2097152,
+    "mode":"system-ram",
+    "online_memblocks":31,
+    "total_memblocks":31,
+    "movable":true,
+    "hotplug_state":"online_movable"
+  }
+]
+----
+
 OPTIONS
 -------
 -r::
diff --git a/Documentation/daxctl/daxctl-offline-memory.txt b/Documentation/daxctl/daxctl-offline-memory.txt
index ba06287..caef0f2 100644
--- a/Documentation/daxctl/daxctl-offline-memory.txt
+++ b/Documentation/daxctl/daxctl-offline-memory.txt
@@ -41,6 +41,11 @@ to the system-ram mode. If one or more blocks are already offline, attempt to
 offline the remaining blocks. If all blocks were already offline, print a
 message and return success without actually doing anything.
 
+The offlined blocks remain present, and another agent (udev rules,
+/sys/devices/system/memory/auto_online_blocks) may online them again.
+To offline and remove the memory in one operation, see
+'daxctl-unplug-memory'.
+
 This is complementary to the 'daxctl-online-memory' command, and may be used
 when it is wished to offline the memory sections, but not convert the device
 back to 'devdax' mode.
@@ -69,4 +74,4 @@ include::../copyright.txt[]
 
 SEE ALSO
 --------
-linkdaxctl:daxctl-reconfigure-device[1],daxctl-online-memory[1]
+linkdaxctl:daxctl-reconfigure-device[1],daxctl-online-memory[1],daxctl-unplug-memory[1]
diff --git a/Documentation/daxctl/daxctl-online-memory.txt b/Documentation/daxctl/daxctl-online-memory.txt
index 08b45cc..d937941 100644
--- a/Documentation/daxctl/daxctl-online-memory.txt
+++ b/Documentation/daxctl/daxctl-online-memory.txt
@@ -48,6 +48,16 @@ Online the memory sections associated with a device that has been converted
 to the system-ram mode. If one or more blocks are already online, print a
 message about them, and attempt to online the remaining blocks.
 
+If the kernel supports atomic whole-device hotplug
+(/sys/bus/dax/devices/daxX.Y/state), a device with no memory online is
+onlined as a whole rather than block by block. An 'unplugged' device
+(see 'daxctl-unplug-memory') is added back and onlined in one operation.
+A device whose blocks are present but offline is unplugged first and
+then added back. If another agent onlines a block between daxctl's
+check and that unplug, the unplug offlines it again. If adding the
+memory back fails, the device is left unplugged; run
+'daxctl-online-memory' again to retry.
+
 This is complementary to the 'daxctl-reconfigure-device' command, when used with
 the '--no-online' option to skip onlining memory sections immediately after the
 reconfigure. In these scenarios, the memory can be onlined at a later time using
@@ -79,4 +89,4 @@ include::../copyright.txt[]
 
 SEE ALSO
 --------
-linkdaxctl:daxctl-reconfigure-device[1],daxctl-offline-memory[1]
+linkdaxctl:daxctl-reconfigure-device[1],daxctl-offline-memory[1],daxctl-unplug-memory[1]
diff --git a/Documentation/daxctl/daxctl-reconfigure-device.txt b/Documentation/daxctl/daxctl-reconfigure-device.txt
index 9c3922d..1820372 100644
--- a/Documentation/daxctl/daxctl-reconfigure-device.txt
+++ b/Documentation/daxctl/daxctl-reconfigure-device.txt
@@ -54,6 +54,16 @@ In case daxctl detects that there is a kernel policy to auto-online blocks
 (via /sys/devices/system/memory/auto_online_blocks), then reconfiguring to
 system-ram will result in a failure. This can be overridden with '--force'.
 
+On kernels with atomic whole-device hotplug
+(/sys/bus/dax/devices/daxX.Y/state), onlining follows
+'daxctl-online-memory': the memory that the kernel added offline is
+unplugged and added back online in one operation. Converting a
+system-ram device back to 'devdax' unplugs its memory (see
+'daxctl-unplug-memory') before the device is disabled, so no other
+agent can online a block in between. Without '--force' this is only
+done when no block is online; a block onlined by another agent after
+that check is offlined and removed with the rest.
+
 
 THEORY OF OPERATION
 -------------------

-- 
2.56.1

