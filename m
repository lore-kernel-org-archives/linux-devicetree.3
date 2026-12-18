Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601743;
	b=3G/YrIy42dTl5ZGk+zQpBc44qQ7a7sPBKCtIbuIfUlAdpfdv3wiHvnsQy8O1fYpse0VS
	 f6/BASLkah9cAzxbEkWhMjFPO2JQJwoYx8hyQlRLvW4CqoDRcv8NR7evYU4NxjwsfWeBn
	 EY7j7qKs28Xye1+0k9/xh+J37H5+DeTDF4HIv+Fwr2mPkIUgWZQbEZ9jNX9Knw6a6pxFE
	 U5JdYtyFNPHHFY/7t3dRnQ8csxqCz7Me3LeQkF1fHSjWaVCms407KmWCmh+z/6A/TV2Sd
	 LeGtPuCyPPV8WRWZiM5N/7wNfQmVfVhoZVtCpKCGFsBwxnu+08Ghe4sF8wkLw+3mO3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
	b=ZnMA0IuaQOTK2TbfeKgdD3ZojD3ecn9Fr+YAbzR9sSUifgXsviruHY1OtqqEPmsjtI14
	 wGsVXh+zVpZEHJa1wciTKfCxjIVHkgRd/TmpseMjkOoL3d+3e5FdsbT2M1y98uSb1dXOb
	 c1TDK6149EPr0YAmYd0R7chApeNphkXyw3YLOsuoGDHDkv/B/A1p+Yaz33Dso3xEBiLwI
	 arlhoOxjeo8qO9GsUJkGe3edsNc0FzO4to9sdjdoeAyAK8u6Kz4lCOoDTJHnH4ekqGcLi
	 07hELlW4osE393hlQ19JBXLoASa7aDYv3qopaWe4LoK4nrpUy9V08be+fx/OY6Qioqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F0E606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F0E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFQ2303304
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:49:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=; b=eLZtHLaV4IEDdv44
	IWaeTf1Sik5ukKX4iRo318R9dElJVhHtGJJjMN1MiJfqpBmamG8c0fcyknFUZ+Nx
	2GOZsjZNnqQTx/lbAuOgTRxxOO1Bayr4Dxf1evd4QyTdTOaipJCZh0Wq/tKyh+3n
	H45yUZpiBIvp10U2OdForMgKN4K/YhNROKphlY60AWp3bmnvwRwPjo2VY9HR+bqc
	I/Hxqpr6POhpk8EtaCrHoGZLIRYEduVSx0gA2u0ZVosE0sbfyZmvAjRZIzVeWwi/
	Eu3/3KDp6WOSAJrB/S7mZ36rGikcrJ3L97VwSHfUrPBp8D7e+dBu5kjwXXxXjvGs
	yluFcw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e08dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f22dec700so33957241.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601740; x=1798206540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=jHOYPOm0+rfKtYH2Y7QhMo20h63+N7wXGjE/DcvvPDPfQ9kBUZG4D3hszt5WZBIvb4
         NAt42VWTHjv7LEBQZrZxNjUqE4PbhwcuBgTLOP69e6NmMkrJhij1+s1TRXoaUjyGgVa1
         Ib+W/hBpIto3eKv3wNM9+ERVqyl/SHGhrdLOjgmn/oWM81CHvugf/mtB1OiY0OwY+8WG
         24wwtrMqVX3eLgdWS3NOJYMNrRC8EAevoJDZZaKr+NgYcnsU9qXLKBlQRYL6gx2wlwFT
         aNjgnS/9+zFmQ/Of+h0xtvKsKzhb8jwrcS1iUWeN0K7OeByREBX6BP2RskkJfb1+2s/H
         /onQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601740; x=1798206540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=aKgosjO4sBZo0RBYOHc8X9WwX9mWdH88aDmyW/5TTqKEZA+RPOPkSvuJ/KVFHHtn5X
         FsTGy6d0dgma0gnqn/lYNVZoP52QT0WJuiMYdmo9Duh5dkSc3er7MObe/tUv9zoiRSeo
         L55joebcGUwYGSxQjV2IVfZlgcr+tWsIQOrFmPrLodWEB4fefcmNsYcVvMSFdN0MKk/Q
         I1FDHXIuczIRHXE3sHPsmT7hLMmpKZdGA6NRzqPzcvyEoZnnYySfSJ/xG0tBtyEICDC4
         5evKsOuZ2sOVIqHr0a4iqImz41Y8sHOUpD0i86CazKl6nzbnbdhCUUnBQ2nYrrn5wRm2
         hAeQ==
