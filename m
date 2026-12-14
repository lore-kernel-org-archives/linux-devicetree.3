Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261612;
	b=uG9Xs1e9l5idRH5lRqU5WIZhBWCisoVsN/55Ny1gp03O3Sz5pViNKMnAfnKUpaPjOA37
	 DaW/URJtT2nt8ozKv9TnhSbQ6usaJU7+gxAl3ooucSgt0dgicKb+obGJB+JjfqLXdTrHk
	 1Yxl/BvNnAQNXF3crIotoCAoWbWmlxtGKbE40kEpwwddr6n1UZun0c9Lbf2ow8mLVmgAQ
	 ddW8c+ASjOgdP4In5RP7CL9H8JoqI0tSRDQ+9QEDgvJvgVznYJZGev5GQa3m5WWEt1nCI
	 4+1a8bfaPogbtI0MRp2C7H6NN8BbvBi5BERcarMpJ3LlmPIeeyYOoZjZSl1SImvTgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IrE6xBZvLVEpZ1NM35jVjiEFO39hJCOEIizpLVMsanM=;
	b=BVBIIJBL4JkYalj2xitncnNKtMZv8J4hiLeruCrb7pqLdiX8J7ojKFzG9wYfpnIfaWTE
	 ACSXufGj05CKd/ue+qffRlBXnr67sF51czGJ8TxifSzE7VjLOhml31Sp2v4b6LNhlO94/
	 ERwPbBNv5Fh4nz4oWv9729zWSbKSaZJmyxzhd9/z2vNmU34+WRU4zETKAPQvU2jVWPyca
	 k8yS/VvzgpxxZligGeBFk7rA6NkcdpfrLYzpbgnG7MZIGvZHR4Zsk5ebOGiVuD3JmwtxF
	 sFg5H8ao+ldo0m4EQT4FLZ0UbTy145fRRSG18R2iIywBAS8ulRuaG7fkPZyfEDKz0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDqAzNQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019FE606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDqAzNQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665401F01568;
	Mon, 14 Dec 2026 15:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261611;
	bh=IrE6xBZvLVEpZ1NM35jVjiEFO39hJCOEIizpLVMsanM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jDqAzNQc1Qkq0MJCkjsDTxtxkxOM2zMyDC4YfVAjPyGVRa+B5T9VBkZjREAw+XuhT
	 oMTvZBmd6DMK7w1egg3mIjere62LVAYtf7lmFYmeoCQskNKwRkZhB2kK76agW2hYAl
	 X4/oftQUUtKWOCnvD+y4LrEy/SArO5dPycGbIdOc4dQmrJRS51UZJZG+d1QdfkIYtB
	 Ry/h887Iy4c/057hE1Da0n12LrHbmXAEyR1cImBXOB0tlN8wdfCHgBoZ8VrH5h0a2q
	 dAAeW0t0WiFpa7H/IQhXeVlLE1CiYtQDBbuQ29BCgkvdRhZQrS/IhS63pE2kURCJWI
	 pzjTYsR09crOQ==
Message-ID: <sashiko-outbox-268842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/6] arm64: dts: qcom: nord: Add MPAM MSC nodes for
 the L2 caches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yin Li" <yin.li@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:20:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: nord: place MMIO L2 cache nodes under soc@0
- [Low] arm64: dts: qcom: nord: use cache-controller@ generic node names
--

commit 4f7fb36a31084e59a2be91c2888cc19bd10def72
Author: Yin Li <yin.li@oss.qualcomm.com>

arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches

This commit moves the three L2 cache nodes out of the CPU nodes to the root
node and adds an arm,mpam-msc child node under each L2 cache.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ed6ef7bdc4961..c57edbec49322 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -348,6 +330,60 @@ domain_ss3: domain-sleep-0 {
>  		};
>  	};
> =20
> +	l2_0: cache@19870000 {
> +		compatible =3D "qcom,nord-l2-cache", "cache";

[Severity: Low]
Should these three L2 cache nodes (l2_0, l2_10000, and l2_20000) use the
generic cache-controller@<addr> node name instead of cache@<addr>?

Devicetree conventions and /schemas/cache-controller.yaml# (referenced by
Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml) expect
cache-controller@<addr>, matching the arm,mpam-msc.yaml example and all
other MMIO cache controller nodes in arch/.

> +		reg =3D <0x0 0x19870000 0x0 0x2000>;
> +		ranges =3D <0x0 0x0 0x19870000 0x2000>;

[ ... ]

>  	firmware: firmware {

[Severity: Low]
Should l2_0, l2_10000, and l2_20000 be placed inside soc@0 rather than
directly under the root node?

soc@0 is a simple-bus whose 1:1 ranges cover 0x19870000..0x1b871fff, and
it holds the other SoC MMIO peripherals sorted by unit address (between
watchdog@17826000 and remoteproc@1f300000).  Placing these nodes under /
splits the SoC MMIO hierarchy and breaks top-level node ordering.

Moving them into soc@0 does not affect discovery:
mpam_dt_create_foundling_msc() scans the whole tree for "cache" nodes and
of_find_next_cache_node() follows next-level-cache phandles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mpam-resct=
rl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com?part=3D6
