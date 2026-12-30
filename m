Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798617956;
	b=G7LDIyrZIEnpWBINMWqaBTgSL0Um8ATvmAQkW5Y7bfZ4TdsWTEEFQfIAYF8EGTwpAzaS
	 BjysT/8YtBwW5tPTAnj/kFvwGRaakOQUguL/G9hr6aKx9Pep+X4rme7jd/R6fnW6fonOr
	 jg7ivdnuj76/sjCDCaWVOshJuZFX9V80t/yGBTQeIFGTR3vhgJx9knDEvOYR5rhKuYW2N
	 sQQM1355Kd8k4XP1++7RUCLmhDhOGXeuFJ0+BrTDCwas3uAT2BY5th9sEyWPxRrAJgIYh
	 rqFpmmedcLg2jKTbEtz0ZCpxi4q7clXSO82haa8KxtuxmXxpK/LVXMe5484xD0rmrxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617956;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Feedback-ID:X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=vmQJJ6ZNbdKZXV7EBP9D3M4H+bF/xi35XxVfsL00NDM=;
	b=evvzP0DDJeA7e2OR4txG8CeT3Mbv/3yitUI6VZFZmqWaaHgaxqRBi/CqGh8PZDqjS9z9
	 ncjeoSWBwueeSJBpOSIuXtAgSMkhSinLLXTRve1FvZNASxjcLZaHvCFFoPsiepHxG4rdB
	 URNVWKFsojLntMyhCaCsv36xoEMS00YaU3pnofouZ093vpNYeDWk+a0ZWQGBCU8HW8EET
	 hdZu9rXKtGf+MhgcHQ7rWzcsd86sycrfo46yq3z/GpmRxUDp5ig9zGticpIjkf06ezkPe
	 72jA2y5Vn92oRRY7ABJCipeM37ZGVXi4jEE32TJzyP1dSGGinCp4FKDu3Wb7Jobr7mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=RbG68d9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com [165.173.182.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D29606A682;
	Wed, 30 Dec 2026 08:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D29606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=RbG68d9Q
ARC-Seal: i=1; a=rsa-sha256; t=1798617947; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZgufqZk/6WU/4UznOHlqeQsIGENNvhNhQABMzk+nRtjyOegrRRlAg5VocyNnMn1ObihjV2RRF1k8Rf8ejIQILh5FPDyKOrL3HiDVdpnppwcFfXW28NSXgc6slOFMXG5bCzCoxCi2SmhNpCwr3kxByG8hMdM98ARwrCoW3CHA5Zs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798617947; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vmQJJ6ZNbdKZXV7EBP9D3M4H+bF/xi35XxVfsL00NDM=; 
	b=HcGk+zZbCu+/o2+trNVpNw+aSIkuDBDYo2RhZnIKFmvN9rojYmKjlst66sm/zAzOw9vQZFMLbsVhpovtnVfyFwOldhf2CxY9s0Il/JCsvwUSzDX+i7Usv1BGp9cK9fg6ASbzrCEx2lt6OPOhuitfxfiIxBIK6aqAZCbjPGE9kVo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=ming.li@zohomail.com;
	dmarc=pass header.from=<ming.li@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=RbG68d9Qx1QOOBraoTOiYIil12I3YjIB/Z+4NfzexAuahpdhM32VnmTYKbxKIaBrGz9O3kJ1tFm0k8oiZPOSZH8SBfHjjnGmW7PB8zC++Bwj6IdiPQigRewnaGzByhGAyXo89dXUQCMK2aYfNbdef9RiN2JZHj2xDIoyXzc75pg=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=vmQJJ6ZNbdKZXV7EBP9D3M4H+bF/xi35XxVfsL00NDM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798617945532213.79920522365046;
	Wed, 30 Dec 2026 00:05:45 -0800 (PST)
From: Li Ming <ming.li@zohomail.com>
Subject: [PATCH 0/2] cxl: Fix race between port creation and dport probing
Date: Wed, 30 Dec 2026 16:05:21 +0800
Message-Id: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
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
X-B4-Tracking: v=1; b=H4sIAEG7NGsC/yXMQQrCQAwAwK+UnF0wkdriV0SWGqONlHbZpFoo/
 burHucyK5hkFYNTtUKWl5pOYwHuKuC+Gx8S9FYMtKcjIraBlyG6mEebU5qyWxwo2lude7HARF2
 NTcPtoYZypCx3XX7/+fK3zdensH9T2LYPz6ecK4EAAAA=
X-Change-ID: 20261118-cxl_test_supports_l2_switches-c22a5177c835
To: Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, 
 Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Ming <ming.li@zohomail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798617942; l=1946;
 i=ming.li@zohomail.com; s=20260210; h=from:subject:message-id;
 bh=TR8VQG8gNajdoxu9oVgdWp1d4eA7LnMaLrLfx06toUA=;
 b=D3mmkOEuOgYqwvndUqS+k+MFXkGJAUdms1aVCOa9g2V7H9tV2UB6zYHd3n/GNkuwU0ZB0oXi+
 Kev3vpHpv0eA4ZW8/oqoM0e5/ppFo77ap62+R37aE0ghkDXeiP3wx62
X-Developer-Key: i=ming.li@zohomail.com; a=ed25519;
 pk=JfhrdHjyYJMXt47Hy8d/fsqZuhGPD4Z3whV5lTfVvhE=
Feedback-ID: zu0801122776c9f68d767294e7053576cf00008c52a1758c029ae7c96a0e0d21beaf974ae138df87194c354d:ZohoMail
X-Zoho-CM-AccountID: abd763e7b9fa23acf4f42a44f9876d2d993e05abdb9290f9ccb1008c977bf7f0
X-ZohoMailClient: External

A race condition can occur when multiple CXL endpoints trigger port
enumeration concurrently. A newly created CXL port may become visible
in the topology before it is bound to the CXL port driver, causing
concurrent dport probing to fail.

Fix this by holding the parent port lock during dport probing to
serialize it with port creation.(PATCH #1)

Also, extend the cxl/test mock topology with two levels of switches
to cover this scenario.(PATCH #2)

Reproduction:
There are two ways to reproduce the issue.
1. Set up a two-level switch topology in QEMU and repeatedly load and
unload the cxl_pci module. Check the number of memdevs after each module
load. When the race conditions is triggeted, fewer memdevs are deteched
than expected.

2. We can use the new mock topology without the fix to reproduce the
problem, using the following script can detect the problem.

rmmod cxl_test
for (( i=1; i<=100; i++ ))
do
        dmesg -C
        modprobe cxl_test
        mems=`cxl list | grep '"memdev":' | wc -l`
        echo "Modprobe done, mems=$mems"
        if [ "$mems" != "15" ]; then
                echo "Miss memdev."
                exit 0
        fi
        modprobe -r cxl_test
done

We can also use the following meson command in ndctl directory to
reproduce the issue, but it is not very effective.

meson test --suite=cxl -C build cxl-topology.sh --repeat 100

Signed-off-by: Li Ming <ming.li@zohomail.com>
---
Li Ming (2):
      cxl/port: Fix missing parent port lock during dport probing
      cxl/test: Add 2-level switch topology

 drivers/cxl/core/port.c      |   9 +-
 tools/testing/cxl/test/cxl.c | 216 ++++++++++++++++++++++++++++++++-----------
 2 files changed, 169 insertions(+), 56 deletions(-)
---
base-commit: 2101c39473a06ee551a8cb4d549a1112aed324ad
change-id: 20261118-cxl_test_supports_l2_switches-c22a5177c835

Best regards,
--  
Li Ming <ming.li@zohomail.com>

