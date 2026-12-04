Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377257;
	b=ZOYroH6XNnOZKgpBOhjR8s+xoW6U80bIYRWYexLFZjGbKha6KKL8ffSus8AlJTVmB4hB
	 CHQH9mJAFSCoDIMxFvC4JszvE78D8ftTAbM+5aiVtf+t6Azr8fX54x916/yUWK97xGUjg
	 SHg2aN7xnG4OLcv5yZh1ac1MNv8wyx6jstpRvwlVQthm4p7N0NuY6Eh6xum/zsYXS4Mdl
	 6TcvE2fD1vHHel/pmhEtq/j+G3txRML25mVT6I5PEh3QzrGrCiym2EjwKDzZ3I7TYeX/R
	 A6vKF2oBAeFlmf+YD9S5yaK67tHHhKA1c3pj2H5LdItEOlO9otWKH4BVe0BJy9ADtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGdhEwVdIa8/Ncjt7WM+Vp7F7HxELsjeX0nfUt6S9DI=;
	b=eTudL7bdHn4wtCiqcuyuBj60b7B1HZ3f9bi25RUZceg4VFySetwp3WQ8tFdrrXrCspyA
	 j1K/kOX3U4BV5/dQ6Wz5m10gicpv2sz2ifqs88pZTHu4tgvyM8U2laSzn8yphJAyyW7Tc
	 IycAkQKizendVh74f1vohV6rUvOK+2qIdkX029MDcGnca8HV5GpuVDUuxU0tHPi4qN+03
	 1azi45nzyU70lwqCfFhJbqgFD6s+gzPsEcfo7bEBf2ee5ZwSC6JmoNB1ZdumNqXnXiGuO
	 zDhx/mBh3TrFSR3SGJI8GlBRU5mRZabEUf3eur7iqZAQJhUcN2AhJmtVFpmnn5GgNWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BKtwm5NB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HU/pc9P0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EDE606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EDE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BKtwm5NB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HU/pc9P0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H3mx1686638
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 09:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZGdhEwVdIa8/Ncjt7WM+Vp7F
	7HxELsjeX0nfUt6S9DI=; b=BKtwm5NBDDGOQToereyN9J9xJA4a1Dg2vSc66DON
	01UiCeNT80lJ5iaEO+iBdHFKe32dxT7443l0c8DNnNA8ChHWer/T2JFnrGyXiRco
	51vS7nf8zajHLi4HkC6ca0raqWMqXWcw8puCcX6W+7KpvcI0Ji5apk7oDbVNWenB
	E4z6RBUH1uURwE1xpeGkxKYNIavDKXTGv8gOJhs1wpUoWHqqFVnTo0bjnAK9Verx
	T1WUmabzHX3lWWoIpPbj3JUhqNOr/HOB0HMKMdYnOdVOVhXeAWerayybOTZYxH3x
	KsaTpIErRPjXHq2o+WaTtiTZTUBK7riz9MG6B+zyy6Nsfg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xrrx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:40:54 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d65ae19133so681285137.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 01:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796377254; x=1796982054; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGdhEwVdIa8/Ncjt7WM+Vp7F7HxELsjeX0nfUt6S9DI=;
        b=HU/pc9P0Al+kESnPlXUZS8WdtI9yRxavLQMtd+wsNxzg6qbKqOx8OL/X6UW+fMXa5v
         FEe1K0VM50GHSinvUy816KPXz6ETxM0+KiEMOtErLn2DlGPaFryRSHmaIRqUc3U+2EuS
         YSqVVL1yLGYcyfqLloRgVfl8/ICCPImTRaNCdRbxzw+VXSY0EerY4TWBW8+zxHNJnN15
         W4aeU5kZCdM4a/xjnGvbLuBzTUhjNFuPf4Yw0Rsozy2THHUToUWXMbDgifQr6uUA76g+
         bcB5S3mWRXcLFYsPC76kopQr92NbOQl5sHbJ7+67t+OEbs+BuSiQlqlC4VyaonPqGMZc
         13Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377254; x=1796982054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGdhEwVdIa8/Ncjt7WM+Vp7F7HxELsjeX0nfUt6S9DI=;
        b=dRZRdWOt93T9UWqtXe1BmDFU06VodOfZFJt/w9TIOwbYrrzs86w/kGrj2uR0HYTly7
         QYIKr3ZHam+hJWniJBD1UaQ/fiikR+XEJMk4QM5mV8XfpEEZ4lFNQ4ILp4COBnstPibz
         Pgj+Lp7uUlvaVm2ekkCLbePqY9+ys89wKabJj+oo+Gg9/IzVJuDkwm/IrobIxj+2knao
         wYZHrOP+sJ6iunwZNki/CmHL6N7cyNZTa3AHOie1ihhAppAhBx3KNUlSVzEC5siwhL9y
         9sfS85qrcxuG6If/KHRkUl6Qv/HKGh6ufpqo+4vJTEH8oq6RNdeuYGjiOAgwGekQuh0v
         CK2w==
