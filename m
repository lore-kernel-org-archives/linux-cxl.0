Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366377;
	b=Aj/Q5rTW1mWr7TQUAV95bnO6hd1VKLVxfzfffHDdWyPPQ+QvaoCgM9PfK1OIS1D3uxiv
	 xPKd5HEr5w3e7cSdL0dlBE9jYC2i2PFSqwqnwMcxv1QMvheFeSBUDGi5v9h58QRwGH6vt
	 xB3oteRRno4JOCAXDWiCeCdwes2aA4i59Wrugb1gVTceZ9a77YSjhyPP7CsNTXcBDlkHB
	 O+KSpVsMdQStop9wbhXjGZQmIoiG1CMizMe3NwJOXqOqU9Ya9JODX9T7pB/azz1O9NJj3
	 vEbs/fKISftD9v10ifcOEw6I9G6BfaCnelv8V3tPAXw2r1gYeiZ0lrz3GJ9DStNammQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QQzLdbtD0fvo/OyEF69O6Unff9D8kFDIlY/iugGwmvA=;
	b=X7R4rAj4nCtTtdbXx6/3OWDjzqWvqk2WkdZQIGqJJNjlHjSwW7lm+0aAWILlKz1lVCdl
	 5EjG3EAjavxauuedoqyYp4/RFVXHxLGWSRayMXx2uWmoSyML6hfUKhS31ZHtwqXsissvR
	 cU9Hc3a1QVGab5l/H/VIXhHaKXsFa8iHPWzp01XfaLaOVnvQIk6zwh/1ouuJyL0wC+0qf
	 lJfUi3ucjZ/+3W+/J2YE3kU2qLNzPxhqG3snUEB9te81VTk+pz8K1V4AbI+jozSCAyt4X
	 7oGWzLEBIb4/R9QtrgckgSaSdDtc7GGlsEAklrD5BPRMqAmwJHjawVRc4pu2aEReWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ewGqU+GV;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA8606A339
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CA8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ewGqU+GV
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92110499585so9669076d6.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366375; x=1797971175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQzLdbtD0fvo/OyEF69O6Unff9D8kFDIlY/iugGwmvA=;
        b=ewGqU+GVTYFd5Ikrx/8s7ajRTI9sCUHO7l6Ye3XItxka3yw0HDqMxMWwfkZaMGh5/w
         7nsowDJCS/Yy26aC+Vn6FyxUw44TKCr67Yk4T4e4QY3N1jSg0nUfK/VoKjWz4JO1oB5R
         vrF5whggSTstSpS7a4vW7xXvFimK3+V+JYj5L8fId7va1MId4GFNaezVMcAEMUp7Fxji
         5gGgpMHKVLLTr0i2FX+5LdWdCs05/GgZkHjFat4rINgg4SWbYIXNqpcYdmf02+NhojLv
         kUANAb2jVNuGvHzioAx5IfEh8MrYpZgRTJv30NamC5Y3LHaiZbciNQVSZgyr3QwUXOkh
         5alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366375; x=1797971175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQzLdbtD0fvo/OyEF69O6Unff9D8kFDIlY/iugGwmvA=;
        b=jNoz5Oxl402IHl1pLqE+MZI8LzfYTxHPuaihaUQApBeq6NEj80zoO7FJOR0ttd2hNz
         8hlgdUgJ3Fsp6HkRnSq6qSwL83KzYZpZWBCYTIowau74IKtil8yF2/GlWiCYr8ta63tO
         pnId50E8eEe1mC9Q97vVprK+XL9jgrt3Um+lu76gpCx69D6uRFu16Nc/fJKaG+bYqJ5Z
         UbZ6Rgqq+bmAof9NpBjlsDyIysJRKnk3Gv3vfbLJ9XTFBLgTKEygUFbAEGgCB3/T3qmR
         fhJU+87u6jJf0dyj5J1sgZFPWV7oXmo4c84fy9g8d1vh0QrWOAFoAYsZlaqSue7eaYAI
         l9TA==
