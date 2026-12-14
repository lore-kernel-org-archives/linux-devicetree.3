Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253904;
	b=dAPiURhV0q7UKQn7Iw8jnaedh4mvUTrbVqY8ylJz604Xax04y7bknnkclCuhcvcr6IGu
	 JvkNAK+QHnI85qh7L3RdyZ+ASI2e0SLUevWTuQmhQWpnD6qwjDmWtb+uNOMwPZsF/2Z0O
	 NClsPUPAb5tUmfsxWGCMgKkN/p+mOYA/T/ZQnUnGiEhVKiO4m7ehTxbB7fk3DiQHnjpql
	 KlhpJ9DOz6QnmbLle/CnUHBa3FGowvCkL1kdHQRvlvNvZVmt6cbnKvX+ncn1s0mauQda9
	 2MEski/GbarwTVlF9wsUllS0KTbQC7kGiJ7jz5LrLDSXdPX/mDUsh4Iw84G/CxlMd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=;
	b=aZqGqbmmIak/7xfvhn4gT6SV7ncGzCbCufWtQnwIn7izRMwpeLHCRvb4dsmhkBiBnrQJ
	 UmTojEFPtoPKZ5774w+KVhwrtNIPQ9b09OEJ1q6Pbr8M7MMcmBrpniMmCpsA+eo0tmz7q
	 MiLyvtYb7rXcT4WvGQtva77cr88kZoHEkV4KmskObfUxyheJbQLFMKDX+wgnvAeKFWA2X
	 461LDf6d7R6RbQyCwPirNWqWjnmG54nVw98XZSc8EkKWCZjhj7XW9QNdzE0CqCyY9w/WF
	 Cnsr2fQx+iL3i8ki/2pSoW3FbSAYbe5G80i38yR8/3akDrl+FrRlDxnfm6d/N1SIQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRVNc9v6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwxJwgTI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6C6606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRVNc9v6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwxJwgTI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXHq802844
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=; b=pRVNc9v6UuiErOuo
	ufC/8t6ceikzz+gMxPhDbDRpFYcdGgAAhCY77jJ774z7s60LHWwW5z29MgvZSvk8
	PRct/BTPTm6i1KkurMw6O/lTuhnPmoaMPdy9ETRde63xZsZuqkvA+M63b66Qvri7
	UCIHbvirdXtF8RWsSI7jhSgTVlLPjx8hYaa11phZG/bIePNdVgmQ139wWiPTTXVh
	Jcuz7eDekn+OhksXhZo+UolULesbLx7Pw/WQuRTnpujTF4YIgVjJ+Gz0gDzsPl/5
	PZ2OTaD5D57dEOX+pH6bsO1lA+tiZDzkXn3g/DxF5foLbKTSb9KUAFD1CRFsxL0b
	AVMnng==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxph035-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:42 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0636d859so121028137.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253902; x=1797858702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=;
        b=LwxJwgTIQSS6ddv84Zq5tAtg9125kJhtFOKh0Gsc5QKWqTz2o4iPbdeBKKTfKwJ0n5
         nsgITN0RTgOkDmgOJqNKtBAp7eGv3lR2057YXXM4waYQNORfyqRK3qISTDKYicJ3XBer
         If7P81GTg00+Lz6nLjE7+3ixScwPoI6FidEZk0LsVI/Zs1LMD4IJxElQGeFVQsGw4MeB
         Nz6rmWmd86DB63tfFRAdZIlpuTfCvRkC+8XFMOJ5Rc0jXsSF/l6mRprJc4kTix3PtXu1
         LS6/luJjmIbGVfaRMQ/7PDeAGInc+0Q2oKGVckmBd2zi3R9D78GXJUH+nx/KI7pX0Juy
         AxGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253902; x=1797858702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=;
        b=il7x9NgFlxQlACtRZAkOM2C/wk845XpFQ3T8rsfq1oFf56yEwj8tsuPA+sIvZDBpbr
         FjDLBsJ2dRlR+WZV8XTcY8seRPbX5TWL1Rb7uMBEFinSWDM1tMHHllsVTTIoPiQnRBoX
         VyrHqHeXrjTTQqTUZwp7wVvnbUsqHlLdOzyi43F4HJX7kSpDq03mcDhyssiP0z1zSeUu
         G7TlQC1QvjgUBM2gx28/9KwJ8mYLQIrzSttB779pePmMCwloEgI5g1thLqICPPZuYEAJ
         CUhBPRogbUdFVFiXnfq951xAjM7W92nUWGqXlIUg9nOUk4uwKGEStmZkKcv9b5tDKYnH
         uf8Q==
X-Forwarded-Encrypted: i=1; AL+hErHg103PnW+WAthRerRR+QNXxJV4EqZFPx0LNlXV91Gg628KB4+7JF4888q2VlPTbTszlkSLKUv1XUWV@vger.kernel.org
X-Gm-Message-State: AB4q+uEbdgtgx5w+yF9TFLbg0wVf6SxeXnBh04GW+qNzkfxCWPP2jZSe
	fnTPpv2QJKaGIn8IKTZzXPDgNjDyJMQ/vorCk2q7+Ng6qgBxR0backsXAVxZimlqAVqvaGeRNth
	wfBsT8a/9WLUTjdbZ3XYmxnqVtOf8mgdOX+OBnLXDj+DvOXRmK3vc/FutAUnfB6hA
