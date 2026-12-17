Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500538;
	b=AYPqkHS2pKOkDYf/IlnVB/tw+a66gELA4ilp0hq8HgEgXmSudbol3kJiDTpu2rLVoRkG
	 weRv4w6Qn+p2OfIYyGvvJAG3YcGOxWWcCWMGIROdYaXLgfG0CtAPT/VyXOQn5YZ1kRl+j
	 gvYQRCQmPmNIKxS7fMVYLZiJoiDBx/yZCv4v/KNipKQ3gbEnVbqGytN7KsyHUhvat98vP
	 lIcypkxhpHUsy+N9RnjPa9PhtkrYkrJo1WaaOR0fyJl93wirH/2u11ASncbgnqshfnX03
	 OKDPrVRCJTEfLZ6pznz1BeTjhxh/kbwSM1zVHSIz6GF8ginmfU9ChzMSNSYrspcnRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
	b=pNYZ4L/yVB1UvFJKLxeCE0vfKwbGoT7KgyPCehoJzZI/deac61PXh2Ax8Mp5RXWt0v0c
	 fc1wVvcxjn7P8Op9ENP2uQoGDN0R4w9xzTGOlnEPypzGlP6DtzhYqZwwmdLNeMTQuC1e3
	 uGkiqR1sMG/fifm1UizkXzyp0J2RMl5Ouomu0yLanv7L5HZbM3WQj85ltz0hV/95x886o
	 kJEONqyMrJ6XKUGHCpQUqbEwn3qWVYqF9VxbZ6UPxKXv1GVBSurKosYvFY/7xFXZVMYlk
	 pez23u0lY9DXvfCGH6wfnpcBgDnQMKEqWAo24MU2j7h4Whf0mILjKwsuoWp06KUvn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzm5ELll;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7h4Xz8D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED07606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED07606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzm5ELll;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7h4Xz8D
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkpE2773876
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=; b=pzm5ELllkWTjWVF2
	C4SAkh2uDIZSNTSnHxKJ1bXRxLmAgAb1BQmMidckIdjPqfEcK/fZ5YC/njI94xMd
	y8A2Q9E+gWkJ7tQZ+wNQud/W3suroPOI4H/a2TvuqrsNj6qgsC49E8sdrKFsAQDU
	FYLQ7/K00odp69OWyU6Vm9d3INkTaP8aEt99IOEepxIM8airHwBlxhAZozmM9HMF
	PTzsb4oA4MUJpEtwi1gzCVYbLRB2god5o7KGIyVWWxhlIDO1ao7uXJO5bc4Z7rOg
	wHBWV2OVGCakpfsEl1c/c1lpqyxfA3kYFGyAUW/zZ2gnLMyjP38dbnUvu9U/20gf
	E12cIw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygjuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so1678841cf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500536; x=1798105336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
        b=F7h4Xz8D6cVEyhiiXR7b33+iAN8GBMeqiG4d3bm8vQc7bqncBu7cajXqjQlAAlyzec
         0RAdk1tZskYWQYQTY8YUYh5EmhjspU3VY60ZQOCI4SYN7Wt7T7fvwm1KppDuv81wUsgR
         dSidDMAHG3TYq0gkh0FRRBkUIg86ZRHd0rTH7Ii++lV37DUAuWA/585I0FQrqM0ezYpz
         /hwVwUCP76OW96asuOO9OY1LsKLCsY4AcdMcacyPXMbhmKL4Hehk/yxAkQtY/TNF0yR9
         LSzcGIZkeTCNomst6d56sh+BuWLLwiMES/c8PpWxb4bh8WzNDP4a981gYf5ZQDxg5Ngb
         dgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500536; x=1798105336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
        b=v+eIfAUANHbcc5LLqeevmCoTIW+H9EW1k7Ipt+qHmi+iKhqtCEj1rlsb1kjdbuVqEr
         bBa778SJX/Kv0UWqhOqSZ0/ZUBhGQml+BYyBn/ZXaKCff3p4F5AHQ7NcqGqLrXOZ5ELO
         eFdRujwxMVpWLypXmcIwwO9DDOA4YZTCBkwu4bZxNVqCwHBfEj/wHlrIRiah1jPUids4
         p5MaWKMW1zNp1SQUUx3O2I73OxeNUKuloZfwTj+hiOXRrGD/Yu9oAb9AlyFg9EwvcUl9
         alWtOCAfGQKYPoEbd1anH7V/AdBbXGwqlSRiYxoOP7MQfquQOjxEnzrgTwpYbycs3uF+
         sx9A==
