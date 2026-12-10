Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892770;
	b=KEb4xSOLu79R8qukSs2mjUS8TW9WveJmMh25VQYftP80Ao9EGTrZwBkV6NxAzHdJcNzI
	 fwJCcfV1DD2BSLEhOcdfJ/N+xiO30/B9Cf5iVvFobJuXy3UsnGgzzGuKcEKcT2AGJAseS
	 sGC88z1jjHt8q9KxX/CqZcCUryzxZBDqamkbWf7fsDSZWtURRx9nMDkKd+uCw8bNlOlDA
	 93JzXtCrODiqffr0lX7GjjRtqKryV/+ri5vfJ4Y/rt/UHZTxDP7VMIrGJtDzWWXNUg0Hh
	 aWH+kaFTAZwH46gKleJeUs8r4B6LXZoEpBxfoIssuNsdughxMUqaMtq0G5KQnMhpPOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
	b=ElkSVZMr5Yb5kCPC/J99Un3h1hJc9qR/UoC7reiBorrJJQvEAd8CMeJaOkmIwrck18lb
	 GmJQbizxbns8mfQlYjfyI4PrroXbDfup4mbaRrDHgkB6jJGR0WJOopFUQQvcquW/5d0io
	 DUwqEr0VCtmfF5vse5ZlAQQOl2EVjcmhx+NjaU5WzhIfgEpmVR+uJR8zU84jdIBPE26AE
	 572Xnr6FKiDFMWgG0ZdYP7soyLNNLhls81MFS+NWbxBoMsmBoBilgpIJfkmh5Ds1qSpUB
	 Vwqvcupe3sYccj9C2clJ3c132PJo9/G5fAJMAJRfMziZhN2O7JAve4fllc1DEsLyoig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThyKWZ3j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eI6hLJbS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAA6606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAA6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThyKWZ3j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eI6hLJbS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J6eE3177979
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:52:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=; b=ThyKWZ3jEqs1WTvn
	eRI4T+zq5qV13pYCFUjqi1HOkrirXZVYCHkta6QSRFmIRNv0KUzvSXuCFUwfrI7X
	a7JoPX6PpUjV2kPN/LyzRUvy8E7EkA4aYnzmhoeRbydbeN27N+uno8/LHM210mLp
	GIP0DNf6lgzrtrGMHPdKLp1lMnQB7SpdygGka/5AZx/+Qupf9CVKxem04YZQahmJ
	u84/fHIus1seWpB5HuYd3YAwnhDMvgq+Hu90xoHtHq+eDigaXi3FeHDUzndzmcl4
	e5WgVtWLuD/LXiNWCAY/UI7lxLDU6c3XNhnxUg4V5Ms5WYQenHO1cqh42FkInyjw
	W0Tasw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gatb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:52:48 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495e11a684so28515785a.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892768; x=1797497568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
        b=eI6hLJbSvJLInGdHsv8BD5iEgKKNFnezDkpZkp+sxJQ1ZydCuthzDYO4n8A3DsMBX/
         MK5X7HtsaX3XlB+CwcGkQlWbuax65SvKY1eZmJCDmthyTxaJBEM4BjVYRt879qqocpaM
         ltwfpW5qK8UXxNqAoj3zYUObNHDYmX9nxMiidwe7G4oM7J0Q1/tOqAGhhDMWLXZjdWKD
         fiy58odxd/C3Zp7s6EEA8DxPetvmNui3kspSPTnDxBQgB/eCx6VpDDkHkw7rcWn6OvwT
         YH5Mkg1K/9pCSBJ5CAGc002cBLK7jMysMfThi3/BUP5WC/bPkGGcqKdadbNAi514s2m2
         Fy1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892768; x=1797497568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
        b=fajn3x5z/yp3oE6WGyvXkN9JjwyYLKvIZC7S1eJr3aFK8fTclZ3MSdOH6+BbzIzvak
         pFCUaEaz9TUmt1Reac+oiMik9tPGWifWkPgxGfObrpKrLirrAIbFncDDSNZNu9F8UXAY
         SrDwkYCyCX8/SBRG5bvOv6+RImVDs5M8dWVb02MQPtzVTTOORrEit341xjcHHzYmRAVs
         B5y8KkonVgy9XSKGZCheD6B7MlG4Kd3gPJngOvfP6e8c0feo73mKVvY4v+ZcEBd6CRmo
         50C5aihnlThuitmFd2PCedqWBNFktytGmgdMmCJPGOXyDauGdY6P8f844XRn/KGK7L1t
         pWVg==