X-Forwarded-Encrypted: i=1; AL+hErHGQ2pTfMd1T4TH0S9cOraVXERlzHofX09eirzLsgki+v2W86yDl9c0ZI8IpVkInmDVU4FYTC+fNDSu@vger.kernel.org
X-Gm-Message-State: APuU4Z/8E9G7kvSCKxByjrFwbl0/j7xLHhjfwsyU7VtkCTrdfmgTILWJ
	G8b/eDiXrHnGC6Jl1xnNbLdl97r92D3c1k+9UFdpwMfJUmHZdz6W8bmx6QBftMcAKoZLBJSHhos
	M9k/iMr4lypJKCMGKopQiigmu5Z5Eze64IZCeuGMFIW/d0FcrRtK6G+CUlLxu5u1j
X-Gm-Gg: AZFdTZc9hs71g6Diuhd9ndT7RUm7x5IvEWKtjXU+m/HGx7xiwrcNDEFl76gT2iPNILB
	HQzE32uCYRtLJ+1SKyj7NqywoCfQcK2zHAFTGhZWwvKG5/mjpNvi95hS425dkto0AFeLeV/qvB2
	XrSxQLx6fY8+vOtmYAiUjl9U5+KJlqgbIwbj4Hkt1kCX/d+ghPwLA8tE2ooG/lxM/5bbhDZrZXt
	VHv4PyojQ7QE8qF0bOS6jPM89v2VRc3NrefzdBl8ZE6w/xzXTsQC3/v6ZOB9rMmT3WZ4GEVRC48
	Z0tagj+/gqR/62fBJMdR/4304vYzq8oK2hhZFiDQvkVcJkjbfx687UrDn66aJMnvfhLp0PZNbkx
	pGRVLLD73AU8ktzp6m26L0U5eUuQJDjOI+fWnQALtX0sA0in5L1KjV2Nf5aKQNA==
X-Received: by 2002:a05:6102:441f:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7daec7abeaamr1078892137.18.1796377253895;
        Fri, 04 Dec 2026 01:40:53 -0800 (PST)
X-Received: by 2002:a05:6102:441f:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7daec7abeaamr1078878137.18.1796377253289;
        Fri, 04 Dec 2026 01:40:53 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm4396762f8f.39.2026.12.04.01.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:40:52 -0800 (PST)
Date: Fri, 4 Dec 2026 10:40:51 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
        daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
        marex@nabladev.com, changhuang.liang@starfivetech.com,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/4] clk: toshiba: introduce a TC9564 clock driver
