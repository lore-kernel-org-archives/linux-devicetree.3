Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414527;
	b=GuLxu9bVaybKZ5pkROAeBtQvvk6ZJfBexA5tAN7Mbk8arH806lbRjvdfNkhDEaZVh80X
	 qTZspIwGQfirlpNAnEEuLT1hUhZVN7mmxVvjITuBYEX9c9Fh/RnVV2KZOC/jxZpnz7Tj2
	 qQ8nRLdGPGxw+cGc6x1SzpuYKDXnCBVI8ggThSROXaYpRVBJq1DiPEqfW8B0Y+wjNyFbf
	 h9fgPn9naKcLjBODDYn+++AXuRoT5qhaZZ2LBWlGjt46xCzl9TLOHw77zoJRrVABRj7SV
	 Tyd5epFCSArRNaE5+o0UMYv3GZj77hutjJ/7oe+ou9nLYPWV0c+iX4Lhj7lPGXdtjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
	b=lwuM3Vf6oiOUmJCY7oEEHXVsTV69F+7C+1DtIQwcCuf9EAUY4yLAY3teAvMEWaRopSKJ
	 CQfCOUxXTgRrSf7VdjSFYzDfRInphHFM8VVnn1YrurxvkKz/j+VFJFcJc248kRLyQZtFF
	 cggny8+PiHU3u5I0NeQdt3BsA8uHSVABVZ6flt76AnLoUdY2Sx83ghMcshIZr7g4Wvcuj
	 Z3ln83vHxwPmfm6oW1nFTRbOj1W6EJmnlWhSCSJNO3o2Rt7SCocSsgRcl1oZb3C0F3T2N
	 XZHh1X6akrrQwtdScKXBT3rxGJQXA0Hlk2VhoDnksFdegnklfj08XospFV9Eoh27blQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fGLG0N/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy8q4Cqv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39147606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fGLG0N/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy8q4Cqv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7s01859978
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=; b=fGLG0N/71hA+zVcH
	I8mzo0T0DAiOV6LFLE0Q64LDlH/wuBeqgYxBu5LPtXkbD2BtDdh7j0EYQFb5Z2Yq
	ywCeP1vRa/GcsGgrYgmCvOq2pzNzvHxUDHDLb/RWd/ra7Oin3vO6k8UNuDpOjaL/
	plBFjR1tUu1gxAWXQSTkr4PX92QsZJ3c42k4/FsngnaU6YZRMjW6x3tn4PbIugcT
	wv20EBEFKbJ0oSSNX7yDidoKAQmsKk74fWbD7s3R8z+C/5gQ1+G/syXTwvQno/3k
	QXQsgVvfeVukIOYzsicSTJ2jlnTroFRlaEwIM5BgljmhRsypgm40x6DsrKu2Q0tT
	ePNMQg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53117-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:48:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cb06009daso30141485a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414525; x=1798019325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
        b=jy8q4CqvEkclRQpslOfvhQ8tG8/xZwtbsWczQGCXaCSSbY1MlAaf4q4W/bdMxwJFAg
         TO4f6Hd+rkF7ph7zpGV6HSAAzjxkJhGDBuhcOWQ32dMd6E1EegLun4LeiFDQ7PmkXkJg
         zKUhU3UaVKiEiuVM/rlwH0VCHmTF+jBW1ixC8VROmw2lnDdsU0wOgYfAMmbM26pGrLGB
         /+/9jt5HGiQ4U2war+aJglYli2uelDldAbnMYxPnHJN+HrmMoW1eio0nm5Ja2zIoYu9O
         iGn+ZtYfgAqHMtvrlPCuLtXMKIhuSKWQUXfEdsZmz/pCROc0qgx7TzxoWZeSK714UK+J
         8Nng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414525; x=1798019325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
        b=icNkTB2sq2P0SOwAeunbR7JJH+AQfKS6L/r/aJ+N8QRilD4e0Lsd+thzNy4l9cRjbX
         Z9Vbk+S4JvJkVPk2rhFERjTo8p3fAAeFUuAMeXSYfRMkhuM39DGo+YQh5Hk81/Ci7b/S
         ksJdiGj/yzJF14OTzY17DJYNSxCn+s2Ir8ql5fZPT6Jj0uTRoMVLdXIJrf/MVnRTQHCl
         SdbyZ2bL+J0rQMfB7ndVVT3YQkYuVkGLiwBLzofY0otBdNjf7lN6ou2Tve3KsJ7IVMk3
         vU2HzrhiOi7R0gV8RBFAE1LC7t3qF+pibq+i/W7XXUDXW6oEiAgbSQ6752IfWAn661vh
         b2Nw==
X-Forwarded-Encrypted: i=1; AL+hErG1VFULO/YPUJzlkdf8LO1Oq8nTE7o1j6mF42lizGDz5gsYO0uzCyoKxq6ZkwQYkKYynUcil2jphc3N@vger.kernel.org
X-Gm-Message-State: AB4q+uG+2wHHyaqWF513OdbywVVEjSWfKdKODvdvQHIDH41EMnTMhQUN
	fV5kooGQn8Mbve9fW6SVuXapO4tpCu+gyaQqqbaWSYmn+mTX21jp1lrnDH64blwNPRvmRnXfwLN
	uxRXDAs1zITl0RhMwpZvdJIvf0gt656ETXC3pcgdN8lEi74/2Q1ZpiJbpKaLTMmKB
