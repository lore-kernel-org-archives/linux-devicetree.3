Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696907;
	b=t6bXjRq+9da1JU4dW7te0REAmviiMNdf0x8UeSlTy0MN0vxXm6VxFfVAoeeOeaGiBee1
	 LGpUGtBevKV4/B97KysZH9iRdMOiU8EX9La6+ZZXRt4M4Bh4xVhmX7TfiufwIW/Oz+RGJ
	 lgTFhCx09uyEF7o3Vvty+uYzDISZ90pqEs/J4UwXc0nWLI6KDipeWvHo6nG7CLiMuHGkS
	 L2cbbW1jWijMNjAP+oGlqNHcoKY39xjUatxyA6qDQamYGX6dUna6epDC4ROlWv4eO7LyR
	 pgW+o+JbGYstd2ZbkP9wSiRE05Zz5jwLE6/4458GFgm/ntg3OSQ0tTNsv58oksYPv4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QLIepIueYocca+Q/fRTcRwauXVcZjP8rjSTh+AgePDw=;
	b=nVo5Ni8mdWJ52op4IMlcjhQsWUvR+X74dOVNBn7G82HGe8q2RP5Pqu1S9zdvIsuZX/Da
	 yLgtMafS/gZi2YXoU9NOptSLSxhdu8aPbNeVRtc1nM3WM12BEQFd3AmzALlKPZbQruGyT
	 mnWYlDl675EOg7/OCiqRBh2A4D9mqayyw7mlwAfjU1d6wssDoSzXQmqOgWXUjOWtWyTnE
	 2qINvk56TA77DpPlkgg46pTwu1QZI12ESY7NJCRhYKb1LRHgeWmdqZp0DFbPbh4nrp7uh
	 /4t/HjYbT/YU81rk0Ws17P4KtqfPdjuND77yzJseqLaTVJJV//lh10LSjGXPCJoflVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTWVUMes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C87606A334
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTWVUMes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098731F00A12;
	Tue,  8 Dec 2026 02:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696907;
	bh=QLIepIueYocca+Q/fRTcRwauXVcZjP8rjSTh+AgePDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HTWVUMesSh1Ua6CAjYkfwqaxwTvqvBUCx9ZcslqwqdMXHeShBOaKY6aD106KsWX6o
	 jTber5wbolMzKHEbJ0nTQIYX/hkWLj0JAOjAGG9OoxGZKgeCvtfFZEP2bLEZKfqPXQ
	 Ltdjx1ooViHPQyp3Ry37cbA0wZuTPkS7bmtfDIFZQOiMW0bkt6XRQQ6imx+QWBU3nJ
	 W8519l+JD5j/rNSce744SWvwZsCJgdufQWlmIeQL9OPNDFUnK30O67WNaQze+VJab9
	 mCo/LsepPdFiWTgzsR9zZduxhr0x/s3I+051s9oCJ0aO/lJB568SoYzKbwxm0mpD3R
	 lQvAA8zXaIDxQ==
Message-ID: <sashiko-outbox-255635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] iio: ABI: add docs for admv1355 sysfs entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-10-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-10-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:28:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] iio: ABI: filter_preset read docs contradict
  admv1355_get_lo_filter_type()
- [Low] iio: ABI: filter_preset write docs omit LUT page selection and
  -ENODATA
- [Low] iio: ABI: sysfs-bus-iio omits admv1355 I/Q label/parent and temp
  label
--

commit 3d49ed72bafc6be6927b2141965215c0ed3ccad1
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: ABI: add docs for admv1355 sysfs entries

This commit adds ABI documentation for the ADMV1355 driver's
device-specific sysfs attributes, extends the generic filter_type ABI,
and documents additional standard altvoltage attributes.

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/=
testing/sysfs-bus-iio
> index 83eb616862ea4..3a6838991f64d 100644
> --- a/Documentation/ABI/testing/sysfs-bus-iio
> +++ b/Documentation/ABI/testing/sysfs-bus-iio

[ ... ]

> @@ -2190,8 +2206,10 @@ Description:
>  		Raw counter device counters direction for channel Y.
> =20
>  What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
> +What:		/sys/bus/iio/devices/iio:deviceX/in_altvoltageY_label
>  What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
>  What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_label
>  What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label
>  KernelVersion:	5.8
>  Contact:	linux-iio@vger.kernel.org

[Severity: Low]
Should this also add in_tempY_label, in_altvoltageY_i_label, and
in_altvoltageY_q_label here, along with in_altvoltageY_i_parent and
in_altvoltageY_q_parent under the parent entry?

admv1355 sets .read_label in admv1355_info and defines an indexed
IIO_TEMP channel plus modified I/Q altvoltage channels with .parent
pointers, so the IIO core exposes those attributes and ABI checks such
as get_abi.py will report them as undocumented.

[ ... ]

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355 b=
/Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355
> new file mode 100644
> index 0000000000000..0148d3b92f633
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355

[ ... ]

> +What:		/sys/bus/iio/devices/iio:deviceX/filter_preset
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_hardwaregain_pre=
set
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Index of the predefined filter settings, or hardwaregain, preset
> +		applied by the device, such as an entry of a device lookup table
> +		(LUT). Writing a non-negative index applies that preset, and
> +		writing a negative value stops applying presets, reading back
> +		as -1. If the presets are selected by hardware, such as input
> +		pins or a sequencer, writing a non-negative index only enables
> +		them, and reading returns the preset currently applied. While a

[Severity: Low]
Does writing a non-negative index really only enable hardware-selected
presets, and should -ENODATA also be documented here?

admv1355_set_filter_preset() unconditionally selects LUT page 0 or 1
from preset / 32, so the written value still switches the active page
even when pins or a sequencer drive the pointer, and clears RF filter
bypass overrides if the LUT is already enabled.

Both admv1355_set_filter_preset() and admv1355_set_gain_preset() also
return -ENODATA when a non-negative preset is written before a LUT is
loaded, even though *_preset_available lists the full index range.

> +		preset is applied, reading the attributes of the settings it
> +		controls returns the applied values, and writing them returns
> +		-EBUSY, unless the device can override the preset for that
> +		setting: the written value then applies until a preset is
> +		written again.

[Severity: Low]
Can reading an attribute controlled by an active preset also return
-EBUSY instead of an applied value?

admv1355_get_lo_filter_type() returns -EBUSY whenever st->filter_lut_en
is true, because filter LUT entries hold raw LO filter settings that
cannot be mapped back to narrowband or wideband.  This description could
note that reads may return -EBUSY when the preset cannot be represented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D10
