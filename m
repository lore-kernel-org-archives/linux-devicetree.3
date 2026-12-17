Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490254;
	b=5MEz9ipOfiSZLV7v8b9+fxhBh1l5EZbUrSvRcsFVzDMPSNp9gHwxSPXXdAEjhZwEUTnD
	 dUH4BGu7Fum/xz6K6/06Y9t9QHSUbIQVehm6Ht91eBnyX0WqOSNKGPOmUldXuO0Nlkxfg
	 BmJmeTF3g4IcWUHo2GlNoqHmyQ7HdUVOxxoFNzrDL7Bmv6uqxS/sxSoP5XUnPoRrbDI6I
	 QS7fB0Rkz1VDYOm1CYes5c3JuMS78abARrbpc6Efc20K0wa61e5BNuVhMqbnfqX+Hv0UP
	 UQMJZyhylA6F1rbujIomsI6W1mGT7vcgfOmWFm3+OlzXl04tT/Ulwkg+NMrN67kBL0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
	b=JDBxMCd5AECaOYyaJMM3OYKebuzByv9qUiu43Kedjk3atE1d5FNrghevs3yrbefEpgHb
	 Mof1eQ08PviM8a3qNDDnd1NKNOlTgjninEafv82a1KqF5UpJNKINOk9Mm/2S4hudi1Kz5
	 YXUjamQ0bmepZwNmu08yOjP0o1LBjQdtOmXsP/zjXevf6L2awy943vdQiQOnjyrUVkbv+
	 TEV6RQ9hWCCPa+Bl9vKXZyagg8jLSm1FOUDZNnJnM9+gDfV5mN/8l9LS6LEwEUeK/ZYh0
	 ovx8o18pq7gyRoiJzMwdD7XTSdHEkaYXI1hIpyLvPDUEUc5ScX7bqTjac2cry/WQC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304DB606A321
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH5Vg4a1133217
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8dAJL4oh1yVugMquBVq7wQlf
	EhaUaCm5qHkQyY4oCQc=; b=XkOFJ7xKomg1zSeNRLYAvIA6op8gIUJ4Fgrqc8TG
	SthcVLMSLdN+dHNr8bKV8WH7T27lVWMZjs6N2KW7J9ZWZNdBdnd+02zcgROuIEgQ
	tfcMtIpUVaVUUYil+lKR04T0mCeQZEi5xtrCP63LqtWp5j1kCPvh4DvM/ZSWYXez
	8jZBxUQdZ3GwN57Uuw/uio/fezfQfRakBf1/V2pbmxmMoZ+4olqvonjc/TJ7puHJ
	fBqEJuoFd5GRK0RhJY08V4o8D983cf/EPTVSeUENuvPXyKgsevX/KQpVbD26sVs0
	Rx13KRZG5mbZBlnb/69yigWuHYOhPoArKK5WsvpFbGvPpw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxr9mb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b60129a46eso454237b3a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490252; x=1798095052; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=ImcayR12PowJQ2VsQGHsbnETmiKgHkKKWrg+jNmHgStHUPkhb6UYGPxHcfbnMqfRsB
         8C4ebU8PvkjpJ1qIwPLSOuFpk4Lxe/tDg+z3Ycxr3j9L+oumUrrMuD7GEjGjO8CTEbx3
         9vLDdjpG9x9Eg05ygjuVkTB6CGdUnz8q2B5N/HaeL5Ldn41Y5hWKCFn/xtildAXqez25
         LN/2CPcrA7u+ONWX4PSoEwBKuXz7gP1SEL8vmNvDXrcZBgpIr7oWsFxbF5x/vokK3Xz4
         0SLAPSdhPZR8p5Gb6GC0t3+uSEsGcB5ande8P4ifZoR/4C7wb7wLaMO7GNqj4gLBAaT5
         SjcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490252; x=1798095052;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=ywgoNxIYr9dCktQ8WgCC3bOhrbZv3sxXwNRLQaEU8Cy4IUaAtEW7yi1dGCPr8Y55Ei
         koB9PB3ZMfgTe5cXyGvBAOAMvNOLW+rPfqRw2k3fv35BNUVkGpV0lQ5w00p0QLimfAFF
         zMUt/JMP/63vWBJum53MYCcwPRG3vWqkHAdTEUM3JjA4R8vbw+XcXhLr5UCjVYaKij/M
         yjGgS0ukbP7R1FW+uxIyFBw6qAW6Qvm31Ybm1RnRsrOoHNKRPDbEat2uD2yZhiSaMeg+
         HcltMunMGH5MEKIzGPrCf9IajPtU9zzdJxWC3EFLeoEi66k394i/4YfkkGwdOobf7NHt
         vWgg==
