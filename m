Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798763;
	b=ZE5e7TZ4PnLItt7c1iKk8vy7tFK2qlHqGmXWtNMzqyWSNI6aZkp1ScSOnBVaDoovqNSf
	 u6DlJQ8IpsxoHz3vy3u/Kz+xce0n0FD2IlUnFS509XNZXdchtvqVKhyKVXxMnRgo8cZdT
	 G9r4B0KnWsrwW4tcIovC1TQ95ZPK+08mIBuSVD8R+Uc4l13Fa4i2erNGfUEQB+1TdYcOn
	 kXwG4Zjc/YWXvHlXnCMasRPmxtEVuFkRU6EZQusocmOZunouclhpRT6GzV9T4jPJRvZxD
	 nPQoj0muZk6wxI/Y9QsOFolxj2ByPD2UF8THkjEtDJ5BBP2xAtJm/bQVD853VFDDMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=;
	b=epGeWv4RYulZdeA4yVnw4+xiTABJIe5lsLl/vMUQWA8rU1RbGh6wyanHF+0cdrLk9V71
	 SeoI6+AkYOywmT9ykr0sEJwqBKg3H7i9PIlcI1gVvbNVB0FA8PzvMWeVE9lj6rlT08d8Z
	 X7qVKRXmNgaACs8Cdjw1JxD+1Rw6YmZIOFLQ6/y19INh68iOT6ZiNEP1m+QSIzyMF5hgd
	 NkQP1+7rUW6CJCpjrI/xdnFUqr276PGYJ08JcZwnFmPxr5gZi6sY2J6lie9O+K8BsBPVG
	 3bp1oTB6I1x0cWBmrOCUKJAGjE3N5EYd/k2fl3DeGuhGEXLoHW4O2JdwMnXjBg9T6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc1ZJ2E4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSSEoAXd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D010F606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D010F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc1ZJ2E4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSSEoAXd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xJvn1092279
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 06:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=; b=Wc1ZJ2E4IQsNT4yw
	bf55IBP9ugCIbeZP7UAsa2vsmdnrXZkUtu3UB6i8dCa7SbrW6IRae9K8wvOVVxlH
	iNOKSrTog3ak/z44AT42QNuw6cR+/ay6MXcR0K/YzEwXZ35BQkC7rgcdfdx6ae7g
	O5T8GCtHoMj/DKJg4GSZiqfrSVajJQykRU3tFZgnh0DLpwqb5N7VBP7CEb77Ar7/
	BXyw73lNgfkW9B1jPOdJyCF8ILoo7cxSQ+V/mumMMyzyygHYMEGCw9A8BPQ7h2iq
	aHT2NnzLYzLr4T4v0Mc3RVZax3JqkwCN/BvoY7RpcxXcJXvoh82K8wJKXGcfuVb+
	enl45w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgvxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:46:01 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so10957755ad.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 22:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796798761; x=1797403561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=;
        b=MSSEoAXd+8jn+e7/uY2NUJJEC3HlCOf1vq2eo9+nK28dqZrs1A/o8nMJ9IgfMslQ5j
         e/8MBKoUn336c8qRK+B0fJJs4o8nQQqv5rA4Y2yttHZnPUVhcs/7wS10MLOxdrs1xaEm
         Jphq19pU0ODtaQ7qnQUgqBeRZr3z2C4E3v41mNaDe/U9w7+MRP1RfU2LpRh4llaiUA/+
         CcK+SD3ZgtkhAd39YdsuRgk3qUmGUIkSWyU/c2Jh67EJ6rLZMNjhOY5F6xCWhPxmILcw
         oNG5Sl05Jpe/P37zGfJ60XwKq3s5XY9R4aOwdK9g3cF1+GQsKbaa9vpPaG0lx3E80h77
         TP4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798761; x=1797403561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=;
        b=dCcuNJ1vj08qCEj2Ww7/9F2W5B7zshA+JVULmdxJgSrHnEsitoBGbNLpHvPtFuSkEV
         R5IorTnlhFpQcGgSAOe19mc2+IQ0XF4/0e21qDCEO9urE98+la6WhmSuPnCo1D0QxuyN
         libmxth3cNp6802Tt5eip0KhBUeOOcts2JFHU4C+DpuvLKmR/lJ5Tzd8KQIiFUDRQc55
         cPvWbNVmFc33AhN7iavRVpYLLMeiGkYNuAaOxI9E1VUByEfNcjjyuXyfPWk0zjOsQeqv
         MKa881+0jAqeeGHKJvLUfjUhVB9kZxsNl8KNApDWhbZV4oE8JpbgdCoKoiG7EXspeEI9
         Drlw==
