Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152036;
	b=Uuiw3EpVgrxFgyExcvOsxIzx3qlEUt7LgRu7JQ89UPOhVXq000A64IMOWwBF7GHzPjBF
	 qX0Nd2umZ9UvG6g5UvSYjMDPQ9R0y/ZfJePtIw/71bBkEvnQVoGbTmIHkwtqG1xPvBToU
	 Xr1GSjVtw9CnZzDHqzBzXbjW0D3GaWFVI5KLagcSq8ztjAduz39AclvqgkqC3fJwYEsOH
	 Wk07yb+z/liU8qfExJ1pxErli6Rh7T58f6ypNO5tA731urrWJ4qoSWopNsTs2rzVM3ZDf
	 EjU8nceHmr5bR59ASkfk4rBfhP3BshGOLYNxRgZ2zCT5gy8YJ8QIpbMfUuG4OcEfSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152036;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Whispering-Fearful:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ZCpbrGGLY67prVerLZeNl9dZQqsVPo8edQUdKg9CFJA=;
	b=2bZYdsRBGXLap5/DsGCE6naGn/Pre9TPL5+uvQhgEAK7rOPpF9BEDuWgxnL/SYrfGJai
	 RvqmosUotQQ6BqpkImtJ4sJp74cprYd5IbA+3FM9IcELyABNhIzTsFLEzVgs1sCWJZu9F
	 y41c8G4Ls1lT8dsP9QgvB4Wgwr0r+IUgczQZMpYMxrSiln2rQKBoAc3GdwAodeD29QPxk
	 CVygtyryFzAKcLl3MaTmr1vcyCjUuuBdie/2zZDB35poAKDdCySy2dVvGrD8FbajXD/+Z
	 6QhMx+/pKJ6NWmNvzTZ+Ftk8+oittjWbh9+OgxNeVrOshhpp2HOMtZdecp7YAlz3p6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=pD0EyV24;
	arc=none smtp.remote-ip=23.83.223.165
