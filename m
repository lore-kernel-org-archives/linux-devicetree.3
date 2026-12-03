Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265245;
	b=ZKK1VqaWl0vo5lNT+w5Np1Zk6KxkWEucgkROIUFRefyLfXARLLE6Stvl4nPtTohv/BQs
	 lq7YcGigqhckuoaLCCBVobdwVW5EW7oTajseTUFEXP2sfFIja60h9poY6fXSUqn44fcQt
	 5l5nQsd19kKxQYzJzU0BnTukLX6WvEnE+QlfeBWWXdBWTP/XFh20e148ekhguPB9Mj/XP
	 sNF+atPAwgpCkmZ+ZaFMGEVtACrOQG3sULTfxJlqKcSBrikzZ+1Lmtxb9uVkWRD5OE4qE
	 9qhi6c31mIytYlpRd8xdUuoGg4R73GfEOnZcIW7Wpg0Qs2g6T8rvlMs8G3XeCXTgIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
	b=JIdGZtEcXlDuL0JkZ0E8+m72HVTTlAN1MEE1+oeVnPKO1PlZRcStgC6jKtECLFXb5Ziy
	 8uNo5Hz14iOR/wNHhvas0LBxIsZv3w8LtvKszaXs+y7FdDYfYL0/z4CYbgJ2aPAaU4GBo
	 EBA4gJy771qy3J4ZfiBqdNF7PJ9G9W8yQcfSU5iiGqXtdO1Qk2RVSreMbKOIRRojgnu3n
	 J0p9cSj5P8Xd7MBJ+UQfaJ3U34GUNP/Tfwamh9+AqAyhS9rl4VoRrxo6WjajTFS6rQ/wg
	 aCq86bZdqAyEdB0Fj5Lz7MyqjqOOG+GJDGsVevxCQnbmAI6aNCIeeI6+7AR+8EmFQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idCKCoqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8ixmGgE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA02E606A330
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 02:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA02E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idCKCoqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8ixmGgE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B306EJ42991406
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 02:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=; b=idCKCoqhZFLVSvmW
	o/0fvqa4UCmqWDAFuIuhZYngNUdLb7cLXH2v4bQGvprJ5G9Sx7OVZuvkozoT9cQw
	ntgThG7lCAhAVxJ31EOQqZlLd7Xu5C0T5Krs1DHJ6da4jRMZ8+LPVg9rjBAXR6tu
	W9WzJkXm9vSGHVMEl64DDXqqIwPKR2RMQDzR85cVkWQ/bdiA0w7dRz4FPVZmj81w
	cMgo8DHLnTQnzfHsnBXyyuQ2f5c/BVoBr7F7IurcFov8ECO1mncC1TiWSPcOxE35
	XXEdMZYATQoneP2eEziwKmvtph0BBNctECRrfxXyPfTtsZUyzKPBiaX1R+KuH9m+
	ewnYwg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr72ewp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:34:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so244704971cf.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796265243; x=1796870043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
        b=A8ixmGgE57NnwloXuYNQR7qg1yHTcWgMTnfbuApuIGP/Inn2PStlu/zMeTUUWfktfa
         JXcd0fXMdQ4OxYTK8f5T+54nDGqlD7MXDCXiPrlDqq1lyImVP61BDHWrCyo/M6UXHpVm
         d+LXlR7W8uoOEgcCk7UHGlWSZulMolqkxtE5Y9rDMMRNrit1q42kcEq0Ti5ZWo0HMSn5
         YowSNYlKWnZ0rs0/6E/Ap2L4QHw3UZacfpzF1njtSwec0p1kwhuF1tFzwPAZ6Acq5uuQ
         ozYRvdHnccaDC1QHKYFBbFSka4zdBbhu0NJ2ojMp5B7ui4rki9uL+tVTfj17mnnv64ZI
         0gNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265243; x=1796870043;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
        b=y61f6zXSjpG6cMgFvoPHmKjuiA+20JG8332AkiupllXKpvhpdt2VN70rp1NjhTrClP
         evOhdpINCGlLdZUho7RUnlmsrAxV6GilYsRiJEWfb4oVLO1favAPMql47+ixIUNcQngk
         mNJHYSDiUVg7NTpcrwK4pHwbAih31SSpd+fA/LH6fPQhxr7hNBASCdU6tjLI9rwiFO0A
         MRP5h8uyK4CISqLLYEK9Q/7favxWGPdXKMIbQdke1Megz+LQR3pygjnD5Rriax/DdyIy
         DQ1y+IxxP0KjJCfK53zbscLVLRoxyDx18xhDdKFlzfY+2kC2vc+X8Mmlaf2pXDzoyh7r
         xhZA==
X-Forwarded-Encrypted: i=1; AL+hErH29pMVD5NjIJ6PPQw5hY+gkYW+XVRNQepR6gkk4+vfyPInZQ+WIP7FyOcEg3h9cS18BFx24LuOktEs@vger.kernel.org
X-Gm-Message-State: APuU4Z+Usmi0OFR0pHp9vRpTR/u06a13UXSfwcJ8rfz9vvYV8O6sxrJd
	UZz+7qIZ4E7lpLN0fpbpdKuk8cr6NDEBseu9ZLGEvdBoLzznY8d7kkNgy9iYYtlLcV0U6u5u27K
	CXn+BkhTD240C5vddIAn1Xtym+k89Kf6AMyGsih3a7xx32WIL/yjgXO3AdL76xXdU
