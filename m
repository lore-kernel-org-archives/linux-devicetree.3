Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205670;
	b=IxBqYCKGDcl2gTjcK0lkeBt/zaq4Ym8/eYaP8LpCRG7GEbsUBVtSfrnA8Svx7/FRjfRA
	 kapwPLBh7bTueiCjnT+1mDlrWK6gYDznrhhdnehGT/V8mxrfl+Elcqzq0qqN0+3N+64uB
	 o09n3uJqCrNMPzvaaY4lo5WshPUPlADO8drJU2SdK27k1QYN+Sphnh0heJNotjIR3J3+s
	 704Yb6bwR6p7rhM+G2v2YNf862i+rePRK7Fw6mC+g9RysIluAH8GAPD3wbWnxHcdbYkL+
	 e3eY1kQKYy1V9SHJu7YNqCNqxzurH/E2z74aru5HcHL0WXVaVy+78z/2YVlCEkdludA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
	b=vC+jrNzoKr/m0nSNeWOQNi0R7ttT/PpF0myBo3W7qlWs5PfDdlPFE4F66J/hZyb8wsPT
	 vS4nCnQgYSem1TPlCj4GYC6y2lE1TEPqH1ZJE1O6Xht+eVcaaPf7MsHRu1YXH71dngEjG
	 QdQoiQNDIogqRTCzbTHJNixAfC06ow4fQNrigRrJ+DJdT1Yo2vTjfyjw+BYKmZ0rXGynr
	 kCqNWz1Ravl4AXv2QwWXXSH8s/SMQH8RN+GqYpOnOo5YkmfmI+rVaxCUd2nMjbh2nlZRN
	 CAMbc9n2b+YlPWj5hp/kwtQqOq0Sq68yE/CxzaCahmffVcnwktSL6XNaMxXmxgYDbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrSKayJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibHFJwE5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F3A606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrSKayJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibHFJwE5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5xf2201533
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=; b=FrSKayJUZDp3dPlU
	Z0YYekx8LxewOJfzRLWxyMHt6wwxbd4HqgFj2BhCo5MvLpjNV9OoQ7M8+251HX5H
	rZ1wvKJTw82fiE89c0allZrJLsRvlm+ngCqyZ8cMw9KZKD9c9Reh0TRrXF+45siR
	RSNyajtnNHD4FrJjq6hadMGNXsiXycmFetkWsBaA6oBFqK6CAzS76ZeMBlLN4p7G
	Zdk3zzM8WrmbHVvI5a2gWjBjrW1iPD+ZkxEGS0tiOxrCX0+6qhBVkKgwjLsMiZhX
	TU0iTqEN1SUpbc3b8p5m/2BgnttfWhGE8h3vgEnj5b/XCREqMQaeciVs1AcCTpkM
	fZSIOQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j7sk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:01:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so26954441cf.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205668; x=1796810468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
        b=ibHFJwE5f4w4mlMfkB97yfPaRJ7+yAP4pwttokOIUS3OIlmu0bf1HvXvRsxdc6vJq9
         0UdzJlBRlerv+0j55ExrxbTiwSFgGsJa+BY8U5sdBDDL6leecSeBJkmYcAmt90njCR9Z
         PVTdVsj2mK4oRL+hc9s9YbnlL6MRmhJaIObzi5sHXAA+b4u8DJrom8C3N4T0zcFMxzf+
         arbxhssrSpaSfw+GZvLZc18AlhUQe0EKUvvT+qGbmwWSQPIJ6MqiuUIiHymZ/VD1UxsO
         rdhquLx4ZpIXT54DRFQ1njd/5PK8UnffutMZHA/nVMxg/ylzRMfsfa8bIX2MnV7/s2IR
         Ze/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205668; x=1796810468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
        b=rOng+Xq8/FvACXO3ndC+2/tExezqVas3Y2l81B7CYzt4T02bCa8pOBQHS2za938VgE
         xVCdSZZMmMeUe3sf/TnSLLMt/ve2FInOh2tDNAEIPtUL6d749DWxRL92QXdCnJaekNQB
         G0Zg2XBuaGxcUUZ53FTqMptWMjwi15VtjN74EUWmguWrAi3jty0HgXJzcXOhUB/+nco7
         qnO3qTDv8yUwF8c48cUmH/qZWtlEAPgqJsSgivzJD58KKxQVItMZ+jrx0J4cN3pKTmsY
         GKDUpegjFDf+EXqq7wEvN2wuH+k3q3myHySEa6Z9dI73/r6Kx3Mfsj5iv0WqATWCqFH7
         4PHA==
