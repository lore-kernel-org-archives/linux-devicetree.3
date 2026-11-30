Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042340;
	b=AepeOzIjDy9/zeQ3mIIz+hG9cCHZDeZ7Ayj2CMJTEGV2kM7FYJ2uiHVf7F7sxz+1771L
	 W/NS4huM3sf9i/8j6iDyUeHVKTQGGW333KF+9JT8GBxKa+Oq0yI5ohnLuUPSjOxMws6M0
	 FrecD1SrDYkJdV2wsZVQ/BQ35cqRbIZIsSFlLAjSD/cv+fbSW1WD+R4pivyvtcG+XcvC4
	 pMi6+wk+kOl88Z2TYolcOqxLfZI8Ekb7H1FxWUp+d9N3qOiCD7NEHYIlAuAiwOUOanz3y
	 I/5sb7SZkzjOCfn8v7ucDnLfh/YcUNLiXzVgV1HdSvln38Am2GfCycKOB1/uh7a/Tqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
	b=j8dleCKpNQHf64wAPu3+38aNAgbXbseYmTj9bsdZuLL6wpr41oOK08tt5i89VLQFlaZt
	 PgZ78kgB5oa/GkGFSYj0tstIcm/+L+p3Yayuh21TRvAgtiI+rcDuuK/oDg0q34Ss5hSxH
	 ouuNCJCxFXrK+fm4E4JrWqEUo1ehfMOJeTit2rw9WR2caax+6GCowjLUjrAzR8VuxMSu5
	 7wz+FCXHiIfmYxVZ8tMalwge/NTeljjx4VJAWiyQ/8WmBPRPHo62jl53R0GTg3pfFB/GP
	 M6NKd3IFe6NIOiHedx0eiCerN9eU7/FVo/AuQm2LMG//rQpHUKKcksfk+oa3gtCKTeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQeEHI7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPajDCm2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B72E606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B72E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQeEHI7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPajDCm2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrNG2375762
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=; b=RQeEHI7n/YXUfeEn
	cKwAgcfHItRb67AHdVRWr3wADTfuFL5ZO10yuL3bhC4c0H9BGEWtYp31tqnniQ5X
	Ffe0Zb9ddTy9RFSIuD4cQW1X00PKrfybegeB8IuFspnugkz3azC945OBp3rDktTz
	gOaIJDGZWWZ6FgLJf1aSQBXJeUTQ+6u2KibBqJKHGPKVBXYjQBRRo91mR3tV12Js
	SL7bhTZUEm1LLfHlXw5ko9RQWntBLkOlNWfBBhYnJApvUH2Um6IbkBvhLwrDCIx8
	xjvZeADFLG8m9xm6Lmqy+DbL4zt2MOSgYg0NtAuWcMVX7r8XkrFS/vfvKjXifjfo
	wL/rTg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rsnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ec12d9e6so282674137.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042338; x=1796647138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
        b=LPajDCm2fFudH88Slxqw2zkPrPPMBcMtr/XUfUjMZ9pI1rbnAqsnBVDudOVp373Bws
         ZY7VDS7n/0gK8XNi/FrdiDQeUTQHUB//jvWsLYNN0EcX+H/SwJOfCe8x6NO2IXurukyd
         0RE3DTM5G3bGNkzJdjZW5ZXRt4ZW+agnMPcXzXLyX/G8hfwNOV4iTF/lAy6JOkQY5cpi
         iI6qT4+Sr2fNf5n0W8QcG2NaSNiZllf+BrOj4v+kMsh5+rG7vf8Ix5tm3d5f+8fQNWED
         xRF+Pax7iZ6aJh2or0anY/yd4Ck72CTiz4j/aFpEhACEZNp2qEKFjUOiWoN5cDOAHgK0
         BZUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042338; x=1796647138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
        b=vpfqV0c9PzZNAkZNJtSTYfvmnt/rnPljbwMdAJN/Olk8i090BIODEQ+0RxIttzh8xZ
         YefAwrrGx9rs8vT00+DKF+7nbQqn1ZZWjW5Yy2yDPEW9gI/wQsWRDRciWPipLDQ4DnJD
         yoH9bLxXB0sI29Pr0s/789yGH8da0o0jEMwc9yBq5au5S3T21wnLXeBTqp4MgvWrTdgf
         RJa1nwUT/TbOcA3PNoWPRHHm9YHyXcHVpuVDiWXrdsJtbivIF2P+x8DodcER/fQ0/bJW
         0fNizbaIy0+1Tejb4OD2Q4aLlZI8OLT+oBmYctGbJHIf4mHUE1geHTmxzK/fis7BIycX
         bruA==
