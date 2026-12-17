Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504993;
	b=A/t0e7jKiz5Vh8HWDSDVNnZzM1RzR47p6jmvmuGStGYOyMVjkq47KdpabBdhYT8a58Ny
	 /akGqX4qPoelov6QNNuQuQdnk6Ifz7Ose49zp0+kMW3VL4HaH4ugfoWkFcgJ605GxIRAU
	 iEdeTGzh45HwMunXBLRRONoEhQrpxMtsrWnp+CnP20wIOBGwNV3DTg0EiZmc2N/W4j6IP
	 cB5burjAT6kTY4kpFiKoCdKr28/E2krvseqegIrv89FduumreoHL6jTlUmdO5tKXINoQX
	 7n+bXgGFeaYH7C7D6GM+KzbOqhdqKB3NSDvJ++1M4axa4WBqg1pJrZDxd10ZsCWeZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
	b=O5Ofppp6nBaFDYZPotcxo8nrS1K3TFiRKQ+ZfrIllq0CtiTYzZiGQAxeDcXqrLtBb4n5
	 gPM1I0owCyuVWkMHUGZA7un1ApWEwd3oAsXdiwHc/e8R6til9MVRQAWW05x0j2CBWLz7W
	 fmto0GObF4/w6brJxjpWpWE8LSsolPQZrcqXZ/AVoKzquiYPpUqFuTrupPeZZm23VIvvz
	 DY5JVkuDxAmZAFiZDwY6/IyLW5e0SJeFHyd1pvx5KhEj6mx604i5xtAbFl3oeJ1i5ylHB
	 RKAXKB4VSfEilqDzZZ1k6k+fVpm6LF0BHL1E46uuHMD6shOEq+W4NC0V8W5IRmPKisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="A+/4PN+g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9Ilf79T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509A5606A32E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509A5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+/4PN+g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9Ilf79T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAooRN3381471
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:56:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=; b=A+/4PN+gOwzyDJt8
	PnFGZ04zJsgGU1qqsY8b2CvrFNC2vAUqQS8kih0K1OSnzvxAbOvRCPjBsPzSenOb
	jes3QrPeUZBfVpylwVvo/TDLgx0iJwZXE9ywsz3hQU/QwRSMvsz0QXdLIJ0h1Eoa
	wpLkeTo6ZmP2mSG8A6A3yp3B4bmuV3knuj4KwIq4gXo68t7wvw+49E0i1Lq8TTTt
	d/IvO/Ib8iANRhGfTyNgerzIGJA9hdIlpDHMWAvfrWbxyTGnMmBPJyZ+GU85v6Hn
	UXRCrRKVsjvSZuaDzSyGOJXopJ1GEqd8A1lWO+ftOEMf7E1aAx0D4RpLQlzgzoKi
	H8VMtQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghrnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:56:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e8dbc494bso16258385a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504991; x=1798109791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
        b=H9Ilf79Tc75Ak01nCN+xLqnznJA9fTt2uT9qZVRHA6II8p047GrgjSU4gQXG3YXbVy
         5uNhv0tlAU3fSBTuqVmGhsfXe4XhyyC6LLObnZQi7dZEuCWgLRCfLDDXwOxmze2BAxAC
         UF/g7pxo7f748t3mFSaqtUV904tdTY6bA+9Ny/zkFUSPRTGpNCy5xWCfDZsQWNold03p
         HGGR4qzCv1uf27LHqT11H1pOUIEEXGEdIoCCgk9cbgV5y52ycm0uGMZIoMNqrCblN+cV
         MuADyGzDvVkoZKv33SmEDMgmoRPWXlWLY6f52Jv48RhN+y1wjQ6WoHmsI+92K2Qlq3em
         H8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504991; x=1798109791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
        b=GoA5YDp6sEzJXctgEvpDfTDWs2soWJh4XSglwKALc5MrrXvj0opLW6G8XiSYxAw+uB
         8srrYsNLOq3Khhr47qUk6b1ZlkXgFqryjXXTQ0yn7mh78/0L7HTcIZzC0xzRgAM8gGmF
         o7TAat7HFsnTgkigM0S6KpEgLEC/6ujuQFUTG7QuxQMoL2bSkfROBjR1zs7OK6jqb6Gm
         iUWLqMfE3SzBrb9IWFn1+9hPqDKJpf5olkBBcmK1edU/fOJtmfnGyTy/xvdhQF1w/9wY
         DB8XPayjru6lCZ1B/2QVKyJyfVKQLZ/TCY80IfDBeehTbeW5Vi4KtDdU0VXgCfsJ8szs
         imKg==