Received: from sienna.cherry.relay.mailchannels.net (sienna.cherry.relay.mailchannels.net [23.83.223.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD0A606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 19:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=pD0EyV24
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 243B7404163;
	Tue, 01 Dec 2026 19:07:09 +0000 (UTC)
Received: from pdx1-sub0-mail-a221.dreamhost.com (trex-green-9.trex.outbound.svc.cluster.local [100.96.6.161])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id C3048404130;
	Tue, 01 Dec 2026 19:07:08 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Whispering-Fearful: 7cf019f5573e3c9a_1796152028989_1149439309
X-MC-Loop-Signature: 1796152028989:1387615798
X-MC-Ingress-Time: 1796152028989
Received: from pdx1-sub0-mail-a221.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.6.161 (trex/8.0.2);
	Tue, 01 Dec 2026 19:07:08 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a221.dreamhost.com (Postfix) with ESMTPSA id 4jf9P81CHgz1GG;
	Tue,  1 Dec 2026 11:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796152028;
	bh=ZCpbrGGLY67prVerLZeNl9dZQqsVPo8edQUdKg9CFJA=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=pD0EyV24W6ecAXMPhmQIwOl+0E9TPkMTz1B/x0fZnItG6G+WUH4WSDyT1OtOYFv0w
	 +YuzUynunqJtL+bZQfVbL+H8J9Z0+Zu82FrAp9g7G3swPqv2lNe5RlEpYiWFzwMRNn
	 MnwiMJjVxVRStvrA2l2w8SVnlSG52FiRoTnEvdZk9HIqF8iXzoYiywdFDS5FOEFYX0
	 fBcv0wjlWGm/peky599IfGSuMM5fpXpKHS8nj+3GRBLzNZb/WFBbhwRRGkHwY6TqjL
	 EjBKNVQIItFP0Az/TD3mSgZQ2Z+f/4vsNgeKT/rzmOlzaUozLedx5AW2avPdNrt3wH
	 GC44GRMqTuXHg==
Date: Tue, 1 Dec 2026 11:07:00 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: us l <unsung0317@gmail.com>
Cc: linux-cxl@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>, Dan Williams <djbw@kernel.org>,
	John Groves <jgroves@micron.com>
Subject: Re: [RFC PATCH 0/4] cxl/memdev: Activate firmware without a reset
Message-ID: <20261201190700.xkh32anf5wxuuzhw@offworld>
References: <20261125124358.3583223-1-unsung0317@gmail.com>
 <20261127195133.dwixro55ocba7qes@offworld>
 <CAKKLb66AZd_Gjk664_Cs4gTL_x=zmvmHePC0T-d-Lb3S_Ogx2w@mail.gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <CAKKLb66AZd_Gjk664_Cs4gTL_x=zmvmHePC0T-d-Lb3S_Ogx2w@mail.gmail.com>
User-Agent: NeoMutt/20220429

On Sat, 28 Nov 2026, us l wrote:

>Hello Davidlohr,
>
>Thanks for the review and for pointing me to your series. I read
>the June 2025 thread and the sashiko report.
>
>On the use case: online activation is part of CXL r3.2, but the
>kernel only issues offline activation, so there is no way to use
>it today. The motivation is the same as for nvdimm runtime firmware
>activation: updating memory device firmware should not require a
>reboot. This series is a first step and only allows it when the
>device is not decoding memory. I do not have hardware that
>supports it; testing so far is QEMU only.

Ok, I was curious if this was actual a real device.

>
>On the ABI: v2 will add a CXL counterpart of
>Documentation/driver-api/nvdimm/firmware-activate.rst and keep the
>ABI entry short. On placement, see question 1 below.
>
>On timeouts: agreed. v2 drops patch 1 and builds on your series,
>with Activate FW handled asynchronously like sanitize. What remains
>on my side is the "not decoding" check before starting and refusing
>decoder commits while the activation runs. Both sashiko findings
>are valid; they come from the timeout handling, which goes away
>with this.

Please see below.

>
>On the base: v2 will be based on Linus' latest and tested on
>cxl/next with QEMU built from master.
>
>Questions:
>
>1. I looked at placing the attribute under memX/firmware/. That
>   directory is the firmware loader's class directory: the upload
>   files live in memX/firmware/memX/ and their set is fixed by the
>   loader core, and a memdev attribute group named "firmware"
>   would collide with it. So it would need either loader core
>   support for driver attributes, or keeping it on the memdev, as
>   intel-m10-bmc-sec-update does with its "security" group. Which
>   would you prefer?
>
>2. Once the command runs asynchronously, the caller gets success
>   right away and the result in the background command status is
>   not kept. For online activation, userspace needs to wait for
>   completion and see whether it succeeded, as with the sanitize
>   state and the nvdimm result attribute. Would you prefer to
>   record the result in your series, or should I add it on top?

Correct, I added the diff below to my series (patch 2).

However, regarding online activation, it seems that quiescence is
actually not required (so device need not be offlined). Per the
spec 8.2.10.3.3:

""
Online FW activation does not affect the data, the Metadata bits (if present), and/or
Extended Metadata (if present), that are stored by the device. In addition, CXL
requests are correctly processed during online firmware activation.
""

... but I still think waiting async is better because users cannot
timeslice. However, for the loader layer <-> core mbox driver, the
caller would have to wait synchronously (per below) so we don't run
into the returning success right away issue you mention. This is a bit
daft and adds complexity, unfortunately.

When compared with nvdimm, the hw does give an estimate to how long
the online would take (and has an ABI that reports if it will timeout).
This makes me think that your patch 1 would be ok if CXL would provide
that (ie: via Get FW Info) and arm the timeout accordingly. So if this
is not a _real hw_ use case, then maybe just try to add this to the spec
first?

John, any thoughts?

Thanks,
Davidlohr

----8<-----------------------
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index fcb3807d2581..e688e82d2401 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1822,6 +1822,7 @@ struct cxl_memdev_state *cxl_memdev_state_create(struct device *dev, u64 serial,
  	}
  
  	mutex_init(&mds->event.log_lock);
+	rcuwait_init(&mds->fw.wait);
  
  	return mds;
  }
diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 3edc28e9aa0d..37f06d8491bd 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -945,6 +945,7 @@ static int cxl_mem_activate_fw(struct cxl_memdev_state *mds, int slot)
  	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
  	struct cxl_mbox_activate_fw activate;
  	struct cxl_mbox_cmd mbox_cmd;
+	int rc;
  
  	if (slot == 0 || slot > mds->fw.num_slots)
  		return -EINVAL;
@@ -959,7 +960,12 @@ static int cxl_mem_activate_fw(struct cxl_memdev_state *mds, int slot)
  	activate.action = CXL_FW_ACTIVATE_OFFLINE;
  	activate.slot = slot;
  
-	return cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
+	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
+	/* left running in the background, see cxl_fw_poll_complete() */
+	mds->fw.activate_bg = !rc &&
+		mbox_cmd.return_code == CXL_MBOX_CMD_RC_BACKGROUND;
+
+	return rc;
  }
  
  /**
@@ -1150,6 +1156,12 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
  static enum fw_upload_err cxl_fw_poll_complete(struct fw_upload *fwl)
  {
  	struct cxl_memdev_state *mds = fwl->dd_handle;
+	struct cxl_dev_state *cxlds = &mds->cxlds;
+	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
+	struct device *dev = &cxlds->cxlmd->dev;
+	struct cxl_mbox_cmd activate = {
+		.opcode = CXL_MBOX_OP_ACTIVATE_FW,
+	};
  
  	/*
  	 * cxl_internal_send_cmd() handles background operations synchronously.
@@ -1157,8 +1169,37 @@ static enum fw_upload_err cxl_fw_poll_complete(struct fw_upload *fwl)
  	 * reported and handled during the ->write() call(s).
  	 * Just check if a cancel request was received, and return success.
  	 */
