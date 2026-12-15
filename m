Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346635;
	b=fvDBnR2EsaiqQp4tEmwTTlYl5nDQ3XwtWO4pjYyjJUJUpo524Z1nQAXwrVvEMGqgI1BC
	 g1vHxAdJOD+HfYZUBCkvKbj9vXyp12kbtwAdAmnGwdXmp2FIaH4dLNQEowfLnBaa0BEeb
	 VZpCagkmTNZsjFejFZxVUJhSQRS3MEt0DOl2EyyRRmVXwU0+MSxHjZFa4e4QMyP+gFrpS
	 9Ns38Rad17sSlU6vM/Z/HjSg2t6OIK5krjg5xXdLmh8x1nNHSp6w47l64UeRkx3JTDHOD
	 fNh+M/9wPowf77K2g2kVsaxWPtb6GooVD0PIirUbYwj/32697TsqeQ+PvQiS5Z85+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
	b=pZeLeNfqVu3HeGe8hwzTgwTBTj2w7gtqMD/6OrzXtvhyicSMI2Is4gYgHI4wi+UL3usO
	 Q7TIhaSg+pCU3KdQl59rhyNk3nXEpK2/y+WXRucq6b7ZExZdaB4SHBsFg3Tu61RfXUSvx
	 8FxOzAfY0ZPnKvMjXVjjZwIZvTx/UaSsIct6VxVmPNnEpWPJGlbqpNQG5BZGlfSWtotIN
	 lKTFIlwgo/i7CnfZLk1Fc8m/rZV51u/2LoR9lXAP0ckbL5rvIANNGAO/4QAsNyjWrTggB
	 Fuv4aTBtyrVUiuURx6q0dGAVwrBEiO3TGamzimhoUfvswHvs1a+6zOR05CsSgHHy6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6UVRx5Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237D2606A33F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237D2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6UVRx5Z
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1XvY065308
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=; b=ltw8I9IvKvtnF9GM
	7LfdkZhk4MNJYuQFHPTQJrH91arjIoglEMxOYwSpbu3L2lbx4IiTS0Wd9xr3B/1W
	zxsYeVEWb1ZATkXdaFNHln/N5FxUrtSyP2jcKyDHVB0FjC4ZyWG7afSFQhkkK6uY
	08fMpjo7Nt8hU0X5pTDyZ2JNOkUK6R1uTI7a1yZPZ/Yj6Nl44yzhzNGQXv7SCiLF
	RojLRBQFft28cxI6pa5rtb8EYV28pkEgB3eVUzWRU2kkhKAoivEjO0vANB4aNi5a
	/mHHoQQzrTTTBQtqcsdqpWmwCWpCMxBpLzTWbdDQow2CxY5cGOQBkPsMfV+4EEcg
	u/K6QQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52uya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso1887261cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346632; x=1797951432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=F6UVRx5ZB+GR56ASwrPQ1sqxl8+vOxr9PybM0VAWnJY0IecEgTJR83BA0svLLf1UF2
         JGINGY8lzarFIUqwLy8K4w8GebvC5mn5w1jBFwKHG81j+7JcXgOOJP4zLWB2YpxibABt
         qAcqcbcBPxpwOJ1MZ9X1SEDmVuUEPzY7KyhbKKhaXi5iduD+2+/8JuGzlSqdUC1fUM3m
         80adDfbIomOLwy7GHUL/YiHo2RnQ5ZcLyRG63QdhZzgMvziOj0Y0PWeYnipjP3lzOayB
         Lnkfnc9TtBIrEjn8lRGxPgR4XhSjpXHDDAVMywOTiWsEbn7sY8l3dxr81mPwC7u3QAc/
         n0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346632; x=1797951432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=hPyLvbHSbAK0NFKexj9UL+fAKokd3T1Ll/2EIGhWZj3lUuub/r+jqyWBvlq5AfgkJ3
         BkjslWoLhDYORYh/w1r8ziA8V9juuCfRhangcflGSKpueOqWgDT2u9XOFFP9kOLiYIeX
         WIhqmqZY5Zo9hx7ju5fuWOp0yZRlCFBbn9/yPjmpLxCqlEEM/TNCHDLW0dFQsOG/dsqy
         9XcRLmL8jyeOc+vpxbqk8YqmpPuHmjo/bMU2AzJLekPtOrQPTYlOsh5xhvLgcq4aeAG7
         va3ruJVhOT53+INbctY4SjDnulIA1JI8KoaraKLeujS3R/ZeHZ9emhUOFIVptEM3186z
         powA==
