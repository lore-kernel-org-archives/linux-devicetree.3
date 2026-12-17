Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497497;
	b=tkftm0BfkoLr843DqKUzswn3yGHA6SH91/BsWPIEbEI6pUj+SjUgWA9A5XNSvZ+OSvoN
	 GGAKbQ8H7/Se9mpArWt1YCXZjvoaaUR+Gn437FRJHvioyua3Smi7ju8jVJAhdhXo8FxEy
	 ARkKwhb7sIg9nNGZV/6onZGI4XQO6ySfTwPDvUZ70IhH76CfbDtGvT5BadbMpK2bCm6d8
	 WRdFCNvyacyKFoY+B5c759Lph1RnX3NB5In6JUBUZ1gVVda1qjmoMp35ArPpW95uufgBI
	 epD5saORGdTnHQhYT/oHOdj36kyIJNd+yroaMrIit/fJeHyy+LezLKe7VsvTC4HPpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cKvK0k5GivqdawTP8HKroSPweyGwkEyhjd+bn6OWmFA=;
	b=QHD4GJed+YOqYCA3IW/au6REpeMluYw5vkvB3ECxCR1bCXOYO45gT2mXWS++z+v1597y
	 bt8Lf2EkPbanG5cqJZQUKHumXTRBV5tLaoymVok25JymsBx5bldvp/zKssU4Lm7O6qqZ6
	 ZaIg2m36A0c2d0EvDU932qPYuAX9Tw1FD5jkdkx09Ocgj66NEf63ACfen+RuIGIfeNFW/
	 xhgpnTGRhbp8RYijfWf9tCfPwvPz1hRN929WkWlETJTh8mh/pMkMIU/oCCAkpjFLkhvFK
	 7WsctqhICEeZZu2fSxwF2C3THBjJG5aGfF9/GjBp0BmKGy+CA8CTdw/YH5/639nUOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXelytaN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB92606A689
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXelytaN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63FF1F00936;
	Thu, 17 Dec 2026 08:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497497;
	bh=cKvK0k5GivqdawTP8HKroSPweyGwkEyhjd+bn6OWmFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oXelytaNFd5Z/oxo0jn9Tx4YM6ztZl5QTbavq3d72DC6GcIZbWQpQsM72u0jbGspi
	 FZSQy6mXTj9KtV9WC1hz7v3YTSkAqjMoQ4NioIh6ubY9+G9E8dfUcckWsxmxy2zoBq
	 vup74gW9oB6um88W8GAnMD5TsHeWLBChCHAJCK2P/bjSnkxWt05gQAqUJ7GDpi2sh+
	 c5LiLb6Ku2WaTMw+Wqbpkiu77Qn45BZ4IwwQTUW368l9J9Irwz68Ziulb2m/LcRuPv
	 HlvcuqgDMPKAmhPmFADF5aYldorMJ9+rOZDDA6ZC1FRUH4HEw56S5gL8GFNTii5C3z
	 xfi3y0IJqoD6Q==
Message-ID: <sashiko-outbox-274825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] nvmem: layouts: add Qualcomm EUI-48 address
 layout driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-2-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-2-fe594aaa9653@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 08:51:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
  module unload
- [Medium] nvmem: qcom-eui48-addr: legacy cell coexistence breaks sysfs
  and defers probes
- [Medium] nvmem: qcom-eui48-addr: malformed double-@ sysfs names and
  label EEXIST risk
- [Medium] nvmem: TOCTOU and unchecked reads in qcom_eui48_parse_child()
- [Low] nvmem: qcom-eui48-addr: pointer packing causes 32-bit vs 64-bit
  DT ABI split
--

commit 4802401a0668e36123b7b7e10d85c471df5e4ea9
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

nvmem: layouts: add Qualcomm EUI-48 address layout driver

This commit adds an NVMEM layout driver that reads 6-byte EUI-48
addresses from Qualcomm QFPROM using a per-cell qcom,byte-mask property
to select and compact physical bytes from 4-byte-aligned reads.

> diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kconfig
> index 5e586dfebe47b..75b068e9f4bb8 100644
> --- a/drivers/nvmem/layouts/Kconfig
> +++ b/drivers/nvmem/layouts/Kconfig
> @@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
> =20
>  	  If unsure, say N.
> =20
> +config NVMEM_LAYOUT_QCOM_EUI48_ADDR
> +	tristate "Qualcomm EUI-48 address layout"

[Severity: High]
Can unloading qcom-eui48-addr as a module leave dangling
read_post_process pointers on the parent NVMEM device?

qcom_eui48_parse_child() installs qcom_eui48_post_process on each cell
in nvmem->cells, while nvmem_layout_unregister() in drivers/nvmem/core.c
is an empty stub and nvmem_cell_attr_read() does not pin the layout
module.