Message-ID: <axKKo6AckJG9Wv0G@lore-desk>
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-4-elder@riscstar.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="8RA0WL13HvtHbZsL"
Content-Disposition: inline
In-Reply-To: <20261203200948.1595470-4-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b128aa6 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=ee_2aqc6AAAA:8
 a=VwQbUJbxAAAA:8 a=A3X21QyQ2rNNFa3SOUoA:9 a=CjuIK1q_8ugA:10
 a=_2tgxFhY2lO5Ll5CitoA:9 a=-aSRE8QhW-JAV6biHavz:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-ORIG-GUID: uGFmf15dzKuQB5ctEEaS8Aoi-4MrfUMU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX18jZkrBmV2ON
 RlchF+1HP105QgxH/rsVOlD7/iJIoURduzMscGgAcWNQL2oY1DdcIc9z2Azqr/cinSd+IEASG4M
 hVCSXibrLNay8AwWtgg8Y4c5TFnrbg+qp/MppYw7ozX7/LHWTie/iGFTTDlHsE6QDBR7lCkWcAe
 Y7NLDc5h6u1ILT2jyjbXfdsYOrNNXtCvXCwaHn17ced8kewF+lPC/xL5FVLag4dzvPq01byH2n+
 SqkskiD0Pmp2rRxx0F4Tu+yN8ttY2pcvk/5wr9HTDqqHigD3TV2wmbJK+ITs92/7MR4kX9/qtKG
 Y8x1pMjvkdexl3YmWPSG/9IicqNmH4RbKC6WUSlCeV2WpNGGUgvNalirXPbezF6Fnxf5xB+U00x
 Ffjmy0UB0EOkb3JT1DdKZrJqvVlLftS8Hw6tTRrnjNQlWSsZrU56x7egL7n319PdZCtvtUrson+
 EI0RaPaxTYzyQEWSPyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX0SdewkSrAAaZ
 Pq2bT+WfxtHNIahtL+C4oI67bwoMSeY7THAyPRZxvOnjKr5Cub6Y1yzXS6RHpVirPQgNOVr6DfT
 iCwKvPXbKwM2eiKoEJ+eEhNnVFO1yfc=
X-Proofpoint-GUID: uGFmf15dzKuQB5ctEEaS8Aoi-4MrfUMU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040038

--8RA0WL13HvtHbZsL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
>=20
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
>=20
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
>=20
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v5: - There is now only one clk_hw_onecell_data structure tracking
>       all clocks (and this is the only one used to add a clock
>       hardware provider).
>     - There is no longer a per-instance structure allocated for probed
>       clock devices.  All information needed during operation is either
>       static or is set up during initialization.
>     - Fixed rate clocks no longer have IDs.  They are identified by
>       their clock rate, which is unique (and based on a divider).
>     - Gate clocks now specify the clock rate they need from their
>       parent clock.  The clk_hw pointer used in registeration is
>       found based on that rate.
>     - Initialization of the fixed and gate clocks are no longer
>       encapsulated; instead, the probe function iterates over the
>       clocks to be initialized, and a helper function for each type
>       is called for each clock.
>     - The reset device is now created using an auxiliary device
>       helper function, avoiding duplicated code.
>     - A few bits of dead code pointed out during review have been
>       removed.
>=20
>  MAINTAINERS              |   1 +
>  drivers/clk/Kconfig      |  10 ++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-tc9564.c | 326 +++++++++++++++++++++++++++++++++++++++
>  drivers/misc/Kconfig     |   1 +
>  5 files changed, 339 insertions(+)
>  create mode 100644 drivers/clk/clk-tc9564.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 936d60a27dd3c..c6f26f750a5dc 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28798,6 +28798,7 @@ M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	drivers/clk/clk-tc9564.c
>  F:	include/dt-bindings/clock/toshiba,tc9564.h
> =20
>  TOSHIBA TC9564 PCI DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184ec..da547851c7c2b 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>  	help
>  	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
> =20
> +config COMMON_CLK_TC9564
> +	tristate "Toshiba TC9564 clock support"
> +	select AUXILIARY_BUS
> +	imply RESET_TC9564
> +	help
> +	  This enables support for the clock controller embedded in the
> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
> +	  reset device, which is represented as an auxiliary device created
> +	  by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>  	tristate "Clock Driver for TI TPS68470 PMIC"
>  	depends on I2C
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 99377a13ebc57..d67cfb6d623d3 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+=3D clk-si570.o
>  obj-$(CONFIG_COMMON_CLK_SP7021)		+=3D clk-sp7021.o
>  obj-$(CONFIG_COMMON_CLK_STM32F)		+=3D clk-stm32f4.o
>  obj-$(CONFIG_COMMON_CLK_STM32H7)	+=3D clk-stm32h7.o
> +obj-$(CONFIG_COMMON_CLK_TC9564)		+=3D clk-tc9564.o
>  obj-$(CONFIG_COMMON_CLK_TPS68470)      +=3D clk-tps68470.o
>  obj-$(CONFIG_CLK_TWL6040)		+=3D clk-twl6040.o
>  obj-$(CONFIG_CLK_TWL)			+=3D clk-twl.o
> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> new file mode 100644
> index 0000000000000..fb429d2ffe039
> --- /dev/null
> +++ b/drivers/clk/clk-tc9564.c
> @@ -0,0 +1,326 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights res=
erved.
> + */
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/bits.h>
> +#include <linux/clk-provider.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +#include <linux/soc/qcom/tc9563.h>
> +
> +#include <dt-bindings/clock/toshiba,tc9564.h>
> +
> +/*
> + * Two registers implement the bits that control whether our clocks are
> + * enabled.  These offsets are relative to the address space defined in
> + * devicetree.
> + */
> +#define CLOCK0_OFFSET	0x0
> +#define CLOCK1_OFFSET	0x8
> +
> +/*
> + * A PLL driven by a 25 MHz input oscillator provides a clock source to
> + * the chip.  A set of fixed rate clocks is derived from the PLL, and a
> + * set of gate clocks are children of the fixed rate clocks.
> + */
> +#define CLOCK_COUNT	(1 + FIXED_COUNT + GATE_COUNT)

