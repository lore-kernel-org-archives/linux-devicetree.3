Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982594;
	b=W4/j5munFAwX+UJ0giBKu3e04jOHJjjfm0kESbykt+/TgwXZouNghqoqbDI3PzT94B1Z
	 n4feah5JnmVGPAk+RGK+8tP8UtFynwm78n4Bc29LZvtsi82IiEYzhL5ijfhsIQ1APAK3n
	 LWeae2Au5gGpNcYOCgK/f24aosAN8/U44ayCIWIQpcOT+3K9AvzxWbfk+oEyXuOfE/FSI
	 +PuMg4CojPkNNLH98UrxHs++ZrFEct2wPXierLmVKC+CQjzkxqzeKUy9feqTdoUJlC8zR
	 C7uoKgYjXK6oJRRZQCwA9oy6Ig7i+XJxXQNw1dQ8bKAHjeXfnRWD+pnQKNcrjNE1k/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
	b=4vsqgIf5N/BKzdeg787/Mqz0MjEx4GxEDzCw0VRxEvoIw+1ZxEDwqHYHJ7L9ZeL4CoXm
	 aXaC0CNtdZRVa23bzZl77sq/HO6AfDlCBeHpsKpP5fDriKEH7vs0HFBV4phA+3frHaQ8w
	 jE19GVeSQB5966hLlJ80CXhpnZN2mhGTheWLtcVpaFj9rNjcI7VG93/bM+/7bvRm4DEWE
	 e2i0tfUUFkwe8OVMA0BaRcOk8Qs4uVk1Y/Hu0+4319vohUTIGiyfMkLFIoznY+2c8mUp0
	 4vcH/mJpX2PmiIBz0cZAQxVXVEoIIgkk4kUnTb+YVbX+H3slwlF5Q08wkLmEwqeGPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsMZtQ70;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5VtldSc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CF8606A699
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CF8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsMZtQ70;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5VtldSc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6O41483871
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=; b=nsMZtQ70E5tJhSAi
	DfvMoM74W+jn47HeW96YVbpkvhZwZFgQW2NlWi2B7G0KQnXvo7+d1n7WR/Q+oyr4
	xQdnuMwAr49ptIlp13z1T4satMdiZ9VP1lMcTE8SEhsOXVgvSQJq/18J1rB+5lcZ
	o309ApVDtMfOBHU2zsaAgpKYSV12l1+CiUaYRyAPTqTksOAezFZWAFPJLXKW2kXu
	phgyHq4ciOsl/RigJoJ1kh1bjPOCGkjw8aaFUBB3e8zKHwbPIczxIcQYQVUTZEEN
	k/G0j0nlWqoipnKSmyDDGtSQ412k2TURttQrTtD8bj2RZUENEH3Dqj2NacED0O10
	+o4M9Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgqt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:49:50 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0cc88f3dbso590160b3a.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982590; x=1797587390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
        b=K5VtldScPruXn46Nyc2zSTupiQGNzReKoXgDBcWanfat45dv8v6mp+RSkAIWt0g2aM
         YM+8R3KxKFWUrLgWjaq0ByGT8lEShAzMWcdkKwtu8S6+ax6kgSwwDk8t76G58abWYXzA
         AXLEE2ZJnBrpqwPvs/fWK+pJ+uqJipHiFgMtB6keTMILEOslpX5vGg7N24WTXH3FolyU
         jSsMaMf23/gNQgUR9gkW3wWeNPB+ntbK29ieOv/+xQ0VS7kfTvWVOwfnDfutn5lix9zZ
         9inhNeETfsxSWt9x8JbxvY7A5zl7ZROh+u9mx1dPWCFJ1ocQ5z8KvdYXRbIGs4ByKF60
         Y8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982590; x=1797587390;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
        b=nQrbDQZqWFYILMhctAk9eNg8cq7puDA+bsonjN5jBje2hgFOhkmTHA7NgJyBqI1aTc
         1lsE9QcnIi8vilxg6iEV/1DhKSsghSkuKWeH0kK+vhs1fjIqt1nyFtJkBFVABFUEiX4t
         xvg48OHrWNwLMMkGeww221NMUQorcaaZIwNin7AtOx/dmvubdfXpBkQQp7PyyTnKT6Uz
         w0KTMUN37Zf3uAtbc6t4B1vC4CZJwnHn2caKLGiM+gzJFdEc4Tan/9D7wF3F22o41l0k
         RY/a7hdBtGF8aUORfCEevmy96Tsge0dWbqEXlYQdTf1VqrX6VZ/IMgWOY2rS6mef83WO
         T4VQ==
