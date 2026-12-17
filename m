Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500263;
	b=vH3324C7jY86yC/9jQXX2noUqKhOhWdzrxNgT3q1MZDeyWoLM2Ej8FmRnjgDEnWwp2XT
	 JiENI5kvLLDp0AKOfnfTlEB7bJvVzltyN0QvhMxFTWkyPKQb6grJga/v7ZnQz35C8BHP3
	 4DMuqWhcdP4tJ5K3zpEuZ+NGESTxu8DF8Jv1Jwj9rn9TUOFSjIkC7z2Ev7spvzGfMkKu3
	 u1wNTxOSjII1GjtZinBVQGuy7vl3Du9+6W8PnMwyZCoQUM2fMZb2uV3FQBDntFO3dh6UP
	 6U80Q6g/MQnP1d4hdFTjfXQIRgy+68MIyR7K9Dr70Scw7fXD7eSlleOtuptXdLw045g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=;
	b=FWxUMJdCy6rZ8923mDe0Y5GJXUJTuq9yJZUb8rQeGcCbCGJHASGb2lsFCDEDL7xEOXh+
	 i9dfaNL99VubQ3J6Wp3sgM10jb9FcRGQe0R44G2EbDcw58zacRB9Pad4BFi6nTCig6JoK
	 X8qu5cZ1FZ4yn8iBveuLVCZ5fGncLT/ddgDFZpN5NQZNmIBU63iKgrDfuvrmUhEeMLytp
	 yB6ed8fG+vaCxwVe0chZ422D3VDkWkfSAPvhD6MfOaB5JKTWJjDjkH9EMMgtsctkQ0kot
	 j8Q01IfVdbPPGEOKpQAViX+EF2FLPj+uEVYlbfaPPu7itOxmn+2cQrmGz8bjXU0UkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRVJn8j2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mxy6TosM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A778B606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A778B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRVJn8j2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mxy6TosM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cV0e3571631
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=; b=iRVJn8j2cqBsfuVd
	+Dz1lvelj1HvJ44QP/rBKp/iLy+/Ga9/9xsaa/XAdlVYdOIr0spgeJElRfrkQRRU
	84bmRKeA1BjKsaD2rhx7l3qjPEnD3ZyD3QbTflqkge4uJ7e/pdwpH/D//GemqL7z
	nDx+8pga9e8dfVZjtGPdMWVpuvBHqWty7gEFJ9lPEpHC4h08ZJIk+Kfkv9LkVjTw
	5VNQ9ISW2JZ7EqVsDyVuAqckMnx8OUAwxCuaaqjGYGPdbgVd/oEz39xMaBOQz3Vv
	1IhUuF5qhFy97OqHibJzf74n1nxGhbfJz38v3AI89LexHtwzZhaS/cWwGVCqW37R
	jmnoXw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb7h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so716951cf.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500261; x=1798105061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=;
        b=Mxy6TosMO45abiUtd4dcRnuR5hU9/UdynvzS+DS0HQYsgpZETYflLsgUrWV1fncrER
         rMr5d0QaBmn7+RsusxDLuqDI2HzK5AOCeetbXfZRg3OY9HiuQEIcjG3R/W1PLzQ1y4G2
         BSEq13fN8Illn/yKWQj/E/sil/7rOz3uTj+Fhl/uJ6KcDW+77R8oQi9BFRU8SIAlFdpa
         JKbNgQS54Q4BMOdpOdsBkvQ7ykag7pD/kg+yrBtFpz1Slu2f32S0ZX2WsGnfvzAF18Lp
         75rn37+GfGSkMslcBWks197CmrGdoQcl6hJMRD+3/atAjpyHuvPdYXwsiWPMxQsiUVYR
         q9iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500261; x=1798105061;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=;
        b=XE9lg/h2MHyk1gFR96JU8XeAtaw4QTXOe4bM9ZJpx3X6ggqMyrLXAr9f5lRpvCS5N0
         vMHkzYrji2se+7yiAq8Wv6wPRdnyNC2/mxVec3flM9EfbyH4RmUbufPFxK0q8cwC05LE
         rybZ37M8UKo2nzWkgzncTifRAOJ/hlR18myJwZtnI3jyhMdIlvRGBLpuZAh1j0tL8Yag
         0HkC2WEvp/y2BO7d84WfOGdAwdzgtv2DaRB2Hr2W8BVNYKvlod0vXS2HxAHu5I4iSb9d
         P/xRu0mDyccmdZysojpegiwHZjSUstejeJSFS4CTfko5xvif1mRdXsUG4xqXcgDO/GzO
         yKsw==
