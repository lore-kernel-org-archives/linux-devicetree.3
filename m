Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021751;
	b=WQDVA+ROPx1b6Sj+2HSDMaojffQxAphDHRKbd49aTPVI1/N8PkICVx32SODb2VurviFy
	 jYxFhRJG4gQJK7ZjWhlMStzSmDTjSy2ZrXJqaMgefilG02Aqal1s0vlXNmW9oIuxylmVB
	 cJgnh/pMq0raDfAPEKAl+9ILQ07lG8TofRTe9eMOKv/59F6yU4k9HzmLNiwqJjFfewJPK
	 MK6B2Z/4BvBO+3Cbc54HYR7hLaWOp7pkmCeeqEhLHiCIsQ6LQZnYsrSTnY4oQSYIenvj2
	 TTD8P06eUfUadiUC5gVRi7N5/+TkBulmw0tIeSNKjr8RS86zbqAzcAVyoGh4ksDKM4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=;
	b=Bp2wm/o7AZW23kbdWZ8+VbpGFB2GuXO6AxRdlFDRZOve3GpUOkQOvwZdhH5nk7Ej9R+L
	 XwiLSG/RjUALilobmfZQ0tKrXUyq1QXsC5dyAFDEk2dmfPpztNoMbAJ23Yri+38m6VIEe
	 QBoMIpiOL+b4sgOMe0rR/tOtFNOd+zh2L8DQPqZOsbUAK7IMQIGxqt5apVpL+lnM53TVd
	 coJWeXk82E38HNHgH5yhUoFnbPqFrB+J8ewkrAF8QwYE0df0ohMKUMXJO27TUa8SBV/GB
	 qSo3GZ7hvVUAjMztN/WKe2C1uceLiyxXzdod1Qix+Dwy9DZrIhuRAuSZav43C1W16Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iaoNCnwN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kHL70XVr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7940C606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7940C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iaoNCnwN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kHL70XVr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GJjh1808435
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:55:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=; b=iaoNCnwNTtXqzgDF
	mjm3mE2QtS918u/DANgpDLd+aFtkQJK+14YO9COd3PutqqGIrBiNHRI6cRZqM+3G
	ynoVNADbhmc5wd8GcO0DT66y37qSPrHiR0vIKDM+AqOI813pTEk1ezfvRLm7LJmV
	HV3ltkCuv6JleLWC/xtqo8PExx526aliq0ym+B83Qg2aqcsF9ESfir7ERlp/Le2I
	RjVVNC89a3+DBHJlwarAuWMR2cUcwaPM1OZYtJxkyRnRYAAIHJ6UjqvM92tPUGE+
	yk0wdZOUV75IISExIHBn7pZo4x6xRD4NDEb3Tdi9nqwGoaUmbb1DHZJ/6m6oSjVf
	kuvorg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u52hw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:55:49 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so19501191b3a.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 22:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021748; x=1796626548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=;
        b=kHL70XVr5wtpXbadCJwdODLkDbLiiRYfpoorvLXo6wM5lysuXnBPtDlVYzSKYxP4v1
         mO2lswB2gaLRI+4ypfJX/zcpNP9PE7qBdcWZVn+8ls9Td3CRi6/Duv6j4/vWRbtCKBrP
         nAR6U+VWvLOkAHckQg4gMy7EIM25ITGp3QBNVum5/T2loA1OtGg6UTPj0huIV3pnDwYL
         yt9ee/ZwXMyc4M9u+tgbmkFAAYlBi9GjntMK5AK03M70EPDgiabtRkeJdUXropUZT5ry
         c08KVccUtxVvJOxDVoT2NC8J6hsldLpopyuKGGV0dinu6xg+qQmKXaHeFl14KGKxLMqE
         6jzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021748; x=1796626548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=;
        b=E/FV+QD2QQO5Zpp8s9C2+lbVz4HOy87m5Tb320IGR9hmuaWlQh2lGW9Chfzk5YnzOp
         TZ3yHfnc+5Olwu2sbxFlL4+2sPBmESPJcF0xZezYN1bu3iHGR7I1xPsTSFolUuH44S0e
         K15BLo2v5c9EF1VQe7v6vAlzLvgJFBLQkWUroULEG5EnEOynw75rp3gWOubnlquTCUYc
         xYYWi64iix40o3DWkGX3X0Ihu1bEiQWtblOP6PAzTw/ufTWZgdye8aJdgxTTnRWIpbck
         sufOSPZa7xtCN4DAMpLPnnZ/nPgXCFheLs5OI5CPd5QX9tcrAeqoMyYtKJCBFFE+kaVR
         OwZQ==
