Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845092;
	b=PKMaLGT65IVRvuGtVAbUJ8c6iQK0mjWj4iOHKoGQ3Jf8O+/pfZTIK4sruzgPwMe+NBD9
	 IDF2sWhmKCCJo+NTwv06GErwcXtoRal5RN9X43Ct4pA7twPwX7FhsWFB3QJUueEJL4CLE
	 S1I5C1ODvWSZwcqU/TVJwiQNvx8uK54j/LLqQazy8rUJw94exZeLhsUzRnwxEhPQJoePP
	 +3omieMJpOCJZw/YirMWoCTTsn1DjWHSjB33k2xOb70+6K5K8LZeZcu0l3bYjLexlU0zX
	 YWmuVQrrY5tLIKgA8ydoXkjfD2UmJBN8hOHFa+ZapejMeCnK8ENNforvHfuuhTj7lRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
	b=NV3mBgl5+D9Ji8+t/R13lE8O7H7x3ygKFQQBAQY44ty7hzz/4ybp5l+IyYzAQzPUpWH5
	 AM2WID/tsmtxxjLZ6D3JVvEyxLxFLRrV7SO2XKmah2Y7XLHi0oSbXoYCfgzrCO0hzqENM
	 QMrfewCd9asnAzj0hmt2gO68iHotcrGiijdDFO/xqtAGTqdlnNIhnaMIBG7Lbhf89zwDf
	 lDY/aGJSuI4GcDa66Ax2mIXRGsVsGcMWaPniF+YNeoAy5UqVeZkVj+NnyrjRpgpBKVWSO
	 yKI+ImcJRlpGgP/crlyNUWVQFrhTJmFCjGE1TEIRn2PWSHMi8YfjfilmoknH/APoWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KbyxxhI/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CEA606A339
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CEA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pm5B3564777
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
	UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
	xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
	um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
	bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
	7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
	Al7E3g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rpfa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:24:50 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9247b059404so6362526d6.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=UEBjgTnARw6R66/0IifQlqIMBgufkkEJdlqBUmJf7LBQg7QaVg1swo9AQxX35dI+fV
         hBLl8Cs5f4qJO4UhwviGjYXFBUCToTJZkzKwurKXQJJ6jQM35xj6077hymhCxXfuWZvj
         OqIvQ10QBAD/HpE6dfZC9H/7HiMo+lv17JsB/2sHdNd6Of0VoL+zSSWsRWxD3gwtm+Bh
         K+Sx/em8w3uDP98wYw/Dnn0qUZEBLMXQWloornBlwU+dMbySOUswwf1CNKkk3X1N3/pL
         kK1SAnDGGBfKM2xaMuLwgmgoJuDXoSlFVsH2gRPWSX9wfBBjrBSDPkDQFKCDX+2ATBvi
         FH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845090; x=1798449890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=jQEi+06InwgoZNgo7LEIOW9fSjcRre0MdZeduA6hmNVIJe1eo0YJvPBF0mwmo4M+gp
         dxx83Vl/AxTXeCclGCU3IIWGeK+wPa7zawKzQ4CLKdkTuHArXqbBIr4dapUAfxZdAOs0
         4zkAhxoIATsI64+bi3Qf/yQEc20Jh7yPSyUjk+W/cA9J53VezZgSHBRMLKVl8ZJYmYK/
         1mP7iRWC/3hYZbC2MxhwOz8EErrbZCftbBBsZCF23JV52ST6966qaS10CqmER9mF1m8W
         5Qld2Vl/olZ2XOD/Dd/q8zE1UDSDKfd8UtMjcszHw8M3GmpxkHT2NOG002Thv5QesVTy
         DuIQ==
X-Forwarded-Encrypted: i=1; AL+hErGrHBa0DyDzaxg3+VvnhF3J1Z/M/gXsx5yvwaQNqjWANAB4DTeHoN7fJKd9t53jWGcwW7uRtAXxFcFX@vger.kernel.org
X-Gm-Message-State: AB4q+uENn+5RQqhrFg2fxnNo6zq+IDGOz86cP8rLO1aKNyMGSsX1xeTz
	X8lExXNcEl5NI5yWb1kvo2KtdJnBabBtHwlnbW76elD5xk08ub98ZD25SxOL223326y2cosZSHI
	j4OlfMDNy/l0Ho3nBLzfy6YPfnNh063zgcIkOkAl2tIyfmWvRvu6J34qUf4gmQ2Vj
X-Gm-Gg: AZFdTZeTJdaX2xM0BgdCJMw8BncBBWn0srYyapn5AMBmyIz0Rh6Ed3VBMIJufTP3kWI
	c50ddSXNU5W0OknhgYBImM9Pay8n7UH04QCkvNixatNbMCYLtvrrE0RzHekXitipBp+5TSL3YK+
	iqA/PaYBzh4ROwq+dhnvTX6cNxAGcbsrld3FQJTzy7PTuPCsIuK3o7ozpxJkLU30TVZZPCmF4AJ
	AgT+fYRqazfPy0tPNaGGBAh3iCtkXJjCsMGv2COnMkxL9/H80nsjwTjsC4O3X/U9PYjttbnFmjZ
	co4fy0lY8yup5K/964QtGQzAyLGDsvI230Le0OZ/9QbkptPuE3pOjkrWZ7o1IVrCWbTsbDY5e+D
	fhQVAVInuFEBFhHRgp8pvcnwsVsHfJ3xV24QL7bKSh4YSZIGPmNod5jy3St2wtsDe31/AnYJTT0
	MQL2+wbw==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086941cf.3.1797845090090;
        Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405;
        Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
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
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXxd/t6PEB9FI4
 NBsg4QVBK2M9aH9uc0SdtQuRqnfbp5m1LNWJqBsOEfSaHmPuULuFmzQeT2DVoqcDnTkTOoDfQus
 QBMQpbm9fY6iZF+RF2jZYrwfWu4gFnc=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28f062 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: D1LcYF9BaoyfBVW_WWwersv8TOA-6dE3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXz4aQt0BX++F3
 izk/lgXfaXwE5920s0q6vghF8QnWwWiMN8rqmIBTCYBt5VHOK64ojsEK/kETAKFPH/nLPS8KPS8
 Z7qS9l2XXvK51vDMjH/BzFqmCoViRUCnBa3wa5Kw4/eiKm+5PknDfvMjSV+0ioGTSASBN4pXnZs
 rbp8GgcPnWfhBM+o0UHfMwSnXq8J/E/UBcOEvVfvqOPmO6BPaLs+eGTk2jRFs4rNyVv94KMeWzU
 qmhPdEgD6wVvLtIgTEGjzvEwOOdeloFGUWz+KORi+D1eIiN1HAKal9phtAYjxSxKns57BJSNEGi
 tm9X5bY6obzDcgCd1PX7NXXimRTpSHoI60NYIcAiWWwEsAc2x/DI08UjM7aTdMCKKDKo6ZffCdK
 D+OlYlEE5A2gzsDycHrgc5XQjJP2Y1NURGppK9cWkDBE50Ab3yrtMPUu92PhD7J6UTls1HJj36T
 kEfkk8p1+oJwTjjGv1w==
X-Proofpoint-GUID: D1LcYF9BaoyfBVW_WWwersv8TOA-6dE3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad
