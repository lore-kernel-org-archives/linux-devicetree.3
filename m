Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949726;
	b=ccU74++TUBv9L1jLNix+4uZaF+n5kvdmYliJeQL9r0ki7/f3667BC8yT5yBy4JDLD63M
	 NZqEu7HzKz9JY3tBsWbAY03S3swAfDKKufjJeT4HIb4pUqd7kQiPvLE+QlBNdshoBx7Po
	 FoKqhaMom9gHEeLWLPJaGwy+cyAJy1c1VreZ1+rjipILsYypNthQ42CP9U6+TOMIikv/z
	 TVT4qUczL0a+48sUoT5nEA+Jdxe2LPFCbO/aJg+lnjsPeRMv2/OQir5X6LUDs8KFhuCiy
	 mCi3hn1OJOUVmG9pQrJO0dDkEqwdwERbVlLFQQ6TkvnGNdZIQnCjo9Jg+P6+dP/FzIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=luf7AbdmZU2ecirVWcbFUVPD7xq/thICJSlGWmk1U5s=;
	b=5iJKImULt4YBdzD4Hg844lA1kuf9LhVgE8Mcd2YNYYOKoi0JOk3q/ZgMkfZ3GwrbQ77I
	 7ae8EX7knJOIC8BOZqjbntUKmkJRkazLQovVPEd2i3F/h4uCXHec7c0vU4CzrEiO522vs
	 OISiPcjL7Fe1byVn3Qb0g1v7yLpC9pVju7QJaydMHrzolBJSMvza7wUvJ6RIHxAPFO8oz
	 l0DjBDf4YcSdIt3G7ermf5Iram16G1AeeUb2+OgCZWWJZegFNGIRqH8aOu6o0F5IjJPSt
	 bE1234IpGxZHdCzAs+Q2a8wEOiPvgu67BZjv0l9cGzff9c2ypmRfI8lubuBfedCrzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mz3neklG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yx2dPCNw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0289606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0289606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mz3neklG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yx2dPCNw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMqP1773654
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:28:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=luf7AbdmZU2ecirVWcbFUVPD
	7xq/thICJSlGWmk1U5s=; b=Mz3neklGEwpiYZhPvGW2OVC29t3KBWm9E7ju+Iph
	ART4MSZCKN3QY6S6sYspqmFYSoFcqfJZUfSk0GyU2ocCTye5eEx1Y4HkRfsHHQ75
	aaTEOoYhgtTIPP7tC0CkiYOFoU+T9JYjEsCGSLKNV8bSns8RNHiglvHii4A4vjjd
	WZebRzQJJqzwOLmvnHQ1e44esAmVXY228mfAYBy1F9QUpnU6K2mKQJPGVy231OY5
	PtiY0Yl3UEIjOCnmIpFAmuh9eeMBqwTN66ECI3GFrz3449O+vCNTkD8Cz5IhY8VT
	CdGT0wULUq8GGcLsMmG3ThsXaM3F2iTmSLvCx7MmWj2xhw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr2qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:28:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593a2dso144725185a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949724; x=1798554524; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=luf7AbdmZU2ecirVWcbFUVPD7xq/thICJSlGWmk1U5s=;
        b=Yx2dPCNwLAWu0m/hNDMLxMfRPJrxbzAwlaAj6QEhi0M+uK3SeL2zRXqiwOCkWzfPpJ
         eSG3az7ylTedAZzywqcRRyhmNHzfpdLzv32WYNXb5F6F5FqDQOg2pXokGK1smrdyDk3h
         rwyRUGD4BrSdYbGf3R44csFSV2vmQMMyMR2zRhqpGSTvF7ydC0U3xlJjGMy7gxSUiVtt
         yugyOSix9BjqV+HbgWlCtVDiAlTuCrxS4IKFB8+8WR0rLhISagFG8p8Edr+8b1oHNCzS
         iyqPpZlrnAtcEJJBYvNkMtMRH+9jnBTiIkf4MY4z7ogDGYsdiXkLdfmNE90SMT0geIP6
         5fYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949724; x=1798554524;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luf7AbdmZU2ecirVWcbFUVPD7xq/thICJSlGWmk1U5s=;
        b=m20m9jg5cglz889mh/bHBAgiz+xKqtGJ+qjS+WCnXTT2i9pPLM5kjWU67QQSFz+DnF
         QtLF19OMgriSkyUz9EFOcyoda8kBjDC1rcovkmlTF3dW4dmAe/4E6fjjLyGwo4hecZvM
         jYWeykG4DIlZZv3WgNNhYQfEBH2UlcIypXmVfEwANaWSo5nA+oPKkd+wbCBXppM28x96
         89VldhCmezTTgmjMsHhUACj09QQ6cm/Ztxqzuby0iWu9IsCMyfgZ+55ZhjayJYKKOCJn
         PY0ziqBva6Jg71buDyeaG6i4ACCm2nWipFYk/528jhShTqNnYlvFzsnyzaSSM3/PzmIS
         m4IQ==
