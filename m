Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392800;
	b=V6DXEGxFdpymoXPH3xZAsHXydaNQp3LSuzENGMcv6wwCZx/dv2gwjqWYRm+YJeLDHWUQ
	 E++YLB7DxoVtfslhUKQcJK3CtovkX89qgwMVvrmlstNER+BjiTz9mPnhjKPd8zbEtCZWn
	 5WiJP0Je4Q+Jvh7if83fiR8RjrpwVuxNCVnlyN8axuAWYcyhAp6CeSYwxn8/1QKVBo7o6
	 qFxrjfHukRffNUWw1L0orhyLjRB8DwG+E5ccdK2ZjHSGMHUtYh4pT8J4z24YlFoBFEELF
	 jTSily5iYVNWxxRpTNBuq5I4VfcV/tU33KXEAE20A78Y0Z+sl/ddk+xmjcaoIv4UDJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6O727qIn6+p06OQzX6ZBOevgp6QahtPaA8mOInzPMwQ=;
	b=DJ7/Xgo3C3RfnFzObjNjp5lvEhUHQL3lyg8aqTLosHFGC3NW//CES63xNKNrWWoFSXHC
	 BVCRUV3hGF1DUwZruD9ZnFe9BeARBf3t/Zaad8cNcrl3Y4dxK1CygdbHtJ4vjdMEkWqID
	 63tZ4MPHD9maV02qJhsxJxjLERw2tf+dbCuk8agdZBv1/hgEYb2ztidchAdbYRy+sqn2N
	 y3Egxaz5BGDTUQMPG/3OjrFmMWtj9yrDNGEH+F+r2gpadGwyZVW61RU8ijFas5ZgVNYNH
	 mpiSZY1hpyst1gYIlZ55XdMPTuQr1OvOCviXFESwZM5J7oJdPjhiu5oPqR2yQXFx4jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuEghgKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3124B606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuEghgKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4DE1F00936;
	Wed, 16 Dec 2026 03:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392800;
	bh=6O727qIn6+p06OQzX6ZBOevgp6QahtPaA8mOInzPMwQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fuEghgKJhe80A+J1U9a/f0LJ64mbutPglfmWLfzLULtexKIgb3O2LgUUThODHn2FW
	 S7fz3fLt9YcF5GOMEcdxzTbWZ+y3SSkqg/LaFxVsWqYDtS3o1m/n9p6raS21FKFTQ6
	 OA3VSAE25IIYxkWDulMVOar3/lROX8mTORdeLkkUzQ+yB9nGOSVLC0QRp7IfDEVbqF
	 jkzx0vs/CAt/7Nq0mYC+cwT8ZK6Ryo3NJQWLGygXvq9xj5KhHPtTCF1WELRMdTmDGH
	 HlFNkJWAVxESrdro9gixDnzNTDZ2xTHO3B0BQ3kewe0J0tvbHiAvycnJU7av3LKqhJ
	 DJCpTjWuTB46w==
Message-ID: <sashiko-outbox-272011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/3] ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
 <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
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
Date: Wed, 16 Dec 2026 03:46:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ARM: dts: aspeed-g6: undocumented aspeed,ast2600-swvic node
  breaks dtbs_check
- [Medium] ARM: dts: aspeed-g6: driverless swvic mboxes defers or blocks
  ssp probe
- [Low] ARM: dts: aspeed-g6: swvic MMIO node placed under root instead
  of ahb bus
--

commit cee5b1e8e4fd73ee503ca328fa0a78502a9e08cf
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

ARM: dts: aspeed-g6: Add SWVIC and SSP nodes

This commit adds the SWVIC mailbox controller node and a disabled SSP
remoteproc node to the shared AST2600 SoC devicetree, wiring the SSP node
to two SWVIC mailbox channels.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/=
aspeed/aspeed-g6.dtsi
> index edf4b74f5aba4..3b2e66c2460e0 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
> @@ -72,6 +72,35 @@ timer {
>  		always-on;
>  	};
> =20
> +	swvic: mailbox@1e6c0000 {
> +		compatible =3D "aspeed,ast2600-swvic";
> +		reg =3D <0x1e6c0000 0x80>;

[Severity: Low]
Should swvic: mailbox@1e6c0000 live inside the ahb simple-bus node rather
than directly under the root node?  The other AHB MMIO peripherals in
aspeed-g6.dtsi, as well as the 0x1e6cxxxx interrupt controllers in
aspeed-g4.dtsi and aspeed-g5.dtsi, are placed under ahb.

> +		interrupts =3D <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
[ ... ]
> +			     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
> +		#mbox-cells =3D <1>;
> +	};

[Severity: Medium]
Does adding this enabled swvic node break make dtbs_check on every AST2600
board?  No schema under Documentation/devicetree/bindings/ defines
aspeed,ast2600-swvic (it only appears in an example in
aspeed,ast2600-ssp.yaml), committing an unreviewed DT ABI.

A reviewed binding schema for aspeed,ast2600-swvic should precede or
accompany adding the node.

> +
> +	ssp: remoteproc {
> +		compatible =3D "aspeed,ast2600-ssp";
> +		mboxes =3D <&swvic 0>, <&swvic 1>;
> +		mbox-names =3D "vq0", "vq1";
> +		aspeed,scu =3D <&syscon>;
> +		status =3D "disabled";
> +	};

[Severity: Medium]
Does wiring ssp to a driverless, enabled swvic node via mboxes defer or
block ast2600_ssp_probe() when a board enables ssp?

In drivers/of/property.c, parse_mboxes is registered as a mandatory
fw_devlink supplier, and no driver matches aspeed,ast2600-swvic.
device_links_check_suppliers() will therefore return -EPROBE_DEFER before
ast2600_ssp_probe() runs, even though the SSP driver never uses mailboxes.

Under CONFIG_MODULES=3Dy, fw_devlink_drivers_done() only relaxes the link
when driver_deferred_probe_timeout expires, delaying probe by at least 10
seconds by default or blocking it permanently if
driver_deferred_probe_timeout is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216033659.4648=
6-1-prasanth.padarthi10@gmail.com?part=3D3
