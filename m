Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414275;
	b=tAs6O8StaugguqEJDswZGIhJF5K+A8NwvS10xCORAHtLOUgV9Hr24s3nV6hqyGmYidmf
	 xcaMaoFVx0mdiiLHI4g6ihiYN/2/t43tYUb+SzWlkIijpg/WB5mFWRYHcJXPVHpuwsZbx
	 qnyd3K9IaUy+08/iRmFx0kyPCUZJyhOTQP197utiZWmst2WITW9UAgAR/a0+4bm4VW86T
	 8HO2eop4eWt7kBZsyJBMUG/+JbuHIJlNwX8U6fN9Dvw7ja7gTtPZB81T32ham0LUQrQem
	 3xr1p/zxK/00Df2dFdpFqQ/xcahsSDjk7f6ceKOLTjLGSXjnkIOZmgiSao7m1r/P8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
	b=0m4DRcKhoAgtVybMBCXWezhOquKvq3I48EzF+p1Q/oyQCNGwG7jU9+VP9NQIy3/KTs1T
	 SY5U95A2jGLnstFA/y2PIHey4XB7Onub3zsEExDD6kX+s074pabgvq1Zyt0LaapptaZq9
	 rUrkHvtaY6TqeT+0ayCWll4fvyuX8QISHBfj9JOt2vjx6gemfl4+0tU3NSPoxGzJF0Lbh
	 8LUaZKPp33Vh7M/HxpAWw21gPiMNeF5cwj4If6r7aWd9uist4Gc2mQZGPqXFA7RnCjjrd
	 EX+RycUeokys4LolXY4m23NZ4YcN6azNX84MoNZJWBgBHPzbhANOU1r6QvpdfXuNECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV8YrMxq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THQ1lxwe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B7606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0B7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV8YrMxq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THQ1lxwe
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLSB3034867
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=; b=kV8YrMxqrNEW9j/w
	7Tmyuuy0dguXBigatNBmaz3KGptrx87cOwU8nVHJ2C8YTpgV5S+rMgs1Og515O7N
	8/4H5Nrcf6NWz2S9z2NT7DdOBeWAnINZih0zQjFjJBZ/qVohidOMsofYW2LZvchA
	tjjMlXe7NVOsK2YGBwN1fB5Z1KYF8V++a/y241a9Umqac+F6A9B9Rif1xiWV7opg
	bqh0/YMJU37hU9fY+tqyodyTwf6YRTUil53TMXHMHs4nHLc2MzbWj/xxq03Eyg67
	ejHYlojyTqPPUd7NSYn2UNh9Ex/lt5epbu0CiaYTZwL1rA0pyzGvAY4J9KaTVbsf
	A9FS4g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t6jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:44:33 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so3243121cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414273; x=1798019073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
        b=THQ1lxwe8HDH+nLQrSpjZcncekybKf4I6vTVFwMx6TGaoPDySS4DJr3KYxkXgt3dyZ
         HpnSKm1qaf3MyB98T3lK20cL+Ay8XIYPTSuQU4zylLvGxq72qGne9j2jSE4vVqUnbfra
         nKpj4MWQpzqm1a3e540uhfF6ziyoCfeBMrAWDNqjvoX6mKLHtMpbTCGs4ke/TyvGISfN
         M1NqSZKbvuSU4Y7ZcdtV/Bk1vDay0ID7KTqEZ2V5Q86+Yi5OfnxMZzkN7LzEc2H4aHZ2
         2rRbz1K4SJkAfBp2e2eE0GAUPP5gWhTuKGdU1rsnLlVI9vKFszV4QPEVEpIKNqEGgDZw
         KdPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414273; x=1798019073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
        b=q7cUwRbF7FueDHP5Erg9RHYhYBSOtTC8C8ZP6QQTclE4L4IDMzKu3PVjdvf7Ui9jyO
         1KF00LeVkWvfW32Z9Gph6B+P+3puyfXRCn7eaCrBwgZxm2pw5YQ38TGCxMUK9lWhPgRO
         /gWbg1KGofctqkf/U9C6xU+Mlq+OW39jvUyTmMpwitE2zlQ1/mT6EwBNZXicP+6+BLmd
         7vssJJNweZDRjVGZ4xFLcqbfXAwtZiQRROeL4KilpvUvGwzFaqu538zr0gMQQYKBYDZ/
         FlSe8KaRrhzlHPS7K5SlDGpB/NuQtz/mUX2kg331qpNSFF6R3XERw/jRX07Cgx3mzwpO
         lCFw==
