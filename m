Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848505;
	b=wv2caT5h4r3QO7T7RivsINTAtvQS1MoW9Jat/dfMy1etu0pd8pzfRpNL96O318sHnWlM
	 trelDfwvRK+YKxE62ZLEJtklpXYEVr0bZGgTzssgemCDrbJuM28ggzDjdTSYLXejPE8ZK
	 cMQmzwHYHyWtK626Pv/g/aY1O8ATwZB+rhQRvMysPrwkpE+uSdhCvCKS3O7UyOn3/bCiF
	 dv2e17qZq8F6TBKeDGcm/5yEPiSB6hn3lLZVj/Dut2bAbZYlAGWzg5Y05gTbjjIeRDU3F
	 1KUBQvyKZDG8OBnQo/yZFwDx8U/zozEFPqfVqIMF2k5PaSoEXk9KDqWqr5MkSrxjZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
	b=e2pMFPkRPCA/+ySrbm32SsnU5a5CtQcldD22rmda0r5IFIq9Ah9eZea3gaV1ER1vIxsn
	 OU45VCg4iafzCwQpsG+yvWh5ZmSikNEw2fTqBq3A3zy5GJQgTGaPmYNaVfiCnMt7o6N1n
	 pyVRpyyFtYN2MlAA+XSVUHznrUKz4mne3TlAxPgyTqkJTHGUoGhd5shYVedw3vmmp3RiF
	 YgH3zJmdEg/054XvRVrDpbxxSsVDKlaIHNlcQfyzrZaJyPM/SeeYupES8qRjl3ysZSZyO
	 EOaDfcFvYF8ULjmpHjkJo2RU1xwkPVu8Z4XhVuGs7AKbTHfQQ7dUL2rei9bE40GYcwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B47606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B47606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nkTl1657352
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=; b=NaT4ZKP0nM6hb/ab
	KkcRrDX3qHtUMkPWOQ3fsCF4FEJ8Ktmb+Co3hFLSY/Q4c35cxJdr0XV/HTshG4Tj
	aHBM/LVgT/rTk9pnNq0Oo7SmxBNcfbn2sBbnOSwZ9huiF7jNlFo+PW+iHc1kI8zm
	NLze0f7LbzKyevkzjWlxq0ceGpYZFv3QKumy1V6MhrbD9poq5QK6CD6eXtAgAI8v
	apYZW5Km3w9p7e+BTRsr3wQMhvNjpZxuzJJOH3HWSK9rTQXpKRTNF3SGxL4JSNPW
	BK1LIdxcNiny59X+W0hedCURukoOxOtxaGnCa0Ov7PJsVBKEGQfM3YjBrPHZqG7j
	/4u85w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg8q9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:21:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b17eb5792so45643885a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848503; x=1798453303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=KAN1xHP1Ny+8x1L3Rr0lsWCjcNxehT5d5zVG9vaO7qMviswWzXdqnwC6qtYma8yATD
         4olY5okK0JAjNMGg3McySD+ZY8/1PcCwbrKlPQUSYIo4wFhDyS7WcrnGyDeh2bDCvtNc
         GPHkpC8/eMelMwd2Uv0NgVKB4Iyy5YDYcoJ2+1hbAXhVsZYOrQQz8OqpvxEJwH2wmpar
         BeF4gg4Mz3XJ/XQlvG7RwfwmRSdRDh/cw+I6WJH/EtHNkMSljvabPyaOp/StCELrRCfX
         CfoBcDMNCQNw5NTqlq2aF7V+QMgVFuFFG/e8WQAAcP2o8gCsVeqjhqxZigLxe/bvToWD
         DrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848503; x=1798453303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=oUMSfUCsnwrPhm6pW84aYsFjf6rtPjqgBQfpwAw71QTx62nPFgT5YiOjTgOEYQQTsR
         cLnipPyR2eqU1GO+Rhcr0JbuDB78j+cF3sgWG83KCpw0v8+UrtWnV1XnfqG5RMxY70VA
         6jYEOPcL2bPwFPkz52l8iy3Mor3mnNvwJqgXBprHWtDeMhAx7Hot0WLtRlkwfLKPxM1D
         hATpwOoP3e00xjklLZ2zySOXqVqNZFVD+hq9Tym6FOzmSEEbGYIaI8fFvZltNLhOtVOq
         OrJy4/SffvlcXOgwft6W89IpCgzCPWNI3oe0CWgi1+4X2w8oHCUmu/ChGuQERbzOWUsP
         HRVg==