X-Gm-Message-State: APuU4Z/ZQhX+aQh/2bUHQOQKR6fbqP7/tOrItW0ZblWFkaaNcWNdqDkR
	K2fYR0VQ1mKwiZTfrcgLKLptxTCed3lZCzGjUqmGyKyH40dPOV09wFEkld2Ank0gFfC1WYX4hMH
	Rv/8W42Cw0mCmLZ0HmAZlOaK78M/NMegom3hH7ZjmwDQxTHmlbmuNkLSLDeJUODxS
X-Gm-Gg: AZFdTZfdK/14YVLsioDTHjAq6EcMtPp6+UccBueWj9yMJYppueruKJ59fulWA2552Aa
	tpRjTGccq8gaIyrvutTb6ytgGjUCxtlSJZKcXU1VYxRDMJuIJWN1FYz5OkMmaJhimdcXWptcb5H
	SVAYJg+L53VQyDoIl3zlKOoM1ikXQu/7AQddriEm8NwwakONjxerUu2DfEwTpAehmoJA++XvKEs
	iiBS0J3B36HQHwx/tmky/+/ZJRoUVXz499akeFSjRqFJFZgtNWwn9E6ToLJxex60JJ81Hrue+Ii
	Vbr1rvOOakkWKdZCHBNylxdbRgtuokL0M6mIV3MbwXpG1hPkbaatmhT6OjtheWGCIXuIQt3XBuv
	oTbjPX0WFpgSqIz73PD+JsBnHvil9wXVFgRiXOmKPYHGENi7rVA01lc55eP3TcLavxmhrxWoofq
	R7zCYR
X-Received: by 2002:a05:6a21:6f11:b0:3f9:386e:711 with SMTP id adf61e73a8af0-4014c3504d9mr34945848637.46.1796021748208;
        Sun, 29 Nov 2026 22:55:48 -0800 (PST)
X-Received: by 2002:a05:6a21:6f11:b0:3f9:386e:711 with SMTP id adf61e73a8af0-4014c3504d9mr34945828637.46.1796021747737;
        Sun, 29 Nov 2026 22:55:47 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm7510499a12.25.2026.11.29.22.55.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:55:47 -0800 (PST)
Message-ID: <c0e71756-02cc-4b33-9651-a8181ad47879@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:25:44 +0530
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
Subject: Re: [PATCH v2 1/3] arm64: dts: qcom: nord: Add iris video node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261126-nord-iris-dts-v2-0-bb88dc5832ea@oss.qualcomm.com>
 <20261126-nord-iris-dts-v2-1-bb88dc5832ea@oss.qualcomm.com>
 <sashiko-outbox-235642@kernel.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-235642@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX3/pGbtUncnT6
 kZ8OzDzwkY6Yhgly5YP8dLcSXOTYZwOQlb3L21I+S6SdEkb80eXjbUU+ZH5uotsqLJ/cJZg12KO
 OygpyaKx9b7zdvcQ9ySY9jV1ZVjlMD16RquGud/4SzxCRecPObX8uBdKiRgbn+K7NVW2Ex6aFyV
 W7GhJB08cnb9Fmt9zPTs8tXIPzz4gP6+NdeGcdiSYLqbT57jofAkDFih1L8XcOFhVbw9AFch238
 YyEA/6DM1Rq5MC3T+Ifxcw49/qv+RiYNIsPXmLc/WzjMgPg8IeQIgrpBVPVvzDhsm4tt0ZmpLc5
 Yi7jD1U1pyqVmaWyWjU8Ctt+wnZpw7e1zv55gGBDc+8Y7/rTYpHcDZTIrg2+MQfUTAT/JZdyHby
 YSfANmlHQu/xuea5jnnUjD5jKGGxRlZcP95DNiV+4AWsbTT2lBsb93/nNOYd9O/uHEBBNMvoM+9
 g19dz/GzKg21hpj59gw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d1df5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wxIrF0aJdfHmNsQYYgsA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXzOFXPXmqsE5e
 Y2fxDjr40Eu/QxU6mDLXCI6GpTFkH+ntHBzEOuLn66jEBrSu5yJF0SsITjIJPAzTD9qlupEhayt
 P2JK1NvZaZ2qTgh6lOSeSLWKAL20ti8=
X-Proofpoint-GUID: AHVBU5FXS5QY4OKB77CBdWboGIij9Sij
X-Proofpoint-ORIG-GUID: AHVBU5FXS5QY4OKB77CBdWboGIij9Sij
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

