Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430149;
	b=FKaZNSd+hdgFUrwTzwNcJvNulDz4vw64UGrhfgyDS1O0+Uclut5MLDbIY0zzRRgkufMU
	 SUcx3df6pmr5CdyBxQrwI5IY06rEhd1KOIlJwPXIMFaHGV7nZhjfevM+vWl37e4AyYTb1
	 fxwchjXU1FTbjS3QbbAyfCVkaz/q3jwEAU6DXYkd5GzV/zl7+nB4UCtedhDcWGrxCyqfe
	 sPoCs82emcNaTSKJzA7x+1zfGaRn9WXlhrhNoBZOXhFdSaZkRjbUQyg1+ZYCeIerXk/A6
	 KtkDJqRPrbKcCMHWDg9bacTHiOErfIFYqPvOl34nOLpbzWqon6YZGpIvhGwoXAaPSjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
	b=RpociUHd0GZE82vZcioNamgmP53dyp+UH9oi8Vt3LR0xQyzt79SP7mW4SDA7uf6IRI+H
	 f4+Aw2dD02eEnGJ1ICbqf9HkhBlO5IlZbUhbQ32c4gOMGHFtkUSfa8ks3v70qMwBC0Kij
	 kU3LBEwpsADsFrISbYU8DVXkFhkFndf30ug/SzL0D15UuVfEs7rvZ77SuH4Lq13S8ZRhF
	 DBiWwyp8BTJDkxNKzvR4bUmdZw/ykQfRSq3VfzXp9SeA2yDPIRDL6HOETe+aUydjWCBib
	 b1dkb6yIup9Y8H37w+r5bhLVH6kxGfl2eJaXwU39iijoZtvnbgQC3oK8PXILdunggng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhPmp9uy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFavf9s5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF1B606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhPmp9uy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFavf9s5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbN0d2030884
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=; b=dhPmp9uy3ktIxvyi
	n4h+P04HqQnCqp5tqttSDtJeYeUa/SA5y38rI0hSE/EbLEFEOhRXPJkQLND8bap3
	4EXphuZoRGP8gDJtvRJFaxlu8fhcYBGRA4FKJn7tip/9FARC3jmOqVqMzqFBQfCD
	6ytLI3St+DLLEb1xeA7RVQyKV1aH6SJjyZVDFjIBKPyGh+qDgcH+4hRUM+E9eCTY
	F35qdnYbxP6pYXVBaKuNSu5JDSjpqjqXK8c+fGtVn/dn6HiowM6FLPs5IWK0ZBw9
	W+gnAC++Vpa+ABjsd0bqiKKOlj/isoMK0pfWs0KAdHzU1Sl95twZv0PqTG8g8DXP
	KZ+N4A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjtfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:09:07 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so116589137.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430147; x=1798034947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
        b=YFavf9s54paSsQQu8TTHiK+LzQQxnjBHQId4aZrawZsioxijOKKPVwOFxUXBPKIo5X
         StHjZ3kFfW4X039cqil/uf2zLrZvrEVThefCDOGhVHRAUYm+cXmSGAGHqPfsEN+sCnVM
         iDZqECh8VCdhwNC+bu+w4VNvfJQVkEwOQIylWAQeah/OUHqww3usjNeJY/lSk3hfv+Eh
         CbWoABFeQ4Uf3B5ONHuUr79DJdssfzdoLwPbIfi0R3XK/mWuSTt/qhX98jxutn3eZhii
         jWg5zojI7d3C8I1T4gloJdCThJLiZgPoOWdxvUN/txC9vbBBih9I0+XIQAISWE0va+Sp
         6zyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430147; x=1798034947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
        b=zzjAbLO0/yN0eq7XEzGkvjHGHuA1JYXo4x2A/VbpsOI8tqqPBtVq/pkBmKC56hEld1
         INjpwf9WaRPlNqAHUCYpAxE+ZhAupTFT0oMDgwu8v6LwQH3En7iEfk+vyww2U4dd1q9n
         QODYI5NwIKxxt7TQJuleesjF2LhbsS+5U2jazAIbC2WDozXzgO9EQ23uQJUAICUeL+oC
         AIk5pK8PnUJHp1siH2YVPZdawom1Nrr83gdLT2d4KXz+BbzBuesC2Bbee1uR5X3weRLg
         mLDBLAOI7wUihz0erQy/O3JklFNnUAU3Jzxg5A/WMcC+L1NIMTlpEtare/u+TGTSExH2
         fHjw==
