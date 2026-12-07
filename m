Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645099;
	b=L8UD3Z/Ks1CPLo3jdsD0nhmIvMvzE99hFcNtCbIRLNOWu+ezkerqxXmD9Cghs1YO/j5Y
	 4f/ROePFcDOfydXBR1AARfpTqv++LPl6nh8oP/OPJqTj5R/Wy/wMNUpFmtmCiyNIk6M5+
	 WB4q9wmLFvbBHjg2MrAncXIIc0F/MBAtB4oc3B2Q75bFdW3ylVbRpAI7sp2BuH4ds2A71
	 189iErStUbQo5AOk6L0ayuv8MkDPQjml8NQ9pvj9EVLBOT8fb8iUAVMFOlEWRU+Cbrzz9
	 VugsUJp8vvdaAFKC1rUwL76BN7CVKpdFS/xZFAHrYFfxCu3/uUPSDA4zHG/2/NnZNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jeSxAKy/HsyGydwRHIBIMtvciH6gQPmF1z2+uVAhrWk=;
	b=TQQuT+VmCVXKr5iHLf2sqDItPvXElGPnCfzmShetKvozikab3SN/yLmIYjNOHuZAMDXA
	 5oaua9hmoGv8Gxv3bwFIxgxAcs7vB0yvqijaSDy96UYmtKSKzz0oqhPlhTHv43tn9ctgv
	 2mJUDYrdf9CUe4zfoxChNRfk8KmbOQTFbC216YwsUJXKJh1EZnklS/e9P11f5TfGCOk/J
	 Ql5ShcUKET31T7c2+soxu0T2I2MNjGxN0KGNVgf1PCljEzAmhMCb/Zz2OgL5DI1DFAnrR
	 +t7IK39MFgaYeDxuPullEaW8hrCcqu6cNa/CAobc8JXmeNAkFMsUQWAvNwNS5AG3Qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXWW17H9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF1E606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXWW17H9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8809A1F0093B;
	Mon,  7 Dec 2026 12:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645098;
	bh=jeSxAKy/HsyGydwRHIBIMtvciH6gQPmF1z2+uVAhrWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oXWW17H9pDZ9aKXPXLGS8X50rMCII49yl9oB+/i5fheeI8WLUEsPtLodQeko2ekbG
	 4V2MMterH3US8zo/dUSRd4J7nC0ckWwkuamPSuDWOr96wk1TKxqoWO7Q8aVHjZ4rl3
	 KJ3HtuKTVd9b6GxdTGmPeGKeqKruf+cos5lz7zoFuZ0eawoJrBNZSqWyfgtAIfxx3I
	 YLs8hrlLaDFSprDUp4pwZeXTIlXutf5P0xOFqsj7QdxUClqso88XSW37cVMZzeOzYy
	 GoTCHSrVfDsC08x/GrmbqqDtcihP1A9S2V4g03qJ1EII8Bv2aeaf2f2i0V0yeccUHT
	 rDr52xQnxOIIg==
Message-ID: <sashiko-outbox-253974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-5-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-5-a2598b14abbb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:04:58 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: 8-byte QFPROM slice breaks DT modeling and
  ABI
- [Medium] nvmem: qcom-eth-mac: parent-devm priv leaked on errors and
  rebind
- [Medium] nvmem: qcom-eth-mac: premature
  fw_devlink_purge_absent_suppliers() drops links
- [Low] arm64: dts: qcom: eth-mac cell unit addresses mismatch reg
  offset 0x0
--

commit 45763e99cb994b3a5d46b12aed64edffa8a03866
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses

