Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588438;
	b=zgljrqu7RSAaGpmomuRKBFlOMb4oG3QYVUU3yEOynWwL7zbxERd4QhR6zEEWZF5cVGos
	 OZe9lznNMoC6HxNiUNOB7cdVSGJ9QEFa6gvdH6Yw2kpu+GNTlZ7oRiOEMV7XDUSRf9NdN
	 mHyacilB7X/pyLDOlZAIZkjRuKRbK+y/BCImRsXbUEwkJCtml03Rf3iV1X5hRRMEq2kCH
	 9aSh48uwAZiyaR5eEJF3eMroFUJh6NKWMqQ5FKnDI3xBp/GpnBUXQTpjKrnkWL7Ui4sdO
	 J24+5ObXdeFesQjfERmKVWPL6WqSK6lo1yyORjwVF6s16F2LQeFAC4xT0eg2CD2cW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
	b=Ly7myDhVOr5wARgO+1ncqM0ec9FYjd/5Jvoae2fSv7D6s+N9PGgCJBHO6eHaoDrZNDVv
	 dEG0jUnFhteiceuZsS6/cg5YTuRQRSI7oX+brZl37QSd85+VRtB8XiStZ8BTz5voZJ8g9
	 6vpgxOjWTGFPNnaAVRZm3ffyXZLQLjpIsLrrYcFQCJ8AXCUVPeDvFdlvL3RsB0eUEXJyr
	 mmoHswPiFusao3JSkhgoNcglBTXkd5ZT++2be5Ic4dqY/w9lD6xZKqi4/Myhe6Jj7JWFg
	 0nB7ij5/k+5P0dYlfxpnctCGx56YfIMmIJ7kde1WrsNgFgMMjIKtiI30ShiTiEKuGKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cBx+P3/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539DA606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBx+P3/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvtO1844573
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=; b=cBx+P3/yUJ7sWo6Q
	sauD3iSsk0BTSjMS/OyVwadID+Zz9mh7uWrIuTfxAGtXFH8PBhHOkh8+AfkDsJm5
	sY0Au8yqrVI86SzetlF9I8uBdbgCn/kOKqDmndx/e2WSPf5OyCtUpriCv2U4sMc6
	LaT7/bLB3CLH4OyGaisI2YpXS2/1efIk0rhtzm5Tam5Anlty3BGK/M3qo1uMFC3n
	Pb+k9keI5umRhK9s0Z+XLSCUin8dOnS1qbJ6GCNCKBA+hGKO+5sAymKmmfQvqPEn
	hGREcMx8+cSXs2i15x4tyFGJRUCftUx9f4eCuxzdZSaWDJAL+4uwGCiENj1b/HQG
	PaKY3A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0x2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1460085a91.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588436; x=1798193236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=JMJw0r1x4Mzlh7px3Z2/d6ZCo0mE8mw5TonU929qJ26aE7DOaQIgtH2WLOWhtZIKeC
         fhcsSrcbcmKGAN9ra2t+1Jwk7kbHBdlSbuUDVdiPU15GifBenjAWpFow0WjUAE68ZDhT
         0RKIykKu/8ICjQrbFaYYMK9/b6GG7cb+Zv/0FU6ma5DeIsvM2ngNmJxK4hilI35juB3o
         Qt3wY/DIgx0pL+9xv9C2bzXrEuYeNzG1UpGkkeL/pjFxxdKi6YbhtCGD+j368BfQXD0M
         0lDn8mWNURt8te1DvSXyNUrrmeGCw5CT8crRZc9w9feZgmzw93B0SIXeYDwaqH3woYzi
         Ea+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588436; x=1798193236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=n6Qya833cL0yfVNRC0rHRDDy0H5ksTVm83uFz/N55RT9xZBasDzat6opJ4xkmjBQnN
         mqXfsD5w8gc2Q2gfmx/JuFfJI0Wj/AmHsXCs0VGxP3C7SSJMj6uDA9CWFXZxPfi84ILR
         tjFCejlrW06pzhqK9i/6fPSowWzmEI+MsUouOBcpCAWBC6F8cxQyErGnOW8Tck1oE8fD
         xbdJmk745XWsBxx/fBT3htsZzaRC01t1zDhh01nYMDXOgXxrGUG0tUzEMrbR6d/snt7o
         zaFFpx+0cT4zyh4iJIMRbXivQC5kXCr7HUCoFYD/PDiqUp2dyfG0mBdZe5nX+kDswwwv
         PCmw==
