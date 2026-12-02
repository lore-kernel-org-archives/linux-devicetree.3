Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198780;
	b=Z4mfJ4Al6kXCVDdO9nouh8xa0nO4JPhjwD7hbMoaM8YeQpyk4TRi/J4Vf2+pg3Dl3WSQ
	 2IQ9SMBUfep+KqwtJsqX7tKVlHWv23CSlqxajun74QuWQhOrrX/bWffYUi+4kSHJ6z3af
	 gNLVUPh8/yO3EG3Neb5aMkcX7pxTVLhx3ISjZDV/mMLhYD1A6CZHgx4KEpVT1cPwfymeZ
	 uhgRRdCSFwYXYvje5Gwie6L6+Ers1nJcYWGzUpFAN1VTSa46q3g88f5jD1f1pvrQipYUE
	 A4R/nfB91cPPEc67xCB/7g/al/rhfufqYkcKBdhOn+0cp8O6YqDR77RR+dZLmEDDDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
	b=ewi4XHav2MUm9Agm+xSwPjZDYrdd8TgUDjMXS0k5mMqcN/EIqvcsE2jKXbVq9r+dutsK
	 yb8SSKCGlHoiRi355BegMkZIbP7KAJ1uzCDTrHVGcZXTztA/Sandd3glA5ykeMJEqPhvz
	 coGRP7Ex1Lawqea8MpcOMOh7C5apme0q3t0q38Iet29KDHbp0cYAoV4nhHSK9Eto450J5
	 IHkns9snRRquw49u1eD0qDtPyYGLHIphIUN3yHW6HXad0SXgTWboUvMrr7NVNq4TJBNpV
	 jB+xikIIPU61Mv+tX9zcWwj2Nh0PKbAFjf6/iDmKG0d0QQScrxqX2iKmsF2AH6KMgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RAPDEfXw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fja2i5VS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A8B606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RAPDEfXw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fja2i5VS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2JO854626
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=; b=RAPDEfXw4avDYvaK
	6b1D2eSoZpSS4VcEXRzWhh43x9lTRAr8qZjVu5+a770h2CimK8N3j448IGcnpyea
	5D00MllLUOjTokxtXhs9l5X92Pm4zdb4Cetc4mvVihEOugacWP6d2vVUc9hJtCxL
	Iu4JXiHW7T1GLK04lukq+LccJK8BkWv1LAllRyUhv3OeIpuUIagkGSVaes6RzIGu
	/cHquCrHoOkyveaLaJj7NYV8sSLC1iSswRPAIC80hvzfTKCLbi+VyHhUbCxCunhX
	TeqZYrJMLzOmQuV7mu7jLVFhiIht+Y3WSZt4OmnHwIm/BDhoflBKBzCJ4g3NzCmX
	b9qahw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyahac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:06:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a073778890so9699793b3a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198778; x=1796803578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
        b=fja2i5VS5UYtb8jkr0A9eNAMVQwcU4IwUECnfqVX8YDVbi/QF65iB6P+kgBGWdrpc2
         3mYBKIJwpiOPjJJ5vNugUCfq793odaRvoAATEqh46KmuHz5z7vkc79s6da+ALJYoAsGX
         rU/EschLpAfTQc13taO/Ox0QI2KIvFQ6L69OiZXzlCKwOd4uvEgc/5JMQbqUXBmO46yE
         0tj4Tc/wJfPU5coBu/hduynOZExas8HreXK+ZolFfjGVF/JeEzSoGpG6rt9PRHVYpWTA
         XEHzr+OWsdhIQMXgnixL0gweYwdlde4qgSZ2lKlpoUBKa+Dip8lhxheiIXsoXLVv2IK5
         NmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198778; x=1796803578;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
        b=Y826qy7AfaiLodKTeM/UBxbKXWR32E/InzajuN5CAGZnngVvH5U6UpOWqWPj7M3fbm
         cGVCJGZ7UWVpDtG8VcL3+Z3AzL6opDOS81TQtZOT2SniFbUE9w5Fv3LoHbmjklvNrR1u
         8s2CY7FCAsSFDuJKKDliuB4uvpoKdJD5Kh62rR2C7qc5vSnYFRwz+rDMGfjBwR6HYkqq
         gLL8d18TxaU96p/WFPD7+/JGrnM5EqXngNgcNpnB6XUgyB6Pp5sQ3N6lBLALNg8d0j0F
         DJ+AwCPh56gTIkmfzRbpRBOvHFo3/VzhH+h2bhxD9U4q3h8HtuZbxaiNDZuMUfC8r/YF
         /2Sw==
