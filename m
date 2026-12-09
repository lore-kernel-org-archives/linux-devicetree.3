Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799229;
	b=YgECVF11iqQX/4rMmXc0AIONgqIIjfArMTaeooynNqIAdUbcBWQeixk/aNCaLq5rkDrO
	 aIDd6a2abLb3Xa2wVbF4BCurB5TI5TX38VKXYZ4RM2/3cStfQZoxefsBRfyG2Xo67rIWL
	 5P9uGjouUcgRhVU4rxdEFlZOs6vsJcPQOdcYkTESdaVsuUy8uGkmeHObCtQ+3lpedp2Z/
	 46zRfae/JU5BEaSiNVzGEiU3ubazIOnhZ6ZavBGVSnBDkxzftc6GkpEQ3IpxZrTAH0FZd
	 a7HoOzN+xf2A3aPvQQFFeppm9aRbkRuKExFL3GjFe+ev6qP9lc+EZSaErbOs6Uy10mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=;
	b=NClVKy2AbjDgCgI33I+lErQkO7k+FuI/n1+t7/abG7uvZav1k8gILXHSb+e4wVeLmBni
	 2DxcBhYllrhaLOGxIakPpGbjqdr/uGCwycq9POCWh8KCAgyN7N1BJMgkT+MhlUZ/YA6R+
	 taFXRYXbfOZnDQprGixlS+SaNkdaczC1R0ks85b2GGMXhlG9gLoVOQ4b5ridqJYsPAlam
	 k1uxy2TgfCcH2nMg/1v6MDE3Y7gzLapeijsQvjfH4IQ26k2FvFMKRRemaMogKynhAn+Kx
	 Bixvrk9GdGQPKYBNexozCIW8Yfc5oA4RlkP9beXyv/CmMyi3gsBel9e05kD9lWOVnPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnSY67As;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LV3gtzJE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E5A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnSY67As;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LV3gtzJE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xMTR1092334
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 06:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=; b=bnSY67As0e2Y8G82
	XbsVOlI+2qCoTarCZsoBRJqh5xFguzvu1XXj9c3cw8tpdP4wVQpL6cJgEfIg3Le1
	BHm63f5tZrwJMVZ8M5cw8GMPxGxWnDxVYYJ0C1HMDG7op85TCr+gGxsqzBnzSdId
	8iqQB7y+dvXtr48BQlRVdHvqu5flfCt/SA4l4uZ9UOpbw9IkbOZMdk4mEk08qpNL
	4qHd/5csnKzWo8V3F/95RLLTULrICGu7vz+i5FGz6KmGeWxyX8u+LkjDAUTkIkhC
	I77aX8sEUtXM7IrK+lyzmHAwDv0L6+UVn/XcxJjpvCEUflVBI+E6DHO9kPK3JTmc
	L5KZ7A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgws5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:53:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so431788a91.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 22:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799227; x=1797404027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=;
        b=LV3gtzJETKsTo4q360NmTvukpSl1DiacZ7XfkBRYV2JxhEpm7iSOoHQ0logRAAu3ki
         IPCut81rz17XRrTdfYTlTUEluza9dzitnCbouwTRUj7M6bBxdcX4rDCX/8rE543jzxyi
         rVnFbRTM+UWq8RboTChJqXKheb1AXoZUkHAzvauHHkKssCAA5sDE6PFZIZ+wXRWeg9JJ
         4l7n6tSPkCgwgBTrWpl6lHyj+rjRIKlE/d9+gc+yt4MMbNCDQCxNGlKEIPWnqH/i0K2l
         oArDEUK6j+yfIBbh+Ax1BcQ4xfjLnMAxYPWwehcGaIc9NvWcMBTfit6Qs3V4U77vaLlq
         /c1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799227; x=1797404027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeglEQEVbcu8PGY5JCoh0d4E3UBOggk4L24LMV4106o=;
        b=q+8gVjOtjcuXSAKmYz4NMGDgSMZtiyt2HX1/p4LVf/rq2+RwJrSjajeMcpb5uFK4Ac
         3lmcLeLu3m+REDMP7PvnTXzhvLwXr1JcF3X8gtDRoWuJZMv7NbPhQkn2Bv3+1WZelWeF
         JrCVCix2fAb+saj4QMx/moJA+O9OIffZ8GWdUX8V4kI0SfyI7pFQ4eu3faGHBDcDBnVI
         XwCsBHJ+iMVXGz6nDDHEXqTLrnxhVCCPYOG/Z23Ii4xKnKLE6xGyGiKv5O1wGZgZYkEf
         WMPZjimZyPllttXkT7brdvRY22VpAYv6WCFqma9pc32tY1Mh3oytwBmIs2N9nbSWkM3R
         MgOw==
X-Forwarded-Encrypted: i=1; AL+hErHE/MRNWp30DHuXu5Y8r4lClpn/4f2j0PpBBpSCLH9QSPOkm0gyDHbhwLtCNCfjbzCRzrLwOOTFWem4@vger.kernel.org
X-Gm-Message-State: AB4q+uEX3Uh5u4j2/DHVHwIhrtmUKCUnkGNHp0vYFBw5VG8KHQDP4bXL
	ldMzNVLpG48iyGI2VvauOyzaNdLq8xBsEGRC9vp5ASJtmQnofkPsgWlngizVUXuXOB9k03kzmDF
	FXC2/iu2z3MDf0W33tDdy6uTmEvRSsH65JJjo0gVWDYgVnF8EbyRZr2IgxjKTBAwW