X-Forwarded-Encrypted: i=1; AL+hErEIC30A/CAa2OvpCoQ5m3S8OSstdxOj0NSKKX7k+dd4sGLAThODUdZegvhzygfQbGYCY9nogl81ZFiN@vger.kernel.org
X-Gm-Message-State: AB4q+uG0a7kL7il4/AnwxxefW6xNA1VNzBs4LtTiAofx4reBGB8roqjb
	I/+MYaGCEpv2wI1xxTmWxuY5NiWakKOmZILZlkOsMVYIQd8Ce5HeHPnYqYWI5CtMrXPzE2HOXHe
	yy6KbrZImuL3F8QBq3DD5tn6KWOUyXAro8doL1KkhX17XmUGXXM7QBCNC95bvzCdGmqnxWzAt
X-Gm-Gg: AZFdTZd4UTKcIMdPFHnqC4F747u7B/8N1mztUqBikOEJeSiArEsyngDyYVjjBnEQ7/7
	UmRyXQbXo4WIPn3Re6EWou7gGcROIrHzHyJgOY1Enz/DZXFhMtaBFeEGt9YTJdnlPzgckCUC6Dh
	xZtyUJvnChfpgMR2e//sD79ErwOGyINUtCM/dwDroxg71n7ejTET+tH3Q6/6+X2VYyeZg2lFVtk
	274UJMoNliisoblBPBSmYK2rAhm4/wvDcS1qTjgWkHxgP3phpATOmL6EjUwWjc5tB3p2v0B+GLY
	IJD5+oSlSentN4cmmdWT4OnWqUuEdjhDrSUd6TDi5ah2ngPouRu8WT2TmqhxJ9gVIN4LoE/ThOd
	rRtT94hO5Gu0fwUsAn5etAH9ZID59ZTKpaicUR8+wyogKX7bGC1ASIEUMRD1/CXJcRHvsyaP07v
	sDMpuC0agm3Mc/wYgV3Ah6cq0STnvrvxQYs/Ob+gD3ahsp5j5yYyO9/GVCu1h1IUUQjKNWv+jL
X-Received: by 2002:a05:620a:a10e:b0:94a:d268:9d76 with SMTP id af79cd13be357-9562c6ce883mr284043685a.68.1797949723926;
        Tue, 22 Dec 2026 06:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a10e:b0:94a:d268:9d76 with SMTP id af79cd13be357-9562c6ce883mr284036185a.68.1797949723331;
        Tue, 22 Dec 2026 06:28:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c598cd683csm844702e87.41.2026.12.22.06.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:28:42 -0800 (PST)
Date: Tue, 22 Dec 2026 16:28:40 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI
 audio overlay
Message-ID: <phnn44qsj4gztrri55i3v2jec7mqiylybctgaqzxsdwqybxq7o@asohpznatt2k>
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
 <20261222122256.2708126-3-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261222122256.2708126-3-karthik.s@oss.qualcomm.com>
