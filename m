Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714348;
	b=UP08FARpnGSMkp5eLpT39IaoxIdVBUDigD30k29DrAExFiCQE+EaD656CHqe3KIn6eXN
	 xPIHq66ufAgfhQDAgfp6IeDLlRyQXPo94RWgZ9sknf+9VBT3+qsvWlLtuN5Hh+bPU24S1
	 myN153r1ngTce/7swIGh7T2ekffBhA7u6FcEYUibbhSGiCZFBGuw60jBykcR2DEV7Dl+d
	 EIXg4rVdZGWeqMZJJ5Uw9OGIqBNdK8FxPDgQJnnp/jzHJznGKsucxm5MhANWMUu1ZT7ud
	 ilR/BwMBcyTUlz1Nz//OAQYAbYbm2mgD7kNliiCaQOn+qhG9rH6Nd1r7Dpb7XofInMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=19wdxLg1jpAfTEgFBp/J0HcH6ijrahrarnNmqbwZC1I=;
	b=zOniZvSy8tYwIDsp7Rsk0FB9kslHxtaV7GKAf0QfGJk2nZYXXpeBT6BGNlfXlrPHOJeh
	 p0r6ADqg8E7nj2MLJI0laf8zmcDjYeOaFZ7AhpEr5OenNm2jRCa9rtBKWCyNh8JSlB6kU
	 mmzKj1BMy8J/lTIaCtFv8YJzbRJKLOZEJ7xG+Vy+8aPq78UTswzwbo+OzF6NvzKdFjXBs
	 A/qlcjOnmTTQ99v+rHjD/T64Ij4bj2p3q76w8MyB2qXTVNx7F4XBMQdUWz1gn0DJngGQV
	 XryaX5nqMYwCk62KBrz/7pOZKJ45MAvcI8frhd1AAUb+C5SkC9TxcyaOQCBrFrx6bnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieYdITJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A12606A31F;
	Thu, 31 Dec 2026 10:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieYdITJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1EC1F000DA;
	Thu, 31 Dec 2026 10:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714348;
	bh=19wdxLg1jpAfTEgFBp/J0HcH6ijrahrarnNmqbwZC1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ieYdITJCIoHxfMZFeNOpT5wk7RH3d+OsC1VhKux61vclHVzC8IJtJUt0vlNUfPQuH
	 FCjebXdUrLpSliDQWPUTNUhVDzFGelpsgXc9vMuwWLMd61dzkubWidBiAtsfqp9hB9
	 1Dt3NavLvQ8XhcMOJUjIbur3qo3l5ySEbRPE/Iihbb2TMbVLHNSty6ZpSMChjg5AIC
	 tGp09Byr+1gUua8EiIFg9dYPPvyF92Tubbibc87kPKFd965BYsfGXiemzmTSeS4v1E
	 ziCMSQfP7Fa97vLFgvZclwpHSlXjWtG8quI8BQ+uBds3CJuiQ8kOjKrUOWsc2JWkE9
	 FOmW78GMO9qVw==
Message-ID: <sashiko-outbox-293868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/6] thermal: add hardware-binning trip-point
 filtering support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-thermal_bin-v5-2-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-2-215c58f5d3ec@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:52:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thermal: silent fallback and unenforced hw-bin pairing in
  thermal_of.c
- [Low] MAINTAINERS: redundant hardware-binning.rst entry under THERMAL
--

commit ed48b921ca6237d34d535b7265e2b05246e1e067
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

thermal: add hardware-binning trip-point filtering support

This commit adds thermal OF support for parsing the thermal-hw-bin and
temperature-bin-millicelsius device tree properties to select per-SKU trip
temperatures or filter trips during thermal zone registration.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 89e33ec33fda7..05082e2512bee 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28486,6 +28486,7 @@ F:	Documentation/ABI/testing/sysfs-class-thermal
>  F:	Documentation/admin-guide/thermal/
>  F:	Documentation/devicetree/bindings/thermal/
>  F:	Documentation/driver-api/thermal/
> +F:	Documentation/driver-api/thermal/hardware-binning.rst

