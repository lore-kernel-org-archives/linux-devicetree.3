Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512539;
	b=eYv5gkfL/i831xHpcpJ7KS2z0a/90EpGvNFyWDr6OAxhcSjb7BaPXJjzqx14uSYevk6s
	 wfxdicEtfE8+DRK+SrGA164XuE9imaRAEF+qKEru152ANvFVAZs5JDm9IKYLoM5qNYWuz
	 9UrMqmu2zl59AShasO2pVhgBjxRFSFlWZaJBSnZRG9fZn30aealvJc4KGVGWzIHMN9Os0
	 Bqzztb1cQk+Cst6KeYPTN8FcZMH4QMCLkXv7xvFQxohFLn7LngzzoNPEA/sLvLzbdT7cb
	 ueel8RbTba7BlUbQIKoYdC8HM57E8SlWFIMXvmYRjESgw+XoA0by2UguyHSdvZAqnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=;
	b=Aixbobn/jgDj/6uo7FPXIqtbBNas+RshS8W5olfaDznHC9J93NITlLPgLvA6HZGUzM5s
	 Q3c1h9DzC+5hi4XIvsI30KvLwBazNLcnYkX7ap5vvadcfamxhuxV62eBlnVMMJhOXGBs3
	 YDv9ZuKLJ6ITtfhq9FzNGzxKPgta7lVhhALqr4moreERjiZN02tW2B0uL+TzG444pFd5a
	 7CESVJE+SZ2BBGQMBIRMZs4OK3ra2T0xdY8U4xAhNrKKJp/6MjzaWDekLEzumluzZ1CQg
	 29gBuR2SCTxOOxpJWSoonfYqdXhMvC4iUU1hENvlAsZIF0SjbdD4mJaQo3i5/V9Klqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iKJQ+Kn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1He8L3q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBDB606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iKJQ+Kn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1He8L3q
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR4lg3290145
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=; b=iKJQ+Kn81smQToF1
	JA9PDfimO+NiwQJFeoVjKYV43BfyoYjPLY5chkkLOKE6K8/YWEdYyrEEYPdgogJ3
	wnk5bK/uKQIt7hbXye5bgnMdWdReLZWUXN2E7ZTEzSJlQ7am9Uk/2b3dWQL7tytk
	Wvjj7Qi1Xap1uVAEgqrhMbc4qOBkH3BCfAn2NbYYbssAkhuOT2ODGFaM6syFyV5M
	QaSIJpdBHsIVtMqHq7FO1h91D1B8YyCm6b170yOl7/ww+4lwrP64E1rAfSjcpX8D
	B5POnhefr0o35X0/GXw+Pe5fv0xbehLhnhHTFOjNutZLZxMK0nQJfMP5XoeA5duk
	iNs5IQ==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yh980-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:02:18 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58039a9c1bcso191421b6e.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512538; x=1798117338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=;
        b=A1He8L3qihxmk7cokrMdcS+C3GtjkrPCwvX1lnV3UuOJTH/frDpSx6fxeUylGPGlnY
         T3YK0itZ6wo/xxeTOCZC4+HJ+YYtCWS63/Yfl/NokBKVuZ4EQmseAxcZFEKWZZ56FRUU
         lV9zKF/uqXE6u2y+/wAoIJt0RgORfEvtwOyAwmePN1YIpFz7ABH06JpJBmpNsTjm5dcD
         G0zUKAr5us9Ok34EJoCESikhW82cn3Wj9RYjjETH6OQUaZZPnCuzSv3uwd1+BQ9i6RPI
         ftReAdVb1CtBgxsx9L0q7XgcnnGGRy9nx5snThktLpLvKoLO87QwsdZd8aH9GBn5DHTH
         aytg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512538; x=1798117338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=;
        b=LdioE+ZBJFztF31DLyrxVD0JCF0CSV/MTFl7kyDGStlBK0RXAefopiC/D57yTeDTrs
         yMuKPGqSFX22JRbBeD2vJFGShu56CrZ2rHt2rHPFxMhltC+TDNR0LFAYahhJKjYe3M7p
         ME3MASRxhHHp17Zdimpojap3NGaKTNAVsiuRPymKBFcvsIR+sie6PIdHGeu3V3RTS+kH
         io8EhS1tPggzrDxkpjLm51ENHJ1KMN4LQREfFTugCbaxdw6w8fbuxnc3nOxqbv+gvvgX
         v+WhALuxy2MfUPBW5jP1X7stbMiPkNTdEoWPKufBfg4hUJjOgeNNqa4J948MooufewUc
         bDbA==
X-Forwarded-Encrypted: i=1; AL+hErGgDdHPTPv1M1GOPA1gzX/XPA923mlwohuvxx5olP/llFLmtt8wTe/zndZZqocW2QbCligwuMfMBCZp@vger.kernel.org
X-Gm-Message-State: AB4q+uGcLlN+4iiSeRi2ExlywAa3SirBMWCovB6g9LMwZPa0FBZCXx0U
	AUSeTI6mwzxr1N6+MJsO3zsmJuqU8L948RCQYIGD3x+NGNepfuKwqFOYiWk30PtCu0GfYBaekK2
	KK27aNOLq3tzjkysRF/ckpSCKWGAJONzuJ3TLiRWMaupuI6LcOU8rk+BQmrO2e6Gl
