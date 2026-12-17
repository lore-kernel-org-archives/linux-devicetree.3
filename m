Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515271;
	b=5hOzixusw9w5+itYJjDP3qg/y9txqz0un8x4rNpfih2CbZveYWcK37nueIV/xb4yoj3U
	 xi+fOIbsZyhq3enpMTC1B6t7pd+KqPG3eWR9jgSl/KEdzYYJOCr+F8VP3jlQBg8+QsOt3
	 eOoz39WgtunrsIOle2js0HQFMxSOhp35ufNV3yTLP6qW/1cvurLcnWzt12VBwRNn7lJGq
	 Qz4JJzp2iPNCOA9mhFTsuSGn7ca3FgFX4VS57jwMDUuskTBfKpq0cgHP32+wSdvXWCIFe
	 Uy92JgKiU9p7rVpzEQbt76Vib2MnJO77DEHhIKezih750ao34+nZqBriqxxBELez9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
	b=c1jlrFWshEdsibxePFk4NEWrxkjyJymj57MvNNl+hSmvp17mtqJYF+ZwQN+1tpytWguP
	 hyf9a7dQIQxIO+sD01n/Tow8jYSudeBdKKCkQBX9y75ET+IG/ApLmp1Ek9q+VmJJTSdRs
	 ABPBwQBcE3MUsN0Mkl+hK6eoD+L2gVGg+H2KP8mgGNzUJBypzuxsjUJNvR6HyX4Ode4Eb
	 vkocExreexq00kASjChQeWEhIQwX4CnUkCYPTIzmT48PneyFZyVNPuake+PiKYzErR/KJ
	 ssL3ERWqkqZrYWTXDRfDrklYLqrwalYtfVnhnE6rLAKWylRtmZHwb8d1MRBVaNwmzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asc347lv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85336606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85336606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asc347lv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQYD9110095
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=38GYWbRUmxnwuAq1s6kUbtm3
	VEjnOknysimWuyH2Q+E=; b=R0vJRbCaPPPT0YQizLzRxJlwLUfdmvJrk8/PSzn3
	j3L8pOgt4zH8NQdQAFEv822GpTEaMeSGHq1l6nMfDlfdyO6j4akk95FIqY3sgeOZ
	E7jgiW7g/HdG5timHXJY6pcL92ntu89QLqa91b6VX0hW+HzA1qLnMqjaDG6bntU/
	0cFgoDfFF8ImOhJOeg1eV9LpvhFuX9leMbfOzmA0vgerV0LMFluaQAmCqIA3MXhG
	tBAo97zUbHGIqknta1/oTyC13GS2tJulQztc+2xOGCmnn+nWMx8icxo/EV7czcEN
	8kDO/c8PvNBdJ7HF/cyXtv9OCSKxV2RGcUMFi+WTFOOG/w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0mq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c9f66cb38so160431885a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515269; x=1798120069; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=asc347lvzQk5NBxJmAdlc3E+dQ2+92V6+0J2fo/6rYQU10af9Zn/8cXhGP5agFJGCK
         TdF+lcWUf5m2RE0Ydd9uIhJrpYB4y7OVmhDoJlytsptEFI5nOHedjjUo4Akyj7rRn2TI
         mGKLmf8btmBz1qCo/62uexmI+qYRD+494zN84h2Su0BO7bLdwqxD2lixcwTkRLtySnXS
         vIVJOjNt8fI1VPB4T4bCAhr2Me3u0uftgqWXBxWkf80IHMQd1JEyh+gBBJytfeh5f1m4
         XsJu83G1TQMO22LZPACva34cNt0Q6KgEILkdKmrOa/0lwZ1XZqaEFtd3fOYeDiN1r1gk
         /NPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515269; x=1798120069;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=P6uDmqYHZlOgwJ7AEWH3oDoMHoRzoQry4wHXLuSy5PBtfz2NSXkjd9O8zpGTUacjbm
         Vefa889uWa8ZI5W7A1YNI9VedzgZ8dmGyPUkqwajkh7VCYtV672ew1eNkbgI5l5vp4k7
         O0Tsrw0r2yZPFNpF8PIc+NxQaJ/4/ERPsjYigJfSLdpLZrFSJT1cR2CZOicCn8g/tJXN
         BPmEMv7+tGE1UHbrfK1m/8hdnB9yCPOFxeRtJn/Nq26+Z+SsWruVNYQnoxxnNN/MDMOk
         5u4iihVPgplBOe+HGdVJLJz2cz8OqEi9f+EZw993A+WbOgiKZTiuOhDDRROWbQU385hC
         hyzg==
