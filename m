Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975821;
	b=sNx+EUhPopO7YWcRfuGAKP/ScACg2k8L9lTKmjY/+Dn11U0RkE3Y0qvXwyRTX6PMJX1K
	 ApI6Vrws8cP/lMeKObWfCn2VsXoKE9ys+k9cgqk6sICWqUfsNBQe5NaBWZ6/9FB2bDYFM
	 0uU+MgH92PP0PneItrOQWfh5jLxtyFQyLCEYmVQS6PVHBCkJfAKSHnvEXWKuKvSvrWDGk
	 1UPUOgV4fRoKM2BclyY4pCqRX4vJvTVVxF+Rf3zV/IYKLINkFRdySEd0fXzjauAs4jSI6
	 hmTBVY7F613XimyVQlQPUuHRS/nnIYJ3ivorXPuQfd2DTNn//Q0sfSlxHczjWYai9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lu3yqqQX0YruK3kWfPpNFzae1IUWvimekef5uaXhYGU=;
	b=2eXMDYuSbwXdvxun5nZRiU4NERcufTTvWAKkZFLADhDl/xsq313vwLUwghLnj3lDc2Yi
	 g6QY4ez+nTN/+oc5fzZpcNFR78B9VpLFYHa+PNCR9MyMKkUMZpr6XbFKOymYebLm1HgmD
	 9KBWGU20K3O05cy5biDcvq4NXF+T+6UxLyQ+6m4bByJ8+7eNoN2iipSnJCXdaTUy5jVqi
	 p4FaYrPzXbdh0FRXzNetupk/3zZvEVMFASJ9HbNUeeNKlpwlpfnVq5RcMwGSqfY32x9BD
	 pUjNp6EsA0TTUAhwTNaKgkxg0nnnwVInoR+o8L4zDLC5iD8loaYHm5aEbGYBIecjhYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S53saDTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6F6606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S53saDTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC0C1F000D9;
	Tue, 22 Dec 2026 21:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975820;
	bh=lu3yqqQX0YruK3kWfPpNFzae1IUWvimekef5uaXhYGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S53saDTyi+B2DPLlIzA6+qGSFUzQNhtSdrZU9c0b+PdWsBdyFfJi+FmTXCGobDFU8
	 ZX4HsYvCftCAmXGjsyxikyQrgVxilNIdUQrNPOXBHulaAam8XBsankiTXwcQm+mkyQ
	 rcbJ37tJmuAijcQcNkdt5RyunJgQcWMoedQRFNj1JYEaaF+vjtY2I9sa4GYt0hti3B
	 13ueAqzJzkSe4r8jK+n3X58v+mw7sudIQCkCgxkuU1CdGqHaGu5HpyR05b42azFdQN
	 mHGPNF8vQAdE36/bpQOlaua0Qy4rf1q/26Vo0pOFIHXzXSZ8OavYjfdxHDpD1aY1ko
	 nCIfK0DobP3UQ==
Message-ID: <sashiko-outbox-285060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH ath-next 2/2] wifi: ath11k: support calibration data
 from NVMEM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222212954.1594349-3-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
 <20261222212954.1594349-3-julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:43:40 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] wifi: ath11k: ath11k_qmi_get_caldata_nvmem() upper bound
  ignores cal_offset
- [Medium] wifi: ath11k: async nvmem_cell_get() in QMI swallows
  -EPROBE_DEFER
- [Medium] wifi: ath11k: repeated high-order kzalloc via
  nvmem_cell_read() on FW restart
- [Low] wifi: ath11k: ath11k_qmi_get_caldata_nvmem() accepts zero-length
  cell
--

commit 53a1a793b02bc4604dc9c05f2ebf9f0ac23f566f
Author: Robert Marko <robimarko@gmail.com>

wifi: ath11k: support calibration data from NVMEM

This commit adds support for reading ath11k calibration data from a
Device Tree NVMEM cell named "calibration" in ath11k_qmi_load_bdf_qmi(),
falling back to the existing calibration files if the cell cannot be
read.

> diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless=
/ath/ath11k/qmi.c
> index 7dc07339b9579..a7325fc6782c0 100644
> --- a/drivers/net/wireless/ath/ath11k/qmi.c
> +++ b/drivers/net/wireless/ath/ath11k/qmi.c

[ ... ]