This commit adds an 8-byte QFPROM eFuse node in nord.dtsi using the
qcom,efuse-eth-mac nvmem-layout to expose the EMAC0 and EMAC1 Ethernet MAC
addresses as nvmem cells.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index fdbe290350ddd..8804629a99745 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
>  				    "llcc_broadcast_base",
>  				    "llcc_broadcast_and_base";
>  		};
> +
> +		efuse: efuse@360d4320 {
> +			compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> +			reg =3D <0x0 0x360d4320 0x0 0x8>;

[Severity: Medium]
Does mapping only an 8-byte slice at 0x360d4320 as a standalone qcom,qfprom
device conflict with adding the full QFPROM corrected region later?

qfprom_probe() claims reg entry 0 exclusively via
devm_platform_get_and_ioremap_resource().  A future node for the enclosing
QFPROM corrected region (such as TSENS calibration or speed bins) will fail
probe with -EBUSY unless efuse@360d4320 is removed, breaking DT ABI.

Widening this node later does not help either: of_nvmem_layout_get_containe=
r()
allows only one nvmem-layout child per NVMEM device, and
qcom_eth_mac_add_cells() registers every child under qcom,efuse-eth-mac as a
6-byte Ethernet MAC cell, preventing non-MAC fuses from sharing this node.

> +
> +			nvmem-layout {
> +				compatible =3D "qcom,efuse-eth-mac";

[Severity: Medium]
Can qcom_eth_mac_add_cells() leak priv allocations on layout probe errors or
sysfs rebinds?

In commit "nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout
driver", qcom_eth_mac_add_cells() allocates priv with
devm_kzalloc(layout->dev.parent, ...), tying its lifetime to &nvmem->dev
instead of &layout->dev:

drivers/nvmem/layouts/qcom-eth-mac.c:qcom_eth_mac_add_cells() {
    ...
	priv =3D devm_kzalloc(layout->dev.parent, sizeof(*priv), GFP_KERNEL);
    ...
	ret =3D nvmem_add_one_cell(nvmem, &info);
	if (ret) {
		of_node_put(info.np);
		dev_err(dev, "failed to add cell %s: %d\n", info.name, ret);
		goto out;
	}
    ...
}

If nvmem_add_one_cell() fails, or a later cell fails after an earlier one
was added, priv is not freed and leaks until the parent NVMEM device goes
away, while earlier cells remain registered on nvmem->cells.

Because nvmem_layout_unregister() is an empty stub, unbinding and rebinding
the layout driver also leaks new priv allocations and appends duplicate
cells on every cycle.

[Severity: Medium]
Should qcom_eth_mac_add_cells() avoid calling
fw_devlink_purge_absent_suppliers() on child cell nodes?

Calling it on each cell node during probe invokes
fwnode_links_purge_consumers(), deleting consumer links before
device_links_driver_bound(&layout->dev) runs.  Driver core then never
migrates those links onto layout->dev as managed device links.

As a result, supplier/consumer suspend, resume, shutdown, unbind, and
sync_state ordering is lost for Ethernet consumers of eth0_mac and eth1_mac.
If nvmem_populate_sysfs_cells() fails afterward in nvmem_layout_register(),
the cells are removed while the consumer links stay purged.

fixed-layout.c uses the same registration path without purging consumer
links, letting fw_devlink_pickup_dangling_consumers() handle them on bind.

> +				#address-cells =3D <1>;
> +				#size-cells =3D <1>;
> +
> +				eth0_mac: eth0-mac@1 {
> +					reg =3D <0x0 0x6>;
> +				};
> +
> +				eth1_mac: eth1-mac@2 {
> +					reg =3D <0x0 0x7>;
> +					qcom,byte-mask =3D <0x5f>;
> +				};

[Severity: Low]
Why do eth0-mac@1 and eth1-mac@2 use unit addresses @1 and @2 when both
have reg starting at 0x0?

A node's unit address should match the first address cell in reg, and
eth0-mac / eth1-mac embed instance numbers instead of using generic node
names.  The binding in qcom,efuse-eth-mac.yaml also restricts unit addresses
to decimal [0-9]+ rather than lowercase hex [0-9a-f]+, rejecting hex offset=
s.

Since of_nvmem_cell_get() already supports #nvmem-cell-cells =3D <1>, a sin=
gle
generic cell node at @0 spanning the 7-byte region could serve both EMACs
via cell index specifiers without overlapping reg properties or fabricated
unit addresses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nvmem-byte=
-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com?part=3D5