X-Forwarded-Encrypted: i=1; AL+hErEwioswDPOrh1vMyTGOP4QeKsMQzncdA8XHQTSGcjGfTOKV7kyRHAE1w1BaFEJR6PpHxgdGwUGDsvpy@vger.kernel.org
X-Gm-Message-State: AB4q+uGVpzm4Dfbe344RAOfhCx5Bq6j2pZKBi5JSnLEB4Hz4c7UGAdnv
	5Vvs7fQmQ/IZbD/A4mtjdsYQwNJkLp1CS7IrPkLvWV0m9yk1Sp4u6ZgUOxOOo4kwtbznCmr61dN
	ahNyruhbE/uxPF6rKadHzZ+rwCfvBr+rV82yj7l1tA8UgCiPKH22vccUcz6MeQo4A
X-Gm-Gg: AZFdTZcPhJRLrzGOewnf8nFud+4VEmlxIFhoomTQG+tlcjhRPbPKPAERlZDPyIkXy/2
	ToLkhlWluxs5oKuAeUrd5U8N/K0jo3RXv22WY/Y6HM3Vh5xt4NL4xinJSv2OGE2o4rIPMkSETte
	zfEn1AWU/MYtlBPqk0jAephdXMK28nkdsSW+B4vYWntHqEG9mZDaoartp+NinnAqrYAQAs212Hj
	/DkjjX5k16uDHDyNIC+qeFT8S/Tfdw2FjJtyvLUrblKXXCXlqmLvO9wLuRPCj72uF4XmcWcEr9y
	bjwDIrBtmHThR7EHVyqTEKlviMryxNXn0VOuuj2dFzBM1vT8SGjV8B5gP3DIh4kpLF8PFAotiPq
	zs+2Gsr+82eshjnagzuQS5HOhda0j+BHWY0ilbpIE0PmZziw2YOF5HeaaYP/Pr4ztM9hbFyFl/h
	a7uYhUSg==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr19534271cf.2.1797500260618;
        Thu, 17 Dec 2026 01:37:40 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr19533811cf.2.1797500260009;
        Thu, 17 Dec 2026 01:37:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f0030bsm153554466b.82.2026.12.17.01.37.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:37:39 -0800 (PST)
Message-ID: <a1338dbe-aaed-41e4-b45d-2a01eec1fd3b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:37:37 +0100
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
Subject: Re: [PATCH RESEND v3 2/6] arm64: dts: qcom: sm8250-hdk: Add LT9611UXC
 HDMI bridge
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-3-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-3-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: PmjZVqIrUQIz01T9dBbBTc61fFDrCObK
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23ad65 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UqCG9HQmAAAA:8 a=13fkrbWJvj_xoKCIhmAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX62mRgNtS5nn7
 zww0iz8F+UqPGY5CpFH5qnq9m7A+61YuZ592WwAM3zT5j93T8FO6eE+aDmoxEn/UQneKNZeGjvK
 joua9cdZmT4OgKly3kjS4k6S7eZOLtE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX2T7JH2Ddp7DT
 mr0+MK7JYTgBeipQfYa1/bf1Mp1KZ853xlm0AAGcEzPt+gMKHtpepfHq62gqhQVqf7GKCUG5S9e
 fM/Y//Yxl/lSZDYkg/8iudT/XKBaLZphMLBrA2lOevGXIgYLZasPIIztQMRjtSDYBFcXWVKLV0J
 ezd71xYGaOnndYoi6M5r3+CWXdHFYaR5iCXoLkpa+DnYNUl0GD4XRqnco76qmVOGjtQNABmAfwb
 aO0/qLEFRVyI6peficFcrxls2PwR9R0Qa2uTv2yUaxzN7Tl0c+c1nJymrfnhyNwf4MrlffCpGbF
 WjDWWELHwITW/tfNsdie+6F5FthThg3WUm7YSAWZwQAo6lcXDaho6yeF35fcdpLjkVCy8PRNLGQ
 Bx2362DI4sARMIYH2Xr9A1a/6mykOWHXUasG4QTZtv89SNn381aWRvI6kzcS01yXxxMvBm5YyW1
 dBO678pJNyrsMX9g3pg==
X-Proofpoint-ORIG-GUID: PmjZVqIrUQIz01T9dBbBTc61fFDrCObK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has a video bridge chip LT9611UXC
> converting MIPI DSI to HDMI, which hasn't been added
> in the dts, so we have no HDMI signal.
> 
> Add the 1V2 supply node for the chip and the HDMI connector node.
> Enable the i2c port of the chip, the display controller and DSI port.
> Add the pinctrl of LT9611UXC's RST and IRQ pins.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

[...]

> +	lt9611_pins: lt9611-default-state {
> +		irq-pins {
> +			pins = "gpio1";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		rst-pins {
> +			pins = "gpio2";
> +			function = "gpio";

Please add bias/drive-strength to both. If downtream doesn't list
them, please read back the state (/sys/kernel/debug/gpio should be
good)

Konrad