X-Forwarded-Encrypted: i=1; AL+hErEmqELbJMjK3dIveaY296ujh+QlRSoMU9K4BS6hkMh9ObKjFu9tJDpwihYyZrxqVzTcJQ1BCiBmSj9q@vger.kernel.org
X-Gm-Message-State: APuU4Z+X8DpXd9egJpOfmzDaugbrEuyfB6KP/iKENbtHGSojP6TvaHYx
	4sRxBpuskfREIJzzwjLmZPhoe7ymOTycemyRv7fZLivc9+IjzYO3KHxfTRhPxIToa1DANJwZ7DM
	XTWtJQy/TK/mZYpuOT2OINSsgZEB5p8IVihRD/h1mhGsbmoBMs/X7m2khQcU8TolF
X-Gm-Gg: AZFdTZfIi/HaNqc9RSMXHV76/NzyqebZ9rTbp308oEUM2hcnPjSb4tqwrCZ2pFh4zsd
	8XYN/cYVu3t/1kGox92vCIC0g6YJAfEZ1bnE5tvIve5HxmWIHhRum80IprESRkCy8jD32536j77
	YihVOFqHloM52yn6iveSVH0Aeafhd+H+ObgjUSZ7qTkA7FIFErJ2fjlKN9cegTJIlj9gmB2wpJw
	zmSt9guDY9SEl2CP34RITp0pWlGzwvFg09qS0uuBfaqFkRXoaba3JI8G+2fuommi+kO5UVkraeU
	oxTHp3yHjPjXlXtX3Wek+Q7qIjwWbJhfa5EAACtsCpeajGIMUlo5e8dN6GCBwpEaQE70XeTKETe
	9N5Vgh8Xb0GH6mb7qr8F/YwTRA3GXNh3BrmMuFIbIm0uHGsOP66w7edqV9/QKJ4B/nv1kg2I=
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr21284844e0c.1.1796042338467;
        Mon, 30 Nov 2026 04:38:58 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr21284804e0c.1.1796042338036;
        Mon, 30 Nov 2026 04:38:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1157214166b.8.2026.11.30.04.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:38:57 -0800 (PST)
Message-ID: <78648eeb-8813-4b81-a736-71c027a0ef88@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:38:54 +0100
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
Subject: Re: [PATCH V2 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support
 for eMMC via overlay
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-4-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-4-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: a_t7JOBokLxciYB5-uEzVzDw3DaE8iYw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXzTDSA15KOx2R
 1XZpiPQ6USf8EtaFfnp9zYt2wLLqyHsLoUjbnlMRrh4y8ldOD/lrDWDfUDb3U6CcEq4paXdoYUJ
 qVKhMINgDRbYDeOnmncowiNscE3gnLo=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6e63 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7tiKL81X4lKZbUuvFVQA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXwVC/P93QP0cH
 WpIAWCptBlTrmM/BHdYEuv/49YkxNmO70MfHJlF1UowMhoLoy/Zo7N5nkbo+uHjEiHej4kxY9mj
 n40cVWhKPzz/bjJ7trveKqtpevp47aGYqguO/5fI1o2s9d3twJME8RAcCuJI9wvGFZgXXPUOBGr
 Gkr5pRa9gLL2YYxDJs64SNdhM2krU/hxoJWHC+SZPqV1vBbsvBTsNh7byYOQLio385jXfswiyWK
 fwZ0ZAops4Q0MU2eIK0s51L+56BQNgPeivlBvq85xHQ8Ic68p4GwYLoWaV1Tp3p2xTV/cmLnSD8
 VTPN76oVzbKhOc86nZRYx86kZbsFVT33chYOjMPi9rKLEQQ4y/eQ9EtcblPiYC3ppGs1vsCivoh
 U18AaBRnkrEhYDJvS9KcBKB9L5Vz316SEZ0hEY34W4QpU3phxghVHBcADVE/07K8+uorFkhHjPa
 HlYta0RIODvtcKzyVgg==
X-Proofpoint-ORIG-GUID: a_t7JOBokLxciYB5-uEzVzDw3DaE8iYw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> Enable the SDHCI controller for eMMC functionality on the lemans EVK
> using a device tree overlay. Configure the corresponding addresse space

typo: 'addresse'

> and resources for eMMC.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---

[...]

> +&sdhc {
> +	vmmc-supply = <&vmmc_sdc1>;
> +	vqmmc-supply = <&vqmmc_sdc1>;
> +
> +	pinctrl-0 = <&sdc_default>, <&sdc_rclk>;
> +	pinctrl-1 = <&sdc_sleep>, <&sdc_rclk_sleep>;
> +
> +	pinctrl-names = "default", "sleep";
> +
> +	supports-cqe;
> +	non-removable;
> +
> +	qcom,dll-config = <0x000F64EC>;

Please use lowercase hex.

Since this value differs between SDHC and eMMC, are there parts
of it that would be constant across platforms and could be pushed
to inside the driver?

Konrad
