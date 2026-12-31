Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722361;
	b=pulxgyYkSw4IbpO2u1VhHCFepBcFnEtk8rhx9YvQ86L5kr3vIKit9f/Ql28bz4kkjn8Q
	 gmk+22uM+cHVvIb8Kq8XdslvumzoN5bZU3UF3n63PGwC/56EV4wAciqAqC5ZqCxcm8+9h
	 ib30nH4YEQBQBYNq4XRKtrc9jtwnWGunu5gDWKjUO4XxtOQjTafEBgWpt1FoTWSaxXFmu
	 EjNc9Ve9DSKD85GHS8Satcryh7KjnFqvzjcVUovEecIdWEwrBaM24ekyYMEhwwpGtpf/4
	 8GVhecdvtGI+ZzC9cbq7fO19ktv4Il9OLMJF4VCDIGKKeJG6GsONelYJ7Ui54H9r6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
	b=GGp/r+RnZ6bySPOXkHJENQmd+A1/6rnicbywFjqf/F2UEPqPD/MZbJrGk6MDKpSYS+AA
	 p4u0mBC8j/zMjgA9218QvHNXMa6B7tszPCSke7bwux+bTSFxKdfj/AuBik+rUFX0SJ55+
	 l9p1Kj0Z4OvqWS280yY7PmJLmcglM9ju3LqtbwPR2BGB3FpKwuYUTM6Ukmq53Xf68UemD
	 bE53wkL6VKODMlA6dq2gob3Vc8IULMEbKOOTQAd7wwsqI9m2UcYBWguMpchBXZ+Q7pjyi
	 3FqOzaXfn3EWEFEG74Kmh+wvuoCmAjdhIPGM8eNtpvmZIOWFZMzdeOFZUWu93o6AXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6+G6uxN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88B4606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88B4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6+G6uxN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfq1Q3021224
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=; b=W9z3t8vzjYz82hLG
	Fwj/iyOgjA7JItay3xwP5l2eaRJTyaHUnExZCYB2QVRaWTleLSZP5u8ZPvIPpLlE
	UXa+uh3/cKX22darMhrW1ry7LHXdUgQ6MWG+OnzOv5rFvIGv13RhZOzO/LOSAALZ
	hUVXRhELwIyks181gNNtbbTKodyXXjl0b4Y0swisT65TrThsD8iAwE3YzC5nlp+j
	vZB6ygE+J8IxGctRh1xS8KJ5StP2gV1r4PZLZCaz9HejwlN/qAJ+m3PNk0gQWkyE
	ogeiLLsPagaNbzAJrDTyo8A71H5QboWbmNnwXbTxTjJM4MT73wAMtKv6EyQQLcGy
	zU17pw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqsggg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso6379030b3a.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 05:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798722359; x=1799327159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=j6+G6uxNuRrDE0T7eXnAq8uMM73a7O3kdYtCiSKqSkkSDgrGmveEPeaj5tnwQ5T4Pu
         VtoFYdDtbeVcAA1//srw583CnCZnWtMvmdigbY9qz6xcqzi5KsYD16GhcS6rv7XfDBlw
         GfsT8O6oyWWMmuVDWGCA2byuJ7meSHFlnsTicWKNKWSPZw292nBa816pHnacAGh+fITL
         v66UUJ/WypJMWpPrYGCkHjCa2UfVa4/CHBfRlfUSnPNJgqp3PfGocwh6W5yRSSMUHszr
         WLuJVTWv55I/rpjh5xdENOOSu8ofZ5SPMHJkRztR4uHVVOYbdlXO5oZ/EPmH3ZJAOQKb
         PQrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722359; x=1799327159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=mknbnXOcPdLC6UNWelQLba+SK8ZC39uSKM5a/PXTJ5KjGWaSW/hDtIAm7/h0DRQ+h5
         HRnNS+Y7dyVXLOTcANmAUIcBAU3mAUw5qwRJ5/f/0osmdqPjM981ZywB7/daq0PSf6tI
         fea6gypE8/jWBhztskXlv//VlyrqsyfzA2YAaYqOibA4mZfMnWps9wNZIBWIQSaP2/Q1
         9BW1Yw1MS1S2Mip4Z1j6CoX8g1XdlOdg4eO1vNx1svUnSRSLBuT1xbrTE5dX5SZrcsfc
         1iK2gC40I74poFxb25p4oR8yPpn3Dika/8ASLGJLYB5uN+/+3PRTcHCkVh/1mlHsmNaF
         74qA==
