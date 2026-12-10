Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915490;
	b=p2Uk4yVWxQ3KbxoXpzQz6lyV5Ycit0sHNwRJqS+rAJllA1yXpdrLLkqoO6exJTr/jzsm
	 3Fxz32o4mEdD1sU5cMGXw/9iE3dnVWXN9NyMk2qaQ7CKyGwtVEAu0LrpTIVyBi8CiKJJt
	 LOmrAqhaccdcFknL5WgSAxXnv8Kh9Nrx4+LhvwjupOQdyliBBvO2dzpgqN/96zBzv9a/r
	 N0GwV9jUw5fdJbxKd7hkHUJwZW3QhMn81CUDE1war/XDcmqoFSqhVkl3dsjRBJCHawUxs
	 1tLQJYkp+9SIUevl/UCFv4vcQr4AoluLOej6OYzUqm+MHfJ3zd56On3lLePuKiZmXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
	b=VbUSVBE1L+1SQ21nJmY9WMEkGlJ86JTUDbAaIbheFuI2KQ2SQvK6k6/b6JsA8nY7KIbP
	 9nXzLvUKriuQzKtqcl39RI6mBKHxBWAZSsZzo7GMdhMC2ImMOiVA0OtFEpa6v7/qRProV
	 AWPDWNFXXGhEPc8zBhxH/lUDgNaMQzwn3k6yIy0L5KCBIl3MgaNAIeWEveKNQJgYy2orn
	 bHu34XgcNJMVsQ2jDL9/XOoj+JbEvpINpeR+t475jzLu0N1uQNzlo6K9b52dhiIOa0rHW
	 GRjiRePYsFPH9ZmSOpatcZ6nrc18aB9hjddVnoHLKga/4E/a4zj2cB2IXr82GXT3VSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=chiN1i46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xzgoy2dx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB31606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=chiN1i46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xzgoy2dx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWxCD3228281
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=; b=chiN1i46ppdQmjDB
	JGEuA6JGMHbAb+nunbFmu0XO/m2FbWNvis6txwbRvh4Aqe0/qWijEIniK6aOJPr/
	ATfFCpxJWi2xnQ+w8SPKsW38OnjSilXAu+yQNO1EGLJ4TaAa1bO7nR6oveUnE3fb
	PGci2NWFPdhSJ+fc3zc62hV9tWo1zI6nrgnhNUQe72H70/8pvvaEK1qVM07Rl2IC
	Xq7cJH/bHJHq6gMCe5UKbGKcUv4VJssXmmqWyAWbV2Jm5Kjfb+zyaZzSa40vUE2f
	k8iBK51QCzK9FCAmKeLx0rSwuhxT8+3bdct04b1r1ndN+KOivM+sc9cSDb1hnNcR
	KwBjQw==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg85s3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-573397e421bso468265b6e.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915488; x=1797520288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
        b=Xzgoy2dxRgNQuAdpL6p7dwKJj210TxSof5c4ZJPM5Q9cUDXHvckvFdOLIcQO/Zlx3+
         aBPqfuFd8NZnSa6SvTZGnpDpNWYheJLqUt6B0vj78iItaeibMQfhScpR/tQziFU0Ykrb
         mUm0XV2gBAh6nNvYrLNKqIVwn12LZ0JmamNRTqJuyYSIhDG8nHdvuLaY6Ubz5pUbhZPm
         u+PV4pU+QCS4c1No3vQRtEU4K3h5Ni+8zYmPn7vl8e3+WIatoPn5G8PHbCKg8wDMY6Lz
         NrO45zwgjRGYvXcaIoAno1MJLhPeA25WcEqs3GVXNMONtS8Oxyd9bmPO8r6WmhW4rjXv
         CvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915488; x=1797520288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
        b=ZBUipM3Yy98BqAqtwQWokRkL1+BRpUEGNKXbo0hnHEakKjSUzUM3k32WGBUVoNU2X0
         mdx4danmVc6I2l/V2aRuOb31b0wno2VmU4wPxVTTOi+sn7eFNn2S9GFFEWF0MEFOH2+l
         PDSwPuoQUXLFjwVAK9VxMPmCkupykshYMUqKlInrP8gos34A/iftVq2LRsfuuSrGpeLl
         GSExPp9d7GxQeoaoh3VxBLqpwNqQro/3m/gO8DmJV5yaZXNxA9w0rdwaiSpXdyfoLElT
         jqxJJuBDicRt073yRwJVhKJtJswQ2UQYGQMaBpq/wSVxScgXsXcmSl5z/ZNMjuXvz7g3
         QAgw==
