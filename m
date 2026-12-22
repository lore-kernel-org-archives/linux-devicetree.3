Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972989;
	b=5sZO7uFRDg7864ni3MMteUaiZfJDg42I+prALqjROQPsk2To7sOvuzAKFB3FsOYaRRcL
	 XHGDKxr8ZZULO0jTti2qkvUGN5Ym+1fdtSlxvmNkCw6j4HrhY6B5/KMNuo5CmZeDD41GW
	 dQfZdSsZ/aR9E57Chsta7oKlYCS8SIFOT/rEudV2QlLpaqAXRyseeZnUzz5oziftovirM
	 EuhGYc35bXoyIxn3ky9ziwwfjcq+5GAx5+oQNYXzTdWOaad3iZBSyKVtxDl1YhWo0AFbY
	 /Y3YVYIcD9icrNOps01JJ2Yi35B9qMkPAx+DPkED/Avyxk+u+eUvldzng1Ixn+XSyKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S3S0E7ptFN+CIdauiADTaNGghv74Er1AV11rakdzqjk=;
	b=SqADN9cJZNigqirvCNDEd1tKG76QJlsQJh3E9sLB2HXvDLVbzoiL3mMeBsnl6U5jAznk
	 5psfUfWgkJBLLbiN83ZibPKMGu0mJYDlmQnHToQX6MHmqOwRCNyTCLgOuhMGUYRj6Q0h6
	 iV+saGUaTh9vYf1Yzgt7BU1zP7OcEhDHJPxUrHqZvPL5/rj5bBHDxnu0gsdqV+9gzICBE
	 70YvAQ6Y73JK1fNZDXlwn6r3DjbI+y2pZl/VRkmHQ2yAjmEoDxyEncFOJ0zb2rUw03WT5
	 KvcMpi7jKUdb9+ntVzcs+bpxa8iZ+sEoOR+5h9w8h3Q8OhSv9o4+L9hW1D/Z4F9X6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KED0o0O7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C26606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KED0o0O7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6317D1F000D9;
	Tue, 22 Dec 2026 20:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972988;
	bh=S3S0E7ptFN+CIdauiADTaNGghv74Er1AV11rakdzqjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KED0o0O7a/2isAOeqR56K/b6SH4dc5Rpwt+3/SZTvRVyxJbwZwDPnaQqVWi3LsTqf
	 WMsRuBblqo10bSrTPFL1Q/qsccVDQQSCCd5gYI5VEQUOeuz9m2+gBcFHrLUJA9iRkU
	 c1nCD47mqyZFtOQhllGZDUuz3spS2oO/dSf6ISYgac37iEipMyecwY4U9g8YnPw2+Q
	 H3HKfPByK4tEiv24wiutgO9gnsFDqNPIJO6YKzCa76Sj4UeAKYpw24KCGjG2FK/yiu
	 KR8B3GCr5+0o0FIoX5oQIPi2QnesIIwEDRJrtJWVSYCMlhV7oFvJx6lEEhvUqLs0Z2
	 USOGS5e6JDLyg==
Message-ID: <sashiko-outbox-284979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 16/19] mtd: spinand: negotiate optimal controller
 operating point before dirmap creation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-17-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-17-s-k6@ti.com>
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
Date: Tue, 22 Dec 2026 20:56:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mtd: spinand: ranked tuning fallback can demote to slower bus
  mode
- [Medium] mtd: spinand: cont_read_possible stays false after tuning
  switches op
- [Medium] mtd: spinand: 1S-1S-1S fallback sets W35N0xJW SINGLE_SDR with
  octal writes
- [Medium] mtd: spinand: missing write enable before
  spi_mem_execute_tuning()
- [Low] mtd: spinand: write_cache tuned freq applied to mismatched
  update_cache
--

commit 126f8c457a26a50219cc71d387c22a08b8932a57
Author: Santhosh Kumar K <s-k6@ti.com>

mtd: spinand: negotiate optimal controller operating point before dirmap cr=
eation

This commit adds spinand_optimize_controller() to tune SPI NAND read and
write op frequencies before dirmap creation, falling back through ranked
variants and from ODTR to SSDR when a per-op skip occurs.

> diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
> index ebd34903f7f88..ec40b656564b0 100644
> --- a/drivers/mtd/nand/spi/core.c
> +++ b/drivers/mtd/nand/spi/core.c

[ ... ]

> @@ -1309,6 +1316,8 @@ static int spinand_create_dirmap(struct spinand_dev=
ice *spinand,
>  	info.length =3D nanddev_page_size(nand) + nanddev_per_page_oobsize(nand=
);
>  	info.primary_op_tmpl =3D *spinand->op_templates->update_cache;
>  	info.primary_op_tmpl.data.ecc =3D enable_ecc;
> +	spinand_apply_tuned_freq(&info.primary_op_tmpl,
> +				 spinand->max_write_op.max_freq);
>  	desc =3D devm_spi_mem_dirmap_create(&spinand->spimem->spi->dev,
>  					  spinand->spimem, &info);
>  	if (IS_ERR(desc))

[Severity: Low]
Can spinand_apply_tuned_freq() apply a tuned frequency validated on
write_cache to an incompatible update_cache op?

spinand_optimize_controller() and spinand_try_ranked_variant() pass
templates->write_cache to spi_mem_execute_tuning(), while
spinand_create_dirmap() builds wdesc from op_templates->update_cache.  In
drivers/mtd/nand/spi/winbond.c, write_cache_octal_variants includes
1S-1S-8S whereas update_cache_octal_variants does not.

On a controller supporting 1S-1S-8S without 1S-8S-8S, write_cache is 8-bit
while update_cache falls back to 1-bit 1S-1S-1S, so the 8-bit tuned rate is
applied to the 1-bit op without checking buswidth or DTR compatibility.
Checking that update_cache matches write_cache's buswidth and DTR mode
before applying the tuned rate would avoid the mismatch.

[ ... ]

> @@ -2080,6 +2168,277 @@ static void spinand_cleanup(struct spinand_device=
 *spinand)

[ ... ]

> +static void spinand_pair_cont_read(struct spinand_device *spinand,
> +				   struct spinand_mem_ops *templates,
> +				   const struct spi_mem_op *read_op,
> +				   enum spinand_bus_interface iface)
> +{
> +	if (!spinand->all_cont_read_variants)
> +		return;
> +
> +	templates->cont_read_cache =3D
> +		spinand_find_cont_read_variant(spinand, read_op, iface);
> +	if (!templates->cont_read_cache)
> +		spinand->cont_read_possible =3D false;
> +}

[Severity: Medium]
Can spinand->cont_read_possible remain permanently false after tuning
switches to a read_cache variant that supports continuous read?

spinand_cont_read_init() runs inside spinand_init() before
spinand_optimize_controller() and only sets cont_read_possible when the
initial op_templates->cont_read_cache is non-NULL.  On Winbond W25N01JW, if
the pre-selected 1S-1D-2D or 1S-1D-1D read variant (which has no
cont_read_cache op) is replaced during tuning by a variant like 1S-2S-2S
that does have one, spinand_pair_cont_read() sets
templates->cont_read_cache but never re-enables cont_read_possible.

As a result, spinand_create_dirmap() skips the secondary continuous-read
template and all multi-page reads fall back to page-by-page transfers.
Moving spinand_cont_read_init() after spinand_optimize_controller() would
evaluate cont_read_possible against the final op templates.

[ ... ]

> +static int spinand_try_ranked_variant(struct spinand_device *spinand,
> +				      struct spi_mem *mem,
> +				      enum spinand_bus_interface iface,
> +				      u32 *tried_mask)
> +{
> +	const struct spinand_op_variants *variants =3D spinand->all_read_varian=
ts;
> +	struct spinand_mem_ops *templates =3D iface =3D=3D ODTR ?
> +		&spinand->odtr_op_templates : &spinand->ssdr_op_templates;
> +	const struct spi_mem_op *orig =3D templates->read_cache;
> +	const struct spi_mem_op *best;
> +	int ret =3D -ENOENT;
> +
> +	while ((best =3D spinand_op_find_best_variant(spinand, variants, iface,
> +						    *tried_mask, NULL))) {
> +		*tried_mask |=3D BIT(best - variants->ops);
> +
> +		templates->read_cache =3D best;
> +		if (spinand_configure_iface(spinand, iface))
> +			continue;
> +
> +		spinand->max_read_op =3D *best;
> +		spinand->max_write_op =3D *templates->write_cache;

[Severity: Medium]
Can switching templates->read_cache to a 1S-1S-1S variant leave Winbond
W35N0xJW configured in single-lane mode while writes remain octal?

On W35N0xJW, w35n0xjw_vcr_cfg() sets the flash IO mode VCR solely from
ssdr_op_templates.read_cache.  If SSDR ranked iteration walks down to the
1S-1S-1S entries in read_cache_octal_variants, spinand_configure_iface()
programs W35N01JW_VCR_IO_MODE_SINGLE_SDR while templates->write_cache and
templates->update_cache stay octal (1S-8S-8S or 1S-1S-8S).

That sends octal program load commands to a chip in single-lane mode during
tuning, and if 1S-1S-1S tuning succeeds, spinand_create_dirmap() builds an
octal write dirmap for a single-lane chip, corrupting later writes.

> +		ret =3D spi_mem_execute_tuning(mem, &spinand->max_read_op,
> +					     &spinand->max_write_op);
> +		if (ret =3D=3D -EOPNOTSUPP)
> +			break;
> +		if (ret)
> +			dev_dbg(&mem->spi->dev, "%s optimization failed: %d\n",
> +				iface =3D=3D ODTR ? "ODTR" : "SSDR", ret);
> +		if (!ret && spinand->max_read_op.max_freq) {
> +			spinand_pair_cont_read(spinand, templates, best, iface);
> +			return 0;
> +		}
> +	}

[Severity: Medium]
Can this fallback accept a tuned variant that is slower than the untuned
pre-selected variant?

Neither spinand_try_ranked_variant() nor spinand_optimize_controller()
compares a tuned candidate's transfer duration at post_config_max_speed_hz
against the untuned pre-selected op at max_speed_hz.

For example, on Winbond W35N01JW with max_speed_hz at 50 MHz and
post_config_max_speed_hz at 80 MHz, a per-op skip on 8D-8D-8D (16
bits/cycle, 800 Mbps untuned) falls back to tuned 1S-8S-8S (8 bits/cycle,
640 Mbps) and permanently clears odtr_op_templates; if wider SDR variants
fail tuning, the loop can continue down to 1S-1S-1S.

Comparing each candidate's duration via spi_mem_calc_op_duration() against
the untuned baseline before tuning or accepting it would avoid silently
demoting throughput.

[ ... ]

> +static void spinand_optimize_controller(struct spinand_device *spinand,
> +					struct spi_mem *mem)
> +{
> +	enum spinand_bus_interface iface =3D spinand->bus_iface;
> +	u32 tried_mask;
> +	int ret;
> +
> +	/* Skip entirely when no post-config target is configured. */
> +	if (!mem->spi->post_config_max_speed_hz)
> +		return;
> +
> +	/* Pass the datasheet ratings in; tuning returns the tuned rate or 0 */
> +	spinand->max_read_op =3D *spinand->op_templates->read_cache;
> +	spinand->max_write_op =3D *spinand->op_templates->write_cache;
> +
> +	ret =3D spi_mem_execute_tuning(mem, &spinand->max_read_op,
> +				     &spinand->max_write_op);

[Severity: Medium]
Does spi_mem_execute_tuning() need spinand_write_enable_op() before running
max_write_op, both here and in spinand_try_ranked_variant()?

After spinand_reset_op() (or a VCR write in spinand_configure_iface()), WEL
is 0, and controller tuning helpers such as cqspi_write_pattern_to_cache()
execute the program load write_op directly without sending write enable.

On flashes that require WEL=3D1 to accept program load commands (such as the
Winbond W25N family), the cache load is ignored, pattern checking fails
with -EAGAIN, and spinand_optimize_controller() aborts tuning and leaves
the flash at its base speed.

Issuing spinand_write_enable_op() before spi_mem_execute_tuning() and
disabling write enable afterward would align tuning with
spinand_write_page().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222203126.6489=
30-1-s-k6@ti.com?part=3D16