X-Gm-Gg: AZFdTZdIM1iPcaiarkdahFntxbXokGDiLVfUf8S7ecoRHoxtF3cG5FFEVrUYxN+G1+G
	GROXoJss1y2xOC5gWJHGsNcLq0N7lxS6AxgXTHew7+cRBLyQGUx20OXYytyWeiY9U9D1KjDMbC6
	1Nv86c0g90AnyoFJ5yyBJ5TjL7s9jW0X3PSJVM+m7k50Zzx0bWUdS27d5EWKhVrf9VsW71hcsPd
	DnJ/0vCb7HpdAu/BwStfsayTJix0RYosYTRcl4T2kO+yt4MqHbxup/7oRSHA48RWTX+TD+JwdJH
	v8Lkk9XgDU/m8x6VL9gI4gCQWLH58SACE4m49yTumpRvhDWL/9Pvpb6aAI8SxmsyXtPi5ouJw8d
	mOntAcHwfR7RO845jURF7hVhPBDqcH3Gzendx8br23sePQFi4kx/wYTwt64vXaqY++pqW3UlH+a
	FPmX7ikPPJH+TlEiFEXw1G+zHXtPbjbLjm
X-Received: by 2002:a17:90a:dfc8:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b86f6b8824mr2029190a91.20.1796799226611;
        Tue, 08 Dec 2026 22:53:46 -0800 (PST)
X-Received: by 2002:a17:90a:dfc8:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b86f6b8824mr2029174a91.20.1796799226082;
        Tue, 08 Dec 2026 22:53:46 -0800 (PST)
Received: from [10.239.96.119] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846927fasm730969a91.17.2026.12.08.22.53.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:53:45 -0800 (PST)
Message-ID: <931882cc-1e94-49c2-86ca-6679803dd547@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:53:41 +0800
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
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sDWKRGwZQDOXZDxuypwkVhY17Sdaa_sT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX/Komleu3gnSP
 H2Vx/yMX3G40m2CqpNQQlKrC40BSGAgLQbiyOVftwWthzmduXNozG2si7MKklzelQ8Xw0/0AU8B
 2yHy/0MV0xeLMOChvYTbpa4eBFhCU54=
X-Proofpoint-GUID: sDWKRGwZQDOXZDxuypwkVhY17Sdaa_sT
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18fafb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=waihFY9aRnLWQaZruFQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX1HcttSy5DmUs
 IBRHdyFymj9Nv93LCPV0goFNBosDzi4QtPRdYAk42G2gfXu9aWYlqYZRBSOaDGIHBDrHExIf3ci
 yZ8HU+zYZWiMUXx4VqAzeiplFzGSTo7n80cj/tOF42Hb6+lh/CjtTny5KqbIOc1e2QqGow+nMcT
 Ykksk7iWV5PIc4Y/AKu2kLqUy0z8rfqzDKWdBlecZz9cAFICYeUW8CB97pb7IqFbkP+WC3gAscd
 OXBaf8AUZOmhPowSiytrmMmDiVPYuO0G8LWNw4MT6bjUQJlfmfkImsfP0qCa1lg9xJ/cVLlMUCO
 OT/7u9BFsLf349XkNYW13Atle+qRt0lxQ+Nd2JzGUKsHcwFl2XKPRoa9OSWJ/xL6+Y7sL7mQMd7
 j64qdTw3xbS6cvED+HqKZwS9DgA97wa8SjJOypNP3YDWoB1tGV4FlBQCL7IBouEkHCtAcjpWQNz
 e8HDQELJkygvHsYoUvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

On 12/9/2026 1:52 PM, Wenmeng Liu wrote:
> Add the S5KJN5 image sensor enablement nodes directly to
> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
> and connected to CSIPHY2 in four lane mode.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
> The existing kaanapali-mtp-camera-s5kjn5 overlay is kept for the CCI
> configuration. It now disables i2c9, so the sensor is controlled only
> over CCI when the overlay is applied.
> ---
>   .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  4 ++
>   arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         | 70 ++++++++++++++++++++++
>   2 files changed, 74 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> index d0e39855e0e62ac9a7863bef122d5a595504aed4..6daad8df5b5f3800eaaccc61f9e8319092a8d6a2 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> @@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
>   		remote-endpoint = <&camss_csiphy2_inep>;
>   	};
>   };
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
>   /dts-v1/;
>   
> +#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
> +#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
>   #include <dt-bindings/gpio/gpio.h>
>   #include <dt-bindings/input/linux-event-codes.h>
>   #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "kaanapali.dtsi"
>   
> @@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
>   	};
>   };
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
>   &gpu {
>   	status = "okay";
>   };
> @@ -916,6 +952,40 @@ &gpu_zap_shader {
>   	firmware-name = "qcom/kaanapali/gen80200_zap.mbn";
>   };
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
>   &lpass_vamacro {
>   	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
>   	pinctrl-names = "default";
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-knp-camss-4d6ef8271828
> 
> Best regards,

Tested-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com> # Kaanapali

---
Best Regards,
Hangxiang
