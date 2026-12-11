Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987340;
	b=BgwEZWhV7XgAiwfAArVHdO2LneM0zVbL+u6dk5dzWllY+WFFTaNVLeCvV6WdEPTl9xU5
	 rnq09bUaiNSlf2msgt0nqJUj37UECHyb8Me4EifmrHViytig1YILw4emscXBDrr8L0VHm
	 +JV5OtKdaIJnj44rfRT/7y0GbjH8c7PU3xZwfrCfIqsZV/M/VNSx/x0l+Hx+xGkHCnjko
	 Of5dWsn1WVQwEPVNePlv2kS9e05MAltVXl99Wt8YmhAeEVth/0SCIrGyNZHp46LvKXylG
	 8F72dNwhmUSd/BpDH/TszD7ZyWn5TJVMuh7tpN/ggtJ3UCPaA8e7jjuYAJ2cXP1mBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
	b=pX8WOUfXF9S0icPsoehkRB4DTJV/oC5rGZkJQ0ilk6d7NoiwC1mWCDoIvf7zbY4YGrX+
	 ZY8fhPIPzGWW9kjhxTSDX911JEI9NN9XJTmhXRmdvG9UaW6LNKYkuciwvfiVMvQ7ycYKO
	 +XjLV/peGsWqsHPbZoeWRTyaocuaKfdiRsddMXKXrfdYCDeg0bZgP36nja0VdXkHUnEBT
	 mBL0sL2okA9EpxdK5kbBDDsUIQFRAQTH9JBTPVDPfOWBKizii6ZhhDjAXrAiLgvgyDoFq
	 o9q/geIWOxyFbh3yv+2/WUNoLf3CDuLJoqvi/dS14rtRIkZrCvs05wtaDM/Kps4LW7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L+/SI9cF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2G9Q1a9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC92606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+/SI9cF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2G9Q1a9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pH7k1474265
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:08:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=; b=L+/SI9cF/o6KdwXp
	NR1npBCr8uMmCPEriBY1UcWDWwXX3RIz4AQhmwDAq28hn7hgpOf1n5vmW3zsNMrV
	yTWZLePaeNIbVkzqwWXrkrDoYAfCak42/l5KS1CdCjsjqPRdI5Klzu0T/1HLqi47
	W2xGwz1KosGnKPCjv1RQAB2pQQmN4w88dKClu4W/a0wLyFUFm6JMRERIApHMrwCm
	oytT1NyfvYtcskVLOhWfDNmpYB1s7/v9KSjQ1ckJ+i9SlXkJ8u6eYJ2wcsgZbp7W
	RwD2/cxoUY4K39c7hcC96af/5Enm3mVH7gPrnN2TxE9HlhatLFxm8aimxFIGweXz
	3eZ/UQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf10ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:08:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso2597641cf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987338; x=1797592138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
        b=b2G9Q1a9XmGthagY1ZiiwsSS9vwrUYvWl4/A3tJMBu+AVcvJZPRS45qeyMOilAD+kR
         r0q8jdIAQtpHb0B5uNCumzqqZV4dLOA2NMedHqPbjCsCvEqh85IVMuw+6s9Bd4yA2HA4
         pcICW12knMowIC3QdwnOnny/lanihbI4uM+7bRqklZlQvbGVJQbGPtu3NM6mUzADRXdr
         qLRTmr2dkCDKigurqyrfiA592H5Ayv5u+LuJwMrkwZF41IZ/mIP/urs2VPvSolKaaY8O
         REnZiqMvpdzUoxI9/ifBeBdIYpdrrw5zgHCKkudBihNUraVrsPDysteQsvJgp7T9BvSM
         bA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987338; x=1797592138;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
        b=Ko94WHGSwh6Cum1qeAuUqk4rEHys5aofhS0T1BzasTfu1EEbcO28l795IEiCiMIeHD
         gHEACY5+WTNEmOIg3DT+/kZrGGGW5IwR4EJEyi98eSPUXB4fsYL6pleRQIpiGDjbegpW
         97vh/0Q1aw7pt1xqnMy2oj7S37PpqPNjhPUUHbI+3j0RaanC2ltnfHMvBTlH+vQAhx1t
         8yo7xmLjzUoUYZ3trWRZb3VWlZazZ2F9vNX5AeW35FIvReltSgp0nKL+Bmrn00AZ/z/y
         VeGs+teu2MIb9I7MttLrfj9Rgz+XTIJ2ifG7ueAqthWhw8+bScA4AmBXBheuaoiV9dbX
         nPCQ==
