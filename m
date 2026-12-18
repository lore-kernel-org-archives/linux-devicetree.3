Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588560;
	b=R/Qa5kwPpTYbt3AWjxC3bhJJ7juXWQtyJGqOtYZuGsynL1A3PNARcNfz1fEibDuiOHzD
	 yTnDznd/fl8XI4kZ7ntDm/LqGF9siFihU6JJnNtxdGYlddRarB/bEoiVlbQylxvS01wQU
	 NNjlSEa+phc3z3BZsTb8Kgm9H6RYgppfhPEoKwUR3GxKnSqUHCx0GFQ+BI5BQERnJazVq
	 CYaVMmNvM9kh2H9KrqYrKatL8y7TJbfgnO6BcaoCznllrAXJuFfqeIY50foXE+jefQqDx
	 3gaoHiGmbuWlqO2e1Fih/LmP0MJ3AAPWfg2u7piuOGxcbAzubwA1APbIw0NeC2KZVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
	b=5WVcAO9MWoCrWximLIubPQo9OsKPoV2uKKdPWMNwPeN/P9evbk/s7YsOwsWYP0Trq2QI
	 912E3nCwvV5iGWqg5eXA5dN+neASAwMlATdWKJhlBnBIUaOXv+W+dltE8oudG30BIrdjb
	 47xgSvHUJzIVWpTYJ8sqKpwHihLnD4Rhnz/HBbv+fWk+ut6SUD/oK+R4JEiEo6NRpOop5
	 mJgZtT+J/bN+IZ7SfN9/Hli3N3mnUdrbG397zDkL5F3M4dPofPWlh4tlp6miWBfDMEV20
	 tTDM+qmU2TVVqK24M3/P0p5Rza4PCk8OJexpTR5ZXhSRBLQhYKhN1A4gYtj0OHrGT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F7MVPs/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610E3606A680
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 610E3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7MVPs/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QfRu3767996
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=; b=F7MVPs/yJ0P72E1p
	R+IAp4+hvL4wnM6W147wbOza59iTw9ajAU1eCAZ377A/dJwGdrjtZa5N9X0VFyt6
	jM4i5xSeXaC31BdB1+tuZhNaJpL0P3IuToYYJk1hBEylafPmngrIfjyW1U46bh9n
	RKUoNclMox6hUyoQnbNSHaPLsYLcmD6FGIlefKlGQq+D8syyriyPfnXRPZZm5fsc
	aN4zwAgjFSJd3g2N8jToEZNMVwUN7nOAsTO9OEgd+VvgIuT6gcIaCXbzYnh2L5Jd
	4XAXb+gbDhxV0wlaEgtTDsIdpRtbma2mCVExjVX0sqx9bsuoePZPqPtTQJSCxV4G
	XPOq9g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v7cw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:09:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1324177a91.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588558; x=1798193358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=i7JfNXA2hU2RhxBaIg3mt9hRDk63twAn8+Z6E2sLAQf00RfMs+iylfAbOU+99hFZoq
         dzP33AoE+fuHTAgbzKwau/Nlac5mSdNQG59BuWTa3eplCK2/LfCXQKxJ6M/pdJrE1zZN
         FxIOfCg46UDlmnw3wiKIXM074j2GiMldPOQ82ramHc8JIMP8FDZEtG+QROuE3yEKTyi9
         UhQR/AklV1W2mlmtFNehp7yq+GLUCl4HvB1lebYqv04a9/VnCFBywbEPwOqtSgDq2NWR
         uQcKH+6LJ0cIxcSEoPuMBIzguEbeNOW66xb9qfNuphppojz/PCEPmZ0nWp7ODaxDM+lT
         wN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588558; x=1798193358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=Bwkd+cTJNcQTpIG2TqlZj6JX/PR7ImXsU3lC9U7FldLnSIZGZcZiju+BfpxgROrzfK
         LGl2OD25tHlk8T4vFYqFr7EW2FR3/do9Tlf453sCfvYZj27MzzGqSzbol1ml27si/M8H
         Ui3g4zUL6Vrozfgm6HVk9NcZnZMihWVDgtYvhEsYAZC4WDP466JmEXeQAu8Vuek+/V1/
         ydAT+xB7IdoW861TDthulxxgXQDuyE5X8OTGImm7MV2zGz/ytPA6JCnNRrgKvc4xfOKU
         YDZtJufy0doGdWzTlfTZes/ygz6W7qn48u3gpO+o5Bm0A9hq5tJa3ayOn/9Ogb4scrMH
         17cw==
