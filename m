Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015819;
	b=GQSsQc5GusK9TgX6R6bcX0pgfkpHqH/A+ZdEUi05nrecTn7gv9MaOn+HKBDmiGUcwzjd
	 rrwpfp0RpdzbbNUj0QBwlwq9P6qAHLkJdEGavO8xB7FBw7gDlx0bzSD/Seon3ojPKjVqh
	 z5O10769eDqasEUxWk0aV5N114huh3CW0+C8/O+e1prOSUNkK9ftjZd5SAUACovSmvL1N
	 RYY7/YWwTRw3gm4Q/eDwdrVBsn0pu2TyQNz7xoF81rZCFfMQ5swfMdUY+6L6AukxQO63o
	 tVJD3LF+k9dSyYt161NKJNudd11f08JuznondE1xoMwSvtZcV9dS1sBpQPkG/DMBX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
	b=kWeDSO65smNfscmqj7kWCHdPux+UqJO7tu3sGR58YD3lsnXCX5xl9Hxen0+nOtdwpoq2
	 uC9m02dT8R4ZEsHMzGgcHggF2dCIf4x3re0nQwMbp6CYYPOJYgZECL76iGYOcYx22qt9B
	 kYGRFkA05GmKd82e/XOTRAPKYUXesoM0zv+RF6i3x9rSi0TVKYO3W7w/9dXXVrLpSPbOC
	 lCClOWMhlKNdpXLW/p1eEwnI9pCcz3mYMvzyPpwzK8J3UdJETLbN0xaRQTXdYZNiFM8GN
	 GYcgqGkuiQZzOV+zP2acCnXgfdWYTZs/haDcGCMiWrSybbhLkeI4dhBNMD5I6kdT1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJFvudXL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A18F606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A18F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJFvudXL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qUvQ1631338
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:50:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=; b=GVKqwGIeZIOrUg91
	GBooDWkRFZcVl0Qyp4SV0J2Lsork+i46iKw4gXTrkCTYjkVF//Rr8NH3O3SPMgei
	shrAyimu3FEPQ0iMsT1O/NrwU6IS/ntBPOX/asHN5yZjJ5Ss0f5wlK0inpMVxG1i
	V7ZWs/xbJ01kyQj2+0WlbFoPGAmek5082wsBF0Xvr2MF6npkRJtgAc6uZGiawsTA
	SSBiQAGmXJ3/OosDSoMEe+Q+mX9joHlFd74Wf49bQIE1QRrCamp/OkT4+SDuVTX3
	k3m/IXEuxU1W5ZnOxg2hlGZTcTvPQk+pOTOmiO4vIt9jniZcZ9LNdYe6YK+mSf0E
	5qfUJA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb3ac9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:50:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba327a527so2326215a91.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015817; x=1798620617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=KJFvudXLADWJT0CeZKxU5DQS/QpYJ3iJqa6tNYX26CrnNRGfbMnYZFytl4arJn9TBm
         13n7H6gLBmhvnCPCjbDtLJ2XwfTUeMcuazXXKeY95R31oMK/41T0npBugBmLOR3TdYzs
         oaZU8saa5w0UdeZJvhE3NIVjPie6Xy/gQntP7i4w9egwUVUlIWfnSD5huszAtVfRwDfW
         jxHkVgaDWrdEeTvEh+OjxzEJOUYHmTpln6pQB886xWaoCO9yu+irIZF4Wz96iVrNLoY2
         1mufCFOpWLuC7SAczX/sVOtLmsP0lQzNyoaJJlWIFGjS42eZ6WMn4ShaADopLWvuxcC+
         Bp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015817; x=1798620617;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=ITz/AQ2Cx0gYytcCQXkvAzog5u3mIa65w9BUfuOWcpu0wtCFxrLuAF9vdqBReOB4ms
         e8Wu4gZh6hoG3Oa/V620My0gXHU1f99/F3wM847nIDfR2fjvP58/m58xC9GlRkOkMpVD
         rIghxyqi2uJoMp3GnlNmEsNS36LUgdx9I4pLXYaoHrazMo725061XZzbV58V+uFaO5To
         MrqFrcNHGT5YD/9KGiAf/KlSYLidPlIN5nXhvX/+9+JmaMTwXGSpQPCOVj7CytvTr306
         zCTQ9eFVduFvp+LqZOcDdtOrZSNDkXlRnGvJBiEx+DzCUGUek9ZFVb6Wj8knlBtKCqPa
         OT7Q==
X-Forwarded-Encrypted: i=1; AL+hErGVh7cyeTZTXaUP0QY64wIAOLStZT1mWdqlhcufS1EsLqoCScnjcpX2yPlXfozUHQcdlidXtwtUG366@vger.kernel.org
X-Gm-Message-State: AB4q+uFMVa9VMpqJHgDnrMoU3oS3zoxv0cNRFrJj4bwEoaANHewNnkmh
	mSUON2fO/5MgQskcVKQllw3pIBCu63oJF74ER1I0C9L0adT+b8ybQ6q8mTPWefXvE2YLxk0751P
	EZTqRF8n7P++ogytWJ1eXNGoisJThG/lb5IuGcy2+cfx772Suz9M1soWuHcsSGw6s