X-Forwarded-Encrypted: i=1; AL+hErFT30/QqUeUCjwgv/fyYNHsJtw5HUTJ3r/TCVMJWNO1tCuQ7qDbA7MxyHwPR0+MqCg2cnoYqXVgyjX/@vger.kernel.org
X-Gm-Message-State: AB4q+uGKrQXr4NABuBCQYhxGQ6N2aPiOlAV6/q+pzCAjmsEavhYL5bVh
	GS3wTe2+f8pjrszvXoMTpVcBcZE0Zt89sQCVOo6VfPll6mmxC3wdpJV147LiJ0uvR20HlS0M/Gg
	Tg2XYM8bnEotfZnJpKnQK4rnb8P3nF+4qYuWE5pubxEfoQYx0qA7KgZ95vLYTgLdN
X-Gm-Gg: AZFdTZcz72Zje9KqLhejHGa6kdXWdXZGk6cH56CRkYF2HQ0f9ib85c9s3NvgXQ7Mv4L
	f/MD4BQ9SP8bMll8u/p4hbvzQWmlauKcBMcz7OD60I8APJAHB3evOgfSXBk9WTvLgjPsR5WpQW/
	Fuv5VrqdwgPNMrdxsk9SrAEcUci+yuW/QG4QRaQssLxn5qRGThdaaT69Xb0FUo+S1ehE9SD9ol3
	vPMB9o2KBWwvTtAcPy8D38EyyAfc3BRKjkScCMSE3dVDUjYFNRB1iA68lvZePy2QHXEUUhvxEBC
	HlemmW/TJICaaFrt4rqCW2FBHpK0+9b5FL1zgCkdsMsl3+MTjx5CGZ25CBqMtFXWYoFoMNgpYmt
	3ofLhW6UdKKGFfUy6fLFoflvLR3+pImKrt6YavJUnJjoqQltxWgxC8UPN+UxMuuBsC1ljPq1d46
	BKjzJiDA==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr15929681cf.5.1797500535907;
        Thu, 17 Dec 2026 01:42:15 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr15929431cf.5.1797500535483;
        Thu, 17 Dec 2026 01:42:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm159365466b.10.2026.12.17.01.42.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:42:14 -0800 (PST)
Message-ID: <3fa3b80d-8f72-43b9-a6ed-9a338a5b3b15@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:42:12 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
 <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23ae79 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VmbudxjlqgfMiwqeeWUA:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX68gaCJ3XlxG5
 /BSYIaKhh9lv073ZzlUBclSLU7M0iJZSqwP9rl/jLia4aY2RGpX0NMRui2Sd2r4qHmJ3dKgr3Rv
 whwOstIefIFzh7RzcEOW0eKysi/t9ZI=
X-Proofpoint-ORIG-GUID: nRdOZVrU8FgfJ2vDhLOYKq-1fny2c46x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX7MZKOfVzfwg7
 s9Wl15xIlAm/fzG5D4WRqBTtkrMtCnOWcvgiYC+R0nIKp5c/KOnQg5TnxLITJqa9md2qAgvYETz
 pLRPO6GBZgulW5YKgKuD9u3gfJGt8DJSNfesoZo6d8n3Ui0BO0uBkz/U4+lP71E0KfOdaS4/uxu
 vfmqs+T6dfpY45zZCIeiOGvtlZaeboVWFYEV6pNhCaiihahJSX/9O47/ExgeGwr0kpSSXFwrEpL
 r85bmS0oSX8mG5NYR5FnBpFUy1a0INnbP2l+tT/I0MHeRYc3iaIzzDU/c5AiOETaBb9wUs1xoqr
 ItPFGHisbZIsSmtOt7G0Got91m8NK6eJJgRsx7OyTSVgwyu2edt3my0uOZOzbVEqGKjZCFB6VJF
 a2O8TauUIhlNuAOeLNnVblQxSNkYKGkoOo8awOu6LLI8wcI2k3dylKIsKb1PwW1TxfQOeUcZ9zm
 xwoj3vHU1fthLc3ux2g==
X-Proofpoint-GUID: nRdOZVrU8FgfJ2vDhLOYKq-1fny2c46x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/17/26 10:37 AM, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
