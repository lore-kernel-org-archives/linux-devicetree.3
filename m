Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150169;
	b=FLiOBWdR9EUbFfx+qzc2rQ2y7vhQO6EjtFw77Bv9NCLWk4PKaTcmz2c3bMLgU5qGZdyO
	 kV3mQiVEuQedqhpERqURG5uJ98urJOCheVDZH8dTQMK05CSEtwr1ZyXlYegP0u8ZJt2NV
	 PUQqpAhOEq342AIQnsNpBmV+LevkSFBtVFsW1ZLK0mDO0MMNFODOPdLtjz2we8TjHarv6
	 +uOf4kAmrwIBs+y5HpEknROXqXOR2zfmZRooJSGxlArG+S4INbQ/K99E18gYbOzMcb0hV
	 7DiiO+awzHqJJjr0ndaThkFYDwYnDSMnwqnl9JJwEbr57Dy57089k1IqWEpfgIOMrzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150169;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ARUkuNhBe2Ln7PupWO5CNilhRtKMGc5RYf89sBf1FpM=;
	b=qxWczxneHYELwfGta01UeJSZxQjTJ9MtvhHW7Dt28EPRJcSCoJtU1dTzmQOzP1hLmm9N
	 lK1iEIG9akuxv/eOAZL1QRoF0jw9JzsquGfKMqZgYWKS5QECa0iVB8q3v03u2dnl8+has
	 zJrfxSLXqPE7FTMW60eXdbCJU8I5T9nNSO22Mrygx0RBAf6f7o19nrXXeMH8Qu4hLjEhL
	 1nqkbQHa/8fybIX2GKiq6sF6B2iNhRMYkKfdhOaVxleak8xU0mXbXb4/sZxxUuOI5UUhc
	 vPrTn2TM7K1HbYUjtAC+feyyLL5ixyc6qJospExafs3EniCTZwAQFL+7veaH7YzLSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jDRMQooL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h96oi57y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E439606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E439606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jDRMQooL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h96oi57y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Mbe3650102
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 18:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ARUkuNhBe2Ln7PupWO5CNilh
	RtKMGc5RYf89sBf1FpM=; b=jDRMQooLcuA3yoaZM7dG8qDbZzEQ65Bf2unUJiZt
	6p9KqRIpkRt0yVIcMRHd2462hiVRBWlrd6HsywJQu2Bz4V36NaIQkleqda6IuR12
	M05BRzow/7TxiSvSPK+PpZrKgU0FAsiK3TQgzBWPaoXkeBWlBcBPew1eYicteCIF
	flQxL0jnL4sRaptow9Ym+mh/l2Cej122BHArR7fo0rLk0qCx9sQMXAqs7nX0VJTJ
	UsrULqHP6ML3tXm2FPVrmjCqtS5HLuDkVo4yPs/BMvfdhMYSbj2ZWtH+iKnes8U+
	xbIBWjO0qXz09K4Se1+Zi4G2+lhnxoEKQTNwbgTX1bV25A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1jrt7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 18:36:07 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ec8c86fb91so3515976e0c.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796150167; x=1796754967; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ARUkuNhBe2Ln7PupWO5CNilhRtKMGc5RYf89sBf1FpM=;
        b=h96oi57yfGlsRpEyuxeywehu0zclKfpFW36diB4eYlsKwwNrAz15l1D6fL0XJiqR2F
         9WNA+wT06XWgPk848/X8VZxa2Eb+hZ1cx5L+qaqcaFp44dZ3GaqylQ7iewpbf9Pojb+T
         6FpLXQ6rM3EwSuD7GGYHUXpRTUuitxT4WkmVStzsT7T5HrHhuun1f6dcq41dGYuj80lu
         ry6zqNAQVbWofcQ1czcqvLn87G3iFb5t2Uw065KuMJfn15fGP237ndmJukln/ZSuC6Jx
         ENa/WcUgzj+6/ylorngInkG2twy0CCOXoSi3WWhAhWFyt6lxys7EPInxTNW1cMfm5dvN
         +SXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150167; x=1796754967;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARUkuNhBe2Ln7PupWO5CNilhRtKMGc5RYf89sBf1FpM=;
        b=n/tfVyxp/jhcxEt4qq83bz/FK8NBnbwV978HUOJvJ2W1xPiPd+DfWoRP1D0BY9aZoy
         yoKaHEH5ycFhGLWtDFljLGFTDb7fTyqgOeV2WLbyTpz36lxmXEyHj7EfTpzyGKOFrh6/
         YmMZaGaweS6U13k2xu+HRHrsIfSWZjyLrYkt8PSAqi7FUTTGrjiqHqtsiy2M+p8NZIA2
         7OYJN9BK9mN59qp92w5g6eFmD1in9Mzlj1UHodA6a1D5XwZLai0sEeLuWuoZBWtXovmy
         8YVgHN4O9akC4RMRjmgtBJ8S0qusQRkFMaq6hiCA70kYwIgaVo52xtTUUs7wkoYN9BYN
         EU5A==
