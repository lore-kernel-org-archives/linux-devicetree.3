Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313227;
	b=bQ1LcqHgAHgbjxbV3XeFuIHTrBZ5Ei7+UfPWUieQVvKQVore86ZdmvoxSi8cE50WFVTl
	 9PTOCuHY3JZib8xkRN/7HGmqrc7MZxF8ApZ0OMkn63Lm36jf4hBI9d8mW+67XpYCcVa/+
	 /Q6AQHldAHmOZ03Zc28ZgKnFDNlslQGl2DsagJHH9HUY1RE1Lm1VwiSRD1QA/juaixWwn
	 CaRCLFhl1BCychXXD2AUha/TpZBtgeuan2YDQk1ZW3nBPIWAtEGZ2XS5x4hdzU3qsbnqa
	 4p6xjSgHVVhzBBaR7EUoaPlIaU4DPFTWJZ7w+Kj6xxvUznR9QUozUcaYQ5S+uubKsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
	b=lKdQFrqYx/UfAeqlK+ea6YOsqul3EvdQuRiKyEUSF/xOVsiu8VCGrgZy9txNQnht71Zn
	 WCUgfbmm6L/nMWn7ojXlqT4RwOwNA3Wvz146BoHy8WCJuMHrmjUgfkIV5NbVFODAqP4cz
	 +VPBoY8MKUWqGMsBIgqBcG3teTsy2MNn1lj/1+lYWABdqqsxCWrFMiXF/TwYeQjg74xYH
	 1CdUjpzzv61fr0ivHsRj5QOwCZY/e4PHEpILF2+DwF3MbTDpiiA0kNF8HCzv1RRValtk/
	 O44xMfBrLJBiZPEpSPbdD/omd7sXuB3Jqc/FaR2b78bsMtwvwTKxtO1fqbPlOZdoDMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+KBTqHJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8030606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8030606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+KBTqHJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmKIH165223
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 15:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=; b=ViUrK+mX0Zmrx/am
	syqnBASB2OH/Ir+6cS6UFWTA9OIDLZl7XBsHqHeVD78/3sXSQy4gmiK1X4etarvf
	zjVnSMba5Efw21v68UKRuRuXv39N6hWl5GBl+JuqklvTuBHnftfWgdJUr8ESQCls
	hmx6e5Snb7lyWPxhu03h90gFU+2o0KXRE7O3pcpg6ATc4LRHb/43cuWmWxU297yO
	HApbSZUUOltHTczrlwr9eQ99Ei63F6csObd/uh0C74qDn/DeHmJiCylxA0uAGW72
	bu7OVo8H63WbfYaqp1Tb+kdHTyddJuD4lky2mrFkuHnmeQNc8vVBG8SyVXO4k564
	L+IKGQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a3hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 15:53:45 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso3864544a91.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313225; x=1796918025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=Z+KBTqHJ0a2zXigtr1lebFZ13VZBbK7YNBmsFoz55vnoyW58jgu35JUloLLHlRZpEV
         OBFsSSm1BVGnqxXH/cwDbmbL09WOQjFsDJwYbj7MyXyZQfo7PB5yJ3KrV9x97k2khqBN
         IYwiZPWIKErK2MJAhmlcyuoDJAQHJgvNwy1fUOG/tGPm/rddKqnNEd64c3i1CHA0Xj1H
         +hnaL5si1cjcZFihsuVU9pb4UptFMkogWK+n75lWxqRB84sXN4ms0bR0GXCAdJmqCgt5
         5t8Hw3ERXLCbOyfNQZsAxUdZ7qMpogb9soAQIDfSY2CPNW1Ebf70jz1CxC+CFt6snhin
         /AYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313225; x=1796918025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=MDZh7zg821VAjmg3ZULUVRCpMIAQZtEGFPEm6fcgcUZRARFRlgFK1o7OXm+A9A9axr
         bAiNUqIQFw+KbK6ByA9ZC2eN0wjn2gN8duF7QqxLnyNN2xXnc1wRuS08WyCXHHaoyF8j
         KWzpmajrSx9uaHGEIgUXTCqX/Qnb7PM3fwms5PsvG1sBciZcarlr+xjGWjkFgoRdO+Iy
         gu93+XPQPCplN2DEd1PmmlQ9wlTpZb5Xt8EjaG5zALSY0vSuLG4/0HixpvB2TROrMuGd
         NAtYElkxsQXp6qGL4e0vQJyY3jISWkzWFVhJ9jzMAligByVRz5SorVHfAhvb62EPW9jM
         kr3A==
