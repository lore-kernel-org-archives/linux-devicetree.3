Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805517;
	b=hRl1uYHyX7/rdj+Hmncp/x3FRGsxMBpKztUTMLRwfxU6K/wPh/bwMe7Eq67g9psBgaNu
	 ZLzeAJ6DNEEgeoxkv4NuVYzJAN3NVcM4ERiao1Tt+Obarr9xakYpAhQqZ1JO1F0sBDDsA
	 YLfOFnn/BbW4RR/xEMxqPkjLfLOimEWtanTgX1T7vRhjomNgjOEq78wzyyub023AGzUUQ
	 nKAi79oPvieqR8diFjnUOyyG5R0V2tIjt+M+ca4zSPbLVCwUJouSXQqUeUqX0SFqp8VE7
	 D90RPVlfsxjd4vrneJFIbMRmuDxZ6KbB+XKFX3TL9CEaqfzjMR7jBuxhchq6ZlB268g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I83hU2yFfQGyJFld/wYRKwVWBLRCZnpFPaqpInGIQOg=;
	b=3clbg3rtwre2zV1WjkAYAiTN9MOAP39sGlXVDfEPLZs8wrROzFPqsjnPMQAcxNqgJtdO
	 eEsxjZW1YOEwh1jS1SwLo+IsfpX5s+MwM5P2BvaMlR2+nITlnzBhNCBBDYpH8jSfMWT+q
	 cyZTskG1fxaPAeXiMXD7UI/uLiDUtzer6jx/zWRCfJ3VG0ecVfdyG80fwnH1tsux8jwtx
	 AJlHaCIeCH/qXnO8ajOMPNirqhXw5BpYS80vk2UdfAjhCqJHt2GewHRjwN8uIZ70sk1s1
	 hfY5BZo4YY4FyprvrAsKN8/hZ99O5u2LtqRZjSt59ODj9/lPlhkru9V5YbV+qFUataQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzPPwr0Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SmcLSMTq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4176F606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4176F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzPPwr0Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SmcLSMTq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a88P1842169
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:38:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I83hU2yFfQGyJFld/wYRKwVWBLRCZnpFPaqpInGIQOg=; b=EzPPwr0ZTunj4HTL
	Pstd1nxQZTqO6LEQT+bTzmebqRQaF3nUeRsQyWHHFDK+FGvm/+J8Leuorv5nt17A
	t/tp50X5MBjH5Bi1epY0quyWW2WWC6C3gWlA3EL8LzcsFbLf5iK+KfksLUVRz6v8
	CTdoNsgm9Y/FZbrT1A/yi3A4UelJbKz2vRbR+Ob7cDIKGmsAUXyHZPAjFoiZaSkd
	/SMSncllxg9vjaIe4onVu5rcv2ee8tcrTv9p+4+ZtlnlJWQL+2ydx8YZWMR0XM61
	qTPj1KgP/TdrZV8sTSKOr5ahOkc77jrBtQJZVCZmgtqqZTjuMyTrEEny2b8++5me
	PXoF6A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcha1j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:38:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b434b96117so163179a91.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805515; x=1797410315; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I83hU2yFfQGyJFld/wYRKwVWBLRCZnpFPaqpInGIQOg=;
        b=SmcLSMTqx1OgZPojb1yoJo7rodx1DlBlDsE9OPiGxVK0xl6FdpQF+1EUdeVG4w/T2g
         vKgXgA40Xy/cdk+X+YsHVIseAAdLe9X76qzJU6kMb0boRv+VAupA1E9pOpWcA6+WbqZa
         eqm7eue7KqxyjAyv2nQDhL3v0MYdVo3PdZokkrC96SgsWrZNOCejrfecLFjPPerbY9F+
         QDJ1Hx4EQEBx2ILgNQvnXFgyMS+0COj1w56d3poD8jnhnth0ikxhx6+bPSKLdJ+tzR35
         Y+usZ72hvwXRqLVRo3N6bI1zcCe8Lc68Q6K1COfy9bWh0o3w5bNr9IeArP/UoJwZN0t5
         7MMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805515; x=1797410315;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I83hU2yFfQGyJFld/wYRKwVWBLRCZnpFPaqpInGIQOg=;
        b=lxIOFTaUjiSvdLIzDZQ0QBjywCiKlFJGLZ4d7O+zjkipffLnQJh6O3pZRfQ+W6Zswf
         9hgK8J+TaiNmrF6tr1rT6sRwIwElq76FKFEdwHj31S481mUDaQC4edmKrNEasSXsdE1C
         isKWryLfpyhp9MvSI4IONy18v91gqGzsUk/BAkb+8udU9+sLEtkobwL0BOhwQwxc7KbZ
         7ElEK81vmavQUFzqPf62cFIVasP4yi6BZ83AHCaYdIaFtH1lJokxsIKfVlLfX3S6fSNx
         8EHyB6xCs46UejeQyl12CW4Q1Jxp98sGC8/pSRtxobuG4sPnvNt/NQjIZkfrSNFkMRGH
         /XKw==
