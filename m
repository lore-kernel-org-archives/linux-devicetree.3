Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245454;
	b=SSRCgFx9eCTHQ5jsoEq+S8qF64bPN0bKtTpQjnkF0K3Ax7xKNufTs2znsr+kWkPMCFPH
	 dki8aRin6QOtvsNI2ZsvMRO5K+pMUTA8RbslD3CGbO0GJfCo02YnHMZSaHII6qmrmaoon
	 CBwL+FUSexwS+CHkIQOEkLuy5IQMHBA7VbYu9v6Vpjyp9X7/8Z4qQZNnOkaUOlpbjOk+O
	 bf/BzS+Sz61Gc7o2LoONQwfgnyY4D1qqNt8MTwP/hREIFtSCtznat+336VxEADOJqe7tr
	 Jo6m5JnCC6GZgAZgeEHT+DaZCbmTyU9jmxTlInUx0lQIIxu3tI2W9TC/1BZfxPOf03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y8YWnKTW4vaPDWTlf7Bp1P7tfdkuao3h+Y5lvjUq1J0=;
	b=gGP5pKhOUHPcDPzYpS9QARqQDjNbGFICuSY41UkvvV1lp8ny8Y+KYEIp1uwWF8o3J+FR
	 y52UFIHD43a4W5ElMqf4fCFNSx955x8EMgROoPuFBVSY5LbnFYkhZt1sithXSACgz6DKD
	 l3yojh6RC2XInu9mdEyMIcdcigDFbRpZMQzuIILGueSkSNAkML2rEwUjRM/WnTyblQoju
	 eggzF4gwEQuv4Jkcwew0321dUC+iie4Tm6sTFmpCX440UgWUFVF+8CaVTMkdkFYezmJ2H
	 AWUUVgjIhreytbwExOgcJv1qpHgeNDkvMmIDB0q6QZ6I2Zp20a8lMJBGv8Ht9qV8ZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcUy4DWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E64606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcUy4DWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A6F1F01564;
	Mon, 14 Dec 2026 10:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245454;
	bh=Y8YWnKTW4vaPDWTlf7Bp1P7tfdkuao3h+Y5lvjUq1J0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NcUy4DWtU7yL10sakTJPrzPzmZ1Mr4dPEfVDuUIinBVYPQie6Am4KDjU8mawQ1E9j
	 w+zdN10/SKiVNUIa8VaMpifjaXzlQLLL8vWS3h4/GAuMzN+rDRxvws8awIAft+uQDK
	 3lC7xrEmiAPMo5fwkvy0facqr2vOfb/7TglGt56vXOUQe58RknvvVHU3oEiJ76QHx9
	 crwu3W4BtHAW6ONhRg763w49oV8ymznTWEpxBNGTCZrgZ2meJm4BsC0g0ISCD71enw
	 tpxjQ1EkoBmOxztSI/HS4R7SM2ZK+2LuEwzh8amP53uwaumyofBquUdZlYo9jSSVqc
	 0dRDUMMTVhR1Q==
Message-ID: <sashiko-outbox-268336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: i2c: Add NXP PCA9641 I2C bus master
 arbiter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214103954.6091-2-shivprakash.gupta@nxp.com>
References: <20261214103954.6091-1-shivprakash.gupta@nxp.com>
 <20261214103954.6091-2-shivprakash.gupta@nxp.com>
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
Date: Mon, 14 Dec 2026 10:50:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: i2c: nxp,pca9641 omits hardware pins and describes
  driver
- [Low] dt-bindings: i2c: nxp,pca9641 example uses edge IRQ for
  level-low INT0
--

commit caab89df75b6a93c358ea7f287824a5fa7c969e1
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

dt-bindings: i2c: Add NXP PCA9641 I2C bus master arbiter

This commit adds the Device Tree binding schema for the NXP PCA9641
2-to-1 I2C bus master arbiter with an optional interrupt and a
downstream i2c-arb bus node.

> diff --git a/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml b/Doc=
umentation/devicetree/bindings/i2c/nxp,pca9641.yaml
> new file mode 100644
> index 0000000000000..649a3f6d1776f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +    description:
> +      Optional interrupt from the INT0 or INT1 output pin. When provided=
 the
> +      driver uses interrupt-assisted arbitration (waits on LOCK_GRANT in=
terrupt)
> +      instead of polling the CONTR register. Either INT0 or INT1 can be
> +      connected depending on which upstream master port is used.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Should this schema define reset-gpios, vdd-supply, interrupt-controller, and
#interrupt-cells?  The binding mentions hardware reset and INT_IN propagati=
on,
and additionalProperties: false rejects any board DTS describing those pins
during dtbs_check (see i2c-mux-pca954x.yaml).

Also, the interrupts description documents driver polling versus
interrupt-assisted arbitration instead of hardware characteristics, which
Documentation/devicetree/bindings/writing-bindings.rst advises against.

[ ... ]

> +        i2c-arbiter@70 {
> +            compatible =3D "nxp,pca9641";
> +            reg =3D <0x70>;
> +            interrupt-parent =3D <&gpio1>;
> +            interrupts =3D <5 IRQ_TYPE_EDGE_FALLING>;

[Severity: Low]
Should this example use IRQ_TYPE_LEVEL_LOW instead of IRQ_TYPE_EDGE_FALLING?

INT0 is an active-low, open-drain, level-sensitive output shared across
multiple INT_STATUS sources including downstream INT_IN.  With falling-edge
triggering, interrupts can be missed if another source asserts while INT0 is
already held low (compare i2c-mux-pca954x.yaml).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103954.6091=
-1-shivprakash.gupta@nxp.com?part=3D1
