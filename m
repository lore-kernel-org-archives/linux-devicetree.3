Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342155;
	b=NukDbGh4IvmSsRWtxSTJqip6ymnKO5/L6PrreTJW27zHw0JKFQ+HzzuIhfpyOGy07gEw
	 rYcIKyivWAZZ+SVX1Culzw4l3RKjeiyUvvVE/1OLsHFxLuKY6YcbInJrG4eBDAma3l/WF
	 slFJsJcPKlSoIjILvyx/kybdE8fAT1URZtrCLBPCaeVMByat4++KXDHzCS3bXJMlZyXGa
	 Xcrury6LNO3fnKSJ8U6f6gLfAIv1m8ghOw+ucSG415SV7tzf87/7kdtHcLIfu0dW/ujBv
	 ltkQrvIguFH+eggGtvBQbxVkM0dOpgVy+XYns7FLax0TgWXqdmMCa3kWGQ/pjI0IWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iSZlrVLGzMw0P9Dzz6Yt8WJj9vhcb+utiYjKPrp1AjY=;
	b=tpDT0UPmOe0RYprKl27RvzCY2XMVvjT+lzfulIQA5xhc+KshMDpG0009O+zOoSUR6+x1
	 5wPFu2nYmCf7Px97e4S0mHCgTG9IjjhSp/oqlIoWLHxJUajfy1s8JYrpTG4Dc9BoYIjsx
	 IqYAd+zhG5zuOszz9LjILRESxBU9VlU3FSW7JGVAhPWTtfNxZg4zjWsTCYVylJiTNrBT/
	 zr2S53ZcnjvtaW/5RRKy/XMnVQ6tALreuhs3swLn5r0u8YHD/gvWMmwfrfNSt8TKTu2Jk
	 HMFajM4ib7nl5PsbTxX8PECE9M7LVjebNZU8NKOGnK3u4FP+kRn2hVcNseVXY0H3VLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhsJnEox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111C5606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhsJnEox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D8AE1F01564;
	Tue, 15 Dec 2026 13:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342154;
	bh=iSZlrVLGzMw0P9Dzz6Yt8WJj9vhcb+utiYjKPrp1AjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhsJnEoxcL+P0QoG0Evy1Ed2lZ7biMN37SR6wzfbRT0YBVEKTM94lVR400MYcxuIS
	 Dz1nvbTH19dkXKRx5t7pPAANU57TiwtNgT9+lPJa+mNpIbXBhl9SnMQBmWTZPEwG6g
	 55fF9VwzplsnnBWGwh3dvzYqPAJAw6jA9kOyU9JTRcePc+w7o+myw2osswN0Se1LoB
	 5zXErr/C4UFgYRqfnyHZKVYYsUg9ydbzD4KPsj+s88ouMftxzUXZ9LFTS8HHw+XUqw
	 /L4fSkTKAdpd0X0F9jID1CYT3AJM9Av5Ex9I2Gdhhpkm6OXMchhtKm8/ls6dU9mRpj
	 vqJ43w2seIu6Q==
Message-ID: <sashiko-outbox-270700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/23] media: mali-c720: Add hardware discovery
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-6-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-6-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:42:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] media: mali-c720: use 32-bit MMIO reads instead of
  memcpy_fromio()
- [Low] media: mali-c720: duplicated module ID switch and unreachable
  check
- [Low] media: mali-c720: unused v1 table ID enums and missing
  translation
- [Low] media: mali-c720: duplicated module lookup logic in discovery
  helpers
- [Low] media: mali-c720: missing duplicate sub-pipeline check on header
  entry
--

commit 74a85ded702e68a1a31fb1317ce260b841283af2
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add hardware discovery support

This commit adds capability discovery table parsing and validation during
probe for the Mali-C720 ISP, along with lookup helpers for pipelines,
modules, register bases, and memory tables.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-discovery.c b=
/drivers/media/platform/arm/mali-c720/mali-c720-discovery.c
> new file mode 100644
> index 0000000000000..19d8848176309
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-discovery.c
> @@ -0,0 +1,1172 @@

