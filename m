Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017117;
	b=EtEmKQWJ+5qpjm1kyC8YzvGN2Oiq/2rxPLw3arxlLOqTGf1rnTkPkmyJZZJWBrHm1zI9
	 Z9BVN9mkgJ69WwUyiE3e128lpK1D/kcbimbc1DejbdWdr27tKe6NV3PrESNrwRiY8gJZ6
	 rYPbfVBrD3EMVZB6UjIkeUE/M20dPUywp/eV5q1dazdTv7p1Vpb7Mh0BnzSO/QzKdxYl0
	 gH8/GMDEG8bH4S2gGbQrU29gvPJCT3SURuXEax9a1DY9sQMDV95m0bI+fDqhwymFUIwXl
	 BF0iGeD19/zvhNfti47wCOb9ClLE3Tv+WlO3rg9cpnxX935xsa4FE2zzSZr6vz6vRIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OLg69mdLXEzm0aLRtw2O8d3ffwzHmBaTe8aCwQGnx08=;
	b=R66G955Wi3Yasdx7buQZFBu2IEUBCnxHWslOCv3SHdOB1R+HZQYezrIxgxPSAsPhkP4E
	 Gnji29feRwm4xH+Es/n1bclmn7FxhtWOyOu3GJVlNtCcGbzwlLV8HfTEsmYlUve0qKR31
	 QrRDvdBJDQa8YF5sBBDJy5MN6SQklw3cnXG6oa9u1GDqjp+++jH7lXCEejTm3h/76ADu/
	 STF8DFbOsTFpuBtB3dAwr91H2jfyChrSdyflTCfFK/mC7dmsIqy40XdQtQQKQ5Q9TOPz9
	 OujCFK1fhaBDttJ6CC3qP1K0izx/mOjUl/htK4FAHDpND537lA953kF3sv4QOojgH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PFCIfs/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2C0606A31A;
	Wed, 23 Dec 2026 09:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFCIfs/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6EC1F000D9;
	Wed, 23 Dec 2026 09:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017117;
	bh=OLg69mdLXEzm0aLRtw2O8d3ffwzHmBaTe8aCwQGnx08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PFCIfs/GX3XOifujRd9pTcSV284d5VMuqHM66ImlErZjr48ppt24BMA35tVX8MwFd
	 vph9ohjLgaC3ZWa2hwMlp1PDYnb1UWo8FFOvGAeVzzrH1LEYScmjJkHrgn3DnoseUv
	 QiXSoFB/0oMjv54ZavnJWiUmwgmSczvClymYNkouSIvVWIXCDOToZARRVonKoPlx0v
	 a8FzulQHTwZDvUqCtKgqhYEKA0IEKqNznhkum7me9ShmloB6IpeRdo7bpq08LTQXeR
	 BZQTHeaXcy9z0ac3NHhWJfrDpps7TYeu4pFn3krNCAOjqVUfVPci0Tj1e3xg1g1qv3
	 ZGbNfhQaSpWVw==
Message-ID: <sashiko-outbox-285852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] firmware: qcom: Add dump table driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yushan Li" <yushan.li@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-memory_dump-v1-3-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-3-d2c00c463ee4@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:11:56 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] firmware: qcom: 32-bit size_t overflow in qcom_dump_setup()
  causes OOB writes
- [Medium] firmware: qcom: unaligned region size misaligns headers in
  qcom_dump_setup()
- [Medium] firmware: qcom: positive SHM bridge error propagated out of
  qcom_dump_probe()
- [Medium] firmware: qcom: fallible of_iomap() in qcom_dump_remove()
  leaves stale IMEM
- [Medium] firmware: qcom: missing barrier and unaligned memcpy_toio()
  in IMEM publish
- [Medium] firmware: qcom: missing shutdown callback leaves IMEM and SHM
  bridge active
- [Low] firmware: qcom: DT node lookup ignores status disabled in
  qcom_dump_table
- [Low] firmware: qcom: declare __free(kfree) pdata at alloc in
  qcom_dump_init()
- [Low] firmware: qcom: driver-private dump table structs exposed in
  public header
--

commit 0dcca82640d5b8f3242c097b9789b5f716f18f5c
Author: Yushan Li <yushan.li@oss.qualcomm.com>

firmware: qcom: Add dump table driver

This commit adds a driver that parses crash dump regions from the regions=3D
module parameter, allocates a DMA-coherent buffer containing a two-level
dump table shared via a TrustZone SHM bridge, and publishes the table's
physical address and size to IMEM.

> diff --git a/drivers/firmware/qcom/qcom_dump_table.c b/drivers/firmware/q=
com/qcom_dump_table.c
> new file mode 100644
> index 0000000000000..32f16fb612343
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_dump_table.c
> @@ -0,0 +1,635 @@

