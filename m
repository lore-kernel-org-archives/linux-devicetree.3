Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679393;
	b=u3TO/rJQAdr374fDWEYHslRCXaCnFI1uboxbxkRaliCRDuk3cCWq2nLs3lc4FlihtOM+
	 KN8RJGCkU8OMq9rdEo5Ca26igM73Mx804doUZrXlqhVU0rNaT0voPwU58vqNLXPj59bYq
	 HCiZpXrkopUdLIPr92pFAmHgjy9QvySv6Wu+3KnvsOdTCYAt9veSlyvT6yjRCLy3EbFyB
	 d5ZcTpaZIFXyjPMMLBNXpV+auRq2qe8c0sfnRe0HKbm+VgwOA46DDOUfOaaDMGH0lSrmH
	 CHhxQ6i/9WYh0wSmPDGzw3yHzmX3GZGySbtQknTCtYRvwhaZzyv7AdMfx4NeiOSzvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
	b=bUAku2ItmT54wObyT2JGNYX+BOIGCWzAIbbqRzeagw7CNzM3IAGzORcnVSRDDRCZiAF0
	 sqsWb4Av8pGSSfTGw3p7nAW4kPvbUZe69yifwPrMUT5kfEqRKbyIJ3aac9nPiCOJYlq5s
	 GGHZcaQ7FGV2JlgmO+FX/+kh5AmDLhQOmmTcxzsFFjq9QrDf5uuWm757nfxhRZbWwLrxW
	 BfasIiTu90sekh+hRW3hmIiY29NGwcxfOGNVMNzf/Gk+S2qoIczOg7WZZ9xA3cClPi9J/
	 IqhW8O8WcD7GZs5zRlcFhfClRcYrROD8CTzlhdIWr4LSvURBR0iVDcBHsUlTOlqW4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gon4j7p/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADBA606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADBA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gon4j7p/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udoZ430955
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=; b=mG3AbWlnATLQ/UPR
	XilXaEg8S8n74HCrlUH4sEjchR821wvzAz5p9CuISc0UEJSdPC+hDSM9TLPRW4o6
	C/HODKf+MGys3lpT8mChHm6ARSN5VwvQ2iadbsT4PtsIk9mazI/u4+6IVQKEt127
	AusFKRSXHPZOYYiKMKwhxz6mv1m6YY5Cn/r5bTfuEvTolGgKL1FnzwoCIg0MevkJ
	1OwbcCzYLVtH6X6arnb80ai0bZ5dENNnj3MR055RdzVZx6ucHjpOIrMRg8PB2aPl
	wlj0n+4dSgNLlgpu9gAzVg0FPIJatsvntSSXYUO/uceep7aybBEz4coNJbtLT3de
	4FfOOg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrryn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:23:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so5167581cf.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679391; x=1798284191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=Gon4j7p/pyG4GUGfgIksM5+eIpNfYguzOxXeaBEyJBs0GHSd7zwah2Ve8iCBgDr3t0
         N0DywiPMJWsoGxgx086RWcTzYtpGvZsNh3wHxkwpoF3VCUwXFBi3k5HVebwD/fWA51fo
         VQq33P4IhsKZc1WmG1pz01aOid1JahCM1lnNXPGFMbrv4H2JstYnMP2xz8UqsFUtd3lt
         IW3YkQrsud2lUnqGP25C+ro/+7bTcJ3YltRULKqmn9sDh64EXnR1MY4cWby9sIKn+Hef
         /ZmXRxDYz1rZ2my5xX4+DJLUQ6MKv+XiTc0ye3Vp3fWTuSK1fqf5/O/dR1mfTjG/LB/3
         2Bvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679391; x=1798284191;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=TcFDaLo51Yejp1Yt73r8Br9q/88H69YId5pXuAoSpzTl9BHjbuQd2z3JDUh7S73Sjq
         MQn3ee95FbsN1SFQzM3EaIGjmMyWdnMLvMzmIb81x8SAoe2atyr7aeMi6RAHsRcAj8m3
         8pzVkWu+tJLs4hcGLUhh9+WDXi6r8RfN1c66nJCT6TyhroN1ilsqNjhTcWgIIEvRHlvV
         +UR5SIZWYuNCrlYqCU0/fF1jdHZmfDhkMOxKIIqUrISuf/5mou40MRzBtQ5r5mfZ8Hpv
         e660fMjKqc3H03gi6D3xwJwqi3PvdgaSJ2wjAyrtEhC9fZTfN4wpCTim18Nyo5FQBn+A
         1fNw==
