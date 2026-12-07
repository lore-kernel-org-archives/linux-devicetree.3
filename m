Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645678;
	b=Tow5cEtC8sJ+suc7asVWTTS6J9vE8JZV2uBo32plxUKB5XItLfFwaUCIoOOo9Qu4kcrQ
	 mKdXFA9Lhv2FpSb47a2hlR8wnFyNwOHuUX0ku6ZXv7tW1YUGMubxvJa5IhRZMD1bss5Yq
	 QiHv13BF+yEc36W1DkcqggbBudquP2lyXd1IXwnMbASBHj1P6z3jA1+dtNWSMVKp7KXSz
	 C8BqGmwjEWFvDANAEt43Hn5Tx8XanqZvq3DkJLz+AwcVXyHoiLEktQy3XgaqciMuYVgCp
	 jeaYrCIYp18/RWBdetX3zg/lVfBxnlpbKoeIGViQNGgf/q3ynZzRrq7kkFbGFpDjYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=;
	b=CdyyQH0wAMUMQ79hXX7oIBQodQt15t6QWinNwWCg9TP3D1iT+N/+vEwpxfQV89CMCNXF
	 vtPvObjVOYYjqhJqRkqPWTySXttP2MyqRZim79HdMzBvKnZx5ZZ935lHo6zPWDmccN/no
	 QIEns7yVbZEIXOMFFMKeh0QVNl0FYQVJZcEDvDbJ9NplmrCFZj76KCXN+6UFPMR6YmbrO
	 WcjXf/ng+OQTmBByKLSMNzinVbalgfF36zANLcbjELnM6sz8NsQ8AcNL8HexIuThnlLoN
	 rcVr8Sg4Bg8rasmkj4MxmBB+TP5fQdv3uB4sQTw4Nz7OZ9aGVqhV35KFFsOwyhG95eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JHU6S/74";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve6B3iKg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E77606A334
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E77606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHU6S/74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve6B3iKg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7W5840467
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=; b=JHU6S/74eIrIdcVQ
	Xpte68VwMN6T0ld5lvAhZs5Jy2WuaAyryuWorL+hO/b2RNf3IvFd9vdT4AHYoglG
	5rLFxAOWzMs6M+FHLa2iCu22XDaW83yr0mR9rJpkwWXRfB9YQfRVtNLpXEbWGYp0
	seIxAaJJOhn48eztJjJHCDIlahWBn9bLvbXiFnXcsJ8ax0lxEWFQLY6Ji+SRglZ4
	uuuRn8Os1OWQEjPEI6LMuPCN6912NfZ1rBKq+d0HVQ3RAzSQpyfGR2WYR1aglrOU
	DzKFhPunkcJcQs/AbkPsP5E5seb4UvzoLlfP6QThla3Yp0U9G8YwPKms0xuWAQJc
	16aQeQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9he3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:14:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso7259961cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645675; x=1797250475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=;
        b=Ve6B3iKg/dPOpD3EuKKDm8rZvSHgsUm8OtNL9OsHPp9eOICc+1HtVM2pyYlmMTEGwT
         OraoEBtp4m0z1d2zqUSL6tOPOlWSOARKKu1/SGUAkAnDCB81n+EKph5gWwPLjPZhknEB
         Zbn4PP58qQSWyRlYD7tFcOzk2IA6x9uXUAihXHKWVLcm6X3yA7Z+nec2RqsSvuh12x2x
         HNkIgQQQRmat0MTpSNNlFNFwX3+cJShSPM7EBufxyzVhvgslOft2weseUj153zSSJuiq
         3G3WK0sk55ofPGR4yniBYBRB+QSFkqLa3QqDMbBU7qjWblWebmWJwvvJ+k5mMlmp9+rD
         m4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645675; x=1797250475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=;
        b=JmL8hWQJwU97mWThskfAMtFhGlEDaOuSbtbAplwX6q4i++VAYTU1w+WscNfhk5F9bW
         Nt+GV+9C1SBnasfv8ga4cPTXnk/gxaHD7V+W9/E8/oWg+491q+qcQeqe9oMjkT7QUQi/
         QWiLZF5Sulrq8kJ7FQsDwFmXZvA/JjSUDv8MVvdiBc+zYkMfIoOnv2AlzQurEzlRAkB3
         ydQhSgW4rRb66NPHwDNDorQV8tqhqHGGrgqG4+TCbH69nk2dfU4ZIolko0Oirh0wtscc
         rIoX4jO/+u7a59pcX2LNPQz31G1X7E3dnWlHJhU/TRpl7za6eE5yMnKpJskuLbgsz5zt
         d3DQ==
X-Forwarded-Encrypted: i=1; AL+hErEB41le8w71uEKrDdNQc/q0mTjUJW0LTeru1Z1RVMeHBXU7522p5NmIBh9OsAIE1JscibV97y8IHGMP@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lfjf0rn2HA1Awzmav4NqF38WekIVPCMEzcc7Ryr9bM1ObF4UE
	8NsIqWLAxXGAPi2lpLgRFmdsmS9J43DFm4mKaNBfFFA3Bdrfup2+vkBWCyW/TPNezEbtt2i8YxO
	xTYqAkoZPSX7sunK8OmFMH9+NYE4qf2ZZJBQpVU1t+CiAeJgAexRXktvhAv1vSj0r
