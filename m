Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204905;
	b=pPKfadMlbb5P/eB6FwaH/Atmb6KNbmuW7k6GyeuuvvtCFlwreS57bK15+iyFFbIfk+Cd
	 llitJTDpSK8OBiAxqOD0SpjK2FaR4zOtQqkPZ/TUIj6NbZ/2EO310ggtT+M+QMIeNqvQi
	 nqVIjl1bMwDGHEyO7BVSK0M65u4fhJsTJ5a1X69oJ/oqAtVyRVeAiJQ4UoyiNVU/TRLiC
	 Ns5L0ga7UBzKSj69vgipAM8CFykxdmFnLNBjuh1iDuH7agiHOym3pyufUdNmnrvJy/6q1
	 KKCsGnEo1Pd5TjlkYbO+m8IUhjE9uqdqjyzAKEBaLKPOq2/HU/vbuVvNHG1cfJDQu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
	b=pmHfOVbaPt4aVZCTfYmd4p2+aKHp4B3wzqdm2rDN0XbMSC/4XCVcoIV+U6Fv2cVaBxz5
	 VAjVINlVR16RTfW/aWnZhDU4Lg4PW7zEno5aF6eL2Kez/U/bROzwVEZCA+FlJCuSQKCO0
	 QptWMg65Cw9HWsSBgDS1c5dF7Onccdq4hfBTklLPkRSZZSUsdeANli8ODwWAvWuYUQfpA
	 dHCdjBVK7SS5c32qzjh7lSi0lO7v81gSShmcgjwdwId88jQlB31t0oW2NNstp+5NEROL8
	 4owlJfY1iJhK+yHCtlw7YuSJXPrzseNIsZod6mzvQ5rZyfTE0lL7R1hktu1MTi1Wwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLMD5ebQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ENdZQHV3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2151606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2151606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLMD5ebQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ENdZQHV3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9ZR018888
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=; b=iLMD5ebQZUF2ePTE
	U0tN2ZQrxm0GGhzuyvtPD5VFVNDLbj5xN63FlKt6yt8Wpr6DYjQylewPAkTaLkY5
	AoMIhwpFuYBUPm5Wqs2xm2p7wLu9OvRcVggVg07FRWNwYgkfGZssGr0KQcDZtmWm
	nTosst7/CwmjUGk+wmBj9PbFIZtcL+6QTatxNeiXHksiCTyZDvnnzG7NPw2igmLE
	Vbb8KbDyPGes68yzGGGDh+X+F3AVt1TL2/EC6gOx6N59eswnpbahhYVDgz9CMK3g
	QmequQs4LvgOU/cSmDwmcbtWZeN7c/L0MGkvrViaIXbn3rykRbuion3tfABRbd9w
	riKIYg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0av6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:48:23 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92108bbec59so15192546d6.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204903; x=1796809703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
        b=ENdZQHV3eWeTUathDlMZ6wYB92PGNu9K+vioY0AUYkgwtnZfmzkqQ41+u/ajm/QLc9
         xwYmoQbh9rAd0P94QEYqIUVNlVnZWmdiBROSmwnuhcD1/k6ZHMpJF2DsdkMKC0SKhuCM
         5+3Uuysqa+13T6CI58Fm7HYqT0yTjvLncbeHmv6kcfr0b6pAuMOKSePlMr9MR0n279Ha
         nE6Gj7Ufzh4roTG0/x/IXLDlUzwN7Q1Sq1nR1ez+kGuGky5lcqStvimwiS6OUVqD51F5
         sfzaYbDRFGof+Mpjzmqyg7/T8gGvlnJErDTE1tYmiljuC75s/tJF+dklHuzPjsKNUm59
         ZNGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204903; x=1796809703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
        b=mDwXgGCKx1CPimbClX70nz/NYTKWAFq87cs6m8cBAu0pKF2C+w2NfdzbtselonGMJk
         Hbdw4x7gSvpiB6PcEbYOenXqf+fLMGV1xoSWnAzL0TDkICHZn1bzFC0C8a6nghxUM1Cl
         oCJ9pai2ElrZcP6r/dilKWftwXArUywxt5gWad+yN5zzwdew7YOVfPQdqF2AHLSU7KJc
         P3C4vfoI7jz6aXBVn/IazfJCtcQp0YEZGbNIO7oTKsgKt8dtcv6731v2AtFYFD1BFIDm
         Rz3182yRVJXMtBN9/BFr+vno/J0bw0iT9KtRF2R0w3XhhkqNSR09//Nctu5fNX74go7C
         9cHg==
