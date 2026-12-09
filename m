Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779092;
	b=a5TOeX6sYyVNXPuAoSbxHgL3c9wmngYmWfhN32Cc5AL4KDElmA7Q+ss0GK5/ac5zaiWp
	 fY7VTZGraM3vLez6eYxQ+vPpEXUXU/bC2RkJ699FV5geP1oSufZNIL2HJWcu5bLd8n6dl
	 Z6JNxGB45tLsbd6QZ5XMVsVdKvBgBP4P/AUgC6EeQUPzWbloIXPCUgghRPH3TD+dhEa04
	 SnKFYNLUDSBwNmeLnKsdyPGq4sGvuUJQiSoHYwUl9FiYNlPmiMcXaIzhom+IgWvjm+4OQ
	 GbLP44LuFIoA9CzLeyjlCPm8yTqLAJWjmscZSRTV2lECzU7K8FD2cEnF2hfyQZu70Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
	b=mRs2g7AWcMDxGFVJ00BvBUwc8KrHUt4r6dyTvWXRcMhEZ4n/NkwExxl1rbvqHTADFP1N
	 II/iN3QsTyNnFRmodygMAw1velQ5918CfOxo59ZZjrlO8Nk+uLwVZTVajEp4TFd0HTmxa
	 Nmuma5Vg1DaqGAKVsXGOxUVdlIyH9hhPi45KuIIYqA3NV0Q+YHWPkFyfBZidM1Tsjloa6
	 TtvqtQicqXpYdOMHY9Ny6O7z/wS+8hwxqyHHpXypNf6Vlm6ohY1B1hlBr4iBwjDp2Yz9Q
	 dyacYwKdItZUF9wUI319qh/v9TGCJhpkLFFS6LzJjvdoN1fJR9Vcdb181qS+E5A6L0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPqbLK4f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWtR9B4U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E24C606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E24C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPqbLK4f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWtR9B4U
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkbNl3869584
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 01:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=; b=RPqbLK4f+kvj35RG
	1cn+dcO368oD2Szl0bEp36c/vR9R+IPOU5mIncQcmJJYXMpWoPXBtpSa5djPOT80
	ho+X/Qlc2xkTy/zHa0ZoCpyv9nTBeX2MP1mHy6j8sY9Kij+eCOU6w22JGrWTw2Q8
	Hjjp+rEVIsI97pMGKM/9KyyIfSkmwkn09n3bx6Q3ApFpSZoUi0zlekdMWLMIR7yw
	Qje7vDrAcYRRjcvjDz/B00mEzcxGnedn6xLyQbg8DgXizpEpKca8m5gR3A0cf6oN
	zeqXORfX5OVKOmsb//RbZfGBpVS44ehd0wkOPWX2b7a8KI40wH3NbgNsUGAjmCGR
	H/YQtQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh198fe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:18:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e386028a0bso326229b3a.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 17:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796779089; x=1797383889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
        b=WWtR9B4U6e3hblwiwm8aYPGc1S05V3TkVo9QXIN3qdjgERLN5H+8/wtOSuW48/TpRs
         Y/dhgVEVyKn1ZYx7NS4l4yjtQk9H0MqaGY8jXgEeTfrML30p3UnPJk7W8/DoXoKaBeCN
         d5N1VomxRhh5RELC4js4ZPk8ZdbVwxyNCvuQq1vEOaQUbZCk9fuPiwlOx6mqK6fYK6Y7
         WOPrNQngC+7WRm1RsMxt/1acFfgWp+4mSyRXALTw8GK2h/R3t1I0ryaGO62H+YZUsmpN
         icExearU27jTg9g5BrGT1NGMgdZi7dfcFhlqb+BVODcaGZwAa7pOxHlar+d0pSw+D/jX
         yJ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796779089; x=1797383889;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
        b=tCv07vKG1dr90QBInyOjyRNrQK/jeRlXVKG3J7PxAvlcZz4kvV7HPWZYvmj0srwSlm
         SiAHOjKUdoWY04y1ZQzTDZM3mzU51Cvhiwf6fQe2XCS2Psg+WIZXetfnmzfzhbuWSHQw
         v543Se+qOMvBejuBSF5zddyK6vbl9lzDsDt4poGupfBQrIeIPSEeMrv/UK6DeMttEasH
         X33zY+/v2sk0dp6XjxD4ZuXAGUbb68XqSv9zJPwwvPwu6EGHrWf8H5cOjwWPpGu60FK0
         Xk+9ikk0DHiv5lAj/ouCUe/x4qWLsxr6dJuXBSUi63ae17myqByy1IrXLcMujwXCxyqm
         Ih+A==
X-Forwarded-Encrypted: i=1; AL+hErH3MZbiPDtS44+Ej11OEoY2tWmrs3hKTj2D5WcVCDgMAzXnVry+UueWIuQj4ay0XDXUg0xC92j0rYzY@vger.kernel.org
X-Gm-Message-State: APuU4Z+todTiYPiwfKJNe/SjT5tTlv5J7fVMI66rfrPaOqLuhyLXICfi
	lSXUlpGGbmt2wb09Uv8kcrfq9I7PQ7U4PFU0MDKNRuZbMQWDDVTBMYdE5GDusYrh5lP5bx4CiXl
	tu7FzmntXQxeFZ0cyjv49wozi/K0z6VTce37Wqj4peh+b7HofdTUrXMrwRPQ2x/YF
