Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992557;
	b=hCEVb5VQEJbf6oYKuN9iB9KTRe+r+QsyOFLfLwfvxEhyB1e3A8cFkwJFFbsj0+3/dp1C
	 MivPONcvQgIW2bd1hT9FKAH5zYn1LEWYkQNorouifEZaiRWiMj+ebogeA6wI0XrWOP+z6
	 3JP/3ZbiBGlWhdaheQmsC4+NePTPklPa49oOBwdpeHThIQJLG8JOsXE/C8RwbxHubWuRf
	 p2zodi+DNW0MPP51zha9I06CCAG+uuZQMXde8HR24nEkQbapk7sfdDaEhAq3np8O9745U
	 25vfCZuirrxkbxcOuJU3ERSBmNMKEXJObQ525O0P5omMc1skuVfIejRRVHFcSfi38Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
	b=LxFL/VVcKsTAQr+9kcgN3PHZ8TGZsRl9XBVfCf7rVR4NwCTZRoDJ9cKJp4GhnNo0E+sc
	 xHYVIczeM6umTqDKhx7bIYCfNq/oLtSzn0ISY8LCwn2krR6U+tu5XjV5sy5HI9QPx7vPy
	 Hs1l2BrFZBkmRKWPUlBfom5lX+jd6KQrLi8RRv8JTDiNcrIWfRxMIJNiKMCaNPVyXKQ1I
	 sIAV25Qb3e7Ct925TVawi5j7LeT/6c7HQSx9R9VUXQf5+uyYyKHCF0YMYyEThAykP4fyQ
	 XK94etyeFby5rji/SHVKBHXfniWKKma1FrachswyX3fgj7671qBlIZwUuYjyMUG4jBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7s3kNxr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B902F60A5BC0
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B902F60A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7s3kNxr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqMl904772
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=; b=h9q7F3m4+pfc6kxw
	I6tRjxias5DBy6Dunb4Rf1br8Wsyt+Yb0g630J1wqQPDxupF6Kk7gbrx3OKm8xKP
	RiQVXbZ93HzMkY1NWEYsDnisvp8t6pWa+10MQzaACASkD7NPT778hD9Wk2I4GpBb
	blQfS/fJA41CONtAuErhp0Q3pnlrI2iKI28/MnYa/5PjyX6fyt9RGI/OG0sEw/IC
	4PBGbKkpFUk60tCoCy7doswOhWadECya+wA0WFCo+LEFZZsGT/vbFgqF1Vd+Hmtj
	9k4en++R0PUDQ12+9PWcw975rf9fpU0TpnMpsQCjijWIoEn9msN5tsqcniRVihLj
	e0W/2w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpad7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d3747ef323so31786137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992555; x=1797597355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=X7s3kNxrsI2Cg4vIRn81EDU9S2kFu89ACzQ9Scp4xfizegdgvLKhWTRWV2R9kCq/tN
         d1VCFWMzbJ6YPwktpPDV+e65+Ulo2iW9sS2Iabf54a1cIn4IhwIc6iGeZRQqWhuNraiy
         AylLHcf8abDkY1fiMEnpKLJL9TZkxqSlR9gPLVaj1q+KnHvYVjLsG1DCoaaaeVLSExV0
         Z7yI4bkY+YuHsbENYPvcE1A3MPHvJMBxIxoaUS9xFZ/UkuLafEv8AB7qHrgAuQpJXsBd
         wgYjWElUmHU1glRaWsbME7wBIlde9NuwBYN7BQhXBt/4xs5jmV6UEVewbSIMOXQh6mve
         H5jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992555; x=1797597355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=HUIWdkr6pr4YL5HPmgyzKg2ToaSuGC0hTiSwbBZy0RWM2O8CdYsiXV20/lfkhhOr5L
         9GAiA2rARzbPj+RvB68pWwV+NbMlGlw6NGZ/elYX4U1E/a42g/B/BIT+Htd1DWrV6t7O
         1srj0qX2eSp/zh0igsL7OVwewVl3e3LuwVh0CQM7RX+6a699TLUGYQAmOWuCgRIW5ee/
         D5rq457A3ot1DnsYQYX0Py2LYsitK5ZiJWZpQKIt1rlQ71x1TU28SlnOGShz3KCayTG3
         RTene//Sqem/R5PrWhSRgOjVlr6vfUSs1huy1NwfD+pmBRx0Abu1o9RHAmr6BUDi1W/W
         kAWQ==