X-Gm-Gg: AZFdTZc1icIsddnBMeZTkhhEG0RwD42ZbrMV9PC4jWQxcpevDMUv21OW34WHy2EA1fn
	Nfj8077YDyEgJT76RA5kEO3KK36JysvsaxMU5tKGK79eUedOTtx5WGZW/lMh54MbCm08kZfxWRO
	VZTnW/+fXLx+uQEfeLEcmHKyJC/TsNCrMaJjH+5vNkokqkSFy+fLfoipYeERpk0wkpmBGNt+ls0
	lAAJpnsZ3/iBf87zoVsnx1SUuBDh3sT9s2p5M7B/9V6z/Kfl7mzUv4rc6oef9rxSkB5iaFKzOfn
	nBlV0SWqzvZnaE/Znh7lk/Awxv6TsgNCMT7pKwcJTYVE78wZjXIgJzzsPMjvPRxKDGqxHikOuYv
	JQaW7HDlTUgSgU8A3EEF5ENjLX5ZHJadcIMH656pZkVp75l5HChy62K9WTOIO6oZOhLN56Cxqk+
	GhbKR6yA==
X-Received: by 2002:a05:620a:a913:b0:94b:65:7b8 with SMTP id af79cd13be357-94d461e3db1mr348974385a.3.1797414525366;
        Wed, 16 Dec 2026 01:48:45 -0800 (PST)
X-Received: by 2002:a05:620a:a913:b0:94b:65:7b8 with SMTP id af79cd13be357-94d461e3db1mr348971985a.3.1797414524882;
        Wed, 16 Dec 2026 01:48:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064da863sm1561331a12.35.2026.12.16.01.48.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:48:43 -0800 (PST)
Message-ID: <fe9d8726-d971-4992-a898-fe74ccf6e8b7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:48:40 +0100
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
Subject: Re: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hqolWWhdO-z2TMYRR4GEPGmvfYCWlsnR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXxprUQnDKPkjv
 j/Ms9vigWBuavxdw9DeZ8OqBjwAlRMFIceyFyD/0mLAmGT4rV+ywHXK1VIsjjzlWsj5AeWsQWXf
 0sm7JdYGzmHZJ/sWOLRkLdivMy45V/A=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b225e7e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=hbQiCVRgPOKiFwCmmSYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXwX+hDN45tLEB
 cUmLQGz4yUELpkrG2DlwHzEYeiWwV2p6RryYHfE2D1lK5p9SSwfuOWbb+nLe9SF68kAMz8SRr3M
 Fm76ZhlDMTXP8L1ohxz7O9003wxaC7dx5NUTsYm+1StM32pKv57QVyVgRqksisH57A0uVnkCnZH
 qimRaUYgnTSo6yeFKDF44n3vh8OrUsRWIhGebTk20b38+J7tvA2KgHZhKtk083pAgyTbZ74YCeZ
 At8/mU2DbFeIutBwHYZ81vegRBoRsevnVF4pGwVesIKR5y0IIjDI1aUgV9lFSE09gslSPxCtrzp
 WIVE/ehm8IGs1cK3gDtBa7Dv+yOecHXV6RDTA+giXhU8QGoh0UV8ITHtPHEeT6uT7Vgd6UHlgId
 JiEndA3b3yK73HSv4Fq1a7n+kD9JyowzVUqAY6GaIGjgzdp/fIOdp4FBnWbf86rZmvoJ3gFbjp2
 mLksYVMsmOp0nT7/RAg==
X-Proofpoint-ORIG-GUID: hqolWWhdO-z2TMYRR4GEPGmvfYCWlsnR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
> the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
> but the controller is disabled and nothing describes the devices, so
> their reset lines float and their supplies are unmanaged.
> 
> Enable the DWC3 controller in host mode together with both of its
> PHYs, powered from the PM8941 L6 and L24 rails, and describe the
> onboard chain as device nodes under the controller: the TUSB8040A hub
> pair (with the EEPROM-programmed 0451:8041/0451:8043 IDs this board
> reports), the AX88179 on the DN2 port and the PL2775 on the DN0 port,
> each with its PM8941 reset GPIO, all powered from the always-on 3.3V
> carrier board rail, modeled as a fixed regulator. Both devices are
> SuperSpeed ones, so they are placed under the SuperSpeed half of the
> hub, where they enumerate. The remaining DN1 and DN3 ports go to the
> two Type-A receptacles of the USB3.0/RJ45 combo connector, describe
> them, so that the USB core does not treat them as unused.
> 
> The SuperSpeed PHY is required even for the hub's USB 2.0 half to
> respond: with the SS PHY left uninitialized the hub connects but never
> answers enumeration at any speed.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has good suggestions

https://sashiko.dev/#/message/20261216-msm8974-usb3-v3-18-22f424155c58%40oss.qualcomm.com

Konrad
