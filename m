Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333488;
	b=B/U/EOu2rZ80qsXvZiRneBbbZY1e3Wd2j39nJQoTkO2TLa/8ZydAQx9mw0pW2Go6UHrZ
	 7kHqwtNpJWhpmd3M8lukuiSm6MwUxVJOeH1ozVLMDwUaHAgi4lbn0sVXFcC16VTEsDiAM
	 Ii5wkmEdHY8V2ZpAD3YBqSQ1JNs7NQgaFukbh8rYFDOlRMm77ukgx5h8wYz2/1UxER/qZ
	 MylLKxurw63oD2j+gf8NvepDEph72ReACbFilD03H1yEjal0OJE7VuLYe+QfRhpWf5ec4
	 HQdPP3VhSvC6y6Xf3fhOWxLuyAUgWjWdwXh5G40TgWNdfLnbB/HSkLeuKvrRhdT6V9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
	b=QCR8XQTEbJYC4oXflgJZVDeHGfbb2BXx6z1cMjHJHn9qQ7IhK3t29BFAJc5duz5lQjH3
	 U+iS0IxDJkkiM2ytlA9UbUa+cxB30cGpEGFiyf8LNDjcJ6bkiQMaKhj2IIS/VHXtfmpUS
	 dRO6BOmG4h5q6nMdg1SGKhVA0/k3yiQhrXC7R49DFqLWPd1qqcLEd0KHUcBUVUUsTz9TB
	 co5aPOeChJqcjdCkGadLXZB9/HLjhL89HVZbgWgz8rNi14eGOuJO1WmRMhsAqUqSXE9bN
	 K44kKhmOSR98VjbcQFu3EPkMp/n8duppnX8T69TJ1MNGlbY28IulqQY7/Tg5mGhxEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvSgnLvY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eavUuIbq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04298606A686
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04298606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvSgnLvY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eavUuIbq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcgXM4029508
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=; b=NvSgnLvY1LQ/QC1s
	QrIOEdbtQAu+aDnRX39pCae8+JocWmU1A8FOgr2L/2wsARfXd2OrKrY8PN81RI/d
	l1TVIxtAKNCy5vKXf6rpwTzRSPf4NmIhkrQbkvne7b8A4z+mEIwbGMUcMZ4cwSkb
	ofYw1qjwBKv9oGK5X9qao5N/z3pIFfGXSpiB8Sj8jSDAo3QbSEN19gj19pzncBku
	Pxl7tN5/gfvdKz8btU/UilqiB2ZjnO5qWqfGbw1x8349LmuMHrKXYry8u7NrYM/O
	fSu28P6ANZiWYR7eQ2+4DHje3FPRHM+uOL9OkNDB4xu104HlB4CR7Bj00Tsi7jJh
	te4qkg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09fpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8072fc6so531511cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333485; x=1797938285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
        b=eavUuIbqM8rxtxXBoduOiOxPqVqTsXaY3X51UbeSY7jpLqy5WYAe2TYy8cxLKhLXKH
         Zpt0tx1w+DnVhc6MpqhojCPQdcIcA8nveIq0Gao5R1SX2gH+xSbCECC5cvrIsrYPs5Iz
         XP4IckDIBIRNgw7t1ykYUXOsnqo3yIVbPzEmNR0d6wt/eKr+/yC/jsJSjR32ZKftlBJ6
         A++szpoqI3Xs2JO5KmiyaYqDEBsdUc1McvZQLHDRLjStPIpMCdXgivFs7226tkMcm4cR
         T1l7gSpq6aktfLNniyti/hDSHOXDTSE2FAJiX8yhGNSCIZ3QYUmNwqtXo0S3qli02H3C
         eiOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333485; x=1797938285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
        b=gPlsNhChXIovH5ja7q7KWv1dWOQi0iYIa9KxCnIZSIJK5oWOZnjg1ooGKN68gaXRXy
         N+8N+d98If+At6cgxMBQnTEnBtI0MuDC9qAVKX4aZo5jG0YhAnRbrX1DRGavNQww24Ov
         AE/BHuYcsBxMd72vqMJwUMzpFq1qDhamg7n6drvgGRYd3Yi2rclPOaaV4ltAoSSElKu4
         m44imAHk0Y1ZouV8KdlE4jvSxW/BbU6YgkbNLfzkUtHH6Y4alkGVnCUXISVvakun+2ge
         qv/an91p9X8CH69QNtZtvGSf5XaI1dZ+FWsk2t+CsWxnouPZsYc5UOotFGzoXS+7WJ2Y
         Y5Wg==
