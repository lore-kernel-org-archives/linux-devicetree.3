Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420321;
	b=GTl/QnJvv2m45AsIWtk5ZNIXVEB3sjYJJs/CHPXvqtazHievEvj1dLI1sgwu2uFaVKv1
	 fmjfViH82DuzOBSuW7z9jzEoVibbIVTBJnfdPdQ4tmiAn/v2L0Uwuq9CkBre6CzJUb9cn
	 RSXkZHJj/ZJTFnr5dGNFKK3C1mKAARYC/oZQAQGU+s9S13/64yD4t0tQFQsdj+79VVX9K
	 kS6LuBJaEqfh71bUIiGfqMYVojvpZ2ic6r5osg0KIFPUYZuGGdyIpfh8sEupACmGL9A1c
	 an6iTunmXj2pZO1/pCUYBlhnETd//TSDBjP8rXrTE/TD8oZQnrOFpMwgCSQM9EvDnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=;
	b=oc+ZU21ihSdBncWqYd76suix0JVOY87azcPCwOjbCtsOdSEU1GPVR4YnlOFU92R0sjTq
	 gJyzDpjUCzowtp1HqwAFO9SaLuUcDAvorrQtbsTig1L0lZpbeg6nOz7ExnmtKTu9lp6TS
	 fT0ZI41CMJH7zBuu6B67T61IRkhBYJGswSF4yG79+EcxTYAjTP2vqovCJoVzbaacVGnZd
	 01AzY6MxGpgjFcmxet46ttGARa/AxOo2icMFbuJECaoVFyYCYaNEBncT8EXEpQ8hVVM8r
	 bb0LyFV+hPd3Jx+7ZVgzX4ItN/LlUVhUqPVvQ/2FPuRWxXiu3ATnguvYBX14n3yxegw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8heDSMH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Df29x2fK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E109F606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E109F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8heDSMH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Df29x2fK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qBEo009105
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:25:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=; b=p8heDSMHBiK+QbI7
	i8StOXGzS3k86jqsDUBSNe9CsT3dWsMrd+8K/5A1blgXEPThBIx0g46utuxhCP0N
	spbQEd/fzFG3TV0x96jd8UgBo6r2LedPWqFFlXIqsKgwu/4PNVeprffiZyiKKTCN
	NfL874eWq43N/mX7/8GOUEnDZwCmiV7zYIvSAj6Cc01qyAKvjiDu2VgPs1RMTg/9
	7sliaw9rObXFTx5NbuAJwiTOke7Nornf+n6OQZsM735ACcc47KojTWWKTKgXLZMt
	rw+bLP+EI3WZ7MMX1k5MwaE85HtiAyhWTp3v+K2SerhJI1poYFzNIcXgTpZ1cFnG
	oK/LLw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gfsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:25:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602cdecf95so2828291cf.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420319; x=1798025119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=;
        b=Df29x2fKtoa34XSc40NloYk5wqHLEZxEDPDCPi/551wh8mY1LWogEHErSvnSCcnwj5
         CstJhxzld4UT/SkhxkrvMTD0a/OgnDBPgIIV3x4APysy+f1ZGLzBzEs++gFk56EqPSvA
         VwDTaspkM1oJWAMiIEMfw9QpwmKIL5u6NExvil6SoJ3KN7bLtepMXjqA8azrw0CYppID
         06wK+xbzu6d69+NN72ka1LlfKolY8mDaky/2ar97DpwRw/vx+NMgBcN3Jp9aggxcaL2a
         bG8PBb3dpchBexbnyC8vqm29aVhc/3igaX9ljW16Ip/ebEg1TFzW8JFlEOGIeX4kK0oU
         YLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420319; x=1798025119;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=;
        b=C74K5Iz/driGo9qeFVNMoC7SeoL8hYR50VTYIzImstV35kPf1QnxhQG1+ifka+f8N5
         frDqCGw6TYnLQPa83xupIV4K4UOYecHh6uT4YohAM1mq6fMstdkmptIUG7W2Rb7KRyRt
         j0PP5AnpRV9PDmaTHtfa41rbvmVgmqeNsHG2+W2+UeVl5NE8b+ngHvitkhjWS5iG69mB
         WH325mEdXA7PISErkCFyreXQagEsUzBbNXzH3hz3CmVeGM8mukp/CQgaPZLFJHCCtKMq
         k3YSmCTZLEfEYdbSrO2UukRA9q4exrWmPQmrj4zywPBtFCnGYz/eEFiFnyYl/o+g6vVB
         rPNg==