X-Forwarded-Encrypted: i=1; AL+hErFTjFUNOKC6e0M1hwgxuB09u5fXGvD3gW5TgHkpLnqCulpY8ajA9Kpq76B9x38VDqnZwZe1aiJMZ7Us@vger.kernel.org
X-Gm-Message-State: APuU4Z96SV5u/K5nDPlUPxGQfdeAPOzsGrvBTLrKe/AZy7aAt8ClBHu/
	VHUQNiwb4gCUf2xngEfYhIjvHni/r/KAfS6SQ6VRCNHk7SO9Eo7J7HXsIpac21yQKhRA7Ss1mUm
	sdTqt4Y0Qjv/ixGSkt+uAtRVTFV7MfbZzJkaG/iD4tlsAopgxMZEFZnjSLaRMuUEy
X-Gm-Gg: AZFdTZeN+5LDW84K6D6JyDUY+f9yd8Cz0gmsPFljx8yNbGNkqhXhCphHElNVc1DDCTM
	Omf/LoyB2KPlQ5ezf6UfKMXLXMT6kgV6Z5vuPcQUlrNsvcvJPtcq8YPx1y7EWMLTPJn5JgozeNf
	S94vZ+K1Yp+rhT/H5hGnLPyFbGnZAmD1UvSXu2OUJtaiqlIgvUjSfb776ziP5bZ34hQ1jCJbiXC
	NV7TXqYJYOUl550BoaXBiPbUZlZYdeFBYAynU9VbXWTxfdffDFMT54IVyv32szsWMN6T5xD1Pnw
	qus+vAw37lwGOFbu4u+2psIOSW3Dn50U3L7e00ZNos26NfsPSvwVpJVuB6xpcjSY6kBX2cuQ8Eh
	QZ7f3EHpuGb7+/oO28i+1A/UYkYRDtV+v9GCFqIy/73DjHrfB62WgSoMWNf6Mvj+VnZH6few=
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e98fbe4b8mr42659731cf.1.1796987337952;
        Fri, 11 Dec 2026 03:08:57 -0800 (PST)
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e98fbe4b8mr42659171cf.1.1796987337267;
        Fri, 11 Dec 2026 03:08:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950644sm67261966b.17.2026.12.11.03.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:56 -0800 (PST)
Message-ID: <112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:08:52 +0100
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
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
 <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX9DU8GIetN67P
 th2Gr8Bbd4N/blsws2SmLr9p5717Su+UcO7LQUnW2D6J79hybOHMcNWfwhpW6YAxrtkbrkjxoPF
 7glWNrzn/x1tKuzNdIycsdZlYWukclQ=
X-Proofpoint-ORIG-GUID: bh9g2jYzhNLVkF4hcHiNv_ObciDfMnNe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX9Ta5z1SlT0p7
 wj/XtMN8B/XQfpx35MFs7B1N6bNJ0z5DbphMt27rFoADaW0SONSF+A9ezuV58As576N25qPQZsz
 ab4zFHUwKX8EpMmHM0C1a23PhDcVIXMGylmc+5p47bqWnFT8pURAWxfjS9tT3VPrB73ldzH5cL0
 zuwI66kE+mf4xaBPsWGPTZBZT1pkBOfBCHerGsmCCMllltPm1+9c82Vp+QBXwLUEUjSaP/4Ynvq
 6fMIh1JP5X5E+cGTbR0EBtNOH96K28KyTWb/0BkHKqqyxoF1e19Up9R9AKpB9dZsXv3XLC8uUAw
 f96TZIBK9MwwYzZMq8JgEFKwczFvP5g6F7+SdoHd8YDS9/NNJAEwELwgt02X8ASbtl3yn7qhrge
 rTT6aSXQoyfcAWpPGPmyW7jaG9IHQUiN09BfZJn3KOvTyK0EKBjz6laBFDs4aftS2fWx70cFvS3
 CEstdr1qZU3z/FrMKcA==
X-Proofpoint-GUID: bh9g2jYzhNLVkF4hcHiNv_ObciDfMnNe
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd9cb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=zjW-h6Ts3950Uqb437kA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

On 12/11/26 12:05 PM, Konrad Dybcio wrote:
> On 12/11/26 11:53 AM, Nabige Aala wrote:
>> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
>> MDSS revisions used by Nord.
>>
>> This adds:
>> - INTF_9 and INTF_10 to enum dpu_intf
>> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
>> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
>>
>> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
>> which matches how MDP_INTFn_INTR(intf) derives the index.
>>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
>> ---
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>>  3 files changed, 24 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> index 5b7cd5241f45..c9c297ca080c 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
> 
> But DPU7.0/SM8350 only goes up to INTF5..
> 
> DPU8-12 go up to INTF8
> 
> Only MDSS13 gets INTF9/10

Correction, 12.1 (Nord) does too and so does 12.2 (Glymur)

12.4 (Eliza) gets up to INTF11

But then 13.0 (Kaanapali) gets up to INTF10 only, again.. perhaps
we can't have a if (ver > X) for this

Konrad
