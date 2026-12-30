Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798617963;
	b=oVxQmDMiKDAFM0lTpatvDo0eJPo5OxPd770LoDATSIo2mL88S52WpXxWXJtWNHe5hPV5
	 brObbuN8BuHUA1+EJ9+23jYOWChf9ZXI8mEA0357gSk8LSgD79mJ8DCt6R2yd7rOMlm8j
	 9f8+r719t8yqt5gjdze4M9mwxcIfqistjtC/6TMOWi3aVj+izzgOagD06OdBDG/daro+M
	 ZY/hAPuZvraEg44pFg66QW/FervwW7sBWSueEaaZoInmLkmE/GK+TT1nIU13nz+TnPxLl
	 fvU5K4Ccu8V8LQ2CTmoSJexNbLApqYE5sLrO4gny81gHqiEOXMu3oH8N9e9CKc1WrYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617963;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Feedback-ID:X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=hm/xgPdubSsXShdm3FAM5jhXt7gLoPcvZsuIY57h0Hg=;
	b=TCZ6pciJzeKc4kxNb0ewUVXKghCH++EOfQauPZI5wByxNsKA7ugOVUnImIkHK5NaIwwK
	 ZlwMB7Wir7Vd3lRUevoHoey7ztY60+KZyyHN2XZ90+82Z2Q3kna0b6fOEpQcwujdlvfjd
	 R7CE8Lju1jBQ9DJJWC28/0pWys6WZBHMz6belT4DSZZYPGVMo1+3+6ohCv+bu7iil6pco
	 JRal0YyT8X6XCQOjDuh4C/7upaOJHGynW1pdof4iNHwVuoH/42BNCtq71apGYaGyoBd7m
	 vnuAz4d4VBGY8N9oN+9aCxwmNFFT74bZyDIbnfNdLLN0GZQaaC6uuqsELORHOd9POMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b="e/MSqXAn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com [165.173.182.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF532606A31F;
	Wed, 30 Dec 2026 08:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF532606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=e/MSqXAn
ARC-Seal: i=1; a=rsa-sha256; t=1798617951; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Sw9vmSL2mqjByg1zdxh8iS1IMbZLwU85gXlamhELjfnocifsu1BAFtDpU8Qk7II5CZnkbucF5V3d+2td86Ba/1YZPmUMv0klddnWLjdPlzx4DOsSSbnaMSxUblW/ctGtacIUkvx+MWSDoueel54s0XiZ75pQ53CEB8yLuy1/oXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798617951; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hm/xgPdubSsXShdm3FAM5jhXt7gLoPcvZsuIY57h0Hg=; 
	b=dt7VUo0qmwHatRrDL9z982FIFqLPN/qimQWZBPT+Qa/BwrqMUFjnUoOxcIu75Z0VDM7rYBQSF0mTm/unH4YHK5r576mEwuMhT8NOSoa3zRbUVZkW05Nk4rbV+bLCDg4Nu1cBYkU3DMqP1DX3jIjDsC5tSaeymjnsx7Xpbzu1Fcw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=ming.li@zohomail.com;
	dmarc=pass header.from=<ming.li@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=e/MSqXAn8Ot9i8fx1JXkd32kIMxiqPGOBzYBRyF5k+fybwwod1mg8Xvjazjk0vEX+dRIlv/hYfeyn4hlcgGGxF24g2pNKBvVfwvZZFraOn4SleG4H+seQkDLLPJjQuOfEYBv9orjcNK+vNDCcIOSJOOgjqzQtk7qDbbyjavEvBY=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=hm/xgPdubSsXShdm3FAM5jhXt7gLoPcvZsuIY57h0Hg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798617948611835.56258315483;
	Wed, 30 Dec 2026 00:05:48 -0800 (PST)
From: Li Ming <ming.li@zohomail.com>
Date: Wed, 30 Dec 2026 16:05:22 +0800
Subject: [PATCH 1/2] cxl/port: Fix missing parent port lock during dport
 probing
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
Message-Id: <20261230-cxl_test_supports_l2_switches-v1-1-2e4dcc811b55@zohomail.com>
References: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
In-Reply-To: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
To: Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, 
 Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Ming <ming.li@zohomail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798617942; l=2123;
 i=ming.li@zohomail.com; s=20260210; h=from:subject:message-id;
 bh=BDMr+g5l67wcXL4h8inJ799/Rpt7tlGvMkhw1WyEts4=;
 b=MUEI7yEseyeWOkwmgdrYZs5Me6tBaW8EPTYpmaNeB5Bf9MawnTf0xhHYwbEdrSlqKLBf+t2o/
 9Av+lQJlAvYAlBeID5M0gZYBRifoy4wxxqHDkPByKW71yeXpmKXuirK
X-Developer-Key: i=ming.li@zohomail.com; a=ed25519;
 pk=JfhrdHjyYJMXt47Hy8d/fsqZuhGPD4Z3whV5lTfVvhE=
Feedback-ID: zu08011227348672cd33b16018cf6f9b4e00005d45243431ba5973eaadb6e7949ccaf64396e1ef4ce949dcc6:ZohoMail
X-Zoho-CM-AccountID: abd763e7b9fa23acf4f42a44f9876d2d993e05abdb9290f9ccb1008c977bf7f0
X-ZohoMailClient: External

In the following topology, CXL driver could add a dport to a port before
the port is bound to the CXL port driver.

     switch0
        |
   |         |
switch1   switch2
   |         |
 mem0      mem1

When mem0 triggers cxl port enumeration, it creates the CXL port for
switch0. Meanwhile, mem1 may also trigger CXL port enumeration. There is
a small window where the switch0 port is visible in the CXL topology but
has not yet been bound to the CXL port driver.

The race can occur in the following sequence:
mem0 probe:                         mem1 probe:
add_port_attach_ep() for switch0
 devm_cxl_add_port()
  device_add()
   bus_add_device()
				    add_port_attach_ep() for switch2
				     probe_dport() for adding switch0 dport
				     /*
				      * probe_dport() fails because
				      * switch0 is not bound to driver.
				      */
   bus_probe_device()

Fix this by holding the parent port lock when probing a dport. CXL port
creation already holds the parent port lock, so acquiring the same lock
serializes dport probing with port creation and ensures that the port
has completed driver binding before dport probing proceeds.

Fixes: 4f06d81e7c6a ("cxl: Defer dport allocation for switch ports")
Signed-off-by: Li Ming <ming.li@zohomail.com>
---
 drivers/cxl/core/port.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index fffcb9954dde..a5650c16f048 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -1841,7 +1841,14 @@ static int add_port_attach_ep(struct cxl_memdev *cxlmd,
 		return -EAGAIN;
 	}
 
-	scoped_guard(device, &parent_port->dev) {
+	/*
+	 * Hold grandparent port lock to ensure the parent port
+	 * probing has been done before adding the parent dport
+	 * of the parent port.
+	 */
+	scoped_guard(device, port_to_host(parent_port)) {
+		guard(device)(&parent_port->dev);
+
 		parent_dport = cxl_find_dport_by_dev(parent_port, dparent);
 		if (!parent_dport) {
 			parent_dport = probe_dport(parent_port, dparent);

-- 
2.43.0

