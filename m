Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515980;
	b=HQ8JM/JHvoiL/yiOEHd1f3s2voUtVe8+nRPYeSpwkdB6S5RUUr84GY/UjkHSBmARHIEi
	 dkofHb79O5SxAuMJW/4EohYgzG8If5K5APRsR2rmxvfTXz6g3Phest/h24hYe4O1T9qO9
	 ZOuynwspmQnP0A1F2VHeUG4uLuTbx3DRd14bnn+PqMNHSzl/EU86wPYuhbiDpe36FuZTd
	 YCo0HQdmaMVXnGt1ipa8mjUARgYsr/ABxj2J5j57bFKupILKrwpNG3tKVvpiXAIH+EZTy
	 NSMvWUYdunciadQwd6UsNRXJNy35UQkdQ9+3cEYZaoRPT831w2HHoebGgaMx8c85aIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
	b=rm0At4gKEqUbj7K/U7zOW6yd5wmXTRuSgdu0Jh0MlKUrbpZoxYDVF47fMy0unnmAkB+0
	 stewIMnn2KB5oifmPGBnnqkibOZ+S5UPG4u+1Hj8Tu7aNpW+aKAAKPYQkP801rm4hWx5o
	 f+u4/5UyNKOeaVL4inWOv+xunNm/chBFLUvqfizGBzMLDUoRajOZc7WQgfhe29a5xESwE
	 cauWmwOvVhk/iW2MPUGOk3IPpClZuMQBkokCAPQH69yVpuOGDxGKFiy7XqUa1bHfQNMCw
	 4gGrqLKPW6J5z4DUqUQTH7S2PcKc+gc7XPsm8pcQPJLxuqzfaf2YBTLT+P9j6m6GeIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B40606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B40606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQV4I1937711
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=; b=DHYYVoB7y3kwyVse
	414FVZ5PvG/BC04Zp+rXVKf0lJcQ8bdWrwXrNvxaXhnvVhPMdu/FndUDTDrPsTOU
	BXPqXebpE8s+JLViXsdnzCPRtiTSCF5gKyr6tz/qD9Y6LtcyrqNMpIlvpELMz6kl
	mTyyGf4AyWd5lHtCSd/QGtFEjKRGBXAv6JjJaVKyHhCkaYlnjqiLCtbRNk4hQTaQ
	4kkseg87/TlcHZcw2SakYSjuUQs7fykpkvKUoh/5gFuNAiJGUA4eaXAN0HMR22Zj
	jcEIyiFjB1gdArojfmRYiv8y2N6Qko/jZXmijfKgPrnwM7ijEI6beMtZ/urlcKsB
	dQ7j/w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsw5x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so37131e0c.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515978; x=1798120778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=eKOlPTAJ7c+VO+wEE+K7mvIFz/oYpg3zLlru/7lehuqlGXycmrlJQlycPg3czN7TjA
         tZC7EQUx3vzNxHzCZy0VyDr8r9m41d9z3PM8HI+eu7Td7BGKWAlb9nVxxciUwrP0JLSx
         dUtt+0aiC6kNf4S9IVvXOzvRj59nF73qRK4+72OrfLehN4R04r6c3G8iE1+uq+HJ/vPc
         b+fBewaDtf4xIX2AKJVVy/eiV6gl2wdZ4ZGkQbWhlWg/YUUkN74SemQi0qxWthu5T5/x
         rj7pvbdj0QR6TQOacA77bnLM9TALilJzoeYqaafEtFCppmxu2C2YuNzFQetadwFlY0X6
         m8Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515978; x=1798120778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=Nv6zmorM6akQIW2+cSG/lNXnGCy6Z5y8kpnYjzQBhyG2mBmZPbw4n0eWXJmEiytUTE
         rRfETj9r68Lm4CuT9jVtYyaa+/w+XuhcLR1yrVic2XWJOa5eiVK4U/D/CR+wji/0mFGv
         GTfTtq+j8z7ABf8ea1M7pLesxY9CGJS4vL8nnV+CH0nH6TiZq78GheSqrmbbe8BTWy5B
         G36+OUn4RyPsrdHxWzHNt+IUh5zxOuw5/GufwOHjCdrZ6pDS/naMmVCfyvT5mfZQtLQL
         yVSJ1ABlxrbXUOe20QDpCZ+u9xLaydKeKsIYF3Z+jw5hDqZnJQkNGHLsbHrE3DKeRtoF
         9yzQ==
