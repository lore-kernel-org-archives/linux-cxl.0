Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757285;
	b=bgUq6mFIsg5HezhQstE+Zx8p7baTcYrEtVCZHV+beOmT3iy1sTF2G3/6iCpOKPBvSioO
	 3Y5wwoUZkzAndy7VoQt7c/hgaT8tnVYu3DAOEAO4q55XsioczeELb7jaTraS8XO4oHS1Z
	 IdPitvDB4DA+rAX4/l20ZLXxyTwvUdoVRKx1dXXTVnOxY5g+8YiLuIO2IyCUwyPjqUw+X
	 qIQ1Dd2gJaZgC16JYiUIb76kkmmUVAspK/FquaUTcwFUBPIApaDi3dN6ai4LhIzJjx3Vz
	 IhR+1Vd74zOSxrf95i3PpcC4dsGj9xC/wCixHFtq4qFW1lYlzHuM0WMWf0YLyw91gSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y++DrWqJFamMv5VRkJoicKd4Yqhk27uPLVf2crKjOMs=;
	b=5ixTLgyDSQXb8kQhB6xeR271KvUW5tYaxjngVVoY12IcxyAguwg+dnArR6u0JrXAW7Iq
	 J+lDWAus22zld/+4IMTVRQox00krcZfEW6nSIL81nDXO4NngPHkM4Jb46koM2b5Wx2M/3
	 9sQ/AcenI51Boa0c9j6fDIoJd2fUazDvP2ZQnikh7dQy9Qg0dwVqikahbrdWTm/iLw9q4
	 3wfSNQqfaRMQ8CnTuMrf8Q7shdJeAzif4HrVU3epNSjFCF9kZ9oQF2dGQms4kHbL2SjpW
	 slyTdTCHm6jjd5RRfTwW1OUDh+RZntCvIwzl8tIqisZdxkrQcmle21LACMyp6y09oLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK8xlpci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A2E606A339
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 19:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK8xlpci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241B11F00A12;
	Tue,  8 Dec 2026 19:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757285;
	bh=y++DrWqJFamMv5VRkJoicKd4Yqhk27uPLVf2crKjOMs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PK8xlpciQvOHUuahKWk3D+7LR10oV3qK4tqNGXkJemWZBCd3PHYGVqte4MNnUdVbf
	 jIweB0RIcvgFBjzJdXPXaevignERgomEmEQ+R4hF+dTkhNG2B8SKYpTUoyhnXCIJF0
	 MCQO4sKrMRyAkS4o7V21yYfQ19yMzoVsg2w9MMwGSbnv6f3rDJ5FdFr9qq90LnyJjF
	 eXZ2QDjh1ROFMQ8tGW72ZmKJAqxznITLzP+1yclZcLT470//sCtp7aLE3aE6HAEEwl
	 Yu/fe2ya+tp1sXxL/5VMlM3b1QOqIbiq95qOkERVKL0NgPQUbEAoQPSrmXed+WMGIp
	 Tua9fZjSLoq1Q==
Date: Tue, 8 Dec 2026 19:14:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Unsung Lee <unsung0317@gmail.com>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, dave.jiang@intel.com,
 alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org,
 iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com
Subject: Re: [PATCH v2] cxl/memdev: Report a firmware upload timeout as such
Message-ID: <20261208191441.3c31196e@jic23-hlaptop>
In-Reply-To: <20261208081927.11259-1-unsung0317@gmail.com>
References: <20261208081927.11259-1-unsung0317@gmail.com>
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

On Tue,  8 Dec 2026 17:19:27 +0900
Unsung Lee <unsung0317@gmail.com> wrote:

> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
> 
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>

Seems reasonable but is there anything we can add as to what the
tooling above this sees?   Are we dealing with an error print from
cxl tool or something more substantial?  Either way seems worth
improving this, just a question of whether it counts as a fix that
needs to move quick or a nice useability improvement.




> ---
> v2:
> - Dropped patch 1, per Davidlohr.
> - Removed Activate FW from the changelog, which now mentions Transfer
>   FW only. The code is unchanged: the Activate FW error path keeps the
>   same -ETIMEDOUT mapping. Happy to drop that hunk if you prefer.
I'm confused.  If the patch is changing activate FW it should be mentioned.

Davidlohr, what was intent of your comment on v1?

Thanks,

Jonathan


> 
> v1: https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/
> 
>  drivers/cxl/core/memdev.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..24b8fb6276b1 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -1121,7 +1121,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
>  
>  	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
>  	if (rc < 0) {
> -		rc = FW_UPLOAD_ERR_RW_ERROR;
> +		rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
> +					FW_UPLOAD_ERR_RW_ERROR;
>  		goto out_free;
>  	}
>  
> @@ -1135,7 +1136,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
>  		if (rc < 0) {
>  			dev_err(&cxlmd->dev, "Error activating firmware: %d\n",
>  				rc);
> -			rc = FW_UPLOAD_ERR_HW_ERROR;
> +			rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
> +						FW_UPLOAD_ERR_HW_ERROR;
>  			goto out_free;
>  		}
>  	}
> 
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