X-Forwarded-Encrypted: i=1; AL+hErEXAERM6RJYgiaDxjtuV5S8XvajkVqvAG6mqWxbu42WyIHNCBK1LjalHYO5rnjCTZ+iYtL477Z5cZ1z@vger.kernel.org
X-Gm-Message-State: APuU4Z9NBqY+AvFW7Hle5QLxNV05ctAhvij2HpWa4Xx3L3qByp+FJaRt
	vpiAkYugTJ7bvSXexFcSuMqzhfFzypmWGpJAzBGoovtMqIBAbsTYWQuanxcMtofiRnYks/DdzpT
	ZzXbxy9qebcDkPICK/DH71R6olWG+2PlrWJZW+QErq1wGEYRXpyXQOhgsshZAMTb7
X-Gm-Gg: AZFdTZdpONA2AfgBqbd8UrUdqtx1OiXuHy9PSBLh7Bl8Cs1kR1AMIu93idyDqaJMaWV
	w3M9Joxf5W/kLn5vf6UgFNELvALo0r+rO/0cooOgDIQI8qB9BQuH4fWG/5iYjgNfWvAntxnsyjm
	Lng+Mx65LpQSxbpMLVdyWt/u7GDT1sUzd51f1w0zTuHVNCaBIpTafCln6vQfbGQB19bXv9d9/K7
	e96wH0OeKQ0hO+5X0ZqK36iW55TC4itiopVcsmAtRSzeCtBr5CPd58r4NTBSJYnknzjueVZlO3X
	YM7aIdYIYtIujFb6oQ056gR1KzCOfHxokHbBgzuZIO8Umz64f1vvkNl8q+d88IrTM0mTc93D3vP
	ABB5Z4o2nokVPbv/57/uMa0HN2LYMxIZ3p6ecOR3Jpw4vph3iyvTw7SR29E74W4izIvgYFe4ioY
	YNg6TbSQMzKix2v2iDOpxFMky7iuoICap2ep522A==
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id d2e1a72fcca58-8c87ca5202dmr35049605b3a.37.1796198777720;
        Wed, 02 Dec 2026 00:06:17 -0800 (PST)
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id d2e1a72fcca58-8c87ca5202dmr35049575b3a.37.1796198777227;
        Wed, 02 Dec 2026 00:06:17 -0800 (PST)
Received: from [10.133.33.228] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm9544036b3a.38.2026.12.02.00.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:06:16 -0800 (PST)
Message-ID: <3d91105a-2643-46b3-9448-ad92690ee03c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:06:10 +0800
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
Subject: Re: [PATCH v3 0/4] clk: qcom: Add NSS clock controller support for
 IPQ5210 SoC
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fd17a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=wCSeJuCzoy4qADlHsm0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX7xXn55gsJ4oC
 vQqMlRfmUqB50o5x5SfDmrlpSRQb799Je5J5yIZMdmo+GVXoAA6Cw1WZiQkx84KcxIaHP2pB3lk
 6RpaRK5Axl8X5uzPB1kqh0W6DHTxMpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXxlC6PTjSOp7c
 WQ72b1DVy62y0hvS9HpzbIwWY/kVieDFBYO899XBTHaD2dx+K3NpusmQ22Ud35f5027ltJ82/MF
 FPsalRB348rffUDfGV+yElskjYmO82Mwq9CYbKJTptlMP0+LZ/DIv8LX7uzhaRvFPMt9/RuzmEB
 wNBH48GG+2BeiqSaEGbASI4nhzJf651R+9p7SQ10I7i2lXBJyz633kjqmkod2fWgm4Cvqcpf15B
 yD0jhubDn4vccIZGxx3My/5JSUUfVn15KZobgBQ8Va4M8Pmb4JxKwgkkpW+q9F5Y6oNHXTjnaA4
 E1sRTN3Qscv6hwViEtVG6ZudzOyBbQahRu45DMlneS/4of7m1q2ov+4AbXkc9dTJLiq1vecEj42
 K6b7+FqWuqr3RWEBIllrClOTtV7YJQZOrXwT/0tA2/7tjfU/b4UjfBGJ8tOkQSgFhzINA112U3g
 VbInoWPk8nTR+4mYiHg==