X-Forwarded-Encrypted: i=1; AL+hErGJqQRBotFN3kcuMqU1ToYgUA+Gh8u9/85YgJxysQRU19Vb2jrlQHwdyCaBv9ltrGhHnPFqIlGQYFBz@vger.kernel.org
X-Gm-Message-State: AB4q+uE1AW3kO4qOrUuZ6PjA/b903ZnFe211knS5uBX14rNSDoXzFwZy
	OLaBp7g/F3rV7D95Lj3QfZe75bOtX+kWoDb4datZYrT5MaTnOnkxL9hX2jL17xv1Mylohnf2p8E
	lbcAi9D7trVZDhQnrcHKV5eeu9Ysdq5UjQnmjEV1mPq2oNRYfmFoXEvD/witu8nL3
X-Gm-Gg: AZFdTZdOxIg4qvRONhC/2QZ9PvPeiR9NWH66I5CdHVvXrl32TukHn4ofr0lhZHHC9Lv
	aoYwF+QYCOTJWT263XPOySrvbjkUmRISlmaLoAw38zVa95NzhOttO61zC2LW2QgYJ6Z812qliZl
	81me3DnCnWWnxacpOIk0qeUmnsvTr87aGVL8lQ+TMvI5rDSUGGz1uydoTMfKAJlATiRV2npgqJj
	GfrAI6Ta/jJfTwdNESACB3c/i3A3CVR2BuxageQOA8QYZiWvpxUPQzIXvxqPbd5LBBMGwSudekV
	hVb3+cBoxbtriHFGpU8C1X7iOr8JtHH9yv8mN58Rm63+u8jH3lOoXm51m/A7oIdR8xjMo9LV4ol
	jGTW0psPY1Us5mzsSbjgGC1XKDMYc/6D7JfA6VnyZrd/pk2e8UwX7p6kOVAREx2HCx/+sMxE=
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666871cf.1.1797346632516;
        Tue, 15 Dec 2026 06:57:12 -0800 (PST)
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666161cf.1.1797346631807;
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657367282sm70741766b.8.2026.12.15.06.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Message-ID: <f2475507-82ad-4ea7-a653-42012cee0add@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:57:06 +0100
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
Subject: Re: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXx/Odb/0EZRHf
 C1mW7lIrr05f/2K6n+Oob4AJ6WvKf8Py6tNcM7O0DQ6Ort4KG/pRRu1QXvFMJmcVgViRmv8zayp
 2j6LG6TMQUPDTE4gtZXrbDSIS/EXClmvoDZkd0zqauDHsklqA0QzPe0imP5E2Q5o2iA8Rqyzcpp
 hhPxSGeYWGDbR5CfUXYYB+6eG0U5REzC6GpRAIzewPJ7OxjtjuOGO6G+BGhyfIZxvoQuR9dhKUE
 LgFiH4Uj/A6GzDt05j6Sp/DkELxVWFQoSwTqRjLLh9TG/S/mvY9duOAI5IMyVcjL93YnN+dQpNa
 PWp578Ha/S8l7jPR7jcLe/wKdjvcYQq8hDvNYAq5zYqKYNY88UFErywuay1/iT6ta7paz9mQung
 WAtTLCcXVGwd3eJUu4AJ56j9ZgaukQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXyFqX7KvBgz9B
 v3xfeGJ7zkjqiJ3HqCJ3/2LjXULrt4siwNXFB1pgtQT+R+1ENlImOF9/IN+bnL2LfgNZWw+S/sN
 dmChx/+0gSyaF+080pOIpkmA5LRntZQ=
X-Proofpoint-GUID: nqVY8-YCW_iImBi6Ii69vAupX_3B_mHl
X-Proofpoint-ORIG-GUID: nqVY8-YCW_iImBi6Ii69vAupX_3B_mHl
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b215549 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=D2fHGdhFf6W2W7X0VRwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 bulkscore=0 suspectscore=0
 phishscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> An error reading gbx.lvl currently disables BX voting silently which can
> lead to hard to root cause issues. So, skip BX voting only in case of
> -ENODEV. Log and propagate all other errors.
> 
> Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