X-Gm-Gg: AZFdTZfTF5Ku3QeialMWLukhvo+9nqGysSq53iRrMMTwqkW45yFOjntdGgfF6CJH3Ii
	CGGyv83SBYAKsFsfkuJ+Wa+5ZhJK246oAinFrtgcWw0baG6T6+0hE9Rex8l+nAAEhdy2jH80PeZ
	UE8EmEfG5Ou2qQtky8cfn4+EHSAGJ0g+TokaMedH9iIM2vM+T0wqiTm18FqNjPo00PwXbI9ZoEd
	x16QhxsFUy4DsMqMa15R8qX2jpQ1xjVb2+T/loXhvf5uJhQ15FcYwSUNsGhzf7Gvz0QKdeqSLYX
	FQrNxpXbnnNBREyyYAtxIg6e6eCnKpCZucKvYI4tjEG5wwzwaooTQaBLrHkHClKeKpeiC+2wf8h
	p2YxNyiWcD+ZGgNLaLp0vscjk3UNWwOEbxSVziHhwVrbV9jm2Q+2S13krnBlR3QW7sk/4Vw==
X-Received: by 2002:a05:622a:e404:10b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e464cd34cmr101461211cf.4.1796645675103;
        Mon, 07 Dec 2026 04:14:35 -0800 (PST)
X-Received: by 2002:a05:622a:e404:10b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e464cd34cmr101460761cf.4.1796645674481;
        Mon, 07 Dec 2026 04:14:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c52646b37bcsm380656566b.85.2026.12.07.04.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:14:33 -0800 (PST)
Message-ID: <6da2fa7e-0952-4908-8445-33e0b6720417@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:14:31 +0100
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
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe
 camera PMIC inputs
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, abelvesa@kernel.org
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX9NAR+padjfpP
 SBVVlI2S7qGlRXKZ7laV3+5NkbpgnmLtXFd2LXy+ig6yJq5Wmc36SrPAR+oNnAMfcbcCeMmzu54
 aF9MVb8hbF0UnlmS+imL7TgXPbVnYNOZb9Ip2WL70lEoCUyNUugkzzr+6HIUQfpPgYDzquNrXoE
 EVvV+x+XFX1sNtuGa/f5HUrrPVtZOwhwIBgY06f/ZBawsGr0ovoAaNet+U69sfz+cwg2mnlPquI
 9Ih+FvXG+xpLN4WrBp6rRR1iXtj39igiw+C66ZyeA8CRks0ZW+mwmPLhN/nIKLfz9oG/QRKvSyo
 dqNGcvVDr5XkRakjPTMoy/m4XF/OLQ0uQQe2ppf/p5uR9N23gzlWtct3OUfJNYax0ScEGZGqVge
 bDYCBD6XuIVKCf8CEyq5HgkzL936AnpEhZxvszbr9HZlnlqSIlyV0K2ds1B/5j8EWl4xoBQvhhG
 1GGs7+W2kkFYbk+uI5g==
X-Proofpoint-ORIG-GUID: oWJ5WTcrnTcbVYxrnDntZT3b5lkPOuit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX1qJse6su2JY6
 Y/IizmLD6HDtlnDu1t+1v3OtjExQEwEvQTODNmHBWisFqqyKMTx7tU0c84MQy8/Nf+9BKWV3Z/j
 dOH6zrov1yYJnfgwsTUegfsaHwkhLsE=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16a32c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=MCt5JSOtfpyEulQ8ezUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: oWJ5WTcrnTcbVYxrnDntZT3b5lkPOuit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/6/26 3:04 PM, Qianhui Xu wrote:
> Commit ca0eb21c2777 ("arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
> Legion Y700 Gen4") added the WL2868C camera PMIC with only its VSYS input
> described.  The binding keeps vin12/vin34/vin5/vin7-supply optional, but
> only because a board need not describe an input whose outputs it does not
> use; this board uses LDO1, LDO2, LDO3, LDO4, LDO5 and LDO7, so VIN12,
> VIN34, VIN5 and VIN7 are now declared.  They all point at the always-on
> system rail that vsys-supply already used, since the SPMI PMICs that
> generate it are not described yet.  The comment on that regulator now says
> which pins it feeds.  VIN6 is left out together with LDO6, which is not
> wired out on this board.
> 
> Reported against v9 2/2: "missing vin*-supply properties on pmic@2f for
> active LDOs".
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> index 73f4452..5fb094d 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> @@ -46,9 +46,12 @@
>  	};
>  
>  	/*
> -	 * VSYS of the camera PMIC is the always-on system rail of the tablet.
> -	 * The SPMI PMICs that generate it are not described yet, so it is
> -	 * modelled as a fixed regulator without a voltage constraint.
> +	 * Always-on input rail of the camera PMIC: VSYS (control logic and
> +	 * I2C) and the four LDO inputs.  The SPMI PMICs that generate it are
> +	 * not described yet, so it is modelled as one fixed regulator without
> +	 * a voltage constraint, standing in for those rails; the board's
> +	 * actual input wiring is not documented in the sources this file
> +	 * derives from.
>  	 */

Your LLM keeps generating overly chatty comments again and again.
Please tune it. I don't know, grab last 10_000 messages from LKML
and ask it to follow the style and keep that as a skill/memory.

Konrad
