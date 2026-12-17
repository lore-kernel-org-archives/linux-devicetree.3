Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534881;
	b=TkSmovW063HdSd7fCqL4q12OKi43LpIOW0xFV+psgBPuNfaNAopu2do6yzW617KtebTb
	 FFks31SI68MChNe4V9R13qXDn3QneKT/UcRhGz6+AhDey+Xm8SaSJPUNPQPos+UvzyDgr
	 WRufcvm4hLT53Im7kWTOy1rW+Ie3vXNLiRer6EVclHkCMnYqsCm71hZLXQ8eTr8DZUyzg
	 pPRU+G9gM5gswwN8uw6FaaObgSQHkefcyPutxrFKleU6wrmqQyTJZJlR0ZyK1LC3gqQIO
	 GPBa1gqDVpdvOCMfjSytmlLRUjrIDGd9kY8hkBCN80/bake71SXmPwJiIrACpCubMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6dno7yUqnwkuWG53DDsmiVZ8zsMKsFlMz8NzE9NBjLU=;
	b=1seOQr6+CBYWDTi22ipF6dFz4M2DnGSi2qVdREwEHhyPBXSc4bNlJoHrnQkCRKkkzF8v
	 EhinHS6P4wiDeGNt1jBi64kyjlXjC+aR0gTldGMssYAoLlBbZsA++UZ0cWeNVf3MF45wA
	 Hd/PHUv+NCRpRnnTjdvdtba07aH6eCcDfQlL3jOgwZsv9Jk96stgOoNjNU7f2oppMWE+3
	 VcwKe90BXAkM36vmgVhz7auUZ/HiNw6MfxVS8U3PHSGw8iDgOP/wSj6EffC1uXdOYJ5+c
	 HgRWdh54yymi2UxH/CIDe8WXrS0eRKLEbSkXi0v+gryf5hrRe6AZ8ohK8mfycPKP0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiVlBRX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DBB606A691
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiVlBRX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF0A1F000D9;
	Thu, 17 Dec 2026 19:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534881;
	bh=6dno7yUqnwkuWG53DDsmiVZ8zsMKsFlMz8NzE9NBjLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hiVlBRX9bL1l4G6yYr8CpC33ZJ241N5zxviKyh6XFHo5tjg7br3EaYvT2beW46gz4
	 meiVJOh2Lyu+fvSXUfhKOypiS12JRhpUdB3qCFK5hwRZlt8ww+cllfoCNvKM05cxea
	 XEYqmnzN0Hdz8s0oQjAUK9i3Q8SrI2TyBEVvJYpQYWNIA1vcP1qpHnHUoEjL+kEiIP
	 jRBJPFXAc3k7STBzl1zFGJiS8fiP2rMbl+YHL4bCrMYWBLBSMAHzQLu9YbdDJbRxao
	 qaOECh8jYwG+SWZkQJFskvsxkkrlaIgJHxglLfuugYeZA/QlQzIeX9a+M+lTbSY53R
	 HgEoTJ9iUuEkA==
Message-ID: <sashiko-outbox-276023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/36] media: qcom: av1e: Allocate the HFI queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-11-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-11-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:14:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: qcom: av1e: missing acquire/release ordering on
  core->state
- [Low] media: qcom: av1e: host-endian u32 fields in shared firmware HFI
  headers
--

commit b828263340d96e311d5569b40096558de5a3aca9
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Allocate the HFI queues

This commit adds DMA allocation and initialization for the HFI queue
table, the three command/message/debug queues, and the SFR buffer,
wired into av1e_core_init() and av1e_core_deinit().

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index c8824edab0820..6372114289466 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -82,11 +94,15 @@ int av1e_core_init(struct av1e_core *core)
>  		goto exit;
>  	}
> =20
> -	ret =3D av1e_core_power_on(core);
> +	ret =3D av1e_hfi_queues_allocate(core);
>  	if (ret)
>  		goto exit;
> =20
> -	ret =3D av1e_core_vpu_init(core, fw);
> +	ret =3D av1e_core_power_on(core);
> +	if (ret)
> +		goto err_queue_deallocate;
> +
> +	ret =3D av1e_core_hwl_start(core, fw);
>  	if (ret)
>  		goto err_power_off;

[Severity: Medium]
Does core->state need acquire/release ordering to publish core->hfi and
the rest of core initialization to concurrent callers of
av1e_core_init()?

CPU0                            CPU1
av1e_core_init()
  av1e_hfi_queues_allocate()
  av1e_hfi_queues_init()
  core->state =3D AV1E_CORE_INIT
                                av1e_core_init()
                                  READ_ONCE(core->state) =3D=3D AV1E_CORE_I=
NIT
                                  return 0
                                /* reads core->hfi */  <-- unordered

On arm64, a control dependency after READ_ONCE(core->state) does not
order subsequent loads.  A concurrent open taking the lockless fast path
can observe AV1E_CORE_INIT before seeing the writes to core->hfi (and
later core->caps and core->boot_id), causing stale limits or -EIO.

At this patch, the plain stores to core->state in av1e_core_init() and
av1e_core_deinit() also race with READ_ONCE(core->state).  Commit
"media: qcom: av1e: Recover from firmware exceptions" later in this
series converts them to WRITE_ONCE(), but leaves the ordering missing.

Pairing smp_store_release() on core->state with smp_load_acquire() on
the fast path (or checking under core->lock) would fix this.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/driver=
s/media/platform/qcom/av1e/av1e_hfi_defines.h
> new file mode 100644
> index 0000000000000..b9be449b1366b
> --- /dev/null
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h

[ ... ]

> +/* Queue table header */
> +struct av1e_hfi_queue_table_header {
> +	u32 qtable_version;
> +	u32 qtable_size;
> +	u32 qtable_num_queues;
> +	u32 reserved[5];
> +};
> +
> +/* Queue header */
> +struct av1e_hfi_queue_header {
> +	u32 qheader_version;
> +	u32 qheader_size;
> +	u32 qheader_qstart_addr;
> +	u32 qheader_q_size;
> +	u32 qheader_q_type;
> +	u32 reserved0[3];
> +	u32 qheader_read_idx;
> +	u32 reserved1[3];
> +	u32 qheader_write_idx;
> +	u32 reserved2[3];
> +	u32 qheader_tx_req;
> +	u32 reserved3[3];
> +	u32 qheader_rx_req;
> +	u32 reserved4[3];
> +};

[Severity: Low]
Should these shared DMA header fields use __le32 instead of host-endian
u32?

av1e_hfi_queues_init() writes these fields and the leading SFR buffer
size word in host byte order without cpu_to_le32(), while
VIDEO_QCOM_AV1E in Kconfig does not depend on !CPU_BIG_ENDIAN.  On a
big-endian arm64 kernel, the byte-swapped headers break HFI init.

Either converting these shared fields to __le32 or adding a
!CPU_BIG_ENDIAN dependency in Kconfig would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D10