X-Forwarded-Encrypted: i=1; AL+hErFPugPytKP6iJw1ygAW+6CVu6HOmIRWQs7mA/lWkGDM0OWyKTOPgF1SxZF9zz35+VXeP8GiKloT3s7w@vger.kernel.org
X-Gm-Message-State: AB4q+uETBTPeQg1/lZcE7Cgg8sCZGLt3oUz27CKwL9QuPkylAagBin2+
	Ed/+GyPUoiTaYbfGAUHl7GadaE1xE2rMGz2Vgitt2cCryAhWhJ1WMPnZkH7pPKwEV4kM2GjavAW
	NC4gPp9kYVJJ5G5afzEGApFDZkoy4h9EQ53kJ5ll5QDvrC5w4Qb8UyOLKm0dMHasK
X-Gm-Gg: AZFdTZcQ6V4HchLQat6sgHDNkVnQ79udSpUZO3ohEoSFYUDC5QSkGPqS67GuvXn9yJP
	hSHBrytnFeoT/+teA+uijUYa8VVpyxVcQVMvI2x63Zswi90ME/NtHGEDkGIG47Wna+9cz5r94fC
	F4ixOGa1zKKzFXFQxF6qSCKQmfaE9BnaTDy2Jkv3NzOm6oezoK5zt2nBUyh2LAD2hQJHGDivP2a
	39CzZp57Hhkhfd+z2IwWIioYc5YBZ/Aanjsd8U2spZzoEsp3QwXD0OcujxWloz5RL6F5xM3H16H
	4jvAD6BfkjwRWcKz85gtxyvUSFjJ+Jegg4cTVLaJZ4W4OG1hGkWxhJXdPa1S4QvudSdfyMExpxR
	jvdB7UHE1ebPHYf1B4GqMaPRbDu7rSsj0a8cHcocbOnKErUpZWq2fpBBjqLa+/Wx/4LDgJdUXml
	ITGQ==
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8e7c69fd337mr2443175b3a.11.1796982589966;
        Fri, 11 Dec 2026 01:49:49 -0800 (PST)
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8e7c69fd337mr2443135b3a.11.1796982589253;
        Fri, 11 Dec 2026 01:49:49 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7eb6adec6sm1407513b3a.0.2026.12.11.01.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:49:48 -0800 (PST)
Message-ID: <4ef3edbb-8838-4c56-ab99-f2b283e5a949@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:19:44 +0530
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
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
 <sashiko-outbox-247631@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-247631@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3PJ30ltSrMq-eOR9pl-8sX7deb9GEQyc