[ ... ]

> +enum mali_c720_disc_v1_table_ca_correction_id {
> +	MALI_C720_DISC_V1_TABLE_CA_CORRECTION_COORD_MEM_ID =3D 0,
> +	MALI_C720_DISC_V1_TABLE_CA_CORRECTION_FILTER_MEM_ID,
> +	MALI_C720_DISC_V1_TABLE_CA_CORRECTION_MAX_ID,
> +};
> +
> +enum mali_c720_disc_v1_table_smart_shading_id {
> +	MALI_C720_DISC_V1_TABLE_SMART_SHADING_MEM_ID =3D 0,
> +	MALI_C720_DISC_V1_TABLE_SMART_SHADING_MAX_ID,
> +};
> +
> +enum mali_c720_disc_v1_table_dehaze_id {
> +	MALI_C720_DISC_V1_TABLE_DEHAZE_MEM_ID =3D 0,
> +	MALI_C720_DISC_V1_TABLE_DEHAZE_MAX_ID,
> +};
> +
> +enum mali_c720_disc_v1_table_scaler_rgb_id {
> +	MALI_C720_DISC_V1_TABLE_SCALER_RGB_H_MEM_ID =3D 0,
> +	MALI_C720_DISC_V1_TABLE_SCALER_RGB_V_MEM_ID,
> +	MALI_C720_DISC_V1_TABLE_SCALER_RGB_MAX_ID,
> +};

[Severity: Low]
Are these four v1 table ID enums (and MALI_C720_DISCOVERY_MAX_TABLE_INSTANC=
ES
in mali-c720-discovery.h) needed?  Nothing in the series references them.

Unlike subpipe and module IDs, mali_c720_discovery_parse_v1() copies the raw
memory.table_id directly into memory_entry->id instead of translating it to
driver-internal IDs.  Either wire up that translation or remove the unused
definitions.

[ ... ]

