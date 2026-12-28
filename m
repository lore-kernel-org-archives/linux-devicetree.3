Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451320;
	b=DYtkaojZ5dOhVIbRVMRBuc0UKjoc9pmqU3nZS4pork+KSgvYeD2uJvJ8TBk8tHC2XeZz
	 xGOzWrYVNIIZNdNt2BJRcsb0f9g0F3XNTw2/6MyDmEx84G3mx7AZTvaJy8HiRpjQ+UQy5
	 1tvsUrRonba+IC/OIWZycaKM+iN53DZSGWerjP2aetIQU/1E9S4AZJsksTmJiyDpMMrBe
	 +9HQGjcR54y5co2URcbbFPTv805T/xXOEAEPjQdmKXl/xmTHglg3Yj1A6LsCOIirD1p6V
	 iysLXJTIDUXJ4nB0KQSrJigWT0YN2qD991qFJxUzqk92Wd/T9wQtWF7KjfYGxKi6hCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
	b=nzq3CTsbS5iuufWUDdg1407xw8OeytuM79vKdNXsxDrCDX1AkP+2dDU55j5b1Oso7Ego
	 +dXm+Rfns9KFBYPOhpHmIMhUJ9O4qgSECmgSoxQdE5iuYKFmUCdPEKZZUVfycGBl7/LQn
	 SuHqUZavycRG6JK0O/+Ni1Z1nG7dL2UtqP4YLBQ8ylrhE445vpDUqFrU0yAObWAq2SHdW
	 Fs2qvBWKv868n8JEpw4bg0RpKX5u3kmWpo17l8vS6yDbG+LmY61R4yKA8WFCUuf64UU/b
	 7VbNMLvnXIh18SLNOaT7K6nr0Bt1GXAteNiQWqCwwZ7YotwVH6nOO+XzEJIVU6CgPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K4njb/Yq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D732C606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D732C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4njb/Yq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p6l21537743
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=; b=K4njb/YqMAjHoacf
	5um0DxowHXnKjHv7Kat7KA+1Xvw+NLAWwv8sWrSyH9N3SC4E/DtjByHDmXV9T+o8
	4LPS+WQR+Q+xT/bwd/6OYGS/abQ3ywS9RuLddDGyN64VX2vvljGEmarZZU1kZIao
	s8NFaRLlbfaQ7SHjYAnz7ESZrnuPTwPedT90aCHYJnW2hS78jGcUFiAaN/z0q5Zx
	CRYfsxOt+Ru4xHFO7oOZb3zlP9OW8ug4OLfgSuorGsaZNaZozrtuo8QMPS7lESOk
	PRb7Wj285dzQOvup93MIDon3VPpILnZticn9TpMsncgo6FlBE5zMs3haX+rXvOYl
	NPe5Jw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vn5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso4232335a91.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451318; x=1799056118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=j+lpEk5lsLx4bhAQvAuLsp6ozBXkwwwNPmByYioDdcV0LvRsAMsKMQbGCNW2+mRwk3
         X8l99PD1LS13+dzVbFYmcbnY3gV82MISOCSweRZWaDifFn7wz80TA9M7Hwc2QP7z8Aaz
         iq2VxMwMrseixdZH+d7WkmOQ9HW0irUuNHJDzKauhe2v+7OEwSQTJsCBLu5eSMCHzahO
         11f2NZyImifYqgfjhDc4rF2XHSroGAW2MDx+CmV5cAH5DuMhQBiYSL86ziQaf4DbnjgI
         VmznJ2hveI5NMZyVDy3L/DvlZMFvnqz2NiU8daYbCZXjRMD3v7k07Rp5VGEmnJIUx6T/
         NJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451318; x=1799056118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=VnSKkC6qJOfTlHo3hYjSGyA/9bIf9R1R+UzprTc49Bl8FkFcxreMQLAi7R424hXooC
         a5J+w2c4C8NSKGyFbPcPnokoZ9fSXYkb3sw1qU/kAkbv7QYIbEiFcWvCk4xYr8Qc9CTt
         0XVjwpAc+TrIbUlp99e6+DNXcGXn67NyR/7YXTCP2Iwfl43y6GlYDxWBmsZpfk27oXoh
         fLRczXdNDDB+asmXD/a9i79YpbKIwR4DopU8LO5Jxou30dZE/qeIIQ8x2aNN0pQ1s6cC
         52eXpfpeUGVsQa8ZLG0t1PxrhPe7X0e05OIPz/5uQGK260yWZJx+RWcdTucZGihBW9PY
         4h+A==