X-Proofpoint-ORIG-GUID: 3PJ30ltSrMq-eOR9pl-8sX7deb9GEQyc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX6LhnQgqmiVWn
 Rpd9y3Pbb1X1wWKDsujrd0+KqyJb0I8LFAdZMj0132L1dlRSCP4i3gLYR+TU5xKqolSLVZGghlJ
 oZUbC2KmWcaB0Fxm2Pu4pjpVPD9k3Rd3dzr5uapLAYOSYNygd5mO+aTAxY06ZW4+Og1kkNaQBSp
 TrPpHqZsubKzbQ7vUrlKm//816A06GAoZw/4AGxPtV8K+K5bEtwxGHYOmTau2fWHiZlyavcF77D
 sCKEmnySKU+6cWGsg6aSfArqUtGwoOXXYSGg4sljJsweIKcB/9Zh+ZGauKZHgZgUgf6xvaT4Xf3
 NWqVFeO9VWvBJSMQVbkpD1v23NvdGh8Tbtv5zNBFbXIiWZwhp23m5UsVhsCt76B1Dr1qYtH6rd4
 5O/Rktiqd8yUlwPci5Vgv32HBGU5tcHmx6osfa3gh48tI1AryE6WKUeJl/RdyPaqsAIoFXpR45B
 nTzKfKsol6ArVyWaeXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX+ZFdVyBEixx6
 ji8LMBqNSd8JyypLVv5uCC1i5lSI9XjLj0gzkEVgq30d540MptcdHbLk36B+LeTGeFeP0Q6xpLv
 3sQ7YCTo5QJXcUuCDrVg+qYw4XtsDgs=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bc73f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Syj-0YD8d6oUiSw4gtQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038


On 12/3/2026 4:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/msm/dpu: conflicting TOP0 IRQ bits for intf_6..intf_10 in
>    nord_intf
> - [Medium] drm/msm/dpu: conflicting intr_wb_done IRQ bit for WB_1 in
>    nord_wb
> --
>
> commit 709b4002519e598fd50a422d47d34116fa23e078
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm
> Nord SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..333eccb5c603a
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +static const struct dpu_wb_cfg nord_wb[] = {
>> +	{
>> +		.name = "wb_1", .id = WB_1,
>> +		.base = 0x64800, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 7,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	}, {
>> +		.name = "wb_2", .id = WB_2,
>> +		.base = 0x65000, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 6,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 4),
>> +	},
>> +};
> [Severity: Medium]
> Should wb_1 use MDP_SSPP_TOP0_INTR bit 1 instead of bit 3 for
> intr_wb_done?
Ack, It will be bit 1 instead of bit 3 as per IPCAT. I will update in 
the next revision.
> In drivers/gpu/drm/msm/registers/display/mdp5.xml (MDP5_IRQ), WB_1_DONE
> is bit 1 and WB_2_DONE is bit 4, while bit 3 is WD_TIMER_1_DONE.
>
> With bit 3 configured here, writeback completion on WB_1 will wait on
> the wrong IRQ status bit and time out once _dpu_kms_setup_displays()
> initializes writeback blocks other than WB_2.
>
> [ ... ]
>
>> +static const struct dpu_intf_cfg nord_intf[] = {
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_6", .id = INTF_6,
>> +		.base = 0x3a000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 22),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 23),
>> +	}, {
>> +		.name = "intf_7", .id = INTF_7,
>> +		.base = 0x3b000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 0),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 1),
>> +	}, {
>> +		.name = "intf_8", .id = INTF_8,
>> +		.base = 0x3c000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 4),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 7),
>> +	},
>> +};
> [Severity: Medium]
> Are the intr_underrun and intr_vsync IRQ indices for intf_6 through
> intf_10 correct for Nord hardware?
>
> In sibling multi-DP catalogs like dpu_12_2_glymur.h and dpu_8_4_sa8775p.h
> (which also omits INTF_5), MDP_SSPP_TOP0_INTR bits 22/23 belong to
> INTF_5, while INTF_6, INTF_7, and INTF_8 use bits 16/17, 18/19, and
> 12/13.

Ack, Glymur and SA8775P INTF's bits are correct only. We follow the same 
for Nord also.

I will correct it in the next revision,

Thanks,

Nabige

>
> Here intf_6 is placed in INTF_5's slot and intf_7 through intf_10 use
> MDP_SSPP_TOP0_INTR2 bits 0 through 7, which no other DPU catalog uses
> for interface interrupts.
>
> If these bits do not match the Nord interrupt map, VSYNC and underrun
> IRQs on intf_6 through intf_10 will never fire when secondary interfaces
> are used (such as for DP MST), causing vblank waits and
> dpu_encoder_phys_vid_wait_for_tx_complete() to fail with -ETIMEDOUT.
>