X-Forwarded-Encrypted: i=1; AL+hErEnyLOKWcPOZiZEaV9QtVHu3VokFTS+x3iJ+1u99TZpYqJbq7H0FRbo2PuY1z3kmnztz7cwIMVd/twZ@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ZxyfUEdw2nBxIagU0RPvhiYP0mN9B7l82hWg+4sYI8LrJqBr
	4qSlOYk3aDaFd9OLAR91Oj0frxC7x6ehvKw7a35A55syhd4VhxYKiTE6erKTXjuk9Ixlt1FX4Qs
	3X70PxnpgAfNr1FwCZMK+TKj5x/aglaszXCfLsg+Hzfk4l31DP3nZ5FdToB4z2H5x
X-Gm-Gg: AZFdTZcguSAbaN2BbaoMM6H3m9M0D0ZY86nuL025nFVEQogZkgaf1zj2kJEns93obI3
	HVCJ/LTemz++Bpv5vm9edk5QvYPk98FV5RmhASSwXxFjgYhCsulbK0j9wydz14/iM1b3sZnUDIN
	5VGFTVzBoeFVqgUaIKFKsrfzTvrlOBl332cpXvwTG/tSy8gxQMyXCV1yNc8KgrC6fW8hQjLb/tC
	hzSFtRPD1xFLrL/ztml0tDpNrkHo2b1aO+ccKquSZw/GNOY+5uM0iH2qWTmINY6YVgMPuFnnsTh
	73yjTTc25f2DhIRwOk4CSawMsirNZs00bx+bj39pYeawI64tkvHh/3+uVcZYdBw98wWomNvX+IE
	sFi8YIOWqyfustLc6mXOVpsXNdDZCzxtKch9v92xON45RodE9TidcwqEgJNQ39njgur6Evi68z/
	ae51qCoQ==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58088441cf.3.1797420318954;
        Wed, 16 Dec 2026 03:25:18 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58087801cf.3.1797420318321;
        Wed, 16 Dec 2026 03:25:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm69984366b.15.2026.12.16.03.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:25:17 -0800 (PST)
Message-ID: <c0cc38ad-6a9b-4b20-a080-670cfd0fbad2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:25:15 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-b4-montana-dts-v3-0-865f84ac41c8@proton.me>
 <20261214-b4-montana-dts-v3-2-865f84ac41c8@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-montana-dts-v3-2-865f84ac41c8@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: HXJN-NgAbwZA1tzDxWq8kZNdWxLxiXcF
X-Proofpoint-GUID: HXJN-NgAbwZA1tzDxWq8kZNdWxLxiXcF
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22751f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=nHrAb997VxyaAXb-gVgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwKy9Uq9qNRtm
 pvXpQzYTb5lA1HWMQdTNKyxdHKH8KroCZwfQwaF2zmjTnoHJlSaQxAxTzIObz36Pvrnf7ZX2Em3
 AX0JJByGrPe+yAccSSR+4UP/eYvYuaY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX0QRbEJbUeS/O
 CEmWjGrxHOhDq6OVaa0xzvAt5/g3O6sRtcBZ3wWL46Q2G+xbv36uOlkdDtyldPbklh/WOTr8y69
 jfZovija18yg9ELh2wZkKjgiuGb/nsSP+2Bxe0wY0TopH4miviCF5m6ZHVwN27lfHE5gJrfIKWi
 7BmhPHccyKBG/Jyg6QfHzwckU+4N1xY9L5c9nMPRmK6XzkibtyWgfoD/gmrNAY3jmPmLOeL18yt
 K8Yn8p8Ga/jvAHk/4nreX1woOH+Vw/mp4jVXtJ2fvx07Vuo4TX/lw1gWNg4ZZkChYtBt5MAid3s
 Bu86V/Emxg0HUNGiawClehbYxjQ8e1XqWypqcO1TGAvo+5uLYyHAeJ/xVWe2+QH7JZHPR5+au+N
 NuFO9f3H5cm0ODxp6j66X6WY5lkSMtKzp7E4/19X+3LufG7er0hAvUY4v+r2qKwmGczpiCNv8jp
 q899ME6xmTZ/eN2NcsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/14/26 7:42 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add a minimal devicetree for the Moto G5S (montana), based on
> MSM8937. Enable the PM8937 regulators, eMMC and microSD, the
> USB peripheral controller, WLAN (WCNSS), NFC, the touch screen,
> the proximity/light sensor and volume keys.
> 
> Panel, audio and modem support depend on drivers that are not
> mainline yet and are intentionally omitted.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

[...]

> +&usb {
> +	dr_mode = "otg";

This is the default value

> +	usb-role-switch;

And this belongs in the SoC DT

Konrad
