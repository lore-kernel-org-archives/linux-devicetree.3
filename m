Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432235;
	b=GmSJzM95jEkUQMPMCRTTc4p3a7BCIrfzII6aayKysKqKp3qutH2CyVn7tbDfPvjTdIaM
	 uFMqrzNwIAZGQ3Lae9WZJa0tMs9jqkpJm7cvluzIC1aMtuub9pi9dIaYgzvY3Vlt1yESE
	 Fxy8m6kf+pMA3JmJUAgE44yUScgzPhUYAxTOWuyTDgwo5M+Q38vToh+GhTdUsPWImXCLN
	 vvNS+hLtj67YH8mngbSfS6OuQq/KrZLMa8hjL25Rh7qV9kTCrqCb/dEvwlqV4xJKdvJPR
	 qDqirxOb9p6io1q51HJTEhKkgjUpSd9nke7P98axM1JDS+zpfa0Fui9wwRrusg78/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
	b=kI5hs4g1ECkuV/6mVK/4E3uGUGVF3wGmWhYAZR2zFL3FCpQ0RGx+0nHZ3hw5oKRcslhD
	 st7XCrgYoELfuMAN3RuOlBSSUwk9L6kGILOdFpSdGgxMO2s468NCqknVjvd+/aElqEXDa
	 NO92aQKjhxLzYFt+yhWOmVaWNhsXWNqy2tiBTU0jSzRgRY/T7T6m8HV1REmkSPPOJEHpM
	 /b46cof4RIOg3xAvoSC+gDRQsP1f6FGYDFZyZeEkpWUOJue5TNuRvuoRzbbP2q1ClvPEo
	 Zn6wRtdwWR8vrp52LXbQQVxH6Uq4O5/9DkKS9N+92vw3dBUYU1NWz74UvBWCSaCnRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMoyH4tA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWzYAd76;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E433606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E433606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMoyH4tA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWzYAd76
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbOFE259016
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=; b=UMoyH4tAC8DajK0y
	zDutlMyGP1V0F2CnYJdEh1Eb51dB+vZIor7FMnm81GhdyvOoRbWmWCOkGjxS/lpX
	xM7emHrL9dOLYPaxM1EfxsVQ1j1Spe/uUm4klykuSKLvbfYyd6aQQ0x9DglCaYIH
	gmlSvi7Jhq70fLy22uYhW8wHs4FGc9ud4rTtHnMEHErM6cPOrwh+aCbOMh18bNvG
	uWcCGJdcP+7z6TsU+ew/MDNqpEYl6ALHKrikIzPJ5lB5+e6Opz5cM1Fy3/DWZrF2
	9mI0wrPy904oWMCWx2TY1kRPwj3WWEtRW+MGFTZGx6SNqfm2hZsr4M49zyJxacnU
	WpiBcg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h811-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:43:53 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so106871e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432233; x=1798037033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
        b=KWzYAd768NnlDPHzUPjdRRTFU0HwC6Dtx6fajz9/aTq9Jj+GbRRRh+TfPeMD1Rcica
         PIfPIQzhSzWGYae+cI+wtpgY0Oy0cRAWXJYnUgM1+gk10x+2LqWpTCq6wToYy+bO9acD
         R7aX5YxMRPoX7WUNlEYw1Y0t3jFs+DVXMHHmJ8hgFPfhNhU6/kJtB2wzolN/6LjXAbWP
         Jm9yQ2BEAnZIJ3nyYXPQ8gZKYBlc/YwhZXA8QQ1xHIp/NOP2BnjboD/3AbeoXymHIdSn
         +XJRSogo7KKrvvXD1BDcWp8VZjtM+WBu8rSIaRCtHHtrR593QGholYow5YcxZ7x7m+v6
         Kr2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432233; x=1798037033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
        b=ZQW4ebF+0ckDzmfiPOZ6m9Hdl6eSD4wY5BBER8BgrfABpm16B0yvleCueItgpxZ+d4
         RCp1Pz+k/lMV+P+8ZeHRU/IUgxhWzpvIJ/WwwtuNm7xhtdg7Uk3zAsmwOzFus4Ids3ix
         HIzyGz159GSlO5UFY/UOUL99nX/KS+3gDCbXb4lcBaHl2DVl0cT7sauBul9vTwL9mKAw
         y86cW7oQAROmGSQhbsK7Wpi2j1f9RnluCMepTHV0Eya+HFhq5EN19Ay5gT3mw+rhzt1r
         3A4/NgcGd6s8ItN/P3w0idhrj5l27Rmbl8TrAJ2fjMHfHVfR7oaTrciMdrNyR/5sat5/
         dtUQ==