X-Forwarded-Encrypted: i=1; AL+hErFXaKnjqjUewdYPlnuEyYqgCxsdPgIszT8pQ1SuVG4dfmKNJi1t2gL9n+rwmMUPeDlHMBn99RyYRE4L@vger.kernel.org
X-Gm-Message-State: AB4q+uGyGERb1ye2aUYfBH0k1Hm0IYZME8PAbHOCacMzXgZ2Ofv0PwGx
	XJl1HbUR5GmCxqMaFkj+7u1uG6uDXJ8BDJIVwd/F1a4X8N57+oMGP2wARkOku4YuvAmfgRefvwT
	tQmdZ8pr8BNiYKyHOusymdLlPHv1q73Z+8wfJ9ij8zLXfgKR9aZGVwBnWFvOlLQSn
X-Gm-Gg: AZFdTZc7iTW71a8xbcmvgGDP4m5vPProlYOZfdynKTfN3baq7sTdqakTBEhDaRTjGWg
	glRhNXhaZ/wU1lUxMxjoMGWr3W+PkdyxtTSaToGsVFlimYGoBDLCpS9PzCsxJTynhmbKlDosWHO
	BGiVc44WQwu6UbTRS/zQIfzJ8N85TyUfgmJS7locfZVA9bh27oBTE9qm436HYapyqIOoad1zSzm
	6Fpypt6KsTgb0m5tiy4imKIKvFnhq9RtY4YPWNxcZa0/LRVtqtquGyUzp9BEREGqxgQpAu1K6re
	J3X/jl7GWw4ul4jn1lcRnC3wBAaX0M3rUV/TtHI4xQx7No0rKD9bshHb5ETUqBHQ3RM0/tfUw7Y
	g7NIt3yFuXzEjKd/Fg5PGVyRk2uSplpMtkdTQykJXXIFl9IJoQbedNknMGpf4b9XWJpVLEHQsGs
	hkbOmsyVmgVQB88epwHuDrf3xuFRZIVlBrr11qq1f4HD4/UQerKoR7MYAVq74DHKi7cIKxDcRLd
	XUWjHEA0/NtEHHGZZeUpBe+2ht8
X-Received: by 2002:a17:90b:254c:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b870b32188mr3356123a91.6.1796805514712;
        Wed, 09 Dec 2026 00:38:34 -0800 (PST)
X-Received: by 2002:a17:90b:254c:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b870b32188mr3356083a91.6.1796805513914;
        Wed, 09 Dec 2026 00:38:33 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm1144096a91.13.2026.12.09.00.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:33 -0800 (PST)
Date: Wed, 9 Dec 2026 14:08:29 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
Message-ID: <axkThT6sGxiJH1LQ@hu-vishsain-blr.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
 <sashiko-outbox-230989@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-230989@kernel.org>
X-Proofpoint-ORIG-GUID: LBDBrQXX9q669LlsqKhwSkVswDjnxpLs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXxJ1FOQAI5nBv
 mG1NXcwwdHGU13+EeFJ4uPQ3+zDr9qLvfWIBB+KMXMcTlztiTFEyVsb4uaKVkixF2giX70Yw+6B
 gvSBYmRdGqI6F1vKmhk0vn6/35n1lH0=
