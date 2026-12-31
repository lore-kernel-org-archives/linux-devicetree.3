Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716447;
	b=S8vEQhDE/Qoq6KIwp3dyHqsxNhN4hq/RLdf/+GYCDAvs0gRtmDWbLqXVFSUdDbVPbLoK
	 B58QLXTbuo7A7s+Ewa65DGMx3w+LBihgQ8wvaZt322d5A6+TQVsvqrynmpbP2NZNdfjFY
	 HQAWaEIM9/J7L2tKvpYHTizB+zg48m3kPWY4Wvd8uDiC9rfSY9S0dxNhuJYdREEY2bHEt
	 3aMIun3U6d9aadbTpS9orIrHLiVToeOn5ZIOUWEA+0JtuhmlSghIawJBxHCkxnVP2XF3+
	 /f6lt+IzeXUknMKyDzyZaO5TTRHRr3knU9ujOxhp5C0vZqZXB/X8A2JWlnpspAe56Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
	b=iyhOP9UdJEy7HV63/CGBHcnw4orp5sK7kPagWzbGq4xNGee3kfEByZx6iSRqmTmHhOMZ
	 6pvX4qBSDTFC1Xsz0SHeALQck5387Xk2xzlwxYmGc/bDcwV947KDdTlfPbIvujG3+1Tbx
	 pWvO8vfMEV29IabI2HibIIKECMfuHIS7O/XR2YMTdk0U5QF3japeopw4rwQIrWyy4UNcV
	 IrDjcjc8oyErU0i8+ek9chxPLfBGnyrH3oMA/NAz9V9dOJHKSQImOABIkO0Snt0C6Sjea
	 w0KkxKu85WgnUynOcnSBn0rKGfwL5td2RugQLGvZG3lKg4hICyp4YSqIREH98UHN+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj5kGGCc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyJ2YsZe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E41A606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E41A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj5kGGCc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyJ2YsZe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtVfH1538622
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:27:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=; b=Pj5kGGCcfclLo8ar
	Ft9MTTRp26gTY64L1KY/u1mdyKUGTyUPagXu6U/wdQPo5+e1hGsEGJlCIFNB2yDf
	jmAqdC9nbEzb8YEx7/B52U+6uuZg9bbbIFRJJ1cPHHG/2PbOtBKkgI8wrZLx6Z7C
	u5QnD+b9Nu9Gqmk3sUklWjyCU45Ap+aX3/npoZ5TVJ3mOdurcCyd6/FQhTA9sH7o
	H+v5KVW6P5ZibRNRHeEGWQnW1Aks178jNdQQM/u1lOwVRTfblkV2eU4F7xCtpsxw
	iMGKK36WxWd4ZyXSL5DrQYvsckpg552/r98874hZo7RPILDplX/MPmLBzdaabRMM
	WTVHfg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kr9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:27:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f731a544d6so114127975ad.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798716445; x=1799321245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
        b=XyJ2YsZebKR5LFUZ92RhNfnB4RavcsWr72jY1zETVaAGifQSIUjBKh0rUmJg+T5MXd
         zlEnRVCNcCL3390dNdUbKxRps3r45zBACM61vdO/UUoq3Co5cTSl6mMUDfASoqWmi+RE
         Dc9W1PcxDKncleDdRdoh/tv2n2AXmMS6SOfoIrDZxaV8zunA1wspNggJ0zA3AgKs2FSg
         fAs5R+ClUnBWJ6a/iAhYzKEWCgRldS4eo4wPv3kJJG+eca6UoGXZ7oBYB5KDkX0WYdSt
         rZA9TFbWy5OsEAN/R4iKNRxTQ1/ptHoQrObNV1JM0SwWwqFTK/Nn54SuNlTIyN8Y5vFK
         ekrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716445; x=1799321245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
        b=K6pdNzg2wWxbbOFnOaGPB4BWa/E59zMzQkYIKlx9KhLtBsGQ1rDxA9jDOGX2SK7zpp
         Zg/H6+DMqPLdRF/bd/M/to1BYHHPsHqaR/mRDeeVTZ1qSj0gDgst/UQJezKtLE2Z1aEZ
         mCewhy8RsRDxSmcAzAn8cWUynbZwdJ+IyQa/QYTkVlkQDQbc/SDnECea0c6AfAyCsQ9B
         YWj2Rz0m0+Crsz/KRFE8CIeME0Emc5v4NJsJCo8/c41uTw0Vy7++ffUe7010kbnC5dO/
         6Maq2JbqsnsxWS/4aHY9Z7FQqfZKqvoCu32+HNmpjsAV3tdW87Bo4/NxALtOe4L+gMio
         YeKw==
