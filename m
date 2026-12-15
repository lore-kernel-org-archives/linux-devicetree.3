Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347387;
	b=X7lWawFaEVEaTOv+1NisRk9rbqyS12k8bj5itjAVUYf9rEeXhewKeH2uo6gR55Z1pR7+
	 bw67FheE+lrYSVchP4ho3MXlCXrGznRB81/XCdLf5sVOYvSIB7CJd2nOFAyOiWGuMLnSu
	 rRajkrCEEB9M3SmAAzABMW0eo6oOrvKcwfXc9xhAjmqXjZdUG283kWu63+5FYyXJsgdly
	 1bZlLhq/c/cGpdX9+dUiE7kx2JPNtIFfQ4rqiQZPPOwUACMk9+hYadkYFMe2KCrLy69/7
	 acf6kkvY6fATqvmrel2QnVk0hbKM/lshUDy0234/uz+8jzGVub/WNAMRwbCbcq69gvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
	b=KMNfoFJq69jcwkFduVp2wtdUWR+yYGyozoYKAKvgIhGhKDXSnH7L557cZGhq0Fixql18
	 fFSjaDU1zGI7HH0Tn9rpoOuo1hajg9Z2/XThprF+zcUu2iORjZsQQ3xqMr3rUBnxfJCjQ
	 sjbDK2rGSNpVNMLE1E6IxnMh1J+z4CY/I36ipiv3W7rNqts8qMHJqSWFZ+i4bRKQfedp+
	 CbDkGoVVrZpN8zjMMERjT6VrIdBJ41csgIyUHc02fDEWbGeHkpsNXFZ93u4czwsHnuf9O
	 LGLa7sAia5KdbM03n0kEuW7qPuSQcUp2HwaIqnwUWC2o6xOWcm0qkr3kJvFWiKMKLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB73B606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB73B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1s5r3493753
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=; b=nRArzLP8m2kms6WM
	Ej3vfZKwwKxqOursklTz8K3wOaIOnvvHG6o9G0sloxjsOOiyzbonisxdP6CEEqn4
	kfu+5DjxT9Pe7BrqC/wKoKX0iNEyoaUQiTEYwLWgZmgALF40WGizcDv7gnaIj0du
	E83R01X3aXBzlaKrom2eGT+OU6uqn5X85nyXNAyZHmYK24ryypK2qsy690S4LyDe
	KO74UkDT+5OZZ1De6aeRJdGtCMCIbPwxmH0Kk19Yloyh6U09GXfNBSI05u1U0icp
	y5RnhoS4bdBlbyxSEb+Eac0Coha4sOuWnpxKP3EgZA9iS3zFChptQNtwuouKMC6t
	hRPGaw==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab2h6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8643fa203e8so33324a34.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347384; x=1797952184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=SlcIN9mkFV0OiDLIS7wGZekVC8dbPmZ9Bu7XV6h8KmzMWC1NxK2MFobVCDCcKQl+eJ
         Tr/y3nk6KmWoC8dZtZVAQxfHlh/kniEzMtZW2SO1rBTkQCSbsB2/qKv6Pc8+8sFL+mqO
         2C4Q6KM7JPGM247ajd3BW4PeSUUPZycI9i9JTnrx1C4BQbd+TkFxaXPjv1brpHylHj/U
         qwP+83FYyezTYivW4x8CymJy+JZyfmWYXKWuKTwbCf6WwUWRZ+0OuYzKsdyWWQwsOeg3
         9A/n9lE11SbVr8489Lntt7/E+Mi8Qbo7MRr7W9xsxX9gOtX9hPGSJFBza14Ar3dCmRLw
         MtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347384; x=1797952184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=dlu+oVKeqKI1yG6MAzNxcn7RkJpMwcZ3llX9XpL7G4VPlUiC8a0sqLAXlj0coyz3XR
         w6USx5UjLzmvI50BGFEjG6ICjuMHzb4GuluPYcaZ+S6ChyANUuQF6kg48VxlfiMrR1p/
         lb7hnkK2xLlKbUKeqGXi9JZmi1te+uFZwR5ObzFjvZvCsVfFSEZD+L42aslK5vtZS+57
         2RGLdIDR87UKB60yvwqK9RA9rRkkYgQSUJLaJAOv1BAI6YcyBcYkHRRgYI8QJI6cHimJ
         p080ofedlYerYJhXbBccFEWzV77somcRjql31O8Grb/Cde5VRiAJ49EWhh1jhI7UHbfn
         B0yA==
