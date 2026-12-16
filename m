Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436361;
	b=Mf6Ri6S/JA+jqgf/szZS9xXQmuiG84GxSLmQx8bHtvUU4pSnvFb8yQb6B+7HlSoFoOvl
	 QSMeq09/oLl9zgFpWmquEm16HsE/QajLJcYJrPNF87I2oDsxE2rDupnHQAKpZwqZZcs7y
	 PkIaMPeqCvByzRfGO8HeV9sjDQzULuXFn1+Tjqn+dSUfmH7MVePPQYJCPZFPymlpCfGlj
	 69/bm5clE3dED3CiuIROAxbTp75hEJ1nQI4Vn3KivP9t5ADtcXfAMb5+3Hd0vMi85jbov
	 pLbbaQGmVBxZ5ObkV3lUglXY0bajygWLSzdeG8WlcR4WIJfzCeG1lMOsrQ/F2U2qMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=;
	b=doc8i2U0OCLd6vqM5rL0hAMp8esfvtmitaD2MV5ThNzVEVh7Qo7nceBuss3mLAe8bHWH
	 0rxdhqLJrWd3btGpb3VcQNboe07eLBiqv2RjOJs1WxFcn0ZnGLoHCtkIuF6dwUMws1BQG
	 n9UTcjN6zmXKgOAQop6XI40U3guV8aa9fJWsU2FzY6Nqdi1IadMvrpVnefsWSxkXp1ady
	 930XURWYwpQwkohXwm/YHQZGJbiyiMIhFdTc+Gtk81g24ZHehILO9OicZpvvN8O+3F95t
	 vuEznt2/jW3xdqqGPuRWWdMvUBDKqdUCUsiPgCiy1kM7Pp7hX7I4pjgtLGa1rIvLWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oodofFAe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BK6L5KH5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800E2606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800E2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oodofFAe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BK6L5KH5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5wi660693
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:52:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=; b=oodofFAeoCIKZrGy
	O1rJ8TtpTDNVoAlFMct49nyFUnHD/h6M5Az2cSOcvPzkMipl/kfd5DVtM3Fa+4dr
	ZGkTHNAJKFEZWHTNFlr2B7ONdOh/LjfVSHkAsOIpkCGg5Q3BNs7S4SHvXQA1osQ+
	DyebsXhJgqCvEja5HpAoy8KaPVEHHn+JAxATbNkCh3W6IXpRMObsjt21+IWEzM87
	wTx3agbeJGn1rv/XQKFGY9jTYWMm/CMwrFtkKCIJ86RvM9tMxPtjk7FF48S5v+xn
	08NbbOhdgOzEF/U1dJjeBWxaKwhg31hBY+QT/LZEwFvg7WSM8zvPQNDCgVWFMeFo
	2TFnMQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3e49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:52:39 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso114575137.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436359; x=1798041159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=;
        b=BK6L5KH5cvEF3EVuaOEn2V74oyJ/zAhjY7DbFS5WaWb8mKvEL5D2mZFWV5bfInU6HC
         76Sh85RoOMcqOt2JHInd0dtIHwgGlFT0cLGUcqmCKn7VxZYCoHMmhSs1lvqO99IXE9kV
         mqTdohokOOsSWHNyG03oFmODgIKLQgW4lNb1x+0tBJywZr08a4tMhgS+5OSzlfgJd6Qa
         RGqCk7RQjtGBWnglsaZ3FcHvE/z40wREOwf2XSpF6U7V94e1UQSzqZ4ULmBoArQ6snsv
         nJ/IJt7n1r0aFgMEXMNjZiDUkU30IWnBYTRsDS8c8tgakV5KrtsJ13xsqTs9jEQJeJb7
         cnog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436359; x=1798041159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=;
        b=iDIpXbbYbHBQeEd0eOANqNOiC+MNTB5Pk0fGuzsFycPJd3B05AtxLruSwoz/6M9uSe
         mhTk5ZuOTl6dcKN+R2PBI7whDW34IcmNXnqqtCuX0XSCV2XwRIlZD6CYlI4NrZ5GLCm+
         Z0FIYlu0r2z4IddWFyfm0tICrT7O9SacUcISW4xkRXjFgdHLCntyQBC25ngF8SFKY7Bz
         CXd76EkSoRF6R6SEec3jWt341J+oZggES+0KdViziQx39ZnLNpXkl4R4Alwp87Njckhu
         cciN0lhkAcbQwy0Hi8WqqzLZsJjmJXvVAgB3dD1yP4bDz0o+4Mh3RDUI62D+zj5F5nHM
         ZdcQ==
X-Forwarded-Encrypted: i=1; AL+hErHk3rAlGZY6+aHCsTkQQK+vvLMGvDa8MnEFaVGhwBdiS7vB1rPC+N3bAHQA6jBHc5qIzRAZvn5wGfBI@vger.kernel.org
X-Gm-Message-State: AB4q+uFrXufKIoMSNQ44GdmjNa0bP9VmeKlsaX18hx+WDr2NDLqUg2zn
	OgLFeBp02Bfed4i8kedDbUbR+CpTPnqrtiFkmATAa4o9in5cxS+Ky2MpiHbwQjLXtGQmi17vlup
	BdvL2x03FsUATafk+5LOnxT5lXkDH1w9kvzdIsRxaabPlJ1vXkNbRmqGEaumori9H