X-Proofpoint-GUID: bCAv_5WnnniFops9D2ny-rH_kNTPuEcH
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a891d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=zXRWC6Fggt1yQqg9vnEA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: bCAv_5WnnniFops9D2ny-rH_kNTPuEcH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXymVcQl4nSIdT
 JRzKFI5N3SPcnqqr1Fv9YmfwstWI1/1NOEGQkWul+DbJkwD0xCb2TbF1ADh3WqiVyWU6F/+S16l
 wD+qcX61sywM+lLNXVcIe8eyBXuAkQM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXzfaPW3qvWakD
 qHbEoMOpOJvynHbzvwUcrFGKvjZaJ088V8Ce5XIo8q+xKZC5/GnQqAllhrrbu2F5Mp5xkBithq+
 eRZ1el049X1PCltCyIu0YcAIm9DsIorLTDFXk5j0AKPLuHrfqkX/clOgN0VWekt2o2iwUhEH7Ki
 o7oKkaitt8d6GiuF5XN8eSVcMpbYQNMCNlKNfNboYDluJ2QVD5AaIZ3/pxniDpGlPtkFeFEYYEr
 1Qy6jjvDiSayfLPg+hTOTWAqeDRLvPtn1qfGilqQrtUkOCKpSHZLAzZQgxHBzAqzN+lxDfchGNe
 I91EDv9TzEwhwPaide3x1Q4F0Iu5asij3CdDImNWZh2Gwwa+FDOM/NjfavrFNZRb7tGE20BISiU
 q/SQgdKnRN/NE6pSQ7y1zFlNn5iTWx9St8+UVANMxQVWJPgPsGztsxdLI6AjCFGIlgm1ui3A6k2
 dv9aTxCd6qtdN92KHyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220041

On Tue, Dec 22, 2026 at 05:52:53PM +0530, Karthik S wrote:
> Add a device tree overlay for Shikra IQS EVK boards that use the
> LT9611UXD HDMI bridge as an I2S audio codec instead of the MAX98091.

Why is it necessary?

> 
> The overlay reconfigures the sound card compatible to
> qcom,shikra-iqs-lt9611uxd-sndcard, overrides the primary I2S playback
> codec to LT9611UXD, disables the capture DAI link, and disables the
> MAX98091 codec node.

This comes from the first question, but do they conflict in the
hardware? Why do you need to completely remove MAX98091? Is there a
DIP-switch? Describe the reasons for the commit rather than describing
the obvious changes.

> 
> Add a node label to the sound node in shikra-iqs-evk.dts to allow the
> overlay to reference it, and wire up the new composite DTB in the
> Makefile.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile             |  4 +++
>  arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
>  .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
>  3 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 88230c4e00ea..ff60881bc923 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -376,6 +376,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
>  
> +shikra-iqs-lt9611uxd-evk-dtbs		:= shikra-iqs-evk.dtb shikra-iqs-lt9611uxd-evk.dtbo
> +
> +dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-lt9611uxd-evk.dtb
> +
>  shikra-cqm-evk-imx577-camera-dtbs	:= shikra-cqm-evk.dtb shikra-cqm-cqs-evk-imx577-camera.dtbo
>  shikra-cqs-evk-imx577-camera-dtbs	:= shikra-cqs-evk.dtb shikra-cqm-cqs-evk-imx577-camera.dtbo
>  shikra-iqs-evk-imx577-camera-dtbs	:= shikra-iqs-evk.dtb shikra-iqs-evk-imx577-camera.dtbo
> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> index 368d56452701..3a6e654a622c 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> @@ -24,7 +24,7 @@ chosen {
>  		stdout-path = "serial0:115200n8";
>  	};
>  
> -	sound {
> +	sound: sound {
>  		compatible = "qcom,shikra-iqs-sndcard";
>  		model = "shikra-iqs-evk";
>  
> @@ -113,6 +113,10 @@ max98091: audio-codec@10 {
>  	};
>  };
>  
> +&lt9611uxd {
> +	#sound-dai-cells = <1>;

Move this to the lt9611uxd node itself.

> +};
> +
>  &q6apmbedai {
>  	#address-cells = <1>;
>  	#size-cells = <0>;
> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> new file mode 100644
> index 000000000000..d06fe86db9ff
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&max98091 {
> +	status = "disabled";
> +};
> +
> +&sound {
> +	compatible = "qcom,shikra-iqs-lt9611uxd-sndcard";
> +	model = "shikra-iqs-lt9611uxd-evk";
> +	audio-routing = "VA DMIC0", "vdd-micb",
> +		"VA DMIC1", "vdd-micb",
> +		"VA DMIC2", "vdd-micb",
> +		"VA DMIC3", "vdd-micb";
> +
> +	pri-i2s-playback-dai-link {
> +		codec {
> +			sound-dai = <&lt9611uxd 0>;
> +		};
> +	};
> +
> +	pri-i2s-capture-dai-link {
> +		status = "disabled";
> +	};
> +};
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
