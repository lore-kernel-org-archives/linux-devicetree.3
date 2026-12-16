Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451682;
	b=tTRIZ7AdVRVlD7sNkH++Xtk8nsG1E+ZrePkYJ3JAFFr1lfuQ0J/xWtG7bDsYSJ6L00xr
	 phkJzQsa7DbySoPuKoNftfQbxK0Ts1hW/gP76ZK4chW6qsv6SxORHaviaQlBFRjaOI0uM
	 GSIw2EmyDVxVw3ebnUL2DTIMueIbYhvilom7Y544zeP7jBUK/zb8+8okJZoQFEtgxCEMn
	 w06/sVm8MUqlbxAKnHmJqdove9aLZ26ssJ+47k1r7Jz/asT8AH9gyVPC8D5JqCKOXZUvk
	 /nJlvmw9d2QEsfmwsCl21KDteVtRNhlJfdUeNzD5xwS2A6kY8MSQiB8huBqZRfAS58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2WRova/yA72msDqkRzL32ZqFdKFWIyUJjg+0ijKBsqo=;
	b=WFclAQtnPudUxsUFEi9kw8b+YtQHBBhxNYFkIY6aZmJLNGTVZa+kDwKtJk3slJXA9RFM
	 Y7t1hFqUSjw4WDP4HHdHxisPlclEOH8jhWb22UHjpfneOSr75swpmFtGqLa3gHWFhGrA5
	 UtHWRCYEwmRzAc+pWfK8zVmVh5NPL5lDkdpA7pRstJ778S9awseR4Eu3NmWzl9lngFfak
	 qhsbcP4aP5zvAJEhVFNKTB70K1cphteVO2lW0kF/zsE9SW3zr0Dkcz0CTSOXjP7VkbLF3
	 Gp28Vt306szixuB9T3iU8tIn1A4A5cBZ/bLEMJEfi0TVV3n+2VCE9lZgFb1IK8A7Mew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKhb5Fml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBD3606A68E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKhb5Fml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CCB1F01569;
	Wed, 16 Dec 2026 20:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451681;
	bh=2WRova/yA72msDqkRzL32ZqFdKFWIyUJjg+0ijKBsqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IKhb5FmlmTJsw8A5cZYgUCy1AHEl6kEOgnKJXLQunqGiehiBtFwCgj7McMIwprgUs
	 AV0k9PAzG5RDcJu+l5PFlpAlVG6BaWt95aOqhNdQtEDXm272+zI+/mUmswwXz2xZH0
	 FNyzS9I7pN0CxgQOkY3QQuldz9iaCPY+8Y2HGitnFDMjc8nCYPIzW7KsHC+3qlGNz/
	 8Lf9ElVj8YWyeu00NYlDTboiTG3WMP9USko3C7z6tzgoYXRq2Mpf0SP2LGUzO4o/45
	 WQoRkOMo2ao7kBld6Wj1Y5sM7bKf6fTuXBlVSlhb5qkCzk82PEJamM3h7jVF110vtp
	 ozulaz18UhHiQ==
Message-ID: <sashiko-outbox-273794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Add
 ISP and IVC nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261216195910.3028043-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261216195910.3028043-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Wed, 16 Dec 2026 20:08:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: enabled isp and ivc nodes violate DT
  binding schemas
--

commit ea65e8e9b373f83ae8f7f9e560405909c1da8754
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Add ISP and IVC nodes

This commit enables the ISP and IVC device tree nodes on the RZ/V2N EVK
board.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts b/arc=
h/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
> index c43325dd1c553..b61fa5375d005 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
> @@ -265,6 +265,14 @@ raa215300: pmic@12 {
>  	};
>  };
> =20
> +&isp {
> +	status =3D "okay";
> +};
> +
> +&ivc {
> +	status =3D "okay";
> +};

[Severity: Low]
Will enabling &isp and &ivc cause make dtbs_check to fail on
r9a09g056n48-rzv2n-evk.dtb?

The ivc node in arch/arm64/boot/dts/renesas/r9a09g056.dtsi (added in commit
"arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes") violates
Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml.

It adds the undocumented "renesas,r9a09g056-ivc" compatible (the schema uses
const: renesas,r9a09g057-ivc), three interrupts where maxItems is 1, and
interrupt-names despite additionalProperties: false.

The isp node in the same dtsi violates
Documentation/devicetree/bindings/media/arm,mali-c55.yaml: it lists three
interrupts where maxItems is 1, and sets interrupt-names and power-domains
despite additionalProperties: false.

Should the binding schemas be updated first, or should the nodes in
r9a09g056.dtsi conform to the existing bindings?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216195910.3028=
043-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D2
