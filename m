Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598345;
	b=1BS0/Vi6y4VoL9Q5QlUtiyLolsvo5548ts/rzwYFjP6B1eXpXxtZY3jHjyOrmn1+cqBE
	 ojcEBqw0V3oCuIV7kS5qIdAg5HMzaZqOhFHWHqNx/o0K9pEUaVfyCd/uQFI3kuO5C2s2C
	 QFE2psB5wBk98IqA+nKXdrj5ZXrnua8NZFUKYkUzcX29BwIrSG43Veoya9OU7G0yCwC5U
	 XhgERQ6j8Ks9ByYFsGvZPyfyOng9cw6WEWd4BtKHaLK7f1xdA3C6ge9ZCu6hd8g7LoSGp
	 ZtFtCT3TRik3g1+D8zcWY32CUOjUILNFXFhW2kwJ/AcLC64njBgn+9SUh/vbfe3a8Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
	b=1EydoMaxqZLONmKjoGCO4dbLWrtAdxIYZyJwvn/hs6TZo6LxTyBDeLEmbvwVUxeuGYTz
	 aUxFf8rS8fjdYJg+SpAEuHP7S4FVr8WrhHDy5cieBMPSNylPDKklBPgXnaSBVwIeb+ayj
	 WdXS6K+qd5T9WMKzpjcM84lWsUy0GINfDsk9KPrAURt+dJZyCumKEo/V+rPBOIgBV13Kz
	 i65VgtCsoaTri+TV/lHv5fm/36EfVPBnhBRfpij5ktmY9iPz2FPC0JD1lTUmX3Qyc8SET
	 l07bfgLo5PJQonNVX7fJUegEViYQWaimwgDcrOauyCE02u46EnZPVMZNwPNaEWSi9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAidjUmY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1O6Tuzs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308E5606A699
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308E5606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAidjUmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1O6Tuzs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfm982454295
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=; b=oAidjUmYGyEOp+eA
	gDHxNNDHExBcRo6VX3K8M7BBSZkPHZZxVNhSWP5NTlXZ/FohfCe3rT3QgXbu6JGw
	ewD0kUaxtRrpGetRDdjdfs/mjFW/QY373cKTRVZY4sZBcV4ZK6XNxqnWlM7TorUc
	WqNaf8+wSrWROErDH7IGUZ91tBlXBz9/02Z8TTeGEobwEvzANs9CNltahtaqFKrK
	h3yEZr77oi+fJ8U1Ye/VUHRo6Mja3/LJo/cRdSsG0fYL5DCIoECyufPxH6wvMsZr
	mleaBaolHIzRk1e7I9Nbevm8lGjyC+ROZoVb2BCJH+w/D011CZNxgyo2Uzf4YsBE
	XC9cKQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1jqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:52:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso9258345ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598338; x=1798203138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
        b=Y1O6Tuzs/DlR7/AlpIxIulJ3rh2eha3rlDc0Ilqlrm+WVKh6Ty9rTucjPQ6/q6lY1P
         oinFru4afQw9whb5xs3GBxeXn3dvper2os6bt8T5WBp/TiMlMtIeer9+Sj1eXj4UC/xg
         bNq3wNmaiNwksrLtG0FxkcYxEhT+VnST/gM7+7tal5zhNOrVm3oDD7IDUNMhku3ZL8zt
         uzsIPXgxiObv6G32RN5oEOrLd1A4C8zBDux6mc2f/kJd7y5+8aOsl3q5uiw5tcS50LXm
         JWMg6DHUO5qXtUwx4lGi7WndPl7BJyHZVWbP3tiIendX3jX9RtpPaVzoQ7kLiu8pqDtT
         xLtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598338; x=1798203138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
        b=XXw6CXItiRZspYkcuTJxyVGJBer1Uxdak74sqh+mHlLKUXWLmGF875vnHG640Ys+J2
         g7934mvvGwJYx2CNZV4VIVNRAjHcVYSOx/5gZXREIkrn2Jpo99MzvRO/9bkA2QCVEIjY
         lPc5GZbciqKBZ5P/5CDCe4NwMIAigEgbTDCmDwiMuPE+T4tcZEkea9/AO7ru0uRDJQ2d
         osem0XBGJLQSMu1D5HV+czp21/bGGUM5Xo76mFblTzorfF2IueJ5nUCTuWrWnIc9H6Hk
         8S0kxFWaMlPKh8QV7eCPvKijQcwwEKmNq4kgagqHVBCjFNqlyzq5Jm7JYviyYDJHk05u
         5fIA==