[ ... ]

> +	memcpy_toio(imem_table_base, &table_phys, sizeof(table_phys));
> +	memcpy_toio(imem_table_size, &size, sizeof(size));
> +
> +	/* Ensure write to imem_table_base and imem_table_size is complete befo=
re unmapping */
> +	mb();
> +	iounmap(imem_table_base);
> +	iounmap(imem_table_size);

[Severity: Medium]
Can firmware observe an incomplete dump table if a crash occurs during IMEM
publication?

qcom_dump_setup() populates dump_vaddr in DMA-coherent memory and calls
qcom_dump_imem_set() without a preceding write barrier.  On arm64, generic
memcpy_toio() uses unbarriered __raw_writeb()/__raw_writeq() stores, and
the mb() only runs afterward, so the IMEM writes can become visible before
the DDR table writes drain.

In addition, imem_table_base is written before imem_table_size with no
intervening barrier, leaving a valid base pointer paired with a zero or
partial size if a reset happens in between.  Because the IMEM size register
is 4-byte aligned (such as 0x734), 64-bit memcpy_toio() also degrades into
eight single-byte __raw_writeb() writes.

Issuing a write barrier after populating the tables, writing size before
base on publish (and clearing base before size on teardown), and using
ordered writel()/writeq() helpers would avoid these ordering issues.

[ ... ]

> +	/* For dump table registration with IMEM */
> +	total_size =3D sizeof(struct qcom_dump_table) * 2;
> +	for (i =3D 0; i < pdata->num_regions; i++)
> +		total_size +=3D pdata->regions[i].size + QCOM_DUMP_DATA_HDR_SIZE;
> +
> +	total_size =3D ALIGN(total_size, SZ_4K);
> +	dump_vaddr =3D dmam_alloc_coherent(&pdev->dev, total_size,
> +					 &dma_handle, GFP_KERNEL);

[Severity: Medium]
Can total_size overflow on 32-bit kernels and cause out-of-bounds writes?

qcom_dump_parse_region() accepts arbitrary non-zero u32 region sizes up to
0xffffffff across up to QCOM_DUMP_MAX_ENTRIES regions.  On 32-bit ARM
builds where size_t is 32 bits, these unchecked additions and
ALIGN(total_size, SZ_4K) can wrap to a small value or zero, causing
dmam_alloc_coherent() to return an undersized buffer followed by
out-of-bounds writes in qcom_dump_create_tables() and the region loop.

Using checked arithmetic (such as check_add_overflow()) and validating the
aligned total_size before allocation would prevent the wraparound.

[ ... ]