On 11/26/2026 7:16 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: qcom: nord: undocumented iris binding and child
>   iommus nodes
> --
> 
> commit ab1d158c6cd044102623ff66075b408a2a4b580f
> Author: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add iris video node
> 
> This commit adds the iris video codec device tree node to nord.dtsi and
> populates its clocks, resets, interconnects, power domains, and OPP table
> in nord-embedded.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
>> index e6d0bd21744e2..8af7d13b30eee 100644
>> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
>> @@ -380,6 +380,94 @@ &config_noc SLAVE_QUP_2 QCOM_ICC_TAG_ALWAYS>,
>>  	pinctrl-names = "default";
>>  };
>>  
>> +&iris {
>> +	clocks = <&nwgcc NW_GCC_VIDEO_AXI0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_CLK>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI0_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI1_CLK>,
>> +		 <&videocc VIDEO_CC_MVS1_CLK>,
>> +		 <&videocc VIDEO_CC_MVS1_FREERUN_CLK>;
>> +	clock-names = "core_iface",
>> +		      "core",
>> +		      "vcodec0_core",
>> +		      "vcodec0_iface",
>> +		      "core_freerun",
>> +		      "vcodec0_core_freerun",
>> +		      "vcodec1_iface",
>> +		      "vcodec1_core",
>> +		      "vcodec1_core_freerun";
>> +
>> +	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
>> +			 &config_noc SLAVE_VENUS_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
>> +			<&mmss_noc MASTER_VIDEO_MVP0 QCOM_ICC_TAG_ALWAYS
>> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +	interconnect-names = "cpu-cfg",
>> +			     "video-mem";
>> +
>> +	operating-points-v2 = <&iris_opp_table>;
>> +
>> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
>> +			<&videocc VIDEO_CC_MVS0_GDSC>,
>> +			<&rpmhpd RPMHPD_MXC>,
>> +			<&rpmhpd RPMHPD_MMCX>,
>> +			<&videocc VIDEO_CC_MVS1_GDSC>;
>> +	power-domain-names = "venus",
>> +			     "vcodec0",
>> +			     "mxc",
>> +			     "mmcx",
>> +			     "vcodec1";
>> +
>> +	resets = <&nwgcc NW_GCC_VIDEO_AXI0C_CLK_ARES>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI0_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI1_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS1_FREERUN_CLK_ARES>;
>> +	reset-names = "core_bus",
>> +		      "vcodec0_bus",
>> +		      "core",
>> +		      "vcodec0_core",
>> +		      "vcodec1_bus",
>> +		      "vcodec1_core";
>> +
>> +	iris_opp_table: opp-table {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-240000000 {
>> +			opp-hz = /bits/ 64 <240000000 240000000 360000000>;
>> +			required-opps = <&rpmhpd_opp_svs>,
>> +					<&rpmhpd_opp_svs>;
>> +		};
> [ ... ]
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index 56778dd444e4e..c73db8cdeafb7 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
>> @@ -2371,6 +2371,34 @@ pcie_smmu: iommu@9980000 {
>>  			#iommu-cells = <1>;
>>  		};
>>  
>> +		iris: video-codec@aa00000 {
>> +			compatible = "qcom,nord-iris", "qcom,glymur-iris";
>> +			reg = <0x0 0x0aa00000 0x0 0xf0000>;
>> +
>> +			dma-coherent;
>> +
>> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +			memory-region = <&video_mem>;
>> +
>> +			#address-cells = <1>;
>> +			#size-cells = <1>;
>> +			dma-ranges = <0x0 0x0 0x0 0xffe00000>;
>> +
>> +			status = "disabled";
>> +
>> +			non-pixel {
>> +				iommus = <&apps_smmu_1 0x0940 0x20>,
>> +					 <&apps_smmu_1 0x0944 0x0>,
>> +					 <&apps_smmu_1 0x0960 0x20>;
>> +				iommu-ranges = <0x25800000 0xda600000>;
>> +			};
>> +
>> +			pixel {
>> +				iommus = <&apps_smmu_1 0x0943 0x0>;
>> +			};
>> +		};
> 
> [Severity: High]
> Are the binding and driver changes for "qcom,nord-iris" and
> "qcom,glymur-iris" missing?
> 

No, they are in the series listed under "Dependencies:".

> Neither compatible string, nor the 9 clocks, 5 power-domains, 6 resets,
> 3-tuple opp-hz entries, iommu-ranges property, or non-pixel and pixel
> child nodes are documented in Documentation/devicetree/bindings/media/ or
> handled by drivers/media/platform/qcom/iris/, so make dtbs_check fails.
> 

That is the intended layout of the context bank binding (vpu_iommu v7,
1/12). The driver creates a device per subnode (4/12) and skips the IOVA
reservation when the parent has no IOMMU (6/12).

> Because iommus is placed in the unparsed non-pixel and pixel subnodes
> rather than on video-codec@aa00000 itself, platform_dma_configure() does
> not attach the device to apps_smmu_1, causing iris_reserve_iova_region()
> -> dma_iova_try_alloc() in iris_probe() to fail with -ENOMEM if bound.
> In addition, placing dma-ranges = <0x0 0x0 0x0 0xffe00000> on
> video-codec@aa00000 causes of_dma_get_max_cpu_address() in
> dma_limits_init() to cap the system-wide dt_zone_dma_limit to 0xffdfffff
> whenever the node is enabled.
> 