Once transient DT consumers drop their cell references, rmmod succeeds
and any read of the world-readable sysfs cell file on qfprom jumps into
freed module text via __nvmem_cell_read() (use-after-free).

Reloading or rebinding also appends duplicate cells (leaking device_node
refs) while nvmem_find_cell_entry_by_node() still returns the stale
entry, and a mid-loop nvmem_add_one_cell() failure leaves partial cells
behind.

Should this option be bool until the NVMEM core pins or tears down
layout cells?

[ ... ]

> diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/layo=
uts/qcom-eui48-addr.c
> new file mode 100644
> index 0000000000000..56dd8d3ee440e
> --- /dev/null
> +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
> @@ -0,0 +1,233 @@

[ ... ]

> + * Plain fixed cells (chip IDs, calibration data, etc.) that do not need
> + * byte-selection belong directly under the NVMEM device node alongside =
the
> + * nvmem-layout node; the NVMEM core handles them via add_legacy_fixed_o=
f_cells.

[Severity: Medium]
Does mixing direct-child legacy fixed cells with this layout break sysfs
population and defer unrelated consumers?

When qcom-eui48-addr loads as a module after qfprom probes,
nvmem_register() populates sysfs for the legacy cells and sets
nvmem->sysfs_cells_populated, causing the later
nvmem_populate_sysfs_cells() call to skip all EUI-48 cells.

Whenever the layout driver is unbound, disabled, or fails to probe,
of_nvmem_cell_get() -> nvmem_layout_module_get_optional() returns
-EPROBE_DEFER even for consumers of the legacy cells.  Direct-child
legacy cells are also deprecated per nvmem-deprecated-cells.yaml.

[ ... ]

> +	if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_LONG) {
> +		dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer packing on %u=
-bit kernel\n",
> +			child, byte_mask, BITS_PER_LONG);
> +		return -EINVAL;
> +	}

[Severity: Low]
Does packing byte_mask and byte_shift into info->priv split the DT ABI
between 32-bit and 64-bit kernels?

The qcom,eui-48-addr.yaml binding defines qcom,byte-mask as a full
uint32 without a 30-bit cap, so a binding-valid mask with bit 30 or 31
set probes on 64-bit kernels but fails with -EINVAL on 32-bit kernels.

[ ... ]

> +static void qcom_eui48_parse_child(struct device_node *child,
> +				   struct nvmem_cell_info *info)
> +{
> +	const char *label;
> +	u32 reg[2];
> +	u32 byte_mask;
> +	u32 byte_shift;
> +
> +	of_property_read_u32_array(child, "reg", reg, 2);
> +	of_property_read_u32(child, "qcom,byte-mask", &byte_mask);

[Severity: Medium]
Can a concurrent DT update between the two loops in
qcom_eui48_add_cells() leave reg[] and byte_mask uninitialized or
bypass pass-1 validation?

of_get_next_child() drops devtree_lock on each step, so under
CONFIG_OF_DYNAMIC a changeset can add a child or alter properties
between the validation pass and the registration pass:

CPU0 (probe)                      CPU1 (OF_DYNAMIC changeset)
qcom_eui48_add_cells()
  for_each_child_of_node()
    qcom_eui48_validate_child()
                                  of_changeset_apply()
                                    remove/modify reg or byte-mask
  for_each_child_of_node()
    qcom_eui48_parse_child()
      of_property_read_u32*()     <-- error ignored, stack uninitialized

of_property_read_variable_u32_array() leaves out_values untouched on
error, so ignoring its return value computes info->offset and
info->raw_len from uninitialized stack data or unvalidated values,
allowing out-of-bounds MMIO reads in qfprom_reg_read().

Validating and parsing each child once into a temporary array before
registering would eliminate both the TOCTOU window and the unchecked
re-reads.

> +	info->np =3D of_node_get(child);
> +	if (!of_property_read_string(child, "label", &label))
> +		info->name =3D label;
> +	else
> +		info->name =3D kbasename(of_node_full_name(child));
> +
> +	byte_shift              =3D reg[0] % QCOM_QFPROM_WORD_SIZE;
> +	info->offset            =3D reg[0] - byte_shift;

[Severity: Medium]
Does falling back to kbasename(of_node_full_name(child)) produce
malformed sysfs cell names with doubled @unit-address suffixes?

On FDT, np->full_name keeps @unit-address and
nvmem_populate_sysfs_cells() appends "@%x,%x", yielding names like
eth0-mac@0,0@0,0 that violate sysfs-nvmem-cells (nvmem_add_cells_from_dt()
uses "%pOFn").  Using of_node_full_name() as ABI is also undocumented.

"label" is also undocumented in the binding, and aligning info->offset
down to 4 bytes with bit_offset 0 lets two cells sharing a word and
label collide in sysfs with -EEXIST, causing nvmem_layout_register() to
call nvmem_device_remove_all_cells() and wipe all cells on the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-nvmem-byte=
-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com?part=3D2
