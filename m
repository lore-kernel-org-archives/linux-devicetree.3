Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644711;
	b=jzwrOA1EYHBThSFOn5awBLt791ktaFs/wt4MOUDf0vida6C3TBbtpbt621IzGRsiVol2
	 V19kTBnFlJFakysUihi9tzjNbJoCM3LR67o3bZiJaPZRaL0KqVeS5SULoYryo0HBsGv8l
	 YIGPeECGfeDaDKm1HML+6wyI2hVe8NBHlOsL6bLi5wvQalhSfuXSN6r1uiUHGbUHD9nRy
	 pdfmLk16SDreie0kW/WNz0zxzbZbLtXOZVCUWdVkzUM/0crSzZZRT7BZjzLJfMeFszx7U
	 /RlTzHnPCQJRkasYgI/lwf3Tj0RwMwh/VY2ea9HaVTxg94D+Q3OZOlfeQ7Z5nH7Zy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
	b=1bs2WYw7E7r9r8VwbsOMFCGptdF2Nnz9hyP8oCsvWkHdae5vj+gMyAlqwoVkI5C2uji9
	 9h9Q8qelCiKZQukZWjd90b9KFIuPldgT5QxRa9ybALdI7dZCwZ0qUbxkNlcCmxKOPDTcE
	 QDZLZf/NpKGSM02hxw0sfV9qRM35VWCPAhe8Uz30EMZaVjN/2GwOFNUQKpzmhRjx6PVpG
	 laybO2fdsZuI2UNc/7DltNDay7vUxgUnnRwE0DajT+3mlfPtkl8bxo+0riiBheVRLM7N8
	 b7lUq8kBEYxnWN2IleVsPa9IyQFDtCbvCFZK1D06T8STo4w4uTZ3DjB2fKrqPj90LNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SUIaB54U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kH6Y3/YQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F21606A696
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F21606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SUIaB54U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH6Y3/YQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQS0N1409606
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=; b=SUIaB54Uf6YBZ8GM
	Fdaf0eN+Quc9H+7I3fln3oiDot9CU9J0aQnpZgQXL8UhV0uWwDmwzxQx/XYi+4jP
	tysvYgOk4l7QoL50RAePr7TseR49fhT+s5BOV0CfRgeIxvIdivO9AHyHed/lOv7L
	/O4MBKRlIivhVarTigCU5VUUBqJHdcc8WvDt1gZqpDJfC7X+ocqhCooVaq/4lwjs
	FoEhc4oQoMlA9muHE2ikTgbjzBybVr/h7N4+8ILbv841HCahpCvr6/zl/pQoGlTy
	dyvzrFBEQrdW3zyZwNQIAUya90gpFEXZg3P7amzye+Sx44fsHz4XRAnU07feaZ8y
	IzNp7A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvybv9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so5170491cf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796644709; x=1797249509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
        b=kH6Y3/YQg4X+GAJdbVYVPd2KR4YoKJX+V+Ljd+msx7Vt8XLKK2G4Feio9HxqSgfQ9X
         2RSqo3ijSvcTcgrYnh7P8IkvygBNu1kBcVKR2+qsghcS/LgBYzmtPMRbC765NQjLhLnl
         jkuYa6mPFuYE34pgwUsklyT+q3fyOg/FMnLZ930YjvckrIGTBXgsO1B2VW/FjwWfWwKX
         Q3poGAeQm0yI3lwRZXp+JfmDOo0DvpFOLVqNHmDwYGFG40jgKT/o85nYQgjDuFr82gHg
         F8nyyUysn7k2njbKRcovVa4bc2j1Ca0HEY8pLIWUUS5hlZs6/uZ/XZneHjVXRJ+ai/bI
         LmfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644709; x=1797249509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
        b=1ffvsdtRA6YqmW9771svGIBj+ABn3JOt+mXZzYeD1NcNKOBO7lOJVsXX2TRjNIKBDM
         p8s//m5NzAadZ1YMY7uAd29BGBMiGzO50a21i0gCu8Rr+Pc5/jX9nXbbWjV9V/hbsOOx
         wX3R+4bYOtTPaX400CszdPa5veIF58NILDb4zkn6hJYArwI50MWIZ5ekY4/FN3dpQYRT
         C5uSP88i1dUrSCvmEzJVGUJmANHQptSx6F+qkRkZKmIzZGwTWeFxKEeI4yCHVIxgN0jJ
         8JhUY26Jd0jjqwpNvJOKzVUmJAUaAyEQqgfHn+zvGigklBt9lV04nSy4++JuJpzmgBKN
         LmkA==
X-Forwarded-Encrypted: i=1; AL+hErFRUp8gjV2/1trwUqujkkBw5pm/ggKTuPs20fDOs+CLg1XKApks+y+jePT5mNoGSjfxl71JUtB0UPpV@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yk+bXF8sPGhFfmKRUiLbgGQ4kt0xW2xwjgNsCf5LfeAq0G3GU
	tUfhAm8kdQKH5bEYQ/guIqcw5SLlyroeOBqr7ytU/7zZTyP2axKEIqaSLzyvBCcMBydmQFQfeIR
	WmXV8hqVQaU4VWbmHn9wttAW2961d/1q8JJv3W1LsRrdWkpfBNGq8w7KclbLlcytR