X-Forwarded-Encrypted: i=1; AL+hErE+T4QNOuyrdrA7QQmUj4Y076k2/InPVnanerU71n25NI+ItP2xBmRjfVvHzMNlnP2xSNDweyrij58N@vger.kernel.org
X-Gm-Message-State: AB4q+uHFPyLxTFn/ooyji+M6NH9+TQv+/8lzyjQkj/dPKx+y9qOCV20w
	4bxnws21aQDRUaBbqvd4oASuCBNMZQIeImd65i0xHx2nNjw52WeBHhTBUV4eodk9kC++ySUvnGl
	s+j/4kYY5gMFinL4ceT5SQfMFYmKqbinP5GoLp+ZCo/jfnkDrpFEt8gH50VS0vSot
X-Gm-Gg: AZFdTZd2rZitrddQ3FuV06aecjYy8RGm7U3hBeD+18pAl3AmKOwNI+1YTzzejAiOk5D
	18IyEKXsj/c2hTS4OTV12RjCcPxchEf4Wny/CFkDaRJVEE8AuJtEMmpL4PiR7JA7JwTAG3KXO+H
	K5Nipbw3fITFNqvJQNS5dhGrXewU1zz+kcJJ3+nj3z7nP/f52/ErX4Rp0/Pi9z3qXq913/o9rzh
	vjH1Fxx0RbgQ76Mll/mi0ueIoUdIcwafRKwWeKhM3/G9dikNXwKDI8o3BNUI+5SJdjkyXeQTimg
	Wl6X3d5Ppnb0Qx1L7AdhT7xS+ZX2WYf8FafbQvdk7M1jGFmCuzUv74DGhPiwCzw5Z/rObhxFVNx
	rcASJbslfohWlmzXU4PZMfViKAmdcKXO8HzcNdtaUAdbfXpN1ji/fYhHoT3uCEhs7Cg5YG5U=
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869643e0c.1.1796992554821;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869620e0c.1.1796992554324;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099319asm75448466b.36.2026.12.11.04.35.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:35:53 -0800 (PST)
Message-ID: <dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:35:49 +0100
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
Subject: Re: [PATCH v5 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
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
 <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX9vQD75EhVd0r
 LcDtHqaBj/5C3S8Mbhnw9ugB6DVEaqG7l+BjccLzYVTP5LEges5gk2+KTLNybmbsdEg8xzMbGMd
 JNOhziRiYTLsMz2R4HzqiDUqw2b2JyU=
X-Proofpoint-GUID: 1AVOUfutmOoKVRaod6HYdTVBWftdVrx2
X-Proofpoint-ORIG-GUID: 1AVOUfutmOoKVRaod6HYdTVBWftdVrx2
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bee2b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=JevJ3npCLOtk--tvg54A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5xrgsTqv2Cf0
 R0iKE0jQcYnuxnzmZzYMnN2FiZOonwhZjFauSYBwd6x2iLinRpi3179EuzQjU/VdTXJ5anNr9/z
 /T/LjQ0HntDJ/rfZWR9U8zaiROJf0JLgALNRgi3fPuy1L6O0iwuLXUodD2QtiOnOIv/WZWBPSTW
 74ujSnOqUKsRcJOfBd7BNs5voj08/4niBWIPjUJXQinUcFaOXweKaCEicCfWT5kqZiKp5OzClFf
 WDk69cnjlnxYqizYv0bdj90Lu/Fe66PV587eEgmlV8EL7XQXzn19CBRbe7Mprx5ate8NWStszVH
 ofubU/aFTBKOaI8E3sE6Bzfrcs/+4QFE+DaODreXGl2CR8pQY5XBr1A1ERykjjvc2aDic5w4ked
 adbbjFOeugjYm6hfXNqQztTxR3AJ6lrJsl4tkQKzp5uPgzXvpvN2CCTgAt/o3SFNMqC8oJEADcS
 aPZSC7b/uGADxlXVxzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

On 12/11/26 11:53 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---

[...]

LLM found some mismatches:

> +static const struct dpu_wb_cfg nord_wb[] = {
> +	{
> +		.name = "wb_1", .id = WB_1,
> +		.base = 0x64800, .len = 0x2c8,

The base should be 0x64000

[...]


> +		.name = "intf_9", .id = INTF_9,
> +		.base = 0x3d000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
> +	}, {
> +		.name = "intf_10", .id = INTF_10,
> +		.base = 0x3e000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),

The interrupt register for therse 2 should be MDP_SSPP_TOP0_INTR(not 2)
the bit positions match

Konrad