X-Forwarded-Encrypted: i=1; AL+hErEnwaNqJUZSB3cn5H+ZnB7MfSxvKKgvBkn8M+BVVlOMO+jgC9pnBTntQpztJcpxRSlN5UBUh4wyM9yN@vger.kernel.org
X-Gm-Message-State: AB4q+uEPhI+TR38s3hK+fDNNGY2z29eCSfLFextiY3i4iJ9P1sMcR99j
	gVp/DCLqI6hFadiWcKv6c9R6ImyyP2bevdlwEo+dcVfb2pwuzdgYgGwFjOSJl5NyJMpoXMlfdzn
	cI14ks2Sy+3utDZ8IOvIEVAdaTQouAQz/qya2qInuNojRiNTGVO6MqGGsFXROqcvr
X-Gm-Gg: AZFdTZfoofiF1LXHS3xBAMhBkS1wxtgC9aiq1Z15pt4PPf7F+t+1eqhH3oHtqd245zu
	EvzsNpKFXKwg1eRFzUUPa/Nsn5yg6eHbHfSnGF/DHv2i2hqjcNw8kLjSf3KgCdI49lpIG8XGNQs
	CSpE8YK25DX03ls20emSULNhzpdfx0yAiA73hII9BBiGEzL2wYPt1GuGcIUvGX2n7rtoJE/zpFE
	EuGEMQlxmYvDDoqrXBib8DZmpR4sPJWGkrdmBL0jIKef0aXWGEoqwGG+1xb3UzIFq7Og4ou+Mw5
	852F5uS9XTpwHQb8SuRa+9VtKgKpsBBeUVF5qTBjrckobTxfYKi+p4zk1fColjKBQ/wkW7DFyOM
	3c9tjO3AeVu2VFDFoE3x4OBAJo/YbJJx6jFdu8xdPJx/LkDilU18HY+s5dkpum1H5tOihrJFgqs
	M=
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr1474156a91.34.1796798760474;
        Tue, 08 Dec 2026 22:46:00 -0800 (PST)
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr1474137a91.34.1796798759837;
        Tue, 08 Dec 2026 22:45:59 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b88289198fsm749164a91.2.2026.12.08.22.45.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:45:59 -0800 (PST)
Message-ID: <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:15:54 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: q4UAJrxiZ5OwhSBcM3ztDAoVfVWkPSMR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX0JNvF+9Hn8vd
 7pu82qH3a0x6VnYDRf0Z5E5CzHcBCxpFVmo7JX7hTlF0npp5DtC4YOr0jjB0hUenmno+JbnlfCa
 pCkEZqJaXCubz2bnQF5OGO+EjEyiHt0=
