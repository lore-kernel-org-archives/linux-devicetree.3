Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645890;
	b=c+bc/YsAeA7dv7Us1uBDwbiMo4myGX38egJTkSS5YbX4RSCR402wKCJ7Ivcj9Zoqg27m
	 vaJFXlr2CmexN91P61iP8kt9TWByuQn8ARTkTpMC6SMebgkDYVHygytaBIm0GFFaJ32/Y
	 /RZOhmBrLsryuF4Z8xbkdqR/zEVFB0ZRx9LG0NLhurcKEuIdF9cNwtTCZTcfeq8X3dByo
	 zUdC0UrhwB6MQWk6rJJhImfdfQrH3fZtqaLZZBstB+i+pZTkZoMxfPOcpOBoWyFE1PBhu
	 us5vdLS5d+DRK0B9bkpL3ZF6+iJngPRcmCjgBSRkJ3m5VLyDSjS4QZ86YjMhQhzv7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
	b=H9aE6wjzD2q33cHjh/NiqyuC/3H2NbtC0n2NOm0H4I4u2PyU7Zcp008PuGIJdGruP3fx
	 tBkSQk8abLkgbyJtEhbTYOmJYPkgawbMjW1Q5Y5d0pWISAFFEpjI1g5icByIaFstWXOHA
	 qkRhN4pTimdgDrkZwH5m2f0htq4i6lMov26hD7LLOl1v7ax8IRDP0dbazweu1bROcj4fr
	 hV1Z958AnVlC3qzjGP1hd+Pm90OuShovs51bNlWjYO+dwGC2qlogaH6xC7YuqN6ioy7uM
	 2z/FHh9gbWVcC5/SQscKJYDaf2O3r79q67y8FoBcPR8f3eLgXdcPEckVv8lT5sH2GDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJDEbJL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0cliH0c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DAB606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DAB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJDEbJL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0cliH0c
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQQnl3348206
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=; b=eJDEbJL0NE25D+A4
	sApKWYqA0HIMchfBQ/V6yjQkEN6tO9O4piIiSNSjAwDWdcoPRgkpzlqnE1zqfAxA
	qjOjS/zjO+HK1EG+J73lS/XlpeliJHI1VJXe9ciUPY6rGNdcw3PX60vYohgnI346
	9DP2uFh/kgCcoFYJy7eyS6os30iAzAbnJPphX3wbMerbcWUO+U0AiLAQ8gRW5qt+
	ZAf2CtXOlAeziTUngqKLI6OMvi35uKS6ES6bHcfRJ7jZk3WmnDzvtnOYrWDqgIIz
	NDPRfsEmsq+q+10fezbfqDalLn7jg7in9+qdmM5BY9cXfc6+t7lZUeE+U0f1TEFx
	xgvmyg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk57abs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:18:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so6587081cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645886; x=1797250686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
        b=j0cliH0cgR/N1IbAAWjKNbSpZIyjv+93eck1xm6C2BbH5aQ3Ae1DeWZeXKHDUBsTed
         5n8mUFJKY+6EEckIiOPd/DZfIOJxCWbf2M1ESyPnvBJJEr6SDtpquHrGytW5G8qBzKtE
         a5rOEHSStV7MjnvUF/pxLhhZivAgVOk7Zb8g6zpudn96xJ3Lp+iEoXGoO6F01zkGwU36
         tNBcrOQ9WnuTUPJBNSYp0Bqept9xr4GCh+lXW5PGmxq78PUutNsF/QgXih4jB3bzwLm3
         kV1oBeT+vGyOECVnoBzx8k6kUjjNiDVhBUBPENcQ5VaCIsn5MLYA8oxpifHniyTSU5Rs
         WzfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645886; x=1797250686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
        b=XMpbKud5OLudW3IVy6h4IgH8ljfS/08Jwww5xlvAYaZcdUIQbmSZ17kkhmwBWXKseq
         nfehSFE21goc+9tb8L7XDTQQJzQ5Nmhd6QPlEG1egEJBDGmQtxMwTDcQZKawwewpmbge
         ePokIW7EOpPIbXSaQYZ8kGXacDaq1T/FxZ73abhZ4DmPNvNcnF0Hzm89VAjktKMl0AIF
         gvFrxl+oR4a8GoysbO7xsMj1eulilYcYubGjAN3Z2FTZeH8EN+B0bCmBxtN//E2FEEI4
         BKw6Qjjiuc4CiQmE3zTqG6oAnBafWDuHNRtlyGY/KfBeRLUiqsNPXWl2QZUF2GII4LJF
         5Sjw==
