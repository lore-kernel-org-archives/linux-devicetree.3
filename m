Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655204;
	b=UQrlHB5eNRWouCujFyO/PAArz3CDLgzLvu1rtdskk/W5d1QOZQ/xQLBz1fssYh8GElCL
	 98GyS2pYpVJtY6lPVgnhwknkFDuFWDr6VehWwZnmw1hi8+Dxpk5/9cB25I6sugEBYsEM3
	 nlA5DkBOk4cz2+vuY/npo/Oiepa+BSlWWvSvlsHwTFQcWaKMXZ3c251JiOAoxFBwyTH28
	 q+i9Udw5NJfi9+0Ab7CBOC5gaPu3AnRjZHygy5L0vhbDLM0KuNHOwE7UQv54HBhBdCxcu
	 pj+cIpt1xwicl6TDvHFo+CC8f2JeKDPXUbgxrXT0Yx/BN1e/EpPYEk9/Z4Uq9IBdDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2OQjgrYWcWUasyCtPWUMnZqGige7VkHDbmhLWCe6FSs=;
	b=JOuGG9mMPvhs5PR6lK6WAgsIfPcyNiroBTo+9PJtknCcAq1Hun45a5vxc0buIYVjkCRE
	 PVSHDU23e/0NvEX9RZgl9rsqB7OWHorpvlOmA4SrGulXJQ8g87eEarcJ3Z0YweK8Li/15
	 CBOZAzW4OLuFyz2B/UsevZlu13Aerw7sZQgSvvpOXv9J7sNEl1LwamAoPsucFCgIVjktV
	 GnvD1oInDbr0e5u7kRdlM8+MqFygDgs2BlnCA0Y3eY/j/Y5FK3FK8DVYklCvQvxuFMq9y
	 CFOS8k125RZefgjK+5o0/0pJ6LN09cAMcayWOgHvdB2CdU7AG1TptDFCpyUVkQpEA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OneNLlU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B9F606A336
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OneNLlU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2511F00A18;
	Mon,  7 Dec 2026 14:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655204;
	bh=2OQjgrYWcWUasyCtPWUMnZqGige7VkHDbmhLWCe6FSs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OneNLlU9b2aZyfMbiHSAweL1NwQ6t8F8Yvwan8ODB7cV9+wQoSH4pPyLjBF2UURiS
	 ENbb9lFLYQlFZw4W9vInUOgY2+JTWe65fkH7YUPkZFHPzMgJpYjKJWhVRrEm6ylUVi
	 cphgLeOoyiWIqLZUqbc/xkow3SPGnX7EkBEvczuK4VRaim6hHmicUJI2NZRDsRkYKw
	 gEfyVNTT8PDYPIH1230ssoS8FnPaMMU78hNzPX6AtoraiP6k0IWb05bKk/RAThp1Jo
	 IOP1E639HspkADAgbaGGi5fDjS8n0p6OcTdBj3J14VRsulUSsdlKtnu2nNw9+3sB7J
	 Yv60b2+oaDyOA==
Message-ID: <sashiko-outbox-254291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: iio: magnetometer: add TDK-Invensense
 ICT-1531x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aurelie Fontaine" <aurelie.fontaine@tdk.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-iio-mag-ict1531x-v1-1-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-1-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:53:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dt-bindings: iio: magnetometer: wrong $id path in
  invensense,ict15318.yaml
- [Low] MAINTAINERS: mismatched DT binding and driver paths for
  ICT-1531x
- [Low] dt-bindings: iio: magnetometer: missing trailing newline in
  ict15318.yaml
- [Low] dt-bindings: iio: magnetometer: trailing blank line in DTS
  example node
- [Low] dt-bindings: iio: magnetometer: use generic magnetometer@1e
  example node name
- [Low] dt-bindings: iio: magnetometer: use additionalProperties: false
  without $ref
--

commit e4ba23b340dd98d20b3b824e1f4ca99974657c96
Author: Aurelie Fontaine <aurelie.fontaine@tdk.com>

dt-bindings: iio: magnetometer: add TDK-Invensense ICT-1531x

This commit adds the Devicetree binding schema and MAINTAINERS entry for
the TDK InvenSense ICT-15318 and ICT-15312 3-axis magnetometer sensors.

> diff --git a/Documentation/devicetree/bindings/iio/magnetometer/invensens=
e,ict15318.yaml b/Documentation/devicetree/bindings/iio/magnetometer/invens=
ense,ict15318.yaml
> new file mode 100644
> index 0000000000000..52bd75bd99219
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15=
318.yaml
> @@ -0,0 +1,58 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/imu/invensense,ict15318.yaml#

[Severity: Medium]
Should the $id path use iio/magnetometer instead of iio/imu?  Because the
file is placed under Documentation/devicetree/bindings/iio/magnetometer/,
this mismatch causes dt-doc-validate to fail during make dt_binding_check.

[ ... ]

> +unevaluatedProperties: false

[Severity: Low]
Should this be additionalProperties: false instead?  No external schema is
referenced via $ref or allOf, and writing-schema.rst recommends
additionalProperties: false in that case.

[ ... ]

> +        ict15318@1e {

[Severity: Low]
Should this example node use the generic name magnetometer@1e instead of
the part number?  Sibling magnetometer bindings and writing-bindings.rst
use generic device class names for nodes.

[ ... ]

> +                           "0", "0", "1";
> +
> +        };

[Severity: Low]
Can the blank line before the closing brace be removed?  It fails the
strict-mode blank-lines check in scripts/dtc/dt-check-style.

> +    };
> \ No newline at end of file

[Severity: Low]
Does this file need a trailing newline?  The missing newline triggers a
yamllint new-line-at-end-of-file error during make dt_binding_check as well
as a checkpatch warning.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312d..cb392c312ec68 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13995,6 +13995,15 @@ W:	https://invensense.tdk.com/
>  F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
>  F:	drivers/iio/imu/inv_icm45600/
> =20
> +INVENSENSE ICT-1531x MAGNETOMETER DRIVER
> +M:	Aurelie Fontaine <aurelie.fontaine@tdk.com>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +W:	https://invensense.tdk.com/
> +F:	Documentation/ABI/testing/sysfs-bus-iio-ict1531x
> +F:	Documentation/devicetree/bindings/iio/magnetometer/invensense,ict1531=
x.yaml
> +F:	drivers/iio/magnetometer/ict1531x/

[Severity: Low]
Do these F: entries match the files added by this series?  Because x is
matched literally, invensense,ict1531x.yaml will not match
invensense,ict15318.yaml in scripts/get_maintainer.pl.

The drivers/iio/magnetometer/ict1531x/ pattern points to a directory,
whereas the driver is added as drivers/iio/magnetometer/ict1531x.c.

In addition, Documentation/ABI/testing/sysfs-bus-iio-ict1531x is only added
in a later patch, so scripts/get_maintainer.pl --self-test=3Dpatterns repor=
ts
unmatched patterns on this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-iio-mag-ic=
t1531x-v1-0-e64942d73e49@tdk.com?part=3D1
