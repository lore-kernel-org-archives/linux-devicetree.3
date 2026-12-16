Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429476;
	b=k46+L4LPOvmnkpJ1SrQ4juQPWa6Lnlsn5h1yhrnyM//8vjiwakvlnzR4rJ0hIgfz4sol
	 rRwdzDvNdrdusPYKz0JgZzHaD1XZZaIoo33cl1kQcKtJEf12u1HgVHRztMrEz23ss+wGJ
	 mumN1+mixb6nTy1ODIvCRHK/t6EzVeUeuZEZAtPs7vwNiedfQTMugLubFSir7NEcDM0B3
	 6yz9Mpw+H4H/V7VQX/t0Fgvpkd2orCB7+l5lGNxLEuFFr3PGnnJ1O54tLfPfHmi4couh1
	 ti1b2C3NaJZ/ZDr7cH4U8NYdLdxSd/Nr0TXj6LN50/vFyf/nked5XF7dMfyldA3vTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
	b=I2SO45pkSU6/iULJqIniwSA4xq76z2w9ZhTyk4P9cOlezlceHG13Op08y95rUSChvyOf
	 ruWFdycx+686GkO+O8vL0sPa+6/fIef5oYTEORaNCiWrt78tGhmUD0ncRR/LUcO3Wd/dU
	 9+cBzouS1rRDkbW5VDUnvr5IQ4i7c/os2d+KHiO96uLkEseKaODm1V8p/tvpRLEdt+43M
	 /kfX+MXr7nbQ8sz/ABN27J53xbkDq8EDQr2yUjYoauWZEb07KxjZBR8eoKyxfZU7sZtDB
	 IkvvSMQ8BBOdeAwg843ZFnkhJVBDVlN/GW1lUSNNOafFyT/YuS067gptOhjaYz+1aGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRIq24Jk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDSv5R3T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDE8606A334
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDE8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRIq24Jk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDSv5R3T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFOb3909892
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=; b=fRIq24JkBpCvjWFm
	YYSAjp9LdKUEJl6/Sz5BmqMJAobSmW+vvrp8VqwIdDrHNHQagj81hfpiP0LTNAw2
	66eah2MN/HeHtZ9GCQXnytj9w84g3HME1xtA0pzbxcFVsNxClFA0HIRLVphyGAXo
	PPu/avSdfpQukn1g97HSrwrLNa22IbMDWR6wD5wlgIxnJfBsBmHZPamu8yI7LxKi
	cD2ly2NXU9sJPXEBmPgqnOlUfJobUWaRk39/2Leaj16p/XIw3H2z4U5FKqFm7CsZ
	ceGYCGGWGWsC6xuZ+EVqLaB7l2nFliHZ0N5kekBwkXvPnDpR7ol1IhAhzaUu2pqy
	acSqBg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh311r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so3670021cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429473; x=1798034273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
        b=bDSv5R3T8ILdQX4NHziUeIcKkVSyc0DgUm88JKvhmKmDnt5+Lz0od97lB+H//PL+Sl
         OUeZnZCJtkM8dalYnf3jlWHnZkVPwzxsrUvNBSmJLegfvEqbR75DRP91EVvoSokIx4yp
         KgixFi3qqNBkUjBdSA6by0bqvjsxzXQpYi21I6VgmKTTPTOIC+jtAo4n9/7FNMW49hpE
         oR5bKTm3X0ZvP9OiEFh/8waF1QnQaZvbVv6uEJmc2t+wpwU/NZYndwj50i1kUrceU179
         jxjLQW8Q8DXwNSPGES3YReviionOq67FUGeUU4k/stR9lWNEy+omfeXQY4WL3LKQdMy8
         xQWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429473; x=1798034273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
        b=bmcg49ifPkNflk9qV/TRoz8B2gGmr8PdcTnpkBf5tQrVIvMJ2D2akNxXs0l1dQ3gie
         +wqEqNd/At06V8H2i2N347NfXiACbGidC1qIN8YnVOlBHzz8rlaZovJ2UuqMNdvLL8xX
         +4PiS7WZEd6AoR+HRO/qP/jvSRQMgXN/IeR1Cb4mAQ/ZU91p/lN+RbT4ipaNDGMsZToh
         W1CmaTPeZR716nCsSXpw51THIcj+ZlInjWXVD2Xs5Hm1h5GNR83DEfn+hXyjOzvKXMfy
         wl+gNlEYw3CtjgElHk7EiX11h/C+nXxeYZZ6G9hZYZAy/bXd7hjER7TUu249IPKEiheO
         y3Vw==