X-Forwarded-Encrypted: i=1; AL+hErGYwAFpv6qD+qUOUloHOtHwHvIByZ4x6AisjBRQ9/feOt4kVkwn0NM3M/zePfR7hWYk9N4vc5l3RcUX@vger.kernel.org
X-Gm-Message-State: AB4q+uHGLqUauY4d/IJzOq71DtbbidQDnxRkVC7+qqccEwHk7mLClnwg
	S2p/w5B3oZhq5wD/jkIWPK1As/cuLar8jIGLrt+Zj9EcSnd9H54DUt+JvS2Db3WuUnex7HJaQ8B
	4NeJSvJHtmO4e+y7RLDRLgxzsQVwPQU29MNDkZSCjEaIJxfGL+fkjSneEoiCpI+/g
X-Gm-Gg: AZFdTZdT4G25BiSYY0bIgXti0sU8GrT1Sjvu34KkJoBGN8Cz8KkGmDAybOpU0aXEpFo
	9j8Ea3m0KIFhM4tBDwJVswZCEutJGvggjPC5nMxpKITCCl1TuXb+AveS/DrRq8v7X/ksKaQoqUU
	bRxOMUuiKqrTd1YADcaBDEwbVYJ0o9oPASy3fvD5kqruJBzavTRX9/f0vRyfa94OIoaGnFXQPVZ
	eOv2baKChw9jIoVuFedUYcFEANDZXH/YZc0cZ1+8lwkiSOhvaQeRF/GdAA7KD3eHhKyf0FhqPOh
	KLe6v8//YCVMxP1+CbK8jv7z8q2xh6IWh1lM4JKaErnc3B1G5Yj25DWjiY85nbx/FvbFzMOuirz
	YRhbLDkF6S9hoxhrP/VA7fvNEZwNXODaAHv8idR2OHGZEeugyIOqI5Vkh3BjCIaUxbDWg5i0N0H
	zkOGXPGg==
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr133553485a.2.1797504991546;
        Thu, 17 Dec 2026 02:56:31 -0800 (PST)
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr133550185a.2.1797504991080;
        Thu, 17 Dec 2026 02:56:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm169059366b.62.2026.12.17.02.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:56:30 -0800 (PST)
Message-ID: <99659d07-447a-4856-8301-fc6db6a1033f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:56:27 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>
References: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: TZwAUx5IjPlfUBf0R-ftWdstpfu8Jqim
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX2weJKx0tmuB8
 +K+S5lzimmXZGp4/2KCIVJ25Gn8tXS8mPZhQjG4IEuE0WaznXTPRRxaPUB1qBWuuPzaA9U2exIf
 ncNjkfvWqBUrjyjDDiTLsUV4j8vwHWG2O4+BDTcMZR2u1Mr5Vf56q2iaLyMHQeNXmKo4Lzqi1GB
 PeDzeaduKNtvCc9FX4F+Cd3hbimyP/F+/b08t4UN+wpiE8/1XfYMxvj5c8Q2OyMKBg5R1vbLLDT
 yI4/NR+SFCV/u3NdSzWHBKfrT7GgLf5JyuqgGa9VC5qAKIzhcMjRzAPDx2msvrOcJdfcNk6Gua+
 lcL4+Aj5xja3UQcoHY8s9qxhr+j6vkC+RcAKAI2zrkOfEGPA2FEEgwvohpVP+58lNg0M1knNtv9
 JP4UyXABXm30/IgtrJRDh5Veqpm3hXTW6pff6Outkn2HRemaY7GIjThxLgjb2Q+l9sbQzuuB7X4
 LGgyHrrwVRCJ5HW7CuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX9hoZzBUABJB5
 gNwDGNHr/nv6kz6njsOiRIKd2ao+Ki5eQq8RJu6/63GCzXEoWUTYQ6UXFEBh95IZQgyZdPXL3dm
 XuyaOXxu4dMX59Ysegt7+wRa+ue0jqY=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23bfe0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=82lumVrxdTwnq790t_kA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: TZwAUx5IjPlfUBf0R-ftWdstpfu8Jqim
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/17/26 8:35 AM, Giri Prasad Goriparthi wrote:
> Add the Multi-Circular Queue (MCQ) register region and MSI parent
> configuration to the UFS host controller node on the SM8750 platform.
> 
> The UFS controller on SM8750 supports MCQ mode which requires a second
> register region in addition to the standard UFSHC registers.
> 
> Additionally, wire up the GIC ITS as the MSI parent for the UFS
> controller, enabling MSI-based interrupt delivery for improved performance
> over legacy level-triggered interrupts.
> 
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> Enable Multi Circular Queue (MCQ) mode and MSI based interrupt handling for
> the UFS host controller on the SM8750 SoC.

Don't include "cover letters" for single-patch series. Just remove
the EDITME line in b4 and leave it blank