> @@ -2410,14 +2411,45 @@ static int ath11k_qmi_load_file_target_mem(struct=
 ath11k_base *ab,
>  	return ret;
>  }
> =20
> +static int ath11k_qmi_get_caldata_nvmem(struct ath11k_base *ab,
> +					void **data, u32 *len)
> +{
> +	struct nvmem_cell *cell;
> +	size_t cell_len;
> +	void *buf;
> +
> +	cell =3D nvmem_cell_get(ab->dev, "calibration");
> +	if (IS_ERR(cell))
> +		return PTR_ERR(cell);
> +
> +	buf =3D nvmem_cell_read(cell, &cell_len);
> +	nvmem_cell_put(cell);
> +	if (IS_ERR(buf))
> +		return PTR_ERR(buf);

[Severity: Medium]
Can calling nvmem_cell_read() on every firmware boot and crash recovery
fail under memory fragmentation?

nvmem_cell_read() allocates the entire cell with kzalloc(), unlike the
firmware-loader path which uses vmalloc().  For typical 64-128 KiB ath11k
calibration cells, that is an order-4 to order-5 contiguous allocation
above PAGE_ALLOC_COSTLY_ORDER.

During a runtime firmware restart on a fragmented system, that allocation
can stall in compaction or return -ENOMEM, falling through to missing
calibration files and leaving the device stuck in ATH11K_FLAG_QMI_FAIL.
Caching the calibration data once during probe would avoid repeated
high-order allocations on restart.

> +
> +	if (cell_len > ab->hw_params.fw.board_size) {
> +		ath11k_warn(ab,
> +			    "invalid calibration data length in nvmem-cell 'calibration': %zu=
 > %zu\n",
> +			    cell_len, ab->hw_params.fw.board_size);
> +		kfree(buf);
> +		return -EMSGSIZE;
> +	}

[Severity: High]
Does this upper bound allow an out-of-bounds MMIO write on fixed_bdf_addr
targets?

On targets such as IPQ8074 (board_size 256 KiB, cal_offset 128 KiB),
ath11k_qmi_load_file_target_mem() maps only board_size bytes with
ioremap(), adds cal_offset to bdf_addr for ATH11K_QMI_FILE_TYPE_CALDATA,
and copies len bytes with memcpy_toio().

Any calibration cell larger than board_size - cal_offset (for example, a
256 KiB ART partition) passes this check and writes past the end of the
ioremap() window, triggering a page fault or corrupting adjacent memory.

> +
> +	*data =3D buf;
> +	*len =3D cell_len;
> +
> +	return 0;
> +}

[Severity: Low]
Should this also reject a zero-length NVMEM cell?

For an empty DT cell, nvmem_cell_read() returns ZERO_SIZE_PTR with
cell_len =3D=3D 0, which passes IS_ERR() and bypasses the calibration file
fallback.  ath11k_qmi_load_file_target_mem() then skips its
while (remaining) loop and returns 0 without sending any QMI request.

[ ... ]

> @@ -2461,6 +2493,15 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_b=
ase *ab,
>  		fw_size =3D ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE;
>  	} else {
>  		file_type =3D ATH11K_QMI_FILE_TYPE_CALDATA;
> +		ret =3D ath11k_qmi_get_caldata_nvmem(ab, &caldata, &fw_size);
> +		if (!ret) {
> +			tmp =3D caldata;
> +			goto load_caldata;
> +		}
> +
> +		ath11k_dbg(ab, ATH11K_DBG_QMI,
> +			   "failed to load calibration data from nvmem-cell: %d, try file nex=
t\n",
> +			   ret);

[Severity: Medium]
Can -EPROBE_DEFER from nvmem_cell_get() permanently break boot here?

ath11k_qmi_load_bdf_qmi() runs asynchronously from
ath11k_qmi_driver_event_work() after probe() has already returned 0, and
any error from ath11k_qmi_get_caldata_nvmem() falls through to the
calibration file lookup.

If an NVMEM provider or layout driver has not yet populated the cell,
of_nvmem_cell_get() returns -EPROBE_DEFER.  On a board without userspace
calibration files, the file fallback fails with -ENOENT and
ath11k_qmi_driver_event_work() permanently sets ATH11K_FLAG_QMI_FAIL.

Acquiring or reading the calibration cell synchronously during probe()
would allow -EPROBE_DEFER to propagate to the driver core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222212954.1594=
349-1-julius@bairaktaris.de?part=3D2
