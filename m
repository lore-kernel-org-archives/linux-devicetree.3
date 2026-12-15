Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323425;
	b=cyMJL7STA6B1KI2LWdLNKEsYE0R0H5FCPnX3e1+MgtWfRaOM/cjklQIpZJPPfPsB6m2V
	 ES8lN8ydEFk+HEMNQxusiuBYKPENCZBPB/5+1BXp8ttgyYRnndUmGEiQwBTRAsSQ00kyT
	 VaLR234xmSzgB5bpyPSex7S0suMzCTddqMIvxG6eZS/CczgwphUb+U8JPIAjo9bHGIRBU
	 cCrX+akWNe7BEmCpU9L1KJw1t0wIRH312G/x4OD4MbcfQfGBxDydEl3hDltcYcbQmvlOu
	 d5u3fYSS852O/bLKY+nDodr6ivwXhsAkURKD7g4rrwBVn2ifkOUSW5/SQW6P2pSMWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
	b=YVFSy0hcH4iKu/8RnQbzVJe/18k8yW1xNlvba11N2I/7pvV9unf/btXtf4ojeiJAYUSn
	 sGWqtf1rNsCiSv9JQ/TVT60Do3k3Pfl3IuLwGUlwDhxbny/gxt28Y6T9INpqXBsLYyh4m
	 PBM53c5PdQtSrdMkp6Cukzm50zANPAy1w7XxjgkiqwPMK6xaPF6EJkAHRMytNo2pWy0yb
	 jtugpx7JnfAV6Mss3O7CwaXGS3zCFEhId5Psq5reHioF5xXjgDGA0S/OfBpBMevNqS2Bo
	 mwRWrfk5+pZgPBayG1b4z5nTe8Lea18b3A26NXnMf+WXcOybwwqWH6GVYFFfEPF4/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A995F606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A995F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y5bR4029736
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=; b=JMcV+CjV0PpikAlA
	9K49+QaVEE7mF0hTeq8x6EIIWQIEN2aRXhj4nmO5cEuW34tiNzNBgc784k3jD5e/
	3kCg7mqAklXueCu77ZeqNkeuzaRO2vshcZUTHxg0tTPL6Km4lELQ/JBSySF57QM3
	tYhI9G8f2Ydv+gpiiAS48lschYIU9DIpy0TQRbcmFvepp9cSE09VJHnFl5iPFBPc
	AK22TBHatMSb1/lNqvYdp5ZDw8MeiUJgdMazPajbohbvXdEX2c54Er72q7A4U2Bs
	y2z0XotWmjWxHWPRz8frlgV8BTjz8bzbtWDaWYNHTpswsw8XSTo3M9vU6l3QpixO
	EW2PBQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08nh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:30:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so981981cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323423; x=1797928223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=hIX7FOxIJPQZQ4W2Fd5S1KbP4cZwjBTU82YHNE7VE+FNAvwJU+eFOPh8K6xXvrnSQs
         wQU2d80Dd301ye8KoHwGkz/RT6AjxJcwDYuXnaH0EDhzv0j/d+GCSX0/Lr2nWutll0My
         7b5MDYWNnrc0sLZcO9U9yXzoJZtj53+WXy2YV0zfBoWxegsrpLOlvQGlJY1SLKzRHBRD
         myZ44cvEFzR6NHm42dmqepym0X+Utf4OuTJwlL/IdiZVp8NXwZLs/5/rIQPM8h6f5HCk
         +LaIm9ZFUwx27EKN+w/dle9KGvt8bIKxhBBHWr5LFjm/Yt+7Kiu0wxeoqO7lZ6GwE589
         QZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323423; x=1797928223;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=q/84qCW4BfBOyFI81o5aEba+VxRgPegmQNRHWQQvoHoonh9gYL0ZbFLHyjLNnbrnTR
         9BF34L7gNulZ+inv0lDDfk6UNbS3nlz83dAymYqNXGzPX0CHH/agLmzavwLlbfgbwugQ
         xewB0F4yYY5D0UZLBeBauF/NzEziwoft8W3s1QBCnbUDB3bhS7v1sV32J3LYoTlOus6/
         SdO/h9qT2le25O/kQUvMwkY5dAbl7iCYivhLqTbuX+dtkDI0eyBAd0C1Vu22oyoj97Rm
         5dlkitUL7yz2/hX78NZ6MYM45H6N3yGPMGwHuh2Zbmszbt2NzjAgqBOO+d2Tpzd/ZL+K
         PTQA==