X-Forwarded-Encrypted: i=1; AL+hErH0OFyISdW0ZMD8bGPmx5K/MYT2YKdfyj75vLGSHGYzR4v/Pezt/aNB+RhjpbNjcMNgkoeHc09jqzJg@vger.kernel.org
X-Gm-Message-State: APuU4Z+uXlXG20SrzCu0nkWeUZT/Tnk9tKgguGooyVZ9LaIJPyEQ4cnr
	XK8df/56MyS+8NKi6J4QHTpw8ap1C78oPdejsnCvXsRwaOif9JuqavwyU2zn/puwOv3dfrG/hb8
	6aL5ocWqNbsbqFW9bpOuVQ+jlmSaurXl8ZIkOz9PKgMAu6ygf2+cNG3VXOnjWxk4q
X-Gm-Gg: AZFdTZcGE+FEVVEYKQCSFw8KeJ0rvKNfMFvLU3/1HQ9ZOAvi1LvB91khdUU0tUZUe+g
	WBwUqwmx4fdL8VHvMkdwesFBH/ZenZnjSg+ltLOZUudwvBOYbOZfjVmQ7YKtU0DsAiV1pec7pXN
	0M9GxD2OB+H8/5lo1J8grCJ7Vu2NfRAA43UvfGKV2MXT5twtV8lXAbSqxEowt50zNk26CDHR1Qw
	p5Td4ok9ez1idDVkueW0dqPJU0vUVeFeO+DqLMMc0A9C3d4QCQzKKmBQujkYIjZV63B9qgSBjSh
	4bLwSzk8zOfKFGypHlKC8oOzigkHHESxZ/6A0Ju+s2KuxcfMLAYM5BCXv2qgr2zF5i/dKTY/ubE
	OPG833CE7hk/UPC3dXnMI25Ym18f1NUvmy4AG9a5hDkENCKAGFlSN8cJfhGAwkJhcOsnUlAx9hf
	cjuvbBpwc=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917443a91.40.1796313225261;
        Thu, 03 Dec 2026 07:53:45 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917420a91.40.1796313224718;
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm4926819a91.6.2026.12.03.07.53.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Message-ID: <e674cc25-756c-4c99-b5a1-8bfaa6dc4406@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:36 +0530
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
Subject: Re: [PATCH v5 3/7] regulator: pm8008: Add mode voting support for
 PM8010
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-3-5626ba17c0fb@oss.qualcomm.com>
 <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b119089 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KEgvAH4nosCLr4WuvhoA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: ggVLzD21JmLny-Q-yT4p3SD8yXDCKpdE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX8+wD80HJtkpw
 bcps11mDMDvgPm0eeAqo/2AExg1qCWlxzuMSlCVvba8XcY8upjj2I57rwnrr7EaTiQzy7TkP0DM
 UfzDckaGvHAkAa+SQSypU0bZKGbUIdcYetBDdB09v9gdeeqekA/hA6o/4Y2mT4WPbH2TSrooqqK
 P2QOSPDAj9aDgd50VZv0g3kcnMxw4y/SBJWQRlUBXzCSDdOdEe5LIgnJCmytwnXSbouTgHrxSQq
 +GNLglnfMUA0Yiro54M/zapY9wXgRPqH1MDTuNR28Cud2d2akuZampQIBqUXbSaAlPiYWxxXEyw
 ccdt7+3bSEo5gOkuanBcVFmMLFZfzPnijfiq6FgThIZ1N9ADQyPrjma7mRDRufm5yBugWyHtlTr
 YXiNDffDlkzwW2NQ60+ZkcaBltEdrSYvRT2jtfNI8IOAfC9Uphi5Vc7RE8toeOYMTiVGGtuHeBQ
 W150r7etoE2q4pC/07w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXwk2ShTX6yOqk
 pTAoyGA5moE4sySi/dCR/KSd40hzb+EaFhQ5Vk0TusGlgAYsX5Aswo+2ukazLt0hkpUeFBTKs/Q
 +jWxHPgTKB0Ev5NhBqs5zoly01wRmDw=
X-Proofpoint-GUID: ggVLzD21JmLny-Q-yT4p3SD8yXDCKpdE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
>> using the mode control and status registers to allow clients to vote
>> for LDO modes. Mode voting is supported for L1 and L2 alone of PM8010
>> LDOs and not supported for any of the PM8008 LDOs.
> 
>> +static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
>> +{
>> +	switch (mode) {
>> +	case REGULATOR_MODE_NORMAL:
>> +	case REGULATOR_MODE_IDLE:
>> +		return mode;
> 
> These values would need documenting in the binding (or use the existing
> HPM and LPM values and map them, LPM at least looks appropriate).

Yes, I'll add a patch to add new dt-binding macros for PM8010 modes
and document them.

Thanks,
Jishnu


> 