X-Gm-Gg: AZFdTZepdnkP2iQKShBFlBg4p1YopSuSaVOt5Lnz5kk6cKaZR+Q9v2Abhn3cRjU9d/M
	Ug7URbWmv/rooLGZAjLJNzdPfW+Vx5DlMRRA0hnz0Vc8E1VN6JZ51tg8aEGd8wJjs4f1egIF0h8
	gTsuadKS2oG2ST0jazp2D3T/qJBEB0NFKm2yHsIVgZ0uz3dPqChrDMHKKmSuDiIUOm5N+rRZfky
	OqDd4VIGy9Q7VAYzkTw8Wd5vxGQeUyaovKp62XDprjgSxT9zGXHgxed5rATn02TSgiGNK/gvMhF
	v6LyRKTcWbvwvaQuZMHeN/F49lF6jQex5x44VbCwQk0LXNPoU3BTRZZvZs1mL123usUEfF250QL
	EivsdyftAtrBWb+c2rzZxYFj3RqBEoLmsrncgiWW82NJ7x5w+60amqKuTDT4Hd/1T+N5UehigEk
	nH3HY6ywFvLh7raHOZwDV737zrNvWkfaRBQNQOrBCm
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265992a91.51.1798015817031;
        Wed, 23 Dec 2026 00:50:17 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265892a91.51.1798015814067;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
Received: from [10.133.33.204] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm5172258a91.13.2026.12.23.00.50.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:50:13 -0800 (PST)
Message-ID: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:50:06 +0800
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
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: JaQJ2ru7rxZ1UQvGRuOEPD61rhrmGIfx
X-Proofpoint-ORIG-GUID: JaQJ2ru7rxZ1UQvGRuOEPD61rhrmGIfx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX3BQ0aeYDerbX
 SuIA9X/5i8SJmFPrTe/v2S1eEouQn7FhbPVeGBPact6d9H4Opm+IKIbxxQb6pzAAS46o/jSk/2I
 9vpJmC/OUjijTDbw5GFZ353zIpkAKs8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX68gRbDnFWOCL
 f9ReQwSwOUY0BVzokF/ra1cgUqiexkB3RWvVVkLrafa3ci6fknL0oB1Ky1qV0KMaQwPhBbT+lcn
 nHhIX+4gMNhhqnF/UNBHszcGU0iXyzdQX99eVKxyKW4ap9+eB3mwUz34cbtBIP/oMJYRTOJunuA
 u1lDWjktQkfwebyEucqm2/INAFbEUJZS45NNTBxKzHkEz/p/oQbU2eBxdb4nCqX+MoIvvH5vXkx
 T2w2lgNT3ivtZMOI/Ps/LxxWoZac65FyJVArf17upPTBghKErTMOtuV4swDgHLOvUmjxG3GKG4/
 v30iRACmzm0jK7rO5xL47Zisp8e00CobsAo8R3Z+WN86LcUOSVj3Z2lowUgovaD3DIDesSOMrJ/
 lqI5AW7FSZMmIISFKX3vYioYamToFTiOLl0abNQx9noWHDz4Mb0JNv6UtIFu/SuGflXlKPtTZmx
 bUl6jYXmTn9nQwgD2EQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b8b4a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=lmcUDJz8gdgzC2CIjksA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032



On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> 
> Describe the IOMMU instances and point the GPU and the MDP at theirs.
> The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> qcom_iommu convention: ranges points at the context bank array
> (base + 0x8000) so that context node offsets equal the context bank
> indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> instance.
> 
> Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
>   1 file changed, 73 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index e405cf754c57..6b50782b22d6 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi

[...]

>   
> +		gpu_iommu: iommu@fdb10000 {
> +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> +			reg = <0xfdb10000 0x10000>;
> +			#iommu-cells = <1>;
> +			#global-interrupts = <2>;
> +			/* context faults are signalled on context interrupt 1 only */
> +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;

Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't 
index 0 be SPI 240?

> +
> +			clocks = <&mmcc OXILICX_AHB_CLK>,
> +				 <&mmcc OXILICX_AXI_CLK>,
> +				 <&mmcc OXILI_GFX3D_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc OXILICX_GDSC>;
> +		};
> +
> +		venus_iommu: iommu@fdc84000 {
> +			compatible = "qcom,msm8974-venus-iommu";
> +			reg = <0xfdc84000 0x2600>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			#iommu-cells = <1>;
> +			ranges = <0 0xfdc8c000 0x3000>;
> +
> +			clocks = <&mmcc VENUS0_AHB_CLK>,
> +				 <&mmcc VENUS0_AXI_CLK>,
> +				 <&mmcc VENUS0_VCODEC0_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc VENUS0_GDSC>;
> +			qcom,iommu-secure-id = <0>;
> +
> +			/* VENUS_NS */
> +			iommu-ctx@0 {
> +				compatible = "qcom,msm-iommu-v1-ns";
> +				reg = <0x0 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			/* VENUS_FW */
> +			iommu-ctx@2000 {
> +				compatible = "qcom,msm-iommu-v1-sec";
> +				reg = <0x2000 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +		};
> +
>   		sram@fdd00000 {
>   			compatible = "qcom,msm8974-ocmem";
>   			reg = <0xfdd00000 0x2000>,
> 

-- 
Best Regards,
Yijie