X-Forwarded-Encrypted: i=1; AL+hErFr0T+Vq5HftZd1AaQquzLQj7vsTtleSkCPaXDbFzAqpLQd83HWxOJ6T8TdWlrL5fuIyXLe8/uRZScA@vger.kernel.org
X-Gm-Message-State: APuU4Z8J7yN0kjzuX+UktERFmBSfMonqcbajvW7ydtTmrFzQt9dsQisa
	Wu3VhtAcYK5TTBFfTPBkMP+YeYQXnD+XP508LHq9TzOsQtli8UlioJWjWPrYlA1tFEFX/H2bcBR
	5emFO0SZHBZ6Xsz3S+R2z1tLR4kUMdM/Oww9sRetzJJ3WidGdVVv+rI9v1AUH7Mvv
X-Gm-Gg: AZFdTZcQvUzJSWtCJqf1V919SKVWIC/qDOzlsAgD1GYngFvH5ah4qrfDdcTVVroBWdH
	B/G7s1Hxge9B76CxQYAESdpTZ0ybePq9wy289lHLIoG229zcSgqMgxdO7jTMNW4PIVTIbnqRQT7
	fsWSTumFl4G7xr9N/Q9oxzfs4578gBBVq53M89GP4MTkMCFR2biXUvPGdLXc8P7Vlq1nTZafKgc
	MMM0vqRy6haDVS3Pvtwb8w5KCi5vqhki7udEQt573tCP+RJvAUMykbE5KKWiV6IkT80Lac2Lxvq
	gP5mjXqCr0ecadkqqErImkQ3WvyP4Keiqmz29xQoacqSyuOEbUnrOGLgVIDyhQpUZIa7ydLuB0d
	FubBiT4UReevscTDxHMrg3Vel7XI2AF8fEjO3kO5F9yYtsreNSvLYymLzPssaVQ==
X-Received: by 2002:a05:6122:181c:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5ee8af2495bmr26489652e0c.15.1796150166802;
        Tue, 01 Dec 2026 10:36:06 -0800 (PST)
X-Received: by 2002:a05:6122:181c:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5ee8af2495bmr26489553e0c.15.1796150165936;
        Tue, 01 Dec 2026 10:36:05 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm554405135e9.3.2026.12.01.10.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:36:04 -0800 (PST)
Date: Tue, 1 Dec 2026 19:36:04 +0100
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
Message-ID: <aw8TlEUkFlJSoaMi@lore-desk>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="2/gciVcn557m1/LK"
Content-Disposition: inline
In-Reply-To: <20261201160810.2422466-4-elder@riscstar.com>
X-Proofpoint-ORIG-GUID: cGSxuTIJego2OoFoUIe8V4aiKUA-iWpg
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0f1397 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=to16b3C6t7QeT9ASCgYA:9 a=CjuIK1q_8ugA:10
 a=tRGlBdssSWujsiNY5I4A:9 a=vmgOmaN-Xu0dpDh8OwbV:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX7vguZnn8Sbb3
 laEPiVHFjKlSFc4+azFO6MjKyaiMhx7rLCm9eZIPewuniLFweBtJAVu+ObtjesOjXVcoKzO3lvL
 D93JFhuym6XT0QSB+9vdT81nRoCd7uM=