X-Proofpoint-GUID: LBDBrQXX9q669LlsqKhwSkVswDjnxpLs
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19138b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=2OZxgCaJMbLf68DRNbEA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX6IISNANhvKeT
 4huz/xCuDLD+kl+kGPcrmZn2MGBjbmSupDSKf3xEkhOiIoJ0FNLjEYbsUmlMbkvRadP2fQEQpMp
 6pyMKnRiAWVc0x+FdnnsbswO52hZJDRbJYOHxJkpZWvt4LrxSPk9H5L4o3EaqMBdOe+m5ly6rAb
 x8lVWZu1CUgHCQ4cKl6hMWMGV+VR6THgQxbeM1YNtmFa+gVdxTC2EMC+HZB9zJyhnuQyn7LbLTP
 WeLG6DMWZ6SAZ89BQyGShrP07q+tgj8/h1j9/BhC/p3FO2whXr1H1/9bdRqIPvFQElnZOb4uBNQ
 y+ps+Ut0vMKc9sSk3E9KAIIaxsL1bbo8SriGNKq4CT3L7JM2KABEIHywwgVWGMFLcGpe5ZFePkB
 DxVSyrX3rCrCJB8ZM3zfR/bxa63cDaJ88AvCPsPxNoHKSaUBl1Yayg91zcYeZPrmDDEYMkoykgL
 XGGgelORDzBYiBjHq3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030

