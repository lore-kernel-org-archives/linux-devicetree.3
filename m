Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885614;
	b=wxecLswYQ69KHHYPoP94uQPu7L+sFj4dYH7wM8/ZW911K2eNBfnBcoVt1V6I38P6DUzs
	 ezXsC3IpHwG0AAgzHzCr/cs+8lYhiQT08PFK/kIA/ae1u7StlARidaIyHjKLQKdv02f5q
	 eNyggVcMDEeorcK0NCHCNtRkiVpR4NLbMONoTUrwjsA4PHcdeY+RHPg/X+escwEajX11c
	 rL/Ql4+jPWe8hZfEv8N7652olxWpMeV9wJ10xAdhq+R9aW4Orst/vJcHXwElCnq2uFNQa
	 X73lWESTibzo7TFysh3MM0BB+PULO9qM/GpO8FCUjbXhsWhTjqr4rWFDdroucUB9A3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
	b=JmKcTIrWEA/kCVLiojo55Ew++aOfEK/26jl4amXKju1ZltWgp9g9JURYpIMR4TuVdgJX
	 wcDBF9LzZMX2iroA4zmEGh1fUFdGr+uyuWL3WZyWsnh3S84qf+OUta33QX+HGTkwutfB5
	 NDmR+PgweCjp2N6dgjjqhEjTmRV3djtEkfcpaB2svBHT/WXEmzkVJ+vCzG7GDkmv8ueoU
	 R66uOeLNb5lkfxVrLfcaiKR7Mku74B4ZCT+ZvU5WhHqyQFuH67LHl/HQQakUm0d3Md3oO
	 Rvmid2txdpr2b8Fzat7ZJWfWYkdqSgZuedJQSvAG73s79Av+Rwfn4KdonhJqA0bWXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZbzJOOpv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A399A606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A399A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZbzJOOpv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA0HASk3135513
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:53:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=; b=LLoJUViUsdeTADAX
	vUrFB2B+HPQCIVWsdPtyYRw4AARBRlo/KLInvNau3Q6jH0Z9f82VHWXaDRS0DxjO
	UZl2hx0TFSN+Ukp3qzCtdG3iWYhGoTRIjjo69ZOXtD9wzqIwhd9Z/ur1Gstdydtt
	auNhaNQXF4QiYaPW3f7iRwvjdPSq7IZYX8XY5poQX2KjO9NDeEepIEYELef/3EAd
	mjI8cUHrR+OIEwV+fquh3wapAHaLWU7QHgwdlCX3KoyGRGmhzblp7oP5pvrgIcMr
	K97kn8ts+8PNLburs5JtUyKZ59dKLBQjgfVw8UdKrqcLjQconOu1jfKD3pI2n7oY
	5U5V9w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522v1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:53:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so23993905ad.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796885612; x=1797490412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=ZbzJOOpvPH2LhtH/aqVmBMOY1s0BeRQTEXiA/yRI8WZzT5ydyL8qrR2v76O7ab+jJY
         ExE+U7f5jUBf60//rVLrt3XEz0+fIpphC3M2D0BB+5+XPQWAQY61sjpgx730nJT7noqN
         ypnoKCMZ/NjIZqJMWB3j2aXgi/tsS8dm0+rknoMbwV4w+Q4wIebuy7LVw1qM5ahlaNiC
         sZ2A5yNGKr3dq0NgRmKGlKXu6QZSRR6jdKCn5TyfInD8uyIstFi8lliu1NUHgMfA7GUE
         4etAO06OYGxmsWkKA5x//bA878/TVXkMGAS+TScp2kBFDYEEOCwDUrvj+TjK2XtsSCSx
         hxnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885612; x=1797490412;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=UsVBirGatzi7+Py/Cm74J634+PSq5M7lYsuWloXd5jJ3Dgup4d6huckDWAoM9jC60H
         LzxItcf/5OW55mvX4kWzVnUflyY5AkFIDlGjGWp77OC4kggGS0EABUbyn706JGCkuzb9
         U07Ypu+Gtu4plOSpAdPx6ZrgZwo5bF68QEHwubH3cZsyiJc2vWOuFg9ZDYcoOA9eBdDR
         ZOlH70NraVARBYWb5GQUKYuY6GEruIws70Y3uad8uUvKYvf8LYgvkeBRv48wKfGyR5e7
         dvqcGL1u4O8Q1gpBGywSdkYSoxUQhW/rKRBY/iFO8Gs/toAoAHl6j/xi1nlHeXZKom7v
         eofw==