X-Forwarded-Encrypted: i=1; AL+hErHme1ogRQbZ8zFeN5zvOQjXN/phoOzOj7riEz/GTn6lv0WQ3sduyNxt4khK6uAONYT9rnoQaZf3U3BQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9lTK5rEpbvZr7oWLSQfyOX0Di+D78QVXFDQjLotUXuedoVg8Y5
	4FVTpNdoQi6mX8nEQi08bG5+SczaYKYFN2DjazhloNRfIjaZSph1szYUxF0w1QUq6tgGBRFljDJ
	G7S0mlCaw8bhcegdD8l6KvHdO79HF3SkcZd/htWqMNlbLQT3zvmXPzM1ImIauLllW
X-Gm-Gg: AZFdTZedAPeYFSA8fI1Rzimfp6dfr8EA/Q1ln6c1bBFpyiK+FMpjXgHsmhSnhlZq2uq
	MYpVOKfBE0i8cdK399xQ7Wi/Qc/MMEkOlaFgb/F+fqYniaINj1vdoBhltlBEBjDmEqCoswCSEb0
	E2vnQeC1Tg52+lKzKkOQsAYSUNnesWldCBib/E4h/cFbYbJkmqA2eBac+ZkDfPkHS4FINIoPtKb
	W46L+vOQOvRJuB3SOJ+9WMVjukemQdZ83NbzjT2KmtZOjht7Tn6UjsvNjYP8F8crA9IIGpk85Y7
	6cQCfSqorZnU67MdxZEssvqx8PZ6heR10joVo9TmMjRFelb58oSYjDo0PTi0tS3gglKwaJp3nKA
	THthfKYZQUeD2gBhP6PZjH7aTn2k4LBnykzDihh3iyuPyKJiwekepzqX+JNMpHmzYkSmvHQ==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr853738685a.0.1796205667960;
        Wed, 02 Dec 2026 02:01:07 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr853734085a.0.1796205667481;
        Wed, 02 Dec 2026 02:01:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm15613532a12.3.2026.12.02.02.01.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:01:06 -0800 (PST)
Message-ID: <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:01:03 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fec64 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=LXIqEMSSS5GdpMzRHhgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: Y3r5yhuOopekNha6eWoDpJYBZflyAx88
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1FniBAc30Ccc
 muhdtzrE0cZaokeWGljgccLDvvsLHuepXJ5W09s3iT7o3xSLwAVaXfx5Z4eWnm/ViP8zNXzlTrR
 R4buSN7SNCMbM92MAh7TAng1Rb/ACaE=
X-Proofpoint-ORIG-GUID: Y3r5yhuOopekNha6eWoDpJYBZflyAx88
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzcrOReH/NjdA
 N9o8ESLtUNZzIwGsR2iq1MKxs37KWlx48ezLjt1tz0Qalz5Wu50WQo4ApVRhoLHezP79LNsZxWk
 UPkfeneHm26EZy2MQhodi9P+8TsAX5oQPT+YktkcL1YvDw3an6ZdOaG0MiQ53Gxt51Ye5YjbVT+
 aFpKyNpZqS0AJ30sKEGT6CkSGTaILsW704WZWu/D5GsjMpb1F7zebGSkeEm8AX0AL8D7FmCdIlP
 O6KyHVAYQKAk7IbrhTR75xES5ySg51bjLPOHxqZ2iu3Rug+O3mE/jbbY7gO+jY328Lje2RjGXMm
 zdk/JyZ5J9l4829znCN1NURXeSyraolPKk7zdKx9rxnxwFg6XTGpwx1Ldh0ah3OdnEtTOIyGA77
 mAosRuINAJhtSfa/2NapSWw/TSkDr0fyV+EbQuC6gD1hJ/cqceawI/RNJips1k8hWQYg05hKJnn
 oxZfq4Btk44/rry13kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On 12/1/26 4:26 AM, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 MCLK and reset pin states, so that camera
> module overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]

> @@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	cam1_default: cam1-default-state {
> +		mclk-pins {
> +			pins = "gpio97";
> +			function = "cam_mclk";
> +			drive-strength = <16>;
> +			bias-disable;
> +		};

This definition belongs in the SoC DTSI, vide 

fd3850cde71f ("arm64: dts: qcom: talos: Add camera MCLK pinctrl")

And please keep the entries sorted by the pin idx

Konrad