X-Forwarded-Encrypted: i=1; AL+hErGKdhWtN1Qa4T60hVaItC3QXawI/741TVhojSVpCz0Awm7p+4nz8XmNCmsMaz5n0a9RDhte3IDTTFkj@vger.kernel.org
X-Gm-Message-State: APuU4Z9QNN53/iqEOThu2tMguUOR8AvGAuuJcv8jTTAFsF/mCeFvK13a
	sHL6M7hWyBi8WrA/zeTP3HmUWXoXXajqy/A59AWz6UijCf2iNZf/5cf9YsW7tXgd4gfYIV/Eo4j
	nSD/MsnwWfjzG2eXnzwz6jben/ovm1xGGl5LTLMvfuyJfVGhD3GTIxO3XIMq2PFOh
X-Gm-Gg: AZFdTZfK6Rf7LEBOCMGGg8cszG4UlNZtRaYFa6pACPrcY4aB3oKTmHsT6GeVEhRQFDW
	8zLeK9JLkdf4J0dRsAUsJycD1jGfwvF7GDVOtW1eid8GISo2F39ZNNc5rf2pnFW28w/CQlHoSfq
	pCQKroZb6E5CjtAPg4kYNGQm6G0xGDgoRumUO1lCGwz+0pBYQjSQ50W0YiADgm2+c4EEw5Y68Ow
	uRBgebYpr39/PQPd5IyzcgNLOQdN53bi8s8lK3GQZugv/kcr0OxzTmxWH3rx9FHGFuyVeKwYsTV
	fScIx37n/xKhS/HPMgUO9H4zSDs3fIzper+VXLSXToBGpYPyM+BHd5ILUqUQcK6QPWVUgzUFbFd
	aR646NFRk/NLUHSHJedKunFjVYpVXucCL9T9rnu6tVjAy7aJhXRxfhRTg+shdEqHDC4HTBQ==
X-Received: by 2002:ac8:6746:0:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e45fdddf3mr120790321cf.1.1796645886313;
        Mon, 07 Dec 2026 04:18:06 -0800 (PST)
X-Received: by 2002:ac8:6746:0:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e45fdddf3mr120789881cf.1.1796645885729;
        Mon, 07 Dec 2026 04:18:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd40sm424697566b.20.2026.12.07.04.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:18:05 -0800 (PST)
Message-ID: <4100c849-7533-4885-a9e1-12360e132dab@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:02 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen
 interrupt flags
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXx1bx0q4rLdWH
 BT7eMzppVFlJXvowi7LPkserqJ74hko+hunBZC6azk8Aop+OYWRCmgitSuMtBzu0bGxYjTU+06X
 w0/WHebi/oIEc8B839Iqfwzf+UrJbuQ=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16a400 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=ZEkBDfZtAAAA:8 a=y7z0p-OAobzuFpQvzpMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-GUID: yOgg1OcZ2-vq5YAirFnVWGNwI-XTaRg2
X-Proofpoint-ORIG-GUID: yOgg1OcZ2-vq5YAirFnVWGNwI-XTaRg2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXyjywsei8+Bpt
 xXsv479goDpXugppq8un66s5PVyjjZf465gJFfvIPuQsNSkE/TKsja1Lr6Yw7lBvJzZH8wgcmdb
 qplf4tsrguRygphEKWWK1rAkOIP6pX/m9TFoCAJTYJvhBthd8Y1LC3Jk+6w98hD9B7rxNDlWuVi
 5S0yjMvjxoQVpOLCvImTbq2nM4MmaEU3tQ6nRp0MG2gVxwC7YqlI6AwrrBl3bJMtcUkpl9ulJcJ
 9e82BzfigC8YLCcznESVqoI1UFx8OoX9ZHutSkTt1pYXtlNvGfQQnAP0QZTtW08XpN/RntqsDOP
 CRB1ycF2HCK6e8SNI7UEh63EMSo5l+xj9/DJcJfl/byIk/khTZA4dcsYZ8hyJLFaVZHgIzOylRp
 B58DuhdRIicovmqFQmFt+uWCH6VxZKLdG8RgoUjpyh1nRhBDNmmxbuK51Alvy/D0mqzVZNExiIm
 w9sboBLBnAMiA80sekA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Interrupt flags 0x2008 looks like some downstream copy-paste, because
> generic GPIOLIB code, used by Qualcomm pin controller drivers, ignores
> flags outside of IRQ_TYPE_SENSE_MASK.  Probably the intention was to
> pass just 0x8, so IRQ_TYPE_LEVEL_LOW.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Hm, other DTs generally set EDGE_FALLING

Konrad