X-Forwarded-Encrypted: i=1; AL+hErHw4jYaj5/NYIwjyARJq/BZpg1cJn1aqSI7mJ1kDRJXdnv92Y6fGtAcILeVmKsotxMV8KJH2exLQxg6@vger.kernel.org
X-Gm-Message-State: APuU4Z8SlsKCyvPwoXkBrKeUFaJ5LFLwxR9ligrw/+hYRFQWHiamkz/H
	MF5DHsc3eaUeCK+XwY92ArlfYCHqt75YxH0gpNj0ys7ODB0MKGJWaBa6WUpxHYQKCvowtHb/Hf0
	VjSGSGpVpAMdXCm2F06amDbCYVW+rXG++okq05MXnAP9a/9KzdGaA3v6PHEh81jxM
X-Gm-Gg: AZFdTZd9besyZ5ISp+xYfLlSgt7r1a505uzX8MzzS+l494Yy+JIyF+UY3cwVznjTEYz
	rvuMPZv/ONaA2O3FsRnNvjgRgPAJnKk3m9YG/sqoUNlEU27czpjK3JaF52+5M8Yv6E07eqLX2cF
	CT+S40LSw1LFgGXE4loMfOduQ5f1x/5wbZYXhQxFcFO1I6graOkpf1AE/YkzgRcNidLPEiuY8n/
	nzs6CHBuCnv6tyQe0neX9013WqG35HOpinFKatb7EHd4fa7Aquzno/KUwlPfFtxu5wAasAKoDg0
	mpBRWqQVyrDmyqsRgsqLsgag93z8Jk2fbRXOWVHOgQlztnEGQLKZJin2hyNian1Jojjv8dMVjSu
	OCeMN98/YyaCfISO3TCQNacRlAe8yfwLtv2JW/jVvZcZ9cXpPfEKKHT09czO1ROxTK4eN39Q=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29957981cf.4.1797323422666;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29957571cf.4.1797323422097;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm31249266b.33.2026.12.15.00.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:30:21 -0800 (PST)
Message-ID: <a5b84b4e-7d75-48a9-806e-b58a101f84f0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:30:18 +0100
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
Subject: Re: [PATCH v5 3/4] arm64: dts: qcom: shikra: add PCIe PHY and
 controller nodes
To: Linghui Wu <linghui.wu@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112083355.3884737-1-linghui.wu@oss.qualcomm.com>
 <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX21r//Go5jLP7
 e8T4ICtEV4CA0Uw91YcuA/KgUT+9I7TlcH6cRsZFwlNOxpFaGbCCdwwbxDrV95T8R5HusR6XkKs
 WDjPly9cjM01IArRhi3Q5eaeeaF+iI1L93/b+gNTDiYS/SExPrLTi64BP9jo6pZ3n34ZuzJwcYi
 2IVQwWHPY4g72SlRUwupCvYvsZLwB3nDv58QpvoFumHi05t6ozB/RqQLCtSssVimnZEsma1R7+n
 tE4RN1cQXDU2ESGxicPPi6OVZ5N8/wc98025Spdc/l0tbVPi2uyf5TTIcfzyw+K9z3BSS+2DM0c
 6WqxKv6FQ1864XL0eqbx1/7ADse38SdD9YNWdUopLx/32sqAWTysWSLNRoUvEX70+oyrwyqJdRy
 WDs9UDo/Z0Nw8uhpmcU+eL2BAA22rPUobzjgyr+HgkbS1nMxdJpE5WVKGZRay4AMmgE3EeB4Icy
 y+5gVdvAHDueyXobxsQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20fa9f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ZF63a5qkG-hTuJ-ig8cA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX2/ZI9/TlKEV4
 PIn/MUXOAukVelRSvtUIu2oFYhS3yWU1by/QcMw2HTKlOEFnQZkQdcgbPNUoEPvwn2iajNi9G7U
 F5ONJYBeI9xe8mFF/taVs2g1Gop45+o=
X-Proofpoint-ORIG-GUID: WtpSkPIO7UI3mWjobwq4FyB3jEFV5WeD
X-Proofpoint-GUID: WtpSkPIO7UI3mWjobwq4FyB3jEFV5WeD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> From: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> 
> Shikra supports a single PCIe instance with a 5 GT/s x1 lane. Add the
> PCIe controller and PHY nodes for this instance.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---

[...]

> +			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
> +				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0x3d00000>;

There's another qword space in the high address space

[...]

> +		};
> +		pcie_phy: phy@45ee000 {

Please keep an \n between nodes, as the file currently does
everywhere else

Konrad