X-Proofpoint-GUID: q4UAJrxiZ5OwhSBcM3ztDAoVfVWkPSMR
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18f929 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=yBsYeF5-h0WwiaJot6EA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX4O4QBZrlaXv0
 HzodPYTFrnvZ2E9Ms5JabnMLSxedsniq0ARgrAjIKeTmvffbFA+tT1dMir0albUMPQk3muGA49U
 6+T3pvnP2dQUY40eLiW5RhXrRefbSJCaQ4wdHiO0fniAPBlxV7sScUwMD21jQ4GsU40o7oRwfEb
 PMeH3R5Y5N9jFKVo/YJJQuth89MV7a9gDpMZQx00V5fZSTylruYkVmiFCim7uYxFu56fLNps/9n
 Q+Tp89+h3FRb8hgrXtkwylWrgHdBfCL4i9EpFvq8wWihAN+tKv3T0Qwpn40XqLodBmIMv8JjI7Q
 W3zbdqVD+Ifr/S0BZcQYJ5lgCGsjjtJTV8s7e02t/sJkiZ9P1A2aStzOfSAokAiSuwsXz1Tu/2H
 cy/rWXoCZditOCukDANb65jiMhWAj/TreVjZ/YTAa3HvMvu6fmxpEGFA31bW/sSxrn0DifJpl/C
 lcE0PRfQiOAr4neqf2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090023



On 09-12-2026 11:22, Wenmeng Liu wrote:
> Add the S5KJN5 image sensor enablement nodes directly to
> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
> and connected to CSIPHY2 in four lane mode.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

I agree. We should have enabled default QuP I2C in the first place instead of overlay.

> The existing kaanapali-mtp-camera-s5kjn5 overlay is kept for the CCI
> configuration. It now disables i2c9, so the sensor is controlled only
> over CCI when the overlay is applied.
> ---
>  .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  4 ++
>  arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         | 70 ++++++++++++++++++++++
>  2 files changed, 74 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> index d0e39855e0e62ac9a7863bef122d5a595504aed4..6daad8df5b5f3800eaaccc61f9e8319092a8d6a2 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> @@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
>  		remote-endpoint = <&camss_csiphy2_inep>;
>  	};
>  };
> +
> +&i2c9 {
> +	status = "disabled";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> index c70cd39bcb75dbb7a9aa652ee4abdebec2c1991f..b57ef0fce31d51f0a5cac8d0d2e8ac85b23545ef 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> @@ -5,9 +5,12 @@
>  
>  /dts-v1/;
>  
> +#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
> +#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/linux-event-codes.h>
>  #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  #include "kaanapali.dtsi"
>  
> @@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
>  	};
>  };
>  
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_inep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&csiphy2 {
> +	vdda-0p9-supply = <&vreg_l3d_0p8>;
> +	vdda-1p2-supply = <&vreg_l1d_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy2_in_port {
> +	csiphy2_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		clock-lanes = <0>;

Here 'clock-lanes' should be dropped?

> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&s5kjn5_out_ep>;
> +	};
> +};
> +
> +&csiphy2_out_port {
> +	csiphy2_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy2_inep>;
> +	};
> +};
> +
>  &gpu {
>  	status = "okay";
>  };
> @@ -916,6 +952,40 @@ &gpu_zap_shader {
>  	firmware-name = "qcom/kaanapali/gen80200_zap.mbn";
>  };
>  
> +&i2c9 {
> +	clock-frequency = <100000>;
> +	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +	status = "okay";
> +
> +	camera@10 {
> +		compatible = "samsung,s5kjn5";
> +		reg = <0x10>;
> +
> +		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <19200000>;
> +
> +		vddio-supply = <&vreg_l4n_1p8>;
> +		vddd-supply = <&vreg_l1m_1p0>;
> +		vdda-supply = <&vreg_l4m_2p2>;
> +		vddio1p2-supply = <&vreg_l2n_1p2>;
> +		afvdd-supply = <&vreg_l7m_2p8>;
> +
> +		port {
> +			s5kjn5_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;
> +				link-frequencies = /bits/ 64 <1248000000>;
> +				remote-endpoint = <&csiphy2_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
>  &lpass_vamacro {
>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
>  	pinctrl-names = "default";
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-knp-camss-4d6ef8271828
> 
> Best regards,

-- 
Regards,
Nihal Kumar Gupta