X-Forwarded-Encrypted: i=1; AL+hErHM2zLs/+vx6Mc1Uhf/EpqnQJpGjOaO+SDZwA86d/lRo5kufO8yPstsCrroL29Yw+TZXa7A+jGhyuIj@vger.kernel.org
X-Gm-Message-State: APuU4Z+pKKKOkneh6sO9i4IDeNX9yELMTFGx5tcagMhwOIsykYdToYfm
	J+RpE0BU3etd2kFGarseF21qCz+KzR+fEavLSVBzRKq9SK7uDWyImrQmiQCGYyn72hpsGv4fzVN
	MdbjPdZubugdvYdzFap8/ZOoaNBQcTPSNwzOsO7zFvhGzcnX+rSVl90G6aSbRRHZbLWIHArJu
X-Gm-Gg: AZFdTZeGXCYGsCkDsNKTEZYd5TY3v0q2cn3frihTfAW85J1LrFWyfTw9c3wv526f7d/
	j+4iM5A0t3qPwssbkxD1nSv1wJQgoxMe0hRrja0Lh7PCZLUm27J1zEmZS8DGLeERn3b7oKIvwQa
	3lbSp9/kvfvPOxBR6s1AiOfvzpzrYkfm6c9EYUw02lY/POva/R+QdsXSrWqy/SuZd1PTsqiIFyt
	m63/H/neTBLG+z+XvJxzyUzluanPmtCr6cqjOSQXSv/zwSivxIrGLmeA17crvgtkfCw2Ue15VJd
	jxhRjWguszXjNVU5h2ZW6xn0ULrRyrKgiFpR1zo6zC8fg98gbO7u5hCcpyfhNvVD0qoYrt4JLT4
	Ct30mmVJOxcKJTTTjlAn+K3EPJSHYpZhQ0hSAzNqAEdVMbybOIWzgRlvAhjyN5R2rg9eHrkM=
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr59199861cf.3.1796892767938;
        Thu, 10 Dec 2026 00:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr59199691cf.3.1796892767418;
        Thu, 10 Dec 2026 00:52:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8af8383sm78596766b.3.2026.12.10.00.52.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:52:46 -0800 (PST)
Message-ID: <0f6b71b6-1090-4cac-8884-461ac5e4756b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:52:44 +0100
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
Subject: Re: [PATCH 2/2] pwm: ipq: Add support for IPQ9650
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
 <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a6860 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=OP-ERvgGeWBjVY_k52QA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: INED7srcQI4eyVA8FlwNOzxC-5-qdf0d
X-Proofpoint-ORIG-GUID: INED7srcQI4eyVA8FlwNOzxC-5-qdf0d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfXyNOp2GE37/CR
 BNGUPGVD2wjC15Xg8KkK6vNDDwQev2IOeiVPy3NcLUQhzGiqvknxaIUOlQrACEfNpHbBCwL5ptB
 iWjh22PgFySJhP1YnP74O47Mz5tVjCnZUFdZIIE1SeTkozJsdmysAP8eFQ21uQf9ntLdBUQGXX1
 OGJl1GvnCL/TkUax62kdMvrZR1JKTGnYQZ4bShj7Im4McJW/dGD/GzaVpc9fYhG9F+UKMCvWZk5
 qBopV6eMh7t/kQaAD5HDB1Yfhu1Mtd8ZrxucrPx75bR2XfnTiymCEUNVuDwlNK4S02BEj8IIcvs
 vTKAQMMwlacq4ZObu7whDoPsZiTdIr6XJNmGD7x9YT91X6hokQIU2ICREEblGMZRspEIj0omMUa
 +vhj5EhxxBtlT8XAGhxiM8WLcvwE33FLkHw3n4/jlVSXPlXK0tcWqumrXlYSDFtpg0/f7OgrX/g
 /RB/F9+Ul1xR6vfbmCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX/VzSVC0JshrN
 9Lx9IX3x0bajKwtlRTMVlcd533/CDav3XW1sjfcaSnwLLLMaC8CFi7X7J2TiJVJw3SdH1J+vvKg
 U5VMaM3c3HnL5TK2svQOukEO4NcrjXU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100035

On 12/10/26 5:43 AM, Kathiravan Thirumoorthy wrote:
> IPQ9650 has six PWM channels instead of four. Introduce the device
> data and identify the number of channels based on that.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