X-Forwarded-Encrypted: i=1; AL+hErFHnhSF1IfxdnjYb19MndI9eefRL9QdKIgt+UrrK7969C9KA7inOotVtl2oYnSEmn8ipQjdq4cED+Cp@vger.kernel.org
X-Gm-Message-State: AB4q+uG/WEnnthkeCZETh3X8y7qDVYE1IcCbTk8H7g3ypV2ovufRH6aO
	JvMt8Ob3uTLluAGf7FKVg68pt/NG72wFCve2LFdHNO/L0klg51WM0tpyrtQBXlFuxNYAXgpCULk
	hmcH18X59PMT1crJrGmksfv3pJvxGLNb8vRu85xtniwPPolS4yV1vGlmVBJy7E1qT
X-Gm-Gg: AZFdTZd1rKmw5JXuUdbV5zeVQepuc5gtBSLu2pi4jj/1PlxCitvadxweiHlcFbEA7cy
	8DMNjNTp+ZB8K8lsMu6+ao5txsovbzuyCQc9ZmFINoh3VRSsj3n7A4FJOWMhLfWkDL1xkGenkch
	m+RzKzS7jRfa4L83ogFAY1nsszUoOvtPgAX4CRkv0gXZmK9+7lIHcEE+bQnJ6aGPaAaVEPubaxP
	US6Id0ub/L6yy2r1dpSl2IvFmks/hQiGqZjuIZFM7KYM75lLmP4yZny/NY8FO4754aI9qv1/h6O
	zUNvSL2t2NfbuUP9kgkWVusUHgUrBQftQ64ObEZzDMMPjc9PqrVDyz5+TtLqhVGuX//lpWqzO8m
	3V5p5WYeGov5FLuOccR/YSFQw1uSydB4s01MM1fZPTUYGOYQJau8sME3I6oOAJavoie/Z/s6dLI
	wdsQVt6zmI0iKcFg==
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808028a91.49.1798451318405;
        Mon, 28 Dec 2026 01:48:38 -0800 (PST)
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808018a91.49.1798451317956;
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Received: from [10.218.4.26] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm40029097a91.15.2026.12.28.01.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Message-ID: <dcfae5ec-0b71-4109-ac7b-118487bb9d09@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:18:33 +0530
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
Subject: Re: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
 <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b323077 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=TtE7i8I6neXHbxci5zQA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Md2xzrBFwLTiw1oqO47A5UXemfonP3sa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX0O4OwGvO6Dht
 c6byZm5alAP3Lin9KUAdy2fZnaGEdPdulT4gwiqpc8wa2SF6rfcOrcCRaS4TeS1sj5LzcQqhdKC
 DZuQ98uv551biFCcBmVB5nQhDanvUirRyDbxAAtTUwqEik6rjgrsbZOn5ZbbX+N8COux1b1QyXt
 chIGNZ0oU3EIMlGRBJyga5s1/nrqBednY0TYm/FC1IOlo9UrMMocqA+08Yv/L+A51+mA5PxTAlW
 CwJDncek2Z1l1nSi1hYdT2ZAxf08uY/UruJ0Da3alPUp9fP2lq7mV1HwyLIN91wfZXgUPrtdlQL
 Lbk4BKYUCldODFLjK0kS3nhQi8LkgX8zPMMB0gmem7ymAvho9YG60WNcD639FZ4wlp0Ukp34Nz9
 v7hRwwmb+3KvrI4uPQ2uSxs0hJQ+cKiLRYTIEViML0vQ4bBhtRnSFgDAF5Z79N7ocEL+iwD5mQE
 X+eZ0sCAFB136q8CCpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX56O42uFj+eME
 Zgtmfulr+NqXkkb4boRiJeISmOqosfUF1htxd7GZ3by5WBpJqO/gC6mfzr9fDuO5KHO7KwP0Luw
 UAK5yfJ7efGhgyGoBg0lISJQIiq4TfU=
X-Proofpoint-GUID: Md2xzrBFwLTiw1oqO47A5UXemfonP3sa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280037



On 12/26/2026 3:13 AM, Andi Shyti wrote:
> Hi Viken,
> 
>> Viken Dadhaniya (2):
>>       dt-bindings: i2c: Add Qualcomm I2C target controller
>>       i2c: qcom-target: Add driver for Qualcomm I2C target controller
> 
> can you please check Sashiko's comments? They make sense to me.
> 
> Thanks,
> Andi

Hi Andi,

I have addressed them in v7.

Thanks
Viken