X-Forwarded-Encrypted: i=1; AL+hErFIm5Usn/bRiBWluXv989Ga8MXVukVKq1opcf42MwbM6nQnuGABKAtgXqEprDbnm1/3HrLjRj9d4n4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd9o2bi4/mqn/C9DPrYX+WR7qtmTpNuq0gY/wGLW4be/dsj4R2
	itoU+MfUw5HhbpbjcaL6hP/ZFGhKNe4RBgI56kUxK8D7M+xPhy4OQ9HXvrS2JFM/ePw=
X-Gm-Gg: AZFdTZenU7H+Q1MNZ8in3LJ09FeAT+zv+BFD92NYwlo1YCgVYY29+JTg8AJFeRHeyRt
	EP+gFAzUniLYwUqfT0sV6hBbnii8dPsdE9FX62xWlUdbLB2vFIypZjRzoau4zmYvPBQ/uqDtZk0
	yZXWAHKhIH98DEsDYWr3DBorTgQpzs4V5nL/bxznZ8dNjItmE9sTd5xP3JWluAMP3aKajYKdS1v
	qbfOQ3VUELsZg70cdpzdZtWPcPMGno6GiKyu54pqVTIsSiBUEtfuJlUdTlwgh58vTG+pLcw28Ej
	DSzbwCG+87o/dsqNvaCzAN//L8nUWc9Yv0HlFs3RzCqFG9hzHjK8/6P4U9eUHdKNAhxmHH5rMXo
	BSLkbBAL86kcaIXKANaXoob7r/AbwNVvLd7vBJ5gX3UoWEzKolQigfDkTRrkGOaeHICM6/zFldl
	azZqt31yQynLNFBto61Y1xRNF+IEL3t7r3Kldbb1Sv8B0YFMfvD6p4lMlHyjTXnYxBUPPT39NgV
	nZ+A+9Iftb27E5Xj+NmcGrpdoTGLcfzH07OwEYAw30b1RL6wKMqGBjIPLuw0SoZW8arq7KVBsro
	t1qSUd4CI/UBk7S2JtXkm95yzVn72BzEFUTi8uGVmz5W2HocOX03EHamuJwfk5ep4qy7EWl08gu
	KVsQ7lA==
X-Received: by 2002:a05:6214:21e9:b0:921:dd0e:2ca4 with SMTP id 6a1803df08f44-924358f62e7mr7391256d6.36.1797366375597;
        Tue, 15 Dec 2026 12:26:15 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:15 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:53 -0500
Subject: [ndctl PATCH v2 7/7] test/daxctl-devices.sh: cover dax kmem
 whole-device hotplug state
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-7-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Add a case, run after the existing ones, that walks a system-ram
device through daxX.Y/state: online-memory from 'offline' and from
'unplugged', unplug-memory, and the stale states that per-block changes
leave behind:

- offline-memory leaves 'online_movable' in daxX.Y/state, 'daxctl list'
  reports 'inconsistent', and online-memory then onlines per-block
- a block offlined out-of-band is unplugged with the rest, and the
  unplugged device then converts to devdax
- with every block offlined out-of-band, 'reconfigure-device -m devdax'
  without --force succeeds and the blocks are removed

Memory block state and presence are read from /sys/devices/system/memory
for the blocks covering the device's resource and size, rather than
through libdaxctl. The case is skipped on kernels older than 7.3, which
added daxX.Y/state; on newer kernels a missing attribute fails the test.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 test/daxctl-devices.sh | 119 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/test/daxctl-devices.sh b/test/daxctl-devices.sh
index 659428d..e2043e1 100755
--- a/test/daxctl-devices.sh
+++ b/test/daxctl-devices.sh
@@ -67,6 +67,57 @@ daxctl_get_mode()
 	"$DAXCTL" list -d "$1" | jq -er '.[].mode'
 }
 