X-Forwarded-Encrypted: i=1; AL+hErFNtXtIaC8/Gxu5aQ+nWZULuM7KeIIXlb9XuT8hBVFqyz+5KkroVjHNPb4mjOR2LvC7rA7C0Ti4ZfyN@vger.kernel.org
X-Gm-Message-State: AB4q+uH8L8x1Xe+pk/lmVPr+5A5knYxVPDiIHKDx4J77R3VBcgSYFZNN
	fYZcZhAMeO3vWq+Yk+MX5w/zVuUsQgvkr4B2eD0b7p5l+s60Nu4JrMM+ivk4cEGGUnTi296e8pl
	Pf36bS5gbUyDXPrxCJfJrYoamOH7t0L8Ni7HtSj0tcEq63iKkIV8TOtCyrrZz6uXI
X-Gm-Gg: AZFdTZdxNmURmrBNgAq/b7LJgnwQa2p523tapU/l6f9Uvs7aoz+2qkCJhpk9rkepL3I
	/L982/t/97nWNzzcFly/vvRwhnJoanoPx1f+ONWsu3TSy7qJBqhdmp6KgZtHQeMt+Z56FK0J8jw
	YvB9HwZR7q+iNARH9bHN3LbbGDOf46FTFtHes9gweH6y2ojy61LvX6cV3hHgPDyWWgCm1ApSkk+
	kDDpPPuBTLkM+Lq+gpiszAGoubesnb+GZS/lSj+6FlPW7aSwQ/XeKKVZT17Emt4xxBZ1zynaUAq
	DmKF5ha+2Mv/RYtIdDpxBzYpRYo0+dEajqAfTaIZybkmK9S7ve8DKBgwM1HDuEKVW6l6c771DSk
	n5WrOJUSRvTRIckd4DLTWcXfETebpa4b8Q4yMWjvlDyCt95CJ5GmPYD1tfD2GivmS8goH/GlCF3
	00PzK67dz4meaT
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id d9443c01a7336-2f548b6c1ebmr50073015ad.12.1797598338084;
        Fri, 18 Dec 2026 04:52:18 -0800 (PST)
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id d9443c01a7336-2f548b6c1ebmr50072795ad.12.1797598337554;
        Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f552f15d2bsm37985895ad.42.2026.12.18.04.52.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Message-ID: <fee94ef8-99d1-432a-871f-f61c388e412e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:22:12 +0530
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
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
 <sashiko-outbox-277668@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277668@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -vu3VmkWIfsz42QPWdehBRUiAAqnwTUa
X-Proofpoint-ORIG-GUID: -vu3VmkWIfsz42QPWdehBRUiAAqnwTUa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX8yB/X6ZYzbxt
 xpeR8VOXBMtPlc9bW1FWmlOLuYhvs/xra2bQKUUN6xwfd/uOm2PIHtO39e2WvzTe5f4uJrX5ecz
 k+eETtaXboqBubiHjpIC1bJK7GxxtvDo5ky1tJVJ7/mU9s4z+FFxP1jPDRMHGtg/TomjJ30sXUb
 vpj+xCOmSSFFwUNuHLVCq2f94xSGDhW80F+9UxgdeeZ6BJkcqDRHZS7Uah74Gjf3PV31hJ1roLw
 1nYOcKYL9eEeG3XT7aUUJe+qWRNYcWw4sN90G02rOI9FNqi4o6w+sM4xKfy1TQnTgLmy+PiPqvm
 jw9l/rU9waqqPV6oxC/65eiKH9uU8cykUmWh3zRjfEwGgv/Iim0Yew+Vew3dZdff/TFVAlEZ5j2
 vs9wYutJBeASI5y1+K9hf6YZ1+557ACyrnQqCYlfSp3dYfeeg3btCWeKq3eSYEcZ+fleEzH0xAE
 lSXjpq/xNB7Cy2Xo2Cg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX8IVNCG1aoT3O
 KYxzaZFIZhZSklTccxfr9ZNn3ncz0Um7c/oNuL+hlUaFMO7B1GLYZhgXW734jQLGJ6DmamqiwSO
 Olp+CDo4NXpywGpTvMU7tcryxne1KFI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b252c83 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xelnLfajIjBKtwFMPtAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051


On 12/18/2026 6:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm/dpu: intf_9 and intf_10 intr_underrun use INTR2
>    instead of INTR
> --
>
> commit 8e1c78f79fe8c524e5d42657a960a878bbfb69b6
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm Nord
> SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..17dc873e959d9
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 6),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	},
>> +};
> [Severity: Medium]
> As reported by Konrad Dybcio on v5 [1], should intr_underrun for intf_9 and
> intf_10 use MDP_SSPP_TOP0_INTR instead of MDP_SSPP_TOP0_INTR2?
>
> All other interfaces in nord_intf[] pair intr_underrun and intr_vsync on
> adjacent bits of MDP_SSPP_TOP0_INTR.  With MDP_SSPP_TOP0_INTR2, enabling
> intf_9 or intf_10 registers the underrun IRQ on the wrong bank, missing real
> underruns and risking spurious underrun callbacks.

Ack, I will update this in the next patch.

Thanks,

Nabige Aala

>
> [1] https://lore.kernel.org/r/dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com
>