X-Gm-Message-State: AB4q+uHZAVJl+AOqDbocfucMamgfHkuV4AdAakomGa15nwi1M8VNqwhr
	k/s927CWtsLb2G6vLyxcUlF6V/+YlU5EQInFE943yPMxRfHkXPBGT6L6OQ5h3rVcRfm4MEaudLs
	dPw7I/ukevH5YWnIgOlDHsg/wzR9V8u2Kow153M/HT5o9o0B/0/Kr9bOmIaUcfZnW
X-Gm-Gg: AZFdTZemhkgifwGm+OPUaEsm9Svs7NSIDbiFT8FrrleXzsIaIwyb/V1Nm2mKfKaC63/
	AGLFcn6b8iVYbii2+tV2FJ/BiO+H785elQNfu5uup7lzFh2QDyt/+YEOPSLIiPLsHMet3vWKJ+a
	N5mUN7Xt7OgVTfocQe/ID5aHVs4yqFwCuWvDusM6rL2W/RDNZxj/jyLxxi1/Bmw//rC81h+U1NV
	lVxOZSdCaAb3mTyGW50h3kFjX0AEt6+qf0IrVDWFs22dxfH0EBiOUzzNMmINHSV7Oa8iHVF3teh
	6V+8h7S3WN2Gr4v8KmGFAjup04EdFODDOW6FozChkG3mZ1JfZeym35SUj8+MYswSM/5CxUABFXB
	9l3qKb4N5RPPzLLXfZhO9hYAEsSnkrQ6ZANNA/tUGbxvHhOvsB4EEtz/ncNqDxD9ZMwEUAJ6+YG
	ZReiCI6Rc7Jsj1j7eBicJqbt5BCGP4EWqCCj8msbB1wQhoNbmBQ2bzajPh3Z0XdYHuJG5bNw==
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068648b3a.45.1798722359442;
        Thu, 31 Dec 2026 05:05:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068632b3a.45.1798722358933;
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm27298289b3a.43.2026.12.31.05.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Message-ID: <359ae927-5b74-41af-bdac-61a8fc1e489a@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:35:52 +0530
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
Subject: Re: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
 <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: uCdR4GzVe1zWE4ipcoIRjNJRaOQ6ku8S
X-Proofpoint-ORIG-GUID: uCdR4GzVe1zWE4ipcoIRjNJRaOQ6ku8S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX+0MUuyuDHrSA
 N0W2PKn3K9I5fg5Yw/YqYau+nHz2J6bD2u6F8Hd9KuUEZCO7Eu6w8uqh6U8pYxtq0S0rLQ/7Gaw
 hTEvWnIUS3quudwkj7JGca5+bZfLCpU=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b365338 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=0_mLQttnLq-U1Ce7aO8A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX7UCecHRwYSdM
 O4Yl/hGx4crfHpboU/lpkgCofjgLT7IvNzmoT+KEhxG24rVklsYvn5/bDArwFWS9W1H1zLxAq+F
 CTxn/pzUKfPjmxKN0GLuBZZRu4Omw7tp9yZysiMvlgFWGsS2cp05Bnk5bBydTJhGAY1F7p7AhT6
 X4DcJYxQxuoRThxpbGFp+XvlGNaj2I7ZiLGgVysVtEHKfSUWLnm5iCO1RJrkNYQk8APq9+SYit5
 LbTZnZtylTBPF2dCZbDcl0grejY1H3u22y4iUly/Te7RmmG9rNGVlU0KYShPF4OdxyrynPoeJns
 NyNQmTa+vE1YqvrW7cVT7hkZ6enj1IXNfJ11LZRS7OGbHS963PioOFcuo/1Zp8Hvr7bMYwe0AHq
 vWFac0zZgZgFXKn2EpTrPkt/cEVAUv/hYOVJ9oXuFx+0MnjwW/xCw5v69hmjwR+m5hGXxhlIjSs
 /adnMYUfH91EO1xL48g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310052


On 12/31/2026 4:04 PM, Krzysztof Kozlowski wrote:
> lemans or Lemans? SoC? Please write consistent text.

Agreed, same issue as the other patch lowercase "lemans" is
correct, will keep it consistent.

> Additional or simply missing? Then fixes tag....

Missing, not additional. The TCSR range was undersized from the
start, not extended for new functionality. Traced it back to the
commit that originally added this node:

Fixes: 1a82fbfc87fd ("arm64: dts: qcom: sa8775p: Add TCSR halt
register space")

The same under-sizing exists on monaco (patch 7/8), originating
from the initial platform commit:

Fixes: 7be190e4bdd2 ("arm64: dts: qcom: add QCS8300 platform")

Thank you for review.

Best regards,
Ram