X-Gm-Gg: AZFdTZeZv0ZylyWZAAWPDR+xpMYub6IbBmi1psEAGYyso/JwblAUakynflU4VlXYqIn
	fpS158IzajMO0ca67SdXcmtfxP5mQTTzOQmyYnJLveRipiL2DG4n++CmTkCCKaX/w+k8ZSUrxmK
	8p5jgGKE66ttwNL5wq5miD9rbZkpnawlNoW8rbbJBxwkpG5/ARPM1usssPM4CafIKPsyoj/PbFK
	yHxXxGUPRLMp0z9W+o2DCgUu0vZk4qBGqmXOxO4G5aPgKzcLFnKFkZle3TmwtidIR0DdGQHESgv
	nawxyYXpHdGnXbpcOOwfnXytafLgF12MVfFOFbhttlIKwLcH9sXqKuM0taZdC7I7EkCERUmNZU+
	oeAn45xEfRXKac4FhufCDMkr8MABUQgqSFr4iEctFlRE/1rf5UGJ29ZAO1bWBjtfsC7oG
X-Received: by 2002:a05:6a20:e20f:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-41c5aff6640mr1199302637.32.1796779089391;
        Tue, 08 Dec 2026 17:18:09 -0800 (PST)
X-Received: by 2002:a05:6a20:e20f:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-41c5aff6640mr1199257637.32.1796779088914;
        Tue, 08 Dec 2026 17:18:08 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747456c8sm408696a12.23.2026.12.08.17.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:18:08 -0800 (PST)
Message-ID: <c3c364a3-f527-4862-8e45-7b4cb8876f30@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:18:02 +0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, coresight@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
 <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 97h46o5NdTKCa7TYdXhX2Cout1zcWwkO
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18ac52 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=WNnuawYe37m7yjWuY84A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX4cwUp4ARkKHu
 J6Tj8g/4rc4A6nd1cH0guUbjtHC5lc7FD5Q0Da0fplWsCQGYqKNPtTVNEXN9GSGkjq5VAutZyRc
 lV+iiEcE0wSSrbEz1IJnR6Dgoh++BamBc1PWE2SDUVZrN4uXUZxyBv8x2iwXbETk0OXJIhrQaNh
 vF1GJGR5e3Bmqpgmm1Nwh65KiM2YCZfCMqY1M7XUMHUEeU/VajO1DxYmUzC8lHQBb+BZW1cULmw
 ONm2xnkITMGRszfbx8/8Mq86M3Ne9QXo4d9ifwOxWIXXTw227NQjYVSUQJ3R0LQ/vDlPYfNJgmW
 XPwKhRKBrgmPrI3b2lR+btZmdzher7dlB7cV2LFrWWdpYhC/XinXCy+H3fLYE9Z6gKIwckCHA1n
 DhfrOZ56iNSn3OnyiL3YOwr/Fk5+7wzJJ6Ybl3mYhJ/MEMOoq9nnc0UIhapT83hbojdBEyelGoX
 rK1hPuxHzTnOtSKl2rA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX8hhMYUnfp8ow
 bQ8WDO/4ZnngeOCxU/fvtSQ6jRQX6u3SGUYnk63YTlAblTQmhOMc2nb+qtBHMh34x0uLB3N9HSw
 cIbjPveHXwfXNkSNDfejIRBeVbMiJ54=
X-Proofpoint-GUID: 97h46o5NdTKCa7TYdXhX2Cout1zcWwkO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090004



On 12/8/2026 6:23 PM, Abel Vesa wrote:
> On 26-11-24 18:35:32, Jie Gan wrote:
>> Add DT nodes for the CoreSight debug and trace subsystem on the
>> Qualcomm Eliza SoC.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/eliza.dtsi | 2137 +++++++++++++++++++++++++++++++++++
>>   1 file changed, 2137 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c0..f8774d1e615d 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -33,6 +33,36 @@ / {
>>   	#address-cells = <2>;
>>   	#size-cells = <2>;
>>   
> 
> [...]
> 
>> +
>> +		cti@1098b000 {
>> +			compatible = "arm,coresight-cti", "arm,primecell";
>> +			reg = <0x0 0x1098b000 0x0 0x1000>;
>> +
>> +			clocks = <&aoss_qmp>;
>> +			clock-names = "apb_pclk";
>> +			label = "cti_cdsp_qdsp";
>> +		};
>> +
>> +		tn@109a0000 {
>> +			compatible = "qcom,coresight-tnoc", "arm,primecell";
>> +			reg = <0x0 0x109a0000 0x0 0x3080>;
> 
> I think sm8750 and kaanapali have 0x4200 size here. Is this correct here?

Confirmed with ipcat. 0x3080 is correct.

> 
>> +
>> +			clocks = <&aoss_qmp>;
>> +			clock-names = "apb_pclk";
>> +
>> +			arm,primecell-periphid = <0x000f0c00>;
>> +
> 
> [...]
> 
>> +
>> +	tpdm-modem-rscc {
>> +		compatible = "qcom,coresight-static-tpdm";
>> +		label = "tpdm_modem_rscc";
>> +
>> +		qcom,cmb-element-bits = <32>;
>> +
>> +		out-ports {
>> +			port {
>> +				tpdm_modem_rscc_out: endpoint {
>> +					remote-endpoint = <&tpda_modem_crm_in0>;
>> +				};
>> +			};
>> +		};
>> +	};
>> +
>> +	tpdm-modem-1 {
>> +		compatible = "qcom,coresight-static-tpdm";
>> +		label = "tpdm_modem_1";
>> +
>> +		qcom,cmb-element-bits = <32>;
>> +
>> +		out-ports {
>> +			port {
>> +				tpdm_modem_1_out: endpoint {
>> +					remote-endpoint = <&tpda_modem_in1>;
>> +				};
>> +			};
>> +		};
>> +	};
> 
> Nit: this one goes above tpdm-modem-rscc.

Will send a new version to fix it.

Thanks,
Jie

> 
> The rest looks good, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