X-Forwarded-Encrypted: i=1; AL+hErGrJSfCNBiw7wEyDLlMHsrSYBsuyCFZv1feroC1ciGDTcHbHsWVaX+JYP4TjeozNQml1VpOJgiTtvZd@vger.kernel.org
X-Gm-Message-State: AB4q+uEkKwNQfN9EmZiGHhqUArscCRPAtJQQxvxcL2OjnEfBRRrogKYa
	APUMCyV9w4a+ni/XN8XlaUpEn2a/1nDBkP0WXLLcFROvvLuJ0qiobx0xZDmils8x+BrHlxid7pT
	M+H+bAF9xld8NIUMPZWuLwX90x0roXabMY7NSBH+3TllAWrESJpTHkrdzxPQQNIg2JF/p0Z8r
X-Gm-Gg: AZFdTZe4dBtxifdANX+XGA4ocZ1AFDOu1zIv5urmstMMR5B3VlvpwyKOwRC/+TFSh4N
	4zOYPKVIYu4lR9g+Y+SMmflCM9sYCbga/SakhxKnHC5CcyS/ItcJ6aaif2P6GpfXsfdqkxLLvKT
	uNRRVQBykFm/QwtfEJQ9qLQRw3mv53FkjQr6C6VucGr/ena2S8WcVMBQMGSnQVKkygbYyIM8IJE
	DvsyitDuRHeVCw16OsYIBEdxUfRybVmGwTC7y0VIv8IQmAIjq1LjI8hpGa6tCsOUlZsV4jGt0vj
	+KXQbFCb8nuWbbUU/nKkt45yLLcyN0XB2C2kGfSAU58qMZjYjGLH3sJBbhKPj7BkPTnncyd8NVt
	OY74yzJyy63xRKoJmxMa1iQUyGJVQKOgu2chNnLbdouw9zFGne/jCxJQ/zOFrNSBK/Aj56N3JfG
	CbUMt3MA==
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr41569141cf.3.1797414272482;
        Wed, 16 Dec 2026 01:44:32 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr41568651cf.3.1797414271854;
        Wed, 16 Dec 2026 01:44:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm62114466b.83.2026.12.16.01.44.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:44:31 -0800 (PST)
Message-ID: <a16f0875-101a-4aed-a2ca-f5f2a946b581@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:44:28 +0100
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
Subject: Re: [PATCH v3 15/18] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX36N8pefNm4Yn
 epiceDfdMu9isflYnDGyY+F1EUlO93GTGZ0XsMWwY7LnuUGn2fS3vEgeDsa6TRLvsOVbGYyu9X9
 RPHfHux9T2ogFyl4yaYt2TxgaXn8pE3tpCSutIISLmFrbRfTq4+DkJ9S7qLvPLTkRhNk1nPv4HP
 yE4eyi51JdTSz/srFL6SPTD+zji47zoh4ybSFoGcqpf4rUBySnZBg/NVApb38SsrEsVpLbpiwwl
 XBrOB/Q5U0Z3ZqZ3q9leupRzHwNOW1DCedInxkZCotCD7zYNTdIlN+7yc/NHgZZVPH8d/ZEEICr
 5LA/1W8JYmoXWhwuMYwpKqrsuubzKevLUSllIrnicZql5TLMmuM4YD9UISA3bfYp7csILx4ZScM
 JKsu97eDjkUzRCs8y6a8XHnZdJzWa8F9yBX1Z6UpNZzISxq9aGtw28K63sAjSw4lb07aPnTEnk2
 g3r2AXvOac/y/bxhyOQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b225d81 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EehIigDJrDMNvI0xGrAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX1VQ4Dh8QQwPW
 ZY/hfnEQBjtrKJoM5kSDShyVzl/B8lEExoMRGK9aHUA5qIFqI7pUXghWlvhfAyXp36apQO2cdKZ
 I2dzmoghlEC7/p1ObPeiv2BYePb2suw=
X-Proofpoint-ORIG-GUID: qb-8VwE0kxxwsZUFzP0cv3FDPdDhi2MF
X-Proofpoint-GUID: qb-8VwE0kxxwsZUFzP0cv3FDPdDhi2MF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
> 1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
> never enables them, so the PHYs only work while some other user keeps
> these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.
> 
> Get the supplies for the MSM8974 PHYs and enable them, with their
> loads, together with the PHY clocks. IPQ806x has no software-controlled
> PHY rails and is not affected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