X-Forwarded-Encrypted: i=1; AL+hErFJvCcVTa0vemx3lf0KZOeBraxOmD+/SsZULmTl8owCNistNxmg1AyzMU0QhXRXf5COBdMjsHzahVjH@vger.kernel.org
X-Gm-Message-State: AB4q+uEjadVXc1scaAORq61XAv1qrrMm+p2xzE9YZNwcNK7YN6ZJd6ad
	ZFx907lxqAdlNgULcB4qEwkKkmhHQu3hTgjbQYp5J2M2oRCEePI/UO1d80K66BPyPxp/hOGB+my
	0cXEoM0+oggWCfx+o5HAUUYN13HHWJnl6/ITgK6wS6m81DLyxLte9O5aMzs8+MiF0
X-Gm-Gg: AZFdTZdTEqNLvZncExvktP6o792tqkf6C/K847Ev+GOSUxa9xg6RABtnwrKW+q8sekW
	zBEhNmZJ2MpOy6Bsei+22s/6LmT+l7mB7B9lKYWCBXJEeq2QvWRFXejPX7JsNJ5u/TFZg6vrIr/
	yaL3+QWSxjSWKeNcbvK448o0+BKN6fKwsCzREb0cEGvrbjy0E9B2cL6DCSs3zfTi6ULC8AaVUVK
	Zw8GaeVIaq93W1g8QsiZ9mOK1bYnYSmo/IZbm8GmYMo2DEc13OxRteLWArZB8IJ8iqOCMyREpxl
	yOSyydl5bI1KslzPF+E1aob4Pnp4rICgsWziJlMQvCYKehWeaIAyoiFttcZl8w8YylxCEt8nsjA
	B/LlqkA6EJpaqZ6lrnGwjf8Og+Cf9Rni1uzM3aUTB29BOc8BzzwuwRm+l5GjGn7xyAgqLG76ueE
	cG4JUdLQ==
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305771cf.1.1797679390822;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305381cf.1.1797679390413;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34316866b.5.2026.12.19.03.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:23:09 -0800 (PST)
Message-ID: <339a6270-40da-42da-ad65-3b93598e28f1@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:23:04 +0100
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
Subject: Re: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXzER+dcmS2zS9
 i/2XqorFPzUQg/g6aeH7v1yIiRzVR98cDRo/8JTq0Be7x6ZiF39cUxv+15++tbWA5Awa9N1aDPh
 4+d0ysZSZ3Sgg3CqYoxWCjTcPXygR7UjH/IVFpC+r8XZJg3PiG0z9Nr7imcZAlB1noFPXT6f/xI
 DWx8wl02Zg1ZGNkzcvBzkXozf1q3/fJ7OEEdCw2WTRWlDU4bMLpti9qdiq9sW3gZSZY970vBrTW
 mHRRYBjP4xSB5BztWFFtm9HqUyZx/AbCMZHZ0GjaGEkXUjdQ2Pah2kSPYumJgy/AB7PtMqQpvpv
 OknRPMlR2nf2IeDuBqYQxpbHe6mxCOOMfk6GJnWRZ8gE96GKPJYolu/RCw38hof33OMX83aqEBI
 AjepSoMG3G0KxwdabUdK5LTalb9KVtWCs7S9aa6NKB0KpyFHelnDQclTXbVZLEwi7FzL21HVxwA
 mIhuP1ksmP+aEZB5yPg==
X-Proofpoint-GUID: R6DuvFwnOwSbNIxyVzvAm0OzimNoOVS6
X-Proofpoint-ORIG-GUID: R6DuvFwnOwSbNIxyVzvAm0OzimNoOVS6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX1J4YUO9mHqY7
 RhlMRtk5UmQrSOhG6YJ+dja6UZtrwc7DBqMJOZ4vbeJA+ERtA0WwjTnXcfTdb6mbg9l52Gqp2V0
 MsZFjZclh+rGkuU5GYg+qUHHjNjEYoI=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b26691f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kdJQrhbK8EyJ1XKeX2MA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> The venus core clock rate on MSM8996 needs a matching voltage corner on
> the CX rail. Allow an operating-points-v2 table, as the bindings of the
> later venus generations already do, so that the core clock rates can be
> mapped to CX corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