> +static bool mali_c720_discovery_is_module_id(u8 field_id)
> +{
> +	switch (field_id) {
> +	case MALI_C720_DISC_V1_MODULE_ID_CM_FULL:

[ ... ]

> +static enum mali_c720_discovery_module_id
> +mali_c720_discovery_module_id_from_v1_id(u8 v1_module_id)
> +{
> +	switch (v1_module_id) {
> +	case MALI_C720_DISC_V1_MODULE_ID_CM_FULL:
> +		return MALI_C720_DISC_MODULE_ID_CM_FULL;

[Severity: Low]
Can mali_c720_discovery_is_module_id() be removed?  It duplicates the same
58-case switch as mali_c720_discovery_module_id_from_v1_id(), which already
returns MALI_C720_DISC_MODULE_ID_NONE for unknown IDs, risking the two
switches drifting out of sync.

Because mali_c720_discovery_parse_v1() rejects unknown field IDs with
mali_c720_discovery_is_module_id() first, its later check for
module_desc.id =3D=3D MALI_C720_DISC_MODULE_ID_NONE is also unreachable dea=
d code.
Relying on mali_c720_discovery_module_id_from_v1_id() alone removes both.

[ ... ]

> +			pipeline =3D mali_c720_discovery_get_pipeline(discovery, pipeline_id,
> +								    subpipe.instance_id);
> +			if (!pipeline) {
> +				dev_err(mali_c720->dev,
> +					"Failed to fetch sub-pipeline type %u instance %u\n",
> +					pipeline_id, subpipe.instance_id);
> +				return -EINVAL;
> +			}
> +
> +			pipeline->present =3D true;
> +			pipeline->id =3D pipeline_id;
> +			pipeline->instance_id =3D subpipe.instance_id;

[Severity: Low]
Should this check if pipeline->present is already true before reusing the
pipeline slot?

An empty duplicate sub-pipeline currently passes silently, and a non-empty
duplicate only fails later after allocating a module with a misleading link
error.  Rejecting pipeline->present right after
mali_c720_discovery_get_pipeline() catches all duplicates cleanly on entry.

[ ... ]

> +int mali_c720_discovery_init(struct mali_c720 *mali_c720, resource_size_=
t reg_size)
> +{

[ ... ]

> +	records =3D kvcalloc(word_count, sizeof(*records), GFP_KERNEL);
> +	if (!records)
> +		return -ENOMEM;
> +
> +	memcpy_fromio(records, mali_c720->base, word_count * sizeof(*records));

[Severity: Medium]
Can memcpy_fromio() issue non-32-bit MMIO transactions on this register spa=
ce?

On arm64, memcpy_fromio() performs 64-bit __raw_readq() loads and trailing
8-bit __raw_readb() loads whenever word_count is odd; on 32-bit arm it uses
byte-by-byte readb() loads.  On 32-bit-only APB/AXI-Lite interconnects this
can trigger bus errors or corrupted discovery reads.

This call also ignores CAPABILITY_DISCOVERY_HEADER_OFFSET and bypasses the
context_offset bound checked by mali_c720_mmio_check_addr().  In addition,
mali_c720_discovery_init() takes a redundant reg_size parameter even though
struct mali_c720 already stores mmio_size.

Reading the table via mali_c720_read_raw() in a loop (or __ioread32_copy())
and validating against mali_c720->mmio_size ensures 32-bit aligned accesses.

[ ... ]

> +int mali_c720_discovery_get_module_base(struct mali_c720 *mali_c720,
> +					const struct mali_c720_discovery_target *target,
> +					u32 *base)
> +{
> +	const struct mali_c720_discovery_module *module;
> +
> +	module =3D mali_c720_discovery_get_module(&mali_c720->discovery, target=
);
> +	if (!module || !module->found) {
> +		dev_warn_once(mali_c720->dev,
> +			      "No module found for module id %u instance %u in pipeline %u in=
stance %u\n",
> +			      target->module_id, target->module_instance,
> +			      target->pipeline_id, target->pipeline_instance);
> +		return -ENOENT;
> +	}
> +
> +	if (!module->present) {
> +		dev_warn_once(mali_c720->dev,
> +			      "module id %u instance %u in pipeline %u instance %u is not pre=
sent\n",
> +			      target->module_id, target->module_instance,
> +			      target->pipeline_id, target->pipeline_instance);
> +		return -ENODEV;
> +	}
> +
> +	*base =3D module->base;
> +	return 0;
> +}
> +
> +int mali_c720_discovery_get_module_table_base(struct mali_c720 *mali_c72=
0,
> +					      const struct mali_c720_discovery_target *target,
> +					      unsigned int table_id,
> +					      u32 *base)
> +{
> +	const struct mali_c720_discovery_module *module;
> +	const struct mali_c720_discovery_table *memory;
> +
> +	module =3D mali_c720_discovery_get_module(&mali_c720->discovery, target=
);
> +	if (!module || !module->found) {
> +		dev_warn_once(mali_c720->dev,
> +			      "No module found for module id %u instance %u in pipeline %u in=
stance %u\n",
> +			      target->module_id, target->module_instance,
> +			      target->pipeline_id, target->pipeline_instance);
> +		return -ENOENT;
> +	}
> +
> +	if (!module->present) {
> +		dev_warn_once(mali_c720->dev,
> +			      "module id %u instance %u in pipeline %u instance %u is not pre=
sent\n",
> +			      target->module_id, target->module_instance,
> +			      target->pipeline_id, target->pipeline_instance);
> +		return -ENODEV;
> +	}

[Severity: Low]
Could the module lookup and found/present checks shared by
mali_c720_discovery_get_module_base() and
mali_c720_discovery_get_module_table_base() be factored into a small static
helper?  Both functions repeat the exact same 16-line block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D6