X-Proofpoint-GUID: cGSxuTIJego2OoFoUIe8V4aiKUA-iWpg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX2trWbppSHCAO
 zksKs5knS1L907eXjndXG/iDcPdUzJI5MEwh9A/9Dy2972ox3AgMYOv5wfyPIHmeQA4Kza6EPL9
 VZEa2KLXDjeDqUGXXwlK2FC9vqHAKZ4P43fMEGa7DCR9NaHG7aR0XesQYm9/VjOREE/NYdTjiHT
 2p8Wq7xeg+bw3DEQRVuMAC1DYuHGVx5QfiXIs/XT/g3wxc7NBu+tKh6jgLZiv/5NFPzH0oJZtJM
 SFdmwJz7LT82kzs+O5UUH2TewNLKx1rG81OYxl2tkXw2AXK9MmLDoL6hTbcLep+1foFY2qXRhAT
 zBvOik7HPOYOW/xZAewUB8xkTDnHG86PEJB1Wu6TviafYN92oXE+tULZc8SRhGGmdn33yUVq9CL
 CBHX/+IgUsxCwSNGrZRSmAY1QIcu++2z71P0rRl/w2hJs8ddTQLhDwcWIRgNcZ1heTFYw90uKpU
 YqLFG0zQGPrY6pdRmbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010074

