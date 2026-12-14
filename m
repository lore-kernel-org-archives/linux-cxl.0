Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252362;
	b=TPW0hnkfLsSxF/F7ENqHU/zdpXgmtPJCxl9uKe0TvX6USRoRhV5y6m/W6QwbXYPEtvX3
	 DmhFLZ6INJFEP0swcJZsKEK8e85emYCZBD/MrYwDNMGnZGB4Jy+457PbzroBkhTG9CWx1
	 0h81fImYSpDVr1MRTRJjnd7TG+PQsY3KXI6v1Or32a6T/W+KjcdA+HAXZhpwD7DeIjUeV
	 OsnrMuWhVUUsJaQkkxUJhVNTUy71BbxCcTjoWqhRtGddrLJ8V5vJqfDR2djv9hx5X6ywa
	 mFsQ8Kkr4jKMwJe/aOHZNaG4oompBJ5mszIVeRK2D1eXl9zBgXZPxnkr12OkeZEfPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j+XZ6fFeywdlM8JIrZCBzXEVjG8CETztQCwZNMh0JLI=;
	b=MPIFyn38HgTvZvhJXQL1xQW5rEPyl/CQcl3U5u9A1q9Gjy/5N/U3RjFL7bgaz0L9eUZf
	 4x/SjvHKrRFNhixxAdTNYkaAv0V22PUrOIjQBPbfZ1Mdx2uGzJYT9q8/8+/g7TJe7sngP
	 J0wBjCVXVZA5M6Yw8qmfrMBb6c9jNS1S/u+NWlEQc/sO+3RoINHV0hMQ8TPa3lo1RQA3i
	 zYnuvH4/N/jbQgOapxCAeJ+rgIVCStySS0Cle1qTAm6NTRb1/CeKs+MOrmzQD7LwZYfGW
	 fFMq7F8MqDgnzS56CZM+4oB/Y09/pPNBuPG3F7/HQJTqvb8KHXTJMjw4ZMLtIQfQRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ek7fCxIF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0590606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 12:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ek7fCxIF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258191F00936;
	Mon, 14 Dec 2026 12:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252362;
	bh=j+XZ6fFeywdlM8JIrZCBzXEVjG8CETztQCwZNMh0JLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ek7fCxIFmsvksfEiZpkwROZNLzcUgwnY5aDNTndYOY3H1a0Z0hiKCaQoSZQrX+yOI
	 q5Jf8usUKRUuZAdoXOCzvHnnBY8hIXx/HGjz/QrXp5fHy/bafJ8+RAHJf7PVRG5alp
	 4n9ahZjD9KSKYRUtKM4JKwloi2+3dGYhgbNnoSfV3RivmavGt6sQqd1OAlAu3TuKkD
	 qDM/6StLFAyOKarjMoveQfQE8dd8eEdnUvGbYceP3Wh3VV6FZIQcuKXY8bhH0F6+BT
	 T0TLao3HAU99cZnmUs5rH3LPT8M1GlooBKm/vieppL4NfOwJIOWb03CKGM3tW/PgP0
	 C3otTpQYSte9A==
Message-ID: <sashiko-outbox-268532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] tools/testing/cxl: Let the mock return the poison
 list in chunks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261214123217.74875-1-icheng@nvidia.com>
References: <20261214123217.74875-1-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 12:46:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] cxl/test: zero poison_list_max_mer in mock_rcd_id() breaks
  chunked reads
- [Low] cxl/test: TOCTOU double-read of poison_list_chunk in
  mock_get_poison()
- [Low] cxl/test: unsynchronized mdata->poison_read access in
  mock_get_poison()
- [Low] cxl/test: mock_get_poison() allows size_out too small for any
  record
--

commit 110f634c442617aa45ed33c4fe66457b8bbdb866
Author: Richard Cheng <icheng@nvidia.com>

tools/testing/cxl: Let the mock return the poison list in chunks

This commit updates the cxl_test Get Poison List mock handler to return
poison records in chunks using CXL_POISON_FLAG_MORE and a per-device read
cursor, controlled by a new poison_list_chunk driver attribute.

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index c740372bdaaa5..d9646f5a01fe0 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c

[ ... ]