X-Gm-Gg: AZFdTZf/09St06uLAdFycLZcZIL8bnC+rSOUK4AFUi7ue5sgoLXm2Mia9nvnlAX+2JT
	DvUrSJW2lwbsphOnPKqD5un1iJs4Tugm7EDNH4rvCh7Hc6tT9H0UnePFgbjHxsSMu6s6eRwmBLj
	j+Ol27xEvo5ErT9xEWKTcYhHo/DGj2iLow078UK4zya8CQjxG4NY+QWB0kuGGZa1DxSwqUZmoUd
	XKkq1AEsvR6VKhrRZjqCJANpCWIpW2o5EleFR1QHNrSqKHLZAfTHtl8Viih4huRrx13G+0Gl1L6
	mft0uJqTQ7Zyq4qQ4i8NZe5R3xlASf0RAAgoI1wVgWI9pH/T8p3kck/jPkuQeDkZedgG0WQK5I6
	qOaOv0xL1ET8cXn8iIm4b3nVH3GRZz2p2idlfdYRLwZ4/ldyfIBu4/1jXfdWtP3+MNfReyNAHTj
	vXqsyyQw==
X-Received: by 2002:a05:6122:1282:b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1b04de19emr853916e0c.1.1797436358682;
        Wed, 16 Dec 2026 07:52:38 -0800 (PST)
X-Received: by 2002:a05:6122:1282:b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1b04de19emr853901e0c.1.1797436358240;
        Wed, 16 Dec 2026 07:52:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901ffsm90100366b.24.2026.12.16.07.52.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:52:37 -0800 (PST)
Message-ID: <3cca7c4f-29c0-4795-9511-269479cfa92b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:52:34 +0100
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
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: nord: Add iris video node
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
 <20261201-nord-iris-dts-v3-1-70f2111338b8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-1-70f2111338b8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22b3c7 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=5MRbM3H1rCXtq7msYTEA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: S7WlUHTtI_gRp8fEzYEwVbU4-5myMPm9
X-Proofpoint-GUID: S7WlUHTtI_gRp8fEzYEwVbU4-5myMPm9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfXyrv4TvMrPvo7
 Pxssm7J64IyRlgaBrLKKjMOHhFd1zcIKuigBheCxBhiwmdskg7kzcw88XnZO0XjWElhQ3BeaUVq
 +xqOv0/SVDJ8n1+sH87vO+PyPSF36ZI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX0eoo6lL/SLZO
 eWfMySMH218yiKdf9JfaEY/aveQUv1wEqCzgn1VKW1gieiwK4EHGNwpKHQxEQouyjjlHavE0DX7
 yG1WLq10JVZxTL+gNLWMMk2udfh3nN62znpyPJIsTUCBblfHmMGZmyF1654aAY0XFTQkPTAJ2zX
 OxDFdR7ixS1iXr3ja++SXPtot15cujcMk0qwofD794W7yeG1ph9FD7WDWCY38dLDpvB+xSh/73c
 p5nyCsg5zHm1u4lVGfxA5uxnYx5qCjpP8dnmIc/yw8uz+/se+7pbHcD/PdXCZboAK1dzkQ9FtaE
 QoQBM4m4LgOYALCV+v5o4P/17ivJBghd89bMgA9SY3Hvp0ChMs5Vn+6yv8SXYJGLTSDwZJgaIP3
 kq3PBKgZfGZpI0AipIpuJC5GwlahAFy7ovCoX6Fq/XS+TEhzjaHTBvWLR3V9i0Y4dB6xjSE/Qbz
 s4yPwdaWraI6uiP/ipA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/1/26 1:58 PM, Gourav Kumar wrote:
> From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> 
> Add the iris video codec node for Nord. Nord integrates the Glymur iris IP
> and reuses its resources, so the node falls back to qcom,glymur-iris and
> uses the same clocks, resets and power domains.
> 
> The OPP rates are derived from the Nord video_cc PLL0 rates (720, 1305,
> 1440, 1600 and 1680 MHz). The first two clocks of each OPP run at a third
> of the PLL0 rate and the third one at half of it.
> 
> Glymur has a single video interconnect master, while Nord has two, MVP0
> and MVP1. The iris binding has a single video-mem path, so only MVP0 is
> used. A separate vote on MVP1 is not needed, as the MMNOC scaling depends
> on the total bandwidth requested by all clients and not on which video
> master carries the vote.
> 
> The non-pixel streams use the stream IDs 0x940, 0x944 and 0x960, and the
> pixel stream uses 0x943.
> 
> Describe the resources common to all Nord variants (registers, interrupt,
> IOMMU streams and DMA setup) in nord.dtsi, and the resources controlled by
> the OS on Nord Embedded (clocks, resets, interconnects, power domains and
> the OPP table) in nord-embedded.dtsi.
> 
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---

Please resubmit this once the dependencies are in. We can't do
anything with this at the moment.

Konrad