X-Forwarded-Encrypted: i=1; AL+hErEaIYK6qc5juLategMTQtFOZSWXHJi7X7ABtIStJrwRHZrWe+EILNah7ggLnt1W33tOEzwLL3BiZxKw@vger.kernel.org
X-Gm-Message-State: AB4q+uFYbBQRAh38nQVs2ReYPNhqFEhDi8+6L36ZNlai67R/xU8kcbpV
	+hxgJ6KfvOx6wEI3rKJ1Zz5MJnSugVBlL2S7mckQd8V+J4MoEZOXi/NCfTMsfhEDB+aPz7kgpbO
	L/u+r1MrgLw6n5kc/AE64YeUYnnF1z0wSuLLykfUVR5FM7L+HgWfn9Vw3zj7n2frx
X-Gm-Gg: AZFdTZdwH4rIewp3s0an30EGRgmiQAsupFi3ML97hhylsq6yitWdkUly5Wae1uxXCPs
	+hXmyq81PUQubxPK1fWnB9ueGTRzkjDs0OVCr4ZlragciCttBlSw0ntQ6xQ5SqxjBBWaDmklAOz
	Bq0oLr+/4FzOStB2W3uzCqwLESJYk3688FzbHhp0On3FAD4/q7++GSetc03aObe/Qjp4TSk6EqH
	OASuIn6FpU6r+jcVjpmJNYM3JMWXA6jf/l0/r21QHd5m7dJ+xC0/yHvvreEDX15vIlI/z95Kzx7
	LVrTdAkjJtGq4P2zYYs9abclwiL8qIXv0p4+KmPwN6xSUS+HRj+EPGNANrY823iGw7XisvEc8iN
	Gdeqxc+d+mCS6lY0PNxaTYqd39rQuthj4/z6ymHbILPamgxBmhj3AAExtAiOePBJYMAR17G6mrg
	bRiawlhP46b0I=
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205110a91.54.1797588557753;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205062a91.54.1797588557190;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm21353378a91.8.2026.12.18.02.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:09:16 -0800 (PST)
Message-ID: <0ca1466b-825f-4895-9303-8ee28796e2a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:39:06 +0530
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
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: F2XJPbHUv3E2Ov-C1OA4OrY8eFpu3V6a
X-Proofpoint-GUID: F2XJPbHUv3E2Ov-C1OA4OrY8eFpu3V6a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX/Dw7kBYuwrlB
 Sgbqqj1b2oXn8yVxPKJNiZL8LbbUD9HtbYrNuGjkeYGidFg7HlUo7nsU5+aE8IZ6nrKpJq0kLNd
 3/Mov9+e3fBM/p/CfdC16jDRt40ZKUFX5K+XiIgEY2MKYm+uVW6gYRnwUj35hzEaEmoER6NnnaL
 8Zt/1aj4rF2/UvpZ5yzsl51rikXmrKzNNgMMnjeJT2LuhPzjnGxYH9Z9oQkh27k2RoyXeWgkWR5
 y6XvzctM+exm8I0WUDOMMNTluA+/e8TqS4sreK0I4f4ynCnvrZfytKNi4AmYFd9CkzsFm3ETwBn
 zQ4fAs3jahp45pSTgjgnv2vEvI50hU4N/pJHZVkFfQpfgIVLjw0u9Is5oRRnR4pJL0lkjRRyB4d
 Mgq0eykQ84IQDN3lJHANPTBVGl1pQhial8h/cJ/+dKR7+Lmn+IupID4WBh9lkxidxWOyf3NNEmy
 33yVhmCM4fj2fCHPImQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX2HqlT45Eami6
 Uqz3+Nbjidg+YIhK/ianczlTUvsLmAt2a6QvHhJXrd6IrVhL4GJxkq9KB4lPoIRp1yFhm5WkPMo
 80Mzb+zZ19jF42u4bMMI9bjiOAojOrg=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25064f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=DwYImlasanY5Y06nIlsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/16/2026 2:34 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:27PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>
>> Hawi GXCLKCTL has an additional GX Malu power domain at a different
>> register offset from the Kaanapali controller. Select the Hawi-specific
>> descriptor for its compatible and register both of its power domains so
>> consumers can control GX and GX Malu independently.
>>
>> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> 
> Missing feature is not a fix, since this did not have to be complete
> since beginning.
> 
> Drop or explain what is the bug being fixed.
> 
> Also, I see no reasons based on this patch why compatibility with
> Kaanapali is being dropped.
> 
> Combined with previous commit which also is marked as fixes and other
> patches recently, I have impression you push things to stable which are
> not fixes. Don't.
> 
> Or please explain EXACTLY user visible impact of this bug.
> 
My bad, I will remove the fixes and keep it as a feature.

-- 
Thanks,
Taniya Das