X-Gm-Gg: AZFdTZfX7Wzxm8OzDo8oUr/T8pggDqRDeJUezQYLWbiCka9UokPBS6LJFXTojKLNT6o
	A8QtMU39yoaYQoHsQAB6L0CG918yssTakmfbE6KpSjcH6JhDlo9k+q3xU9qzhWTI1gwCfgXoOFj
	rc+oPfh2uvaF8WqVm4vZ7yZI5N+AG/C7KQB+srWjiWXhzOgNQE53Uc9YacCxgZu8G3g7Fp7MdWE
	I/ICEH9rGtaOtVSQnUwpgDDHbfN52lSxlfUUnqkGnIoEoYvPlUCPchR05u6h+O8/RfBgQORW90s
	np90F/BTXa4AGkSyjQttWT2gBXYG6mB2NPaTbLDcdGMYQllwwSxiYkEVgRSVTIfVM8kfqIsDa9u
	vdVpJ+GnoueHEx2eDexJbwwLX8ZpyraS4ygbdKRNRt6x+duxTFMrtFewAK1QnmigIm7Yj/58=
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2606633137.3.1797253901976;
        Mon, 14 Dec 2026 05:11:41 -0800 (PST)
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2606611137.3.1797253901465;
        Mon, 14 Dec 2026 05:11:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cc8sm1359646e87.2.2026.12.14.05.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:11:40 -0800 (PST)
Message-ID: <c7803d94-160e-407b-971c-96905b947c06@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:11:38 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Enable GT911 touch on CQS and
 CQM EVKs
To: Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261214-touch-changes-v1-1-40b5d24c88bd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-touch-changes-v1-1-40b5d24c88bd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX8fz6RZ7UWm6n
 aKXoKYdf0GFNp0B8gGeks+tlr5rzb3A3EyheC4hxjxxbjiw/3zuJgS5i7Kss5Qy/STy5OPNDL4P
 P2jxhrA++FsnX/VsV4a+6M1SmvkmOheclfA81xpBSZ6GYgyKHgI8X+2ov5NsPMotG0nerT6AUFI
 Hidc5ov2ecJMZ7sAIx5xKsNzxA/Kd97gaAZFkDLj5P6nLr8/RZIgNxbWqzy4/6SuNMoWmd8CRhd
 2hU8uoIlcIgBAZkA1LckugRIEjAREAzNPHlyx4KQRt7f8Mk5i0T54lbcZJ6qf06Nd6KTGCReRDd
 0n5q60YPLpUb6J4iFum+LZZjUPfqqprIqXZmf/br5oxgEKj9VOKAf+9Zhjw4WXHldeQTHkblnpW
 LEEFgweP7G/J63Yfm54BX4wV2eolZTP4TG6snCG7tnsUyXy94LBo0b25l/Fjua/CHCNLoDRg4Xo
 pg+NtryOTEMjUEd3Jpw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1feb0e cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4OUzVJ-O0p_Yip579O8A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: vkRszCKUoiK_H4sizKpHLXueE-6dCIz3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX8HFtCFayHlHI
 jeJ0UjK8D1EIIEbNCo6szy70gq9JRkZP4mAxqfq6YMQGDUUECylLRiIr0Axubrad8I6PLCCNqXB
 qrxjI6CjUcPihF/clX63hx3v05OEHrY=
X-Proofpoint-GUID: vkRszCKUoiK_H4sizKpHLXueE-6dCIz3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On 12/14/26 1:57 PM, Nabige Aala wrote:
> The Qualcomm Shikra CQS and CQM EVKs boards use a Goodix GT911
> touchscreen controller on I2C4 with the DLC0697 DSI panel.
> 
> Describe the touchscreen interrupt, reset GPIOs and 3.3V supply, then
> enable the touchscreen on both boards. Link the touchscreen to the DSI
> panel and set the 1080x1920 touch resolution.
> 
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
> This patch deps on the following patches that are under review:
> https://lore.kernel.org/all/20260930-shikra-dt-changes-v5-0-8eaf658a0e38@oss.qualcomm.com/
> https://lore.kernel.org/all/20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com/

This means "we can't do anything with this patch"

> ---
>  arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  |  9 ++++-
>  arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi | 50 ++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  |  9 ++++-
>  3 files changed, 66 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> index a39da32d0b63..f3a6ab452f2e 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> @@ -61,12 +61,19 @@ &mdss {
>  	status = "okay";
>  };
>  
> +&touchscreen {
> +	status = "okay";
> +	panel = <&panel>;
> +	touchscreen-size-x = <1080>;
> +	touchscreen-size-y = <1920>;
> +};

Please follow the existing style - status is the last property,
preceded by a single \n. Label references are sorted in their
scope.

Konrad
