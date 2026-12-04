Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377354;
	b=hTEgjHGYJ17b5QcI0UI4oZq5O08C3SfcPt/qdV0xwn2kfPrUmU52uGfzQyksEHi/EgSC
	 shYsp26ld56+9t8jVkldBugOwHPvA6KPoAhG8KyAbuLN7UefUewV6rmX+gFfUe3oKo+Ss
	 tLW2m5shGcZusJEjJMH+rB3Kg5EbHVojRnPZDMtELsmjqg3BI2WXFZGd5WYUSnhklU0kS
	 tNSlpTV+ipl4PQUC2/7qSJvNf1lx/Tufrg7Viku4UyLuTWeXo15hy12K0XbMVZUGO4nv6
	 ui0Gv0q6siTKAPylvaVQQ5NI8XPe00N8+RNmilZPYcLyIQkzvl2NbR+7x6ma3VNUwPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3QB0buN7+KV5tf9He4ZjezR53g3mlJKo9Rh4FpM6sVA=;
	b=oTzpdwcFEEU/IerY34UmaDDTTTkB/ISk9yhYvQX4kqUYkFaLVo/PdZuwiSNdD1USY84T
	 k5VNNwABXOVAeGxz0NRe9U2oSdWW57khLmdxVYyS+/5eCticWQwdDrrGAuJbWN2bO4kUw
	 +rNa55IgIKI+olSK8PUNwzr+vDuObr3T46ujJgsGmxSj+labYJaJCPqiHciQGvPKk3t78
	 Jfb8qLmvZBPTUIGzfoO8K038an67RbdyDB9vdcimP5B0RQyr3lk4YUkNeHeihq5MG5Xj/
	 bUDhYhRrlFNTs9GRvdIf+S137QE4HHmBxlOpWTC+uc7TwZAZVra50ZJsOeqIQbGlCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lG1JQlLU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBju2UhX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A137D606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A137D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lG1JQlLU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBju2UhX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gatt2076006
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 09:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3QB0buN7+KV5tf9He4ZjezR5
	3g3mlJKo9Rh4FpM6sVA=; b=lG1JQlLUuMBpaIq8LmsaafD87BECGaXM5dcDRPEa
	ERRfOv7fi72NJ9oMjhgej0y11/ZWr21DWaJjVOowhjh+S7lPMBe3YOuuPfmNvGea
	kePr2ngQzJ8xAt3kGPdcegJRK5basdc0i7Y0SMeyqTOri//Ei0aSqoLrIPmPvd7U
	4rpI63BNpRNZInZRsWPvlcC5NUIhGBNyXCtne/HSOzYaxmusNTsWWdSEPqec6T8/
	kzOISjNWDiqJqhDVCvuGxtCyegLvb0dmMjtu4QiLzjES8eazGeRsvUfdQsSzG2wG
	Evqng4tDJZzCfCf+xe2zbJAQAdJmIWEn0s6hoTaMzXJR7A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgssq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:42:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so194369385a.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 01:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796377352; x=1796982152; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3QB0buN7+KV5tf9He4ZjezR53g3mlJKo9Rh4FpM6sVA=;
        b=NBju2UhXp7w0yK3Kdh5mOmJwEg6udRKApMlXOSs5RL1Jk2ZrxEhuX964fkcREf8KbW
         LEYf3ZaaleNyS0hp7TTbvBgdco0GC0mjFexd+Aj+fCMcFrF6qM9fSB3XBSFV7sTX6igB
         Zn5bQ3xcFE3/8jDYiaHIxFoM8l+H4RfspsyTOIRdnrIs7lLO169IeHL1mpWLbSuMPrmm
         7QBo7I+CcMeau1lD1YzIvNYspmEGepVqPTIEeTLNpRaDzl7rphf8ItJSHZ8szIWL0MoY
         In9uFDt29eRQCHw4q18v4UJGoRcXeDU7+IfZX6APY2f++Kn5ryKj6p+Tv5FByGDTDc/M
         V0LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377352; x=1796982152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QB0buN7+KV5tf9He4ZjezR53g3mlJKo9Rh4FpM6sVA=;
        b=jb4o0gFaxLE8PAb29UHdqOG1D1o2X2vQlmAfbVSfb8Pjfl+cTMtPcshK3NwZ0cUwua
         SOW0saFWYfm59oTp3deNRotsIs5WPnGU9v6jnfMrc0cs4PEI+6yjG4dTIILtXbj0YYwT
         vdZxMa8G/NRpsSKouJEbBoiLltWU4Q/9/sYR6Gypgk1eNudCUkupednj7zIf62faTRL2
         bJ99sxNPtU2wx9hj0zPpCZDF3/UXH4EOvBByPK2f1hFSIcWxCSqn18n2y93viFp558gi
         Ll0EwLsjo5UuK3XgtbGKu5VyQhi7yGa/QrDIsMzIRhyJ4IgARzmGyTEbVyyFcwIIchnm
         iJrg==