X-Forwarded-Encrypted: i=1; AL+hErF/F5oY0agT+1tip5mBWeuZFEWiU+bFAAMQfAf33T33SPhwTt6ofS2mK5+vkIrBecUii2nJ+ITPPFGF@vger.kernel.org
X-Gm-Message-State: AB4q+uH9hB8PuE682shWPRTNsYAlm5NYkmhwrNCR8R1lWSanN7TMpyOv
	dvIQzNCVcxkwZwkvY7F78HwoyY88diK2gFKbRttnIuV/Xv259JAzDypO8bmTzQ2BcU0pU8ArxzF
	J3okU5Vooyymt3mVa83PBjzJqjo7SsghJeAF5Md8f1Y3SfKTLi+h4Fats2DeOLQQK8+wawAOx
X-Gm-Gg: AZFdTZcRP8yFIWnzXNs1ZSvIZ9V7p8jj1C7ektg7ibN182Re92uyylHo4mgEE4bTQSm
	voB8RglRErnanrdsmFmkl7Xq2lKPkVLpbWoiYakVgo2C1qvEdFg26pSS8C2gKmD2h4TuUhdK1GY
	kN+HlVa8nUIgTuWPRdOfrHC6HUhIhSl1Rd7l7T0U9y0km6pq7+C+WsK1Dn/AfcdVbsjFu2JHA7y
	RzsgvJh6lbTl5Q+ExaobgjnbvV8RQ+ESywAwW1bFK9wIehCin1gatwirZPDd/gnT/FWwEMHqGNI
	f7dwouLtjJbOLNuV7ZETZfY0uYCtN4K5t+vIMXKYRWkTHAyjqrLjB2yPfMOV2W2lFz5FloWZgmS
	WjqgaWpfpg9lJqhMItUZvXlt45wb4VnmndzNU704iTSJIak3A8kLMBOVLaAMC6WoeJA8Cv2XD6Z
	AUYpOkJg==
X-Received: by 2002:a05:6102:6101:20b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbd026f7a4mr1263735137.3.1797430146736;
        Wed, 16 Dec 2026 06:09:06 -0800 (PST)
X-Received: by 2002:a05:6102:6101:20b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbd026f7a4mr1263689137.3.1797430146332;
        Wed, 16 Dec 2026 06:09:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f25c9sm1226854e87.15.2026.12.16.06.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:09:02 -0800 (PST)
Message-ID: <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:08:59 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: qcom: Add Talos Lyra EVK board
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-1-73d768714a5a@oss.qualcomm.com>
 <179560833166.84329.10422429006005959147.b4-reply@b4>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179560833166.84329.10422429006005959147.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9RGEeBvwWWoOuDDRsVlpaCDpVE_5Z_zn
X-Proofpoint-ORIG-GUID: 9RGEeBvwWWoOuDDRsVlpaCDpVE_5Z_zn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfXw0kQfOw2vgZM
 ijN3FBiiIlJjqUvw5ICRxvmo8+LYSliidmyVr9/slxbUhpbh3mJylma4+9Z/5t7DsGJ+JlunQlX
 uaHWBJ5+bMviUPW/xhi8pq4DA2azZrg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfXx1hgnHh0tHbT
 cuPUwZGpSW9njmPkNyJCEWYts4nSP1QTui9eKsULLHHBNTtvMvfRCr80PRVjXN32AIJfyR49vT2
 nGXVBzo5Wg72eoSm6wt7ZahCMYqydRURcj84kVE8p97u7W0YL3JLPYn3gxdg5vHXGflhG/FwCAj
 4fezm/0FP9okEqDsaD5WzpUHSD+S7q4yWOijNsLMm0AIHWshuLfjiBsrcomdI37SwHMBcxQDlot
 CfDeSDqhJCeLB+gJgHo66YTezMhWGJTFIeq0z5e850BbIPui86C88zMw6fYeQ/ZTzdoKBSOD9M9
 y5sGCyT6OpNgponENAzERJ7caJNBG34uB/JfIROXITlCAa9K7Z0waq1ydEL89+Z0p8MHb425IP3
 sgp4JhoURM8rBrjpQDIT3HcORZWq03J9U4079vqn3C1XkgfZQEGF3wrKiJQ+FfXtv2gQ9vdhRaH
 zl3gfOBYTJH+JCwuJJA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b229b83 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=u3LO9fmnpe0YNiSmUE8A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160056

On 11/25/26 1:05 PM, Krzysztof Kozlowski wrote:
> On 2026-11-25 12:42 +0530, Ruchira Revdekar wrote:
>> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
>>
>> Add the qcom,talos-lyra-evk compatible string for the Talos Lyra EVK
>> board. The Talos Lyra EVK pairs the Talos Lyra SoM with a carrier board.
>> The SoM uses the same QCS615/SM6150 SoC as the existing Talos EVK, so
>> qcom,talos-lyra-evk is grouped under the existing talos-evk block rather
>> than introducing a SoM-specific compatible.
> 
> Your commit msg seems to be the same (so nothing got updated) thus you
> have the same comments from Sashiko...

In case this wasn't clear, your patchset is not going to
move forward if you don't address Krzysztof's concern

Konrad
