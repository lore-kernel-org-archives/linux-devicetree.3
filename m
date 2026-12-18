Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600334;
	b=baIxoUf+Mv3zh45l2Tbc7RaRLUQ9cXtrAT2CYgCViF7E8EOZHYQMT9V01u4K2K6xUTTd
	 7yCbXrMk+4yMn8njayUHSaL1TCcVDMyxii7EIsRfi/X9n5ORYvN5I+RgVpR9jBU9pAMPL
	 oVNMK+hIPb8Qrz9KA3DTC2qFBuy34YEy9LD7LGIz6DLvsF2dYeXABOhXIhq5koHk03cZR
	 ZVmGVuh11GEotBKBWG/fm8K8Z7CrfCK1D43m9YWJHZz7mscsyzaDCkd83IpyN/5NC8G0B
	 I807ZWWThSjMZoQ0pCqU9rWVtHR4pnuv5/jswXHjVetKQzBvH3ikUe7tl1/jKwY9QGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
	b=CjYJnnA2q2LjWIuOy/JYaxhyQPwOLghPgVLIu1cTFiIbqCD3znJ/6gsPDxH5warkfEwk
	 GDD5hT7VI4yVQUfBNpNp4wm5MYLPUjM2s1hjMBVnpUIhG4+q7AcOLZ6kFGuvBXU74vp/Y
	 KoztQjHHu4k+fgDolpxzjO2sUMLj35WlXpT34080GjPy5NY1FF8ajBZigq2LuJRMjzYvu
	 JnVY23+bTw+RNAF8IKNAV1Vi8WBkGfiNYIyUY5lUmiZ7Cc5D9iDzJ7pmv7bLkYCiyQ90o
	 fNFF/9FE5f0yKlFLw/QiXGRK1H85f9ExwIjHGO3yEdLLAPQ2kMz2BVYv6fCKLj6q+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A16wq0wi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F87J0xm1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96503606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96503606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A16wq0wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F87J0xm1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg0e11084112
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=; b=A16wq0wiEDC7yklX
	CvZCQ4rBL4if0yE+F1KEo0PRUlZY/OVdSkLUog2qk3m+oFr+5TDY1gWbI4LmRPus
	guB4zry6xSV08ZiAfx+JKumJAcp9mjq4cBI4Yq8+8rcke7oLeRw6khLQ2wZUExx/
	yBnyWMU56cwVs8xZM1ItOnIM/mf4G7zOwn+06RH4a6VznoEKLbrGfUGmbClxitIZ
	J+QYYEGemaZV0SawRzNth33KL6OBmmovfmG58XS7QkrutYkY/nqGC2Yta3cbIe0y
	has4sWvt3A/ZDscH/+Wrc8b2Lgi76WQmwGI8o9s2YKCodrayrx45xagSbsBzDHno
	cfqu/A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbw29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:32 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136b8dso127521a12.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600332; x=1798205132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
        b=F87J0xm1S4dKnZWOnL1aCWb5PhXqLgro5O5K8yhiFHnrRsb1Qc17HcbsGqgdJfEN54
         w3moNpSUUiKHdFFR+qHLIYqogGBj1aaMR3ylviobLxO1P6VLWeJIRKh4BrLfBobWThi8
         9Ijxv4EzmiNwlZ626II5FPMVd3udwhz8L2I66YQOOeuwWXHeHA+Mhmn3grtFlhTbJpsc
         Pn1iBl8rUzjQZsRyu3En2EjccoO6L+dD9rRAqRmqaWWHdXtdEJnyFM21c/YmN6dKjZXM
         gT2HPmvXclSR96M0L75+RBW702anDhBA4Ee3qrzuepTEc2iqyU/K+LWCoXpXF5N9Yxgd
         MCMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600332; x=1798205132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
        b=u+Y0yEsuNsfHH0TtYq/5uT5c09pfZJEiOHB2WNZ5TQ9kOCT+zK3HZMYvWJcBZR+zD0
         mcBO6RlFhZgZhytwGmvRYqcbTeyOm812UmW24S20EE/uSidCksCQGmjcgzTihNq/G3nE
         pLxQhAOOpq8dU3t4rA9vwT7pmj8z0cumBeM6ni5HvRfFqvSy1/fbQeSAxKpMT5Bqbm6t
         DHJFLnpDWgVFfUl9cXZbHy3bG9922RRKVK0BkLz/uJU2WwQG77yDMwi3eMUeb7pdpdex
         KuA+6ZgbUlSqRb2CfgZSowjWk41aPJJSO/Mz3qeGOFyHpCTBzzccBkjrRar6O+8if2bB
         tnAQ==