X-Forwarded-Encrypted: i=1; AL+hErEmOW7RGHH499DxD+FsjYcwjpkLhi5PGimoZ2PuCQw9KPHEh3Kr8IczYN30d61Kc0eezcWJkBCbu5r7@vger.kernel.org
X-Gm-Message-State: AB4q+uGKoUlkkfgN/wEVZxGdzwlDBjRwrmmXlEYctQEuYjqW9BRvf0Uk
	aRMC27OU/Wu4BYfUYICReK2VB2S+3G6reuyuwCU3OQTdWOHFG+ccZaflqYwSOuZbiS5NKy+mNmp
	o0M4kcuepXYVCVCAgkFSn8fqCorK9z+NSOzPjt/rlBOCY0jGzy3XNVYavME4sM8wvqMgYxX6s
X-Gm-Gg: AZFdTZdYbMJlrOWPNeU1HJof9xGmOEcO/TwOAfy0aMO63nJsNIWqRL/jQCbwOcAhGR3
	XqYGtS4giEJcNwSFLKWkSomZQqalkA69KFoW7DwSyDtPWNoFx+FfsB9cTebrrmRBN795Tirv9ZR
	Me/h9HsUidnQOQe5S5gvhI1+o0iN7OjzCGHDmGUsvhxFTiGnP5YVToK9O0+Vz757R1sTHmnNEoh
	FY1JvHEukHLAYw8GGE8Ddz2uGw9S/0zs3VJijXLHTsrQg1FHlLW37lLbiH0CjlXozuoMOVIJWbB
	gn7b1be2JGFPg2eBH8D3xa/xQAVemyq29w+oD5BOzQYD/SfFQOYYwnKkA4kWHKFgi9I5ULbQCAS
	NKLiOdY/pnwswKeDh2nv1EIz+2GswTMDTyiEPvk6TQrS0TEsaMKaysfmJairmKKaMizTMqh8=
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1954027eaf.2.1797347384344;
        Tue, 15 Dec 2026 07:09:44 -0800 (PST)
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1953963eaf.2.1797347383850;
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578943f5sm68264666b.63.2026.12.15.07.09.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Message-ID: <17f843ab-3a85-4cd0-80e4-fc117c676014@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:38 +0100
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
Subject: Re: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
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
 <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXx8PK/fYnJQ5b
 Dpmte51n828DAADJDmVWkRHGfdR2/msMHFBVu2Z0Ho4na646kpE3GX1NPwZhi0lIPfQ5N0IYiGg
 ovekADUQnmIGEJwutoBQB+7N38fib9g=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215839 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Eal5563yRDCgSl6DJigA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: U0yU6igDPGb3A1yUI0AWoHmfzmIh8N3A
X-Proofpoint-GUID: U0yU6igDPGb3A1yUI0AWoHmfzmIh8N3A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+aTaAMybXxis
 agQnssU0nM2KHPgIIxH+ng2ZEfk8RvELQwkC+mpo8M5c8umipX8zwKvfjLgo4WhymCBXhrVbyu3
 z4UfODG4JIqO8W+gG/0GkcJUAz7AJABS7zSsuzgYbQoyorKQ5lZqIw3/Ja274UBjQbOu2YRS7E/
 ESdPqpKLpUIuNmhLDdNMbp0h4itCf7rj5VU7dnk82iFHfb9OVQxLA17rXt2RSt6t7xH+Q36kZlK
 3TDGkaxMFBYrkhUXNSjIXnF/nKL71wLD4sMjBRukSkc9Hn4Ex19C8hIQU3xgcWHFHiWjVlK+qmA
 /hQoHIxCg8R6uCjx5eJ29gNERcOaTyZYTKmvK/C8QB1K3Ieh5ZQteM7Dve2t7fNo+Ej1/aED0uG
 p9ahsGJaFTswOCMO87wpohdj+WtwYubdWs8fFTJcA9eAQxw8ZDjZG4itkvtyVYpzIuhox4RjeY8
 1XuZfXn2v6+GuLdonQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A845 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 845.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

same as p7

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