--2/gciVcn557m1/LK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Define a new auxiliary device driver that manages resets implemented
> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
> device, which will bind to this driver.
>=20
> The reset controller uses two registers to control a set of 13 resets
> that can be asserted or deasserted.  Only a subset of the resets can
> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
> meaning their state should never change (and any attempt to do so
> results in a warning).
>=20
> The MMIO region containing the two control registers is mapped by
> the clock controller driver, and passed via the auxiliary device's
> platform data.
>=20
> The reset driver should normally be present whenever the TC9564 clock
> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
> the reset driver's config option, RESET_TC9564.
>=20
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v4: - This is a new patch containing a new auxiliary driver for the
>       reset device.  This code was previously included in the clock
>       driver.
>     - Checking for attempts to update "critical" resets is no longer
>       done at assert/deassert time.  Instead, the reset controller
>       defines a new fwnode_xlate callback to check it at "get" time.
>     - The spinlock used to wrap read/modify/write updates to the
>       reset control registers is now handled by guard().
>=20
>  MAINTAINERS                  |   1 +
>  drivers/clk/Kconfig          |   1 +
>  drivers/reset/Kconfig        |   7 ++
>  drivers/reset/Makefile       |   1 +
>  drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>  5 files changed, 200 insertions(+)
>  create mode 100644 drivers/reset/reset-tc9564.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index aa52ede9a1aa3..8fe319f72eace 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcom=
m.com>
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
> +F:	drivers/reset/reset-tc9564.c
>  F:	include/dt-bindings/reset/toshiba,tc9564.h
> =20
>  TOSHIBA WMI HOTKEYS DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index a3d89c55f17a5..c78c5a817adec 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
> =20
>  config COMMON_CLK_TC9564
>  	tristate "Toshiba TC9564 clock support"
> +	imply RESET_TC9564
>  	help
>  	  This enables support for the clock controller embedded in the
>  	  Toshiba TC9564 SoC.  It is also required to support the embedded
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index 673bca1e594e0..fe46877ea1cda 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -369,6 +369,13 @@ config RESET_SUNXI
>  	help
>  	  This enables the reset driver for Allwinner SoCs.
> =20
> +config RESET_TC9564
> +	tristate "Toshiba TC9564 reset controller driver"
> +	help
> +	  This enables support for the reset controller embedded in the
> +	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
> +	  controller driver as an auxiliary device.
> +
>  config RESET_TENSTORRENT_ATLANTIS
>  	tristate "Tenstorrent atlantis reset driver"
>  	depends on ARCH_TENSTORRENT || COMPILE_TEST
> diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> index 2fe527a7be8e1..2144095c14b3d 100644
> --- a/drivers/reset/Makefile
> +++ b/drivers/reset/Makefile
> @@ -47,6 +47,7 @@ obj-$(CONFIG_RESET_SKY1_AUDSS) +=3D reset-sky1-audss.o
>  obj-$(CONFIG_RESET_SOCFPGA) +=3D reset-socfpga.o
>  obj-$(CONFIG_RESET_SUNPLUS) +=3D reset-sunplus.o
>  obj-$(CONFIG_RESET_SUNXI) +=3D reset-sunxi.o
> +obj-$(CONFIG_RESET_TC9564) +=3D reset-tc9564.o
>  obj-$(CONFIG_RESET_TENSTORRENT_ATLANTIS) +=3D reset-tenstorrent-atlantis=
=2Eo
>  obj-$(CONFIG_RESET_TH1520) +=3D reset-th1520.o
>  obj-$(CONFIG_RESET_TI_SCI) +=3D reset-ti-sci.o
> diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
> new file mode 100644
> index 0000000000000..017ea9f962a2b
> --- /dev/null
> +++ b/drivers/reset/reset-tc9564.c
> @@ -0,0 +1,190 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights res=
erved.
> + */
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/bits.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/reset-controller.h>
> +#include <linux/slab.h>
> +#include <linux/soc/qcom/tc9563.h>
> +
> +#include <dt-bindings/reset/toshiba,tc9564.h>
> +
> +/*
> + * Two registers implement the bits that control whether our resets are
> + * asserted.  These offsets are relative to the mapped memory passed
> + * as platform data from the TC9564 clock driver.
> + */
> +#define RESET0_OFFSET	0x4
> +#define RESET1_OFFSET	0xc
> +
> +struct tc9564_reset {
> +	void __iomem *reg;	/* Mapped register base address */
> +	spinlock_t lock;	/* Protects register updates */
> +	struct reset_controller_dev rcdev;
> +};
> +
> +struct reset_init {
> +	u16 offset;		/* Control register offset (0x4 or 0xc) */
> +	u16 bit;		/* Bit in the control register (0-31) */
> +};
> +
> +static const struct reset_init reset_init[] =3D {
> +	[TC9564_RST_MAC0_MAC] =3D {
> +		.offset =3D RESET0_OFFSET,
> +		.bit =3D 7,
> +	},
> +	[TC9564_RST_PCIE] =3D {
> +		.offset =3D RESET0_OFFSET,
> +		.bit =3D 9,
> +	},
> +	[TC9564_RST_I2C] =3D {
> +		.offset =3D RESET0_OFFSET,
> +		.bit =3D 12,
> +	},
> +	[TC9564_RST_MSIGEN] =3D {
> +		.offset =3D RESET0_OFFSET,
> +		.bit =3D 18,
> +	},
> +	[TC9564_RST_MAC0_PMA] =3D {
> +		.offset =3D RESET0_OFFSET,
> +		.bit =3D 30,
> +	},
> +	[TC9564_RST_MAC0_XPCS] =3D {
> +		.offset =3D RESET0_OFFSET,
> +		.bit =3D 31,
> +	},
> +	[TC9564_RST_MAC1_MAC] =3D {
> +		.offset =3D RESET1_OFFSET,
> +		.bit =3D 7,
> +	},
> +	[TC9564_RST_MAC1_PMA] =3D {
> +		.offset =3D RESET1_OFFSET,
> +		.bit =3D 30,
> +	},
> +	[TC9564_RST_MAC1_XPCS] =3D {
> +		.offset =3D RESET1_OFFSET,
> +		.bit =3D 31,
> +	},
> +};
> +#define RESET_COUNT	ARRAY_SIZE(reset_init)
> +
> +static int reset_update(struct reset_controller_dev *rcdev,
> +			unsigned long id, bool assert)
> +{
> +	struct tc9564_reset *reset =3D dev_get_drvdata(rcdev->dev);
> +	const struct reset_init *init =3D &reset_init[id];
> +	void __iomem *reg =3D reset->reg + init->offset;
> +	u32 mask =3D BIT(init->bit);
> +	u32 val;
> +
> +	guard(spinlock_irqsave)(&reset->lock);
> +
> +	val =3D readl(reg);
> +	if (assert)
> +		val |=3D mask;
> +	else
> +		val &=3D ~mask;
> +	writel(val, reg);
> +
> +	return 0;
> +}
> +
> +static int reset_assert(struct reset_controller_dev *rcdev, unsigned lon=
g id)
> +{
> +	return reset_update(rcdev, id, true);
> +}
> +
> +static int reset_deassert(struct reset_controller_dev *rcdev, unsigned l=
ong id)
> +{
> +	return reset_update(rcdev, id, false);
> +}
> +
> +static int reset_status(struct reset_controller_dev *rcdev, unsigned lon=
g id)
> +{
> +	struct tc9564_reset *reset =3D dev_get_drvdata(rcdev->dev);
> +	const struct reset_init *init =3D &reset_init[id];
> +	void __iomem *reg =3D reset->reg + init->offset;
> +
> +	return readl(reg) & BIT(init->bit) ? 1 : 0;
> +}
> +
> +static const struct reset_control_ops reset_control_ops =3D {
> +	.assert =3D reset_assert,
> +	.deassert =3D reset_deassert,
> +	.status =3D reset_status,
> +};
> +
> +static int reset_fwnode_xlate(struct reset_controller_dev *rcdev,
> +			    const struct fwnode_reference_args *reset_spec)
> +{
> +	unsigned int id =3D reset_spec->args[0];
> +
> +	if (id >=3D rcdev->nr_resets)
> +		return -EINVAL;
> +
> +	/* Warn on any attempt to get a critical reset */
> +	if (WARN_ON(id =3D=3D TC9564_RST_I2C) || WARN_ON(id =3D=3D TC9564_RST_P=
CIE))
> +		return -EINVAL;
> +
> +	return id;
> +}
> +
> +static int tc9564_reset_probe(struct auxiliary_device *adev,
> +			      const struct auxiliary_device_id *id)
> +{
> +	struct reset_controller_dev *rcdev;
> +	struct tc9564_aux_data *aux_data;
> +	struct device *dev =3D &adev->dev;
> +	struct tc9564_reset *reset;
> +	int ret;
> +
> +	aux_data =3D dev_get_platdata(dev);
> +	if (!aux_data)
> +		return dev_err_probe(dev, -EINVAL, "no register pointer\n");
> +
> +	reset =3D devm_kzalloc_obj(dev, *reset);
> +	if (!reset)
> +		return -ENOMEM;
> +
> +	reset->reg =3D aux_data->reg;
> +	spin_lock_init(&reset->lock);
> +
> +	/* This needs to be set before registering */
> +	dev_set_drvdata(dev, reset);
> +
> +	rcdev =3D &reset->rcdev;
> +	rcdev->ops =3D &reset_control_ops;
> +	rcdev->owner =3D THIS_MODULE;
> +	rcdev->dev =3D dev;
> +	rcdev->of_node =3D dev_of_node(dev);
> +	rcdev->fwnode_reset_n_cells =3D 1;
> +	rcdev->fwnode_xlate =3D reset_fwnode_xlate;
> +	rcdev->nr_resets =3D RESET_COUNT;
> +
> +	ret =3D devm_reset_controller_register(dev, rcdev);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to register reset controller\n");
> +	return 0;
> +}
> +
> +static const struct auxiliary_device_id tc9564_reset_ids[] =3D {
> +	{ TC9564_CLK_MODNAME "." TC9564_RESET_DEV_NAME },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(auxiliary, tc9564_reset_ids);
> +
> +static struct auxiliary_driver tc9564_reset_driver =3D {
> +	.name =3D KBUILD_MODNAME,
> +	.probe =3D tc9564_reset_probe,
> +	.id_table =3D tc9564_reset_ids,
> +};
> +module_auxiliary_driver(tc9564_reset_driver);
> +
> +MODULE_DESCRIPTION("Toshiba TC9564 Reset Driver");
> +MODULE_LICENSE("GPL");
> --=20
> 2.53.0
>=20

--2/gciVcn557m1/LK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaw8TlAAKCRA6cBh0uS2t
rHmWAQC2m5/hq7kpHDcG5aA83ZOGdDkEU9Hg0DB81jqmF+fhhQEAvl6cL9nLIfH4
xY1ACNhNMsYkmfdB5SFKezFNbG3TOgA=
=KEBf
-----END PGP SIGNATURE-----

--2/gciVcn557m1/LK--
