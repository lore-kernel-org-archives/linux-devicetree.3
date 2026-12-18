Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602112;
	b=k6mZk9QQKu9snSOFRV2ndrsRVCrEerr8kFopwK2lflST0Ku8mZJ03QQ/LD7ikbGDFZjN
	 qFZd8ZGDxygIrlHK6PzGLX8JEc9AwkVm8GdC/WewW37ydNiSHTI4r4p8MxlOq5E0zKvj1
	 tiIjgLsLIpan4VldKgjv8ylrhAPnyo+XNcw+wh3Q7CgT7grYh+hR9x2UKKpjVbrNm0NIS
	 WP9VFP+jkZQi7Bxv/nj97RX5GvHj7geMECOVopE/aadhy24X8k3nDVVwfVYMDkLK48ZiB
	 K2E+rjZm2JkOKR+2vk5GSWAkN3d/zmrWpUZE0tzd0bdHO7M9J/1MgEzGuMTdEuzmEog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=;
	b=KsjYRTvZ7/xE1stcc6oF8YDDpDFtOvffIAufYQoR8y6QaYQx1B0p/QCm24L7OKCZLoX4
	 dQTead4Z91QHAOPlGVAwiqkpTT/Y3awRV2ojmbbm/pQ1boK8SO71IC2sKtwhMsPSwWQhb
	 XeKpsg2kNyzv3R4pQn4LeWi3H6+xbpXQTXe6VoK4JIxnPC4GP4mumwANL00EIbvbWnOD2
	 n6SbQ3iVosAkVCBAJadPttstOmZn1ss7lPVDSumUOD3ATsXNsA3e273+nJfB8ICGKfUJ1
	 69MFkCJPvuNAMjNe1hpUZ5alp5lElF2TTcOWoZLF0wkTjp2a5U2R3sdE9CVPwcaYCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iMqNyS/0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6iwZpBe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3AD606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMqNyS/0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6iwZpBe
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftem2436781
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=; b=iMqNyS/0uFjXNHBW
	pfjcIWpEsbrwTNgFjpAk9McpebFMwJbrSwBk1JPAK7lSaa8FI1JZZpOsk1suhxbq
	44u1mJ+ohWcrWcNXu386yIaiHFiu+A30AVXswtzi7YVNik7evO1K8EB7RGaL+WPC
	mx4vG4/n86wxS3e22BDFjjTvLGrm+58U4Xh8sfw91hcVpJHVPkzs93gQMwojEN9v
	SfF/Pq+uinn0j9pzItp/A+MMn0KImMmpIGaVyNb6LDx35/9ztLW8CejhSJBpxQDf
	m4/rdizT82HNdI42Fh6GyNzuO3i/P59BFvYG0HU2U1VNg/JQzlsUezK7Qyng8SXv
	ydxXRg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2wxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:55:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso27437085a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602110; x=1798206910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=;
        b=M6iwZpBeQpbPXGJhAsr+mexOR4pdxFKWiBZ614TMglB/z0CpzZk9BVl32S3G2JL9mg
         JGGXFOORBoYv4tUlM+JrLRbaglvuNfl3a08UkJtG/U9C16XCnwsMkpb6LaV8ntQigsxq
         FZA7lOtLmXKO51+P3xi/1oCtdmWgeZ2GqxHWAw8EFeeTnSg9ikUU2t3XWU9JWzJAskm+
         UoK9sr6BMeYGQueI4l1rDcD/EQqkaPnZCzTh1OZEsWIP/bHwKd3bJyzHpLUI8kN9daXM
         rjoDh9Ihx6dNN2Wu8rvxqSFurCw5729CXKlZR1UF2CVze26Yy4ivB9Y4SfSUguoFZ3xw
         nJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602110; x=1798206910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=;
        b=2RgxMymJD8LEoKWNvxsBGYHWGc8erpPblFVcDaf692nBgsy62Z0fx8Z1Lwd+G6Xaj0
         fwi3uPLPEnEfIvwMxTpgmC313sAJP3Y4ZNrWSmiaLt9NCRnBKEQ+lF7GYwr+Ufr8yqpD
         f/INNG7c+MHJUv7wVSn/7e26SF6KkWANGR/5mIS+hhKTWaZgmf2aL9mR5iUmOd8jyiUw
         i4zMXlm7puAzzfm52dDkIbvFTE9U9RTGjCEc06wE3l4H+JskACf22iJlMde9xKrUHksK
         vkk0cvY18CG+0tp5N9+xSJv028sSZFVzo/deApjXiPfYXvvNbuNJ+M/AeJ5s4Apx6KVp
         euqw==