X-Forwarded-Encrypted: i=1; AL+hErFNCnDd7Wsn5G3xkKjeECv/nkk8/iV4/vGN/Z6B7wxsE8OhLklFIBA3LIIqj5yie0HKn2v/aZ89eGig@vger.kernel.org
X-Gm-Message-State: AB4q+uGHkmRJwYTU0bFTUrsv5J0vPofi8FClFAepjxcAr1wi8JuPuA/y
	2gKo3Hwq5zvl6lHGESZw/QpaSeDUnTJxtv9i+a55Or4RrIwbcOibLByDwu2h01c9PbwAh+GJJtb
	o0Nvnr4RRFq+wEq7tbJfgFu7ysJXOuzD0Wi389qjlPG/awRYGeMfQz8JYHF6d5OKA
X-Gm-Gg: AZFdTZfCd+O9m0jInkHVpXW4zAXyhup/uP+iCtQKkB0sfEwr0h+ZWVz8pbVWpx97COL
	KH3Bnkq2+b45p+ilvKu7Rji12k4uBZz738xhAufTPVQbml9bfIPf+ScdO6TcbEKzs2fEqPo1ods
	Ss8Nz9ukEDClQND1dAuMhM/kw9xzBxPB0KkKxCESVxpTYYAR1SWwjc5iTfS+R+36wEQp/z+3eL5
	a9lvriK3Epa973YcUUmUk04GohM+OZ3vuo3aRKbxdrKybhOLf1mt3vwakdta4DKWzgvDYisnvvH
	PWxc2P7SZSIubYDPcBM9p9IvRiLkPEKCj3wF1i67eJc/HMEXs7f0gfEBYkZ0z25AtTQlyzAPXTo
	e8PWenmP6cC2UQq1WBbGIlh3DC2l65OHVnkRZLJE4MfOhowbEeOkStFEgVs7ElRA7U7Mclq2AQh
	hWBPAjhkil/3DlTiBNkioKtAnBQjeMXCDd/90v2tOIJm7YEkz4vvfDVrbaMrRqXzvcCpQbZqxBn
	jUJ
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr249306905ad.42.1798716445052;
        Thu, 31 Dec 2026 03:27:25 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr249306745ad.42.1798716444559;
        Thu, 31 Dec 2026 03:27:24 -0800 (PST)
Received: from [10.79.117.97] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm170330915ad.47.2026.12.31.03.27.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:27:24 -0800 (PST)
Message-ID: <c38bc02d-c694-4c83-ae94-a5a0496c0834@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:57:18 +0530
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
Subject: Re: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for Glymur
 boards
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NVZe1PuQ9HfM15fz3ihFX7ALwcBDCk8q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfX3EU/6+gtHTSW
 p/KEQguCBb4/Vw/HsPF6v9dHf1b+guVqrLQxS1Bws5SzWLK8Yag/yeRnwoRqAua/gBpB+E6X7hY
 LDb2LzQakzbilXec/ENKgjjtMRUDi2g=
X-Proofpoint-ORIG-GUID: NVZe1PuQ9HfM15fz3ihFX7ALwcBDCk8q
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b363c1e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Eqvt2jLpX7t1LZFotqkA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfXzM7BVJV8UM6t
 B3DoT6EERigIlm7HPcSHLI9WTqgPgFM7HKnqwu5pkqSD4i08UxD4lZ/pNnGWXVgYNRyjPj+WMBW
 Pbgg4wrW9cI1489/YKQ9JHlHFsPj6/U7X7WIgjU1is1kOt3r+eqGltA0ZQTzUu2GqIh8ALqhW3G
 6ddrYtxFAr2joX4n5Fnu1TvlFvN/lIt4x/IDkl21/S2uRSbosvQ363BcxWvnCwAr1DkkQ9gUKsR
 ffn/hbwRwLFw645dNDrUNOHg2TZka/7XR4BwTfaFpGCakwd8Cd3CdMOhB4SIx91pJRkRmdYbw3/
 oRbOTiAE2tNiiXYY2J7o5vkffHPP8usSGMcvYRcIOnMOnvUHGG9twyUxaI0oq8AZ0KfUr29rQyM
 89fdSw35NZF6vQNGZ5G/7I8v64MBvFjzm+faLPsl0Wv7cVUKZX937P3gO93dRLeqEshAWHouGC3
 AKYM7KKakh4UFbmqJZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310045

On 12/31/2026 3:21 PM, Jishnu Prakash wrote:
> Add the ADC channels under the PMK8850 ADC node for the
> other PMICs on the board with ADC peripherals. This includes
> voltage reference, die temperature and VPH power channels
> per PMIC.
> 
> Add a thermal zone corresponding to the PMK8850 xo_therm
> ADC thermistor channel to enable temperature monitoring.
> 
> Also add io-channels and io-channel-names properties to the
> temp_alarm nodes so that they can get temperature reading
> from the newly added ADC die_temp channels.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 +++++
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++++
>  arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
>  arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
>  5 files changed, 261 insertions(+)
> 

Tested on Glymur-CRD
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

[...]