+daxctl_get_hotplug_state()
+{
+	"$DAXCTL" list -d "$1" | jq -er '.[].hotplug_state'
+}
+
+# print the first and last memory block index of a dax device's range
+dax_memblock_range()
+{
+	local dev="/sys/bus/dax/devices/$1"
+	local bs start size
+
+	bs=$((0x$(cat /sys/devices/system/memory/block_size_bytes)))
+	start=$(($(cat "$dev/resource")))
+	size=$(cat "$dev/size")
+	echo "$(((start + bs - 1) / bs)) $(((start + size) / bs - 1))"
+}
+
+# check the device's memory blocks in sysfs, independent of libdaxctl
+# $2: 'online', 'offline' or 'removed'
+check_memblocks()
+{
+	local first last i blk
+
+	read -r first last <<< "$(dax_memblock_range "$1")"
+	(( first <= last ))
+	for ((i = first; i <= last; i++)); do
+		blk="/sys/devices/system/memory/memory$i"
+		if [[ $2 == "removed" ]]; then
+			[[ ! -e $blk ]]
+		else
+			[[ $(cat "$blk/state") == "$2" ]]
+		fi
+	done
+}
+
+offline_memblocks()
+{
+	local first last i
+
+	read -r first last <<< "$(dax_memblock_range "$1")"
+	for ((i = first; i <= last; i++)); do
+		echo offline > "/sys/devices/system/memory/memory$i/state"
+	done
+}
+
+check_hotplug_state()
+{
+	[[ $(cat "/sys/bus/dax/devices/$1/state") == "$2" ]]
+	[[ $(daxctl_get_hotplug_state "$1") == "$2" ]]
+}
+
 set_online_policy()
 {
 	echo "online" > /sys/devices/system/memory/auto_online_blocks
@@ -138,9 +189,77 @@ daxctl_test()
 	restore_online_policy
 }
 
+daxctl_test_hotplug_state()
+{
+	local daxdev first last
+
+	daxdev=$(daxctl_get_dev "$testdev")
+	test -n "$daxdev"
+
+	save_online_policy
+	unset_online_policy
+	"$DAXCTL" reconfigure-device -N -m system-ram "$daxdev"
+	if [[ ! -f /sys/bus/dax/devices/$daxdev/state ]]; then
+		echo "$daxdev: missing state attribute, kmem lacks atomic hotplug"
+		return 1
+	fi
+	check_hotplug_state "$daxdev" "offline"
+
+	# offline -> unplugged -> online_movable
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	check_hotplug_state "$daxdev" "online_movable"
+
+	"$DAXCTL" unplug-memory "$daxdev"
+	check_memblocks "$daxdev" "removed"
+	check_hotplug_state "$daxdev" "unplugged"
+
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	check_hotplug_state "$daxdev" "online_movable"
+
+	# offline-memory leaves the blocks present, so state goes stale
+	"$DAXCTL" offline-memory "$daxdev"
+	check_memblocks "$daxdev" "offline"
+	[[ $(cat "/sys/bus/dax/devices/$daxdev/state") == "online_movable" ]]
+	[[ $(daxctl_get_hotplug_state "$daxdev") == "inconsistent" ]]
+
+	# stale 'online_movable' with all blocks offline: onlined per-block
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	check_hotplug_state "$daxdev" "online_movable"
+
+	# one block offlined out-of-band, then unplugged with the rest
+	read -r first last <<< "$(dax_memblock_range "$daxdev")"
+	echo offline > "/sys/devices/system/memory/memory$first/state"
+	[[ $(daxctl_get_hotplug_state "$daxdev") == "inconsistent" ]]
+	"$DAXCTL" unplug-memory "$daxdev"
+	check_memblocks "$daxdev" "removed"
+	check_hotplug_state "$daxdev" "unplugged"
+
+	# an unplugged device converts to devdax
+	"$DAXCTL" reconfigure-device -m devdax "$daxdev"
+	[[ $(daxctl_get_mode "$daxdev") == "devdax" ]]
+	check_memblocks "$daxdev" "removed"
+
+	# all blocks offlined out-of-band, then converted without --force
+	"$DAXCTL" reconfigure-device -N -m system-ram "$daxdev"
+	check_hotplug_state "$daxdev" "offline"
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	offline_memblocks "$daxdev"
+	"$DAXCTL" reconfigure-device -m devdax "$daxdev"
+	[[ $(daxctl_get_mode "$daxdev") == "devdax" ]]
+	check_memblocks "$daxdev" "removed"
+
+	restore_online_policy
+}
+
 find_testdev
 setup_dev
 rc=1
 daxctl_test
+check_min_kver "7.3" || { reset_dev; do_skip "may lack dax kmem hotplug state"; }
+daxctl_test_hotplug_state
 reset_dev
 exit 0

-- 
2.56.1