X-Gm-Gg: AZFdTZfLd2hALzj78WIVznLkJkxVy9DcVKBwDV84lLZm5TDGiA0fRU+tN2yXT6H9DnD
	OTsHai5EnZ0HX231DxXyk4u3s4ODWCPk8L2+lB0r2lLnpKMIInuIoS7twZezAKDNROydxwR9Dyc
	POOpiLM0MhqjkMk9Xr3zaUXzXto+Mn+YHAekKMRH8zjOTwylBrxFRjiDuuMCDhUJVr0Ifv/VGsM
	WIG+NtYTYMwQ5FmRDrYe+ZvpcCgQt6/iKvb1rDO3ZOhH72bOmM1LrSxVKi0tF5fWXBGMJM8PgfP
	RlEtPKlSSMKj+CIxuCUxS6W1QO9cBIuJ60SvuyjxdVAmBUlLF5y7b9UMaTxzWokdRjTn91XlZxw
	WVK3MHyRwU7WEEtoA7CZ/oXCol3YcqtESkmTUO7Pq1swE4kuysHjcDt0kmnTEIeWPBgC78zfgD3
	28DFO1LmkjPuichOuO0bRHT4BERfP9mAP7bGQ=
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr861711141cf.18.1796265243089;
        Wed, 02 Dec 2026 18:34:03 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr861710701cf.18.1796265242595;
        Wed, 02 Dec 2026 18:34:02 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm345517221cf.27.2026.12.02.18.33.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 18:34:02 -0800 (PST)
Message-ID: <167d7377-a48e-4c57-a691-1d8877157b5b@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:33:52 +0800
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
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
 <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfXxrgtDeAcgKkm
 4U1i82zV5oHod8KlOCoaH1xTgMBE0drYiYnOowu1pVEcUVMkMkJ06eaqHf72pyt30eDlSzd/6u2
 Ix98zNVJCNb34J8eXjFT+6vUYwkfopQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfX4twlfyWkW1vH
 +n8tlbkvyuHbmJAZAuD76r9LuCGlVNkMrSSwhrslSZ2s/4F/AS6dDv6qzOUnorvigbqP5BCRsV6
 dTM5KhAXDVCDYTc1bVWZZb7PYi9EWa6BZupKxd2vS5WZwQv3+RvpjRbbupsRCZ7+7lH4u+cl6k3
 G82a88xflpFTBSOVneA/8YB+TILM3ix1+yE6taPwQibyT3ooXdDCdUbfMvPztzaGvxw3glebuMz
 s8yUTvZuElP5G0ycN4bT/qLXu8U135QzIyL+if0PrKyfTaUHp6vIezVeSd3+XB9dk4up/zs60qs
 FDe7wCd12ijPHvs8XSBE76Myjbz/q4trBkOvXCLpLR23jcw0zTrbgHeuqP8EJVuHiAmkI6gmdbD
 On8GW19i4vCemytr+L8yat74bHTMv733k4sbTJ1VMcNfxMBOasmdLML6y1Duxg9XceOm8n8KKiL
 oSVwi4G37Kw092vKNrQ==
X-Proofpoint-ORIG-GUID: PAdHB9OQX_5mU-LA5X9cX4eGZALOAZVZ
X-Proofpoint-GUID: PAdHB9OQX_5mU-LA5X9cX4eGZALOAZVZ
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b10d51b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=0nUv2WJllfG3Lt9oZs0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030009



On 12/2/2026 7:24 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
>> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
>> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
>> The overlay enables CAMSS, CSIPHY0 and CCI0.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++ 
>> ++++++++++
>>   2 files changed, 88 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/ 
>> qcom/Makefile
>> index 
>> 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
>> --- a/arch/arm64/boot/dts/qcom/Makefile
>> +++ b/arch/arm64/boot/dts/qcom/Makefile
>> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)    += apq8096sg-db820c.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += apq8096-ifc6640.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-emmc.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-ufs.dtb
>> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb 
>> eliza-evk-imx577-camera.dtbo
>> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza- 
>> evk-imx577-camera.dtbo
>> +dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-emmc-imx577-camera.dtb
>> +dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-ufs-imx577-camera.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-mtp.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-nothing-froggerpro.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += glymur-asus-ascent-qn10.dtb
>> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/ 
>> arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
>> new file mode 100644
>> index 
>> 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
>> @@ -0,0 +1,84 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +/plugin/;
>> +
>> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
>> +#include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>> +
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy0_in_port {
>> +    camss_csiphy0_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy0_out_ep>;
>> +    };
>> +};
>> +
>> +&cci0 {
>> +    status = "okay";
>> +};
>> +
>> +&cci0_i2c0 {
>> +    #address-cells = <1>;
>> +    #size-cells = <0>;
>> +
>> +    camera@1a {
>> +        compatible = "sony,imx577";
>> +        reg = <0x1a>;
>> +
>> +        reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        dovdd-supply = <&vreg_l7b>;
>> +
>> +        port {
>> +            imx577_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> For instance note the difference, here the 'data-lanes' property is
> justified, because the sensor supports another option of 2-lane interface.
> 
> And even here it may be removed, if there is a match with a selected
> "default" hardware configuration, though I didn't check the .yaml,
> if it is the case or not.
> 

The IMX577 driver currently only supports 4 lanes and checks the DT lane 
configuration accordingly. Therefore, this is required.

Thanks,
Wenmeng

>> +                link-frequencies = /bits/ 64 <600000000>;
>> +                remote-endpoint = <&csiphy0_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
> 