X-Forwarded-Encrypted: i=1; AL+hErHil96sCozWgJhoEzrW3Pm8tK5W9IBIjVPTOax7p+qDQ6ZFvDzF6zf+/QWvzezYvGuZ28pqrKkZgkrg@vger.kernel.org
X-Gm-Message-State: AB4q+uHl3ylixcJdhFEWXKI256nL/zZ+agQWbB9pW++qvWLp1yp8tUl9
	RE7eGLHp/iF9p02x8QvbHOJ1hCv/GpWTm6xJFv7W7JV2QLKSRFKubVfjJoo2dnX5mrk71dAghyJ
	B3934z+BywH+zDE1kAsewLQuKB9Lb6CBQMEDAuG/pBWO29z4Ow+j3JHBkcFYDpSBT
X-Gm-Gg: AZFdTZe/lNFccHEOdUPR4lON/IjfI3lmjZx0157n14oVGNEMdTv7nbjFr4+mMjSN+7l
	BIXGaeX9neB3ougwRTHWuPAAHkpX/YL2kp+LtcT4UWj8vtqmp46WsrfmhFi+vnPnVISr7L0nqWp
	ps6VWU4jfyA9shouOpsNjYfgbgj9NfXxBV/uttIYtYr3yvEeEk0rVXGBpquPkCkkSK11EO1ZiFx
	6LIUS2JLgjfiBII0k5tlVjwqb+6BVCpimk8iJAdSBqH/mvo0oY4+V96Y+3yEImZXrfLeKiyqykK
	Uj0QfD56Mybrc6uZjm7FYD2zuqG0WtZXrK8rRiJz1UBpNy6TwOM3pZCKa76ym+pKOb3AXjFwORe
	UnovdB09tDgVps2VhT9SuvYLs85oDoB4UoUm/4R/cBwecUeeaFL5LkcCSfiHb0ntYW31jHqaDn+
	cj54azUg==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1805172e0c.5.1797432233393;
        Wed, 16 Dec 2026 06:43:53 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1805161e0c.5.1797432232930;
        Wed, 16 Dec 2026 06:43:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm86383466b.29.2026.12.16.06.43.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:43:52 -0800 (PST)
Message-ID: <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:43:50 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: gollusciolorenzo@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DE2IZaX1KLIOdavAymxq2jjEiLDo8x4S
X-Proofpoint-GUID: DE2IZaX1KLIOdavAymxq2jjEiLDo8x4S
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22a3a9 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=aND_8AOnDNulRheZ-esA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX8+boBykYZYT9
 mEZ+CHfId8S7kpt22jcwJYKHNJgJFlTFqepN9Uk1i3e4kirwsdy3AhqBQyom2ubuYWL8FpdLhhv
 TC96OpInhY3cTTMSA1xClCdzC92t060=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX9WL1M2RD2/IV
 /fuv354YoLA8ltGqko4j8YsOX77OmKB19EJHrC5+Ohw3gNkmw0gHfxrBUS7NF55/nWMezn3W2IV
 JCVHHmQCDki4UlgQkqAxB3s6e38iyyUYrlz7hxclrDoL8uY4WzkRdKDpljBIi5zDTpXuL4MzZZb
 5nN571kmh8th4l4+3ZE/AftsFNdLMZ7yf8XBxb5iVc5El9nqSd9kIH/SZ2eyX9rCiRVZ9vzAfyZ
 9OqyaxaJzuc+0bA5440qRsTU/G+W03uhlv4ioBmN1VBlz0J+o9gju0nTHGsbV8b9hPxJA7dllB4
 sTE0VKLw8dXBulLlLEOjSIF/lbOweo2XgABcn/k+quvKfpyZzPHNNjS2ykN5tJEhFVzn9hoCEBb
 vPv5bPjEBOGfcN5Tb6At+l18r1CzO54u6ad7ua3Jl2CqgR23kDQZmjJubEvtDhXFbWoavEy90TB
 LXBYKHN+LNYXkxowznA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On 12/7/26 12:07 AM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Add initial Devicetree support for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <36 4>, <74 1>;

Do we know what they correspond do? It's commongly NFC eSE, FP
scanner etc. If you do, please add a comment like the one in
glymur-crd.dtsi

Otherwise this looks good in general

Konrad