X-Forwarded-Encrypted: i=1; AL+hErFTHCS1+BPyLCOzdJSqlR2CEzTkfiJvOW6rcWLlvwJ8m0bvf3REAkWlBwo2O7/5zYLEkMjCe1ZYP6En@vger.kernel.org
X-Gm-Message-State: AB4q+uEAhJV4kjp829wN5HY4Ewrh0y+nO1CGNOViNYoDP4+s6l+7ZH4p
	9202k69tb3HCjpcKdra4blDAtE7AEUAxOhNZT1oOHWbCqfsFmIoK67MFmPffwoiPuoqhtwgT5P9
	0vdag6zAAT3AIck4CfwYyO0lGnFADFE8sKlrOVFNnTSNbmvk12Wk24NFunKgoQuQb
X-Gm-Gg: AZFdTZe07733ufWFc5V5YhsI/2ehMzD0pPSv4ZBoNiigLHrHzGVUcC5mAUbb61XM/tM
	Hso8ohin4IsFU5Hg2YyJPMXTBYQN19MalQds2+EKjSo7GSz3EjPjw/ExdAD7u38fXfTB4pBdd3f
	4PzOUNI05kbEY13dgFvhHSoRO1nJhJ1WlnYR/5qRqjOxzebuWzzGMvUJ8ZDHRzm4SfacqZ8CJ8N
	lce12phweTBx+jjhOuPfCMpPeEaao9dbgbF8L7t0ICiyB5HtkJLkuI6nU6MJ6uwmC1Qq/ya+rLG
	fc16i4mN7+nb3NaqSV0LzqElZ/xdXxWVQtGEcKzOBnLVAa42QyHt4yaRL+2rsDcH6MOldIiMRdj
	cRZgBE4jSpxJhTBKGbDupsJMQXF69f2Wx28AqTaDkfmRKAzdpLANQDtM+oJvx5GpvFyWJvdLl7V
	a3JfNBzw==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794578e0c.1.1797601740439;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794567e0c.1.1797601740001;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm264460466b.25.2026.12.18.05.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:48:59 -0800 (PST)
Message-ID: <6d04d81d-55ea-4493-92fc-c100218d8cbf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:48:57 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <erikas99876@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Erikas Bitovtas <xerikasxx@gmail.com>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
 <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b2539cd cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFhkZguAiDnkHdPgFZwA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: FRFtouvMWOQp3RoqK8P3IuCUfdTo6CWq
X-Proofpoint-ORIG-GUID: FRFtouvMWOQp3RoqK8P3IuCUfdTo6CWq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX7vlR/6GuJbpz
 8S6OZDgqGH3LtXrdiTnciMJs/4/yeyukNYRmWFJKBO1lNzqYCFf+hgw2AYhVAEjMw7j48DxnrWJ
 DR/ymkv4Re7uzOGL/EqncmIZO2wH2Sl2t9MVcR3LeXheEmgmCGJ02m5ti4PgMii/gJ1ThUC6fUY
 NX1nT0dLsxXKCzvP0sTlv0OCCGVXnllkAVoTZbaQzXmq+5ZKgIQzV38Yhb9xw+tiyQh7+tGrc0L
 Lc2Gc/6lF0HegGFuDbD3GzfJ2SeOLABTUEg6K8YUGeaQ2I0T+4trRDhMLO025x8niTs31hwPgdb
 L6z42kVkBSZslbeYAfHnouZyBEv8plZVZirEF9tv5eDi2Wr0LOldOuFUL7hOsk/7FbWTZ2oxboz
 dM/1UyDgwXtnshZA+R1Fmihpqrknaoek/KwflwiVwnWrdxG5Yvo2LxbVyOhr6ri9XHwQ9oDLekd
 v7jSunrSC2S4lir/sKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX//ao/FFax1ev
 3iNYE9t4u9tGKJ8AVxL8ON2SxEQ8EyOIp8CQ0qOXlTE39PKtniwK72VFJ/MzT1H0HstWGd9JiKo
 C0FINlHWMq+CQv1h9Tbk3Pgnzf+PV9Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180054

On 12/18/26 2:40 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {

My clanker only found this now - there's a double-space


otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