X-Forwarded-Encrypted: i=1; AL+hErHjMfDZvvLT7ye4QndlQT/zXIt4eS0wV8X3s6hNArxd+NLOc5pXo8XMxmPobbe4aSN4zfECyDOdrVzD@vger.kernel.org
X-Gm-Message-State: AB4q+uHo7a9jSfDSj3TC32ds+9k+mCmqeysKBi33usw9wpcZJfvWygnQ
	hKdsIEE4HkAVeHx6I0xDrUCfL+lyJCemFbpE0KIgg+wfAkw6CGywM+N5mbbWVwpWjv89T3o+fbS
	yj72ryJbJFvQz0a2QUjoRk8EWYiyFU72iZY1e9/YKhIyy6PeDjGYLZwWjc9UEp6+p
X-Gm-Gg: AZFdTZdfDX2d7HPuFIsoM/QUZTi1cNghmGyymdSvkC4KUgQU9UwkGh75F/Xo5JJvxL2
	NnlsvpC1bmUaRk86LIXzqfLXmzCoITiq65Mr/j7gTMk4ZDLcsPjRljzKeO1kdeizk0IVuwOz2Ju
	WF7ozwmdve+eBgwVtwqHUNntWffih3zZLsV6EjTJL3Ss/8jd2jfVRRGIm6eLgHMsQ0heGLD4rqe
	o7Znj9jtVKAq7+vbaSPQNtMnvM/nnci4lkGJv79UlL9Xrbp/xRZpTt8BkUPQRR4tSRTRl0OtE9S
	OHzKBGxSNGpc/IBiDbbPRPKR6FKRw9bs9cw+Kv/AP9WvN0XWOkKqs+GFZmQaBAotNccrKm7hp1A
	zteGgW1e0naB9Rd1BEqUorETTzsfCasDlDkS02vxoUVTvO2KJxTVwl4mv6CrnWvHm7o4EBhsGbj
	tyBfqzDQ==
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238801cf.4.1797848503370;
        Mon, 21 Dec 2026 02:21:43 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238341cf.4.1797848502814;
        Mon, 21 Dec 2026 02:21:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm166692866b.31.2026.12.21.02.21.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:21:41 -0800 (PST)
Message-ID: <11911f3c-15e3-4e1b-b643-aaaad522da86@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:21:39 +0100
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
Subject: Re: [PATCH v2 3/9] media: venus: lower the subcore clocks before the
 core clock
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
 <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28fdb7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VyDapPC-cjC9BGaOTyUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: qPTAFE4CQlMEGRoO1R2mKnGL_fBmyVyK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX90QnlQUJTqFU
 fUEuf5w5wuwipD66MEEA+7dVpkncQyUBeodTPy98Tmq2/IFvXSjDulhjHqJgaXOdpl+fr8Z7wLS
 D41MK3M6uiQe7W1gwe60E047cFkEq9WAVb93IaZJyMlSfomx+vYJViy+z0Rswqqj/A+KA8tKG56
 M8I80bdCdLrJwUYFdW4iUJ71HwrJpkVBiFtx0y4kNaFQwLBR5uGg7ocTBVVhlRHGpamd9RvRM2n
 wI8P0E+X6i+IEQhfFDg3fs6dWVmLKAsST34zBBxidEk6zBjzxtPaGZUuLuD2zR80VEsnWFIX+je
 cDzgrZ+3ILCtKDde4EjOK/gsE8Jx2l3giVy445avBcOBEhQ9BJW28Ecb0Y9k1jHBu4jbA3DB3qV
 kKALDYll6v3OkPxPXIejtreUn88RMJZrNALxA40g6JWDf9zReEGAoHiJloNPsVQBMVbGhRfzLmG
 AGmXeyO7jeytA7+GqzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXwo12EP4qiUTD
 7bhEdv4DkhhBFIINN9ZTJ7ODs2LbKTOgkXTcyk2hfOacWHmLd2t/ndy0c9B+b6L7ZQfG9/dxvug
 dMgSRzuyid/ZCrH299XfKzGX44fvOqg=
X-Proofpoint-GUID: qPTAFE4CQlMEGRoO1R2mKnGL_fBmyVyK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> On MSM8996 the two video subcore clocks are generated by RCGs of their
> own and run at the same rate as the venus core clock. core_clks_set_rate()
> sets the core clock through dev_pm_opp_set_rate() first and the subcore
> clocks afterwards. Once the core clock rate also selects a CX corner
> through the OPP table, scaling down drops the corner before the subcores
> are slowed down, leaving them at the old rate on a voltage meant for the
> new one until their clk_set_rate() calls complete.
> 
> When lowering the rate, set the subcore clocks first and the core clock,
> together with its corner, last. When raising it, keep the current order,
> so that the corner goes up before any clock speeds up.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has concerns

Konrad