X-Forwarded-Encrypted: i=1; AL+hErHzA5pLHDlGZ5m+Kc1cho09xnRQdxPDcE3Ruf55uS6os8Rzhcgd12PS1sq7aVgZHFrI9FqiqJQsr0ZM@vger.kernel.org
X-Gm-Message-State: AB4q+uFxL4Jvh+NnjFrTC+QLHZ7KXVcYTJFbhsJhqu6p1VGs+kvh94E8
	jgEo7rspA1DSGmkKaPKPEwZAxNYPecp5JiDE+SFL57KEw3tJbleRa/bbPxwIuLf1JlBJyu1E0Pt
	X4nBhcyXxX4LiWm9aiuInZeUCZn+nFwLEIlZSf78N610nD1LpcJWT+bupFiiI861e
X-Gm-Gg: AZFdTZd2ZrpbJH/2ZVCja9VxGmwkW1l/otcSlqvABQ5AQxZOiJ1UKfZVM/aVRCoBX4b
	keHvdslnr0o4a3vTLTecGBjfOrMsrDkdy8JfvJvIgMRBHn43gd+DcI3ROaN8jGOz2Al76SxGPZF
	qchrGJDlwFXsupJxkjPhLONG+uKduMCt51ljmXu5oKYOCfXe6jALMQYVKGphbNi2+CO9LENYXok
	TdxPU2Y4SttSaIOHjhDyYkKJSzz7sggKGibus3QI5GXMAPP0pdymv69fosCQNBZvCVXzTAer6K2
	9E5zg1xBlPPhz+tTobm9h4JgTSRPkuzrDXFq+HO+dNxOFEm7+yUcbUby7B9ngoHC7tm+/euBsAP
	dczROWqw14fYDj2OJ0znYzAnkBbjQ0JefiVx3VU/AUHoJEy2sBWxEXmWOgtivGXln3ZW9Ork/0U
	YRj+td/Q==
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr40975371cf.2.1797429473321;
        Wed, 16 Dec 2026 05:57:53 -0800 (PST)
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr40974851cf.2.1797429472668;
        Wed, 16 Dec 2026 05:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbdecdsm6637771fa.13.2026.12.16.05.57.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:57:51 -0800 (PST)
Message-ID: <3841e10c-1b35-49e0-be4b-68434cc89388@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:57:48 +0100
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
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: talos: Add Talos Lyra EVK SoM
 platform
To: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Monish Chunara <quic_mchunara@quicinc.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Sayali Lokhande <sayalil@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-2-73d768714a5a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-talos-lyra-evk-v2-v4-2-73d768714a5a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zjYflAb_hdhDKqg-SiHPv7YliGHdx-LX
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2298e2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=HWVk1jCwTgMCda712zMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: zjYflAb_hdhDKqg-SiHPv7YliGHdx-LX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXzUaPse0v3zU7
 K1+PMRSNw+CzOXqAolzARvjGwnQs9j5mtkOWns7U0yyOxeDOiQl97a1vpDCKtvTK5sIXXOlPU5+
 SMz73ytTDrwihhHYl8Ao6oiNet616ug=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX7QQ1r5zFrHlJ
 O/Enj2TZJV2MGSRX/gjdIfmJyJ02E+XyhU76nzPvAzG2MdXjZj8vc8gsCVLY5GSdPQVTl/WWrir
 YojKY1DhPp8TD4P23UWNp9sNZF/sry+5evd9aeDOQDvIkynzGc8tnHiWoY3Q6Kg6HRnofe16lh6
 ECpU4WEykj0/NJhz0jg6o0R8u4clcvbkmVKEanRJaJgIydxGEuo8zWlcHnw/bd1WeZMHBweA+PI
 s4nVHuVs63gpCR9nb+ordMIeJylCjp8wuuA9D0ums5NaJ2AOqyzXB1DF52YLtipNKytTM8ZoUSa
 sjsIMSvlX/awqxP9Kw6QWfaB1UzfcaRudredESk6cnHulKN/LFfgzzPlygdsgXW8apkNjj6Erii
 4waEWt2Bc9UEMVuNnfWGdPwQqqSx/0jUSRtpOoJ1KxFB+whrFo/2mLfeCOnFrdRYHkPvIxSC9BL
 ElfdElj34gUDop+UAPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> 
> Introduce the device tree for the QCS615-based Talos Lyra EVK SoM.
> Lyra EVK SoM is a compact compute module integrating the QCS615 SoC,
> PMIC, and essential connectivity, designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:
> 
> - CPU and memory
> - PMIC and board-level regulators
> - UFS and SD card storage
> - QUPv3 (I2C/SPI/UART) instances
> - ADSP/CDSP remoteprocs
> - GPU
> - QSPI SPI-NOR flash
> - EEPROM (atmel,24c256) with nvmem-layout on i2c5
> 
> Co-developed-by: Monish Chunara <quic_mchunara@quicinc.com>
> Signed-off-by: Monish Chunara <quic_mchunara@quicinc.com>
> Co-developed-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> Co-developed-by: Sayali Lokhande <sayalil@qti.qualcomm.com>
> Signed-off-by: Sayali Lokhande <sayalil@qti.qualcomm.com>
> Tested-by: Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
> Signed-off-by: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> Signed-off-by: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