> +	ret =3D qcom_tzmem_shm_bridge_create(phys_addr, total_size,
> +					   &qcom_dump_st.shm_bridge_handle);
> +	if (ret) {
> +		dev_err(&pdev->dev, "Failed to create shm bridge, ret=3D%d\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
Can this propagate a positive firmware status code out of
qcom_dump_probe()?

qcom_tzmem_shm_bridge_create() forwards the return value of
qcom_scm_shm_bridge_create(), which returns res.result[0] when the SMC call
succeeds but TrustZone rejects the request.  Returning a positive value
from probe() violates the driver core contract: really_probe() negates it,
causing __device_attach_driver() to treat it as a fatal error or spuriously
defer probe if the status matches EPROBE_DEFER.

Mapping positive return values to a negative errno (such as -EIO or
-EINVAL) before returning from qcom_dump_setup() would avoid this.

[ ... ]

> +	for (i =3D 0; i < pdata->num_regions; i++) {
> +		const struct qcom_dump_region *region =3D &pdata->regions[i];
> +
> +		dump_data =3D dump_vaddr;
> +		/* The buffer immediately follows its qcom_dump_data header */
> +		dump_data->addr =3D phys_addr + QCOM_DUMP_DATA_HDR_SIZE;
> +		dump_data->len =3D region->size;
> +		strscpy(dump_data->name, region->name,
> +			sizeof(dump_data->name));
> +		ret =3D qcom_dump_register_data(QCOM_DUMP_TABLE_APPS, region->id, phys=
_addr,
> +					      region->instance);
> +		if (ret)
> +			dev_err(&pdev->dev, "Data dump setup failed, id =3D 0x%x\n",
> +				region->id);
> +
> +		dump_vaddr +=3D (region->size + QCOM_DUMP_DATA_HDR_SIZE);
> +		phys_addr +=3D (region->size  + QCOM_DUMP_DATA_HDR_SIZE);
> +	}

[Severity: Medium]
Can an unaligned region->size misalign subsequent struct qcom_dump_data
headers?

qcom_dump_parse_region() accepts any non-zero byte count, while struct
qcom_dump_data is not __packed and holds 64-bit addr and len fields.  When
any region before the last has a size not divisible by 8, advancing
dump_vaddr and phys_addr without alignment causes misaligned 64-bit stores
into DMA-coherent memory (trapping on 32-bit ARM uncached mappings and
triggering UBSAN alignment warnings) and registers misaligned descriptor
addresses with firmware.

Aligning the stride between regions to __alignof__(struct qcom_dump_data)
when computing total_size and advancing dump_vaddr/phys_addr would keep
every header aligned.

[ ... ]

> +static void qcom_dump_remove(struct platform_device *pdev)
> +{
> +	if (qcom_dump_imem_set(0, 0))
> +		dev_warn(&pdev->dev, "Failed to clear the IMEM table location\n");
> +
> +	qcom_tzmem_shm_bridge_delete(qcom_dump_st.shm_bridge_handle);
> +	memset(&qcom_dump_st, 0, sizeof(qcom_dump_st));
> +}

[Severity: Medium]
What happens if qcom_dump_imem_set(0, 0) fails during module unload?

Because qcom_dump_imem_set() calls of_iomap() on every invocation, it can
fail with -ENOMEM under memory pressure.  qcom_dump_remove() then logs a
warning and returns, letting devres free the dmam_alloc_coherent() buffer
while IMEM still points to its physical address, so firmware would traverse
reallocated RAM on a later crash.

Mapping the two IMEM regions once during probe and keeping them mapped
until after clearing IMEM in qcom_dump_remove() would make teardown
infallible.

> +
> +static struct platform_driver qcom_dump_driver =3D {
> +	.probe =3D qcom_dump_probe,
> +	.remove =3D qcom_dump_remove,
> +	.driver =3D {
> +		.name =3D "qcom_dump_table",
> +		.suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: Medium]
Should qcom_dump_driver implement a .shutdown callback?

Clean reboot and kexec run device_shutdown() rather than .remove(), so IMEM
and the TrustZone SHM bridge are left active.  Across kexec, where
TrustZone is not reset, the old kernel's SHM bridge stays registered over
pages reclaimed by the new kernel and IMEM keeps pointing into reclaimed
DDR.

Adding a .shutdown callback that clears IMEM and deletes the SHM bridge
(similar to qcom_scm_shutdown()) would keep firmware state clean across
reboot and kexec.

[ ... ]

> +static int __init qcom_dump_init(void)
> +{
> +	const struct of_device_id *match;
> +	const struct qcom_dump_layout *layout;
> +	struct device_node *np;
> +	struct qcom_dump_region region;
> +	struct qcom_dump_pdata *pdata __free(kfree) =3D NULL;

[Severity: Low]
This isn't a bug, but Cleanup API convention is to declare and initialize
__free() variables in a single statement at their allocation site rather
than initializing them to NULL at the top of the function.  Since pdata is
allocated unconditionally at top-level scope via kzalloc() below, it can be
defined there.

[ ... ]

> +	np =3D of_find_matching_node_and_match(NULL, qcom_dump_of_match, &match=
);
> +	if (!np) {
> +		pr_warn("regions are set but no IMEM dump-table node found\n");
> +		return -ENODEV;
> +	}

[Severity: Low]
Should this check of_device_is_available(np)?

of_find_matching_node_and_match() here, and of_find_matching_node() in
qcom_dump_imem_set(), do not skip nodes marked status =3D "disabled".  If a
board DT disables the IMEM dump-table node while regions=3D is set, the
driver still allocates the dump buffer, creates a SHM bridge, and writes
into the disabled IMEM offsets.

> diff --git a/include/linux/firmware/qcom/qcom_dump_table.h b/include/linu=
x/firmware/qcom/qcom_dump_table.h
> new file mode 100644
> index 0000000000000..e866eb17713fa
> --- /dev/null
> +++ b/include/linux/firmware/qcom/qcom_dump_table.h
> @@ -0,0 +1,89 @@

[ ... ]

> +struct qcom_dump_data {
> +	u32 version;
> +	u32 magic;
> +	char name[32];
> +	u64 addr;
> +	u64 len;
> +	u32 reserved;
> +};

[Severity: Low]
Does this header need to live under include/linux/firmware/qcom/?

qcom_dump_table.c exports no symbols and is the only consumer of these
firmware layout definitions, while struct qcom_dump_table itself is already
kept private in the .c file.  Moving these definitions into
drivers/firmware/qcom/qcom_dump_table.c (or a driver-local header) would
match the other Qualcomm firmware drivers and avoid exposing private
structs in the global include namespace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-memory_dum=
p-v1-0-d2c00c463ee4@oss.qualcomm.com?part=3D3