X-Forwarded-Encrypted: i=1; AL+hErGQ84vbb47UbBP5ZRHYnrnaSZTIorJDYVkCOcmRhxCbigaRyn5WhjgpiIaDo6Vuxdi9hO8KQ9/g0ZN/@vger.kernel.org
X-Gm-Message-State: APuU4Z8KINGMcxMzKPR/YFDt2qW2XlHpS5PmFsdNBl5ZASBz2JswtGtJ
	XN7WLJ7ewwXiEUmrKOyG7MVVe1N0Kta7OuceLAD25BopEilUzzr3n/vjTDsXbc2hZmvA8KqLYae
	SRCrmeAscFdDRanRCE90Zuoe/ao/2sD4Kqvv017VddG3GfrNCDjwYhwTrgSdxTe2Q
X-Gm-Gg: AZFdTZd4khSSDs70lLcQk0x/nBn8pnXU25qSFxx9vJKhFmWwLr1Ltp88y0kmA+fz9AB
	uaJnh49OPPnAuObdG0iMJq79UPTtA//V11p1c0iOGh0f9o3hLXW94DUuLvEzvBcDRc7MuayvlLV
	I1/FcQwfA3Guv5oLGZy1NX0fNGatxXx70uJzawryF95+4Xov0NGY8aPXbYcX8ZNtYd0A7QRhIAC
	oGPegpOC5fQuCapQHEIIaVe5lEMI/s5KrVLrWC+UGSGe1dv2ZjcPzwn2TXljcl+1mQIejt8H8QH
	v6wk7IWqhWAZN5tKVLXbIqzKtmzZPnYovjtTUWzRNEqr9Y9VNoKdHLYwnfwoepcilVen5HIkl6p
	YG5Q5G1zhOFryiW658X1RFDg6RsL4tUk8qb80PJoleXijmAJMIiwUXNfzyc+tlg==
X-Received: by 2002:a05:620a:4005:b0:949:4835:c7d9 with SMTP id af79cd13be357-94a82dfab82mr181708785a.56.1796377351639;
        Fri, 04 Dec 2026 01:42:31 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:949:4835:c7d9 with SMTP id af79cd13be357-94a82dfab82mr181704385a.56.1796377350857;
        Fri, 04 Dec 2026 01:42:30 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm30967375e9.4.2026.12.04.01.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:42:29 -0800 (PST)
Date: Fri, 4 Dec 2026 10:42:29 +0100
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
Subject: Re: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
Message-ID: <axKLBbXWC7FjG9Ns@lore-desk>
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-3-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="Fl9spQUXiGpkWvBU"
Content-Disposition: inline
In-Reply-To: <20261203200948.1595470-3-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b128b08 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ee_2aqc6AAAA:8 a=VwQbUJbxAAAA:8 a=tjWom-upkmsANV6UOSQA:9 a=CjuIK1q_8ugA:10
 a=T1IMlR0TAu2BES3GsWEA:9 a=PEH46H7Ffwr30OY-TuGO:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX4mlbk7rAQgvW
 ANWri0v75mLVmtp1H6aPphwd04iOum1AI/MbSBGl0LZxkA8LJAClRv0cJ5auFbCDRpTMvRwqVL5
 J6Onc/Crpwta6FhPJZMHUBKvrlqMkms=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfXxwjODaRkBCSh
 3BoRW6JjhkYs2QKB9/dLAFcnBAK5EFJcgtMpUu744ibW0TJBwYOxj2yDluPpv4Zeiar1VHT+iBf
 jK9YnS444DcMPR7xkkGTz+5ZNHfX9eKDO1CaOl0BhYy4WphVCec2pwOcVjkRWI/gESsrbWUlXCC
 zNu0Y18qNf+aKGYxegzApZVIVcevtOA/e+ixxWuEB87dxs5cotq3Csrv4Y1P/tsNSW3223HRzIG
 9TXWUwJMroN4wZbdnymLXWER1ARX8FKuTnY6pV9Ps8P3z+F199q4uqz48kpBDnu9ErKvAre+1Ao
 xQDhqTrbvZtxDdV/2BTnpZG07hMdren5d6N2umIgp+fCkh1XDWtV7DUnjpeTk5Li/aQgaYNKTiP
 t/EwfTtxZk9zyRBH4iRWflKXTABYPEbpqjwiIrJDn5dznJdEpPR/QuOzmg7tBxHVvZVjpMBXbTb
 tYUdsZp4Ea6QRTYN0Tg==