X-Forwarded-Encrypted: i=1; AL+hErF4K2f0ygqP0rNWBAdvKFzmORhH/KWNqPqe1WXrKKY1W9xtGxgWaNWziZUxQtoEwHkhqGQMbviP5jyX@vger.kernel.org
X-Gm-Message-State: AB4q+uEneQCFDUpEGWy+ksfrjfFn5vdZJnqW7EGJzY5VYd78e8nRvKCq
	VCtQalpxvvwgI4HHFOLtcD3trQ6dOn7qqK50Pl3AdQLYjb61nAU0Bpc/ef3BtepDazxc8arxD1G
	mvig5B2yhtN71ORrx4BgYyFBQ+6LcdOE/fKpRONMHLMQTYwqxDPzZn/w2MW7FBAq8
X-Gm-Gg: AZFdTZdX3Ud9dQ4KSO9qXlK+lELjfKVwOsMcr8rAlxefbn/SAFoOfx6eeN24ASk2NXP
	yAr67/Jf5X7gIcPcngYYxyttf4CR5oVohzuHX4DZXz9wXUuh38O9zL30tp+MzMHwHS086qnpuwe
	FGLw2G32EI6wKoXLPDeGc+sCY/WJ6pwsPt57lm73nab60pK+3SOXAh5VGEVbBfnZ8SyyjVkq+9Z
	fFPWCl3Sb7xxQFIvs0QBm3BQPuVSqz6ELYE8aGRiJEZF/DklTq7V55jI3IdjKUxKJV2DljyHlxF
	DWggfTNNgfz1DheN9Z3Ahc/83USSfQVUAyPxVJwbSNWsAr1sBkBt5WRcvm1YLXIhzD8P/J+pdBe
	kzCHhfbjXH4kttXFZgg18uKVDVnWRh8TvQCECDxcKbWAMEDIEBcH1WekcRO5eEIJf55t+aSwxez
	jA
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634927185a.0.1797515268466;
        Thu, 17 Dec 2026 05:47:48 -0800 (PST)
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634920285a.0.1797515267844;
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm220304595e9.3.2026.12.17.05.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Date: Thu, 17 Dec 2026 15:47:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
Message-ID: <fqp4vyb3yl5hzsho7hxjailoa4nywr6eefozcba2n7ec2tes4p@7adhw6te7j5r>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: FSnHjPg_rYRIoxYoVKWuZctDr8xCPwhw
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23e805 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: FSnHjPg_rYRIoxYoVKWuZctDr8xCPwhw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7NAE6ktGhE2R
 TNZwEKunLEGKlS0y1ty2xLQqA5uyfWvkGwJM7sj7SzBJalH6tqVWQHo8dlyhbq/3rbLDUpy9WoI
 x+tl0B4tbGvk7bdSWeiwfs6F3x2fLFtNhaxgh+livKPU8q1dJsITULdpBywRbS5SSyDRkC9DyMl
 HQ5nwaLT2ri/VR9n4OQYRDH355E8AeWd55j82C1lslPQl3z+8V4CgQimotrimUZyxnw186+PHYJ
 7AHHxpHPm9z8+OaA4ZKhh4KsnGVWosvOJOU/vBfVI8XNF8F0M0BfE1xQXylo1lvBs6sZjf4yYpc
 NcaqEiekd5JvuLuxZLLlGR+/FqdN3MjazisclEB8X/t7EeU+vPziw9b7Id9KUiXmOofg6E6ZtMd
 BN7+LV43mNazV7nppd/VNuEHslwV7xCDsNXg4nqsedQNtaIFGZk2QnA/UNtUko6dLADuUnEOZxf
 +dMnTiH+v/1pRQDou4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7fWEdcj5NPFH
 4TiU2DcWkGEluxvbXFtM98GDf1xl4oGtCDpM/5zDsg7shr5QkmAXAPg+Sb3Ah8Ad7XoOJ/C1w7M
 Zx+coOi3Ym52G1IIcIRmlLcLStcYH6g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 15:35:26, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