X-Forwarded-Encrypted: i=1; AL+hErFY9hMgI1VajahVoNs/A9YPDtdbV+e7LUclSIxn9ZAxREaoh1zVtljXqGMEFHhszPaVUhZHnFaN62BT@vger.kernel.org
X-Gm-Message-State: APuU4Z9HCLYZV1cHbcePLDibdkewnR1eoeRjwdS7epV/IuKQyi9pivla
	OU9lFFU+ltt29JiCUmKcNXroFzuC5BJS44Zl5THKeqkmxeUR8zIMuDMfUcw4awbg0PyZ2FazMFF
	D09i3MJuGvXpAX5CI/0PqRZ+MV8zjIawfRRf67r7foQ+s3vE0r1Jtd3LPZP8ldLvWjgK2p/r+
X-Gm-Gg: AZFdTZeXXavib4lrYfGsfbHRbmHibzGSi6/58/6mfBLXEgiM51o2OZ++WdEDg/F16Kh
	fQm+TxDvS5zt1KADIF9ee4Cu/6aNbuxeMlMrySIGsppfK5NaYna+K8E+kUHOgyaKCx3qmCT44db
	8rJ3fOAzR/6PehsxLFxJCSgHBcZwo+eHAr8cm6A2eNRTrX/ARYQizd7ysCNmVRWBs95eL9RZ3MI
	3cD1d2TFVE4MvSIkpzP6YFuBj0hH4alkmlb2oiTM505AvDRWgP1tMjAvnt+ZZojFXxLlqCO3x0N
	w4mgEEpZrNUwAqgb521uYLB4CKXsPppygOWOBSQyipFyi5YqUSo6hC+jCCv8nVGt5ym+b8JObwY
	VnSMfSAeVRraCR6exiW44wF+rEi82874C83y0Rx3+zd9h3watCnhaWxg5e8bM1csnmr5lWA==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589312606d6.1.1796204903227;
        Wed, 02 Dec 2026 01:48:23 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589312176d6.1.1796204902764;
        Wed, 02 Dec 2026 01:48:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:22 -0800 (PST)
Message-ID: <bfd2592f-e52b-4480-a6f5-938f8980be4c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:19 +0100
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
Subject: Re: [PATCH 8/8] pinctrl: qcom: eliza: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX53Vp12YVO5wg
 ZornIQs4K9jrd9VP6gzYVqqH2r4tmYreeQY83GamMu28C84AfA73gdEXJfrcj9g66whXkSs7ojr
 J03PZuoF8Lbi2AQJmPoMMIOG/HZkTPakrJGiqze2Ouh2gunUQOKFiu4SiKuMWImLUePw1vaZow4
 bBk8X03FUG+QpefEYMkKMtU/CUldgbdlxjnMBA6DETOwMsrJJjgiW3rP54tRk8sFFOM6e4iVEoO
 ypHZQrXK4FuZ6mqyOBcbab7uHAIWlB8QI2RR9fEAlaDI0uVpQ+uFs7Gpv/f3OyJvBeh8aB/d3RS
 rTi8BcMqTzDIy8P9k3pNo2D+gsNBD6epyJEeuxiwK82Ny/+2hwdwow0dfssL4FvRWbxoXkhMR/B
 9fpx9a1KgJa/0hzx1voHgc7fq4fuDesaUj1WejFoAx6aHU9ePwRJt8O3MA3+shNK03roIcCHc0x
 K1yx8Jq+jV/thrPQYoQ==
X-Proofpoint-GUID: TZAGHu0pdkkk6PuFQipoaIb_HTDyGQmx
X-Proofpoint-ORIG-GUID: TZAGHu0pdkkk6PuFQipoaIb_HTDyGQmx
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fe967 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RLq5PtnDn8t8wfp7-wMA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXwY5v1FO1wY0E
 XuL841IA33MNt/6n6ni8uRX+CSHqC8Z7bDA+9gH76kKJJ0artsjRr4Hbps/xrknS1lVkcX1dTUh
 5YVGhL7YR7Z80DMqD6O+HgkCmDEHmwM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio18 (mux selector 4) on the Qualcomm Eliza SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