X-Forwarded-Encrypted: i=1; AL+hErFKXtXe+TZO/bZbg6TWcwm+9aVtzt650GTGJnS6SZFx7QntWmz5xEMnYK5ltEFAdth1L2a/Bdtvr9PS@vger.kernel.org
X-Gm-Message-State: AB4q+uEtFC89DKEnk2FSIwO8zsBlLqY7SQIFLodsk+te1oG5JE8TgF3u
	XQMkYob7CzRoQCg09pjBdppdrD/dKK+af5qQpCOruQUyovhSmcdwf/SJredwf66Cy46baZg6MCV
	C40x4On4oa2iqo/cKGjev5VkDht8/FmO5vUAye8UMqs+htVCz+ZJCE/oGeMrvxCtX
X-Gm-Gg: AZFdTZdZXc13CtKgMN2cEPubGffXJQeH8Bzt68SH9fXXAKIyH3YlVBVxFSquyDwaBrW
	Dd1PjnuVHR6ZWhE7gBzgZqaui+90v6nC2gXlEuqaUpv9z26IjRlRUkl0eCMLE5R8z8LhJOFd8UV
	utJ+FSWd0+auVZZ9+4j7NV0FQ/qRf2I6SeYMBs+I+MVkpNrQgcfKhGCWV+DUFmZ3aDqfMo1XokC
	Bex6o1CBF93CsmUdR2MBupcm79ge7+/paN6K8Cr58Rp/LB6SqvQZKeMTEulkQDUVkSeHIPcrjpg
	Q+03kSzDqAEfZHDR0Q6sHp4aXQ7m3PIq0ESLzunZkRAyy+cAbJgPhw5otthU3uUeg5gsSrLLfAo
	OAyfzWod/OSM5ZoSI7UFhT9KkQyRQBYOGrW4b0UBobT6SHjkiYW685MmTL2YEa1DQaRbY0MqUFc
	DulYrR/w==
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527095137.3.1797515977948;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527067137.3.1797515977503;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm2244754a12.10.2026.12.17.05.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:59:35 -0800 (PST)
Message-ID: <a2d99d6f-2247-4e64-b45e-682af61087eb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:59:32 +0100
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
Subject: Re: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23eaca cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=t7f_R0eKAGQQdc0g3wMA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: jBDIfzIgwXVyrpkP8zdPjaHv3Scv0-6_
X-Proofpoint-GUID: jBDIfzIgwXVyrpkP8zdPjaHv3Scv0-6_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX7gOcz8qSoOku
 mkhz/N73mypXor8yjSzC74EzuE/Vxofhs5xLTadekyKsk4dDsJ5HmEYop1HPhiGi36EQaxHbjBF
 hs9uPlv0jCT89MwPLE1VlV9C8liiKGFmJNNSYTpTNggjPsHo5DUNSPV1dqOEpxSVKY+eewNK2DI
 oyykID9LM0ZB9m7AA3QbHpR8Jkrpjx62UMhcvJHIo5NTu3GpADVvHPAaGHxehC0cRcUHDjm77+8
 1I0FniGIRdtJtbLSREiHOsn/Z6SueChDns9AuOYXuYKe/ZSGtHfYX6zWurCEjJBsB8iKBbpHMbH
 noHKks2VgaGrgL82A54AjDn0NtqN5FO/wjSTVrF+pibjD8GFJWIAfeuGKXmZVxSTNbXTtDw2Zr/
 voWi3j1W8LOf+tW/DXpKebgKFzYoCfq+cIl/w8tJkgphGu6fkKAScTt2pIcrcabgsV2w8xujUnN
 VpFAftEtHfiv66IWkRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX+MlpmdPcRLE3
 j/lyTSOzPE+x68+TBnQC9F9znHzXgRO8PyhjMKOJR4VFUgowdGTDehTaMjgLnKYNKGL2Wi4kX8c
 f68y7Ph2K3aTzUh5caMwD9mz2Oi1qSA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
> devm_pm_opp_set_clkname(), so the OPP table stays empty and
> dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
> clock is taken up to 520 MHz for 4K without anything asking for the
> corner that rate needs, and every genpd in the chain reports a
> performance state of 0.
> 
> Consume an operating-points-v2 table in core_get_v1() so the OPP core can
> translate the requested core clock rate into a performance state.  With
> the MMSS clock controller made a consumer of the CX rail in the device
> tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
> a performance state requested on the venus device propagates
> VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
> votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
> MMSS at all.
> 
> -ENODEV is tolerated so that platforms without an OPP table in the device
> tree keep working unchanged.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

I hope we can make a switch soon.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