X-Forwarded-Encrypted: i=1; AL+hErGk2rRkzHns6TPZinU2SJYTASCW2t6FE6Oz+apIy4LyBS0XfyFl74ZjEVruk0U9oFZlaLQNwa0omw7a@vger.kernel.org
X-Gm-Message-State: AB4q+uFWRHNZ5+OGUmnOBaS38/5ZBmYwj4I0xJ7k6N1ypN4FFx702jwy
	vrKFTkSeW9HdYYUk0xULgHml57AA2cG7tJcUFtCqF/qUaTxniH1QZ+DacEvqEUlCps9+OZvXXU2
	unObWZKQSzDK7gJzyYH6ZEBYCrVqcDJ2WyN/rrAJFt7fkTKkXnyfRlfPLpZBhhyT8
X-Gm-Gg: AZFdTZcCVGeFLqoJDii4D64QZoyhKF6liHWNPYa9KuPnwHQxoWU+5SV2YnQVTXdSCFk
	laquL0q8BWuEf6BsqJFWzna6nLVh/fs28BqVDU7/LgbjzUbpa8D8uVp+3FjgpGS/7462FdqpgPz
	S+yTA9EWGB8VYiMv7ejJkuOtws47ji1cRHnnq1wNLzOzDm+rDRqLEycfQ0UN0kR/rR7ZaoCSbHp
	7VaPdb5LvHSF+Svx9SPGgsZnzpiPScEF3QxFmGG8eGl1kY68639dzmE8ojvhDA9G9/txiL9tPPn
	lYfJG1eBBUsizxNGdsnj3XlZTlHRIg2TRevq6/CpPGmMz78ZSvzESQ9qOVhZ+DSACpa1H93SIlK
	UWqcJAh28EcR1lnUMpYCU8FDNECW/wMmrCcpg8vYJdoBUbM/m5+X6XCeQwHz6fQTMmOrAUjmfD2
	trU7hF4VJEW+Ln
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b98f67934amr1587534a91.17.1797600331527;
        Fri, 18 Dec 2026 05:25:31 -0800 (PST)
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b98f67934amr1587523a91.17.1797600331017;
        Fri, 18 Dec 2026 05:25:31 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm11368665b3a.56.2026.12.18.05.25.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:30 -0800 (PST)
Message-ID: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:55:26 +0530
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
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277762@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX+VGN3uGeY5zs
 QblLPMyr/UrykgDLmriERs/F1TTUhhSEUyi89HYfGmt2mHjB0+OXSpGsi47pbscjzXo5MdCj7Ka
 YQZUAU+8+VkA7xDSHb4rfYmh2nahGJdlQ2Y9zLxFJOoeJwa1NmsbgBO+YcXuitxLgYAsOkXgSQT
 yJ/vR8xM65zXvNaWS7cfCeSNXgZyJJuoZvLQnmjvg+ppmmy+rgbISzYV6T0FFHV+DCy4IVSJoq6
 hJmcuxX1oj1I5QSkqtLuPtZBzZsqlYup2Wpc+wKg4iHCuociB6FtLQimNel6ckDDBpRmaNKqBPv
 DY/WzkqqVx3Q28SsXp1sUgyLGEQh5dV7x64JFWdLu55rFPRxlADyg209+XpgMv19IP088JENSAb
 gZSnTnSQyhFVA+vLVyZHpTU/8iHRmDPywkD6ndglYo8FROoyfLHbhfQxg1NfLf6QHWAO/IcTASq
 Ml0pYXhnCFu5Yq+M/3Q==
X-Proofpoint-ORIG-GUID: WdpIGFEXm_NzmPNTsyt4GRc0OY_B9LXo
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25344c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wagSx8mppmel3z3lW08A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX6V1CWoSHWvYe
 ibeWJKrEs34qF+zQjEgOhJ5vDccWBp2SE9SDjvzZXG4dJWDbOwOnOx1GnsbmGIPwXbt5kPvvsvn
 ERPNk75FReRSkiASgBaoa1JzkQzTyEk=
X-Proofpoint-GUID: WdpIGFEXm_NzmPNTsyt4GRc0OY_B9LXo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053


On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
>    in commit log
> --
>
> commit bce373502b4fdc78ed508e2029c78b12507c0e67
> Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
>
> dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
>
> This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> devicetree binding.
>
>> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
>> differences against SM8750 (v12.0):
>>   - Added additional DSPP blocks
>>   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
>>   - Added one more DP
> [Severity: Low]
> Is the SM8750 interface comparison accurate?
>
> sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
As per the Pakala DPU block diagram, INTF_5 is present.
>