On Tue, Nov 24, 2026 at 10:53:59AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] arm64: dts: qcom: undocumented and unmatched sound card
>   compatible string
> - [High] arm64: dts: qcom: wrong deprecated phy-supply on serdes0 and
>   serdes1
> - [High] arm64: dts: qcom: missing enable-active-high on DP power
>   regulators
> - [High] arm64: dts: qcom: missing pciclass,0604 compatible on TC9563
>   pcie@1,0 port
> - [High] arm64: dts: qcom: misplaced PCIe GPIOs, WAKE# polarity, and
>   TC9563 nodes
> - [High] arm64: dts: qcom: swapped vdda-phy and vdda-pll on Draco USB
>   QMP PHYs
> - [Medium] arm64: dts: qcom: TC9563 endpoint functions under pcie@3,0
>   modeled as bridges
> - [Medium] arm64: dts: qcom: board-defined LPASS nodes with wrong LPI
>   compatible
> - [Medium] arm64: dts: qcom: IRQ_TYPE_NONE and non-generic name on
>   max98091@10 node
> - [Low] arm64: dts: qcom: undocumented vdda-refgen-supply on pcie0_phy
>   and pcie1_phy
> - [Low] arm64: dts: qcom: Makefile entries for lemans-draco-evk out of
>   order
> - [Low] arm64: dts: qcom: unsorted DT nodes in lemans-draco-evk.dts
> --
> 
> commit c579a949f716eabfd67d51fbf7723ec7509817d7
> Author: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>
> 
> arm64: dts: qcom: lemans: Add LeMans Draco EVK board
> 
> This commit adds the devicetree for the LeMans Draco EVK platform combining
> the LeMans Draco EVK SoM and Draco carrier board.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> > index 9553e3aaeccb0..11448d8c70876 100644
> > --- a/arch/arm64/boot/dts/qcom/Makefile
> > +++ b/arch/arm64/boot/dts/qcom/Makefile
> > @@ -62,6 +62,11 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
> >  dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
> >  dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
> >  dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
> > +dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk.dtb
> > +
> > +lemans-draco-evk-el2-dtbs := lemans-draco-evk.dtb lemans-el2.dtbo
> > +
> > +dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-el2.dtb
> 
> [Severity: Low]
> This isn't a bug, but lemans-draco-evk.dtb and lemans-draco-evk-el2.dtb sort
> alphabetically before lemans-evk.dtb.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
> > new file mode 100644
> > index 0000000000000..00a0a4315bf39
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
> > @@ -0,0 +1,990 @@
> > +// SPDX-License-Identifier: BSD-3-Clause
> > +/*
> > + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> > + */
> > +/dts-v1/;
> > +
> > +#include <dt-bindings/pwm/pwm.h>
> > +#include "lemans-draco-som.dtsi"
> 
> [Severity: High]
> Do usb_0_qmpphy and usb_1_qmpphy in lemans-draco-som.dtsi have
> vdda-phy-supply and vdda-pll-supply swapped?
> 
> In lemans-draco-som.dtsi, usb_0_qmpphy and usb_1_qmpphy assign the 1.2V rail
> (&vreg_l1c) to vdda-phy-supply and the ~0.88V rail (&vreg_l7a) to
> vdda-pll-supply, whereas SA8775P QMP PHYs take ~0.88V (&vreg_l7a) on
> vdda-phy-supply and 1.2V (&vreg_l1c) on vdda-pll-supply, as fixed for
> lemans-evk in 932113c3c778 ("arm64: dts: qcom: lemans: Fix swapped USB QMP
> PHY vdda-phy/vdda-pll supplies") and used on ufs_mem_phy.
> 
> [ ... ]
> 
> > +	vreg_dp0_pwr: regulator-dp0-pwr {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "VREG_DP0_PWR_3P3";
> > +
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&expander1 7 GPIO_ACTIVE_HIGH>;
> > +	};
> > +
> > +	vreg_dp1_pwr: regulator-dp1-pwr {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "VREG_DP1_PWR_3P3";
> > +
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&expander1 8 GPIO_ACTIVE_HIGH>;
> > +	};
> > +
> > +	vreg_dp2_pwr: regulator-dp2-pwr {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "VREG_DP2_PWR_3P3";
> > +
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&expander1 9 GPIO_ACTIVE_HIGH>;
> > +	};
> > +
> > +	vreg_dp3_pwr: regulator-dp3-pwr {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "VREG_DP3_PWR_3P3";
> > +
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&expander1 10 GPIO_ACTIVE_HIGH>;
> > +	};
> 
> [Severity: High]
> Are vreg_dp0_pwr through vreg_dp3_pwr missing enable-active-high?
> 
> of_gpio_set_polarity_by_property() in drivers/gpio/gpiolib-of.c ignores the
> GPIO_ACTIVE_HIGH phandle flag on regulator-fixed nodes and forces active-low
> polarity unless enable-active-high is present, which inverts 3.3V DP power
> control on DP0 through DP3.
active-low polatiry is required for all, otherwise HPD will not work.
 
> [ ... ]
> 
> > +	sound {
> > +		compatible = "qcom,qcs9100-draco-sndcard";
> > +		model = "LEMANS_DRACO_EVK";
> 
> [Severity: High]
> Should the sound node use compatible = "qcom,qcs9100-sndcard"?
> "qcom,qcs9100-draco-sndcard" is neither documented in
> Documentation/devicetree/bindings/sound/qcom,sm8250.yaml nor matched by
> snd_sc8280xp_dt_match[] in sound/soc/qcom/sc8280xp.c, so no ASoC machine
> driver binds to the sound card.
> 
> [ ... ]
> 
> > +&soc {
> > +	lpass_tlmm: pinctrl@3440000 {
> > +		compatible = "qcom,sc8280xp-lpass-lpi-pinctrl";
> > +		reg = <0x0 0x03440000 0x0 0x20000>,
> > +			<0x0 0x034d0000 0x0 0x10000>;
> > +		clocks = <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> > +			<&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
> > +		clock-names = "core", "audio";
> > +		gpio-controller;
> > +		#gpio-cells = <2>;
> > +		gpio-ranges = <&lpass_tlmm 0 0 19>;
> 
> [ ... ]
> 
> > +	lpass_va_macro: codec@33F0000 {
> > +		compatible = "qcom,sc7280-lpass-va-macro";
> > +		reg = <0 0x33F0000 0 0x1000>;
> 
> [Severity: Medium]
> Should lpass_tlmm use compatible = "qcom,sa8775p-lpass-lpi-pinctrl",
> "qcom,sm8450-lpass-lpi-pinctrl" with gpio-ranges = <&lpass_tlmm 0 0 23>, and
> should lpass_tlmm and lpass_va_macro live in the SoC dtsi rather than the
> board dts?
> 
> Using "qcom,sc8280xp-lpass-lpi-pinctrl" binds to SC8280XP LPI pinctrl data
> (19 pins and SC8280XP mux tables) instead of the 23-pin SA8775P/SM8450 LPI
> pinctrl driver.  In addition, codec@33F0000 uses an uppercase hex digit in
> its unit-address (which triggers a dtc simple_bus_reg warning) and is placed
> after pinctrl@3440000.
> 
> [ ... ]
> 
> > +&i2c18 {
> > +	status = "okay";
> 
> [ ... ]
> 
> > +&i2c7 {
> > +	status = "okay";
> > +
> > +	max98091: max98091@10 {
> > +		compatible = "maxim,max98091";
> > +		reg = <0x10>;
> > +		#sound-dai-cells = <0>;
> > +		clock-names = "mclk";
> > +		clocks = <&q6prmcc LPASS_CLK_ID_MCLK_1 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
> > +		assigned-clocks = <&q6prmcc LPASS_CLK_ID_MCLK_1 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
> > +		assigned-clock-rates = <12288000>;
> > +		interrupt-parent = <&tlmm>;
> > +		interrupts = <51 IRQ_TYPE_NONE>;
> > +		pinctrl-names = "default";
> > +		pinctrl-0 = <&int_codec>;
> > +	};
> > +};
> 
> [Severity: Medium]
> Does interrupts = <51 IRQ_TYPE_NONE> on max98091@10 trigger a GICv3 WARN_ON
> at boot?
> 
> On SA8775P, TLMM GPIO 51 routes through PDC pin 195 to GICv3, and
> qcom_pdc_alloc() forwards IRQ_TYPE_NONE to gic_irq_domain_translate(),
> hitting WARN_ON(*type == IRQ_TYPE_NONE) (MAX98090/MAX98091 uses
> IRQ_TYPE_EDGE_FALLING).  Also, per the binding and DT specification, the
> node name should be generic audio-codec@10 rather than max98091@10.
> 
> > +
> > +&i2c2 {
> > +	status = "okay";
> 
> [Severity: Low]
> As reported by Dmitry Baryshkov on v1 [1], several nodes in this file are out
> of alphabetical order: in the root node, regulator-keye-3p3 should precede
> regulator-va-micb-1p8 and regulator-va-micb-en, and sound should precede
> wifi-bt-connector; among phandle references, &soc is placed before &ethernet0
> and the I2C nodes are ordered &i2c18, &i2c7, &i2c2, &i2c4.
> 
> [ ... ]
> 
> > +&pcie0 {
> > +	perst-gpios = <&tlmm 2 GPIO_ACTIVE_LOW>;
> > +	wake-gpios = <&tlmm 0 GPIO_ACTIVE_HIGH>;
> > +
> > +	pinctrl-0 = <&pcie0_default_state>;
> > +	pinctrl-names = "default";
> 
> [ ... ]
> 
> > +&pcie0_phy {
> > +	vdda-phy-supply = <&vreg_l5a>;
> > +	vdda-pll-supply = <&vreg_l1c>;
> > +	vdda-qref-supply = <&vreg_l4a>;
> > +	vdda-refgen-supply = <&vreg_l7a>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&pcie1 {
> > +	perst-gpios = <&tlmm 4 GPIO_ACTIVE_LOW>;
> > +	wake-gpios = <&tlmm 5 GPIO_ACTIVE_HIGH>;
> > +
> > +	pinctrl-0 = <&pcie1_default_state>;
> > +	pinctrl-names = "default";
> > +
> > +	status = "okay";
> > +};
> > +
> > +&pcie1_phy {
> > +	vdda-phy-supply = <&vreg_l5a>;
> > +	vdda-pll-supply = <&vreg_l1c>;
> > +	vdda-qref-supply = <&vreg_l4a>;
> > +	vdda-refgen-supply = <&vreg_l7a>;
> > +
> > +	status = "okay";
> > +};
> 
> [Severity: High]
> Should perst-gpios and wake-gpios on &pcie0 and &pcie1 be moved to the root
> port nodes (&pcieport0 and &pcie1_port0) as reset-gpios and active-low
> wake-gpios?
> 
> pci_configure_of_wake_gpio() looks up wake-gpios on the root port pci_dev OF
> node rather than the host bridge node, and PCIe WAKE# is an active-low
> open-drain line (see cd8d4803bba6 ("arm64: dts: qcom: lemans: Fix PCIe WAKE#
> GPIO polarity")).  Defining perst-gpios on the host bridge node when root
> port child nodes exist also triggers a runtime dev_warn_once() in
> qcom_pcie_parse_perst() and appends duplicate reset descriptors for every
> descendant node with device_type = "pci".
> 
> [Severity: Low]
> Is vdda-refgen-supply valid on &pcie0_phy and &pcie1_phy?
> Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml only
> permits vdda-phy-supply, vdda-pll-supply, and vdda-qref-supply, and the
> SA8775P QMP PCIe PHY driver only requests vdda-phy and vdda-pll.
> 
> > +
> > +&pcieport0 {
> > +	#address-cells = <3>;
> > +	#size-cells = <2>;
> > +
> > +	pcie@0,0 {
> 
> [ ... ]
> 
> > +		pcie@1,0 {
> > +			reg = <0x20800 0x0 0x0 0x0 0x0>;
> > +			#address-cells = <3>;
> > +			#size-cells = <2>;
> > +			device_type = "pci";
> > +			ranges;
> > +			bus-range = <0x3 0xff>;
> > +
> > +			port {
> > +				tc9563_pcie1_ep: endpoint {};
> > +			};
> > +		};
> 
> [Severity: High]
> Is pcie@1,0 missing compatible = "pciclass,0604"?
> 
> pci_pwrctrl_is_required() in drivers/pci/pwrctrl/core.c returns false when a
> PCI bridge node has no compatible property starting with "pci", so
> slot_pwrctrl_driver never binds to pcie@1,0 to acquire and enable the "pcie"
> power sequencer target from wifi-bt-connector.
> 
> [ ... ]
> 
> > +		pcie@3,0 {
> > +			reg = <0x21800 0x0 0x0 0x0 0x0>;
> > +			#address-cells = <3>;
> > +			#size-cells = <2>;
> > +			device_type = "pci";
> > +			ranges;
> > +			bus-range = <0x5 0xff>;
> > +
> > +			pcie@0,0 {
> > +				reg = <0x50000 0x0 0x0 0x0 0x0>;
> > +				#address-cells = <3>;
> > +				#size-cells = <2>;
> > +				device_type = "pci";
> > +				ranges;
> > +			};
> > +
> > +			pcie@0,1 {
> > +				reg = <0x50100 0x0 0x0 0x0 0x0>;
> > +				#address-cells = <3>;
> > +				#size-cells = <2>;
> > +				device_type = "pci";
> > +				ranges;
> > +			};
> > +		};
> 
> [Severity: Medium]
> Should the two children of pcie@3,0 be ethernet@0,0 and ethernet@0,1 endpoint
> nodes instead of PCI bridges?
> 
> These two functions are the TC9563 switch's integrated Ethernet MAC
> endpoints, not PCI-to-PCI bridges.  Giving them device_type = "pci",
> #address-cells, #size-cells, and ranges violates
> Documentation/devicetree/bindings/pci/toshiba,tc9563.yaml and causes OF PCI
> helpers checking of_node_is_type(child, "pci") (such as
> qcom_pcie_parse_perst()) to treat them as bridges.
> 
> [ ... ]
> 
> > +&serdes0 {
> > +	phy-supply = <&vreg_l5a>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&serdes1 {
> > +	phy-supply = <&vreg_l5a>;
> > +
> > +	status = "okay";
> > +};
> 
> [Severity: High]
> Should &serdes0 and &serdes1 specify vdda-0p9-supply = <&vreg_l4a> and
> vdda-1p2-supply = <&vreg_l1c> instead of the deprecated phy-supply?
> 
> qcom_dwmac_sgmii_phy_probe() in drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> only requests vdda-0p9 and vdda-1p2 and ignores phy-supply, leaving the real
> 0.9V and 1.2V SerDes rails unvoted when ethernet0 and ethernet1 bring up the
> PHYs.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> > index 1001b6b81c312..3ec3c38d3cdfb 100644
> > --- a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> > @@ -5,6 +5,7 @@
> >  
> >  #include <dt-bindings/gpio/gpio.h>
> >  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> > +#include <dt-bindings/sound/qcom,q6afe.h>
> >  #include "lemans-embedded.dtsi"
> >  #include "lemans-pmics.dtsi"
> 
> [Severity: Low]
> This isn't a bug, but dt-bindings/sound/qcom,q6afe.h is only used in
> lemans-draco-evk.dts, so it could be included there rather than in
> lemans-draco-som.dtsi.
> 
> [1] https://lore.kernel.org/r/3btrmmavq65lp7rwmdx76qjvaseaoa55xdibdli2izujusebhw@fkrtjiqsnvnt
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com?part=3