X-Forwarded-Encrypted: i=1; AL+hErFsb9XC7iByD56xixynFDr2pwzeZdWGWEi06ICoahB/ofiYuZz333hE8XPlpnIcDBkEcA90/HGzjV3T@vger.kernel.org
X-Gm-Message-State: AB4q+uGH/byAZeS8ACoCy7a1YPowkorEmHicV2ZrDOxg6OdnPcQgFGaN
	kCSYbUZ0e9MqGPtFVxK3YwCYHvNctv9w86oCJFfdBuAVS1uCGvtfV1b7mFAkOKa0Qu9am0SBZ/I
	autyEA6yihOOMdbVc2RZsbnZnGWie7yIfmdgGbUizxRnTY6jNpRvLb9cyS/9p/pnG
X-Gm-Gg: AZFdTZevUKjymbYcfpo3AfCPDp4BINTdvR3kF9pXWtTYMa1z+rjcbtb4h+BSNM26r3r
	7LJQ1ZxbLizrGDQvlpiYC1ZEDoiI7yF4KLuZ5Zm2QiGNR5zkiQmfBIc2tOJKnd5/HmPiGYbXXlh
	NdnsAjnCIrb/PymFjMwwx4B16H64BNQ3cjxO6rjt9qq+aVkPlgegnApfN24dmjjkVI0ujGbefuO
	lHg+41kVcF4JRIz9UfY4Xk3b50G9elhMBxGjvciUkk8hq0vwobWiQqSelbHQ6Y/fUYlMVL4t6m0
	0N9MpVugnIv8ibQ4W5T5f916ZWUFx8Ylgg+gvSQeEcuLB6exXOZPief1Fe7ATDpYlTb/03J798k
	HFlInJjJwpkyjhDIu0J9/DuX2KobtfA47JBaXNZFOlsIVmNkXmmYMJwWI7p4N/SjIiIrnnWM=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr229418091cf.4.1797333485157;
        Tue, 15 Dec 2026 03:18:05 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr229417571cf.4.1797333484434;
        Tue, 15 Dec 2026 03:18:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3616sm46005666b.70.2026.12.15.03.18.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:18:03 -0800 (PST)
Message-ID: <8cf2e384-966e-4f41-adba-e6b139f2e844@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:18:01 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm845-oneplus: Enable front and
 back camera
To: david@ixit.cz, Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
References: <20261123-op6-upstream-cameras-v1-0-234fb3b7bb18@ixit.cz>
 <20261123-op6-upstream-cameras-v1-3-234fb3b7bb18@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-op6-upstream-cameras-v1-3-234fb3b7bb18@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX6canV3gRq/sc
 sehNgGF3ElsetUCPg7JUDkyDbtACF/dh5pt0tY7jA2TewQxfd0P/WzrmcQYHaQDYyumTucGOrWy
 NEOMlKS07FiTAYIPiDLDbmtEsTBrgE46reGZRQxgfm+AIw7FqIz4E+Ke/u2GzvdI403GankxYfA
 cnrOjwYjH4adek5t+l8Ux0twrlPq7K47XIHgBfh3uxoDMzTHTdYtpJz64SrgtNPrsSzc/kM0Vgw
 uCQDTvoJ7hqgI8azeVhKvCTtJOQ+I5CmPg1s1ifYygujNtZ2YKFPrUi1o70khgs6FTWP7otAGGG
 9LbYRNBpyb4+UdKKH22OIItdp8BMZ7O8rwhb7V1z4X9p9WBfpblpy3wTkH6I08ZhdTW/9kv3wsu
 EhCD+mAaHJRKHijq/h9SuqPj5umtS1TiHfHjk0b8z/5SdxV6lknmgVF9R2NwHLixfho2M/nFNJs
 V18I1gZUh3+BaJIWN4g==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2121ee cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=nU1nsLnw8eifB2lBIkoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX4pSX/f1HQ6NY
 zh2dXygZxDFt5ayUIGdJSjkDoPAP2/3HeNCfU0ksOU1dedHqyKONubbyYdabqvbsA37Z/OIEzl1
 SlLDzrgDwQHCqw1S6JG13rz3WqxKqV4=
X-Proofpoint-ORIG-GUID: 03uxoZ-ct6KYFMUPszSt2JceRH-GuXj_
X-Proofpoint-GUID: 03uxoZ-ct6KYFMUPszSt2JceRH-GuXj_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 11/23/26 2:21 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> OnePlus 6 and 6T now support one back and front camera using generic MIPI
> CCS driver.
> 
>  - Sony IMX376k (rear)
>  - Sony IMX371 (front)
> 
> Based on work of Robert Oscilowski.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]

> +		cam_vio_1p8:

Please don't add additional unnecessary labels

[...]


> +	ports {
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		port@1 {
> +			reg = <1>;
> +			csiphy1_ep: endpoint {

Add a \n before each subnode, please


> +	sub_cam_default: sub-cam-default-state {
> +		rst-pins {
> +			pins = "gpio23";
> +			function = "gpio";
> +			bias-disable;
> +			drive-strength = <2>;

All other TLMM subnodes put drive-strength before bias, please
follow that

Konrad