nit: I guess this should be after fixed_init, gate_init and fixed_init
definitions.

> +
> +struct fixed_init {
> +	const char *name;
> +	unsigned int div;	/* Rate is PLL rate divided by this */
> +};
> +
> +struct gate_init {
> +	const char *name;
> +	unsigned long parent_rate;
> +	u8 offset;		/* Control register offset (0x0 or 0x8) */
> +	u8 bit;			/* Bit in the control register (0-31) */
> +	bool critical;
> +};
> +
> +/* Device IDs used for auxiliary bus reset devices */
> +static DEFINE_IDA(reset_ids);
> +
> +static const struct fixed_init fixed_init[] =3D {
> +	{ .name =3D "312.5MHz", .div =3D 4, },
> +	{ .name =3D "250MHz", .div =3D 5, },
> +	{ .name =3D "125MHz", .div =3D 10, },
> +	{ .name =3D "62.5MHz", .div =3D 20, },
> +};
> +#define FIXED_COUNT	ARRAY_SIZE(fixed_init)
> +
> +static const struct gate_init gate_init[] =3D {
> +	[TC9564_CLK_MAC0_TX] =3D {
> +		.name =3D "MAC0-TX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 7,
> +	},
> +	[TC9564_CLK_PCIE] =3D {
> +		.name =3D "PCIe",
> +		.parent_rate =3D 250000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 9,
> +		.critical =3D true,
> +	},
> +	[TC9564_CLK_I2C] =3D {
> +		.name =3D "i2c",
> +		.parent_rate =3D 62500000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 12,
> +		.critical =3D true,
> +	},
> +	[TC9564_CLK_MAC0_RX] =3D {
> +		.name =3D "MAC0-RX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 14,
> +	},
> +	[TC9564_CLK_MSIGEN] =3D {
> +		.name =3D "msigen",
> +		.parent_rate =3D 125000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 18,
> +	},
> +	[TC9564_CLK_MAC0_125M] =3D {
> +		.name =3D "MAC0-125MHz",
> +		.parent_rate =3D 125000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 29,
> +	},
> +	[TC9564_CLK_MAC0_ALL] =3D {
> +		.name =3D "MAC0-ALL",
> +		.parent_rate =3D 250000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 31,
> +	},
> +	[TC9564_CLK_MAC1_TX] =3D {
> +		.name =3D "MAC1-TX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 7,
> +	},
> +	[TC9564_CLK_MAC1_RX] =3D {
> +		.name =3D "MAC1-RX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 14,
> +	},
> +	[TC9564_CLK_MAC1_125M] =3D {
> +		.name =3D "MAC1-125MHz",
> +		.parent_rate =3D 125000000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 29,
> +	},
> +	[TC9564_CLK_MAC1_ALL] =3D {
> +		.name =3D "MAC1-ALL",
> +		.parent_rate =3D 250000000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 31,
> +	},
> +};
> +#define GATE_COUNT	ARRAY_SIZE(gate_init)
> +
> +/* Caller must free the returned pointer */
> +static const char *clock_name_alloc(struct device *dev, const char *name)
> +{
> +	return kasprintf(GFP_KERNEL, "%s-%s", dev_name(dev), name);
> +}
> +
> +/* Initialize the PLL (parent is the input oscillator) */
> +static struct clk_hw *pll_register(struct device *dev)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, "pll");
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	return devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
> +}
> +
> +static struct clk_hw *fixed_clock_register(struct device *dev,
> +					   struct clk_hw *pll_hw,
> +					   const struct fixed_init *finit)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, finit->name);
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	return devm_clk_hw_register_fixed_factor_parent_hw(dev, name, pll_hw,
> +							   0, 1, finit->div);
> +}
> +
> +/* Return the clk_hw pointer for a fixed clock having the given rate */
> +static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
> +					    unsigned long rate)
> +{
> +	for (u32 i =3D 0; i < FIXED_COUNT; i++)
> +		if (clk_hw_get_rate(fixed_hws[i]) =3D=3D rate)
> +			return fixed_hws[i];

nit: should we check even the name? What if in the future two clocks have t=
he
same rate?

> +
> +	return NULL;
> +}
> +
> +static struct clk_hw *gate_clock_register(struct device *dev,
> +					  struct clk_hw **fixed_hws,
> +					  const struct gate_init *ginit,
> +					  void __iomem *regs)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, ginit->name);
> +	unsigned long flags =3D ginit->critical ? CLK_IS_CRITICAL : 0;
> +	void __iomem *reg =3D regs + ginit->offset;
> +	struct clk_hw *parent_hw;
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/* Each gate clock's parent is one of the fixed rate clocks */
> +	parent_hw =3D fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
> +	if (!parent_hw) {
> +		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);
> +
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	return devm_clk_hw_register_gate_parent_hw(dev, name, parent_hw, flags,
> +						   reg, ginit->bit, 0, NULL);
> +}
> +
> +static struct clk_hw *
> +gate_of_clk_hw_onecell_get(struct of_phandle_args *clkspec, void *data)
> +{
> +	struct clk_hw **gate_hws =3D data;
> +	u32 id =3D clkspec->args[0];
> +
> +	if (id < GATE_COUNT)
> +		return gate_hws[id];
> +
> +	pr_err("%s: invalid clock ID %u\n", __func__, id);
> +
> +	return ERR_PTR(-EINVAL);
> +}
> +
> +static void reset_adev_free(void *data)
> +{
> +	struct auxiliary_device *adev =3D data;
> +
> +	ida_free(&reset_ids, adev->id);
> +	kfree(dev_get_platdata(&adev->dev));
> +}
> +
> +/* Create the TC9564 reset auxiliary device; called by probe */
> +static int devm_reset_register(struct device *dev, void __iomem *regs)