X-Proofpoint-GUID: Lt8BRH8lHMSpL9pq4Tva-OPqTeJE82PY
X-Proofpoint-ORIG-GUID: Lt8BRH8lHMSpL9pq4Tva-OPqTeJE82PY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040038

--Fl9spQUXiGpkWvBU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Define a new auxiliary device driver that manages resets implemented
> by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
> reset device, which will bind to this driver.
>=20
> The reset controller uses two registers to control a set of 13 resets
> that can be asserted or deasserted.  Only a subset of the resets can
> currently be managed.
>=20
> The MMIO region containing the two control registers is mapped by
> the clock controller driver, and passed via the auxiliary device's
> platform data.
>=20
> Some common definitions are added to <linux/soc/qcom/tc9563.h> to
> specify the interface between the clock and reset drivers.
>=20
> Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v5: - Code related to the I2C and PCIE resets (including code that
>       warned if they were used) has been removed.
>     - The Kconfig now selects AUXILIARY_BUS
>     - Philipp's Reviewed-by tag has been added.
>=20
>  MAINTAINERS                     |   1 +
>  drivers/reset/Kconfig           |   8 ++
>  drivers/reset/Makefile          |   1 +
>  drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
>  include/linux/soc/qcom/tc9563.h |   9 ++
>  5 files changed, 184 insertions(+)
>  create mode 100644 drivers/reset/reset-tc9564.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5d9fc5c5fbcd8..936d60a27dd3c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28812,6 +28812,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcom=
m.com>
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
> +F:	drivers/reset/reset-tc9564.c
>  F:	include/dt-bindings/reset/toshiba,tc9564.h
> =20
>  TOSHIBA WMI HOTKEYS DRIVER
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index 673bca1e594e0..f8ef663ac5b79 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -369,6 +369,14 @@ config RESET_SUNXI
>  	help
>  	  This enables the reset driver for Allwinner SoCs.
> =20
> +config RESET_TC9564
> +	tristate "Toshiba TC9564 reset controller driver"
> +	select AUXILIARY_BUS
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
> index 0000000000000..218be6dbbb2a3
> --- /dev/null
> +++ b/drivers/reset/reset-tc9564.c
> @@ -0,0 +1,165 @@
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
> +	void __iomem *regs;	/* Mapped registers base address */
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
> +	void __iomem *reg =3D reset->regs + init->offset;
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
> +	void __iomem *reg =3D reset->regs + init->offset;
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
> +	reset->regs =3D aux_data->regs;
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
> diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom/tc9=
563.h
> index 086f37a40d801..f778ce9ae2e7c 100644
> --- a/include/linux/soc/qcom/tc9563.h
> +++ b/include/linux/soc/qcom/tc9563.h
> @@ -16,4 +16,13 @@
>  #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
>  #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
> =20
> +/* Name of the clock driver and the reset auxiliary device it creates */
> +#define TC9564_CLK_MODNAME	"clk_tc9564"
> +#define TC9564_RESET_DEV_NAME	"tc9564-reset"
> +
> +/* Platform data passed to the TC9564 reset auxiliary driver */
> +struct tc9564_aux_data {
> +	void __iomem *regs;

nit: I guess we do not really need it.

Regards,
Lorenzo

> +};
> +
>  #endif /* __QCOM_TC9563_H */
> --=20
> 2.53.0
>=20

--Fl9spQUXiGpkWvBU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKLBQAKCRA6cBh0uS2t
rHJhAP4+ZLfejGuC0wOKuZxTEpACv0mwUW6Tzvn78X/kPssAUQD/eUXqMcTQeUSC
WdxDZ1PgcexpN4GCvX3m+UyShfnj3g4=
=YS5p
-----END PGP SIGNATURE-----

--Fl9spQUXiGpkWvBU--