-	if (test_and_clear_bit(CXL_FW_CANCEL, mds->fw.state))
-		return cxl_fw_do_cancel(fwl);
+	if (!mds->fw.activate_bg) {
+		if (test_and_clear_bit(CXL_FW_CANCEL, mds->fw.state))
+			return cxl_fw_do_cancel(fwl);
+
+		return FW_UPLOAD_ERR_NONE;
+	}
+
+	/*
+	 * The exception is an Activate FW that was left running in the
+	 * background: wait for it here, for as long as hardware takes. The
+	 * transfer is over, so a cancel request has nothing to abort and
+	 * only gives up on the wait.
+	 */
+	mds->fw.activate_bg = false;
+	rcuwait_wait_event(&mds->fw.wait,
+			   !test_bit(CXL_FW_ACTIVATING, mds->fw.state) ||
+			   test_bit(CXL_FW_CANCEL, mds->fw.state),
+			   TASK_IDLE);
+
+	clear_bit(CXL_FW_CANCEL, mds->fw.state);
+	if (test_bit(CXL_FW_ACTIVATING, mds->fw.state))
+		return FW_UPLOAD_ERR_CANCELED;
+
+	scoped_guard(mutex, &cxl_mbox->mbox_mutex)
+		activate.return_code = mds->fw.activate_rc;
+
+	if (activate.return_code != CXL_MBOX_CMD_RC_SUCCESS) {
+		dev_err(dev, "Error activating firmware: %s\n",
+			cxl_mbox_cmd_rc2str(&activate));
+		return FW_UPLOAD_ERR_HW_ERROR;
+	}
  
  	return FW_UPLOAD_ERR_NONE;
  }
@@ -1168,6 +1209,8 @@ static void cxl_fw_cancel(struct fw_upload *fwl)
  	struct cxl_memdev_state *mds = fwl->dd_handle;
  
  	set_bit(CXL_FW_CANCEL, mds->fw.state);
+	/* cxl_fw_poll_complete() may be waiting for an Activate FW */
+	rcuwait_wake_up(&mds->fw.wait);
  }
  
  static const struct fw_upload_ops cxl_memdev_fw_ops = {
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index ba28d34fe6a4..8567206b5db9 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -7,6 +7,7 @@
  #include <linux/cdev.h>
  #include <linux/uuid.h>
  #include <linux/node.h>
+#include <linux/rcuwait.h>
  #include <cxl/event.h>
  #include <cxl/mailbox.h>
  #include "cxl.h"
@@ -390,22 +391,29 @@ struct cxl_mbox_activate_fw {
  /* FW state bits */
  #define CXL_FW_STATE_BITS		32
  #define CXL_FW_CANCEL			0
+#define CXL_FW_ACTIVATING		1
  
  /**
   * struct cxl_fw_state - Firmware upload / activation state
   *
   * @state: fw_uploader state bitmask
+ * @wait: where the fw upload waits for a background Activate FW
   * @oneshot: whether the fw upload fits in a single transfer
+ * @activate_bg: whether Activate FW was left running in the background
   * @num_slots: Number of FW slots available
   * @cur_slot: Slot number currently active
   * @next_slot: Slot number for the new firmware
+ * @activate_rc: result of the last Activate FW that ran in the background
   */
  struct cxl_fw_state {
  	DECLARE_BITMAP(state, CXL_FW_STATE_BITS);
+	struct rcuwait wait;
  	bool oneshot;
+	bool activate_bg;
  	int num_slots;
  	int cur_slot;
  	int next_slot;
+	u16 activate_rc;
  };
  
  /**
diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index c55e44b270e9..b03c5ab12654 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -164,6 +164,17 @@ static void cxl_mbox_bg_end(struct cxl_memdev_state *mds)
  	    mds->security.sanitize_node)
  		sysfs_notify_dirent(mds->security.sanitize_node);
  
+	/* the firmware upload is waiting to hear how it went */
+	if (mds->bg.opcode == CXL_MBOX_OP_ACTIVATE_FW && !mds->bg.user) {
+		u64 reg = readq(cxlds->regs.mbox +
+				CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
+
+		mds->fw.activate_rc =
+			FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_RC_MASK, reg);
+		clear_bit(CXL_FW_ACTIVATING, mds->fw.state);
+		rcuwait_wake_up(&mds->fw.wait);
+	}
+
  	dev_dbg(cxlds->dev, "Mailbox background operation (0x%04x) ended\n",
  		mds->bg.opcode);
  	mds->bg.opcode = 0;
@@ -356,6 +367,9 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
  			mds->bg.poll_tmo_secs = timeout;
  			mds->bg.opcode = mbox_cmd->opcode;
  			mds->bg.user = mbox_cmd->user;
+			if (mbox_cmd->opcode == CXL_MBOX_OP_ACTIVATE_FW &&
+			    !mbox_cmd->user)
+				set_bit(CXL_FW_ACTIVATING, mds->fw.state);
  			schedule_delayed_work(&mds->bg.poll_dwork,
  					      timeout * HZ);
  		} else {