X-Forwarded-Encrypted: i=1; AL+hErFz4sOleyh489A3CCc4ly2tQbAMYuGlD7xMDhs48i8QXCPEB/p+un7E1SU3RzqVMW+sFu8HrpXA3ngv@vger.kernel.org
X-Gm-Message-State: AB4q+uGdtTD44GIBPlHu3s1ewjHZ/uofs5HcFTSA0om5nQIe12L6X+VX
	5nZCY3Dv9a5OHfb6kEJAJl6zaOPAQ+APmVXgXsEq+a0Dm2DEPx1obDK84/G/fyq1TehaR/uBpGW
	bmR4c3EPDPjE6f64pTrrqXM+p9RvPvK13dE5l44yLv7PZbjAlfcX3UaT4ylbI6V7h
X-Gm-Gg: AZFdTZfHVl95e3K0z+2Arh30Y2cGlgSxx08W3mdt1HveXJ3H7frn7tyGVD57hn1xBgp
	of36NxTclQMiY1Nf7XLOzS70FgCTzj7VsUD1M/t9DwKCurRQ0yKHWhP8xMICEPkeI5D2xtEy0gq
	JIi1Wx7h7n9KjIM76OAUv9I2zAS1KlKKfGwouJF51c1MTCFPzLyT1SmGjJid3388xWTwyylIjmz
	wcizfCFIw0HDeLnjH1RxOtLteo0+XgUjAv2GTKG5TiDxi5LY4U7FVEG33ay1xaVfsNrqd6oG1Ji
	FEQdLGRNCdOIz1UaYveXTrPDfb0Bsp3UhZgs6TYLEmfkXT5Bedv56YPhZM4G1eO9Pf43VjmMId3
	3MYt7Uxj84uuMx1gOpT01ffm/TbOR11/4AHzIiT/Et2UwdvF67lmVOt5XnSQc7X16by/JfW69
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666573b3a.39.1797490251682;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666561b3a.39.1797490251234;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm6999263b3a.34.2026.12.16.22.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:50:50 -0800 (PST)
Date: Thu, 17 Dec 2026 12:20:43 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Message-ID: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23864d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=ee_2aqc6AAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=eHPiN4gzVGcp_sCE5DwA:9
 a=CjuIK1q_8ugA:10 a=OpyuDcXvxspvyRM73sMx:22 a=VOpmJXOdbJOWo2YY3GeN:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: ODXzimLSj965DN-BtZMhFEHMi8L7SE60
X-Proofpoint-GUID: ODXzimLSj965DN-BtZMhFEHMi8L7SE60
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXwykVRgN8qPxZ
 1k/GCInq76I+sW8Ui8e+5qRc/o97l9hZv8KQvjWcrSjpXlCowL0Dv7SOSIUfoIfyFny6w5bpTiN
 u1aYPvJ7OGY9AnskLb7gSqOxwwyBgdwt6IibjjstKS/nLpkRxgcYDyq3N3IRpGjYj53JI99qLbF
 HKN6aDDxBOglAE1NAK7KDx9tIFtARO4HhjXtcgCEr/FmaZibdm3b7U5RHodVA7T26zfoOuQZNjA
 NSEGhz+8PUo8qE284edesKO2ctjOAgyH2/q1SBEdLJwZZOLZTIF/OQRSJy3rnkENKYjPs3llZ5K
 W5CGSipu0RgJXj8cDcM9Us346GwzoyT5SJG1dLKwiHBLUk8snNv0R7CMXpufeNGf/CmDjkGO58f
 ymxwfEwoKa/1+9nLt6E5KWMnsWVZhMaXa1CvhtvLqOihtqw8rlFIs+lwGrc6ZB2FTl79sDzcWBo
 jQvCWHFThWQNAPBP+Ig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXxSl+2E8/buvI
 JaSSMmr4DRgYkUY+kTBCppmPoEnJ7vbcURzvmHZjYAueqP/IsE4RS2fL0IFIk6owK0N+dB+dYM/
 9nmZaYTIRC7Q3++LVBL4WfzCTF5gT+4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
> From: Daniel Thompson <daniel@riscstar.com>
> 
> QCA8081 appears in embedded board designs paired with GPIO controlled
> regulators for its power rails. Add logic to allow these regulators to
> be turned on during a probe.
> 
> In order to avoid the complexity of tracking state for suspend with and
> without WoL we take a tremendously simple "always-on" approach to
> regulator management, essentially relying on BMCR_PDOWN to conserve
> power when the phy device exists.
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v6: - Added Maxime's Reviewed-by tag
> 
>  drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
>  #include <linux/phy.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/module.h>
>  
>  #include "qcom.h"
> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
>  
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] = {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev = &phydev->mdio.dev;
> +	u32 count = 0;
> +	int ret;
> +
> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret != -ENODEV)
> +			return ret;
> +	}
> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);

Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
not a required property in the binding.

I am fine with both approaches, so:

Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

	Ayaan