X-Forwarded-Encrypted: i=1; AL+hErHE6+6ZQE2gae3WFaQusBMegxgPMJThVBOzhFHzyKapsSHTb5YpI+6VYzYilRu1vq+iyBioiB3D51PM@vger.kernel.org
X-Gm-Message-State: AB4q+uHK9ck09y2NoM227MBggT+3/ARu2kofS/VR1FE3IHF2MwHuKgYJ
	Nj4qFqnF/18oalBkHA3w+geaFWBgThyZPrFljT04zaGI5xy8p+7uRAbfnr/s2uu9hlteYBw3dp+
	ybawJsMDCTnBGZJxlcyz5uDfbH2Ee/9Kh8nHgMJ9DEsUoz6HEF0UofZt5b2Ud93Ju
X-Gm-Gg: AZFdTZdFpIkjjNaDvsgR2oUIdG0KDeXzZb8TEgQTvOlRQQ/wVzmz02H7tVbEKIbkwEL
	ITBbMYMPrlK05ZKGTXAoiTDm9B4cblar2eAHwTCIEsYonGG8vUZewdycClvoot5SXBUVgC652UX
	1PmOBPdLkka+SLgK+PMPgSoR29v8/rnejpqP/Au7BTzZTilCuXB6asIRfwi1Qnx9ndYFXKbBzFf
	KRjuD0koLW6/iIRrlmZtYxOvKrUiiVL+KV9a7S2v3jG+2Dhp//fVbkXKprYX9ReCYwxQS+/3vMd
	yWxp+nyOBiQrmJJ7iGKvcHP5XOf/LZ9vrRnK5YX5YL+AsdA+85d5ThSMTiRz8n9afMZcezrRery
	rY/BqW4t/DBzy0HPPyyhnvD2s4GAkgTTzuPOYotpO6H3Oo5IwAdTeGIKb13Lxb2qHNrYp9QdVcY
	A7Bxo8vw==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr850279785a.3.1797602110144;
        Fri, 18 Dec 2026 05:55:10 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr850273985a.3.1797602109565;
        Fri, 18 Dec 2026 05:55:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm244788466b.51.2026.12.18.05.55.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:55:08 -0800 (PST)
Message-ID: <81e29cf7-0272-4f6d-a268-d6ee1e94026b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:55:06 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: ipq5018: fix clock assignments
 of the MDIO controllers
To: george.moussalem@outlook.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?UTF-8?Q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
 <20261208-ipq5018-mdio-swap-v2-1-04e695bff013@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-ipq5018-mdio-swap-v2-1-04e695bff013@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253b3f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=RMXTyvHSxde-cw4D0A4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX6JjF7oAfiOz1
 eE7cYX8c/Uig4Oy/G8PDXJUWxRd4ZnJ+3KHXUHtCdEL9ufnqX6jeu70FhQ4IWm7ZG3SgD8xq8Cl
 A/2b+TKelpJ63xf2/JFpEqmy6GUFc/GyAakZy0eh6aRyORAwCqalodzyabbt2M/MFdKlUnQB99T
 XM0/uvTf+V2CboWWg2QrD1bOYKmTPCzpUMzwVd3OYGzlF27HByPM8CPYbYyZMbQ8FZGWoK/jZYA
 YjLK+QwEL7oJm5OMCKPMobNnT92DxMHNRUCkLA5Ye8+T/abLKMWU68EMV6oRninHA4lkdawu50t
 wbjh6/9Cz3kK1y7lFKVwYxPr3AoQfRCNK/EP11U9ooYxtbC5HFI3AqrT/3xQmwI6m4e3aQvpulB
 QXl5p7nee1936jR2NlMiDkH0Z99/sTvFEunRzYrEn/i1G0hFvZ56Yi+ylBYr7Acsgv4vIW5o4zP
 bavvB4P6vYx5ShkHSgw==
X-Proofpoint-ORIG-GUID: xyfhlKUP8z7tSrW0ZicC3upXCT5owcTZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX3HtVXkUlRUhz
 W0iW/k7rKVhgI273oy0IVk1/hXmZIz3GSi0ACpddwV+IfkygezShTVHFfsAQgxdgsAflSv6ROCl
 FiQ5+7Y2DZxs7SA/qBC3rGVe4wjqPmM=
X-Proofpoint-GUID: xyfhlKUP8z7tSrW0ZicC3upXCT5owcTZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

On 12/8/26 5:58 AM, George Moussalem via B4 Relay wrote:
> From: George Moussalem <george.moussalem@outlook.com>
> 
> The clock assignments for the MDIO0 and MDIO1 controllers are swapped on
> IPQ5018. Fix this by swapping the assignments.
> 
> Fixes: 1e2261a669a9 ("arm64: dts: qcom: ipq5018: Add MDIO buses")
> Signed-off-by: Davíð Steinn Geirsson <david@dsg.is>
> Signed-off-by: George Moussalem <george.moussalem@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