nit: this function name seems a bit too generic

> +{
> +	struct tc9564_aux_data *aux_data;

do we really need it? it is just a wrapper for __iomem *regs.

> +	struct auxiliary_device *adev;
> +	int id;
> +
> +	aux_data =3D kzalloc_obj(*aux_data);
> +	if (!aux_data)
> +		return -ENOMEM;
> +	aux_data->regs =3D regs;
> +
> +	id =3D ida_alloc(&reset_ids, GFP_KERNEL);
> +	if (id < 0)
> +		return dev_err_probe(dev, id, "failed to get reset id\n");
> +
> +	adev =3D __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
> +					      TC9564_RESET_DEV_NAME,
> +					      aux_data, id);
> +	if (!adev) {
> +		ida_free(&reset_ids, id);
> +		kfree(aux_data);
> +		return -ENOMEM;
> +	}
> +
> +	return devm_add_action_or_reset(dev, reset_adev_free, adev);
> +}
> +
> +static int tc9564_clk_probe(struct platform_device *pdev)
> +{
> +	struct clk_hw_onecell_data *clock_data;
> +	struct device *dev =3D &pdev->dev;
> +	const struct fixed_init *finit;
> +	const struct gate_init *ginit;
> +	struct clk_hw **fixed_hws;
> +	struct clk_hw **gate_hws;
> +	struct clk_hw **clk_hws;
> +	struct clk_hw *pll_hw;
> +	void __iomem *regs;
> +	struct clk_hw *hw;
> +	int ret;
> +	u32 i;
> +
> +	if (!dev_of_node(dev))
> +		return dev_err_probe(dev, -EINVAL, "no devicetree node\n");
> +
> +	regs =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(regs))
> +		return dev_err_probe(dev, PTR_ERR(regs),
> +				     "failed to map registers\n");
> +
> +	clock_data =3D devm_kzalloc_flex(dev, *clock_data, hws, CLOCK_COUNT);
> +	if (!clock_data)
> +		return -ENOMEM;
> +	clock_data->num =3D CLOCK_COUNT;
> +
> +	clk_hws =3D &clock_data->hws[0];
> +
> +	pll_hw =3D pll_register(dev);
> +	if (IS_ERR(pll_hw))
> +		return dev_err_probe(dev, PTR_ERR(pll_hw),
> +				     "failed to register PLL\n");
> +	*clk_hws++ =3D pll_hw;
> +
> +	fixed_hws =3D clk_hws;
> +	for (i =3D 0, finit =3D &fixed_init[0]; i < FIXED_COUNT; i++, finit++) {

nit (only cosmetic): I guess you can just do:
	for (i =3D 0; i < FIXED_COUNT; i++) {
		const struct fixed_init *finit =3D &fixed_init[i];
		...
	}

> +		hw =3D fixed_clock_register(dev, pll_hw, finit);
> +		if (IS_ERR(hw))
> +			return dev_err_probe(dev, PTR_ERR(hw),
> +					     "failed to register fixed %s\n",
> +					     finit->name);
> +		*clk_hws++ =3D hw;
> +	}
> +
> +	gate_hws =3D clk_hws;
> +	for (i =3D 0, ginit =3D &gate_init[0]; i < GATE_COUNT; i++, ginit++) {
> +		hw =3D gate_clock_register(dev, fixed_hws, ginit, regs);

nit: same as above;

> +		if (IS_ERR(hw))
> +			return dev_err_probe(dev, PTR_ERR(hw),
> +					     "failed to register gate %s\n",
> +					     ginit->name);
> +		*clk_hws++ =3D hw;
> +	}
> +
> +	ret =3D devm_of_clk_add_hw_provider(dev, gate_of_clk_hw_onecell_get,
> +					  gate_hws);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to add clock provider\n");
> +
> +	return devm_reset_register(dev, regs);
> +}
> +
> +static const struct of_device_id tc9564_clock_match[] =3D {
> +	{ .compatible =3D "toshiba,tc9564-clock", },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, tc9564_clock_match);
> +
> +static struct platform_driver tc9564_clk_driver =3D {
> +	.probe =3D tc9564_clk_probe,
> +	.driver =3D {
> +		.name =3D KBUILD_MODNAME,
> +		.of_match_table =3D tc9564_clock_match,
> +	},
> +};
> +module_platform_driver(tc9564_clk_driver);
> +
> +MODULE_DESCRIPTION("Toshiba TC9564 Clock Driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
> index c40e89cc57243..391d0ba79c96f 100644
> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -574,6 +574,7 @@ config TC9564_PCI
>  	tristate "Toshiba TC9564 PCI function support"
>  	depends on PCI_DYNAMIC_OF_NODES
>  	depends on PCI_QUIRKS
> +	imply COMMON_CLK_TC9564
>  	default m
>  	help
>  	  This enables support for two PCI functions implemented by the
> --=20
> 2.53.0
>=20

Regards,
Lorenzo

--8RA0WL13HvtHbZsL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKKowAKCRA6cBh0uS2t
rIkBAQDr4GDmuZNhl8S/LCCbTujYHeB4q0oGus2qKLhe4U9D/wEA3DR2Iyn7MibD
yPOs0CtmE8J0eHXsD2qD3R/8ob141A4=
=GGci
-----END PGP SIGNATURE-----

--8RA0WL13HvtHbZsL--
