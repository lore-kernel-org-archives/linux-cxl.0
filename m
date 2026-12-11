Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026107;
	b=uVAJn1cBvfP484YvXSt6Bo5JYU5FqpQBzL1NNjAlDl8nqfMPfLEGmNwXTRsT97uZO+LW
	 IBqDvej+JBvaSnLY9d56VtdbDMzY/x/u/Ag3/Z6hOxJ0UOMwSt32lXJIjSUVWOLbWUaB/
	 2afieEYcqRB7VQSv8BYGjcTD3aRPyYXqsmXD7FqJYIcV1J7QK9FMF9mUw61JEWN/zLo/P
	 aJ0kraw4KcQkOv2EKvHLPY8Ynhl5T7uo6coZ4TVKqzy/xjdM1CWm+Xou2JrSmBJD7NVfX
	 /1dw40wzFU2q2By7OAdUHc4PpyG6xfllpI5A41TlqL1kr+9H6luupth94hqM7DPwmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026107;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4x2pPYCkvYp7IUW/6APO95WNpyV8tpNXwllAH6ROh/s=;
	b=oGZnZ6ytJq1W0lhGcID+teRZDxYxxiAj2yryf2v3DXJk218nqHHEt6dZD3lHn7iCn/o3
	 yEaL0Y674vweYmw+SNiWjt+apFsH8NQZ0ync+8nIT8u6EPGkzRflgj7dO+VQuikKxDmYU
	 ivUJFSYskFGQbhYRqLdOqeyda+HKq2Z65ZMWylKcOe3M5vB4TiTvMc/dolwS62jb33t/X
	 w0nQZlBvJ52MDhA8z5U1kU3OWpKdPjVYovOOih1nR4+fmFQzuPyzijiHsnaY97SvrS7X1
	 6YxWN3qS/PfuOGDi1PseG4IBRwycZjcxoz2B2vnWpD0LgCMsKisEx0ewAaa26Gaq9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/ILdv7a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235C1606A31A
	for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 21:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/ILdv7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509061F01562;
	Fri, 11 Dec 2026 21:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026106;
	bh=4x2pPYCkvYp7IUW/6APO95WNpyV8tpNXwllAH6ROh/s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J/ILdv7aVKJsst9+ejuCfS2rBQrD7ThwUjeYmCdciVZ9IxOKQ2NM5fatqOpXnvNqW
	 2YuGM628F9etV7k7NyU1invxGyyJWFvxyxUAJ/OmJEgS1sztGuETbyYLP1T6LUfjdq
	 pjTHykSi80vebJUsTfYlHfI679yK3Iac1bDzySELKOILEu2Ml0T2lcZ04Q5lehTzFJ
	 yhtreXzYd1rW38wEHgFBiDndLnz/bXrvFaf99uI6eJDIZ2IInFg7OA4ftY8OG9lyH+
	 C+78HaEP1cAas/cEYd05uZV6xcz1uzGgrQbfii96f0jHwKkOLXa0st+vvaJHJWaIcC
	 Y/8/VCAwQ7Sew==
Date: Fri, 11 Dec 2026 21:54:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang <dave.jiang@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, Li
 Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>, Ben
 Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org, Sashiko
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH] cxl/memdev: Reject firmware slot counts below the spec
 minimum
Message-ID: <20261211215459.15cf0f48@jic23-hlaptop>
In-Reply-To: <20261210022135.742357-1-alison.schofield@intel.com>
References: <20261210022135.742357-1-alison.schofield@intel.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 18:21:33 -0800
Alison Schofield <alison.schofield@intel.com> wrote:

> The CXL 4.0 specification (section 8.2.10.3) requires at least two firmware
> slots. A slot count of zero causes a divide-by-zero in cxl_fw_write(). A
> slot count of one causes the driver to send the entire image before the
> device rejects the transfer because the target slot is active.
> 
> Reject slot counts below two so that the upload fails during preparation,
> before sending any firmware data.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