X-Gm-Gg: AZFdTZcH250gZgFD3HkiAPjnLwG0iAYCRiw2gQiPoK0z3iuPshi/DNDp39OpJ/m7Mu8
	ARNQ7HEXUYa4PYFPMl8VkbSFwUNLyVbYb1CZVZusImHCf4GB3CIkg+d8Zv2e+Ps/58uPEQQ7Gvf
	FHkR2yYFLA/zgvZPOeiySAro6WaKXwUoD4Y04gXXFt6i6SfdA5qYFTH1U7n/DSenWSYXGrmwwbN
	ikEl/L7X0lq0fECYGOH+oTftYwtCp0eAQ+HNWxWvYq2Bu+SfoXxCknoKBzVaIJWrYeJYOQDjGx0
	m779q8vDbbX1fATyAxRItHflb5wjhZByLksRU8sSUk1S54+45VZi/sM14h8qABmuzOimeSosjwp
	VBKvJecsAXTSw8Ts4ItmGwN1+VxqAmdflKG+lmyenE1Vb5YLWtU6K4hnyG+YbuiCHfGwr7sMPuX
	kBMS/+Pg==
X-Received: by 2002:a05:6808:150b:b0:57f:6b3:652f with SMTP id 5614622812f47-5826c45b8b8mr1865285b6e.0.1797512537744;
        Thu, 17 Dec 2026 05:02:17 -0800 (PST)
X-Received: by 2002:a05:6808:150b:b0:57f:6b3:652f with SMTP id 5614622812f47-5826c45b8b8mr1865212b6e.0.1797512537242;
        Thu, 17 Dec 2026 05:02:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm171688966b.63.2026.12.17.05.02.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:02:16 -0800 (PST)
Message-ID: <e7887b91-4fca-487b-9464-44ffdbf60a67@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:02:14 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
To: Troels Vognbjerg <hekatombe@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
 <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23dd5a cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=kI5eiBeCJV7B4U3Z8hoA:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX+3xM4byQjICI
 s20+d6d+EB51euT0uD4Aq8+68+9sod5LxREQgnlEzLs2nhK5Edc7VSXntHsPRGYi6Lrnyt36hU4
 dMyfRYrzpcLvXMYS4/99F584iyGjsrA=
X-Proofpoint-ORIG-GUID: 4aahLITjLMwu96sj-PUsbMhHPP5Wleww
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXxNR9n7dEqhd1
 d0up1o7vv1B7qtLOIWI8FyLW5tBG3qgqmO8M0zGXU1PMASSNUrZtNmNcd3muJoCCZz76WGkY8X/
 zNZx9M9TWcJl7EoyYQAH7vNNrnjmNc5PXyoAlFPVEdc2vAreC7mWp8mE1OhtYZuuDCDhCtcw90H
 WWg3OzigM/wMv8kLc5S6jhDda87KmUvMvHDWJ6BpdWu0HdIZo4vPfocXhFLbTfJPtFFpF+dgh5Y
 99bByqsgg9LMv43TqqdVqkNmBpwTcY+H2sJKzGw5yH6qbifzh4/YH03aluzwMSv2GSK/BY565PC
 ywvN6TrwKRoHIZ7oyiCoWYa4mCaF+ApaWBEhvup4TMizBslg+zIflJFeCQzL4l6O1tehpP5J69+
 6ePuAK2X3dRluDnK1TtonwQVS3+CJqRdnncE3xtOZjj6jh+NcZT3ummjA7AMX5FaiGt3UWW6wIx
 pIKUd8Q6M/Mr0uimUIQ==
X-Proofpoint-GUID: 4aahLITjLMwu96sj-PUsbMhHPP5Wleww
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

On 12/17/26 1:45 PM, Troels Vognbjerg wrote:
> On Tue, Dec 15, 2026 at 23:07:47 -0800, Gopikrishna Garmidi wrote:
>> Glymur has an Embedded USB Debugger connected to the primary high-speed
>> UTMI path, allowing the SoC to be debugged over USB.
>>
>> Add the EUD node with its register regions and PDC interrupt, and
>> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
>> role switch. Keep the node disabled by default, because the driver fails
>> to probe when the usb_0 controller is disabled, as on the QCBs.

[...]

> 
> Have you confirmed it working on either of those platforms?
> 
> I'm asking because I get -EINVAL (-22) when attempting to enable
> EUD on the ASUS Zenbook A16 (UX3607OA, BIOS 312).
> 
> Kernel messages:
> [  898.047207] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> [  898.047234] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> [  898.047376] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> [  898.047384] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> 
> I tested with both a USB-C (A16 side) to USB type A as well as a USB-C to USB-C kabel.

That's expected, you need a debug-enabled device (i.e. either a
prototype or one loaded with a vendor-signed debug policy) to
enable EUD

Konrad