X-Forwarded-Encrypted: i=1; AL+hErGcIGl2PKVgspHxJiXhUnevsQo5eLEPoY04b4YpN0L0F13gyTAf6nSvFpbeWUjiCJ5HVW77rLbGaB+z@vger.kernel.org
X-Gm-Message-State: APuU4Z+GnlmkKA8ySrnEurTYrO2sNdTL9cjxbLHxwoFFcTgCaKvArukR
	dJ45gl0RHE7BFsz+Yp1cX0PUfXPkdr0zbh6nzPmGjMK7Ck24mt2jwHXgwri7RqrpVsjieA76wtJ
	FJ38b1OAoGucLr0m2pRVFvLGwsxcliQh5/igqhF9Lv9RaEZAo59P84uoKKwCQ4RMrxuR27n3O
X-Gm-Gg: AZFdTZd3+B9HBKa81ci+t/tNcv663OOtSYMEnzoHc/568JrD4XAzJWRWOMgZTBgnhlQ
	YNe0zAVPqhOACCdT7OXp7v9VHrhq5ata4SuWdeEsiawKMGGwnCI/m7hZ/Ov5ZXq57iJtLk7gvRt
	it9I83CZApzc6bUXCV9VOe/7JpDNZxkyWlp4c0FdLLvvXYeRK3WZLQtVFZsO/wVvERl9AlHextk
	l1jodkW6yyhIKRpTPhTO2Jftznlz/zFHP/gzZ/oGJsyTrF/XYbvuOHqmZ2drGDSIXUzEs4Y6PFa
	PDWN6EI6pJBCQ+MJbtSC7HfyG+nFoevMibfbvvKgQagpv5Vr7msKoEN53xXl/1Rwgze9PHSU615
	HOvotEhgllu8i+fAx5Tza/MT+JPvCxqx6xfdBs6NWNk4I1Ai6Tlpb9IzI
X-Received: by 2002:a05:6808:2217:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f9e52a1e9mr6549510b6e.6.1796915487696;
        Thu, 10 Dec 2026 07:11:27 -0800 (PST)
X-Received: by 2002:a05:6808:2217:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f9e52a1e9mr6549423b6e.6.1796915486990;
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6a66ebc0sm1871718a12.37.2026.12.10.07.11.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
Message-ID: <706085f9-ca8d-4466-945a-9d51aa7d9b19@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:11:23 +0100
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
Subject: Re: [PATCH 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXyH0Nk8RgUDuI
 n1JN1lhu985aC3VcwZ/ue/G2C7iEgf9u+95ZH9sxC9xRFBDAJxTjotqulFMvUNvLyY3VFFA3GxU
 DYmptWi9MG4lEGHUFGzDh28OSl6tbgGxaEeO1HFUk2Mv+bi0JpLb5KP8oYkYNtLNaU5vmlgje7s
 3YC4vP126QZSgptBoW/dJf5jlZ5LJBPJdyHXOwLYjFdDyohxGo9OmQDAEOC8yQou/7EC0P8n68X
 gGZPvU3/F5Z2QKJj8VW6qFC7X1RMrgwkin29/gyRCwzH3KZSKqkI7fBfmoO5vQaThHfMEUr1kVK
 Omot+YWZlTdTYf6d1joiYENl3ukDGQdgj649rVYZXjlZ9KWLrwVBmHoHF42iw3t7A1zu3UMlDvU
 pqUd8YPgzLeT+yEeCDk7J4UZtQ+bIpiQ8obOQopQzTsoC67JOtLq5xK80iiFYJpRgw/kCrdCQeY
 NNztVPhjiMhAvcikQtg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac120 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Ro11qPXT_ILWySxYfy8A:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: Uh5_IiRyUC7ab1NXziIRA0zXzsaSMgjv
X-Proofpoint-GUID: Uh5_IiRyUC7ab1NXziIRA0zXzsaSMgjv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX5HTvpaxN66dK
 RvV3r0ldI42nZjlXhvWjt43WG2KV5beKZrv1j1/bDHgKdOykkKHfvgCCF3USZQFpMD2yBioBcOb
 9I70ll+NrgHdpY8N/C7LdpvQeAA+CDo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

On 12/10/26 3:56 PM, Neil Armstrong wrote:
> Enable the MAX34417 Power Accumulator as module being used on
> the Valve Deckard headset to monitor the system power rails.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