X-Proofpoint-ORIG-GUID: WoSE7tyL49R2ZV7rQyj1TnOMM0Xl8Msc
X-Proofpoint-GUID: WoSE7tyL49R2ZV7rQyj1TnOMM0Xl8Msc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 11/16/2026 6:19 PM, Luo Jie wrote:
> The NSS (Network Subsystem) clock controller on the IPQ5210 SoC provides
> clocks and resets to the networking related hardware blocks such as the
> Packet Process Engine (PPE), the six ports, XGMAC PTP reference clocks,
> PON, EIP crypto engine, and the SoC-integrated EPHY (2.5G Ethernet PHY).
> Its parent clocks are sourced from the GCC and CMN PLL blocks.
> 
> The NSS NoC clocks are also enabled to use the icc-clk framework, enabling
> the creation of interconnect paths for the network subsystem's connections
> with these NoCs.
> 
> The patch series is organised as follows:
> 
> 1/4  DTS: fix xo_board parent clock to ref_48mhz_clk
> 2/4  dt-bindings + clock/reset/interconnect ID headers for IPQ5210 NSSCC
> 3/4  NSS clock controller driver for IPQ5210
> 4/4  DTS: add NSS clock controller node in ipq5210.dtsi
> 
> Changes in v3:
> - Add patch 1 to parent xo_board to ref_48mhz_clk instead of xo_clk.
> - dt-bindings: Move minItems before items for clocks and clock-names.
> - Drop CLK_SET_RATE_PARENT from the XGMAC PTP reference dividers, so
>   setting the PTP reference rate cannot reparent the shared PPE clock.
> - Collect the Reviewed-by tags.
> - Link to v2: https://patch.msgid.link/20261111-qcom_ipq5210_nsscc-v2-0-7e2c1dda3ed2@oss.qualcomm.com
> 
> Changes in v2:
> - Use RUNTIME_PM_OPS() and pm_ptr() for dev_pm_ops.
> - Rebase on next-20261110; drop the CMN PLL DTS patches, which are now
>   merged.
> - Link to v1: https://patch.msgid.link/20261105-qcom_ipq5210_nsscc-v1-0-d4fcb5c32b51@oss.qualcomm.com
> 
> ---
> Luo Jie (4):
>       arm64: dts: qcom: ipq5210: Fix xo_board parent clock
>       dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC
>       clk: qcom: Add NSS clock controller driver for IPQ5210 SoC
>       arm64: dts: qcom: ipq5210: Add NSS clock controller node
> 
>  .../bindings/clock/qcom,ipq9574-nsscc.yaml         |   47 +-
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi              |   42 +-
>  drivers/clk/qcom/Kconfig                           |   12 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/nsscc-ipq5210.c                   | 2201 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,ipq5210-nsscc.h     |  106 +
>  include/dt-bindings/interconnect/qcom,ipq5210.h    |   18 +
>  include/dt-bindings/reset/qcom,ipq5210-nsscc.h     |   60 +
>  8 files changed, 2483 insertions(+), 4 deletions(-)
> ---
> base-commit: 84abb955b1015477aa11a96e2f3ac1b938b77f48
> change-id: 20261104-qcom_ipq5210_nsscc-fe4b2c8d4d18
> 
> Best regards,
> --  
> Luo Jie <jie.luo@oss.qualcomm.com>
> 

Hi Bjorn,

Gentle ping on this series. All patches now carry review tags.
Could you please consider picking it up?

Thanks,
Jie