X-Gm-Gg: AZFdTZcA2/8LmczCph7k8wrI14n2Q9joHGkVZqJPdNzUC+Li6bzR8aqLhnhdYPaFcGH
	w5n35tiUHsKq7eYGnJULrM7mpK+13OZ+dOpQlyS4Nmbml/VLEU6g5FHb7tAPTRkGjLvjRlLROb6
	38/xNxOgGAFXsEgwaqaHgBCa1zh9Pyu50vt/jFRqPitqF32Rs+YpBoZzd/ncN9sJlGSHAt+/Ux2
	IumzJZf9rwIyJGEUgBnk4h9ri0RpZ/x5uWp9OGjmxzJM9tiUBGvM7Jqild6kdkTzctavVfkZfjj
	hS3H6yLm8LkDLJuRTiG7x4m33eheWWgYFVQVKB1/wR6Tf09FcZob26u1jNopu/1AmiaPufJ2yhX
	eDLkKLpcLUUHm3B72T3JE22KkZdFkVBI+LKC6/4cMseeojrdNyKqOEbph1JZLeFlwljbHhQ==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr121214931cf.0.1796644709294;
        Mon, 07 Dec 2026 03:58:29 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr121214701cf.0.1796644708834;
        Mon, 07 Dec 2026 03:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe4570sm3101565a12.20.2026.12.07.03.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:58:27 -0800 (PST)
Message-ID: <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:58:23 +0100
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
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203192550.1426401-1-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cjvCms6oah0DdiT20V5k1IvsLg4X25qz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX/UA0gl9gQttg
 n61f4C+Yj1qDfpZTzwu9UIWuGP9lf0rOPdM/aRB0LBSYQLGDr4GjYHZ6rr1wlT3L9AWfg4gzBrS
 7DtsNw9wfXEo0ZX8cViPYjqpFp0KUBqxo/PTSvSyadjpn2KPImd1JT0LdKfpwnt71uWYLNr9nNL
 deDV/vcuMaePGbok312pFKPAULIp8ssGX41a5g65UXkq49vPE62URiJ6jWRyocllxO33ChpuPpz
 jivhdHr+SU+O3SsfVeRKSk4DMpJQHBRbYG84BvJ+8k63g9YVK1O4a0y/R5l88ZE0jN1/krgCYXU
 sUYAX/aapzGw1B/vQa2DGqk7dc1m9h4e2lVWMTJDyocHR4AHC78CoF+A+90DKhdzhE1fycN/F0P
 LSOPky+49uXLafVk2jzSdF8i/SujlCaLVIr+RXuAH9tW+l3Oc75x+YZEpMnGE0ej2Td8nAjLxSG
 533OpeVXcF4FXBQCmQg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b169f66 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=IppSGYRw90OrKKQOemgA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: cjvCms6oah0DdiT20V5k1IvsLg4X25qz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfXzl4AAuesMyhf
 DDCT0ZdgnY7469XTkiGgqiUvG+HxZNMByJmCGs6JSnEHtfArSfq1e5TGcqc4A0BnFlku7htZ/b9
 YMUXchaRBA/lJJ/T43HQZ9MRua7zK1k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070037

On 12/3/26 8:25 PM, Jeff Roach wrote:
> This adds a device tree for the HP OmniBook X 16-cp1 (board 8F46), a 16"
> laptop with the 12-core Snapdragon X2 Elite (Mahua).
> 
> Tested with Ubuntu's 7.3-based linux-qcom-x1e
> kernel. Everything listed in patch 2 works there, including suspend
> (s2idle).
> 
> Notes:
> - DisplayPort at HBR2 needs "phy: qualcomm: qmp-combo: update DP PHY PLL
>   programming on Glymur" v6 [1] (tested with v5). Without it the stream
>   runs at half rate and the monitor shows no picture. With it, about 1 in
>   4 plug-ins still gives no picture; replugging fixes it.
> - The GPU is enabled as in mahua.dtsi. Tested with the msm driver
>   patch from "drm/msm: Mahua GPU support" [2].
> - Audio needs a topology and UCM config for the "HP-OmniBook-X16" model,
>   which are not upstream yet. The headphone jack (SDCA) is not described.
> 
> This series was written with the help of an AI coding assistant
> (Claude): the device tree started from glymur-hp-elitebook-x-g2q.dts and
> the laptop's ACPI tables. I went through the regulators against the
> ACPI power votes for v3. I reviewed it and tested it on the laptop.
> 
> Earlier bring-up report: [3]
> 
> Changes in v6:
> - Drop the data-lanes override and the mode-switch/orientation-switch
>   deletes from usb_2_qmpphy, plain status = "okay" is enough. Tested:
>   USB-A still runs at 5 Gbps, also after replug and suspend (Konrad)
> - Keep dr_mode = "host" on &usb_2, nothing sets a USB role on the USB-A
>   port (not tested without it)

Could you please test it given the line above you mentioned you have
a way to do so?

Konrad