X-Forwarded-Encrypted: i=1; AL+hErH1zbKXK0zNCURt6OxnGs/kCSdUiy0R2MHQAgf8TPGQb7T9xvyIckGg2NMBLevk7SdsMIncDzCEM/oC@vger.kernel.org
X-Gm-Message-State: AB4q+uGxpU2xcnP5o40FdlI5aJ/5Vp9d/TlMRNCz+4sVFTUCGXJZMR1x
	vdM+3Q+HBOlhnjVWOCyPChe0BRXNSWPcE5na060u0XGEMt1Uo3LC6RNfU/uF5dM7VEOYVW7rVuo
	n+UB0rdq63mjfK3AKigyYIzcyL8QTwZhp3XqNUqurobKhFxHeZico4AegvmtPG6o=
X-Gm-Gg: AZFdTZcFQ6UsdIaSnshQRLlcLazNRbhZQ+3ImDx5JRfdD1DD7j6OqGIMin/2dJNNo4W
	g9AFox0I9EjBFrRWb7AavWzChXG8RoPxZCWMVd1BqmyaTwwyLYEQREDD22ieq6pUJr7YUaGlHKj
	Ut4vSOFK7bwg6M0PrGjQ+eSQ2M+W+B5LeQA/TUto/UBVpzVZU58ypzXzS3Wipe9B6v3Grpu8u14
	QAY9PVYjhcXkgu8OS74abZYyeql6erKD/jrLF761Xmj6WVF59rN95A/U92Xqn2fAjg8HS3E/ts6
	GmdJobcMZlyCfJFqtuSkCzEb+SCNqIi2LQdh9SMg597Y5IvrUUDsm9wR6J69xdUVGnXvTMFpQOX
	o0vGLGQ8lWEAFDujlGfEBPG+bTAHq++KlBn2zk7Ivf76w9B9uf9COlohQ6Z7myKRSt3eeNaAwvO
	dd+Bw=
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159305ad.18.1796885611541;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159075ad.18.1796885611054;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33199esm32610165ad.7.2026.12.09.22.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:53:30 -0800 (PST)
Message-ID: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:23 +0530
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: HE7_490ndZIJFLHsRwVv7rPuoAx52uuO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXzo3Hb2pf74fZ
 HzM+1wyzCFU3prQLKupp25vQqXci9BwXt5k31SbMoU+gL0VE+I1dUgnAC3zLMTZepnjq7jdMSc0
 b6AUfOPrFFV+G8ty1lqWMakiQmjIJEgcYcbP/RKNaWD4TJwVrHDOtcwJ+0qP1FCyBg+Rn+gDnyt
 1FRHAa8lk7M9Xxqkao71zjzpp95AIfpYy+/sjwrjo00x6l31Cbhr/UsuCSNUJmsoqo/cJ9QsOqD
 r+PDIoEB4InH+4z3xe279XWiz3122bFty68zUsbOH+C7AFMAvOwIGMsxkt3x5Q+zu6+kZXa2ha1
 RwpTjv1IHNDIq4ys25x2E+EW24E0BRhqqUeZOPrhUTx98KMhJBR32cTQS0XA4e9D04Q3z58CADJ
 VHn4VfltHEdGq3NFi3dXqfmP5Hi6jZgrp7kjQLsWBHD7vexTCwIGfxfCuCWcT1qEK9VXNZCadax
 Yf0RRQRZNG+S8p8fT6Q==
X-Proofpoint-ORIG-GUID: HE7_490ndZIJFLHsRwVv7rPuoAx52uuO
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a4c6c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=u3qdr05LTWe_eKFuegAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXxHkA8HEodS+x
 uFXJDSJZrUI3wwtfQVKj+QcHABzw6jgJxH8gu60PxKKToS9YBNqyBcSD3yDW67fOQvjYvgFwJ77
 2C7WqjpGLEvNRaelxOQVzicGkvYg9Xw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100027

Hi Konrad,

On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>> boards.
>>
>> The initial SoM device tree includes basic support for:
>>
>>   - RPMH regulators for two PMM8654AU PMICs
>>   - QUP firmware paths (qupv3_id_0/1)
>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>   - eMMC storage
>>   - UFS storage
>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>     with HS PHY
> 
> Why does the SoM DTSI limit the mode to peripheral? And what happened
> to USB0?

Thanks for the review.

There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
(usb@a400000, high-speed only) — both defined in the SoC dtsi
(monaco.dtsi), with the numbering starting at 1 as on the existing
qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
controllers the SoC exposes, nothing was dropped.


Thanks
Faruque Asnari