> @@ -1138,54 +1144,78 @@ static struct mock_poison {

[ ... ]

> +static int mock_get_poison(struct cxl_mockmem_data *mdata,
> +			   struct cxl_dev_state *cxlds,
> +			   struct cxl_mbox_cmd *cmd)
> +{
> +	struct cxl_mbox_poison_in *pi =3D cmd->payload_in;
> +	struct cxl_mbox_poison_out *po =3D cmd->payload_out;
> +	u64 offset =3D le64_to_cpu(pi->offset);
> +	u64 length =3D le64_to_cpu(pi->length);
> +	struct mock_poison *mp;
> +	int nr_records =3D 0, nr_max, i;
> =20
> -	for (int i =3D 0; i < MOCK_INJECT_TEST_MAX; i++) {
> -		if (mock_poison_list[i].cxlds !=3D cxlds)
> -			continue;
> -		if (mock_poison_list[i].dpa < offset ||
> -		    mock_poison_list[i].dpa > offset + length - 1)
> +	if (cmd->size_out < sizeof(*po))
> +		return -EINVAL;
> +
> +	nr_max =3D (cmd->size_out - sizeof(*po)) / sizeof(po->record[0]);

[Severity: Low]
Can cmd->size_out be too small to hold even a single record?

A raw CXL_MBOX_OP_GET_POISON ioctl (handle_mailbox_cmd_from_user() ->
cxl_mock_mbox_send()) can pass an output size between sizeof(*po) and
struct_size(po, record, 1) - 1, which yields nr_max =3D=3D 0.  On the first
matching poison entry, mock_get_poison() returns success with
po->count =3D=3D 0 and CXL_POISON_FLAG_MORE set while leaving
mdata->poison_read.next at that entry, so a caller retrying while
CXL_POISON_FLAG_MORE is set loops indefinitely with no forward progress.

Checking cmd->size_out < struct_size(po, record, 1) (or !nr_max) avoids
returning a zero-progress reply.

> +	if (poison_list_chunk)
> +		nr_max =3D min_t(unsigned int, nr_max, poison_list_chunk);

[Severity: Low]
Can a concurrent write to poison_list_chunk force nr_max to 0 here?

poison_list_chunk is read twice without READ_ONCE() while
poison_list_chunk_store() writes it without locking or WRITE_ONCE():

CPU0                              CPU1
mock_get_poison()                 poison_list_chunk_store()
  if (poison_list_chunk) // !=3D 0
                                    poison_list_chunk =3D 0;
  nr_max =3D min_t(...,
                 poison_list_chunk)  <-- reloads 0, nr_max =3D=3D 0

With nr_max =3D=3D 0, mock_get_poison() returns po->count =3D=3D 0 with
CXL_POISON_FLAG_MORE set, causing cxl_mem_get_poison() to break out of
its loop on !le16_to_cpu(po->count), drop the remaining records, and
leave mdata->poison_read.next stranded.

Reading READ_ONCE(poison_list_chunk) once into a local variable (paired
with WRITE_ONCE() and READ_ONCE() in the sysfs handlers) closes the
race.

> +	/* A new range starts from the first record */
> +	if (mdata->poison_read.offset !=3D offset ||
> +	    mdata->poison_read.length !=3D length) {
> +		mdata->poison_read.offset =3D offset;
> +		mdata->poison_read.length =3D length;
> +		mdata->poison_read.next =3D 0;
> +	}

[Severity: Low]
Is mdata->poison_read protected against concurrent CXL_MBOX_OP_GET_POISON
calls on the same device?

Unlike cxl_pci_mbox_send(), which serializes mailbox commands with
cxl_mbox->mbox_mutex, cxl_mock_mbox_send() runs without holding it.  A
raw CXL_MBOX_OP_GET_POISON ioctl reaches cxl_mock_mbox_send() via
handle_mailbox_cmd_from_user() without holding mds->poison.mutex, so
concurrent calls can race on mdata->poison_read.offset, length, and next
and corrupt the pagination state.

Taking cxl_mbox->mbox_mutex in cxl_mock_mbox_send() would match real
mailbox serialization.

[ ... ]

> +	/* Continue from the record that did not fit, or start over */
> +	mdata->poison_read.next =3D (po->flags & CXL_POISON_FLAG_MORE) ? i : 0;

[Severity: Medium]
Does chunked reading break on mock cxl_rcd devices because mock_rcd_id()
leaves poison_list_max_mer zeroed?

mock_cel[] enables poison commands for cxl_rcd devices, and
poison_list_chunk applies driver-wide, but unlike mock_id(),
mock_rcd_id() does not set id.poison_list_max_mer.  As a result,
cxl_dev_state_identify() sets mds->poison.max_errors to 0:

drivers/cxl/core/mbox.c:cxl_mem_get_poison() {
    ...
		nr_records =3D nr_records + le16_to_cpu(po->count);
		if (nr_records >=3D mds->poison.max_errors) {
			dev_dbg(&cxlmd->dev, "Max Error Records reached: %d\n",
				nr_records);
			break;
		}
	} while (po->flags & CXL_POISON_FLAG_MORE);
    ...
}

When poison_list_chunk is smaller than the number of injected records on
a cxl_rcd device, cxl_mem_get_poison() breaks out after the first chunk,
dropping the rest of the list and leaving mdata->poison_read.next
non-zero so the next read of the same range starts mid-list.

Setting poison_list_max_mer in mock_rcd_id() (matching mock_id()) would
avoid the early stop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214123217.7487=
5-1-icheng@nvidia.com?part=3D1