X-Forwarded-Encrypted: i=1; AL+hErHUkOS3q4LNzIwgjjCt0ihni1bQo+UHXoLYdbMtvhL/3Fs7VpXRLUz/5gVcRofHndkkedMYwefw+E4h@vger.kernel.org
X-Gm-Message-State: AB4q+uHHDNxlEVuixEt8xiNMdkNpjjMCUMGEuYrIGBmR7pznliBN5AMT
	1abQfkq6m+CdfFeoHX1d6JZTJIeva8FvhcAukjAyMxXEnXeCGYsFrQEh9IY8wF21RekSi7iqzpt
	nQbDCUrRLgbsvkSZA6YOU103JtAsVcnROkMBCFlKOKUvSRtkGWy0irxOxwHwnHUCF
X-Gm-Gg: AZFdTZemt6KGny1me5WCVvnMCe6R/W1fhsnY2+xuukdIOeReGUJ7Xh5wPdJI/3BVcba
	hhMOLhPMS5IRbei1WbfdlFw6OLTKcUbvb5dm5WIuP/J316Oi7AGd+Z1HbrtAgkaRTdxzn9QwJ/P
	SJk/nLGlVhSk5Zj+c2uiyQ3DpFpKLjo46KxYLMRb0bHQgkmM2G6mM5dyH3uu+2gRcUT4Gzw0XA5
	CySlXW6lu/fMWTJiLTisRchFTNSMO3FEro9eBMrnhz5yjnSC7BfK7q1ftOlVKZySGDZmlZFQC+Q
	gPTaUnt/U+3z3v2XGYbhHrQtF7dRhFG9ZQ6VsPwZPpq0KDMz09N61q4qabrt8CUDyIL6tcTBO2W
	6AAt4kqg4vOBcmgEnY6PyTm9qsSojjM1r35pmy2jJvLHF8Wu2QhXBK+2NbIwoRRDpBGy4gqV6E0
	pSjUYi4aJtk60=
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909072a91.62.1797588436307;
        Fri, 18 Dec 2026 02:07:16 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909028a91.62.1797588435758;
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm21212413a91.15.2026.12.18.02.07.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Message-ID: <e7d77d85-9027-47e2-b028-f4c2d4f9d1dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:37:05 +0530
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: m6vqLUBybMIP8Ap2XslzyY1MtPxSSt94
X-Proofpoint-ORIG-GUID: m6vqLUBybMIP8Ap2XslzyY1MtPxSSt94
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9rq/iaSemqsu
 YVb6+4xsk41+NkmBGmoI0f3vMVl4L36Dyu572SpNSlSsvjq32tRDhE158hyg1WE2V4lqMQl2x8S
 S5N+mcJjcSJ9XNw3V1UgiRMpWo6T9b3odKofUdw7tDTIgKHY24lrw7Z/yGbWIeYXnZOrxRezn5o
 s7MlHInojP4QIrasm9sCGVvl7lH0xZ0Dkj3RXfzhSEM1b2FtXg/vdmDKnHMkQrRYLIqh6jCSDzK
 zcO6Jz0h3EgtJljVtLENCaC1mVeWi8etn7VNSEHYruJ2Tz3/tCzyg0Lv9QYXdwMKqz0h4jpnPla
 Dedo0NkWkDzNMJ/bN1fJdVdtEFOAML+2SN4YGPuKaMrV7WuWs47D7p2RJDiaHZbjNZJNzFwiRrU
 u5ur9A5Ck5I0iRl7xyjSX5YoKe8uyhlbcNGt/zQHgbX/OHDmK7kPAp28671EwXnQ95KZvWX7q6i
 XvIJ3Wd5hPpLxCDctyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9ZOFVEW2KY4k
 6t0vO6tAEar9s9zU4C5MEAkd6m16PLGbmJ2D6lSF81mnqy8z92mt/YYIBMjJHGcj3L5nawUp8xj
 M+SByuokFUHTvhAqEBl+UczZFhN+ug0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2505d5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=xzrjMoarT9B4oULE4vgA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/15/2026 8:48 PM, Konrad Dybcio wrote:
>>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>>  {
>> +	const struct qcom_cc_desc *desc;
>>  	int ret;
>>  
>> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
>> +	desc = of_device_get_match_data(&pdev->dev);
> Since it looks like a v3 is coming, please add a 
> 
> if (!desc)
> 	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");
> 

Will take care in next patch.


-- 
Thanks,
Taniya Das