[Severity: Low]
F: Documentation/driver-api/thermal/ above already covers every file in
that directory, so this new entry is redundant.

> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e9..8ed0d5654559d 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c

[ ... ]

> +static int thermal_of_trip_read_temperature(struct device_node *np,
> +					    const struct thermal_hw_bin_info *hw,
> +					    int hw_index, unsigned int ngroups,
> +					    s32 *temp)
> +{
> +	int count_temp;
> +	u32 utmp;
> +	s32 t;
> +
> +	count_temp =3D of_property_count_elems_of_size(np,
> +						     "temperature-bin-millicelsius",
> +						     sizeof(u32));
> +
> +	/* A matched hardware bin takes precedence over the plain property. */
> +	if (hw && hw_index >=3D 0 && count_temp >=3D 0) {
> +		if (count_temp !=3D (int)ngroups) {
> +			pr_err("%pOF: temperature-bin-millicelsius count %d does not match th=
ermal-hw-bin group count %u\n",
> +			       np, count_temp, ngroups);
> +			return -EINVAL;
> +		}
> +
> +		if (of_property_read_u32_index(np, "temperature-bin-millicelsius",
> +					       hw_index, &utmp))
> +			return -EINVAL;
> +		*temp =3D (s32)utmp;
> +
> +		return 0;
> +	}
> +
> +	/* No bin selected: use the plain property, which is the fallback. */
> +	if (!of_property_read_s32(np, "temperature", &t)) {
> +		*temp =3D t;
> +		return 0;
> +	}

[ ... ]

>  static int thermal_of_populate_trip(struct device_node *np,
> -				    struct thermal_trip *trip)
> +				    struct thermal_trip *trip,
> +				    const struct thermal_hw_bin_info *hw)
>  {
> +	unsigned int ngroups;
> +	int hw_index;
>  	u32 hysteresis;
>  	s32 temperature;
>  	int ret;
> =20
> -	ret =3D of_property_read_s32(np, "temperature", &temperature);
> -	if (ret < 0) {
> -		pr_err("missing temperature property\n");
> +	ret =3D thermal_of_get_hw_bin_index(np, hw, &hw_index, &ngroups);
> +	if (ret < 0)
>  		return ret;
> +	if (ret > 0 && of_property_present(np, "temperature") &&
> +	    of_property_present(np, "temperature-bin-millicelsius")) {
> +		/* No group matched: keep the trip at its fallback temperature. */
> +		hw_index =3D -1;
> +		ret =3D 0;
>  	}
> +	if (ret > 0) {
> +		pr_debug("%pOF: trip skipped: no thermal-hw-bin match\n", np);
> +		return ret;
> +	}

[Severity: Medium]
Can a malformed or unpaired temperature-bin-millicelsius property silently
fall back to temperature here instead of failing with -EINVAL?

of_property_count_elems_of_size() returns -EINVAL for an absent or
unaligned property and -ENODATA for an empty one.  Gating the matched-bin
branch on count_temp >=3D 0 lets a malformed property fall through to the
plain temperature fallback and return 0 without an error.

thermal-zones.yaml and hardware-binning.rst require thermal-hw-bin and
temperature-bin-millicelsius to be paired, but unpaired properties are
not rejected: thermal-hw-bin alone skips the trip on mismatch, and
temperature-bin-millicelsius alone is ignored if temperature is present.

Resetting hw_index =3D -1 on a non-matching fallback in
thermal_of_populate_trip() also bypasses the count_temp !=3D ngroups and
format checks.

Documentation/driver-api/thermal/hardware-binning.rst also contradicts
its own pairing rule in the Platform driver API section by phrasing
temperature-bin-millicelsius as optional alongside thermal-hw-bin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-thermal_bi=
n-v5-0-215c58f5d3ec@oss.qualcomm.com?part=3D2
